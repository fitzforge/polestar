-- Spanish (Latin America) (esMX): the guide forever/class/rogue/plundering-the-plunderers (forever/class/rogue/plundering-the-plunderers.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:7676} Thistle Tea
	["Ten {item:7676}, the rogue energy drink, from the Horde lockpicking jobs at 16."] = "Diez {item:7676}, la bebida de energía de los pícaros, de los trabajos de forzar cerraduras de la Horda a nivel 16.",

	-- Step 1: To Orgrimmar!
	-- {npc:3170} Kaplak · {area:362} Razor Hill · {npc:3401} Shenthul · {zone:1454} Orgrimmar
	["At 16 {npc:3170}, the rogue trainer in {area:362}, sends you to {npc:3401} in {zone:1454}."] = "A nivel 16, {npc:3170}, el instructor de pícaros de {area:362}, te envía con {npc:3401} en {zone:1454}.",

	-- Step 2: Find the Shattered Hand
	-- {npc:6467} Mennet Carkad · {object:36073} Rogues' Quarter · {npc:3401} Shenthul · {zone:1454} Orgrimmar · {quest:1998} Fenwick Thatros · {zone:1421} Silverpine Forest
	["At 16 {npc:6467} in the {object:36073} sends you to {npc:3401} in {zone:1454}. Take {quest:1998} from him too; it is done in {zone:1421} at the end of this guide."] = "A nivel 16, {npc:6467} en {object:36073} te envía con {npc:3401} en {zone:1454}. Acepta también {quest:1998} de él; se completa en {zone:1421} al final de esta guía.",

	-- Step 3: Shenthul and Zando'zan
	-- {npc:3401} Shenthul · {quest:2379} Zando'zan
	["{npc:3401} and {quest:2379}"] = "{npc:3401} y {quest:2379}",
	-- {zone:1458} Undercity · {zone:1411} Durotar · {npc:3401} Shenthul · {quest:2379} Zando'zan · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {spell:1804} Pick Lock
	["Undead take the zeppelin from the towers outside the {zone:1458} to {zone:1411}. {npc:3401} and {quest:2379} stand in the {object:172960}, the canyon under the {object:172982}. Train {spell:1804} from {npc:3401} (or any rogue trainer) now if you lack it: this job is a lockpicking test."] = "Los no-muertos toman el zepelín desde las torres afuera de {zone:1458} hasta {zone:1411}. {npc:3401} y {quest:2379} están en {object:172960}, el cañón debajo de {object:172982}. Entrena ahora {spell:1804} con {npc:3401} (o cualquier instructor de pícaros) si no la tienes: este trabajo es una prueba de forzar cerraduras.",

	-- Step 4: Wrenix the Wretched
	-- {area:392} Ratchet · {zone:1413} Barrens · {npc:7161} Wrenix the Wretched · {item:7970} E.C.A.C. · {item:5060} Thieves' Tools · {spell:1804} Pick Lock
	["Fly or walk to {area:392} on the {zone:1413} coast. {npc:7161} stands in a small shed near the bank, up the hill to the left before the docks. His Gizmotronic Apparatus beside him hands out what the job needs: take an {item:7970} and {item:5060} ({spell:1804} does not work without the tools in your bags)."] = "Vuela o camina a {area:392}, en la costa de {zone:1413}. {npc:7161} está en un cobertizo cerca del banco, subiendo la colina a la izquierda antes de los muelles. Su Aparato gizmotrónico, a su lado, entrega lo que hace falta para el trabajo: toma un {item:7970} y {item:5060} ({spell:1804} no funciona sin las herramientas en tus bolsas).",

	-- Step 5: Southsea Treasure
	-- {area:392} Ratchet · {object:123462} The Jewel of the Southsea · {npc:7168} Polly · {item:7970} E.C.A.C. · {item:7968} Southsea Treasure
	-- was: ["Follow the coast south from {area:392} to the first beached pirate ship, the Tide Razor, and climb aboard up its bow. On the middle deck the Buccaneer's Strongboxes come back fast: pick them until your Lockpicking is about 30 (a few are trapped with a frost nova or turn you into a rat; picking still works as a rat). Keep picking while they still give skill: the poisons job at 20 ends at a lockbox that needs about 75, and these boxes are the closest practice. Then go down to the bottom hold and pick the lock of {object:123462}: it is empty, but opening it calls a giant level 50 {npc:7168} into the next room. Stay stealthed, put the {item:7970} on your action bar, target {npc:7168} and use it: the parrot shrinks to level 18. Kill it for the {item:7968}."] = "Sigue la costa al sur desde {area:392} hasta el primer barco pirata varado, el Navaja de la Marea, y sube a bordo por la proa. En la cubierta del medio, las cajas fuertes de bucanero vuelven rápido: fuérzalas hasta tener unos 30 de Forzar cerraduras (algunas tienen trampa con nova de escarcha o te convierten en rata; como rata igual puedes forzar). Sigue forzando mientras den habilidad: el trabajo de venenos a nivel 20 termina en una caja que necesita unos 75, y estas cajas son la práctica más cercana. Luego baja a la bodega de abajo y fuerza la cerradura de {object:123462}: está vacío, pero abrirlo llama a una {npc:7168} gigante de nivel 50 a la sala siguiente. Quédate en sigilo, pon {item:7970} en tu barra de acción, selecciona a {npc:7168} y úsalo: el loro se encoge a nivel 18. Mátalo para {item:7968}."
	["Follow the coast south from {area:392} to the first beached pirate ship, the Tide Razor, and climb aboard up its bow. On the middle deck the Buccaneer's Strongboxes come back fast: pick them until your Lockpicking is about 30 (a few are trapped with a frost nova or turn you into a rat; picking still works as a rat). Keep picking while they still give skill: the poisons job at 20 ends at a lockbox that needs about 75, and these boxes are the closest practice. Then go down to the bottom hold and pick the lock of {object:123462}: it is empty, but opening it calls a giant level 50 {npc:7168} into the next room. The {item:7970}, used on {npc:7168} from stealth, shrinks the parrot to level 18, and it drops the {item:7968}."] = "Sigue la costa al sur desde {area:392} hasta el primer barco pirata varado, el Navaja de la Marea, y sube a bordo por la proa. En la cubierta del medio, las cajas fuertes de bucanero vuelven rápido: fuérzalas hasta tener unos 30 de Forzar cerraduras (algunas tienen trampa con nova de escarcha o te convierten en rata; como rata igual puedes forzar). Sigue forzando mientras den habilidad: el trabajo de venenos a nivel 20 termina en una caja que necesita unos 75, y estas cajas son la práctica más cercana. Luego baja a la bodega de abajo y fuerza la cerradura de {object:123462}: está vacío, pero abrirlo llama a una {npc:7168} gigante de nivel 50 a la sala siguiente. El {item:7970}, usado sobre {npc:7168} en sigilo, encoge al loro a nivel 18, y suelta {item:7968}.",
	-- {item:7968} Southsea Treasure · {npc:7168} Polly · {item:7970} E.C.A.C.
	["{item:7968}: {npc:7168}, after the {item:7970}"] = "{item:7968}: {npc:7168}, después de {item:7970}",

	-- Step 6: Back to Wrenix the Wretched
	-- {npc:7161} Wrenix the Wretched
	["Back to {npc:7161}"] = "Regresa con {npc:7161}",
	-- {npc:7161} Wrenix the Wretched · {item:7676} Thistle Tea
	["{npc:7161}: ten {item:7676}"] = "{npc:7161}: diez {item:7676}",

	-- Step 7: Fenwick Thatros
	-- {zone:1454} Orgrimmar · {zone:1458} Undercity · {quest:1998} Fenwick Thatros · {area:1338} Lordamere Lake · {area:228} Sepulcher
	["Take the zeppelin from {zone:1454} to the {zone:1458} and head south into Silverpine. {quest:1998} (level 16) stands alone on the old ferry dock on {area:1338}, north-east of the {area:228}. His Uppercut knocks you back, so do not fight him at the dock's edge. He always drops his head and is back 4 1/2 minutes after a death."] = "Toma el zepelín de {zone:1454} a {zone:1458} y ve al sur hacia Bosque de Argénteos. {quest:1998} (nivel 16) está solo en el viejo muelle del transbordador de {area:1338}, al noreste de {area:228}. Su Gancho te empuja hacia atrás, así que no pelees con él en el borde del muelle. Siempre suelta su cabeza y vuelve 4 minutos y medio después de morir.",

	-- Step 8: Mennet Carkad
	-- {item:5060} Thieves' Tools · {npc:6566} Estelle Gendry · {object:36073} Rogues' Quarter
	["If you have no {item:5060} left, ask {npc:6566}, the outfitter in the {object:36073}."] = "Si no te quedan {item:5060}, pídeselas a {npc:6566}, la proveedora en {object:36073}.",

	-- Step 9: Ambermill
	-- {area:233} Ambermill · {object:103815} Ambermill Strongbox · {item:5060} Thieves' Tools
	["The Kirin Tor keep their reports in walled {area:233}, in south-east Silverpine. Facing the town hall, take the building on the right: the {object:103815} is in a corner room upstairs (any Lockpicking opens it; the {item:5060} must be in your bags). Three casters of level 19-20 guard that floor and see through stealth, one walking in and out of the strongbox room: time it or fight them one at a time."] = "El Kirin Tor guarda sus informes en {area:233}, amurallado, en el sureste de Bosque de Argénteos. De frente al ayuntamiento, entra al edificio de la derecha: {object:103815} está en una sala de la esquina en el piso de arriba (cualquier nivel de Forzar cerraduras la abre; {item:5060} tiene que estar en tus bolsas). Tres lanzadores de hechizos de nivel 19-20 custodian ese piso y ven a través del sigilo, uno entra y sale de la sala de la caja: calcula el momento o pelea con ellos de a uno.",

	-- Step 10: Back to Mennet Carkad
	-- {npc:6467} Mennet Carkad
	["Back to {npc:6467}"] = "Regresa con {npc:6467}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Fly or ride to {area:392} on the {zone:1413} coast. {npc:7161} stands in town with his Gizmotronic Apparatus: buy an {item:7970} and {item:5060} from the apparatus before you go."] = "Vuela o cabalga a {area:392}, en la costa de {zone:1413}. {npc:7161} está en el pueblo con su Aparato Gizmotrónico: compra un {item:7970} y {item:5060} en el aparato antes de irte.",
	-- ["Follow the coast south from {area:392} to the first beached pirate ship, the Tide Razor, and climb aboard up its bow. On the middle deck the Buccaneer's Strongboxes come back fast: pick them until your Lockpicking is about 30 (a few are trapped with a frost nova or turn you into a rat; picking still works as a rat). Keep picking while they still give skill: the poisons job at 20 ends at a lockbox that needs about 75, and these boxes are the closest practice. Then go down to the bottom hold and pick the lock of {object:123462}: it is empty, but opening it calls a giant level 50 {npc:7168} into the next room. Stay stealthed, put the {item:7970} on your action bar, target {npc:7168} and use it: the parrot shrinks to level 18. Kill it for the {item:7968}."] = "Sigue la costa al sur desde {area:392} hasta el primer barco pirata varado, el Navaja de la Marea, y sube a bordo por la proa. En la cubierta del medio, las cajas fuertes de bucanero vuelven rápido: fuérzalas hasta tener unos 30 de Forzar cerraduras (algunas tienen trampa con nova de escarcha o te convierten en rata; como rata igual puedes forzar). Sigue forzando mientras den habilidad: el trabajo de venenos a nivel 20 termina en una caja que necesita unos 75, y estas cajas son la práctica más cercana. Luego baja a la bodega de abajo y fuerza la cerradura de {object:123462}: está vacío, pero abrirlo llama a una {npc:7168} gigante de nivel 50 a la sala siguiente. Quédate en sigilo, pon {item:7970} en tu barra de acción, selecciona a {npc:7168} y úsalo: el loro se encoge a nivel 18. Mátalo para {item:7968}.",
	-- ["South along the coast from {area:392}, at the Southsea pirates' camp. If an unusually hostile parrot attacks you, use the {item:7970} on it (the quest's own advice)."] = "Al sur por la costa desde {area:392}, en el campamento de los piratas de los Mares del Sur. Si te ataca un loro inusualmente hostil, usa el {item:7970} en él (el consejo de la propia misión).",
	-- ["Take the zeppelin from {zone:1454} to the {zone:1458} and ride south into Silverpine. {quest:1998} stands north-east of the {area:228}."] = "Toma el zepelín de {zone:1454} a {zone:1458} y cabalga al sur hacia Argénteos. {quest:1998} está al noreste de {area:228}.",
	-- ["The Kirin Tor keep their reports at {area:233}, in south-east Silverpine: pick the lock on the {object:103815}."] = "El Kirin Tor guarda sus informes en {area:233}, en el sureste de Argénteos: fuerza la cerradura de {object:103815}.",
	-- ["Undead take the zeppelin from the towers outside the {zone:1458} to {zone:1411}. {npc:3401} and {quest:2379} stand in the {object:172960}, the canyon under the {object:172982}."] = "Los no-muertos toman el zepelín de las torres a las afueras de {zone:1458} a {zone:1411}. {npc:3401} y {quest:2379} están en {object:172960}, el cañón bajo {object:172982}.",
}
