-- Spanish (Latin America) (esMX): the guide forever/class/rogue/blade-of-cunning-horde (forever/class/rogue/blade-of-cunning-horde.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:7298} Blade of Cunning
	["{item:7298} (Horde)"] = "{item:7298} (Horda)",
	["A dagger at 10 from your home town's rogue quests."] = "Una daga a nivel 10 de las misiones de pícaro de tu ciudad natal.",

	-- Step 1: Therzok
	-- {npc:3170} Kaplak · {area:362} Razor Hill · {quest:1859} Therzok · {zone:1454} Orgrimmar · {quest:1963} The Shattered Hand
	["At 10 {npc:3170}, the rogue trainer in {area:362}, sends you to {quest:1859} in {zone:1454}. It is only a pointer: an Orc already in {zone:1454} can skip it and take {quest:1963} from {quest:1859} straight away."] = "A nivel 10, {npc:3170}, el instructor de pícaros en {area:362}, te manda con {quest:1859} en {zone:1454}. Es solo una indicación: un orco que ya está en {zone:1454} puede omitirla y tomar {quest:1963} de {quest:1859} directamente.",

	-- Step 2: The Shattered Hand
	-- {quest:1859} Therzok · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {quest:1963} The Shattered Hand
	["{quest:1859} stands in the {object:172960}, the canyon under the {object:172982}. Trolls: take {quest:1963} from him at 10."] = "{quest:1859} está en {object:172960}, el cañón bajo {object:172982}. Si eres trol, acepta {quest:1963} de él a nivel 10.",

	-- Step 3: Tazan
	-- {npc:6494} Tazan · {area:391} Merchant Coast · {area:392} Ratchet
	["{npc:6494} (level 13, not elite) is a troll pirate on the {area:391} south of {area:392}: he walks the fenced hill path between the lower pirate camp by the beached ship and the upper camp by a big tree. Fight him at the foot of the hill, away from the camps. He always drops his satchel and is back 4 1/2 minutes after a death; one satchel per kill, so two rogues need two kills. Hand the satchel in unopened: picking its lock now destroys it and you must kill him again."] = "{npc:6494} (nivel 13, no élite) es un pirata trol en {area:391}, al sur de {area:392}: recorre el sendero cercado de la colina entre el campamento pirata de abajo, junto al barco varado, y el de arriba, junto a un árbol grande. Pelea con él al pie de la colina, lejos de los campamentos. Siempre suelta su morral y vuelve 4 minutos y medio después de morir; un morral por muerte, así que dos pícaros necesitan dos muertes. Entrega el morral sin abrir: forzar su cerradura ahora lo destruye y tienes que volver a matarlo.",

	-- Step 4: Back to Therzok
	-- {npc:6446} Therzok
	["Back to {npc:6446}"] = "De vuelta con {npc:6446}",

	-- Step 5: Tazan's Key
	-- {quest:1859} Therzok · {npc:6466} Gamon · {object:172982} Valley of Strength · {item:7208} Tazan's Key · {item:7209} Tazan's Satchel · {spell:1804} Pick Lock
	["{quest:1859} hands the satchel back: now open it. {npc:6466} (level 12) kneels by the innkeeper in the inn in the {object:172982}; stealth up and pick his pocket for {item:7208} (do not kill him: the key almost never drops). Players often kill him, so you may wait up to 5 minutes for him. Then use the key on {item:7209} in your bags. If you have trained {spell:1804}, you can pick the satchel's lock instead."] = "{quest:1859} te devuelve el morral: ahora ábrelo. {npc:6466} (nivel 12) está arrodillado junto al posadero en la posada de {object:172982}; entra en sigilo y róbale {item:7208} (no lo mates: la llave casi nunca cae). Los jugadores suelen matarlo, así que puede que lo esperes hasta 5 minutos. Luego usa la llave sobre {item:7209} en tus bolsas. Si entrenaste {spell:1804}, puedes forzar la cerradura del morral en su lugar.",
	-- {item:7208} Tazan's Key
	["Pick Pocket Gamon for {item:7208}"] = "Roba a Gamon para {item:7208}",
	-- {item:7209} Tazan's Satchel
	["{item:7209}, once you have the key"] = "{item:7209}, cuando tengas la llave",
	-- {item:7295} Tazan's Logbook
	["{item:7295}, from the satchel"] = "{item:7295}, de la cartera",

	-- Step 6: Therzok's reward
	-- {npc:6446} Therzok
	["{npc:6446}'s reward"] = "Recompensa de {npc:6446}",

	-- Step 7: Mennet Carkad
	-- {npc:2130} Marion Call · {area:2119} Gallows' End Tavern · {area:159} Brill · {quest:1885} Mennet Carkad · {zone:1458} Undercity
	["At 10 {npc:2130}, the rogue trainer upstairs in the {area:2119} in {area:159}, sends you to {quest:1885} in the {zone:1458}."] = "A nivel 10, {npc:2130}, la instructora de pícaros en el piso de arriba de {area:2119} en {area:159}, te manda con {quest:1885} en {zone:1458}.",

	-- Step 8: The Rogues' Quarter
	-- {object:36073} Rogues' Quarter
	["The {object:36073}"] = "{object:36073}",
	-- {quest:1885} Mennet Carkad · {object:36073} Rogues' Quarter
	["{quest:1885} stands in the {object:36073}."] = "{quest:1885} está en {object:36073}.",

	-- Step 9: Astor Hadren
	-- {npc:6497} Astor Hadren · {area:228} Sepulcher · {zone:1458} Undercity
	["{npc:6497} (level 13) walks the road between the {area:228} and the {zone:1458}, north of the {area:228}. He looks like a friendly traveller with no quest mark, and both of his answers turn him hostile. His letter always drops, but guards nearby can take the kill and leave no loot; only one rogue per kill gets the letter. He is back 5 minutes after a death."] = "{npc:6497} (nivel 13) recorre el camino entre {area:228} y {zone:1458}, al norte de {area:228}. Parece un viajero amistoso sin marca de misión, y cualquiera de sus dos respuestas lo vuelve hostil. Su carta siempre cae, pero los guardias cercanos pueden quedarse con la muerte y no dejar botín; solo un pícaro por muerte obtiene la carta. Vuelve 5 minutos después de morir.",

	-- Step 10: Back to Mennet Carkad
	-- {npc:6467} Mennet Carkad
	["Back to {npc:6467}"] = "De vuelta con {npc:6467}",

	-- Step 11: Andron Gant
	-- {npc:6522} Andron Gant
	["{npc:6522} is in the Apothecarium, in its biggest room, where two huge guards watch a small bridge. His ledger is on the bookshelf in the back room behind him, not the shelf on the wall next to him."] = "{npc:6522} está en el Boticarium, en su sala más grande, donde dos guardias enormes vigilan un puentecito. Su libro de cuentas está en la estantería de la sala de atrás, detrás de él, no en el estante de la pared a su lado.",

	-- Step 12: Mennet Carkad and Varimathras
	-- {npc:6467} Mennet Carkad · {npc:2425} Varimathras
	["{npc:6467} and {npc:2425}"] = "{npc:6467} y {npc:2425}",
	-- {npc:6467} Mennet Carkad · {npc:2425} Varimathras · {object:36126} Royal Quarter · {npc:6522} Andron Gant
	["{npc:6467} sends the ledger on to {npc:2425}, the big demon in the middle of the Hall of the Dark Lady in the {object:36126}, past its elite guards; the way in is the passage off the Apothecarium. If you lose the ledger, take another from {npc:6522}'s bookshelf."] = "{npc:6467} manda el libro de cuentas a {npc:2425}, el demonio grande en el centro de la Sala de la Dama Oscura en {object:36126}, pasando sus guardias élite; la entrada es el pasaje que sale del Boticarium. Si pierdes el libro, toma otro de la estantería de {npc:6522}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 10 {npc:2130}, the rogue trainer in the {area:2119} in {area:159}, sends you to {quest:1885} in the {zone:1458}."] = "A nivel 10, {npc:2130}, la instructora de pícaros de {area:2119} en {area:159}, te envía con {quest:1885} en {zone:1458}.",
	-- ["At 10 {npc:3170}, the rogue trainer in {area:362}, sends you to {quest:1859} in {zone:1454}."] = "A nivel 10, {npc:3170}, el instructor de pícaros de {area:362}, te envía con {quest:1859} en {zone:1454}.",
	-- ["Tazan"] = "Tazan",
	-- ["{item:7208}: Gamon"] = "{item:7208}: Gamon",
	-- ["{item:7209}: Tazan"] = "{item:7209}: Tazan",
	-- ["{npc:6466} drinks in the inn in the {object:172982}. Pick his pocket for {item:7208}, then open {item:7209}."] = "{npc:6466} bebe en la posada de {object:172982}. Róbale {item:7208} y luego abre {item:7209}.",
	-- ["{npc:6467} sends the ledger on to {npc:2425} in the Hall of the Dark Lady, the {object:36126}."] = "{npc:6467} envía el libro de cuentas a {npc:2425}, en el Hall of the Dark Lady, {object:36126}.",
	-- ["{npc:6494} stands on the {zone:1413} coast south of {area:392}. Kill him for his satchel."] = "{npc:6494} está en la costa de {zone:1413}, al sur de {area:392}. Mátalo para obtener su cartera.",
	-- ["{npc:6497} (level 13) walks the road between the {area:228} and the {zone:1458}, north of the {area:228}. He looks like a friendly traveller with no quest mark. Talk to him and pick both of his answers: he turns hostile. Kill him for the letter (it always drops). Fight him away from guards, who can take the kill and leave no loot; only one rogue per kill gets the letter. He is back 5 minutes after a death."] = "{npc:6497} (nivel 13) recorre el camino entre {area:228} y {zone:1458}, al norte de {area:228}. Parece un viajero amistoso sin marca de misión. Háblale y elige sus dos respuestas: se vuelve hostil. Mátalo para la carta (siempre cae). Pelea con él lejos de los guardias, que pueden quedarse con la muerte y no dejar botín; solo un pícaro por muerte recibe la carta. Vuelve 5 minutos después de morir.",
	-- ["{npc:6497} stands north-east of the {area:228}. Take his Letter of Introduction from him."] = "{npc:6497} está al noreste de {area:228}. Recibe de él su carta de presentación.",
	-- ["{npc:6522}'s ledger sits on the bookshelf beside him."] = "El libro de cuentas de {npc:6522} está en el librero junto a él.",
}
