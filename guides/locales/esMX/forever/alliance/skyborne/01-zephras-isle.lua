-- Spanish (Latin America) (esMX): the guide forever/alliance/skyborne/01-zephras-isle (forever/alliance/skyborne/01-zephras-isle.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Thendal Grove
	-- {area:16622} Thendal Grove · {npc:251362} Ailee Farheart · {npc:251361} Rorian the Dayseeker · {npc:251368} Elatrell Featherlight
	["You wake in {area:16622}. {npc:251362} stands beside you; {npc:251361} is a few steps west, {npc:251368} by the south edge of the grove."] = "Despiertas en {area:16622}. {npc:251362} está a tu lado; {npc:251361} está a unos pasos al oeste, y {npc:251368} junto al borde sur de la arboleda.",

	-- Step 2: Thendal Grove: kill these as you meet them
	-- {area:16622} Thendal Grove
	["{area:16622}: kill these as you meet them"] = "{area:16622}: mata a estos según te los encuentres",
	-- {npc:250873} Juvenile Vuldren
	["{npc:250873} and Pesky Cirrusflies roam the meadow just south-east of the grove."] = "{npc:250873} y Cirrovuelos molestos rondan la pradera justo al sureste de la arboleda.",

	-- Step 3: Back to Thendal Grove
	-- {area:16622} Thendal Grove
	["Back to {area:16622}"] = "Regresa a {area:16622}",
	-- {npc:257554} Halaan Hawk-Eye · {npc:263113} Myriaal Mistwake · {npc:251368} Elatrell Featherlight
	["{npc:257554} and {npc:263113} stand at the top of the watchtower, a few steps north-east of {npc:251368}."] = "{npc:257554} y {npc:263113} están en lo alto de la atalaya, a pocos pasos al noreste de {npc:251368}.",
	-- {npc:257554} Halaan Hawk-Eye
	["Listen to {npc:257554}"] = "Escucha a {npc:257554}",

	-- Step 4: Rorian the Dayseeker
	-- {spell:1259416} Walk on Air · {npc:251361} Rorian the Dayseeker
	["{spell:1259416} floats down from the top of the watchtower to {npc:251361}, west of the tower."] = "{spell:1259416} baja flotando desde lo alto de la atalaya hasta {npc:251361}, al oeste de la torre.",
	-- {npc:251361} Rorian the Dayseeker · {item:4100} Crumpled Note
	["{npc:251361}: the {item:4100}"] = "{npc:251361}: la {item:4100}",
	-- {npc:251361} Rorian the Dayseeker
	["{npc:251361}: a note from your trainer"] = "{npc:251361}: una nota de tu instructor",
	-- {npc:251361} Rorian the Dayseeker · {item:9547} Simple Note
	["{npc:251361}: read the {item:9547}"] = "{npc:251361}: lee la {item:9547}",
	-- {npc:251964} Blademaster Ren
	["{npc:251964}, in the watchtower"] = "{npc:251964}, en la atalaya",
	-- {npc:251389} Akeri Duskblade
	["{npc:251389}, in the watchtower"] = "{npc:251389}, en la atalaya",
	-- {npc:251379} Dorii Brightwhisper · {item:282416} Glowing Recall Crystal
	["{npc:251379}, the mage trainer: read the {item:282416} first"] = "{npc:251379}, la instructora de magos: primero lee el {item:282416}",
	-- {npc:251373} Xyton Silverwind · {npc:251361} Rorian the Dayseeker
	["{npc:251373}, the druid trainer, on the ground floor of the tree behind {npc:251361}"] = "{npc:251373}, el instructor de druidas, en la planta baja del árbol detrás de {npc:251361}",
	["The class trainers stand together in the grove"] = "Los instructores de clase están juntos en la arboleda",

	-- Step 5: Raw Windstones and the Cirrusfly Queen
	-- {npc:251404} Cirrusfly Queen
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["Raw Windstones and the {npc:251404}"] = "Piedras de viento en bruto y {npc:251404}",
	-- {quest:92463} The Cirrusfly Queen · {npc:249363} Yala Windwatcher
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["The Raw Windstones glitter on the ground just south of the grove. {quest:92463} hovers over the meadow further east, on the way to {npc:249363}."] = "Las Piedras de viento en bruto brillan en el suelo justo al sur de la arboleda. {quest:92463} flota sobre la pradera más al este, de camino a {npc:249363}.",

	-- Step 6: Thendal Grove turn-ins
	-- {area:16622} Thendal Grove
	["{area:16622} turn-ins"] = "Entregas en {area:16622}",

	-- Step 7: Yala Windwatcher
	-- {npc:249363} Yala Windwatcher · {npc:251143} Roiling Winds · {object:460002} Ley Line (no name in this language: may be words) · {spell:1259705} Read Leyline
	-- plural, as words: Al'Aketh Converts = {npc:251160} Al'Aketh Convert
	["{npc:249363} keeps watch east of the grove. The {npc:251143} and Al'Aketh Converts gather just north of her; the {object:460002} rises further north: cast your {spell:1259705} racial ability at it."] = "{npc:249363} vigila al este de la arboleda. {npc:251143} y los Conversos Al'Aketh ({npc:251160}) se reúnen justo al norte de ella; la línea ley se alza más al norte: usa en ella tu habilidad racial {spell:1259705}.",
	-- {spell:1259705} Read Leyline · {object:460002} Ley Line (no name in this language: may be words)
	["Cast {spell:1259705} at the {object:460002}"] = "Usa tu habilidad racial {spell:1259705} en la línea ley",

	-- Step 9: Thendal Grove turn-ins
	["Level 4 spells"] = "Hechizos de nivel 4",

	-- Step 10: Thendal Grove: kill these as you meet them
	-- {npc:251115} Urs'anah · {npc:250926} Scrawny Ursera
	-- plural, as words: Ursera Scavengers = {npc:250937} Ursera Scavenger
	["The Ursera Scavengers den west of the grove, with {npc:251115}, the matriarch, at the back of the den; {npc:250926} prowl the woods between the den and the grove."] = "Los carroñeros ursera tienen su guarida al oeste de la arboleda, con {npc:251115}, la matriarca, al fondo; {npc:250926} merodean por el bosque entre la guarida y la arboleda.",
	["Below ground"] = "Bajo tierra",
	-- {item:252665} Head of Urs'anah
	["{item:252665}; below ground"] = "{item:252665}; bajo tierra",

	-- Step 11: Aetheen of the Gales
	["Back east out of the den to the grove."] = "De vuelta al este, saliendo de la guarida hacia la arboleda.",

	-- Step 12: Hanaa Nightwind
	-- {npc:252095} Hanaa Nightwind · {npc:256935} Malduko Cloudcrush
	["{npc:252095} camps south-west of the grove, south of the Ursera den, on the way south to Shen'dar. The Al'Aketh thugs hold the camp south-west of her; {npc:256935} stands in its middle.\nCareful: {npc:256935} casts shocks; drag him clear of the other cultists before fighting so they don't join in."] = "{npc:252095} acampa al suroeste de la arboleda, al sur de la guarida ursera, de camino al sur hacia Shen'dar. Los matones Al'Aketh ocupan el campamento al suroeste de ella; {npc:256935} está en el medio.\nCuidado: {npc:256935} lanza descargas; apártalo de los demás sectarios antes de pelear para que no se sumen.",

	-- Step 13: Shen'dar Village
	-- {area:16624} Shen'dar Village · {npc:263664} Raan Wildwind · {npc:251523} Constable Aonda · {npc:251903} Rathiril Sunlance
	["Follow the road south to {area:16624}. {npc:263664} camps by the fire west of the village; {npc:251523} and {npc:251903} stand in its middle."] = "Sigue el camino al sur hasta {area:16624}. {npc:263664} acampa junto a la fogata al oeste del pueblo; {npc:251523} y {npc:251903} están en el centro.",

	-- Step 14: Raan Wildwind
	-- {npc:263664} Raan Wildwind · {area:16624} Shen'dar Village · {quest:93159} The Strange Hermit
	["With a profession learned, {npc:263664} also offers its Camping 101, which its trainer in {area:16624} takes on the village round. {quest:93159} has his own for engineers."] = "Con una profesión aprendida, {npc:263664} también ofrece su Campamento 101, que su instructor de {area:16624} retoma en la vuelta del poblado. {quest:93159} tiene el suyo para ingenieros.",
	-- {npc:263664} Raan Wildwind · {spell:1229451} Boosted Rest
	["/sit by {npc:263664}'s campfire until you get {spell:1229451}"] = "Usa /sit junto a la fogata de {npc:263664} hasta obtener {spell:1229451}",

	-- Step 15: Camping 101: Alchemy
	-- {npc:257019} Nyassa Swiftdraught · {skill:171} Alchemy
	["{npc:257019} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:257019} la recibe cuando tu habilidad de {skill:171} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:257019} Nyassa Swiftdraught
	["{npc:263664}: for {npc:257019}"] = "{npc:263664}: para {npc:257019}",

	-- Step 16: Camping 101: Blacksmithing
	-- {npc:251913} Aedi Thriceforged · {skill:164} Blacksmithing
	["{npc:251913} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:251913} la recibe cuando tu habilidad de {skill:164} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:251913} Aedi Thriceforged
	["{npc:263664}: for {npc:251913}"] = "{npc:263664}: para {npc:251913}",

	-- Step 17: Camping 101: First Aid
	-- {npc:257018} Naleeia Tattermend · {skill:129} First Aid
	["{npc:257018} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:257018} la recibe cuando tu habilidad de {skill:129} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:257018} Naleeia Tattermend
	["{npc:263664}: for {npc:257018}"] = "{npc:263664}: para {npc:257018}",

	-- Step 18: Camping 101: Fishing
	-- {npc:251992} Fenn Fairweather · {skill:356} Fishing
	["{npc:251992} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:251992} la recibe cuando tu habilidad de {skill:356} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:251992} Fenn Fairweather
	["{npc:263664}: for {npc:251992}"] = "{npc:263664}: para {npc:251992}",

	-- Step 19: Camping 101: Leatherworking
	-- {npc:251993} Indari Sunseam · {skill:165} Leatherworking
	["{npc:251993} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:251993} la recibe cuando tu habilidad de {skill:165} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:251993} Indari Sunseam
	["{npc:263664}: for {npc:251993}"] = "{npc:263664}: para {npc:251993}",

	-- Step 20: Camping 101: Mining
	-- {npc:257022} Messana Crestwind · {skill:186} Mining
	["{npc:257022} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:257022} la recibe cuando tu habilidad de {skill:186} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:257022} Messana Crestwind
	["{npc:263664}: for {npc:257022}"] = "{npc:263664}: para {npc:257022}",

	-- Step 21: Camping 101: Skinning
	-- {npc:257024} Mendalass Tattermend · {skill:393} Skinning
	["{npc:257024} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:257024} la recibe cuando tu habilidad de {skill:393} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:257024} Mendalass Tattermend
	["{npc:263664}: for {npc:257024}"] = "{npc:263664}: para {npc:257024}",

	-- Step 22: Camping 101: Tailoring
	-- {npc:251991} Taleen Shimmerthread · {skill:197} Tailoring
	["{npc:251991} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:251991} la recibe cuando tu habilidad de {skill:197} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:251991} Taleen Shimmerthread
	["{npc:263664}: for {npc:251991}"] = "{npc:263664}: para {npc:251991}",

	-- Step 23: Camping 101: Enchanting
	-- {npc:257020} Nasalanna Windsinger · {skill:333} Enchanting
	["{npc:257020} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:257020} la recibe cuando tu habilidad de {skill:333} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263664} Raan Wildwind · {npc:257020} Nasalanna Windsinger
	["{npc:263664}: for {npc:257020}"] = "{npc:263664}: para {npc:257020}",

	-- Step 24: Camping 101: Herbalism
	-- {npc:257021} Halassa Fernbreeze · {skill:182} Herbalism
	["{npc:257021} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:257021} la retoma cuando tu habilidad de {skill:182} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",
	-- {npc:263664} Raan Wildwind · {npc:257021} Halassa Fernbreeze
	["{npc:263664}: for {npc:257021}"] = "{npc:263664}: para {npc:257021}",

	-- Step 25: Zerril Softbreeze
	-- {npc:251905} Zerril Softbreeze
	["{npc:251905}: Camping 101 asks you to learn it"] = "{npc:251905}: Campamento 101 te pide aprenderla",

	-- Step 26: Village quests
	["Village quests"] = "Misiones del pueblo",

	-- Step 28: Messana Crestwind
	-- {npc:257022} Messana Crestwind · {npc:251993} Indari Sunseam
	["{npc:257022}, beside {npc:251993}"] = "{npc:257022}, junto a {npc:251993}",

	-- Step 31: Aedi Thriceforged
	-- {npc:251913} Aedi Thriceforged · {npc:251991} Taleen Shimmerthread
	["{npc:251913}, beside {npc:251991}"] = "{npc:251913}, junto a {npc:251991}",

	-- Step 33: Nyassa Swiftdraught
	-- {npc:257019} Nyassa Swiftdraught · {npc:251905} Zerril Softbreeze
	["{npc:257019}, west of {npc:251905}"] = "{npc:257019}, al oeste de {npc:251905}",

	-- Step 36: Naleeia Tattermend
	-- {npc:257018} Naleeia Tattermend
	["{npc:257018}, at the south side of the village"] = "{npc:257018}, en el lado sur del pueblo",

	-- Step 37: Fenn Fairweather
	-- {npc:251992} Fenn Fairweather
	["{npc:251992}, on the south edge of the village"] = "{npc:251992}, en el borde sur del pueblo",

	-- Step 38: Halassa Fernbreeze
	-- {npc:257021} Halassa Fernbreeze
	["{npc:257021}, in the village"] = "{npc:257021}, en el poblado",

	-- Step 39: Prideclaws and Galestriders
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw
	["Prideclaws and Galestriders"] = "Leozarpas y zancavientos",
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw
	["Prideclaws and Galestriders roam the grasslands around the village. Galestriders drop both the eggs and the meat: most players get the eggs from the ones just west of the village."] = "Los leozarpas y zancavientos recorren los pastizales alrededor de la aldea. Los zancavientos sueltan tanto los huevos como la carne: la mayoría de los jugadores consiguen los huevos de los que están justo al oeste de la aldea.",

	-- Step 40: Village quests
	["The bounty board"] = "El tablón de recompensas",

	-- Step 42: Shen'dar Highlands: kill these as you meet them
	-- {area:16623} Shen'dar Highlands
	["{area:16623}: kill these as you meet them"] = "{area:16623}: mata a estos según te los encuentres",
	-- plural, as words: Highlands Bandits = {npc:251918} Highlands Bandit
	["The Highlands Bandits camp north-east of the village. \"Badwind\" Bennic waits at the far north end of their camp.\nCareful: the bandits stand in close groups and players often died in this camp: pull them one at a time from the edge."] = "Los Bandidos de las Tierras Altas acampan al noreste del pueblo. \"Badwind\" Bennic espera en el extremo norte de su campamento.\nCuidado: los bandidos están en grupos muy juntos y muchos jugadores murieron en este campamento: atráelos de uno en uno desde el borde.",
	-- plural, as words: Highlands Bandits = {npc:251918} Highlands Bandit
	["Highlands Bandits"] = "Bandidos de las Tierras Altas",
	["\"Badwind\" Bennic, below ground"] = "\"Malviento\" Bennic, bajo tierra",

	-- Step 43: Shen'dar turn-ins
	["Shen'dar turn-ins"] = "Entregas en Shen'dar",

	-- Step 44: Class trainer
	["Class trainer"] = "Instructor de clase",

	-- Step 45: Paladin trainer
	["Paladin trainer"] = "Instructor de paladines",
	-- {npc:5148} Beldruk Doombrow · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:5148} in {zone:1455}; {area:16624} has no paladin trainer"] = "{npc:5148} en {zone:1455}; {area:16624} no tiene instructor de paladines",

	-- Step 46: Priest trainer
	["Priest trainer"] = "Instructor de sacerdotes",
	-- {zone:1438} Teldrassil · {area:16624} Shen'dar Village
	["Lariia in {zone:1438}; {area:16624} has no priest trainer"] = "Lariia en {zone:1438}; {area:16624} no tiene instructor de sacerdotes",

	-- Step 47: Shaman trainer
	["Shaman trainer"] = "Instructor de chamanes",
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:258098} in {zone:1455}; {area:16624} has no shaman trainer"] = "{npc:258098} en {zone:1455}; {area:16624} no tiene instructor de chamanes",

	-- Step 48: Warlock trainer
	["Warlock trainer"] = "Instructor de brujos",
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:5172} in {zone:1455}; {area:16624} has no warlock trainer"] = "{npc:5172} en {zone:1455}; {area:16624} no tiene instructor de brujos",

	-- Step 49: Falaath Village
	-- {npc:257065} Missionary Jasaan · {quest:92529} Falaath Village · {spell:1254832} Mark of Akir
	["{npc:257065} waits at the entrance to {quest:92529}, south of Shen'dar. The {spell:1254832} lets you walk in among the faithful."] = "{npc:257065} espera en la entrada de {quest:92529}, al sur de Shen'dar. {spell:1254832} te permite entrar entre los fieles.",
	["Search the wardrobe"] = "Registra el ropero",

	-- Step 50: Vulgara the Insatiable
	-- {npc:254589} Vulgara the Insatiable
	["{npc:254589} lurks in the hills south-west of the village, on the way back. {npc:254589} is elite: grouping up is advised."] = "{npc:254589} acecha en las colinas al suroeste del pueblo, de regreso. {npc:254589} es élite: se recomienda ir en grupo.",

	-- Step 52: Shen'dar Highlands: kill these as you meet them
	-- {quest:92529} Falaath Village · {npc:251662} Living Lightning · {npc:251966} Commander Cyclas
	["Back in {quest:92529}: Stormcallers and {npc:251662} fill the village, the Stormcallers carry the stolen supplies, and {npc:251966} stands at its south end."] = "De vuelta en {quest:92529}: Stormcallers y {npc:251662} llenan el pueblo, los Stormcallers llevan los suministros robados y {npc:251966} está en el extremo sur.",

	-- Step 53: The Western Watch
	-- {npc:252155} Peacekeeper Vaaniel · {npc:256966} Skypriest Aanders
	["{npc:252155} holds the western watch, south-west of Falaath. {npc:256966} and the fallen guards lie just south of her."] = "{npc:252155} defiende la guardia occidental, al suroeste de Falaath. {npc:256966} y los guardias caídos yacen justo al sur de ella.",
	-- {item:254871} Bloody Note
	["The {item:254871}"] = "La {item:254871}",

	-- Step 54: Shen'dar Highlands: kill these as you meet them
	-- {item:263493} Hippogryph Down
	["Head north-west to the hippogryph nests on the western cliffs. {item:263493} lies around the nests; the Matriarch patrols among them.\nThe Novice Seers practise in the clearing west of Shen'dar, on the way back to the village."] = "Ve al noroeste hasta los nidos de hipogrifos de los acantilados del oeste. {item:263493} está alrededor de los nidos; la matriarca patrulla entre ellos.\nLos videntes novatos practican en el claro al oeste de Shen'dar, de camino de vuelta a la aldea.",

	-- Step 55: Shen'dar Village again
	-- {area:16624} Shen'dar Village
	["{area:16624} again"] = "{area:16624} otra vez",

	-- Step 57: Fendaal Windstone
	-- {area:16638} Valanaar · {npc:273017} Fendaal Windstone · {quest:98512} Al'Aketh Assassins
	["On the road south-east to {area:16638}, {npc:273017} watches the {quest:98512} just north of him.\nCareful: the {quest:98512} (9-10) stand close together: pull them one at a time."] = "En el camino al sureste hacia {area:16638}, {npc:273017} vigila a {quest:98512}, justo al norte de él.\nCuidado: {quest:98512} (9-10) están muy juntos: atráelos de a uno.",

	-- Step 58: Valanaar, the turncoat
	-- {area:16638} Valanaar
	["{area:16638}, the turncoat"] = "{area:16638}, el traidor",
	-- {npc:252448} Alvarion Windfield · {npc:252359} Lotheluum Starbreeze · {npc:259012} Ealaane Nimbuswalker
	["Speak to {npc:252448} by the inn on the west side, then cross town to {npc:252359} and {npc:259012}."] = "Habla con {npc:252448} junto a la posada del lado oeste y luego cruza el pueblo hasta {npc:252359} y {npc:259012}.",
	-- {npc:252448} Alvarion Windfield
	["Listen to {npc:252448}'s story"] = "Escucha la historia de {npc:252448}",

	-- Step 59: Valanaar
	-- {npc:252383} Valennia Stormfist · {npc:252476} Talaanis Shadowsong · {area:16638} Valanaar · {npc:252475} Elaadrin Evengale · {npc:253204} Dondallion Whisperwind
	["{npc:252383} and {npc:252476} stand at the north end of {area:16638}, {npc:252475} and {npc:253204} at the south end."] = "{npc:252383} y {npc:252476} están en el extremo norte de {area:16638}; {npc:252475} y {npc:253204}, en el extremo sur.",
	-- {npc:252476} Talaanis Shadowsong
	["{npc:252476}, upstairs"] = "{npc:252476}, en el piso de arriba",
	-- {npc:252383} Valennia Stormfist
	["{npc:252383}, upstairs"] = "{npc:252383}, en el piso de arriba",

	-- Step 61: Skyhoppers
	-- plural, as words: Skyhoppers = {npc:251727} Skyhopper
	["Skyhoppers"] = "Skyhoppers",
	-- {area:16638} Valanaar
	-- plural, as words: Skyhoppers = {npc:251727} Skyhopper
	["Skyhoppers swarm the fields west of {area:16638}."] = "Los Skyhoppers infestan los campos al oeste de {area:16638}.",

	-- Step 62: The road to Valanaar
	-- {area:16638} Valanaar
	["The road to {area:16638}"] = "El camino a {area:16638}",
	-- {npc:257006} Nyalah Brightfire · {npc:252448} Alvarion Windfield · {area:16638} Valanaar · {npc:252377} Seena Skybreaker · {npc:252389} Quel'ana Quickgale
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["{npc:257006} and {npc:252448} stand on {area:16638}'s west side, beside the inn; {npc:252377} and {npc:252389} train just west of {npc:257006}. Windsong Crawlers line the shore further west, around 51,70."] = "{npc:257006} y {npc:252448} están en el lado oeste de {area:16638}, junto a la posada; {npc:252377} y {npc:252389} entrenan justo al oeste de {npc:257006}. Los reptadores Cantoviento cubren la orilla más al oeste, cerca de 51,70.",
	-- {npc:252377} Seena Skybreaker · {npc:257006} Nyalah Brightfire · {npc:257196} Zaal Stormshield · {area:16629} Shrine of Akir
	["{npc:252377}, beside {npc:257006}: {npc:257196} holds the Bulwark at the {area:16629}"] = "{npc:252377}, junto a {npc:257006}: {npc:257196} tiene el Baluarte en {area:16629}",
	-- {npc:252389} Quel'ana Quickgale · {npc:257006} Nyalah Brightfire · {item:15908} Taming Rod
	["{npc:252389}, beside {npc:257006}: the first {item:15908}"] = "{npc:252389}, junto a {npc:257006}: la primera {item:15908}",
	-- {npc:255940} Donaal Downbreeze
	["Innkeeper {npc:255940}, by the west gate"] = "El posadero {npc:255940}, junto a la puerta oeste",
	-- {npc:257006} Nyalah Brightfire
	["{npc:257006}, inside"] = "{npc:257006}, adentro",

	-- Step 64: The missing scholar
	["The missing scholar"] = "El erudito desaparecido",
	-- {object:581822} Bloodstained Satchel (no name in this language: may be words) · {area:16638} Valanaar
	["The {object:581822} lies by the path west of {area:16638}."] = "{object:581822} está junto al sendero al oeste de {area:16638}.",
	-- {object:581822} Bloodstained Satchel (no name in this language: may be words)
	["The {object:581822}"] = "La {object:581822}",

	-- Step 65: Gustberry Lowlands
	-- {npc:254588} Windsong Crawler · {npc:252389} Quel'ana Quickgale · {item:15908} Taming Rod
	["{npc:254588}, among the crabs: tame one with {npc:252389}'s first {item:15908} while you are there"] = "{npc:254588}, entre los cangrejos: doma uno con la primera {item:15908} de {npc:252389} mientras estás ahí",
	-- {npc:254588} Windsong Crawler
	["Tame {npc:254588}"] = "Doma un {npc:254588}",
	["Underwater"] = "Bajo el agua",

	-- Step 66: The missing scholar
	-- plural, as words: Shriekling Matriarchs = {npc:253283} Shriekling Matriarch
	["Fillion's camp is north-west of it, and the Shriekling Matriarchs nest just west of the camp."] = "El campamento de Fillion está al noroeste de ahí, y las matriarcas chillonas anidan justo al oeste del campamento.",
	-- {item:257107} Shriekling Matriarch's Head
	["{item:257107}; below ground"] = "{item:257107}; bajo tierra",

	-- Step 67: Aamelia Windfield
	-- {npc:252800} Aamelia Windfield
	["{npc:252800} runs the farm in the south-west lowlands."] = "{npc:252800} lleva la granja en las tierras bajas del suroeste.",

	-- Step 68: Gustberry Lowlands: kill these as you meet them
	-- {area:16626} Gustberry Lowlands
	["{area:16626}: kill these as you meet them"] = "{area:16626}: mata a estos según te los encuentres",
	-- {quest:92683} Flutterfly Dust · {npc:250929} Malfunctioning Cyclone Construct
	-- plural, as words: Ripe Stormapples = {item:253591} Ripe Stormapple · Hungry Bandits = {npc:252802} Hungry Bandit · Ornery Galestriders = {npc:251707} Ornery Galestrider
	["Ripe Stormapples and Hungry Bandits are in the orchard by the farm, {quest:92683} in the fields north-east of it, Ornery Galestriders all around. The {npc:250929} stands in the field north-east of the farm."] = "Las Tormanzanas maduras y los Hungry Bandits están en el huerto junto a la granja, {quest:92683} en los campos al noreste, y Ornery Zancavientos por todas partes. {npc:250929} está en el campo al noreste de la granja.",

	-- Step 69: Aamelia Windfield again
	-- {npc:252800} Aamelia Windfield
	["{npc:252800} again"] = "{npc:252800} otra vez",
	-- {npc:252800} Aamelia Windfield
	["Back to {npc:252800} at the farmhouse."] = "De vuelta con {npc:252800} en la granja.",

	-- Step 70: Bandit Highwaymen
	["Bandit Highwaymen"] = "Bandit Highwaymen",
	["The Bandit Highwaymen hold the hills north of the farm."] = "Los Bandit Highwaymen ocupan las colinas al norte de la granja.",

	-- Step 71: Standing our ground
	["Standing our ground"] = "Resistir",
	-- {npc:252800} Aamelia Windfield
	["{npc:252800}, at the farmhouse"] = "{npc:252800}, en la granja",
	-- {npc:252800} Aamelia Windfield
	["Tell {npc:252800} you're ready"] = "Dile a {npc:252800} que estás listo",

	-- Step 72: Valanaar turn-ins
	-- {area:16638} Valanaar
	["{area:16638} turn-ins"] = "Entregas en {area:16638}",
	-- {npc:252359} Lotheluum Starbreeze · {quest:94006} The Great Ursera Spirit
	["{npc:252359}, between the west gate and Valennia's house: {quest:94006}"] = "{npc:252359}, entre la puerta oeste y la casa de Valennia: {quest:94006}",

	-- Step 73: Valanaar turn-ins
	-- {npc:252373} Anathamaas Aetherwind
	["{npc:252373}, the mage trainer"] = "{npc:252373}, el instructor de magos",

	-- Step 74: Taming the Beast
	-- {npc:252389} Quel'ana Quickgale · {item:15908} Taming Rod · {npc:254411} Quel'dora Quickgale · {spell:5149} Beast Training
	-- plural, as words: Ornery Galestriders = {npc:251707} Ornery Galestrider · Vuldren Alphas = {npc:250874} Vuldren Alpha
	["{npc:252389} takes back the first {item:15908} and hands you two more, one at a time: Ornery Galestriders and Vuldren Alphas roam the fields just north of her. Tame each with its rod and bring the rod back to her. {npc:254411}, beside her, teaches {spell:5149}."] = "{npc:252389} recupera la primera {item:15908} y te da dos más, de a una: los Zancavientos malhumorados y los alfas Vuldren recorren los campos justo al norte de ella. Doma a cada uno con su vara y devuélvele la vara. {npc:254411}, a su lado, enseña {spell:5149}.",
	-- {item:15908} Taming Rod
	["Tame it with the {item:15908}"] = "Domestícalo con la {item:15908}",
	-- {npc:251707} Ornery Galestrider
	["Tame {npc:251707}"] = "Doma un {npc:251707}",
	-- {npc:250874} Vuldren Alpha
	["Tame {npc:250874}"] = "Doma un {npc:250874}",

	-- Step 75: The Windstone Formations
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The Windstone Formations"] = "Las formaciones de piedras de viento",
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The Windstone Formations stand on the rise west of Fillion's camp."] = "Las formaciones de piedras de viento están en la loma al oeste del campamento de Fillion.",
	-- {item:262668} Wind-Infused Bough
	["{item:262668}: by the formations"] = "{item:262668}: junto a las formaciones",

	-- Step 77: The eastern watchtower
	["The eastern watchtower"] = "La atalaya oriental",
	-- {npc:252378} Yorana Windyreed · {area:16638} Valanaar · {npc:252666} Commander Belguilos
	["{npc:252378} holds the watchtower north of {area:16638}. The Al'Aketh camp is just west of the tower, its healers around 65,68 and 65,65; {npc:252666} stands at its north end. The Al'Aketh there drop Windstone Charms."] = "{npc:252378} defiende la atalaya al norte de {area:16638}. El campamento Al'Aketh está justo al oeste de la torre, con sus sanadores cerca de 65,68 y 65,65; {npc:252666} está en el extremo norte. Los Al'Aketh de ahí sueltan Talismanes de piedra de viento Al'Aketh.",

	-- Step 78: Urs'endris
	-- {npc:255853} Urs'endris · {npc:258443} Ur'endra · {area:16623} Shen'dar Highlands · {area:16638} Valanaar
	["{npc:255853} waits by the falls just north of the watchtower. {npc:258443} prowls the {area:16623} south-west of the dead cultist, where you go after {area:16638}."] = "{npc:255853} espera junto a la cascada justo al norte de la atalaya. {npc:258443} merodea por {area:16623} al suroeste del sectario muerto, adonde vas después de {area:16638}.",

	-- Step 80: The dead cultist
	["The dead cultist"] = "El cultista muerto",
	-- {npc:273017} Fendaal Windstone
	["North-west of Valanaar along the road, past {npc:273017}: the dead cultist lies just north of him."] = "Al noroeste de Valanaar por el camino, pasando a {npc:273017}: el sectario muerto yace justo al norte de él.",
	["Search the dead cultist"] = "Registra al cultista muerto",
	["Inside"] = "Adentro",
	-- {npc:258443} Ur'endra
	["{npc:258443}, in the highlands south-west of the cultist"] = "{npc:258443}, en las tierras altas al suroeste del cultista",

	-- Step 81: Desperate times
	["Desperate times"] = "Tiempos desesperados",

	-- Step 82: Desperate Times
	-- {npc:252475} Elaadrin Evengale · {npc:251968} Ayessa Dawnsinger
	["Valennia asks you to hear out both leaders: {npc:252475} of the Alliance and {npc:251968} of the Horde. {npc:251968}'s name shows red to you, but she talks to you all the same, and the quest needs both."] = "Valennia te pide escuchar a ambos líderes: {npc:252475} de la Alianza y {npc:251968} de la Horda. El nombre de {npc:251968} te aparece en rojo, pero igual habla contigo, y la misión necesita a las dos.",
	["Upstairs"] = "Arriba",

	-- Step 84: Paladin trainer
	-- {npc:5148} Beldruk Doombrow · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5148} in {zone:1455}; {area:16638} has no paladin trainer"] = "{npc:5148} en {zone:1455}; {area:16638} no tiene instructor de paladines",

	-- Step 85: Priest trainer
	-- {npc:5141} Theodrus Frostbeard · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5141} in {zone:1455}; {area:16638} has no priest trainer"] = "{npc:5141} en {zone:1455}; {area:16638} no tiene instructor de sacerdotes",

	-- Step 86: Shaman trainer
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:258098} in {zone:1455}; {area:16638} has no shaman trainer"] = "{npc:258098} en {zone:1455}; {area:16638} no tiene instructor de chamanes",

	-- Step 87: Warlock trainer
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5172} in {zone:1455}; {area:16638} has no warlock trainer"] = "{npc:5172} en {zone:1455}; {area:16638} no tiene instructor de brujos",

	-- Step 88: Desperate times
	-- {npc:253844} Valennia Stormfist
	["Meet {npc:253844} at the gate"] = "Reúnete con {npc:253844} en la puerta",
	-- {npc:255853} Urs'endris · {area:16638} Valanaar · {spell:5487} Bear Form
	["{npc:255853}, by the falls north-east of {area:16638}, on the way north: {spell:5487}"] = "{npc:255853}, junto a la cascada al noreste de {area:16638}, de camino al norte: {spell:5487}",

	-- Step 89: Elegael Thornpaw
	-- {area:16631} Shadowgale Forest · {npc:257944} Elegael Thornpaw
	["Head north into {area:16631}. {npc:257944} camps in its east."] = "Ve al norte, a {area:16631}. {npc:257944} acampa en el este.",

	-- Step 90: Shadowgale Forest: kill these as you meet them
	-- {area:16631} Shadowgale Forest
	["{area:16631}: kill these as you meet them"] = "{area:16631}: mata a estos según te los encuentres",
	-- {npc:257944} Elegael Thornpaw · {item:265105} Lady's Tear Moss
	-- plural, as words: Al'Aketh Stormchasers = {npc:252664} Al'Aketh Stormchaser
	["Al'Aketh Stormchasers and Footsoldiers camp just north of {npc:257944} and drop the heirloom; the Shrieklings west of her drop the feathers and talons; the {item:265105} grows along the stream west of her."] = "Los Al'Aketh Stormchasers y Footsoldiers acampan justo al norte de {npc:257944} y sueltan la reliquia; los Shrieklings al oeste de ella sueltan las plumas y garras; el {item:265105} crece junto al arroyo al oeste de ella.",

	-- Step 91: Elegael Thornpaw again
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944} again"] = "{npc:257944} otra vez",

	-- Step 92: Vayn Moongaze
	-- {npc:254151} Vayn Moongaze · {npc:258130} Jorel Windsinger · {npc:258134} Naaleos Leafwhisper · {npc:257944} Elegael Thornpaw · {npc:253622} Commander Haalien · {quest:94490} Ripped Missive · {quest:94489} The Wounds of Betrayal
	["{npc:254151}, {npc:258130} and {npc:258134} are north-east of {npc:257944}; {npc:253622} stands east of them. Haalien also drops a {quest:94490}. For {quest:94489}, enter the Nightfang Den, heal 7 injured druids and find {npc:258130}."] = "{npc:254151}, {npc:258130} y {npc:258134} están al noreste de {npc:257944}; {npc:253622} está al este de ellos. Haalien también suelta un {quest:94490}. Para {quest:94489}, entra en la guarida Colmillonoche, cura a 7 druidas heridos y encuentra a {npc:258130}.",
	["Heal the injured druids in the Nightfang Den"] = "Cura a los druidas heridos de la guarida (Nightfang Den)",
	-- {npc:258130} Jorel Windsinger
	["Find {npc:258130}"] = "Encuentra a {npc:258130}",
	-- {item:258771} Al'Aketh Cultist's Ear · {npc:254151} Vayn Moongaze
	["{item:258771}: the Stormchasers and Footsoldiers around {npc:254151}'s camp"] = "{item:258771}: los cazatormentas y soldados alrededor del campamento de {npc:254151}",

	-- Step 93: Elegael Thornpaw, the missive
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944}, the missive"] = "{npc:257944}, la misiva",

	-- Step 94: The Strange Hermit
	-- {quest:93159} The Strange Hermit · {npc:257944} Elegael Thornpaw
	-- plural, as words: Zephyrseed Cones = {object:613238} Zephyrseed Cone
	["{quest:93159} lives west of {npc:257944}. The Zephyrseed Cones lie in the woods between his hut and {npc:257944}."] = "{quest:93159} vive al oeste de {npc:257944}. Las piñas ({object:613238}) están en el bosque entre su choza y {npc:257944}.",

	-- Step 95: Camping 101: Engineering
	-- {quest:93159} The Strange Hermit · {skill:202} Engineering
	["{quest:93159} has a Camping 101 for engineers too, and takes it back once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{quest:93159} también tiene un Campamento 101 para ingenieros, y lo retoma cuando tu habilidad de {skill:202} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",

	-- Step 96: Ruins of Ban'aethal: kill these as you meet them
	-- {area:16833} Ruins of Ban'aethal
	["{area:16833}: kill these as you meet them"] = "{area:16833}: mata a estos según te los encuentres",
	-- {item:266433} Abandoned Belongings · {npc:259013} Resaan Nimbuswalker
	-- plural, as words: Wind Hollows = {npc:251676} Wind Hollow
	["North of the cones: the Wind Hollows drift around the refugees' camp, the {item:266433} lie between the tents, and {npc:259013} lies at its north end."] = "Al norte de las piñas: los Wind Hollows flotan alrededor del campamento de refugiados, {item:266433} están entre las tiendas y {npc:259013} yace en el extremo norte.",

	-- Step 97: Back to the Hermit
	["Back to the Hermit"] = "Regresa con el ermitaño",

	-- Step 98: Strange Hermit
	-- {npc:251684} Strange Hermit
	["talk to the {npc:251684}"] = "habla con {npc:251684}",

	-- Step 99: The Shrine of Akir
	-- {area:16629} Shrine of Akir
	["The {area:16629}"] = "{area:16629}",
	-- {area:16629} Shrine of Akir · {npc:253576} Hyusaa Quickbreeze · {npc:253590} Valennia Stormfist
	["Fight north to the {area:16629}. Guardians, Spiritcallers and Blademasters hold the approach; {npc:253576} waits at the shrine's door, {npc:253590} inside the inner sanctum."] = "Ábrete paso al norte hasta {area:16629}. Guardians, Spiritcallers y Blademasters defienden el acceso; {npc:253576} espera en la puerta del santuario, y {npc:253590} en el sagrario interior.",
	-- {item:263993} Skybreaker Bulwark · {npc:257196} Zaal Stormshield
	["{item:263993}: {npc:257196} holds it, west of the shrine's approach; defeat him for it on the way in"] = "{item:263993}: lo tiene {npc:257196}, al oeste de la subida al santuario; derrótalo para conseguirlo al entrar",
	-- {npc:253590} Valennia Stormfist
	["{npc:253590}, in the sanctum; upstairs"] = "{npc:253590}, en el sagrario; arriba",

	-- Step 100: Portal to Rohashi Spires
	-- {area:16630} Rohashi Spires
	["Portal to {area:16630}"] = "Portal a {area:16630}",

	-- Step 101: High Priestess Lorthuna
	-- {area:16630} Rohashi Spires · {npc:252475} Elaadrin Evengale · {object:617084} Portal to Valanaar (no name in this language: may be words)
	["Lorthuna waits up on the {area:16630}, east of the shrine: take the Portal to {area:16630} in the inner sanctum, beside Valennia, and cross the heights east to {npc:252475}. When she falls, the {object:617084} beside her takes you back to town."] = "Lorthuna espera arriba en {area:16630}, al este del santuario: toma el portal a {area:16630} del sagrario interior, junto a Valennia, y cruza las alturas al este hasta {npc:252475}. Cuando caiga, {object:617084} a su lado te lleva de vuelta al pueblo.",

	-- Step 102: Valanaar, the fate of Zephras
	-- {area:16638} Valanaar
	["{area:16638}, the fate of Zephras"] = "{area:16638}, el destino de Zephras",
	-- {object:617084} Portal to Valanaar (no name in this language: may be words) · {npc:252475} Elaadrin Evengale · {npc:252476} Talaanis Shadowsong · {npc:259012} Ealaane Nimbuswalker
	["The {object:617084} sets you down beside {npc:252475} at the south end of the town. {npc:252476} is at the north end, {npc:259012} a few steps north-west of her."] = "{object:617084} te deja junto a {npc:252475}, en el extremo sur del pueblo. {npc:252476} está en el extremo norte, {npc:259012} a pocos pasos al noroeste de ella.",

	-- Step 105: Elaadrin Evengale
	-- {npc:252475} Elaadrin Evengale · {area:279} Dalaran · {area:16638} Valanaar · {npc:259084} Denaaris Stargale
	["{npc:252475} sends you on to {area:279}. Take the skycutter from the dock tower just south of {area:16638}: it lands by the Kirin Tor camp west of {area:279}, beside {npc:259084} and the Skyborne Portal."] = "{npc:252475} te manda a {area:279}. Toma el surcacielos desde la torre del muelle justo al sur de {area:16638}: aterriza junto al campamento del Kirin Tor al oeste de {area:279}, al lado de {npc:259084} y el portal de los Celestes.",
	-- {npc:252475} Elaadrin Evengale · {npc:259084} Denaaris Stargale
	["{npc:252475}: {npc:259084} waits by the Skyborne portal"] = "{npc:252475}: {npc:259084} espera junto al portal Cielonato",

	-- Step 106: Leave Zephras Isle to Alterac Mountains
	-- {zone:2521} Zephras Isle · {zone:1416} Alterac Mountains
	["Leave {zone:2521} to {zone:1416}"] = "Sal de {zone:2521} hacia {zone:1416}",

	-- Step 107: Denaaris Stargale
	-- {npc:259084} Denaaris Stargale · {area:279} Dalaran · {zone:1453} Stormwind
	["{npc:259084} stands beside the Skyborne Portal, where the skycutter lands by the Kirin Tor camp west of {area:279}. The portal takes you to {zone:1453}."] = "{npc:259084} está junto al portal de los Celestes, donde aterriza el surcacielos, junto al campamento del Kirin Tor al oeste de {area:279}. El portal te lleva a {zone:1453}.",
	-- {npc:259084} Denaaris Stargale
	["{npc:259084}, inside"] = "{npc:259084}, adentro",
	-- {npc:270459} Alfina Nightgaze · {npc:259084} Denaaris Stargale · {npc:5504} Sheldras Moontree · {zone:1453} Stormwind
	["{npc:270459}, beside {npc:259084}: for {npc:5504} in {zone:1453}"] = "{npc:270459}, junto a {npc:259084}: para {npc:5504} en {zone:1453}",
	-- {object:631299} Skyborne Portal to Stormwind (no name in this language: may be words)
	["{object:631299}, inside"] = "{object:631299}, adentro",

	-- Step 108: Stormwind flight master
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Maestro de vuelo de {zone:1453}",

	-- Step 109: Stormwind Keep
	-- {object:2117} Stormwind Keep · {zone:1436} Westfall
	["Bolvar Fordragon stands in the throne room of {object:2117}, at the north end of the city. Then leave by the main gate for {zone:1436}."] = "Bolvar Fordragon está en la sala del trono de {object:2117}, en el extremo norte de la ciudad. Luego sal por la puerta principal hacia {zone:1436}.",
	-- {npc:234} Gryan Stoutmantle · {area:108} Sentinel Hill
	["For {npc:234} at {area:108}"] = "Para {npc:234} en {area:108}",

	-- Step 110: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {zone:1436} Westfall
	["{npc:1646} stands in {object:2098}, on the way from the Keep to the main gate: his compass is in his old house in {zone:1436}, on the way."] = "{npc:1646} está en {object:2098}, en el camino del Castillo a la puerta principal: su brújula está en su vieja casa de {zone:1436}, en el camino.",

	-- Step 111: Stormwind trainers
	-- {zone:1453} Stormwind
	["{zone:1453} trainers"] = "Instructores de {zone:1453}",
	-- {zone:1453} Stormwind · {object:2100} Old Town · {object:28027} Dwarven District · {object:2101} Mage Quarter · {npc:5504} Sheldras Moontree
	["Level 14 spells while you're in {zone:1453}: warriors and rogues train in {object:2100}, hunters in the {object:28027}, mages in the Wizard's Sanctum of the {object:2101}. Druids train with {npc:5504} below."] = "Hechizos de nivel 14 mientras estás en {zone:1453}: los guerreros y pícaros entrenan en {object:2100}, los cazadores en {object:28027}, los magos en el Santuario del Mago de {object:2101}. Los druidas entrenan con {npc:5504}, abajo.",

	-- Step 112: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Warrior fastest."] = "Ya que estás aquí: aprende {spell:202} con {npc:11867} ({object:2096}, 10 de plata); con armas de dos manos un guerrero sube de nivel más rápido.",

	-- Step 113: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Ya que estás aquí: aprende Bastones con {npc:11867} ({object:2096}, 10 de plata); en un cazador, el arma cuerpo a cuerpo vale sobre todo por sus estadísticas, y las de dos manos son las que más tienen.",

	-- Step 114: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Swords from {npc:11867} ({object:2096}, 10 silver); a sword in the main hand levels a Rogue steadily."] = "Ya que estás aquí: aprende Espadas con {npc:11867} ({object:2096}, 10 de plata); una espada en la mano principal hace subir de nivel a un pícaro a buen ritmo.",

	-- Step 116: Sheldras Moontree
	-- {npc:5504} Sheldras Moontree · {zone:1453} Stormwind · {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {spell:499} Cat Form · {zone:1439} Darkshore
	["{npc:5504}, {zone:1453}'s druid trainer, teaches you {spell:18960}. {npc:11802}'s welcome waits for your {spell:499} trip at the end of {zone:1439}."] = "{npc:5504}, el instructor de druidas de {zone:1453}, te enseña {spell:18960}. La bienvenida de {npc:11802} espera tu viaje de {spell:499} al final de {zone:1439}.",

	-- Step 117: Druid trainer
	["Druid trainer"] = "Instructor de druidas",
	-- {npc:5504} Sheldras Moontree
	["Level 14 spells while you're with {npc:5504}."] = "Hechizos de nivel 14 mientras estás con {npc:5504}.",

	-- Step 119: Jennea Cannon
	-- {npc:5497} Jennea Cannon · {object:2101} Mage Quarter · {quest:1861} Mirror Lake
	["{npc:5497} stands in the Wizard's Sanctum, the tower of the {object:2101}; she gives you a flask for the {quest:1861} waterfall."] = "{npc:5497} está en la torre del {object:2101}; te da un frasco para la cascada de {quest:1861}.",

	-- Step 120: Mirror Lake
	-- {quest:1861} Mirror Lake · {zone:1453} Stormwind · {zone:1436} Westfall
	["The {quest:1861} waterfall is south-west of {zone:1453}'s main gate, on the way west to {zone:1436}."] = "La cascada de {quest:1861} está al suroeste de la puerta principal de {zone:1453}, de camino al oeste hacia {zone:1436}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to Shen'dar"] = "Regresa a Shen'dar",
	-- ["Back to {npc:255853} by the falls north-east of {area:16638}, on the way north to the shrine."] = "Regresa con {npc:255853} junto a la cascada al noreste de {area:16638}, de camino al norte hacia el santuario.",
	-- ["Bolvar Fordragon stands in the throne room of {object:2117}, at the north end of the city. Then leave by the main gate for {area:40}."] = "Bolvar Fordragon está en la sala del trono de {object:2117}, en el extremo norte de la ciudad. Luego sal por la puerta principal hacia {area:40}.",
	-- ["Cast Read Ley Line at the {object:460002}"] = "Usa tu habilidad racial de lectura de líneas ley en {object:460002}",
	-- ["Each of Quel'ana's quests hands you a {item:15908}: use it on the beast she names, then bring the rod back to her in {area:16638}. Windsong Crawlers line the shore west of town; Vuldren Alphas and Ornery Galestriders roam the {area:16626} around the Windfield farm. Her sister {npc:254411} stands beside her."] = "Cada misión de Quel'ana te da una {item:15908}: úsala en la bestia que te indique y devuélvele la vara en {area:16638}. Los Windsong Crawlers ocupan la orilla al oeste del pueblo; Vuldren Alphas y Ornery Galestriders rondan {area:16626} alrededor de la granja Windfield. Su hermana {npc:254411} está a su lado.",
	-- ["Find Fillion and his bedroll"] = "Encuentra a Fillion y su saco de dormir",
	-- ["Havoc in Falaath"] = "Caos en Falaath",
	-- ["Head north-west to the hippogryph nests on the western cliffs. {item:263493} lies around the nests; the Matriarch patrols among them."] = "Ve al noroeste, a los nidos de hipogrifos en los acantilados occidentales. Hay {item:263493} alrededor de los nidos; la matriarca patrulla entre ellos.",
	-- ["Heal 7 druids in the Nightfang Den, then find {npc:258130}"] = "Sana a 7 druidas en la Nightfang Den y luego busca a {npc:258130}",
	-- ["Jump off the top of the watchtower and use {spell:1259416} to float down to {npc:251361}, west of the tower."] = "Salta desde lo alto de la atalaya y usa {spell:1259416} para bajar flotando hasta {npc:251361}, al oeste de la torre.",
	-- ["Leave {zone:1453} by the main gate. The {quest:1861} waterfall is south-west of the gates, on the way west to {area:40}: fill {item:7207} at its base."] = "Sal de {zone:1453} por la puerta principal. La cascada de {quest:1861} está al suroeste de las puertas, de camino al oeste hacia {area:40}: llena {item:7207} en su base.",
	-- ["Leave {zone:1453} by the main gate. The {quest:1861} waterfall is south-west of the gates, on the way west to {zone:1436}: fill {item:7207} at its base."] = "Sal de {zone:1453} por la puerta principal. La cascada de {quest:1861} está al suroeste de las puertas, de camino al oeste hacia {zone:1436}: llena el {item:7207} en su base.",
	-- ["Level 6 spells"] = "Hechizos de nivel 6",
	-- ["Lorthuna waits on the eastern shore of the isle, east of the {area:16629}."] = "Lorthuna espera en la costa este de la isla, al este de {area:16629}.",
	-- ["Meet Valennia at the gate"] = "Reúnete con Valennia en la puerta",
	-- ["North-west of Valanaar along the road: {npc:273017} watches the {quest:98512}; the dead cultist lies just north of him."] = "Al noroeste de Valanaar, por el camino: {npc:273017} vigila a {quest:98512}; el cultista muerto yace justo al norte de él.",
	-- ["On the road south-east to {area:16638}, {npc:273017} watches the {quest:98512} just north of him."] = "En el camino al sureste hacia {area:16638}, {npc:273017} vigila a {quest:98512}, justo al norte de él.",
	-- ["Prideclaws and Galestriders roam the grasslands south of the village. Galestriders drop both the eggs and the meat."] = "Leozarpas y Zancavientos rondan los pastizales al sur del pueblo. Los Zancavientos sueltan tanto los huevos como la carne.",
	-- ["Rally Valennia, {npc:251968} (west of town) and {npc:252475}"] = "Reúne a Valennia, {npc:251968} (al oeste del pueblo) y {npc:252475}",
	-- ["Rorian: {quest:92485}"] = "Rorian: {quest:92485}",
	-- ["Skycutter to {area:279}"] = "Aerocorte a {area:279}",
	-- ["Speak with {npc:251903} and {npc:254089}, north-west of the village"] = "Habla con {npc:251903} y {npc:254089}, al noroeste del pueblo",
	-- ["Stand with {npc:252800} against {npc:252863}"] = "Lucha junto a {npc:252800} contra {npc:252863}",
	-- ["Take the road south-east. {npc:257006} and {npc:252448} stand by the road west of {area:16638}; Windsong Crawlers line the shore further west, around 51,70."] = "Toma el camino al sureste. {npc:257006} y {npc:252448} están junto al camino al oeste de {area:16638}; los Windsong Crawlers ocupan la orilla más al oeste, cerca de 51,70.",
	-- ["The Highlands Bandits camp north-east of the village. \"Badwind\" Bennic waits at the far north end of their camp."] = "Los Highlands Bandits acampan al noreste del pueblo. \"Badwind\" Bennic espera en el extremo norte de su campamento.",
	-- ["The Highlands bandits"] = "Los bandidos de las tierras altas",
	-- ["The Novice Seers practise in the clearing west of Shen'dar."] = "Los Windshaper Novice Seers practican en el claro al oeste de Shen'dar.",
	-- ["The Windfield farm"] = "La granja Windfield",
	-- ["The hippogryph roost"] = "El nidal de hipogrifos",
	-- ["The refugees' camp"] = "El campamento de refugiados",
	-- ["The skycutter"] = "El aerocorte",
	-- ["The skycutter docks at the tower south of {area:16638}. It lands by the Kirin Tor camp on the lake shore west of {area:279}."] = "El aerocorte atraca en la torre al sur de {area:16638}. Aterriza junto al campamento del Kirin Tor, en la orilla del lago al oeste de {area:279}.",
	-- ["The {object:581822} lies by the path west of {area:16638}; Fillion's camp is north-west of it, and the Shriekling Matriarchs nest just west of the camp."] = "La {object:581822} está junto al sendero al oeste de {area:16638}; el campamento de Fillion está al noroeste, y las Shriekling Matriarchs anidan justo al oeste del campamento.",
	-- ["Use {spell:1259416}"] = "Usa {spell:1259416}",
	-- ["Vuldren and Cirrusflies"] = "Vuldren y cirrovuelos",
	-- ["Windshaper Novice Seers"] = "Windshaper Novice Seers",
	-- ["With a profession learned, {npc:263664} also offers its Camping 101, which its trainer in {area:16624} takes on the village round."] = "Con una profesión aprendida, {npc:263664} también ofrece su Campismo 101, que su instructor en {area:16624} acepta durante la ronda por el pueblo.",
	-- ["{item:262668}: by the wind shrine south of {quest:92529}"] = "{item:262668}: junto al santuario del viento al sur de {quest:92529}",
	-- ["{item:263993}: {npc:257196}, west of the shrine's approach"] = "{item:263993}: {npc:257196}, al oeste del acceso al santuario",
	-- ["{npc:249363} keeps watch east of the grove. The {npc:251143} and Al'Aketh Converts gather just north of her; the {object:460002} rises further north: cast your Read Ley Line racial ability at it."] = "{npc:249363} vigila al este de la arboleda. {npc:251143} y los Conversos Al'Aketh ({npc:251160}) se reúnen justo al norte de ella; {object:460002} se alza más al norte: usa en ella tu habilidad racial de lectura de líneas ley.",
	-- ["{npc:250926} and {npc:251115}"] = "{npc:250926} y {npc:251115}",
	-- ["{npc:250926} prowl the woods just west of the grove; the Ursera Scavengers den further west, with {npc:251115}, the matriarch, at the back of the den."] = "{npc:250926} merodean por el bosque justo al oeste de la arboleda; los Carroñeros ursera tienen su guarida más al oeste, con {npc:251115}, la matriarca, al fondo.",
	-- ["{npc:251913}, beside her: Camping 101, blacksmiths"] = "{npc:251913}, a su lado: Campismo 101, herreros",
	-- ["{npc:251991}: Camping 101, tailors"] = "{npc:251991}: Campismo 101, sastres",
	-- ["{npc:251992}, on the south edge of the village: Camping 101, fishers"] = "{npc:251992}, en el borde sur del pueblo: Campismo 101, pescadores",
	-- ["{npc:251993}: Camping 101, leatherworkers"] = "{npc:251993}: Campismo 101, peleteros",
	-- ["{npc:252095} camps south of the Ursera den. The Al'Aketh thugs hold the camp south-west of her; {npc:256935} stands in its middle."] = "{npc:252095} acampa al sur de la guarida ursera. Los matones Al'Aketh ocupan el campamento al suroeste de ella; {npc:256935} está en el centro.",
	-- ["{npc:252377}: {npc:257196} waits at the {area:16629}"] = "{npc:252377}: {npc:257196} espera en {area:16629}",
	-- ["{npc:253590}, in the sanctum"] = "{npc:253590}, en el sagrario",
	-- ["{npc:254151}, {npc:258130} and {npc:258134} are north-east of {npc:257944}; {npc:253622} stands east of them. Haalien also drops a {quest:94490}."] = "{npc:254151}, {npc:258130} y {npc:258134} están al noreste de {npc:257944}; {npc:253622} está al este de ellos. Haalien también suelta {quest:94490}.",
	-- ["{npc:254588}: tame it with the {item:15908}"] = "{npc:254588}: domestícalo con la {item:15908}",
	-- ["{npc:255853} waits by the falls north-east of {area:16638}. {npc:258443} prowls the {area:16623} west of {area:16638}, by the road you take next."] = "{npc:255853} espera junto a la cascada al noreste de {area:16638}. {npc:258443} merodea por {area:16623} al oeste de {area:16638}, junto al camino que tomarás después.",
	-- ["{npc:257018}, at the south side of the village: Camping 101, {skill:129}"] = "{npc:257018}, en el lado sur del pueblo: Campismo 101, {skill:129}",
	-- ["{npc:257019}, west of {npc:251905}: Camping 101, alchemists"] = "{npc:257019}, al oeste de {npc:251905}: Campismo 101, alquimistas",
	-- ["{npc:257020}: Camping 101, enchanters"] = "{npc:257020}: Campismo 101, encantadores",
	-- ["{npc:257022}, beside her: Camping 101, miners"] = "{npc:257022}, a su lado: Campismo 101, mineros",
	-- ["{npc:257024}: Camping 101, skinners"] = "{npc:257024}: Campismo 101, desolladores",
	-- ["{npc:259084} stands beside the Skyborne Portal where the zeppelin lands. The portal takes you to {zone:1453}."] = "{npc:259084} está junto al portal Cielonato, donde aterriza el zepelín. El portal te lleva a {zone:1453}.",
	-- ["{npc:260628}, upstairs"] = "{npc:260628}, en el piso de arriba",
	-- ["{npc:263664}, alchemists: for {npc:257019}"] = "{npc:263664}, alquimistas: para {npc:257019}",
	-- ["{npc:263664}, blacksmiths: for {npc:251913}"] = "{npc:263664}, herreros: para {npc:251913}",
	-- ["{npc:263664}, enchanters: for {npc:257020}"] = "{npc:263664}, encantadores: para {npc:257020}",
	-- ["{npc:263664}, fishers: for {npc:251992}"] = "{npc:263664}, pescadores: para {npc:251992}",
	-- ["{npc:263664}, leatherworkers: for {npc:251993}"] = "{npc:263664}, peleteros: para {npc:251993}",
	-- ["{npc:263664}, miners: for {npc:257022}"] = "{npc:263664}, mineros: para {npc:257022}",
	-- ["{npc:263664}, skinners: for {npc:257024}"] = "{npc:263664}, desolladores: para {npc:257024}",
	-- ["{npc:263664}, tailors: for {npc:251991}"] = "{npc:263664}, sastres: para {npc:251991}",
	-- ["{npc:263664}, {skill:129}: for {npc:257018}"] = "{npc:263664}, {skill:129}: para {npc:257018}",
}
