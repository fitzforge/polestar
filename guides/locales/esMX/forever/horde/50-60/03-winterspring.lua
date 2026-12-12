-- Spanish (Latin America) (esMX): the guide forever/horde/50-60/03-winterspring (forever/horde/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1452} Winterspring · {area:1762} Felpaw Village · {zone:1448} Felwood · {area:392} Ratchet · {zone:1444} Feralas · {zone:1456} Thunder Bluff
	["{zone:1452}'s owlbeasts and {area:1762}, {zone:1448} turn-ins, {area:392}, {zone:1444} and {zone:1456}."] = "",

	-- Step 1: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "Vuela a {area:2255}",

	-- Step 2: Raging Owlbeasts
	-- plural, as words: Raging Owlbeasts = {npc:7451} Raging Owlbeast
	["Raging Owlbeasts"] = "Lechubestias enfurecidas ({npc:7451})",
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
	["{quest:8470}, a rare drop from the Deadwood furbolgs"] = "{quest:8470}, un botín raro de los fúrbolgs Muertobosque",

	-- Step 6: Kernda
	-- {npc:11558} Kernda
	["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} da vueltas por aquí: búscala dentro del círculo del mapa",

	-- Step 7: Salfa
	-- {zone:1452} Winterspring · {zone:1448} Felwood
	["Step out the {zone:1452} mouth of the tunnel to hand Salfa Nafien's message before riding back through the tunnel down {zone:1448}."] = "",

	-- Step 8: Bloodvenom Post
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood · {area:1997} Bloodvenom Post
	["Ride back through {area:1769} and south down the {zone:1448} road to {area:1997}."] = "",
	-- {npc:10306} Trull Failbane · {zone:1452} Winterspring · {zone:1423} Eastern Plaguelands
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["{npc:10306}'s Moontouched Owlbeasts are 57-58, in {zone:1452}: keep it for the {zone:1423} guide's {zone:1452} stop."] = "Las lechubestias lunadón de {npc:10306} son de nivel 57-58, en {zone:1452}: guárdala para la parada en {zone:1452} de la guía de {zone:1423}.",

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
	["{npc:9529}, on the west side of the Sanctuary"] = "{npc:9529}, en el lado oeste del Santuario",
	-- {npc:9529} Maybess Riverbreeze · {item:11511} Cenarion Beacon · {area:1770} Shadow Hold
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{npc:9529}: take a {item:11511} if you want Corrupted Soul Shards in {area:1770} later"] = "",

	-- Step 14: Overlord Ror
	-- {area:1761} Deadwood Village · {npc:9464} Overlord Ror · {npc:9620} Dreka'Sur · {area:1997} Bloodvenom Post
	["Ride just south of the Sanctuary to the far south end of {area:1761} for {npc:9464}; {npc:9620} takes his tusks at {area:1997} on 50-60/05."] = "",

	-- Step 15: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "Vuela a {area:392}",
	-- {zone:1448} Felwood · {area:431} Splintertree Post · {area:392} Ratchet · {npc:8496} Liv Rizzlefix · {npc:5901} Islen Waterseer
	["Ride south out of {zone:1448} to {area:431} and fly south to {area:392} for {npc:8496} and {npc:5901}."] = "",
	-- {area:431} Splintertree Post
	["{area:431} flight master"] = "Maestro de vuelo de {area:431}",

	-- Step 16: Liv Rizzlefix
	-- {area:392} Ratchet · {object:149036} Marvon's Chest
	["Liv's workshop is at the north end of {area:392}'s docks; {object:149036} stands inside it."] = "El taller de Liv está en el extremo norte de los muelles de {area:392}; {object:149036} está adentro.",
	["Inside"] = "Adentro",

	-- Step 17: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["{npc:5901} camps on the shore just south of {area:392}, at the water's edge."] = "{npc:5901} acampa en la orilla justo al sur de {area:392}, al borde del agua.",
	-- {area:2479} Emerald Sanctuary · {zone:1448} Felwood
	["Cleansed Water goes to the {area:2479} in {zone:1448}: keep it for later."] = "El agua purificada va a {area:2479}, en {zone:1448}: guárdala para después.",

	-- Step 18: Fly to Camp Mojache
	-- {area:1099} Camp Mojache
	["Fly to {area:1099}"] = "Vuela a {area:1099}",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Maestro de vuelo de {area:392}",

	-- Step 20: Evoroot
	-- {item:11242} Evoroot · {npc:7775} Gregan Brewspewer · {area:1114} Ruins of Ravenwind · {npc:9467} Miblon Snarltooth
	["The {item:11242} grows inside a ruined building north of {npc:7775}'s camp, east of the harpies' {area:1114}: climb in through the broken part of its wall.\nOr the front door: {npc:9467} guards it, and the Bait Gregan sells draws him off when you use it beside him. Half the players in our recordings went in that way, half through the wall."] = "La {item:11242} crece dentro de un edificio en ruinas al norte del campamento de {npc:7775}, al este de {area:1114} de las arpías: entra trepando por la parte rota de su muro.\nO por la puerta principal: {npc:9467} la vigila, y el Cebo que vende Gregan lo aleja cuando lo usas junto a él. La mitad de los jugadores de nuestras grabaciones entró por ahí, la otra mitad por el muro.",

	-- Step 21: The Videre Elixir
	-- {npc:7775} Gregan Brewspewer · {area:976} Gadgetzan
	["Back south to {npc:7775}. Keep the elixir and don't drink it yet: it kills you, and that is how you meet Gaeriyan by {area:976} later."] = "De vuelta al sur con {npc:7775}. Guarda el elixir y no lo bebas todavía: te mata, y así es como conocerás a Gaeriyan junto a {area:976} más adelante.",
	-- {item:11243} Videre Elixir · {npc:7775} Gregan Brewspewer
	["{item:11243}, {npc:7775}'s reward"] = "{item:11243}, recompensa de {npc:7775}",

	-- Step 23: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Vuela a {area:1638}",
	-- {area:2408} Shadowprey Village
	["{area:2408} flight master"] = "Maestro de vuelo de {area:2408}",

	-- Step 25: Bluff Runner Windstrider
	-- {npc:10881} Bluff Runner Windstrider · {npc:14728} Rumstag Proudstrider · {area:1641} Hunter Rise
	["{npc:10881} and {npc:14728} stand on the central rise, not on {area:1641}. Each of Rumstag's donations takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "{npc:10881} y {npc:14728} están en la meseta central, no en {area:1641}. Cada donación de Rumstag se lleva sesenta de lana, seda o tejido mágico de tus bolsas: entrega lo que lleves y omite el resto.",

	-- Step 26: Ghede
	-- {npc:9076} Ghede · {area:1639} Elder Rise
	["{npc:9076} stands on {area:1639}."] = "{npc:9076} está en {area:1639}.",

	-- Step 27: Elder Rise
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} on {area:1639}; {npc:246344}"] = "{npc:3033} en {area:1639}; {npc:246344}",
	-- {quest:1123} Rabine Saturna · {zone:1450} Moonglade
	["{quest:1123} waits in {zone:1450}: keep it for later."] = "{quest:1123} te espera en {zone:1450}: guárdala para después.",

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
	["Delivery to {npc:4046}, from Jediga in {zone:1447}"] = "Entrega para {npc:4046}, de Jediga en {zone:1447}",

	-- Step 32: Magatha Grimtotem: Payment
	-- {npc:4046} Magatha Grimtotem
	["{npc:4046}: Payment"] = "",
	-- {quest:3562} Magatha's Payment to Jediga
	["{quest:3562}, if 3518 was handed in earlier"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any Winterfall furbolg can carry the beads; the camps just south of {npc:11556} are the closest."] = "Cualquier furbolg Nevada puede llevar las cuentas; los campamentos justo al sur de {npc:11556} son los más cercanos.",
	-- ["Back at {area:1099}."] = "De vuelta en {area:1099}.",
	-- ["Back to {area:2255}"] = "De vuelta a {area:2255}",
	-- ["Below ground"] = "Bajo tierra",
	-- ["Both {item:14047} donations are handed in later in the route: save sixty {item:14047} for each if you want them."] = "Las dos donaciones de {item:14047} se entregan más adelante en la ruta: guarda sesenta de {item:14047} para cada una si las quieres.",
	-- ["Bring the {npc:10042} to {npc:9996} at {area:1997} and click on it to hand it over."] = "Lleva {npc:10042} a {npc:9996} en {area:1997} y haz clic en él para entregárselo.",
	-- ["Chillwind chimaeras"] = "Quimeras Viento Gélido",
	-- ["Fly to {area:1637}"] = "Vuela a {area:1637}",
	-- ["Fly to {area:431}"] = "Vuela a {area:431}",
	-- ["From Krakle in Un'Goro"] = "De Krakle, en Un'Goro",
	-- ["Frostfire Winterfall camp"] = "Campamento Nevada de los Baños de Fuego de Escarcha",
	-- ["Frostfire Winterfall camps"] = "Campamentos Nevada de los Baños de Fuego de Escarcha",
	-- ["Gregor's and Harlo's quests lead to other zones: keep them."] = "Las misiones de Gregor y Harlo llevan a otras zonas: guárdalas.",
	-- ["Gregor's quests lead to other zones: keep them."] = "Las misiones de Gregor llevan a otras zonas: guárdalas.",
	-- ["Grind to 55"] = "Sube a nivel 55",
	-- ["He stands on {area:1641}. Each donation wants cloth from your bags; hand them in when you have it, later in the route."] = "Está en {area:1641}. Cada donación pide paño de tus bolsas; entrégalas cuando lo tengas, más adelante en la ruta.",
	-- ["Ice Thistle yetis"] = "Yetis Cardo Nevado",
	-- ["In the {object:172958}."] = "En {object:172958}.",
	-- ["In the {object:172961}."] = "En {object:172961}.",
	-- ["In the {object:172961}. Each donation takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "En {object:172961}. Cada donación se lleva sesenta de lana, seda o tejido mágico de tus bolsas: entrega lo que lleves y omite el resto.",
	-- ["Into {zone:1452}"] = "Hacia {zone:1452}",
	-- ["Keep {quest:5158}: {npc:5901} is by {area:392}, on the next guide."] = "Guarda {quest:5158}: {npc:5901} está junto a {area:392}, en la siguiente guía.",
	-- ["Level 55.04"] = "Nivel 55.04",
	-- ["Linken's letter"] = "La carta de Linken",
	-- ["Matriarchs and Patriarchs hit hard: pull them one at a time."] = "Las Matriarcas y Patriarcas pegan duro: atráelos de uno en uno.",
	-- ["North to the druids' camp."] = "Al norte hasta el campamento de los druidas.",
	-- ["North up the road to {area:1997}."] = "Al norte por el camino hasta {area:1997}.",
	-- ["Pathfinders, Den Watchers and Totemics share the furbolg camps around the hot springs; Ragged Owlbeasts roam the slopes between them. Kill Totemics first. Save every {item:14047} you loot for Meilosh."] = "Los Abrecaminos, Vigías del cubil y Totémicos comparten los campamentos furbolg alrededor de las aguas termales; las Lechubestias pulgosas ({npc:7450}) recorren las laderas entre ellos. Mata primero a los Totémicos. Guarda todo el {item:14047} que obtengas para Meilosh.",
	-- ["Pathfinders, Den Watchers and Totemics share the furbolg camps around the hot springs; Ragged Owlbeasts roam the slopes between them. Kill Totemics first. Save every {item:14047} you loot for Meilosh.\nCareful: the Den Watchers are 55-56: pull the 55s, one at a time, and keep clear of the camps' totems."] = "Los abrecaminos, vigías del cubil y totémicos comparten los campamentos fúrbolg alrededor de las aguas termales; las lechubestias pulgosas recorren las laderas entre ellos. Mata primero a los totémicos. Guarda todo el {item:14047} que obtengas para Meilosh.\nCuidado: los vigías del cubil son de nivel 55-56: atrae a los de 55, de uno en uno, y aléjate de los tótems de los campamentos.",
	-- ["Pathfinders, Den Watchers and Totemics share the furbolg camps around the hot springs; Ragged Owlbeasts roam the slopes between them. Kill Totemics first. Save every {item:14047} you loot for Meilosh.\nCareful: the Den Watchers reach 56: pull one at a time and keep clear of the camps' totems."] = "Los Abrecaminos, Vigías del cubil y Totémicos comparten los campamentos fúrbolg alrededor de las aguas termales; las Lechubestias pulgosas recorren las laderas entre ellos. Mata primero a los Totémicos. Guarda todo el {item:14047} que obtengas para Meilosh.\nCuidado: los Vigías del cubil llegan a nivel 56: atráelos de uno en uno y aléjate de los tótems de los campamentos.",
	-- ["Pristine Yeti Horns"] = "Cuernos prístinos de yeti ({item:12367})",
	-- ["Raging Owlbeasts roam the hills north of {area:2251}, by the road between {area:2246} and {area:2255}."] = "Los lechúcicos furiosos recorren las colinas al norte de {area:2251}, junto al camino entre {area:2246} y {area:2255}.",
	-- ["Raging Owlbeasts roam the hills north of {area:2251}, by the road between {area:2246} and {area:2255}. Careful: the biggest are level 56: pull them one at a time."] = "Las Lechubestias enfurecidas recorren las colinas al norte de {area:2251}, junto al camino entre {area:2246} y {area:2255}. Cuidado: las más grandes son de nivel 56: atráelas de una en una.",
	-- ["Ride back west to {area:2246}."] = "Regresa cabalgando al oeste a {area:2246}.",
	-- ["Ride back west: Raging Owlbeasts roam the hills north of {area:2251}, by the road between {area:2255} and {area:2246}. Careful: the biggest are level 56: pull them one at a time."] = "De vuelta al oeste: las lechubestias enfurecidas recorren las colinas al norte de {area:2251}, junto al camino entre {area:2255} y {area:2246}. Cuidado: las más grandes son de nivel 56: atráelas de una en una.",
	-- ["Ride east along the road past {area:2251} to {area:2255} first: its yeti and chimaera errands bring you about a quarter of a level, which the Frostfire furbolg camps want; {npc:9298}'s camps come on the ride back west."] = "Cabalga primero al este por el camino pasando {area:2251} hasta {area:2255}: sus encargos de yetis y quimeras te dan más o menos un cuarto de nivel, que piden los campamentos fúrbolg de las termas; los campamentos de {npc:9298} vienen en la vuelta al oeste.",
	-- ["Ride east, then south down {area:2249}. The Frostmaul giants there are elite level 59: keep to the middle and keep moving. The strange source is at the mouth of {area:2256}, at the south end."] = "Cabalga al este y luego al sur por {area:2249}. Los gigantes Machacahielo de allí son élite de nivel 59: mantente en el centro y no te detengas. La fuente extraña está en la entrada de {area:2256}, en el extremo sur.",
	-- ["Ride north-west along the road into {zone:1448}. Ror stands at the far south end of {area:1761}, just inside the border."] = "Cabalga al noroeste por el camino hacia {zone:1448}. Ror está en el extremo sur de {area:1761}, justo pasando el límite.",
	-- ["Ride north-west past {area:1763} to the corrupted moonwell of the Jadefire satyrs and fill {npc:9996}'s flasket there."] = "Cabalga al noroeste pasando {area:1763} hasta el pozo de la luna corrupto de los sátiros Fuego de Jade y llena ahí el frasquito de {npc:9996}.",
	-- ["Ride south from the tunnel: {npc:9298} camps among the steaming pools of {area:2246}, in the west of the valley."] = "Ve al sur desde el túnel: {npc:9298} acampa entre las pozas humeantes de {area:2246}, en el oeste del valle.",
	-- ["Ride west along the road past {area:2251}; Raging Owlbeasts roam the hills north of it."] = "Cabalga al oeste por el camino pasando {area:2251}; las Lechubestias enfurecidas ({npc:7451}) recorren las colinas al norte.",
	-- ["Take the kitten back to the Jadefire moonwell and release it there with {item:12565}; once it has turned into a {npc:10042}, bring it back to {npc:9996} and click on it to hand it over."] = "Lleva el gatito de vuelta al pozo de la luna Fuego de Jade y suéltalo ahí con el {item:12565}; cuando se haya convertido en un {npc:10042}, llévalo de vuelta con {npc:9996} y haz clic sobre él para entregarlo.",
	-- ["The Jadefire moonwell"] = "El pozo de la luna Fuego de Jade",
	-- ["The Matriarchs and Patriarchs that carry Umi's horns are 56-58: leave them for that later stop."] = "Las Matriarcas y Patriarcas que llevan los cuernos de Umi son de nivel 56-58: déjalos para esa parada posterior.",
	-- ["The chimaeras roam the snowfields south and west of {area:2255}. Careful: Chillwind Chimaeras are 55-57: take only the 55s, and the Fledgling Chillwinds (53-55) by {area:2251}, which carry the horns too. Stay clear of {area:2245}'s cave: its blue dragonkin are elite."] = "Las quimeras recorren los campos nevados al sur y al oeste de {area:2255}. Cuidado: las quimeras Viento Gélido son de nivel 55-57: ve solo por las de 55, y por los volantones Viento Gélido (53-55) junto a {area:2251}, que también llevan los cuernos. Aléjate de la cueva de {area:2245}: sus dragonantes azules son élite.",
	-- ["The chimaeras roam the snowfields south and west of {area:2255}. Stay clear of {area:2245}'s cave: its blue dragonkin are elite."] = "Las quimeras recorren los campos nevados al sur y oeste de {area:2255}. Aléjate de la cueva de {area:2245}: sus dragonantes azules son élite.",
	-- ["The furbolg village fills the valley north-east of {area:2255}. Kill Shamans first; they heal. {npc:10738} in the cave at the back is elite: stay out."] = "El poblado furbolg llena el valle al noreste de {area:2255}. Mata primero a los Chamanes; curan. {npc:10738}, en la cueva del fondo, es élite: no entres.",
	-- ["The yeti hills start just south-east of {area:2255}. Every yeti drops fur. Careful: the Ice Thistle Yetis are 55-56: take the 55s one at a time, and leave the Matriarchs and Patriarchs (56-58), whose horns come on a later visit."] = "Las colinas de los yetis empiezan justo al sureste de {area:2255}. Todos los yetis sueltan pelaje. Cuidado: los yetis Cardo Nevado son de nivel 55-56: ve por los de 55 de uno en uno, y deja a las matriarcas y patriarcas (56-58), cuyos cuernos tocan en una visita posterior.",
	-- ["The yeti hills start just south-east of {area:2255}. Every yeti drops fur: work the Ice Thistle Yetis (55-56) and leave the Matriarchs and Patriarchs (56-58), whose horns come on a later visit."] = "Las colinas de los yetis empiezan justo al sureste de {area:2255}. Todos los yetis sueltan pelaje: encárgate de los Yetis Cardo Nevado (55-56) y deja a las Matriarcas y Patriarcas (56-58), cuyos cuernos tocan en una visita posterior.",
	-- ["The yeti hills start just south-east of {area:2255}. Every yeti drops fur; only Matriarchs and Patriarchs drop horns, so keep those for after the turn-in."] = "Las colinas de los yetis empiezan justo al sureste de {area:2255}. Todos los yetis sueltan pelaje; solo las Matriarcas y Patriarcas sueltan cuernos, así que guárdalos para después de la entrega.",
	-- ["The {item:11242} grows inside a ruined building north of {npc:7775}'s camp, east of the harpies' {area:1114}: climb in through the broken part of its wall."] = "La {item:11242} crece dentro de un edificio en ruinas al norte del campamento de {npc:7775}, al este de {area:1114} de las arpías: entra por la parte rota de su muro.",
	-- ["Top up here to level 55.04 before the hand-ins at {area:2255}: they take you to level 56. The Ice Thistle Yetis (55-56) are the lowest here; the Matriarchs and Patriarchs (56-58) hit harder. Or, with a group, run the {area:1584} dungeon or the {area:1583} dungeon (Lower) instead."] = "Completa aquí hasta el nivel 55.04 antes de las entregas en {area:2255}: te llevan al nivel 56. Los yetis Cardo Nevado (55-56) son los de menor nivel aquí; las matriarcas y patriarcas (56-58) pegan más fuerte. O, en grupo, haz la mazmorra {area:1584} o la mazmorra {area:1583} (Inferior).",
	-- ["Umi's third prank targets goblins in {area:976} and Un'Goro: keep it for later."] = "La tercera broma de Umi va contra goblins de {area:976} y Un'Goro: guárdala para después.",
	-- ["Umi: keep it, the Pristine Yeti Horns come on the {zone:1423} guide's {area:2255} stop at about 56"] = "Umi: guárdala, los cuernos prístinos de yeti tocan en la parada de {area:2255} de la guía de {zone:1423}, hacia el nivel 56",
	-- ["Umi: keep it, the Pristine Yeti Horns come on the {zone:1423} guide's {area:2255} stop at about 57"] = "Umi: guárdala, los Cuernos prístinos de yeti tocan en la parada de {area:2255} de la Guía de {zone:1423}, hacia el nivel 57",
	-- ["grind on {npc:7440} at {area:2244}, {zone:1452}"] = "farmea {npc:7440} en {area:2244}, {zone:1452}",
	-- ["grind on {npc:7458}"] = "sube de nivel con {npc:7458}",
	-- ["{area:1997} flight master"] = "Maestro de vuelo de {area:1997}",
	-- ["{area:2246}: kill these as you meet them"] = "{area:2246}: mata a estos según te los encuentres",
	-- ["{area:2255} flight master"] = "Maestro de vuelo de {area:2255}",
	-- ["{area:2255} is the goblin town on the east side of the valley, past the owlbeast hills."] = "{area:2255} es el pueblo goblin del lado este del valle, pasando las colinas de los lechúcicos.",
	-- ["{area:2255} is the goblin town on the east side of the valley."] = "{area:2255} es el pueblo goblin en el lado este del valle.",
	-- ["{item:12565}, at the Jadefire moonwell"] = "{item:12565}, en el pozo de la luna Fuego de Jade",
	-- ["{item:12771}, a rare drop from the Winterfall furbolgs"] = "{item:12771}, botín raro de los furbolgs Nevada",
	-- ["{item:12771}: about one Winterfall furbolg in ten carries one; keep killing them until it drops"] = "{item:12771}: más o menos uno de cada diez fúrbolgs Nevada lleva uno; sigue matándolos hasta que caiga",
	-- ["{npc:10307}, beside him"] = "{npc:10307}, a su lado",
	-- ["{npc:10431}, inside"] = "{npc:10431}, adentro",
	-- ["{npc:10881} and {npc:14728} stand on {area:1641}. Each of Rumstag's donations takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "{npc:10881} y {npc:14728} están en {area:1641}. Cada donación de Rumstag se lleva sesenta de lana, seda o tejido mágico de tus bolsas: entrega lo que lleves y omite el resto.",
	-- ["{npc:11118}: the last guide binds here, so this usually ticks at once"] = "{npc:11118}: la guía anterior te vincula aquí, así que esto suele marcarse de inmediato",
	-- ["{npc:11556} stands by the {zone:1452} exit of {area:1769}'s tunnel, north of the hot springs."] = "{npc:11556} está junto a la salida a {zone:1452} del túnel de {area:1769}, al norte de las aguas termales.",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556} está justo en la salida a {zone:1452} del túnel de {area:1769}, por donde sales.",
	-- ["{npc:4046} stands on {area:1639}."] = "{npc:4046} está en {area:1639}.",
	-- ["{npc:4046}'s payment goes back to Jediga in {zone:1447}, which the route doesn't pass again: leave it."] = "El pago de {npc:4046} vuelve a Jediga en {zone:1447}, por donde la ruta no vuelve a pasar: déjalo.",
	-- ["{npc:7775}, a dwarf, camps in the {area:1137} north-west of {area:1099}. He brews the {item:11243} only from an {item:11242} you bring him."] = "{npc:7775}, un enano, acampa en {area:1137}, al noroeste de {area:1099}. Solo prepara el {item:11243} a partir de una {item:11242} que le lleves.",
	-- ["{npc:7775}, a dwarf, camps in the {area:1137} north-west of {area:1099}; he has the elixir."] = "{npc:7775}, un enano, acampa en {area:1137}, al noroeste de {area:1099}; él tiene el elixir.",
	-- ["{npc:9087} buys {item:11040} grown from your {quest:3761}."] = "{npc:9087} compra el {item:11040} que cultives con tu {quest:3761}.",
	-- ["{npc:9087} buys {item:11040} grown from your {quest:3761}. {quest:3782} wants ten, and the {item:11020} gives one try every ten minutes: take it only if you already have the grain."] = "{npc:9087} compra {item:11040} cultivado de tu {quest:3761}. {quest:3782} pide diez, y {item:11020} da un intento cada diez minutos: tómala solo si ya tienes el grano.",
	-- ["{npc:9087} takes the {item:11103} for packets of Tharlendris Seeds. {quest:3782} gives the {item:11020}, which grows a random herb, sometimes {item:11040}, from a seed packet and two {quest:3761} once every ten minutes. She wants ten, so the quest is optional: worth it with spare {quest:3761}, growing it over the next guides."] = "{npc:9087} recibe {item:11103} a cambio de paquetes de semillas de Tharlendris. {quest:3782} da {item:11020}, que hace crecer una hierba al azar, a veces {item:11040}, con un paquete de semillas y dos {quest:3761} una vez cada diez minutos. Quiere diez, así que la misión es opcional: vale la pena con {quest:3761} de sobra, haciéndola crecer a lo largo de las siguientes guías.",
	-- ["{npc:9298} camps among the steaming pools of {area:2246}, in the west of the valley."] = "{npc:9298} acampa entre las pozas humeantes de {area:2246}, en el oeste del valle.",
	-- ["{npc:9529}: a {item:11511}, for Salve via Hunting"] = "{npc:9529}: una {item:11511}, para Ungüento mediante caza",
	-- ["{npc:9996}'s kitten"] = "El gatito de {npc:9996}",
	-- ["{npc:9996}: the {quest:86612}"] = "{npc:9996}: {quest:86612}",
	-- ["{quest:3909} comes from {npc:7775} in {zone:1444}, later in this guide."] = "{quest:3909} viene de {npc:7775} en {zone:1444}, más adelante en esta guía.",
	-- ["{quest:3909} comes from {npc:7775} in {zone:1444}, later in this guide. {npc:9298}'s next errand, Strange Sources, is at the mouth of {area:2256} among level 59-60 elites: it waits for the last guide's {zone:1452} loop."] = "{quest:3909} viene de {npc:7775} en {zone:1444}, más adelante en esta guía. El siguiente encargo de {npc:9298}, Fuentes extrañas, está en la entrada de {area:2256} entre élites de nivel 59-60: espera al recorrido por {zone:1452} de la última guía.",
	-- ["{quest:5084} is turned in at the {object:176091} in {zone:1448}, on a later trip."] = "{quest:5084} se entrega en {object:176091}, en {zone:1448}, en un viaje posterior.",
	-- ["{quest:8471}, a rare drop from the Winterfall furbolgs"] = "{quest:8471}, botín raro de los furbolgs Nevada",
	-- ["{quest:980}, from Krakle in Un'Goro"] = "{quest:980}, de Krakle en Un'Goro",
	-- ["{zone:1448}'s southern hand-ins are next: ride back east to {area:2255}'s flight master, fly to {area:431} (by way of {area:1237}) and ride north into {zone:1448}, so the forest is ridden once, south to north."] = "Las entregas del sur de {zone:1448} vienen a continuación: cabalga de vuelta al este hasta el maestro de vuelo de {area:2255}, vuela a {area:431} (pasando por {area:1237}) y cabalga al norte hacia {zone:1448}, para recorrer el bosque una sola vez, de sur a norte.",
	-- ["{zone:1452} and {zone:1448}, then {zone:1444} and {zone:1456}."] = "{zone:1452} y {zone:1448}, luego {zone:1444} y {zone:1456}.",
	-- ["{zone:1456} flight master"] = "Maestro de vuelo de {zone:1456}",
}
