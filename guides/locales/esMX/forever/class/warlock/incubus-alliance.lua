-- Spanish (Latin America) (esMX): the guide forever/class/warlock/incubus-alliance (forever/class/warlock/incubus-alliance.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Succubus and Incubus (Alliance)"] = "Súcubo e íncubo (Alianza)",
	["At 20: the succubus and Forever's incubus, its male twin, each with a soul pouch for your shards."] = "A nivel 20: la súcubo y el íncubo de Forever, su gemelo masculino, cada uno con una bolsa de almas para tus fragmentos.",

	-- Step 1: Gakin's Summons (Gnomes)
	-- {quest:1717} Gakin's Summons
	["{quest:1717} (Gnomes)"] = "{quest:1717} (gnomos)",
	-- {npc:6120} Lago Blackwrench · {zone:1455} Ironforge · {object:32383} Forlorn Cavern · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind · {area:2257} Deeprun Tram
	["At 20 {npc:6120}, the warlock trainer in {zone:1455}'s {object:32383}, sends you to {npc:6122} in {zone:1453}. Take the {area:2257}."] = "A nivel 20, {npc:6120}, el instructor de brujos en {object:32383} de {zone:1455}, te manda con {npc:6122} en {zone:1453}. Toma {area:2257}.",

	-- Step 2: Devourer of Souls
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6244} Takar the Seer · {zone:1413} Barrens · {area:150} Menethil Harbor · {zone:1445} Dustwallow Marsh · {area:35} Booty Bay · {area:392} Ratchet
	["At 20 {npc:6122}, in the cellar of the {object:2164} in the {object:2101}, sends you to {npc:6244} in the {zone:1413}: a long trip for the Alliance. Take the boat from {area:150} to Theramore and head west through {zone:1445}, or the boat from {area:35} to {area:392}."] = "A nivel 20, {npc:6122}, en el sótano de {object:2164} en {object:2101}, te manda con {npc:6244} en {zone:1413}: un viaje largo para la Alianza. Toma el barco de {area:150} a Theramore y ve al oeste por {zone:1445}, o el barco de {area:35} a {area:392}.",

	-- Step 3: Takar the Seer
	-- {npc:6244} Takar the Seer · {area:378} Camp Taurajo · {npc:6247} Doan Karhan · {item:6898} Orb of Soran'ruk
	["{npc:6244} camps at a tent with a campfire just north-east of {area:378}, by a fork in the road: Horde ground, so come in from the east and keep clear of the Taurajo guards. {npc:6247} beside him starts the {item:6898}. Takar offers both branches: take both."] = "{npc:6244} acampa en una tienda con fogata, justo al noreste de {area:378}, junto a una bifurcación del camino: es terreno de la Horda, así que llega desde el este y no te acerques a los guardias de Taurajo. {npc:6247}, a su lado, inicia {item:6898}. Takar ofrece las dos ramas: toma ambas.",
	["the succubus"] = "la súcubo",
	["the incubus"] = "el íncubo",

	-- Step 4: Heartswood
	-- {zone:1440} Ashenvale · {area:415} Astranaar · {zone:1439} Darkshore · {quest:1738} Heartswood · {npc:6122} Gakin the Darkbinder
	["Ordil'Aran lies in north-west {zone:1440}, north of {area:415} along the road toward {zone:1439}. About twenty Dark Strand cultists hold the ruins around the great tree: keep to the outer wall, and click the {quest:1738} from as far away as it lets you. It is turned in to {npc:6122}, not to Takar."] = "Ordil'Aran está en el noroeste de {zone:1440}, al norte de {area:415} por el camino hacia {zone:1439}. Unos veinte sectarios de la Hebra Oscura ocupan las ruinas alrededor del gran árbol: mantente junto al muro exterior y haz clic en {quest:1738} desde lo más lejos que te deje. Se entrega a {npc:6122}, no a Takar.",

	-- Step 5: The Wooden Figurine
	-- {item:190309} Wooden Figurine
	["The {item:190309}"] = "{item:190309}",
	-- {zone:1440} Ashenvale · {area:413} Maestra's Post · {quest:1738} Heartswood · {item:190307} Unlit Torch · {object:29784} Basic Campfire · {area:414} Zoram Strand · {item:190308} Burning Torch
	-- was: ["The house stands alone in the trees of north-western {zone:1440}, north-west of Ordil'Aran and well north of {area:413}: do it on the same trip as the {quest:1738}. Take the {item:190307} from the table outside, light it at a campfire (a {object:29784} of your own, or Talen's fire on {area:414}), and go straight back: the {item:190308} burns out after five minutes, so a fire of your own beside the house is quickest. Throw the lit torch onto the archaeologist's cart outside the house: that draws the figure in the house away, and you take the figurine upstairs unseen."] = "La casa está sola entre los árboles del noroeste de {zone:1440}, al noroeste de Ordil'Aran y bien al norte de {area:413}: hazlo en el mismo viaje que {quest:1738}. Toma {item:190307} de la mesa de fuera, enciéndela en una hoguera ({object:29784} propia, o el fuego de Talen en {area:414}) y vuelve directamente: {item:190308} se apaga a los cinco minutos, así que una hoguera propia junto a la casa es lo más rápido. Lanza la antorcha encendida al carro del arqueólogo frente a la casa: aleja a la figura de la casa, y tomas la figurilla del piso de arriba sin que te vean."
	["The house stands alone in the trees of north-western {zone:1440}, north-west of Ordil'Aran and well north of {area:413}: on the same trip as the {quest:1738}. The {item:190307} from the table outside lights at a campfire (a {object:29784} of your own, or Talen's fire on {area:414}), and the {item:190308} burns out after five minutes, so a fire of your own beside the house is quickest. On the archaeologist's cart outside, the lit torch draws the figure in the house away from the figurine upstairs."] = "La casa está sola entre los árboles del noroeste de {zone:1440}, al noroeste de Ordil'Aran y bastante al norte de {area:413}: en el mismo viaje que {quest:1738}. {item:190307}, de la mesa de afuera, se enciende en una fogata (una {object:29784} tuya o la fogata de Talen en {area:414}), y {item:190308} se apaga a los cinco minutos, así que una fogata propia junto a la casa es lo más rápido. En el carro del arqueólogo de afuera, la antorcha encendida aleja a la figura de la casa de la estatuilla del piso de arriba.",
	-- {item:190307} Unlit Torch
	["{item:190307}, on the table outside"] = "{item:190307}, en la mesa de afuera",
	-- {item:190309} Wooden Figurine
	["{item:190309}, upstairs"] = "{item:190309}, en el piso de arriba",

	-- Step 6: The Binding: succubus
	-- {quest:1739} The Binding
	["{quest:1739}: succubus"] = "{quest:1739}: súcubo",
	-- {npc:6122} Gakin the Darkbinder · {quest:1738} Heartswood · {item:6913} Heartswood Core
	["Back to {npc:6122} with the {quest:1738}. He hands you the {item:6913}: take the stairs behind him down to the crypt; part way along the lowest corridor a side stair on the left leads to the room with the purple circle. Stand on it and use the core. Summon your voidwalker first and keep the succubus (level 20, not elite) on the circle, or the guards may kill her and the kill does not count. If she wins, use the core again; keep it, {npc:6122} takes it back."] = "De vuelta con {npc:6122} con {quest:1738}. Te da {item:6913}: baja por la escalera detrás de él hasta la cripta; a mitad del pasillo más bajo, una escalera lateral a la izquierda lleva a la sala del círculo morado. Párate en él y usa el núcleo. Invoca antes a tu abisario y mantén a la súcubo (nivel 20, no élite) en el círculo, o los guardias pueden matarla y esa muerte no cuenta. Si gana ella, usa el núcleo otra vez; guárdalo, {npc:6122} lo recupera.",
	-- {item:6913} Heartswood Core
	["{item:6913}, on the circle in the crypt"] = "{item:6913}, sobre el círculo de la cripta",

	-- Step 7: The Binding: incubus
	-- {quest:65603} The Binding
	["{quest:65603}: incubus"] = "{quest:65603}: íncubo",
	-- {npc:6122} Gakin the Darkbinder
	["The incubus is level 20 and not elite, but it can charm you. {npc:6122} takes the figurine back afterward."] = "El íncubo es de nivel 20 y no es élite, pero puede hechizarte. {npc:6122} recibe la estatuilla después.",
	-- {npc:185335} Summoned Incubus
	["{npc:185335}, at the circle in the crypt"] = "{npc:185335}, en el círculo de la cripta",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A second seducer demon, the male sayaad, and a soul shard bag to carry your shards."] = "Un segundo demonio seductor, el sayaad masculino, y una bolsa para llevar tus fragmentos de alma.",
	-- ["At 20 {npc:6122}, in the cellar of the {object:2164} in the {object:2101}, sends you to {npc:6244} in the {zone:1413}."] = "A nivel 20, {npc:6122}, en el sótano de {object:2164} en {object:2101}, te envía con {npc:6244} en {zone:1413}.",
	-- ["Back to {npc:6122} in the {object:2164}. Place the figurine at the summoning circle in the crypt below him and defeat the incubus it calls."] = "Regresa con {npc:6122} en {object:2164}. Coloca la figurilla en el círculo de invocación de la cripta bajo él y derrota al íncubo que aparece.",
	-- ["From {area:415} take the road west to {area:413}: the figurine lies in a house among the trees north of the post."] = "Desde {area:415}, toma el camino al oeste hasta {area:413}: la figurilla está en una casa entre los árboles al norte del puesto.",
	-- ["Give Gakin the figurine, then use the {item:190309} at the middle of the same circle and defeat the incubus it calls (level 20, not elite; it can charm you) with your voidwalker tanking. Keep the figurine: {npc:6122} takes it back."] = "Dale a Gakin la figurilla, luego usa {item:190309} en el centro del mismo círculo y derrota al íncubo que llama (nivel 20, no élite; puede hechizarte) con tu abisario como tanque. Guarda la figurilla: {npc:6122} la recupera.",
	-- ["Incubus (Alliance)"] = "Íncubo (Alianza)",
	-- ["The house stands alone in the trees of north-western {zone:1440}, north-west of Ordil'Aran and well north of {area:413}: do it on the same trip as the {quest:1738}. Take the {item:190307} from the table outside, light it at a campfire (a {object:29784} of your own, or Talen's fire on {area:414}), and go straight back: the {item:190308} burns out after five minutes, so a fire of your own beside the house is quickest. Throw the lit torch onto the archaeologist's cart outside the house: that draws the figure in the house away, and you take the figurine upstairs unseen."] = "La casa está sola entre los árboles del noroeste de {zone:1440}, al noroeste de Ordil'Aran y bien al norte de {area:413}: hazlo en el mismo viaje que {quest:1738}. Toma {item:190307} de la mesa de fuera, enciéndela en una hoguera ({object:29784} propia, o el fuego de Talen en {area:414}) y vuelve directamente: {item:190308} se apaga a los cinco minutos, así que una hoguera propia junto a la casa es lo más rápido. Lanza la antorcha encendida al carro del arqueólogo frente a la casa: aleja a la figura de la casa, y tomas la figurilla del piso de arriba sin que te vean.",
	-- ["The house stands alone in the trees of north-western {zone:1440}, north-west of Ordil'Aran and well north of {area:413}: do it on the same trip as the {quest:1738}. Take the {item:190307} from the table outside, light it at a campfire (a {object:29784} of your own, or Talen's fire on {area:414}), and go straight back: the {item:190308} burns out after five minutes, so a fire of your own beside the house is quickest. Without it the figure in the house stops you. The figurine is upstairs."] = "La casa está sola entre los árboles del noroeste de {zone:1440}, al noroeste de Ordil'Aran y bastante al norte de {area:413}: hazlo en el mismo viaje que {quest:1738}. Toma {item:190307} de la mesa de afuera, enciéndela en una fogata (una {object:29784} tuya o la fogata de Talen en {area:414}) y vuelve directo: {item:190308} se apaga a los cinco minutos, así que una fogata propia junto a la casa es lo más rápido. Sin ella, la figura de la casa te detiene. La figurilla está en el piso de arriba.",
	-- ["{npc:6122}: he binds the incubus to you"] = "{npc:6122}: vincula el íncubo a ti",
	-- ["{npc:6244} camps in the southern {zone:1413}, east of the road north-east of {area:378}: come in from the east and keep clear of the Horde guards."] = "{npc:6244} acampa en el sur de {zone:1413}, al este del camino al noreste de {area:378}: llega desde el este y mantente lejos de los guardias de la Horda.",
}
