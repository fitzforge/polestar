-- Spanish (Latin America) (esMX): the guide forever/alliance/human/01-elwynn-forest (forever/alliance/human/01-elwynn-forest.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Northshire Abbey
	-- {npc:823} Deputy Willem · {npc:197} Marshal McBride · {npc:951} Brother Paxton · {npc:247229} Daniel · {npc:196} Eagan Peltskinner
	["You start in front of the Abbey. {npc:823} stands at the foot of the steps, {npc:197} inside the hall, {npc:951} and {npc:247229} in the library to the right, {npc:196} outside the north-west corner."] = "Empiezas frente a la abadía. {npc:823} está al pie de las escaleras; {npc:197}, dentro del salón; {npc:951} y {npc:247229}, en la biblioteca a la derecha; {npc:196}, afuera, en la esquina noroeste.",
	-- {npc:197} Marshal McBride
	["{npc:197}, inside"] = "{npc:197}, adentro",
	-- {npc:459} Drusilla La Salle
	["{npc:459}, outside the Abbey"] = "{npc:459}, afuera de la abadía",

	-- Step 2: Wolves
	["Wolves"] = "Lobos",
	["Young Wolves and Timber Wolves roam the fields right around the Abbey."] = "Los Lobos jóvenes y los Lobos grises recorren los campos justo alrededor de la abadía.",

	-- Step 3: Deputy Willem
	-- {npc:198} Khelden Bremen
	["Mages: {npc:198}, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart."] = "Magos: {npc:198}, el instructor de magos, está arriba en la Abadía: sube por la escalera de adentro, la flecha no distingue los pisos.",
	-- {npc:823} Deputy Willem
	["{npc:823}, back at the Abbey steps"] = "{npc:823}, de vuelta en las escaleras de la abadía",

	-- Step 4: The kobold camp
	["The kobold camp"] = "El campamento kóbold",
	-- {npc:6} Kobold Vermin · {quest:91741} Nibbled-On Book
	["{npc:6} dig in the vineyards north-east of the Abbey. Now and then one drops a {quest:91741}: right-click it."] = "Los {npc:6} excavan en los viñedos al noreste de la abadía. De vez en cuando uno suelta {quest:91741}: haz clic derecho en él.",

	-- Step 5: Northshire Abbey
	["Inside"] = "Adentro",
	-- {npc:247229} Daniel
	["{npc:247229}, in the library; inside"] = "{npc:247229}, en la biblioteca; adentro",

	-- Step 6: Echo Ridge Mine: kill these as you meet them
	-- {area:34} Echo Ridge Mine
	["{area:34}: kill these as you meet them"] = "{area:34}: mata a estos según te los encuentres",
	-- {object:83763} Stolen Books · {quest:91741} Nibbled-On Book · {npc:951} Brother Paxton
	-- plural, as words: Kobold Workers = {npc:257} Kobold Worker
	["Follow the path north to the mine. Kobold Workers swarm outside it; every kobold in the valley can drop the {object:83763}.\nNow and then a kobold here drops a {quest:91741}: right-click it and hand it to {npc:951} on your next Abbey stop."] = "Sigue el sendero al norte hasta la mina. Los trabajadores kóbold pululan afuera; cualquier kóbold del valle puede soltar los {object:83763}.\nDe vez en cuando un kóbold de aquí suelta un {quest:91741}: haz clic derecho sobre él y entrégaselo a {npc:951} en tu próxima parada en la Abadía.",

	-- Step 7: Northshire Abbey
	-- {npc:248415} Tordrin Sternblade · {npc:198} Khelden Bremen
	["{npc:248415} stands behind the Abbey, by the stables. {npc:198}, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:248415} está detrás de la Abadía, junto a los establos. {npc:198}, el instructor de magos, está arriba en la Abadía: sube por la escalera de adentro, la flecha no distingue los pisos.",
	-- {npc:911} Llane Beshere
	["{npc:911}, the warrior trainer; inside"] = "{npc:911}, el instructor de guerreros; adentro",
	-- {npc:925} Brother Sammuel
	["{npc:925}, the paladin trainer"] = "{npc:925}, el instructor de paladines",
	-- {npc:248415} Tordrin Sternblade
	["{npc:248415}, by the Abbey"] = "{npc:248415}, junto a la abadía",
	-- {npc:915} Jorik Kerridan
	["{npc:915}, the rogue trainer"] = "{npc:915}, el instructor de pícaros",
	-- {npc:375} Priestess Anetta
	["{npc:375}, the priest trainer"] = "{npc:375}, la instructora de sacerdotes",
	-- {npc:198} Khelden Bremen
	["{npc:198}, the mage trainer, inside the Abbey"] = "{npc:198}, el instructor de magos, dentro de la abadía",

	-- Step 8: The Defias camp
	["The Defias camp"] = "El campamento Defias",
	-- plural, as words: Defias Thugs = {npc:38} Defias Thug
	["Defias Thugs camp in the clearing east of the Abbey and along the valley's east side."] = "Los Matones Defias acampan en el claro al este de la abadía y a lo largo del lado este del valle.",
	-- plural, as words: Red Burlap Bandanas = {item:752} Red Burlap Bandana
	["Red Burlap Bandanas"] = "Pañuelos de arpillera roja",
	-- {item:6785} Powers of the Void · {object:83763} Stolen Books
	["{item:6785}: the {object:83763} in the Defias camp"] = "{item:6785}: {object:83763} en el campamento Defias",

	-- Step 9: Deputy Willem
	["She stands by her cart at the vineyard east of the Abbey."] = "Está junto a su carreta en el viñedo al este de la abadía.",

	-- Step 10: The vineyards and Garrick Padfoot
	-- {npc:103} Garrick Padfoot
	["The vineyards and {npc:103}"] = "Los viñedos y {npc:103}",
	-- {npc:103} Garrick Padfoot
	["The crates of grapes lie in the vineyards behind the Defias. {npc:103} waits by the cabin at the east end of the valley."] = "Las cajas de uvas están en los viñedos detrás de los Defias. {npc:103} espera junto a la cabaña en el extremo este del valle.",

	-- Step 12: Kelsey Fargo
	-- {quest:91752} The Big Picture · {npc:248362} Shinyfinder Narf
	["She stands outside the mine entrance. Her next errand, {quest:91752}, sends you after {npc:248362} inside, a level 3 elite: the guide gives it from level 5, when he is two levels under you."] = "Está afuera de la entrada de la mina. Su siguiente encargo, {quest:91752}, te manda tras {npc:248362} adentro, un élite de nivel 3: la guía lo da desde el nivel 5, cuando está dos niveles por debajo de ti.",

	-- Step 13: The Big Picture
	-- {quest:91752} The Big Picture · {npc:248362} Shinyfinder Narf
	["From level 5: Kelsey's {quest:91752}. {npc:248362} (3, elite) is two levels under you then."] = "Desde el nivel 5: {quest:91752} de Kelsey. {npc:248362} (3, élite) está entonces dos niveles por debajo de ti.",
	-- {npc:247226} Kelsey Fargo
	["{npc:247226}, outside the mine"] = "{npc:247226}, afuera de la mina",

	-- Step 14: Inside Echo Ridge Mine
	-- {area:34} Echo Ridge Mine
	["Inside {area:34}"] = "Dentro de {area:34}",
	-- {npc:248362} Shinyfinder Narf · {quest:91741} Nibbled-On Book · {npc:951} Brother Paxton
	-- plural, as words: Kobold Laborers = {npc:80} Kobold Laborer
	["Kobold Laborers work the tunnels inside the mine. {npc:248362} waits down the second turn on the right.\nNow and then a Laborer drops a {quest:91741}: right-click it and hand it to {npc:951} at the Abbey after the mine.\nCareful: {npc:248362} (3) is elite: below level 5, leave him be."] = "Los obreros kóbold trabajan en los túneles dentro de la mina. {npc:248362} espera al fondo de la segunda curva a la derecha.\nDe vez en cuando un obrero suelta un {quest:91741}: haz clic derecho sobre él y entrégaselo a {npc:951} en la Abadía después de la mina.\nCuidado: {npc:248362} (3) es élite: por debajo del nivel 5, déjalo tranquilo.",
	-- {npc:80} Kobold Laborer · {area:34} Echo Ridge Mine
	["{npc:80} walks around {area:34}: look inside the circle on the map"] = "{npc:80} recorre {area:34}: busca dentro del círculo del mapa",

	-- Step 15: Shinyfinder Narf
	-- {npc:248362} Shinyfinder Narf
	["From level 5 {npc:248362}, a level 3 elite, is two levels under you: he waits down the second turn on the right inside the mine.\nCareful: clear the Laborers around him first and fight him at full health."] = "Desde el nivel 5, {npc:248362}, un élite de nivel 3, está dos niveles por debajo de ti: espera al fondo de la segunda curva a la derecha dentro de la mina.\nCuidado: limpia primero a los obreros a su alrededor y pelea con él con la salud llena.",

	-- Step 16: Northshire Abbey
	-- {npc:823} Deputy Willem
	["{npc:823}, at the Abbey steps"] = "{npc:823}, en la escalinata de la Abadía",
	-- {npc:375} Priestess Anetta · {npc:377} Priestess Josetta · {area:87} Goldshire
	["{npc:375}, the priest trainer: {npc:377} in {area:87} takes it"] = "{npc:375}, la instructora de sacerdotes: la recibe {npc:377} en {area:87}",
	-- {npc:952} Brother Neals
	["{npc:952}, upstairs"] = "{npc:952}, arriba",

	-- Step 17: Northshire Abbey
	-- {area:87} Goldshire
	["his kobold tracker shows the kobolds to click on the road to {area:87}"] = "su rastreador de kóbolds muestra los kóbolds en los que debes hacer clic en el camino a {area:87}",
	-- {npc:6774} Falkhaan Isenstrider
	["{npc:6774}, by the stables south of the Abbey"] = "{npc:6774}, junto a los establos al sur de la abadía",

	-- Step 19: Goldshire
	-- {area:87} Goldshire · {npc:240} Marshal Dughan · {npc:241} Remy "Two Times" · {npc:295} Innkeeper Farley · {npc:253} William Pestle · {quest:5624} Garments of the Light · {spell:613} Lesser Heal · {npc:377} Priestess Josetta
	["Follow the road south out of the valley to {area:87}. {npc:240} stands outside the smithy on the west side of the road, {npc:241} by the road south of it, and {npc:295} and {npc:253} in the Lion's Pride Inn across the road.\nPriests: {quest:5624} counts only {spell:613} (Rank 2). {npc:377} trains priests too: learn it from her now if you have not yet."] = "Sigue el camino al sur, saliendo del valle, hasta {area:87}. {npc:240} está afuera de la herrería, al oeste del camino, {npc:241} junto al camino al sur de ella, y {npc:295} y {npc:253} en la Posada Orgullo de León, al otro lado del camino.\nSacerdotes: para {quest:5624} solo cuenta {spell:613} (rango 2). {npc:377} también entrena a los sacerdotes: apréndelo con ella ahora si todavía no lo hiciste.",
	-- {npc:295} Innkeeper Farley
	["{npc:295}, inside"] = "{npc:295}, adentro",
	-- {npc:253} William Pestle
	["{npc:253}, inside"] = "{npc:253}, adentro",
	-- {npc:377} Priestess Josetta
	["{npc:377}, upstairs"] = "{npc:377}, arriba",
	-- {npc:377} Priestess Josetta · {npc:12423} Guard Roberts · {area:18} Crystal Lake
	["{npc:377}: heal {npc:12423} at {area:18}"] = "{npc:377}: sana a {npc:12423} en {area:18}",

	-- Step 22: Sam Sarsaparilla
	-- {npc:263399} Sam Sarsaparilla · {skill:129} First Aid · {area:87} Goldshire · {area:24} Northshire Abbey · {area:88} Eastvale Logging Camp · {zone:1453} Stormwind
	["{npc:263399} camps north-east of the inn. With a profession learned, he also offers its Camping 101, which its trainer takes: skinning, leatherworking and fishing on the lake shore, {skill:129} and blacksmithing in {area:87}, herbalism and alchemy back in {area:24}, tailoring at the {area:88}, mining, engineering and enchanting in {zone:1453}."] = "{npc:263399} acampa al noreste de la posada. Con una profesión aprendida, también ofrece su Campamento 101, que retoma su instructor: desuello, peletería y pesca en la orilla del lago, {skill:129} y herrería en {area:87}, herboristería y alquimia de vuelta en {area:24}, sastrería en {area:88}, minería, ingeniería y encantamiento en {zone:1453}.",
	-- {spell:1229451} Boosted Rest
	["Sit (/sit) by his campfire until you have {spell:1229451}"] = "Siéntate (/sit) junto a su fogata hasta tener {spell:1229451}",

	-- Step 23: Camping 101: Skinning
	-- {npc:6306} Helene Peltskinner · {skill:393} Skinning
	["{npc:6306} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:6306} la recibe cuando tu habilidad de {skill:393} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263399} Sam Sarsaparilla · {npc:6306} Helene Peltskinner
	["{npc:263399}: for {npc:6306} on the lake shore"] = "{npc:263399}: para {npc:6306} en la orilla del lago",

	-- Step 24: Camping 101: Leatherworking
	-- {npc:1632} Adele Fielder · {skill:165} Leatherworking
	["{npc:1632} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:1632} la recibe cuando tu habilidad de {skill:165} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1632} Adele Fielder
	["{npc:263399}: for {npc:1632} on the lake shore"] = "{npc:263399}: para {npc:1632} en la orilla del lago",

	-- Step 25: Camping 101: Fishing
	-- {npc:1651} Lee Brown · {skill:356} Fishing
	["{npc:1651} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:1651} la recibe cuando tu habilidad de {skill:356} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1651} Lee Brown
	["{npc:263399}: for {npc:1651} on the lake shore"] = "{npc:263399}: para {npc:1651} en la orilla del lago",

	-- Step 26: Camping 101: First Aid
	-- {npc:2329} Michelle Belle · {skill:129} First Aid
	["{npc:2329} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:2329} la recibe cuando tu habilidad de {skill:129} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263399} Sam Sarsaparilla · {npc:2329} Michelle Belle
	["{npc:263399}: for {npc:2329} in the Lion's Pride Inn"] = "{npc:263399}: para {npc:2329} en la Lion's Pride Inn",

	-- Step 27: Camping 101: Blacksmithing
	-- {npc:514} Smith Argus · {skill:164} Blacksmithing
	["{npc:514} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:514} la recibe cuando tu habilidad de {skill:164} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:263399} Sam Sarsaparilla · {npc:514} Smith Argus · {area:87} Goldshire
	["{npc:263399}: for {npc:514} at the {area:87} smithy"] = "{npc:263399}: para {npc:514} en la herrería de {area:87}",

	-- Step 28: Camping 101: Herbalism
	-- {npc:1218} Herbalist Pomeroy · {skill:182} Herbalism
	["{npc:1218} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:1218} la retoma cuando tu habilidad de {skill:182} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1218} Herbalist Pomeroy · {area:24} Northshire Abbey
	["{npc:263399}: for {npc:1218} in {area:24}"] = "{npc:263399}: para {npc:1218} en {area:24}",

	-- Step 29: Camping 101: Alchemy
	-- {npc:1215} Alchemist Mallory · {skill:171} Alchemy
	["{npc:1215} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:1215} la retoma cuando tu habilidad de {skill:171} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1215} Alchemist Mallory · {area:24} Northshire Abbey
	["{npc:263399}: for {npc:1215} in {area:24}"] = "{npc:263399}: para {npc:1215} en {area:24}",

	-- Step 30: Camping 101: Tailoring
	-- {npc:1103} Eldrin · {skill:197} Tailoring
	["{npc:1103} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:1103} la retoma cuando tu habilidad de {skill:197} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1103} Eldrin · {area:88} Eastvale Logging Camp
	["{npc:263399}: for {npc:1103} at the {area:88}"] = "{npc:263399}: para {npc:1103} en {area:88}",

	-- Step 31: Camping 101: Mining
	-- {npc:5513} Gelman Stonehand · {skill:186} Mining
	["{npc:5513} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:5513} la retoma cuando tu habilidad de {skill:186} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",
	-- {npc:263399} Sam Sarsaparilla · {npc:5513} Gelman Stonehand · {zone:1453} Stormwind · {object:28027} Dwarven District
	["{npc:263399}: for {npc:5513} in {zone:1453}'s {object:28027}"] = "{npc:263399}: para {npc:5513} en {object:28027} de {zone:1453}",

	-- Step 32: Camping 101: Engineering
	-- {npc:11026} Sprite Jumpsprocket · {skill:202} Engineering
	["{npc:11026} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11026} la retoma cuando tu habilidad de {skill:202} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",
	-- {npc:263399} Sam Sarsaparilla · {npc:11026} Sprite Jumpsprocket · {zone:1453} Stormwind · {object:28027} Dwarven District
	["{npc:263399}: for {npc:11026} in {zone:1453}'s {object:28027}"] = "{npc:263399}: para {npc:11026} en {object:28027} de {zone:1453}",

	-- Step 33: Camping 101: Enchanting
	-- {npc:11068} Betty Quin · {skill:333} Enchanting
	["{npc:11068} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11068} la retoma cuando tu habilidad de {skill:333} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",
	-- {npc:263399} Sam Sarsaparilla · {npc:11068} Betty Quin · {zone:1453} Stormwind
	["{npc:263399}: for {npc:11068} in {zone:1453}"] = "{npc:263399}: para {npc:11068} en {zone:1453}",

	-- Step 34: Helene Peltskinner
	["talk to the trainer"] = "habla con el instructor",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}, on the lake shore east of town; inside"] = "{npc:6306}, en la orilla del lago al este del pueblo; adentro",

	-- Step 35: Adele Fielder
	-- {npc:1632} Adele Fielder · {npc:6306} Helene Peltskinner
	["{npc:1632}, beside {npc:6306}"] = "{npc:1632}, junto a {npc:6306}",

	-- Step 36: The lake shore
	["The lake shore"] = "La orilla del lago",
	-- {npc:6306} Helene Peltskinner · {npc:383} Jason Mathers · {npc:1651} Lee Brown · {area:18} Crystal Lake
	["{npc:6306}, {npc:383} and {npc:1651} stand on the shore of {area:18} east of town."] = "{npc:6306}, {npc:383} y {npc:1651} están en la orilla de {area:18}, al este del pueblo.",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}: skinners only, the pelts are skinned; inside"] = "{npc:6306}: solo desolladores, las pieles se despellejan; adentro",

	-- Step 38: Crystal Lake
	-- plural, as words: Fishing Traps = {object:694772} Fishing Trap
	["The Fishing Traps sit along the west shore of the lake."] = "Las trampas ({object:694772}) están a lo largo de la orilla oeste del lago.",

	-- Step 39: Guard Roberts
	-- {npc:12423} Guard Roberts · {area:18} Crystal Lake · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	-- plural, as words: Fishing Traps = {object:694772} Fishing Trap
	["{npc:12423} kneels wounded by a tree on the west shore of {area:18}, among the Fishing Traps. Cast {spell:613} (Rank 2) on him, then {spell:1243}: Rank 1 of {spell:613} does not count. He walks off once both land and is back in about 3 minutes."] = "{npc:12423} está arrodillado y herido junto a un árbol en la orilla oeste de {area:18}, entre las trampas de pesca. Lánzale {spell:613} (rango 2) y luego {spell:1243}: el rango 1 de {spell:613} no cuenta. Se va cuando recibe ambos y regresa en unos 3 minutos.",
	-- {npc:12423} Guard Roberts
	["Heal and fortify {npc:12423}"] = "Sana y fortalece a {npc:12423}",

	-- Step 41: Crystal Lake: kill these as you meet them
	-- {area:18} Crystal Lake
	["{area:18}: kill these as you meet them"] = "{area:18}: mata a estos según te los encuentres",
	-- plural, as words: Murloc Streamrunners = {npc:735} Murloc Streamrunner · Junk Piles = {object:694785} Junk Pile
	["Murlocs and Murloc Streamrunners hold the east shore; the Junk Piles lie in their camp. Careful: the murlocs stand close together, so a fight easily pulls two or three at once: pull them one at a time from the edge of the camp, and don't chase one into the next group."] = "Los Múrlocs y los Correcorrientes múrloc ocupan la orilla este; los Junk Piles están en su campamento. Cuidado: los múrlocs están muy juntos, así que un combate fácilmente atrae a dos o tres a la vez: atráelos de uno en uno desde el borde del campamento y no persigas a uno hasta el siguiente grupo.",

	-- Step 43: Goldshire
	-- {npc:1430} Tomas · {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["{npc:1430} cooks in the inn's kitchen. {npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:1430} cocina en la cocina de la posada. {npc:377} (sacerdotes), {npc:328} (magos) y {npc:917} (pícaros) están arriba en la posada: sube por la escalera de adentro, la flecha no distingue los pisos.",
	-- {npc:1430} Tomas
	["{npc:1430}: Camping 101 asks you to learn it; below ground"] = "{npc:1430}: Campamento básico te pide aprenderla; bajo tierra",
	-- {npc:377} Priestess Josetta · {item:16605} Friar's Robes of the Light
	["{npc:377}, upstairs: {item:16605}"] = "{npc:377}, arriba: {item:16605}",

	-- Step 44: Michelle Belle
	-- {npc:2329} Michelle Belle
	["{npc:2329}, in the Lion's Pride Inn"] = "{npc:2329}, en la Lion's Pride Inn",

	-- Step 45: Smith Argus
	-- {npc:514} Smith Argus
	["{npc:514}, at the smithy across the road"] = "{npc:514}, en la herrería al otro lado del camino",

	-- Step 46: Herbalist Pomeroy
	-- {npc:1218} Herbalist Pomeroy · {area:87} Goldshire
	["{npc:1218}, north of {area:87}"] = "{npc:1218}, al norte de {area:87}",

	-- Step 47: Alchemist Mallory
	-- {npc:1215} Alchemist Mallory · {npc:1218} Herbalist Pomeroy
	["{npc:1215}, beside {npc:1218}"] = "{npc:1215}, junto a {npc:1218}",

	-- Step 48: Maybell Maclure
	-- {area:87} Goldshire · {area:64} Maclure Vineyards · {npc:251} Maybell Maclure
	["Follow the road south out of {area:87} to the {area:64}. {npc:251} waits by the house."] = "Sigue el camino hacia el sur fuera de {area:87} hasta {area:64}. {npc:251} espera junto a la casa.",

	-- Step 49: Tommy Joe Stonefield
	["He stands by the river west of the farm."] = "Está junto al río, al oeste de la granja.",

	-- Step 50: The Stonefield Farm
	["The Stonefield farm is west of the mine. Ma and \"Auntie\" Bernice stand by the house.\nShe sits inside the farmhouse."] = "La granja Pedregosa está al oeste de la mina. Ma y \"Tita\" Bernice están junto a la casa.\nElla está sentada dentro de la granja.",

	-- Step 51: Billy Maclure
	-- {area:64} Maclure Vineyards
	["Billy plays in the {area:64}, east of the mine."] = "Billy juega en {area:64}, al este de la mina.",

	-- Step 52: Elwynn Forest: kill these as you meet them
	-- {zone:1429} Elwynn Forest
	["{zone:1429}: kill these as you meet them"] = "{zone:1429}: mata a estos según te los encuentres",
	-- {object:694855} Overgrown Duskweed (no name in this language: may be words)
	-- plural, as words: Stonetusk Boars = {npc:113} Stonetusk Boar
	["{object:694855} grows in the fields around the vineyards and the Stonefield farm; Stonetusk Boars around them give the blood.\nStonetusk Boars graze between the vineyards and the farm."] = "{object:694855} crece en los campos alrededor de los viñedos y la granja Pedregosa; los jabalíes Colmipétreos de alrededor dan la sangre.\nLos jabalíes Colmipétreos pastan entre los viñedos y la granja.",
	-- {item:286215} Vial of Animal Blood
	-- plural, as words: Stonetusk Boars = {npc:113} Stonetusk Boar
	["{item:286215}: Stonetusk Boars"] = "{item:286215}: Jabalíes Colmipétreos",
	["Chunks of Boar Meat"] = "Trozos de carne de jabalí",

	-- Step 53: "Auntie" Bernice Stonefield
	["\"Auntie\" Bernice Stonefield"] = "\"Tita\" Bernice Pedregosa",

	-- Step 55: Maclure Vineyards: kill these as you meet them
	-- {area:64} Maclure Vineyards
	["{area:64}: kill these as you meet them"] = "{area:64}: mata a estos según te los encuentres",
	-- {npc:248464} Nimsy
	-- plural, as words: Kobold Miners = {npc:40} Kobold Miner
	["The mine is west of the vineyards. Kobold Miners and Tunnelers fill both levels; {npc:248464}, a named kobold, holds the picture book in the lower tunnels. {npc:248464} is elite: grouping up is advised."] = "La mina está al oeste de los viñedos. Los Mineros kóbold ({npc:40}) y los Tuneladores kóbold llenan ambos niveles; {npc:248464}, un kóbold con nombre, tiene el libro ilustrado en los túneles inferiores. {npc:248464} es de élite: se recomienda ir en grupo.",
	["Walk through the mine"] = "Recorre la mina",
	-- plural, as words: Large Candles = {item:772} Large Candle
	["Large Candles"] = "Velas grandes",

	-- Step 56: Maclure Vineyards: kill these as you meet them
	-- {npc:248464} Nimsy
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:248464} (level 6 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Son enemigos élite: se recomienda agruparse, busca gente con quien hacerlo. {npc:248464} (élite de nivel 6) requiere un grupo de 2. Sáltalo si vas solo: la ruta te hace recuperar la experiencia matando enemigos.",
	-- plural, as words: Lost Books = {item:248001} Lost Book · Kobold Miners = {npc:40} Kobold Miner
	["Lost Books: Kobold Miners and Tunnelers"] = "Libros perdidos: Mineros kóbold y Tuneladores kóbold",
	-- {npc:248464} Nimsy
	["Fun with Elementals: {npc:248464}"] = "Diversión con elementales: {npc:248464}",

	-- Step 57: Goldtooth
	-- {quest:87} Goldtooth · {area:57} Fargodeep Mine · {item:1972} Westfall Deed · {npc:248464} Nimsy · {npc:79} Narg the Taskmaster
	-- plural, as words: Defias Bandits = {npc:116} Defias Bandit
	["{quest:87} is inside the {area:57}, not on the hill above it: go in at the mouth and keep left to the back of the mine floor; don't take the stairs up. Defias Bandits around the vineyards drop a {item:1972} now and then: right-click it.\nCareful: {npc:248464} (6), a kobold deep in the mine, is elite, and {npc:79} (10, rare) walks the tunnels: pull the kobolds one at a time."] = "{quest:87} está dentro de {area:57}, no en la colina de arriba: entra por la boca y mantente a la izquierda hasta el fondo de la mina; no subas las escaleras. Los Bandidos Defias de los viñedos sueltan {item:1972} de vez en cuando: haz clic derecho en ella.\nCuidado: {npc:248464} (6), un kóbold en lo profundo de la mina, es élite, y {npc:79} (10, raro) recorre los túneles: atrae a los kóbolds de uno en uno.",
	-- {item:981} Bernice's Necklace
	["{item:981}; below ground"] = "{item:981}; bajo tierra",

	-- Step 58: Goldshire
	-- {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["{npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:377} (sacerdotes), {npc:328} (magos) y {npc:917} (pícaros) están arriba en la posada: sube por la escalera de adentro, la flecha no distingue los pisos.",
	-- {npc:279} Morgan Pestle · {zone:1453} Stormwind · {zone:1436} Westfall
	["{npc:279} in {zone:1453} takes it (the {zone:1436} guide)"] = "{npc:279} en {zone:1453} la recibe (la guía de {zone:1436})",

	-- Step 60: Level 8.39
	["Level 8.39"] = "Nivel 8.39",
	-- {quest:91775} Book Return
	["If you skipped {quest:91775}, grind here to level 8.39 to stay on the route's plan."] = "Si te saltaste {quest:91775}, mata enemigos aquí hasta el nivel 8.39 para seguir el plan de la ruta.",
	-- {npc:40} Kobold Miner
	["grind on {npc:40}"] = "farmea {npc:40}",

	-- Step 61: Class trainer
	["Class trainer"] = "Instructor de clase",

	-- Step 62: Shaman trainer
	["Shaman trainer"] = "Instructor de chamanes",
	-- {npc:257446} Teo Hammerstorm · {zone:1426} Dun Morogh · {area:87} Goldshire
	["{npc:257446} in {zone:1426}; {area:87} has no shaman trainer"] = "{npc:257446} en {zone:1426}; {area:87} no tiene instructor de chamanes",

	-- Step 63: Druid trainer
	["Druid trainer"] = "Instructor de druidas",
	-- {npc:5504} Sheldras Moontree · {zone:1453} Stormwind · {area:87} Goldshire
	["{npc:5504} in {zone:1453}; {area:87} has no druid trainer"] = "{npc:5504} en {zone:1453}; {area:87} no tiene instructor de druidas",

	-- Step 64: Jason Mathers
	-- {area:87} Goldshire · {npc:383} Jason Mathers
	["Head east out of {area:87} along the lake shore. {npc:383} stands on the shore north-east of town."] = "Sal de {area:87} hacia el este por la orilla del lago. {npc:383} está en la orilla al noreste del pueblo.",

	-- Step 65: Crystal Lake: kill these as you meet them
	-- {area:91} Tower of Azora · {npc:276180} Elder Finseer · {npc:261} Guard Thomas
	-- plural, as words: Prowlers = {npc:118} Prowler
	["The murlocs on the east shore drop the kelp. Skinners: Gray Forest Wolves roam the woods between the lake and the {area:91}; Prowlers further east give pelts too.\nCareful: {npc:276180}, a level 11 rare murloc, walks the river by {npc:261}' bridge, east of the Prowlers' woods: leave him be."] = "Los múrlocs de la orilla este sueltan el alga. Desolladores: los Lobos grisáceos del bosque recorren el bosque entre el lago y {area:91}; los Merodeadores, más al este, también dan pieles.\nCuidado: {npc:276180}, un múrloc raro de nivel 11, recorre el río junto al puente de {npc:261}, al este del bosque de los Merodeadores: déjalo en paz.",
	-- plural, as words: Crystal Kelp Fronds = {item:1256} Crystal Kelp Frond
	["Crystal Kelp Fronds"] = "Hojas de alga de cristal",

	-- Step 66: The Tower of Azora
	-- {area:91} Tower of Azora
	["The {area:91}"] = "{area:91}",
	-- {npc:248242} Hamish Bergwort · {npc:248248} Blixie Fitzwink
	["{npc:248242} and {npc:248248} stand at the foot of the tower."] = "{npc:248242} y {npc:248248} están al pie de la torre.",

	-- Step 67: The bridge
	["The bridge"] = "El puente",
	-- {npc:261} Guard Thomas · {npc:248265} Ormin Pelford
	["{npc:261} guards the bridge on the road east; {npc:248265} stands just across it."] = "{npc:261} vigila el puente en el camino al este; {npc:248265} está justo al otro lado.",

	-- Step 68: Downstream and Princess
	-- {quest:91733} Downstream · {npc:330} Princess
	["{quest:91733} and {npc:330}"] = "{quest:91733} y {npc:330}",
	-- {item:247813} Waterlogged Saw · {npc:330} Princess · {area:62} Brackwell Pumpkin Patch · {npc:390} Porcine Entourage · {npc:261} Guard Thomas · {npc:248278} Croaky
	-- plural, as words: Young Forest Bears = {npc:822} Young Forest Bear · Prowlers = {npc:118} Prowler
	["The {item:247813}, Axe and Toolbox lie in the river south of the bridge. {npc:330}, a big boar, roots in the {area:62} west of the river with her {npc:390}: pull the piglets away first. Kill Young Forest Bears on the way; the Prowlers (level 9-10) wait for the walk back to {npc:261}, after the logging camp and the mine. Careful: {npc:248278} is a level 11 elite on the murloc shore. Only go for his head with a group; otherwise leave him: it's optional."] = "{item:247813}, el hacha y la caja de herramientas están en el río al sur del puente. {npc:330}, una jabalina grande, hoza en {area:62}, al oeste del río, con su {npc:390}: aleja primero a los cerditos. Mata osos del bosque jóvenes por el camino; los merodeadores (nivel 9-10) esperan al regreso con {npc:261}, después del campamento maderero y la mina. Cuidado: {npc:248278} es un élite de nivel 11 en la orilla de los múrlocs. Ve por su cabeza solo con grupo; si no, déjalo: es opcional.",

	-- Step 69: Croaky
	-- {npc:248278} Croaky · {quest:91740} Croaky's Head
	["{npc:248278} is a level 11 elite on the murloc shore south of the bridge: grouping up is encouraged, look for people to do it with. {quest:91740} needs a group of 2. Skip it if you are alone: the route has you grind the XP back. Right-click the head for its quest."] = "{npc:248278} es un élite de nivel 11 en la orilla de los múrlocs, al sur del puente: se recomienda agruparse, busca gente con quien hacerlo. {quest:91740} requiere un grupo de 2. Sáltalo si vas solo: la ruta te hace recuperar la experiencia matando enemigos. Haz clic derecho en la cabeza para su misión.",

	-- Step 71: Level 8.85
	["Level 8.85"] = "Nivel 8.85",
	-- {quest:91740} Croaky's Head
	["If you skipped {quest:91740}, grind here to level 8.85 to stay on the route's plan."] = "Si te saltaste {quest:91740}, mata enemigos aquí hasta el nivel 8.85 para seguir el plan de la ruta.",
	-- {npc:1922} Gray Forest Wolf
	["grind on {npc:1922}"] = "farmea {npc:1922}",

	-- Step 73: The Eastvale Logging Camp
	-- {area:88} Eastvale Logging Camp
	["The {area:88}"] = "{area:88}",
	-- {area:86} Stone Cairn Lake
	["The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it.\nCareful: Elmpaw, a level 12 elite gnoll, walks the woods and hills from the logging camp north to {area:86} and the gnoll camps: keep clear of him when you see him coming."] = "El campamento está al noreste del puente. Los fardos de madera están alrededor del campamento y en el bosque al norte.\nCuidado: Elmpaw, un gnoll élite de nivel 12, recorre el bosque y las colinas desde el campamento maderero al norte hasta {area:86} y los campamentos gnoll: aléjate de él cuando lo veas venir.",
	-- {npc:278} Sara Timberlain
	["{npc:278}, inside"] = "{npc:278}, adentro",

	-- Step 74: A half-eaten body
	["It lies by the river north-west of the logging camp."] = "Está junto al río, al noroeste del campamento maderero.",

	-- Step 75: Stone Cairn Lake
	-- {area:86} Stone Cairn Lake · {object:56} Rolf's corpse · {npc:6866} Defias Bodyguard
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard · Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Defias Rogue Wizards camp on the shores of {area:86}; they drop the Red Linen Bandanas too. {object:56} lies in the murloc village on the north-east shore.\nCareful: the Rogue Wizards cast from range and a {npc:6866} (10) walks the shore with them: pull them one at a time."] = "Los Zahoríes bribones de Defias acampan en las orillas de {area:86}; también sueltan los Pañuelos de lino rojo. {object:56} está en la aldea múrloc de la orilla noreste.\nCuidado: los Zahoríes bribones lanzan hechizos a distancia y un {npc:6866} (10) recorre la orilla con ellos: atráelos de uno en uno.",
	-- plural, as words: Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Red Linen Bandanas"] = "Pañuelos de lino rojo",

	-- Step 76: The gnoll camps
	["The gnoll camps"] = "Los campamentos gnoll",
	-- {area:86} Stone Cairn Lake · {quest:91725} Stolen Enchanting Supplies
	["Riverpaw gnolls camp in the hills west of {area:86}; the {quest:91725} lie in their camps."] = "Los gnolls Zarparrío acampan en las colinas al oeste de {area:86}; {quest:91725} están en sus campamentos.",

	-- Step 77: The Jasperlode Mine's entrance
	-- {quest:76} The Jasperlode Mine
	["{quest:76}'s entrance"] = "La entrada de {quest:76}",

	-- Step 78: Jasperlode Mine: kill these as you meet them
	-- {area:54} Jasperlode Mine
	["{area:54}: kill these as you meet them"] = "{area:54}: mata a estos según te los encuentres",
	-- {item:247816} Mining Tools · {npc:471} Mother Fang · {npc:248474} Geosculptor Yip
	-- plural, as words: Kobold Geomancers = {npc:476} Kobold Geomancer · Mine Spiders = {npc:43} Mine Spider
	["The mine is south-west of the gnoll camps. {item:247816} lie near the entrance; Kobold Geomancers hold the tunnels.\nCareful: {npc:471} (7-10), the Mine Spiders (7-9) and {npc:248474} (7) are elites deep in the mine: pull the kobolds one at a time near the entrance and back out if an elite comes; they're easier with a friend."] = "La mina está al suroeste de los campamentos gnoll. {item:247816} están cerca de la entrada; los Geománticos kóbold ocupan los túneles.\nCuidado: {npc:471} (7-10), las Arañas de mina (7-9) y {npc:248474} (7) son élites en lo profundo de la mina: atrae a los kóbolds de uno en uno cerca de la entrada y retírate si viene un élite; son más fáciles con un amigo.",
	["Walk into the mine"] = "Entra en la mina",
	-- {npc:476} Kobold Geomancer · {area:54} Jasperlode Mine
	["{npc:476} walks around {area:54}: look inside the circle on the map"] = "{npc:476} recorre {area:54}: busca dentro del círculo del mapa",

	-- Step 79: The Tower of Azora
	["Follow the hills south to the tower."] = "Sigue las colinas hacia el sur hasta la torre.",

	-- Step 80: Guard Thomas
	-- {area:91} Tower of Azora
	-- plural, as words: Prowlers = {npc:118} Prowler · Young Forest Bears = {npc:822} Young Forest Bear
	["Follow the road east past the {area:91} to the bridge. Finish the Prowlers and Young Forest Bears around the river south of it."] = "Sigue el camino al este, pasando {area:91}, hasta el puente. Termina los merodeadores y osos del bosque jóvenes alrededor del río, al sur del puente.",

	-- Step 82: Eldrin
	-- {npc:1103} Eldrin
	["{npc:1103}, at the logging camp"] = "{npc:1103}, en el campamento maderero",

	-- Step 83: Stone Cairn Lake
	-- {npc:6866} Defias Bodyguard
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["North-east of the logging camp. Defias Rogue Wizards camp on the shores of the lake.\nCareful: the Rogue Wizards cast from range and a {npc:6866} (10) walks the shore with them: pull them one at a time."] = "Al noreste del campamento maderero. Los Zahoríes bribones de Defias acampan en las orillas del lago.\nCuidado: los Zahoríes bribones lanzan hechizos a distancia y un {npc:6866} (10) recorre la orilla con ellos: atráelos de uno en uno.",

	-- Step 84: The Tower of Azora
	["Follow the hills south to the tower, on the road west."] = "Sigue las colinas hacia el sur hasta la torre, en el camino al oeste.",

	-- Step 85: Goldshire
	-- {area:87} Goldshire · {npc:6306} Helene Peltskinner · {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["Follow the road west back to {area:87}; {npc:6306} stands on the lake shore before town. {npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "Sigue el camino al oeste de vuelta a {area:87}; {npc:6306} está en la orilla del lago antes del pueblo. {npc:377} (sacerdotes), {npc:328} (magos) y {npc:917} (pícaros) están arriba en la posada: sube por la escalera de adentro, la flecha no distingue los pisos.",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}, inside"] = "{npc:6306}, adentro",
	-- {npc:240} Marshal Dughan
	["{npc:240}, while William brews"] = "{npc:240}, mientras William prepara la poción",
	-- {npc:514} Smith Argus · {npc:1416} Grimand Elmore · {zone:1453} Stormwind · {zone:1436} Westfall
	["{npc:514}, at the smithy beside Dughan: {npc:1416} in {zone:1453} takes it (the {zone:1436} guide)"] = "{npc:514}, en la herrería junto a Dughan: la recibe {npc:1416} en {zone:1453} (la guía de {zone:1436})",
	-- {npc:253} William Pestle
	["{npc:253}, back in the inn"] = "{npc:253}, de vuelta en la posada",
	-- {npc:377} Priestess Josetta · {npc:376} High Priestess Laurena · {zone:1453} Stormwind
	["{npc:377}: {npc:376} in {zone:1453} takes it"] = "{npc:377}: la recibe {npc:376} en {zone:1453}",
	-- {npc:328} Zaldimar Wefhellt · {npc:5497} Jennea Cannon · {zone:1453} Stormwind
	["{npc:328}: {npc:5497} in {zone:1453} takes it"] = "{npc:328}: la recibe {npc:5497} en {zone:1453}",
	-- {npc:6121} Remen Marcot · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind
	["{npc:6121}: {npc:6122} in {zone:1453} takes it"] = "{npc:6121}: la recibe {npc:6122} en {zone:1453}",

	-- Step 87: Jennea Cannon
	-- {area:87} Goldshire · {zone:1453} Stormwind · {npc:5497} Jennea Cannon · {object:2101} Mage Quarter · {quest:1861} Mirror Lake
	["Follow the road north from {area:87} into {zone:1453}. {npc:5497} stands in the Wizard's Sanctum, the tower of the {object:2101}; she gives you a flask for the {quest:1861} waterfall."] = "Sigue el camino hacia el norte desde {area:87} hasta {zone:1453}. {npc:5497} está en el Wizard's Sanctum, la torre de {object:2101}; te da un frasco para la cascada de {quest:1861}.",

	-- Step 89: Gakin the Darkbinder
	-- {area:87} Goldshire · {zone:1453} Stormwind · {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter
	["Follow the road north from {area:87} into {zone:1453}. {npc:6122} waits in the cellar of the {object:2164}, in the {object:2101}."] = "Sigue el camino hacia el norte desde {area:87} hasta {zone:1453}. {npc:6122} espera en el sótano de {object:2164}, en {object:2101}.",

	-- Step 90: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Ya que estás aquí: aprende Bastones con {npc:11867} ({object:2096}, 10 de plata); un bastón tiene más estadísticas de hechizo que un arma de una mano mientras subes de nivel.",

	-- Step 91: Mirror Lake
	-- {quest:1861} Mirror Lake · {zone:1453} Stormwind · {zone:1436} Westfall
	["The {quest:1861} waterfall is south-west of {zone:1453}'s main gate, on the way west to {zone:1436}."] = "La cascada de {quest:1861} está al suroeste de la puerta principal de {zone:1453}, de camino al oeste hacia {zone:1436}.",

	-- Step 92: Surena Caledon
	-- {area:87} Goldshire · {area:62} Brackwell Pumpkin Patch · {npc:881} Surena Caledon
	["Head back out through {area:87} and east along the road to the {area:62}. {npc:881} (level 9) stands by its farmhouse."] = "Regresa por {area:87} y hacia el este por el camino hasta {area:62}. {npc:881} (nivel 9) está junto a la granja.",

	-- Step 93: The Binding
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {area:1519} Stormwind · {object:2101} Mage Quarter
	["{npc:6122} and the summoning circle are in the cellar of the {object:2164}, in {area:1519}'s {object:2101}."] = "{npc:6122} y el círculo de invocación están en el sótano de la {object:2164}, en {object:2101} de {area:1519}.",
	["Subdue the voidwalker"] = "Somete al abisario",

	-- Step 94: Back to Elwynn Forest
	-- {zone:1429} Elwynn Forest
	["Back to {zone:1429}"] = "De vuelta a {zone:1429}",

	-- Step 95: Taming the Beast
	-- {npc:251507} Josephine Carson · {area:87} Goldshire · {item:266158} Taming Rod · {area:64} Maclure Vineyards · {area:18} Crystal Lake
	-- plural, as words: Rockhide Boars = {npc:524} Rockhide Boar · Young Forest Bears = {npc:822} Young Forest Bear
	["{npc:251507} stands with the {area:87} trainers. Each of her quests comes with a {item:266158} for the beast she names, and the rod goes back to her. Rockhide Boars and Young Forest Bears roam the hills south of the {area:64}, Gray Forest Wolves the woods east of {area:18}."] = "{npc:251507} está con los instructores de {area:87}. Cada una de sus misiones viene con {item:266158} para la bestia que indica, y la vara vuelve a ella. Los jabalíes Pielroca y los osos del bosque jóvenes recorren las colinas al sur de {area:64}; los lobos grisáceos del bosque, el bosque al este de {area:18}.",
	-- {npc:524} Rockhide Boar · {item:266158} Taming Rod
	-- was: ["{npc:524}: tame it with the {item:15908}"] = "{npc:524}: domestícalo con {item:15908}"
	["{npc:524}: tame it with the {item:266158}"] = "{npc:524}: domestícalo con {item:266158}",
	-- {npc:524} Rockhide Boar
	["Tame {npc:524}"] = "Doma un {npc:524}",
	-- {npc:1922} Gray Forest Wolf · {item:266158} Taming Rod
	-- was: ["{npc:1922}: tame it with the {item:15908}"] = "{npc:1922}: domestícalo con {item:15908}"
	["{npc:1922}: tame it with the {item:266158}"] = "{npc:1922}: domestícalo con {item:266158}",
	-- {npc:1922} Gray Forest Wolf
	["Tame {npc:1922}"] = "Doma un {npc:1922}",
	-- {npc:822} Young Forest Bear · {item:266158} Taming Rod
	-- was: ["{npc:822}: tame it with the {item:15908}"] = "{npc:822}: domestícalo con {item:15908}"
	["{npc:822}: tame it with the {item:266158}"] = "{npc:822}: domestícalo con {item:266158}",
	-- {npc:822} Young Forest Bear
	["Tame {npc:822}"] = "Doma un {npc:822}",
	-- {npc:258930} Isaac Chan · {spell:5149} Beast Training
	["{npc:258930}, beside her: {spell:5149}"] = "{npc:258930}, a su lado: {spell:5149}",

	-- Step 96: Maybell Maclure
	-- {area:64} Maclure Vineyards
	["South down the road to the {area:64}."] = "Al sur por el camino hasta {area:64}.",

	-- Step 97: The Stonefield Farm
	-- {npc:894} Homer Stonefield · {quest:91736} Applejack Still
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["{npc:894} sells the Shiny Red Apples for the {quest:91736}. Apples looted from kobolds and crates count too: the purchase ticks itself once you have four."] = "{npc:894} vende las manzanas rojas brillantes para {quest:91736}. Las manzanas saqueadas de kóbolds y cajas también cuentan: la compra se marca sola cuando tienes cuatro.",
	-- {npc:894} Homer Stonefield · {quest:91736} Applejack Still
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["Shiny Red Apples, from {npc:894}, for the {quest:91736}"] = "Manzanas rojas lustrosas, de {npc:894}, para {quest:91736}",

	-- Step 98: The Applejack Still
	-- {quest:91736} Applejack Still
	["The {quest:91736}"] = "{quest:91736}",
	-- {quest:91736} Applejack Still · {area:120} Westbrook Garrison · {item:247824} Thunder Applejack · {npc:955} Sergeant De Vries
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["The {quest:91736} stands north of the {area:120}. Click it with four Shiny Red Apples in your bags: it takes them and gives you a {item:247824} on the spot (the quest never shows in your quest log). Keep the Applejack for {npc:955}: don't drink it."] = "{quest:91736} está al norte de {area:120}. Haz clic en él con cuatro manzanas rojas brillantes en tus bolsas: se las queda y te da un {item:247824} en el acto (la misión nunca aparece en tu registro). Guarda el licor de manzana para {npc:955}: no te lo bebas.",
	-- {item:247824} Thunder Applejack
	["{item:247824}, from the still"] = "{item:247824}, del alambique",

	-- Step 99: Westbrook Garrison
	-- {area:120} Westbrook Garrison · {zone:1436} Westfall · {npc:963} Deputy Rainer · {npc:955} Sergeant De Vries · {quest:91738} An Apple Treat · {item:247824} Thunder Applejack
	["Follow the road south to the {area:120}, on the way into {zone:1436}. {npc:963} stands outside the barracks; {npc:955} stands inside. He has {quest:91738} only while you carry the {item:247824}: talk to him and it goes straight to the hand-in."] = "Sigue el camino al sur hasta {area:120}, a la entrada de {zone:1436}. {npc:963} está afuera del cuartel; {npc:955}, adentro. Solo tiene {quest:91738} mientras llevas el {item:247824}: háblale y pasa directo a la entrega.",
	-- {npc:963} Deputy Rainer · {npc:234} Gryan Stoutmantle · {area:108} Sentinel Hill
	["{npc:963}: for {npc:234} at {area:108}"] = "{npc:963}: para {npc:234} en {area:108}",

	-- Step 100: Sergeant De Vries
	-- {npc:955} Sergeant De Vries · {item:247824} Thunder Applejack
	["{npc:955}: he wants your {item:247824}; inside"] = "{npc:955}: quiere tu {item:247824}; adentro",

	-- Step 101: Forest's Edge
	-- {zone:1436} Westfall
	-- plural, as words: Riverpaw Runts = {npc:97} Riverpaw Runt
	["Riverpaw Runts and Outrunners hold the hills south of the garrison, along the {zone:1436} border."] = "Los cachorros y avanzados Zarparrío ocupan las colinas al sur de la guarnición, a lo largo de la frontera con {zone:1436}.",
	-- plural, as words: Painted Gnoll Armbands = {item:782} Painted Gnoll Armband
	["Painted Gnoll Armbands"] = "Bandas gnoll pintadas",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back south to the {area:120}, by the road to {zone:1436}. {npc:963} stands outside the barracks, {npc:955} beside him."] = "Regresa al sur hasta {area:120}, junto al camino a {zone:1436}. {npc:963} está afuera del cuartel, con {npc:955} a su lado.",
	-- ["Back to the Cathedral of Light."] = "De vuelta a la Cathedral of Light.",
	-- ["Back to {npc:6122}. Use the {item:6928} at the summoning circle in the {object:2164}'s cellar and defeat the voidwalker it calls."] = "Regresa con {npc:6122}. Usa {item:6928} en el círculo de invocación del sótano de {object:2164} y derrota al abisario que convoca.",
	-- ["Bait ingredients"] = "Ingredientes para el cebo",
	-- ["Boar meat"] = "Carne de jabalí",
	-- ["Defias Rogue Wizards camp on the shores of {area:86}; they drop the Red Linen Bandanas too. {object:56} lies in the murloc village on the north-east shore."] = "Los Zahoríes bribones de Defias acampan en las orillas de {area:86}; también sueltan los Pañuelos de lino rojo. {object:56} está en la aldea múrloc de la orilla noreste.",
	-- ["Follow the path north to the mine. Kobold Workers swarm outside it; every kobold in the valley can drop the {object:83763}."] = "Sigue el sendero hacia el norte hasta la mina. Los Trabajadores kóbold pululan afuera; cualquier kóbold del valle puede soltar {object:83763}.",
	-- ["Follow the road east past the {area:91} to the bridge."] = "Sigue el camino hacia el este pasando {area:91} hasta el puente.",
	-- ["Follow the road north from {area:87} into {zone:1453}. {npc:6171} and {npc:6173} are in the Cathedral of Light; {npc:6174} stands in {object:2100} and asks for ten {item:2589} (humanoids drop it; the Auction House sells it)."] = "Sigue el camino hacia el norte desde {area:87} hasta {zone:1453}. {npc:6171} y {npc:6173} están en la Cathedral of Light; {npc:6174} está en {object:2100} y pide diez de {item:2589} (lo sueltan los humanoides; la casa de subastas lo vende).",
	-- ["Follow the road south out of the valley to {area:87}. {npc:240} stands outside the smithy on the west side of the road, {npc:241} by the road south of it, and {npc:295} and {npc:253} in the Lion's Pride Inn across the road."] = "Sigue el camino al sur, saliendo del valle, hasta {area:87}. {npc:240} está afuera de la herrería, al oeste del camino, {npc:241} junto al camino al sur de ella, y {npc:295} y {npc:253} en la Posada Orgullo de León, al otro lado del camino.",
	-- ["Follow the road south out of the valley to {area:87}. {npc:295} is in the Lion's Pride Inn; {npc:240} stands outside the smithy across the road, {npc:253} at the inn's front and {npc:241} by the road south of it."] = "Sigue el camino hacia el sur fuera del valle hasta {area:87}. {npc:295} está en la Lion's Pride Inn; {npc:240} está afuera de la herrería, al otro lado del camino; {npc:253}, frente a la posada; y {npc:241}, junto al camino, al sur.",
	-- ["Follow the road west back to {area:87}."] = "Sigue el camino hacia el oeste de regreso a {area:87}.",
	-- ["Follow the road west back to {area:87}; {npc:6306} and Jason stand on the lake shore before town."] = "Sigue el camino hacia el oeste de regreso a {area:87}; {npc:6306} y Jason están en la orilla del lago antes del pueblo.",
	-- ["Follow the road west past Westbrook into {zone:1436}, then south along it to {area:108}. {npc:523}, the gryphon master, stands on the hill."] = "Sigue el camino hacia el oeste pasando Arroyoeste hasta {zone:1436} y luego hacia el sur por él hasta {area:108}. {npc:523}, el maestro de grifos, está en la colina.",
	-- ["Follow the road west to the {area:120}, on the way into {zone:1436}. {npc:963} stands outside the barracks."] = "Sigue el camino al oeste hasta {area:120}, de camino a {zone:1436}. {npc:963} está fuera de los cuarteles.",
	-- ["From the {quest:2998} he gives you"] = "Del {quest:2998} que te da",
	-- ["Head back out through {area:87} and east to {area:86}. {npc:6172} lies south of the lake: use the {item:6866} on him. The Defias Rogue Wizards around him carry the {item:6846}."] = "Regresa por {area:87} y al este hasta {area:86}. {npc:6172} yace al sur del lago: usa {item:6866} en él. Los Magos renegados Defias a su alrededor llevan el {item:6846}.",
	-- ["Head north-west across the fields to the {quest:91736}, north of the {area:120}. Hand it four Shiny Red Apples for a {item:247824}."] = "Dirígete al noroeste a través de los campos hasta {quest:91736}, al norte de {area:120}. Dale cuatro Manzanas rojas lustrosas para obtener {item:247824}.",
	-- ["If you skipped {quest:91752}, grind here to level 5.48 to stay on the route's plan."] = "Si te saltaste {quest:91752}, mata enemigos aquí hasta el nivel 5.48 para seguir el plan de la ruta.",
	-- ["If you skipped {quest:91752}, grind here to level 5.77 to stay on the route's plan."] = "Si te saltaste {quest:91752}, mata enemigos aquí hasta el nivel 5.77 para seguir el plan de la ruta.",
	-- ["Kobold Laborers work the tunnels inside the mine. {npc:248362} waits down the second turn on the right."] = "Los Obreros kóbold trabajan en los túneles dentro de la mina. {npc:248362} espera al fondo de la segunda curva a la derecha.",
	-- ["Kobold Laborers work the tunnels inside the mine. {npc:248362} waits down the second turn on the right.\nCareful: {npc:248362} (3) is elite: leave him unless you have a friend."] = "Los Obreros kóbold trabajan en los túneles dentro de la mina. {npc:248362} espera al fondo de la segunda curva a la derecha.\nCuidado: {npc:248362} (3) es élite: déjalo a menos que tengas un amigo.",
	-- ["Leave {zone:1453} by the main gate. The {quest:1861} waterfall is south-west of the gates, on the way west to {zone:1436}: fill {item:7207} at its base."] = "Sal de {zone:1453} por la puerta principal. La cascada de {quest:1861} está al suroeste de las puertas, de camino al oeste hacia {zone:1436}: llena {item:7207} en su base.",
	-- ["Level 5.48"] = "Nivel 5.48",
	-- ["Level 5.77"] = "Nivel 5.77",
	-- ["Murloc Foragers and Lurkers line the river south of the bridge. {npc:473}, a Defias, walks the {area:62} west of it. Finish the Prowlers and Young Forest Bears on the way."] = "Los Batidores múrloc y los Rondadores múrloc ocupan el río al sur del puente. {npc:473}, un Defias, recorre {area:62}, al oeste. Termina con los Merodeadores y los Osos del bosque jóvenes por el camino.",
	-- ["Murloc Foragers and Lurkers line the river south of the bridge. {npc:473}, a Defias, walks the {area:62} west of it. Finish the Prowlers and Young Forest Bears on the way. {npc:248278} roams the murloc shore too: right-click the head it drops. {npc:248278} is elite: grouping up is advised."] = "Los Batidores múrloc y los Rondadores múrloc ocupan el río al sur del puente. {npc:473}, un Defias, recorre {area:62}, al oeste. Termina con los Merodeadores y los Osos del bosque jóvenes por el camino. {npc:248278} también ronda la orilla de los múrlocs: haz clic derecho en la cabeza que suelta. {npc:248278} es élite: se recomienda ir en grupo.",
	-- ["Murlocs and Murloc Streamrunners hold the east shore; the Junk Piles lie in their camp."] = "Los Múrlocs y los Correcorrientes múrloc ocupan la orilla este; los Junk Piles están en su campamento.",
	-- ["Murlocs and the Collector"] = "Múrlocs y el Coleccionista",
	-- ["North-east of the logging camp. Defias Rogue Wizards camp on the shores of the lake."] = "Al noreste del campamento maderero. Los Zahoríes bribones de Defias acampan en las orillas del lago.",
	-- ["Ride back out through {area:87} and east along the road to the {area:62}. {npc:881} (level 9) stands by its farmhouse."] = "Cabalga de vuelta por {area:87} y hacia el este por el camino hasta {area:62}. {npc:881} (nivel 9) está junto a la casa de la granja.",
	-- ["Ride back out through {area:87} and east along the road to the {area:62}. {quest:1688} (level 9) stands by its farmhouse."] = "Cabalga de vuelta por {area:87} y hacia el este por el camino hasta {area:62}. {quest:1688} (nivel 9) está junto a la casa de la granja.",
	-- ["Ride back out through {area:87} and east to {area:86}. {npc:6172} lies south of the lake: use the {item:6866} on him. The Defias Rogue Wizards around him carry the {item:6846}."] = "Cabalga de vuelta por {area:87} y hacia el este hasta {area:86}. {npc:6172} yace al sur del lago: usa {item:6866} en él. Los Zahoríes bribones de Defias de alrededor llevan {item:6846}.",
	-- ["Riverpaw Runts and Outrunners hold the hills south of the garrison, along the {zone:1436} border. {npc:100}, a level 12 gnoll, walks among them and carries the {item:1307}: right-click it."] = "Los Cachorros Zarparrío y los Avanzados Zarparrío ocupan las colinas al sur de la guarnición, a lo largo de la frontera con {zone:1436}. {npc:100}, un gnoll de nivel 12, camina entre ellos y lleva {item:1307}: haz clic derecho en él.",
	-- ["She sits inside the farmhouse."] = "Está sentada dentro de la casa de la granja.",
	-- ["She stands outside the mine entrance. {npc:248362}, inside, is elite: grouping up is advised."] = "Está afuera de la entrada de la mina. {npc:248362}, adentro, es de élite: se recomienda ir en grupo.",
	-- ["Speak with {npc:1430}"] = "Habla con {npc:1430}",
	-- ["Stonetusk Boars graze between the vineyards and the farm."] = "Los Jabalíes Colmipétreos pastan entre los viñedos y la granja.",
	-- ["The Stonefield farm is west of the mine. Ma and \"Auntie\" Bernice stand by the house."] = "La granja Pedregosa está al oeste de la mina. La vieja Pedregosa y \"Tita\" Bernice están junto a la casa.",
	-- ["The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it."] = "El campamento está al noreste del puente. Los Fardos de madera están alrededor del campamento y en el bosque al norte.",
	-- ["The mine is south-west of the gnoll camps. {item:247816} lie near the entrance; Kobold Geomancers hold the tunnels."] = "La mina está al suroeste de los campamentos gnoll. {item:247816} están cerca de la entrada; los Geománticos kóbold ocupan los túneles.",
	-- ["The murloc camp"] = "El campamento múrloc",
	-- ["The {item:247813}, Axe and Toolbox lie in the river south of the bridge. {npc:330}, a big boar, roots in the {area:62} west of the river with her {npc:390}: pull the piglets away first. Kill Prowlers and Young Forest Bears on the way."] = "{item:247813}, el hacha y la caja de herramientas están en el río al sur del puente. {npc:330}, una jabalina grande, hoza en {area:62}, al oeste del río, con su {npc:390}: aleja primero a los lechones. Mata Merodeadores ({npc:118}) y Osos del bosque jóvenes ({npc:822}) por el camino.",
	-- ["The {item:247813}, Axe and Toolbox lie in the river south of the bridge. {npc:330}, a big boar, roots in the {area:62} west of the river with her {npc:390}: pull the piglets away first. Kill Prowlers and Young Forest Bears on the way. Careful: {npc:248278} is a level 11 elite on the murloc shore. Only go for his head with a group or once you're level 10; otherwise leave him: it's optional."] = "{item:247813}, el hacha y la caja de herramientas están en el río al sur del puente. {npc:330}, una jabalina grande, hoza en {area:62}, al oeste del río, con su {npc:390}: aleja primero a los cerditos. Mata merodeadores y osos del bosque jóvenes por el camino. Cuidado: {npc:248278} es un élite de nivel 11 en la orilla de los múrlocs. Ve por su cabeza solo con grupo o cuando seas nivel 10; si no, déjalo: es opcional.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:248362} (level 3 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Son enemigos élite: se recomienda agruparse, busca gente con quien hacerlo. {npc:248362} (élite de nivel 3) requiere un grupo de 2. Sáltalo si vas solo: la ruta te hace recuperar la experiencia matando enemigos.",
	-- ["Torn Murloc Fins"] = "Aletas de múrloc rotas",
	-- ["Use the {item:6866} on {npc:6172}"] = "Usa {item:6866} en {npc:6172}",
	-- ["grind on {npc:113}"] = "farmea {npc:113}",
	-- ["grind on {npc:118}"] = "farmea {npc:118}",
	-- ["grind on {npc:80}"] = "farmea {npc:80}",
	-- ["{area:18} and the wolves"] = "{area:18} y los lobos",
	-- ["{area:57}'s mouth"] = "La entrada de {area:57}",
	-- ["{item:1006}: Princess"] = "{item:1006}: Princesa",
	-- ["{item:6846}: Defias Rogue Wizards"] = "{item:6846}: Zahoríes bribones de Defias",
	-- ["{npc:1430} cooks in the inn's kitchen."] = "{npc:1430} cocina en la cocina de la posada.",
	-- ["{npc:1632}: Camping 101, leatherworkers"] = "{npc:1632}: Camping 101, peleteros",
	-- ["{npc:1651}: Camping 101, fishers"] = "{npc:1651}: Camping 101, pescadores",
	-- ["{npc:1922}: tame it with the {item:15908}"] = "{npc:1922}: domestícalo con {item:15908}",
	-- ["{npc:2329}, in the inn: Camping 101, {skill:129}"] = "{npc:2329}, en la posada: Camping 101, {skill:129}",
	-- ["{npc:247229}, in the library"] = "{npc:247229}, en la biblioteca",
	-- ["{npc:248277} keeps watch at {area:798}, east of the murloc shore. Then head north-west back to the bridge."] = "{npc:248277} vigila en {area:798}, al este de la orilla de los múrlocs. Después regresa al noroeste, hasta el puente.",
	-- ["{npc:248415} stands behind the Abbey, by the stables."] = "{npc:248415} está detrás de la abadía, junto a los establos.",
	-- ["{npc:251507} stands with the {area:87} trainers. Each of her quests hands you a {item:15908}: use it on the beast she names, then bring the rod back to her. Rockhide Boars and Young Forest Bears roam the hills south of the {area:64}, Gray Forest Wolves the woods east of {area:18}."] = "{npc:251507} está con los instructores de {area:87}. Cada una de sus misiones te da {item:15908}: úsala en la bestia que indica y luego devuélvele la vara. Los Jabalíes Pielroca y los Osos del bosque jóvenes recorren las colinas al sur de {area:64}; los Lobos grisáceos del bosque, el bosque al este de {area:18}.",
	-- ["{npc:263399} camps north-east of the inn. With a profession learned, he also offers its Camping 101, which its trainer takes: skinning, leatherworking and fishing on the lake shore, {skill:129} and blacksmithing in {area:87}."] = "{npc:263399} acampa al noreste de la posada. Si ya aprendiste una profesión, también ofrece su Camping 101, que recibe el instructor de esa profesión: desuello, peletería y pesca en la orilla del lago; {skill:129} y herrería en {area:87}.",
	-- ["{npc:263399} camps north-east of the inn; {npc:6306}, {npc:1632}, {npc:383} and {npc:1651} stand on the shore of {area:18} east of town. With a profession learned, Sam also offers its Camping 101, which its trainer takes: skinning, leatherworking and fishing here on the shore, {skill:129} and blacksmithing in {area:87}."] = "{npc:263399} acampa al noreste de la posada; {npc:6306}, {npc:1632}, {npc:383} y {npc:1651} están en la orilla de {area:18}, al este del pueblo. Si ya aprendiste una profesión, Sam también ofrece su Camping 101, que recibe el instructor de esa profesión: desuello, peletería y pesca aquí en la orilla; {skill:129} y herrería en {area:87}.",
	-- ["{npc:263399} camps north-east of the inn; {npc:6306}, {npc:383} and {npc:1651} stand on the shore of {area:18} east of town."] = "{npc:263399} acampa al noreste de la posada; {npc:6306}, {npc:383} y {npc:1651} están en la orilla de {area:18}, al este del pueblo.",
	-- ["{npc:263399}, blacksmiths: for {npc:514} at the smithy"] = "{npc:263399}, herreros: para {npc:514} en la herrería",
	-- ["{npc:263399}, fishers: for {npc:1651}"] = "{npc:263399}, pescadores: para {npc:1651}",
	-- ["{npc:263399}, leatherworkers: for {npc:1632}"] = "{npc:263399}, peleteros: para {npc:1632}",
	-- ["{npc:263399}, skinners: for {npc:6306}"] = "{npc:263399}, desolladores: para {npc:6306}",
	-- ["{npc:263399}, {skill:129}: for {npc:2329} in the inn"] = "{npc:263399}, {skill:129}: para {npc:2329} en la posada",
	-- ["{npc:279} in {zone:1453} takes it (02-westfall)"] = "{npc:279} en {zone:1453} la recibe (02-westfall)",
	-- ["{npc:377}: {npc:376} in {zone:1453} takes both"] = "{npc:377}: {npc:376} en {zone:1453} recibe ambas",
	-- ["{npc:514}, at the smithy across the road: Camping 101, blacksmiths"] = "{npc:514}, en la herrería al otro lado del camino: Camping 101, herreros",
	-- ["{npc:514}, at the smithy beside Dughan: {npc:1416} in {zone:1453} takes it (02-westfall)"] = "{npc:514}, en la herrería junto a Dughan: la recibe {npc:1416} en {zone:1453} (02-westfall)",
	-- ["{npc:524}: tame it with the {item:15908}"] = "{npc:524}: domestícalo con {item:15908}",
	-- ["{npc:6171}: Redemption"] = "{npc:6171}: Redención",
	-- ["{npc:6306}: Camping 101, skinners; inside"] = "{npc:6306}: Camping 101, desolladores; adentro",
	-- ["{npc:6306}: skinners only, the pelts are skinned"] = "{npc:6306}: solo desolladores; las pieles se obtienen desollando",
	-- ["{npc:822}: tame it with the {item:15908}"] = "{npc:822}: domestícalo con {item:15908}",
	-- ["{npc:911}, the warrior trainer"] = "{npc:911}, el instructor de guerreros",
	-- ["{npc:927}: {npc:6171} in {zone:1453} takes it"] = "{npc:927}: la recibe {npc:6171} en {zone:1453}",
	-- ["{npc:955}: he wants your {item:247824}"] = "{npc:955}: quiere tu {item:247824}",
	-- ["{object:694855} grows in the fields around the vineyards and the Stonefield farm; Stonetusk Boars around them give the blood."] = "{object:694855} crece en los campos alrededor de los viñedos y de la granja Pedregosa; los Jabalíes Colmipétreos de alrededor dan la sangre.",
	-- ["{quest:87} is inside the {area:57}, not on the hill above it: go in at the mouth and keep left to the back of the mine floor; don't take the stairs up. Defias Bandits around the vineyards drop a {item:1972} now and then: right-click it."] = "{quest:87} está dentro de {area:57}, no en la colina de arriba: entra por la boca y mantente a la izquierda hasta el fondo de la mina; no subas las escaleras. Los Bandidos Defias de los viñedos sueltan {item:1972} de vez en cuando: haz clic derecho en ella.",
}
