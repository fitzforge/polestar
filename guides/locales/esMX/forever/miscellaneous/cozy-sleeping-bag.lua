-- Spanish (Latin America) (esMX): the guide forever/miscellaneous/cozy-sleeping-bag (forever/miscellaneous/cozy-sleeping-bag.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:211527} Cozy Sleeping Bag · {item:221498} Old Toolbox
	["A trail of hidden notes across both continents: the {item:211527} at the end, a 12-slot {item:221498} on the way."] = "Un rastro de notas escondidas por los dos continentes: el {item:211527} al final, y una {item:221498} de 12 casillas en el camino.",

	-- Step 1: The note in Westfall
	-- {zone:1436} Westfall
	["The note in {zone:1436}"] = "La nota en {zone:1436}",
	-- {zone:1436} Westfall
	["The chain opens at level 14. A burned-out campfire in western {zone:1436}, with a nailed plank beside it."] = "La cadena se abre en el nivel 14. Una fogata apagada en el oeste de {zone:1436}, con una tabla clavada al lado.",

	-- Step 2: Its twin in the Barrens
	-- {zone:1413} Barrens
	["Its twin in the {zone:1413}"] = "Su gemela en {zone:1413}",
	-- {zone:1413} Barrens
	["The note's \"twin land\" is the {zone:1413}: the same burned-out campfire stands in the southern {zone:1413}."] = "La \"tierra gemela\" de la nota es {zone:1413}: la misma fogata apagada está en el sur de {zone:1413}.",

	-- Step 3: The note in the Barrens
	-- {zone:1413} Barrens
	["The note in the {zone:1413}"] = "La nota en {zone:1413}",
	-- {zone:1413} Barrens
	["The chain opens at level 14. A burned-out campfire in the southern {zone:1413}, with a nailed plank beside it."] = "La cadena se abre en el nivel 14. Una fogata apagada en el sur de {zone:1413}, con una tabla clavada al lado.",

	-- Step 4: Along the coast to Westfall
	-- {zone:1436} Westfall
	["Along the coast to {zone:1436}"] = "Por la costa hasta {zone:1436}",
	-- {object:3202} Grom'gol (no name in this language: may be words) · {zone:1436} Westfall · {zone:1431} Duskwood
	["From {object:3202} follow Stranglethorn's west coast north to {zone:1436}, swimming where the beach runs out. It is shorter than the jungle road north and keeps you clear of Stranglethorn's level 30+ beasts and of {zone:1431}."] = "Desde {object:3202}, sigue la costa oeste de Tuercespina al norte hasta {zone:1436}, nadando donde se acaba la playa. Es más corto que el camino de la jungla al norte y te mantiene lejos de las bestias de nivel 30+ de Tuercespina y de {zone:1431}.",
	["Stranglethorn's west coast"] = "Costa oeste de Tuercespina",

	-- Step 5: Its twin in Westfall
	-- {zone:1436} Westfall
	["Its twin in {zone:1436}"] = "Su gemela en {zone:1436}",
	-- {zone:1436} Westfall
	["The note's \"twin land\" is {zone:1436}: the same burned-out campfire stands in western {zone:1436}."] = "La \"tierra gemela\" de la nota es {zone:1436}: la misma fogata apagada está en el oeste de {zone:1436}.",

	-- Step 6: North into Ashenvale
	-- {zone:1440} Ashenvale
	["North into {zone:1440}"] = "",
	-- {area:458} Gold Road · {zone:1413} Barrens · {zone:1440} Ashenvale · {area:1276} Talondeep Path · {area:1702} Honor's Stand · {area:1703} Mor'shan Rampart
	["Follow the {area:458} north out of the {zone:1413} into {zone:1440}; the {area:1276} is a walk west from there. Don't take the pass west into Stonetalon: it runs through {area:1702}.\nCareful: at the border the road runs through the {area:1703}, whose level 40 guards attack Alliance. Leave the road before the rampart, pass well east of it and cross into {zone:1440} there."] = "",
	-- {zone:1440} Ashenvale
	["The road into {zone:1440}"] = "",

	-- Step 7: Stonetalon from the north
	["Stonetalon from the north"] = "Sierra Espolón desde el norte",
	-- {zone:1413} Barrens · {area:1702} Honor's Stand · {area:2539} Malaka'jin · {area:460} Sun Rock Retreat · {area:467} Stonetalon Peak · {area:415} Astranaar · {area:1276} Talondeep Path · {zone:1440} Ashenvale
	["{zone:1413}' way into Stonetalon runs through {area:1702}, and the road on to the hills passes {area:2539} and {area:460}: all Horde posts. Come in from the north instead. With the {area:467} flight path, fly there and follow the road south. Otherwise fly to {area:415} and walk south-west to the {area:1276}, the tunnel from {zone:1440} into Stonetalon."] = "La entrada de {zone:1413} a Sierra Espolón pasa por {area:1702}, y el camino hacia las colinas pasa por {area:2539} y {area:460}: todos puestos de la Horda. Mejor entra desde el norte. Con la ruta de vuelo de {area:467}, vuela ahí y sigue el camino al sur. Si no, vuela a {area:415} y camina al suroeste hasta {area:1276}, el túnel de {zone:1440} a Sierra Espolón.",

	-- Step 8: Stonetalon Mountains
	-- {area:460} Sun Rock Retreat · {zone:1442} Stonetalon Mountains · {object:424005} Pocket Litter (no name in this language: may be words)
	["The next hideout is a small camp in the hills north-west of {area:460}, in the middle of the {zone:1442}. Leave the road where a path climbs west into the hills and follow it to the camp; the {object:424005} lies on a crate beside its tent."] = "El siguiente escondite es un campamento pequeño en las colinas al noroeste de {area:460}, en el centro de {zone:1442}. Deja el camino donde un sendero sube al oeste hacia las colinas y síguelo hasta el campamento; el {object:424005} está sobre una caja junto a su tienda.",
	["Path into the hills"] = "Sendero hacia las colinas",

	-- Step 9: A hundred paces north
	["A hundred paces north"] = "Cien pasos al norte",
	-- {object:424005} Pocket Litter (no name in this language: may be words) · {object:424012} Mound of Dirt (no name in this language: may be words)
	["From the {object:424005} walk to the camp's western edge, where the arrow points first, and drop carefully down the steep slope north to the {object:424012} on the ledge below. A missed jump only slides you down: hug the cliff and walk back up."] = "Desde los restos de bolsillo, camina hasta el borde oeste del campamento, donde primero señala la flecha, y baja con cuidado por la pendiente empinada al norte hasta el montículo de tierra en la cornisa de abajo. Si fallas el salto solo te deslizas: pégate al acantilado y vuelve a subir caminando.",
	["The drop to the ledge"] = "La bajada a la cornisa",

	-- Step 10: Tarren Mill on the way
	-- {area:272} Tarren Mill
	["{area:272} on the way"] = "{area:272} de camino",
	-- {area:272} Tarren Mill · {zone:1432} Loch Modan · {area:1057} Thoradin's Wall · {zone:1437} Wetlands
	["Passing {area:272} on the way to {zone:1432}? Set your Hearthstone here: after the dam, it brings you back next to {area:1057} instead of the long walk through the {zone:1437} and Arathi. Skip this step to keep your Hearthstone where it is."] = "¿Pasas por {area:272} de camino a {zone:1432}? Vincula aquí tu piedra de hogar: después de la presa, te trae de vuelta junto a {area:1057} en lugar de la larga caminata por {zone:1437} y Arathi. Sáltate este paso para dejar tu piedra de hogar donde está.",

	-- Step 11: The dam in Loch Modan
	-- {zone:1432} Loch Modan
	["The dam in {zone:1432}"] = "La presa de {zone:1432}",
	-- {area:146} Stonewrought Dam
	["The figurine is on a ledge just below the top of the {area:146}, on its north face. Step off slowly; walking backwards keeps you from overshooting the ledge."] = "La figurilla está en una cornisa justo debajo de lo alto de {area:146}, en su cara norte. Bájate despacio; caminar hacia atrás evita que te pases de la cornisa.",

	-- Step 12: The dam in Loch Modan
	-- {area:836} Dun Algaz
	["Careful: Mountaineers (level 30) guard both ends of the {area:836} pass and stand along the top of the dam, and they attack Horde. Most Horde players below level 27 died to them here: come at 27 or later and run straight through without stopping. The figurine is on a ledge just below the top of the dam, on its north face. Step off slowly; walking backwards keeps you from overshooting the ledge."] = "Cuidado: los montañeros (nivel 30) custodian los dos extremos del paso de {area:836} y están a lo largo de la parte alta de la presa, y atacan a la Horda. La mayoría de los jugadores de la Horda por debajo del nivel 27 murieron aquí por ellos: ven a nivel 27 o más y pasa corriendo sin detenerte. La estatuilla está en una cornisa justo debajo de lo alto de la presa, en su cara norte. Bájate despacio; caminar hacia atrás evita que te pases de la cornisa.",

	-- Step 13: Out of the river
	["Out of the river"] = "Fuera del río",
	-- {zone:1437} Wetlands · {area:880} Thandol Span
	["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Don't climb out onto the bank west of the falls: the only way on from there is a drop that kills. Leave the river on the rocks just above the falls, follow them down beside the falls into the pool below, and climb out on its far side. Then go north up to the road (not west: another drop) and follow it north over {area:880} into Arathi."] = "",
	["The rocks above the falls"] = "",
	["The pool below the falls"] = "",
	["Out of the pool"] = "",
	["North to the road"] = "",

	-- Step 14: Out of the river
	-- {zone:1437} Wetlands · {area:880} Thandol Span · {area:272} Tarren Mill
	["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Don't climb out onto the bank west of the falls: the only way on from there is a drop that kills. Leave the river on the rocks just above the falls, follow them down beside the falls into the pool below, and climb out on its far side. Your Hearthstone isn't ready yet: go north up to the road (not west: another drop) and follow it north over {area:880} into Arathi, or hearth to {area:272} once it is."] = "",

	-- Step 15: Thoradin's Wall
	-- {area:1057} Thoradin's Wall · {area:287} Hillsbrad
	["At the gate in {area:1057} between Arathi and {area:287}, turn north and follow the wall on the {area:287} side to a fallen cart leaning against it. Jump up the cart and its ladder onto the wall, then over the rocks to the hidden camp. Some characters cannot fit under the cargo netting at the camp; another race or a smaller form gets through."] = "En la puerta de {area:1057}, entre Arathi y {area:287}, gira al norte y sigue la muralla por el lado de {area:287} hasta un carro caído apoyado en ella. Salta al carro y sube por su escalera a la muralla, luego sobre las rocas hasta el campamento oculto. Algunos personajes no caben bajo la red de carga del campamento; otra raza o una forma más pequeña sí pasa.",
	["Fallen cart"] = "Carro volcado",

	-- Step 16: The hidden camp
	["The hidden camp"] = "El campamento escondido",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At the gate in {area:1057} between Arathi and {area:287}, turn north and follow the wall on the {area:287} side to a fallen cart leaning against it. Jump up the cart and its ladder onto the wall, then over the rocks to the hidden camp. Some characters cannot fit under the cargo netting at the camp; another race or a smaller form gets through."] = "En la puerta de {area:1057}, entre Arathi y {area:287}, gira al norte y sigue la muralla por el lado de {area:287} hasta un carro caído apoyado en ella. Salta al carro y sube por su escalera a la muralla, luego sobre las rocas hasta el campamento oculto. Algunos personajes no caben bajo la red de carga del campamento; otra raza o una forma más pequeña sí pasa.",
	-- ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "Cuidado: al saltar de la cornisa de la presa caes al río de abajo, en {zone:1437}. Sal por su orilla oeste mucho antes de la cascada, aprox. en 65,77: la caída mata. Luego ve al noroeste hasta el camino y síguelo al norte por {area:880} hasta Arathi, o usa la piedra de hogar si la tienes vinculada en {area:272}.",
	-- ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi."] = "Cuidado: si caes de la cornisa de la presa, aterrizas en el río de abajo, en {zone:1437}. Sal por su orilla oeste mucho antes de la cascada, en torno a 65,77: la caída mata. Luego ve al noroeste hasta el camino y síguelo al norte pasando {area:880} hacia Arathi.",
	-- ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Your Hearthstone isn't ready yet: head north-west to the road and follow it north over {area:880} into Arathi, or hearth to {area:272} once it is."] = "Cuidado: al saltar de la cornisa de la presa caes al río de abajo, en {zone:1437}. Sal por su orilla oeste mucho antes de la cascada, aprox. en 65,77: la caída mata. Tu piedra de hogar todavía no está lista: ve al noroeste hasta el camino y síguelo al norte por {area:880} hasta Arathi, o usa la piedra de hogar hacia {area:272} cuando lo esté.",
	-- ["Out of the river"] = "Sal del río",
	-- ["Round {area:1702}"] = "Rodea {area:1702}",
	-- ["Stonetalon from the north"] = "Sierra Espolón desde el norte",
	-- ["Walk north through the camp and drop carefully down the steep slope to the {object:424012} on the ledge below. A missed jump only slides you down: hug the cliff and walk back up."] = "Camina al norte por el campamento y baja con cuidado por la pendiente empinada hasta el {object:424012} en la cornisa de abajo. Si fallas el salto solo te deslizas: pégate al acantilado y vuelve a subir caminando.",
	-- ["West bank"] = "Orilla oeste",
	-- ["West bank, before the waterfall"] = "Orilla oeste, antes de la cascada",
	-- ["{zone:1413}' way into Stonetalon runs through {area:1702}, and the road on to the hills passes {area:2539} and {area:460}: all Horde posts. Come in from the north instead. With the {area:467} flight path, fly there and follow the road south. Otherwise fly to {area:415} and walk south-west to the {area:1276}, the tunnel from {zone:1440} into Stonetalon."] = "El camino de {zone:1413} hacia Sierra Espolón pasa por {area:1702}, y el que sigue hacia las colinas pasa por {area:2539} y {area:460}: todos son puestos de la Horda. Mejor entra desde el norte. Si tienes la ruta de vuelo de {area:467}, vuela hasta allá y sigue el camino hacia el sur. Si no, vuela a {area:415} y camina al suroeste hasta {area:1276}, el túnel de {zone:1440} hacia Sierra Espolón.",
}
