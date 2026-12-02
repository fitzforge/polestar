-- Spanish (Latin America) (esMX): the guide forever/reputation/orgrimmar (forever/reputation/orgrimmar.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Orgrimmar Reputation"] = "Reputación: Orgrimmar",
	-- {zone:1411} Durotar · {zone:1448} Felwood · {zone:1447} Azshara · {item:14047} Runecloth
	["{zone:1411} and Crossroads quests while you level, {zone:1448} and {zone:1447} quests from 55, then {item:14047} to Exalted."] = "Misiones de {zone:1411} y el Cruce mientras subes de nivel, misiones de {zone:1448} y {zone:1447} desde el 55, y luego {item:14047} hasta Exaltado.",
	-- {faction:76} Orgrimmar
	["Exalted with {faction:76}"] = "Exaltado con {faction:76}",

	-- Step 1: Orgrimmar: how it works
	-- {faction:76} Orgrimmar
	["{faction:76}: how it works"] = "{faction:76}: cómo funciona",
	-- {faction:76} Orgrimmar · {npc:14726} Rashona Straglash · {quest:7832} Additional Runecloth · {item:14047} Runecloth · {zone:1456} Thunder Bluff · {zone:1458} Undercity · {zone:1411} Durotar · {npc:4949} Thrall · {quest:5726} Hidden Enemies
	["{faction:76} reputation comes from quests and cloth. {npc:14726}, the cloth quartermaster, stands in the Drag beside the cloth and leather armor shop. She takes four one-time donations of 60 cloth (150 each) and then {quest:7832}, 20 {item:14047} for 50, as often as you like. Every point you earn with {faction:76} also gives a quarter as much to {zone:1456}, the {zone:1458} and the Darkspear Trolls. While you level, do {faction:76}'s quests within 5 levels of them: {zone:1411} at 5 to 12, the Crossroads at 12 to 20, {npc:4949}'s {quest:5726} at 12 to 16. The Legacy perk Diplomat adds up to 10%. Rewards: at Honored Orgrimmar's merchants sell to you for 10% less (the Classic rule), the wolf vendor included; at Exalted other races can buy the wolves: 20 gold for a level 40 wolf, 200 gold for a swift wolf at level 60, once you have mount training. {faction:76} has no tabard or other reward."] = "La reputación con {faction:76} viene de misiones y paño. {npc:14726}, la intendente de paño, está en La Calle Mayor junto a la tienda de armaduras de tela y cuero. Acepta cuatro donaciones únicas de 60 de paño (150 cada una) y luego {quest:7832}, 20 {item:14047} por 50, cuantas veces quieras. Cada punto que ganas con {faction:76} también da un cuarto a {zone:1456}, a {zone:1458} y a los Trols Lanza Negra. Mientras subes de nivel, haz las misiones de {faction:76} cuando estén a menos de 5 niveles de ti: {zone:1411} de 5 a 12, el Cruce de 12 a 20, {quest:5726} de {npc:4949} de 12 a 16. La ventaja Diplomático del Legado suma hasta un 10%. Recompensas: en Honorable, los mercaderes de Orgrimmar te venden un 10% más barato (la regla de Classic), incluido el vendedor de lobos; en Exaltado otras razas pueden comprar los lobos: 20 de oro por un lobo de nivel 40, 200 de oro por un lobo veloz a nivel 60, una vez que tengas el entrenamiento de equitación. {faction:76} no tiene tabardo ni otra recompensa.",
	["her donations are handed in from her window and never enter the log"] = "sus donaciones se entregan desde su ventana y nunca entran en el registro",

	-- Step 2: Valley of Trials (optional hub)
	-- {area:363} Valley of Trials
	["{area:363} (optional hub)"] = "{area:363} (centro opcional)",
	-- {area:363} Valley of Trials · {faction:76} Orgrimmar · {npc:3143} Gornek · {npc:10176} Kaltunk
	["Forever pays these old quests in full at any level. The {area:363} is the best of them: about 1,400 {faction:76} and 1,400 Darkspear reputation in 25 minutes. {npc:3143} waits in the Den, the big hut; {npc:10176} stands outside it."] = "Forever paga estas misiones viejas completas a cualquier nivel. {area:363} es el mejor de ellos: unos 1.400 de reputación con {faction:76} y 1.400 con Lanza Negra en 25 minutos. {npc:3143} espera en La Guarida, la choza grande; {npc:10176} está afuera.",
	-- {npc:3144} Eitrigg · {faction:76} Orgrimmar · {quest:787} The New Horde
	["{npc:3144}, in {faction:76}: {quest:787}, +50"] = "{npc:3144}, en {faction:76}: {quest:787}, +50",
	-- {npc:5765} Ruzan · {quest:792} Vile Familiars
	["{npc:5765}: {quest:792}, warlocks only"] = "{npc:5765}: {quest:792}, solo brujos",

	-- Step 3: Boars, weapons and peons
	["Boars, weapons and peons"] = "Jabalíes, armas y peones",
	["The training weapons lie on the ground in the Den and among the boars to the north."] = "Las armas de entrenamiento están en el suelo de La Guarida y entre los jabalíes al norte.",
	-- {npc:10556} Lazy Peon · {item:16114} Foreman's Blackjack
	["{npc:10556}: hit it with the {item:16114}"] = "{npc:10556}: golpéalo con la {item:16114}",
	-- {npc:10556} Lazy Peon
	["Wake {npc:10556}"] = "Despierta a {npc:10556}",

	-- Step 4: The Den: hand in
	-- {area:364} The Den
	["{area:364}: hand in"] = "{area:364}: entregas",

	-- Step 5: North of the Den
	["North of the Den"] = "Al norte de La Guarida",
	-- {npc:3287} Hana'zua · {quest:790} Sarkoth · {quest:792} Vile Familiars · {area:365} Burning Blade Coven · {quest:6394} Thazz'ril's Pick
	["The cactus apples grow beside the cacti north of the Den. {npc:3287} lies wounded by the rocks to the north; {quest:790}, his big scorpid, roams close by. {quest:792} swarm at the mouth of the {area:365}; {quest:6394} lies inside: take the middle tunnel where it splits three ways."] = "Las manzanas de cactus crecen junto a los cactus al norte de La Guarida. {npc:3287} yace herido junto a las rocas al norte; {quest:790}, su escórpido grande, merodea cerca. {quest:792} pululan en la boca de {area:365}; {quest:6394} está adentro: toma el túnel del medio donde se divide en tres.",
	-- {quest:6394} Thazz'ril's Pick
	["{quest:6394}, in the cave"] = "{quest:6394}, en la cueva",

	-- Step 6: The Den: hand in again
	-- {area:364} The Den
	["{area:364}: hand in again"] = "{area:364}: entregas otra vez",

	-- Step 7: Burning Blade Coven
	-- {npc:3183} Yarrog Baneshadow
	["Go back into the cave and keep to the right-hand wall all the way, over a small stream, to {npc:3183} on a ledge above a pool."] = "Vuelve a entrar en la cueva y sigue la pared derecha todo el camino, cruzando un arroyito, hasta {npc:3183}, en una cornisa sobre un estanque.",
	-- {quest:794} Burning Blade Medallion · {npc:3183} Yarrog Baneshadow
	["{quest:794}, from {npc:3183}"] = "{quest:794}, de {npc:3183}",
	-- {npc:3145} Zureetha Fargaze
	["{npc:3145}, in the Den"] = "{npc:3145}, en La Guarida",
	-- {quest:805} Report to Sen'jin Village · {quest:97225} Forgotten Loa Idols
	["{quest:805}, +50: {quest:97225} waits on it"] = "{quest:805}, +50: {quest:97225} depende de ella",

	-- Step 9: Sen'jin Village (optional hub)
	-- {area:367} Sen'jin Village
	["{area:367} (optional hub)"] = "{area:367} (centro opcional)",
	-- {area:367} Sen'jin Village · {area:368} Echo Isles · {faction:76} Orgrimmar · {npc:3188} Master Gadrin · {npc:3304} Master Vornal · {npc:3194} Vel'rin Fang · {npc:7953} Xar'Ti
	["Forever pays these old quests in full at any level. {area:367} and the {area:368}: about 700 {faction:76} and 650 Darkspear reputation in 25 minutes. {npc:3188} and {npc:3304} stand by the huts, {npc:3194} near the water, {npc:7953} south of the village."] = "Forever paga estas misiones viejas completas a cualquier nivel. {area:367} y {area:368}: unos 700 de reputación con {faction:76} y 650 con Lanza Negra en 25 minutos. {npc:3188} y {npc:3304} están junto a las chozas, {npc:3194} cerca del agua, {npc:7953} al sur de la aldea.",
	-- {quest:97225} Forgotten Loa Idols · {quest:805} Report to Sen'jin Village
	["{quest:97225}, +100: needs {quest:805} from the Den"] = "{quest:97225}, +100: requiere {quest:805} de La Guarida",

	-- Step 10: The Echo Isles
	-- {area:368} Echo Isles
	["The {area:368}"] = "{area:368}",
	-- {area:368} Echo Isles · {quest:826} Zalazane
	-- plural, as words: Durotar Tigers = {npc:3121} Durotar Tiger
	["Swim to the largest of the {area:368}, south-east of the village. {quest:826}, the idols and the skulls at the circle of power are all there; the Durotar Tigers prowl the smaller islands."] = "Nada hasta la más grande de {area:368}, al sureste de la aldea. {quest:826}, los ídolos y los cráneos del círculo de poder están todos ahí; los tigres de Durotar merodean por las islas más pequeñas.",
	-- {quest:808} Minshina's Skull · {object:3237} Imprisoned Darkspear
	["{quest:808}: click an {object:3237} skull"] = "{quest:808}: haz clic en un cráneo de {object:3237}",

	-- Step 11: The coast and the road
	["The coast and the road"] = "La costa y el camino",
	-- {quest:97223} Bloodtalon Matriarch · {area:362} Razor Hill
	["Makrura and surf crawlers walk the beaches east and south of Sen'jin. The {quest:97223} is east of the village. The Ridgeshade spiders are along the road south of {area:362} and north-east of the Den."] = "Los makrura y los reptadores de la marea recorren las playas al este y al sur de Sen'jin. {quest:97223} está al este de la aldea. Las arañas Sombracresta están a lo largo del camino al sur de {area:362} y al noreste de La Guarida.",

	-- Step 12: Sen'jin Village: hand in
	-- {area:367} Sen'jin Village
	["{area:367}: hand in"] = "{area:367}: entregas",

	-- Step 13: Thrall: Hidden Enemies (optional hub)
	-- {npc:4949} Thrall · {quest:5726} Hidden Enemies
	["{npc:4949}: {quest:5726} (optional hub)"] = "{npc:4949}: {quest:5726} (centro opcional)",
	-- {quest:5726} Hidden Enemies · {faction:76} Orgrimmar · {area:2437} Ragefire Chasm
	["Forever pays these old quests in full at any level. {quest:5726}: 400 {faction:76} reputation in 20 minutes, with a run through {area:2437} that a level 60 clears alone."] = "Forever paga estas misiones viejas completas a cualquier nivel. {quest:5726}: 400 de reputación con {faction:76} en 20 minutos, con una pasada por {area:2437} que un nivel 60 hace solo.",

	-- Step 14: Skull Rock: the Lieutenant's Insignia
	-- {quest:827} Skull Rock · {item:14544} Lieutenant's Insignia
	["{quest:827}: the {item:14544}"] = "{quest:827}: la {item:14544}",
	-- {quest:827} Skull Rock · {faction:76} Orgrimmar
	-- plural, as words: Burning Blade Fanatics = {npc:3197} Burning Blade Fanatic
	["{quest:827} is the cave just east of {faction:76}. Burning Blade Fanatics and Apprentices inside drop the insignia about one kill in five."] = "{quest:827} es la cueva justo al este de {faction:76}. Los fanáticos y aprendices del Filo Ardiente de adentro sueltan la insignia más o menos una de cada cinco muertes.",

	-- Step 15: Orgrimmar: Thrall and Neeru Fireblade
	-- {faction:76} Orgrimmar · {npc:4949} Thrall · {npc:3216} Neeru Fireblade
	["{faction:76}: {npc:4949} and {npc:3216}"] = "{faction:76}: {npc:4949} y {npc:3216}",
	-- {npc:3216} Neeru Fireblade · {object:172960} Cleft of Shadow
	["{npc:3216} is in the {object:172960}, and his whole story counts once he is told he may speak openly."] = "{npc:3216} está en {object:172960}, y su historia completa cuenta una vez que le dices que puede hablar con franqueza.",
	-- {npc:3216} Neeru Fireblade
	["{npc:3216}: hear him out"] = "{npc:3216}: escúchalo",

	-- Step 16: Ragefire Chasm
	-- {area:2437} Ragefire Chasm · {object:172960} Cleft of Shadow · {npc:11518} Jergosh the Invoker · {npc:11519} Bazzalan
	["{area:2437} opens off the {object:172960}. {npc:11518} and {npc:11519} wait at the far end."] = "{area:2437} se abre desde {object:172960}. {npc:11518} y {npc:11519} esperan al fondo.",
	-- {npc:11518} Jergosh the Invoker · {npc:11519} Bazzalan
	["{npc:11518} and {npc:11519}"] = "{npc:11518} y {npc:11519}",

	-- Step 17: Orgrimmar: Hidden Enemies done
	-- {faction:76} Orgrimmar · {quest:5728} Hidden Enemies
	["{faction:76}: {quest:5728} done"] = "{faction:76}: {quest:5728} hecha",

	-- Step 18: Razor Hill: Sen'jin hand-ins
	-- {area:362} Razor Hill
	["{area:362}: Sen'jin hand-ins"] = "{area:362}: entregas de Sen'jin",

	-- Step 19: Razor Hill (optional hub)
	-- {area:362} Razor Hill
	["{area:362} (optional hub)"] = "{area:362} (centro opcional)",
	-- {area:362} Razor Hill · {zone:1411} Durotar · {faction:76} Orgrimmar · {npc:3142} Orgnil Soulscar · {npc:3139} Gar'Thok · {npc:3191} Cook Torka · {npc:3147} Furl Scornbrow · {npc:266940} Turroc
	["Forever pays these old quests in full at any level. {area:362} and north {zone:1411}: about 1,800 {faction:76} and 1,650 Darkspear reputation in 80 minutes. {npc:3142} and {npc:3139} stand in the middle of the town, {npc:3191} by the barracks, {npc:3147} and {npc:266940} at the edges."] = "Forever paga estas misiones viejas completas a cualquier nivel. {area:362} y el norte de {zone:1411}: unos 1.800 de reputación con {faction:76} y 1.650 con Lanza Negra en 80 minutos. {npc:3142} y {npc:3139} están en el centro del pueblo, {npc:3191} junto al cuartel, {npc:3147} y {npc:266940} en las afueras.",
	-- {quest:806} Dark Storms · {quest:823} Report to Orgnil
	["{quest:806}, +100: needs {quest:823} from Sen'jin"] = "{quest:806}, +100: requiere {quest:823} de Sen'jin",

	-- Step 20: Tiragarde Keep
	-- {area:362} Razor Hill · {npc:3192} Lieutenant Benedict · {object:3239} Benedict's Chest · {item:4881} Aged Envelope · {quest:830} The Admiral's Orders · {item:4870} Canvas Scraps · {item:275713} Raider's Bow
	["The keep is south of {area:362} on the coast. {npc:3192} is in the keep's only building; his key opens {object:3239} on the roof, and the {item:4881} inside starts {quest:830}. The sailors and marines drop the {item:4870}; the {item:275713}, Battleaxe and Shield lie outside the keep."] = "La fortaleza está al sur de {area:362}, en la costa. {npc:3192} está en el único edificio de la fortaleza; su llave abre {object:3239} en el techo, y el {item:4881} de adentro inicia {quest:830}. Los marineros y marines sueltan el {item:4870}; {item:275713}, el hacha de batalla y el escudo están afuera de la fortaleza.",

	-- Step 21: Razormane Grounds and the Echo Isles
	-- {area:816} Razormane Grounds · {area:368} Echo Isles
	["{area:816} and the {area:368}"] = "{area:816} y {area:368}",
	-- {area:362} Razor Hill · {area:368} Echo Isles · {object:3240} Taillasher Eggs
	["The Razormane camps are south-west and west of {area:362}; the Prickly Pear cacti grow among them. Then head to the {area:368} for the {object:3240}: each nest gives an egg every time."] = "Los campamentos Crines de Acero están al suroeste y al oeste de {area:362}; los nopales crecen entre ellos. Luego ve a {area:368} por los {object:3240}: cada nido da un huevo siempre.",

	-- Step 22: Razor Hill: hand in
	-- {area:362} Razor Hill
	["{area:362}: hand in"] = "{area:362}: entregas",
	-- {quest:830} The Admiral's Orders · {npc:3230} Nazgrel · {faction:76} Orgrimmar
	["{quest:830}, +100: to {npc:3230} in {faction:76}"] = "{quest:830}, +100: para {npc:3230} en {faction:76}",

	-- Step 23: The wreck
	["The wreck"] = "El naufragio",
	-- {area:372} Tiragarde Keep
	["The wrecked ship lies in the shallows east of {area:372}. Open the Gnomish Toolboxes."] = "El barco naufragado está en las aguas bajas al este de {area:372}. Abre las cajas de herramientas gnómicas.",
	-- {npc:3139} Gar'Thok · {area:362} Razor Hill
	["back at {npc:3139} in {area:362}"] = "de vuelta con {npc:3139} en {area:362}",

	-- Step 24: North Durotar
	-- {zone:1411} Durotar
	["North {zone:1411}"] = "Norte de {zone:1411}",
	-- {npc:3293} Rezlak · {area:362} Razor Hill · {npc:3193} Misha Tor'kren
	["{npc:3293} stands on the road north of {area:362}, {npc:3193} at her farm west of it."] = "{npc:3293} está en el camino al norte de {area:362}, {npc:3193} en su granja, al oeste.",

	-- Step 25: Thunder Ridge and Razorwind Canyon
	-- {area:369} Thunder Ridge · {area:410} Razorwind Canyon
	["{area:369} and {area:410}"] = "{area:369} y {area:410}",
	-- {npc:3203} Fizzle Darkstorm · {area:369} Thunder Ridge · {faction:76} Orgrimmar · {area:410} Razorwind Canyon · {area:362} Razor Hill · {item:4891} Kron's Amulet
	["{npc:3203} keeps a Burning Blade camp in {area:369}, south of {faction:76}, among the thunder lizards. The supply sacks lie in {area:410}, north of {area:362}. {item:4891} drops from the crocolisks along the river to the west, about one in ten."] = "{npc:3203} tiene un campamento del Filo Ardiente en {area:369}, al sur de {faction:76}, entre los lagartos del trueno. Los sacos de suministros están en {area:410}, al norte de {area:362}. {item:4891} lo sueltan los crocoliscos a lo largo del río al oeste, más o menos uno de cada diez.",

	-- Step 26: Rezlak and Misha
	-- {npc:3293} Rezlak
	["{npc:3293} and Misha"] = "{npc:3293} y Misha",
	-- {npc:3118} Dustwind Storm Witch · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm · {npc:3293} Rezlak · {quest:97282} Stormy Potential
	["A {npc:3118} may drop a {item:277661}: use it to start {quest:97281}. Once you hand that in, {npc:3293} offers {quest:97282}."] = "Una {npc:3118} puede soltar un {item:277661}: úsalo para iniciar {quest:97281}. Cuando la entregues, {npc:3293} ofrece {quest:97282}.",
	-- {npc:3117} Dustwind Savage · {area:370} Drygulch Ravine
	["{npc:3117}, in {area:370}"] = "{npc:3117}, en {area:370}",

	-- Step 27: Stormy Potential
	-- {area:369} Thunder Ridge · {npc:3293} Rezlak
	-- plural, as words: Charged Thunder Lizard Organs = {item:277665} Charged Thunder Lizard Organ
	["The Charged Thunder Lizard Organs come from the thunder lizards on {area:369}, just west of {npc:3293}."] = "Los órganos de lagarto del trueno cargados salen de los lagartos del trueno de {area:369}, justo al oeste de {npc:3293}.",

	-- Step 29: Skull Rock
	-- {quest:828} Margoz · {quest:827} Skull Rock · {faction:76} Orgrimmar
	["{quest:828} camps outside {quest:827}, the cave just east of {faction:76}."] = "{quest:828} acampa afuera de {quest:827}, la cueva justo al este de {faction:76}.",

	-- Step 30: Orgrimmar: Neeru Fireblade and Nazgrel
	-- {faction:76} Orgrimmar · {npc:3216} Neeru Fireblade · {npc:3230} Nazgrel
	["{faction:76}: {npc:3216} and {npc:3230}"] = "{faction:76}: {npc:3216} y {npc:3230}",
	-- {quest:829} Neeru Fireblade · {object:172960} Cleft of Shadow · {npc:3230} Nazgrel · {npc:4949} Thrall
	["{quest:829} is in the {object:172960}; {npc:3230} in Grommash Hold beside {npc:4949}."] = "{quest:829} está en {object:172960}; {npc:3230}, en el Fuerte Grommash junto a {npc:4949}.",

	-- Step 31: Far Watch Post
	-- {faction:76} Orgrimmar · {zone:1413} Barrens · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth · {area:379} Far Watch Post
	["Run out of {faction:76}'s west gate and over the bridge into the {zone:1413}. {npc:3337} and {quest:809} stand at {area:379}."] = "Sal por la puerta oeste de {faction:76} y cruza el puente hacia {zone:1413}. {npc:3337} y {quest:809} están en {area:379}.",
	-- {quest:842} Crossroads Conscription · {quest:860} Sergra Darkthorn
	["{quest:842}, +100: to {quest:860}"] = "{quest:842}, +100: para {quest:860}",

	-- Step 33: The Crossroads (optional hub)
	-- {area:380} The Crossroads
	["{area:380} (optional hub)"] = "{area:380} (centro opcional)",
	-- {area:380} The Crossroads · {faction:76} Orgrimmar · {quest:860} Sergra Darkthorn · {npc:3464} Gazrog · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger · {npc:267310} Gur'ak · {npc:3432} Mankrik
	["Forever pays these old quests in full at any level. {area:380}: about 1,500 {faction:76} reputation in 70 minutes, {faction:76}'s only. {quest:860}, {npc:3464}, {npc:3429}, {npc:3449} and {npc:267310} stand in the town, {npc:3432} by the inn."] = "Forever paga estas misiones viejas completas a cualquier nivel. {area:380}: unos 1.500 de reputación con {faction:76} en 70 minutos, solo con {faction:76}. {quest:860}, {npc:3464}, {npc:3429}, {npc:3449} y {npc:267310} están en el pueblo, {npc:3432} junto a la posada.",

	-- Step 34: Around the Crossroads
	["Around the Crossroads"] = "Alrededor del Cruce",
	-- {npc:267307} Chol'aruk · {area:1699} Thorn Hill · {npc:10668} Beaten Corpse · {area:378} Camp Taurajo
	-- was: ["The Razormane camps and the supply crates are north-east of the town; {npc:267307}, an elite boar, sits deep in the {area:1699} cave there. The Witchwing harpies nest far to the north-west. The {npc:10668} lies north-east of {area:378}, in the south: right-click it. Raptors and plainstriders are everywhere."] = "Los campamentos Crines de Acero y las cajas de suministros están al noreste del pueblo; {npc:267307}, un jabalí élite, está en lo más hondo de la cueva de {area:1699}, allí. Las arpías Alabruja anidan lejos, al noroeste. El {npc:10668} yace al noreste de {area:378}, en el sur: haz clic derecho en él. Hay raptores y zancudos por todas partes."
	["The Razormane camps and the supply crates are north-east of the town; {npc:267307}, an elite boar, sits deep in the {area:1699} cave there. The Witchwing harpies nest far to the north-west. The {npc:10668} lies north-east of {area:378}, in the south. Raptors and plainstriders are everywhere."] = "Los campamentos Crines de Acero y las cajas de suministros están al noreste del pueblo; {npc:267307}, un jabalí élite, está en lo más hondo de la cueva de {area:1699}, allí. Las arpías Alabruja anidan lejos, al noroeste. El {npc:10668} yace al noreste de {area:378}, en el sur. Hay raptores y zancudos por todas partes.",
	-- {npc:10668} Beaten Corpse
	["{npc:10668}: right-click it"] = "{npc:10668}: haz clic derecho en él",

	-- Step 35: The Crossroads: hand in
	-- {area:380} The Crossroads
	["{area:380}: hand in"] = "{area:380}: entregas",

	-- Step 36: Zhevras, quilboars, harpies and the Raptor Grounds
	-- {area:1697} Raptor Grounds
	["Zhevras, quilboars, harpies and the {area:1697}"] = "Zhebras, jabaespines, arpías y {area:1697}",
	-- {npc:3438} Kreenig Snarlsnout · {quest:3281} Stolen Silver · {area:1697} Raptor Grounds · {area:378} Camp Taurajo
	-- plural, as words: Zhevra Runners = {npc:3242} Zhevra Runner · Witchwing Slayers = {npc:3278} Witchwing Slayer
	["Zhevra Runners graze south and west of the town. {npc:3438} leads the Razormane camps north-east. The Witchwing Slayers carry the rings. The {quest:3281} is in the {area:1697} east of {area:378}: follow the nest-lined path on its left side to the last nest."] = "Los corredores zhebra pastan al sur y al oeste del pueblo. {npc:3438} dirige los campamentos Crines de Acero del noreste. Las asesinas Alabruja llevan los anillos. {quest:3281} está en {area:1697}, al este de {area:378}: sigue el sendero de nidos de su lado izquierdo hasta el último nido.",

	-- Step 37: The Crossroads: hand in again
	-- {area:380} The Crossroads
	["{area:380}: hand in again"] = "{area:380}: entregas otra vez",

	-- Step 38: Prowlers, Serena Bloodfeather and Echeyakee
	-- {npc:3452} Serena Bloodfeather · {quest:881} Echeyakee
	["Prowlers, {npc:3452} and {quest:881}"] = "Merodeadores, {npc:3452} y {quest:881}",
	-- {quest:876} Serena Bloodfeather · {quest:881} Echeyakee · {object:147524} Echeyakee's Lair
	-- plural, as words: Savannah Prowlers = {npc:3425} Savannah Prowler
	["Savannah Prowlers roam west and north of the Crossroads, and {quest:876} leads the Witchwing harpies in the far north-west. {quest:881}, a white lion, appears at the kodo bones of {object:147524}, north of the town."] = "Los merodeadores de la sabana recorren el oeste y el norte de Crossroads, y {quest:876} dirige a las arpías Alabruja del extremo noroeste. {quest:881}, un león blanco, aparece en los huesos de kodo de {object:147524}, al norte del pueblo.",

	-- Step 39: Chen's Empty Keg (optional hub)
	-- {quest:819} Chen's Empty Keg
	["{quest:819} (optional hub)"] = "{quest:819} (centro opcional)",
	-- {quest:819} Chen's Empty Keg · {zone:1413} Barrens · {npc:3292} Brewmaster Drohn · {area:392} Ratchet · {faction:76} Orgrimmar
	["Forever pays it in full at any level. {quest:819} lies on the ground at one of several spots in the central and northern {zone:1413}, most of them by the roads around the Crossroads; once someone takes it, it turns up at another. {npc:3292} in {area:392} pays 250 {faction:76} reputation for the keg and its first filling, then 50 for every filling after, as often as you like."] = "Forever la paga completa a cualquier nivel. {quest:819} está en el suelo en uno de varios lugares del centro y el norte de {zone:1413}, la mayoría junto a los caminos alrededor del Cruce; cuando alguien la toma, aparece en otro. {npc:3292}, en {area:392}, paga 250 de reputación con {faction:76} por el barril y su primer llenado, y luego 50 por cada llenado siguiente, cuantas veces quieras.",
	-- {quest:819} Chen's Empty Keg
	["{quest:819}: look for it by the roads"] = "{quest:819}: búscalo junto a los caminos",

	-- Step 41: Lions, plainstriders and a thunder lizard
	["Lions, plainstriders and a thunder lizard"] = "Leones, zancudos y un lagarto del trueno",
	-- {zone:1413} Barrens
	["Savannah lions, plainstriders and thunder lizards roam the whole northern {zone:1413}. The lions drop a tusk about every other kill, the plainstriders a kidney about two kills in five; any thunder lizard may drop the horn, about one in five."] = "Los leones de la sabana, zancudos y lagartos del trueno recorren todo el norte de {zone:1413}. Los leones sueltan un colmillo más o menos una de cada dos muertes, los zancudos un riñón más o menos dos de cada cinco; cualquier lagarto del trueno puede soltar el cuerno, más o menos uno de cada cinco.",

	-- Step 42: Ratchet: the repeatable keg
	-- {area:392} Ratchet
	["{area:392}: the repeatable keg"] = "{area:392}: el barril repetible",
	-- {item:4897} Thunderhawk Saliva Gland · {item:4896} Kodo Liver · {npc:3238} Stormhide · {area:378} Camp Taurajo · {area:392} Ratchet
	-- plural, as words: Lightning Glands = {item:4898} Lightning Gland · Greater Thunderhawks = {npc:3249} Greater Thunderhawk
	["From now on Drohn takes 5 Lightning Glands, a {item:4897} and a {item:4896} for 50, as often as you like. The {npc:3238} thunder lizards (a gland about every other kill), the Greater Thunderhawks and the kodos south of {area:378} drop them. Gather several sets before you head back to {area:392}."] = "Desde ahora Drohn acepta 5 glándulas de relámpago, una {item:4897} y un {item:4896} por 50, cuantas veces quieras. Los lagartos del trueno {npc:3238} (una glándula más o menos una de cada dos muertes), los halcones del trueno mayores y los kodos al sur de {area:378} los sueltan. Junta varios juegos antes de volver a {area:392}.",
	-- {item:4898} Lightning Gland
	-- plural, as words: Stormhides = {npc:3238} Stormhide
	["{item:4898}, from Stormhides"] = "{item:4898}, de los Pellejotormenta",
	-- {item:4897} Thunderhawk Saliva Gland
	-- plural, as words: Greater Thunderhawks = {npc:3249} Greater Thunderhawk
	["{item:4897}, from Greater Thunderhawks"] = "{item:4897}, de los halcones del trueno mayores",
	-- {item:4896} Kodo Liver
	["{item:4896}, from the kodos"] = "{item:4896}, de los kodos",

	-- Step 43: Rashona Straglash: A Donation of Wool
	-- {npc:14726} Rashona Straglash · {item:14047} Runecloth · {quest:7832} Additional Runecloth
	["From here it is cloth. Wool, Silk and Mageweave must all be handed in before {npc:14726} offers the {item:14047} donation, and {quest:7832} needs the {item:14047} donation. Buy cloth at the Auction House, or farm it: humanoids drop it, Wool from level 15 to 25, Silk 25 to 40, Mageweave 40 to 50, {item:14047} 50 and up. At 60 farm mobs of level 52 or more: lower ones are grey."] = "Desde aquí es paño. Hay que entregar lana, seda y tejido mágico antes de que {npc:14726} ofrezca la donación de {item:14047}, y {quest:7832} necesita la donación de {item:14047}. Compra el paño en la casa de subastas, o farméalo: lo sueltan los humanoides, la lana del nivel 15 al 25, la seda del 25 al 40, el tejido mágico del 40 al 50, {item:14047} del 50 en adelante. A nivel 60, farmea enemigos de nivel 52 o más: los de menos son grises.",
	-- {item:2592} Wool Cloth
	["{item:2592}: the Thistlefur furbolgs drop it about one kill in four"] = "{item:2592}: los fúrbolgs Piel de Cardo la sueltan más o menos una de cada cuatro muertes",

	-- Step 44: A Donation of Silk
	-- {area:287} Hillsbrad
	["Silk: the Syndicate in {area:287} and Alterac drop it about one kill in three, or buy it."] = "Seda: el Sindicato en {area:287} y Alterac la suelta más o menos una de cada tres muertes, o cómprala.",
	-- {item:4306} Silk Cloth
	["{item:4306}: the Syndicate"] = "{item:4306}: el Sindicato",

	-- Step 45: A Donation of Mageweave
	-- {zone:1448} Felwood · {zone:1446} Tanaris
	["Mageweave: the Jadefire satyrs in southern {zone:1448} and the Dunemaul ogres in {zone:1446} drop it about one kill in three, or buy it."] = "Tejido mágico: los sátiros Fuego de Jade del sur de {zone:1448} y los ogros Machacaduna de {zone:1446} lo sueltan más o menos una de cada tres muertes, o cómpralo.",
	-- {item:4338} Mageweave Cloth
	["{item:4338}: the Jadefire satyrs"] = "{item:4338}: los sátiros Fuego de Jade",

	-- Step 46: A Donation of Runecloth
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand · {zone:1423} Eastern Plaguelands · {area:2577} Dire Maul · {zone:1444} Feralas · {zone:1451} Silithus
	["{item:14047}: the Scarlet at {area:2266} in the {zone:1423}, the Gordok ogres outside {area:2577} in {zone:1444} and the Twilight camps of {zone:1451} drop it about one kill in three. The Auction House is faster if you have gold."] = "{item:14047}: los Escarlata en {area:2266} de {zone:1423}, los ogros Gordok afuera de {area:2577} en {zone:1444} y los campamentos Crepusculares de {zone:1451} lo sueltan más o menos una de cada tres muertes. La casa de subastas es más rápida si tienes oro.",
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand
	["{item:14047}: the Scarlet outside {area:2266}"] = "{item:14047}: los Escarlata afuera de {area:2266}",

	-- Step 47: Bloodvenom Post: Wild Guardians
	-- {npc:10306} Trull Failbane · {area:1997} Bloodvenom Post · {zone:1452} Winterspring · {zone:1448} Felwood
	["These quests are level 56 to 59, so they pay in full at 60. {npc:10306} stands at {area:1997}; the owlbeasts live in {zone:1452}, through the Timbermaw tunnel north of {zone:1448}."] = "Estas misiones son de nivel 56 a 59, así que pagan completo a 60. {npc:10306} está en {area:1997}; las lechubestias viven en {zone:1452}, cruzando el túnel de los Fauces de Madera al norte de {zone:1448}.",

	-- Step 48: Winterspring: owlbeasts
	-- {zone:1452} Winterspring
	["{zone:1452}: owlbeasts"] = "{zone:1452}: lechubestias",
	-- {area:2255} Everlook
	-- plural, as words: Raging Owlbeasts = {npc:7451} Raging Owlbeast · Ragged Owlbeasts = {npc:7450} Ragged Owlbeast
	["Raging Owlbeasts north-west of {area:2255}, Ragged Owlbeasts further west."] = "Lechubestias rabiosas al noroeste de {area:2255}, lechubestias harapientas más al oeste.",

	-- Step 49: Bloodvenom Post: hand in
	-- {area:1997} Bloodvenom Post
	["{area:1997}: hand in"] = "{area:1997}: entregas",

	-- Step 50: Winterspring: Moontouched Owlbeasts
	-- {zone:1452} Winterspring
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["{zone:1452}: Moontouched Owlbeasts"] = "{zone:1452}: lechubestias tocadas por la luna",
	-- {area:2255} Everlook
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["Moontouched Owlbeasts north of {area:2255} and south of it."] = "Lechubestias tocadas por la luna al norte y al sur de {area:2255}.",

	-- Step 51: Bloodvenom Post: hand in again
	-- {area:1997} Bloodvenom Post
	["{area:1997}: hand in again"] = "{area:1997}: entregas otra vez",

	-- Step 52: Winterspring: Berserk Owlbeasts
	-- {zone:1452} Winterspring
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["{zone:1452}: Berserk Owlbeasts"] = "{zone:1452}: lechubestias enloquecidas",
	-- {area:2255} Everlook · {item:12558} Blue-feathered Necklace · {quest:4882} Guarding Secrets
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["Most Berserk Owlbeasts are north of {area:2255}. A {item:12558} may drop from the owlbeasts now: use it to start {quest:4882}."] = "La mayoría de las lechubestias enloquecidas están al norte de {area:2255}. Ahora las lechubestias pueden soltar un {item:12558}: úsalo para iniciar {quest:4882}.",

	-- Step 53: Bloodvenom Post: last hand-in
	-- {area:1997} Bloodvenom Post
	["{area:1997}: last hand-in"] = "{area:1997}: última entrega",
	-- {quest:4882} Guarding Secrets · {zone:1456} Thunder Bluff · {npc:5770} Nara Wildmane · {area:1639} Elder Rise
	["{quest:4882}, +100 {zone:1456}: to {npc:5770} on {area:1639} in {zone:1456}"] = "{quest:4882}, +100 {zone:1456}: para {npc:5770} en {area:1639}, en {zone:1456}",
	-- {quest:4721} Wild Guardians · {faction:76} Orgrimmar
	["{quest:4721}: 300 {faction:76} reputation."] = "{quest:4721}: 300 de reputación con {faction:76}.",

	-- Step 54: Valormok: Betrayed
	-- {area:1237} Valormok · {zone:1447} Azshara · {quest:3505} Betrayed · {npc:8576} Ag'tor Bloodfist · {npc:4485} Belgrom Rockmaul
	["Fly to {area:1237} in western {zone:1447}: on Forever, {quest:3505} starts with {npc:8576} there, with no letter from {npc:4485} first. The {quest:3505} quests are level 53 and pay in full at 60 too, as every quest does in Forever. {npc:8576} sends you north-east to the blood elf camp on the bluffs of the northern peninsula."] = "Vuela a {area:1237}, en el oeste de {zone:1447}: en Forever, {quest:3505} empieza allí con {npc:8576}, sin necesidad de la carta de {npc:4485}. Las misiones de {quest:3505} son de nivel 53 y también pagan completo a 60, como todas las misiones en Forever. {npc:8576} te manda al noreste, al campamento de elfos de sangre en los riscos de la península norte.",

	-- Step 55: Magus Rimtori's camp
	-- {npc:8578} Magus Rimtori
	["{npc:8578}'s camp"] = "Campamento de {npc:8578}",
	-- {object:151286} Kaldorei Tome of Summoning · {quest:3505} Betrayed · {npc:8578} Magus Rimtori
	["The {object:151286} is the book inside the ring of stone pillars. For {quest:3505}, breaking the crystals around the circle brings a guard, then {npc:8578}."] = "{object:151286} es el libro dentro del anillo de pilares de piedra. Para {quest:3505}, romper los cristales alrededor del círculo trae un guardia y luego a {npc:8578}.",
	-- {npc:8578} Magus Rimtori
	["Find {npc:8578}'s camp"] = "Encuentra el campamento de {npc:8578}",
	-- {object:151286} Kaldorei Tome of Summoning
	["the {object:151286}"] = "el {object:151286}",

	-- Step 56: Valormok and Orgrimmar
	-- {area:1237} Valormok · {faction:76} Orgrimmar
	["{area:1237} and {faction:76}"] = "{area:1237} y {faction:76}",
	-- {npc:4485} Belgrom Rockmaul · {faction:76} Orgrimmar
	["{npc:4485}, in {faction:76}"] = "{npc:4485}, en {faction:76}",
	-- {quest:3506} Betrayed · {faction:76} Orgrimmar
	["{quest:3506}: 300 {faction:76} reputation at 60."] = "{quest:3506}: 300 de reputación con {faction:76} a nivel 60.",

	-- Step 57: Blackrock Mountain, with a group
	["Blackrock Mountain, with a group"] = "Montaña Roca Negra, en grupo",
	-- {area:340} Kargath · {zone:1418} Badlands · {faction:76} Orgrimmar · {area:1584} Blackrock Depths · {area:1583} Blackrock Spire · {quest:4724} The Pack Mistress · {item:12652} Bijou's Reconnaissance Report · {quest:4903} Warlord's Command · {npc:3144} Eitrigg
	["{area:340} in the {zone:1418} hands out {faction:76} quests for {area:1584} and {area:1583}, all level 58 to 60 and paid in full: Precarious Predicament and Operation: Death to Angerforge (150 each), {quest:4724} and {item:12652} (100 each), {quest:4903} (150), {npc:3144}'s Wisdom (100) and For The Horde! (Rend's head, 200 to every Horde city). These are dungeon quests: take them when your group goes."] = "{area:340}, en {zone:1418}, da misiones de {faction:76} para {area:1584} y {area:1583}, todas de nivel 58 a 60 y pagadas completas: Situación precaria y Operación: Muerte a Furiaforja (150 cada una), {quest:4724} y {item:12652} (100 cada una), {quest:4903} (150), La sabiduría de {npc:3144} (100) y ¡Por la Horda! (la cabeza de Rend, 200 para cada ciudad de la Horda). Son misiones de mazmorra: tómalas cuando vaya tu grupo.",
	-- {npc:9077} Warlord Goretooth · {quest:4903} Warlord's Command
	["{npc:9077}: {quest:4903}, +150, a group of five"] = "{npc:9077}: {quest:4903}, +150, un grupo de cinco",
	-- {npc:9081} Galamav the Marksman · {quest:4724} The Pack Mistress
	["{npc:9081}: {quest:4724}, +100, a group of five"] = "{npc:9081}: {quest:4724}, +100, un grupo de cinco",

	-- Step 58: Additional Runecloth to Honored
	-- {quest:7832} Additional Runecloth
	["{quest:7832} to Honored"] = "{quest:7832} hasta Honorable",
	-- {quest:7832} Additional Runecloth · {item:14047} Runecloth
	["{quest:7832}: 20 {item:14047} for 50 reputation, as often as you like. Friendly to Honored is 6,000: 120 hand-ins, 2,400 {item:14047}, less what the quests gave you (an orc starts at Friendly 1,000: 100 hand-ins; an Undead or Skyborne starts at Neutral 2,000 and first needs 20 hand-ins, 400 {item:14047}, to reach Friendly). Hand in every 20 you carry, one after another."] = "{quest:7832}: 20 {item:14047} por 50 de reputación, cuantas veces quieras. De Amistoso a Honorable son 6.000: 120 entregas, 2.400 {item:14047}, menos lo que te dieron las misiones (un orco empieza en Amistoso 1.000: 100 entregas; un no-muerto o Celeste empieza en Neutral 2.000 y primero necesita 20 entregas, 400 {item:14047}, para llegar a Amistoso). Entrega cada 20 que lleves, una tras otra.",

	-- Step 59: Additional Runecloth to Revered
	-- {quest:7832} Additional Runecloth
	["{quest:7832} to Revered"] = "{quest:7832} hasta Reverenciado",
	-- {item:14047} Runecloth
	["Honored to Revered is 12,000: 240 hand-ins, 4,800 {item:14047}. The Auction House price of a stack decides whether to farm or buy."] = "De Honorable a Reverenciado son 12.000: 240 entregas, 4.800 {item:14047}. El precio de una pila en la casa de subastas decide si conviene farmear o comprar.",

	-- Step 60: Additional Runecloth to Exalted
	-- {quest:7832} Additional Runecloth
	["{quest:7832} to Exalted"] = "{quest:7832} hasta Exaltado",
	-- {item:14047} Runecloth · {faction:76} Orgrimmar · {npc:3362} Ogunaro Wolfrunner · {object:172958} Valley of Honor
	["Revered to Exalted is 21,000: 420 hand-ins, 8,400 {item:14047}. Raid heads pay too: The Lord of Blackrock (Nefarian) 200 to every Horde city and Victory for the Horde (Onyxia) 400 to {faction:76}. At Exalted, {npc:3362} in the {object:172958} sells the wolves to every Horde race: 20 gold for a level 40 wolf, 200 gold for a swift wolf at level 60 (Forever's prices); in Classic other races needed Exalted to buy them."] = "De Reverenciado a Exaltado son 21.000: 420 entregas, 8.400 {item:14047}. Las cabezas de banda también pagan: El Señor de Roca Negra (Nefarian), 200 para cada ciudad de la Horda, y Victoria para la Horda (Onyxia), 400 con {faction:76}. En Exaltado, {npc:3362}, en {object:172958}, vende los lobos a todas las razas de la Horda: 20 de oro por un lobo de nivel 40, 200 de oro por un lobo veloz a nivel 60 (los precios de Forever); en Classic, las otras razas necesitaban Exaltado para comprarlos.",
	-- {npc:3362} Ogunaro Wolfrunner
	["{npc:3362}: the wolves"] = "{npc:3362}: los lobos",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Dark Adepts and Shadowmages (level 58-60) drop it here; every Scourge kill here also counts toward the {object:92525} (see that guide). The Auction House works too."] = "Los Adeptos oscuros y Magos oscuros (nivel 58-60) lo sueltan aquí; cada muerte de la Plaga aquí también cuenta para {object:92525} (consulta esa guía). También sirve la casa de subastas.",
	-- ["Dunemaul ogres (level 45-48) drop it here. The Auction House works too."] = "Los Ogros Machacaduna (nivel 45-48) lo sueltan aquí. También sirve la casa de subastas.",
	-- ["Fly to {area:1237} in western {zone:1447}. {npc:8576} sends you north-east to the blood elf camp on the bluffs of the northern peninsula."] = "Vuela a {area:1237}, en el oeste de {zone:1447}. {npc:8576} te manda al noreste, al campamento de los elfos de sangre en los riscos de la península norte.",
	-- ["Keep handing in {quest:7832} until {faction:76} is Exalted. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Sigue entregando {quest:7832} hasta ser Exaltado con {faction:76}. {item:14047}: Adeptos oscuros y Magos oscuros (nivel 58-60) en {zone:1423}, o la casa de subastas.",
	-- ["Keep handing in {quest:7832}, 20 {item:14047} at a time. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Sigue entregando {quest:7832}, 20 {item:14047} cada vez. {item:14047}: Adeptos oscuros y Magos oscuros (nivel 58-60) en {zone:1423}, o la casa de subastas.",
	-- ["Kill the Reclaimers and Surveyors, then walk up to the book inside the ring of stone pillars. Read the {object:151286} there to start the next quest: break the crystals around the circle, kill the guard that comes, then {npc:8578}."] = "Mata a los reclamadores y agrimensores, luego ve hasta el libro dentro del anillo de pilares de piedra. Lee ahí el {object:151286} para iniciar la siguiente misión: rompe los cristales alrededor del círculo, mata al guardia que llega, y luego a {npc:8578}.",
	-- ["Kolkar centaur (level 30-33) drop it here. The Auction House works too."] = "Los Centauros Kolkar (nivel 30-33) lo sueltan aquí. También sirve la casa de subastas.",
	-- ["Savannah Prowlers lie west and north of the Crossroads. {quest:876} leads the Witchwing harpies in the far north-west. Then {npc:3338} gives you the {item:10327}: blow it beside the kodo bones at {object:147524}, north of the town, and kill the white lion."] = "Los merodeadores de la sabana están al oeste y al norte del Cruce. {quest:876} dirige a las arpías Alabruja del extremo noroeste. Luego {npc:3338} te da el {item:10327}: sóplalo junto a los huesos de kodo de {object:147524}, al norte del pueblo, y mata al león blanco.",
	-- ["The Razormane camps and the supply crates are north-east of the town; {npc:267307}, an elite boar, sits deep in the {area:1699} cave there. The Witchwing harpies nest far to the north-west. The {npc:10668} lies north-east of {area:378}, in the south: right-click it. Raptors and plainstriders are everywhere."] = "Los campamentos Crines de Acero y las cajas de suministros están al noreste del pueblo; {npc:267307}, un jabalí élite, está en lo más hondo de la cueva de {area:1699}, allí. Las arpías Alabruja anidan lejos, al noroeste. El {npc:10668} yace al noreste de {area:378}, en el sur: haz clic derecho en él. Hay raptores y zancudos por todas partes.",
	-- ["The training weapons lie on the ground in the Den and among the boars to the north. For the peons: target a sleeping {npc:10556} and use the {item:16114} on it."] = "Las armas de entrenamiento están en el suelo de La Guarida y entre los jabalíes al norte. Para los peones: selecciona un {npc:10556} dormido y usa la {item:16114} sobre él.",
	-- ["Venture Co. Enforcers at the {area:381} (level 16-17) drop it here. The Auction House works too."] = "Los Déspotas de Ventura y Cía. de {area:381} (nivel 16-17) lo sueltan aquí. También sirve la casa de subastas.",
	-- ["{npc:14726} takes cloth for {faction:76} in {faction:76}. The first donations of Wool, Silk, Mageweave and {item:14047} (60 cloth each) are done once and give the most reputation per cloth; after them, {quest:7832} repeats until Exalted. Exalted with another race's city lets you buy that race's mounts. Forever's Legacy Diplomat perk increases reputation gains."] = "{npc:14726} acepta paño para {faction:76} en {faction:76}. Las primeras donaciones de Paño de lana, Paño de seda, Paño de tejido mágico y {item:14047} (60 paños cada una) se hacen una sola vez y dan la mayor reputación por paño; después, {quest:7832} se repite hasta Exaltado. Ser Exaltado con la ciudad de otra raza te permite comprar las monturas de esa raza. La ventaja Diplomático del Legado de Forever aumenta la reputación obtenida.",
	-- ["{npc:14726}: {item:14047} delivered"] = "{npc:14726}: {item:14047} entregado",
	-- ["{npc:3216} is in the {object:172960}. Tell him he may speak openly and click through his story."] = "{npc:3216} está en {object:172960}. Dile que puede hablar con franqueza y recorre su historia.",
	-- ["{npc:4485} stands in the {object:172958} outside the {object:173084}. The first two {quest:3504} quests are level 53 and pay in full at 60 too, as every quest does in Forever."] = "{npc:4485} está en {object:172958}, afuera de {object:173084}. Las dos primeras misiones de {quest:3504} son de nivel 53 y también pagan completo a 60, como toda misión en Forever.",
	-- ["{quest:7832} takes 20 {item:14047} per turn-in and repeats as often as you like. Bring {item:14047} in multiples of 20 and hand them all in at once, one turn-in after another. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "{quest:7832} pide 20 {item:14047} por entrega y se repite cuantas veces quieras. Lleva {item:14047} en múltiplos de 20 y entrégalos todos de una vez, una entrega tras otra. {item:14047}: Adeptos oscuros y Magos oscuros (nivel 58-60) en {zone:1423}, o la casa de subastas.",
}
