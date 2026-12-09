-- Spanish (Latin America) (esMX): the guide forever/professions/herbalism-mining (forever/professions/herbalism-mining.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Herbalism
	-- {skill:182} Herbalism
	["Learn {skill:182}"] = "Aprende {skill:182}",
	-- {zone:2521} Zephras Isle
	["No level needed; a {zone:2521} book teaches it too."] = "No hace falta nivel; un libro de {zone:2521} también la enseña.",

	-- Step 2: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "Aprende {skill:186}",

	-- Step 3: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Compra un {item:2901}",
	["A tool: it stays in your bags, and every vein needs it."] = "Una herramienta: queda en tus bolsas, y todos los filones la necesitan.",

	-- Step 4: Turn on Find Minerals · Professions tab (K by default)
	-- {spell:2580} Find Minerals
	["Turn on {spell:2580} · Professions tab (K by default)"] = "Activa {spell:2580} · pestaña de Profesiones (K por defecto)",
	["One kind at a time; the map marks both."] = "Un tipo a la vez; el mapa marca los dos.",

	-- Step 5: Gather Peacebloom and Silverleaf and mine Copper until 15
	-- {item:2447} Peacebloom · {item:765} Silverleaf
	["Gather {item:2447} and {item:765} and mine Copper until 15"] = "Recolecta {item:2447} y {item:765} y extrae cobre hasta 15",
	["Starting-area herbs and veins come back fast."] = "Las hierbas y los filones de las zonas de inicio reaparecen rápido.",

	-- Step 6: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 50
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 50"] = "Recolecta {item:2447}, {item:765} y {item:2449} y extrae cobre hasta 50",
	-- {item:2449} Earthroot
	["{item:2449} opens at 15, more points a sweep."] = "{item:2449} se abre a 15, más puntos por pasada.",

	-- Step 7: Train Journeyman Herbalism
	-- {skill:182} Herbalism
	["Train Journeyman {skill:182}"] = "Entrena {skill:182} de oficial",
	["Needs skill 50; starting-area trainers stop at 75."] = "Requiere habilidad 50; los instructores de las zonas de inicio no pasan de 75.",

	-- Step 8: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Entrena {skill:186} de oficial",
	-- {skill:182} Herbalism
	["Needs skill 50, as {skill:182} did."] = "Requiere habilidad 50, igual que {skill:182}.",

	-- Step 9: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 70
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 70"] = "Recolecta {item:2447}, {item:765} y {item:2449} y extrae cobre hasta 70",
	["The next zones hold more herbs and veins."] = "Las siguientes zonas tienen más hierbas y filones.",

	-- Step 10: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 85
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 85"] = "Recolecta {item:2447}, {item:765} y {item:2450} y extrae cobre y estaño hasta 85",
	-- {item:2450} Briarthorn
	["The next zones hold {item:2450} and Tin."] = "Las siguientes zonas tienen {item:2450} y estaño.",

	-- Step 11: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 100
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 100"] = "Recolecta {item:2447}, {item:765} y {item:2450} y extrae cobre y estaño hasta 100",
	["Herbs outnumber veins: the veins set the pace."] = "Hay más hierbas que filones: los filones marcan el ritmo.",

	-- Step 12: Gather Briarthorn and Bruiseweed and mine Tin until 125
	-- {item:2450} Briarthorn · {item:2453} Bruiseweed
	["Gather {item:2450} and {item:2453} and mine Tin until 125"] = "Recolecta {item:2450} y {item:2453} y extrae estaño hasta 125",

	-- Step 13: Train Expert Herbalism
	-- {skill:182} Herbalism
	["Train Expert {skill:182}"] = "Entrena {skill:182} de experto",
	["Needs skill 125; no points past 150 without it."] = "Requiere habilidad 125; sin ella no subes de 150.",

	-- Step 14: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Entrena {skill:186} de experto",
	-- {skill:182} Herbalism
	["Needs skill 125, as {skill:182} did."] = "Requiere habilidad 125, igual que {skill:182}.",

	-- Step 15: Gather Wild Steelbloom and Kingsblood and mine Iron until 150
	-- {item:3356} Kingsblood
	["Gather Wild Steelbloom and {item:3356} and mine Iron until 150"] = "Recolecta acérita salvaje y {item:3356} y extrae hierro hasta 150",
	-- {item:3356} Kingsblood
	["{item:3356} and Iron open at 125."] = "{item:3356} y el hierro se abren a 125.",

	-- Step 16: Gather Wild Steelbloom, Kingsblood and Liferoot and mine Iron until 175
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot
	["Gather {object:1623}, {item:3356} and {item:3357} and mine Iron until 175"] = "Recolecta {object:1623}, {item:3356} y {item:3357} y extrae hierro hasta 175",
	["The areas get busier as both skills rise."] = "Las zonas se llenan más a medida que suben las dos habilidades.",

	-- Step 17: Gather Liferoot, Fadeleaf and Goldthorn and mine Mithril until 185
	-- {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3818} and {item:3821} and mine Mithril until 185"] = "Recolecta {item:3357}, {item:3818} y {item:3821} y extrae mitril hasta 185",
	["Mithril opens at 175."] = "El mitril se abre a 175.",

	-- Step 18: Gather Liferoot, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 200
	-- {item:3357} Liferoot · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 200"] = "Recolecta {item:3357}, {item:3821} y mostacho de Khadgar y extrae hierro y mitril hasta 200",

	-- Step 19: Train Artisan Herbalism
	-- {skill:182} Herbalism
	["Train Artisan {skill:182}"] = "Entrena {skill:182} de artesano",
	["Needs skill 200; no points past 225 without it."] = "Requiere habilidad 200; sin ella no subes de 225.",

	-- Step 20: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Entrena {skill:186} de artesano",
	-- {skill:182} Herbalism
	["Needs skill 200, as {skill:182} did."] = "Requiere habilidad 200, igual que {skill:182}.",

	-- Step 21: Gather Fadeleaf, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 210
	-- {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3818}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 210"] = "Recolecta {item:3818}, {item:3821} y mostacho de Khadgar y extrae hierro y mitril hasta 210",
	["Higher zones: their creatures ask your level."] = "Zonas más altas: sus criaturas piden tu nivel.",

	-- Step 22: Gather Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 230
	-- {item:3821} Goldthorn
	["Gather {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 230"] = "Recolecta {item:3821} y mostacho de Khadgar y extrae hierro y mitril hasta 230",

	-- Step 23: Gather Sungrass and mine Mithril and Truesilver until 245
	-- {item:8838} Sungrass
	["Gather {item:8838} and mine Mithril and Truesilver until 245"] = "Recolecta {item:8838} y extrae mitril y veraplata hasta 245",
	-- {item:8838} Sungrass
	["{item:8838} opens at 230."] = "{item:8838} se abre a 230.",

	-- Step 24: Gather Purple Lotus and Sungrass and mine Mithril and Small Thorium until 260
	-- {item:8831} Purple Lotus · {item:8838} Sungrass
	["Gather {item:8831} and {item:8838} and mine Mithril and Small Thorium until 260"] = "Recolecta {item:8831} y {item:8838} y extrae mitril y torio pequeño hasta 260",
	["Small Thorium opens at 245."] = "El torio pequeño se abre a 245.",

	-- Step 25: Gather Sungrass and Golden Sansam and mine Mithril and Small Thorium until 275
	-- {item:8838} Sungrass · {item:13464} Golden Sansam
	["Gather {item:8838} and {item:13464} and mine Mithril and Small Thorium until 275"] = "Recolecta {item:8838} y {item:13464} y extrae mitril y torio pequeño hasta 275",

	-- Step 26: Gather Gromsblood, Golden Sansam and Dreamfoil and mine Small Thorium and Rich Thorium until 285
	-- {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil
	["Gather {item:8846}, {item:13464} and {item:13463} and mine Small Thorium and Rich Thorium until 285"] = "Recolecta {item:8846}, {item:13464} y {item:13463} y extrae torio pequeño y torio enriquecido hasta 285",
	["Rich Thorium opens at 275."] = "El torio enriquecido se abre a 275.",

	-- Step 27: Gather Dreamfoil, Mountain Silversage and Plaguebloom and mine Small Thorium and Rich Thorium until 300
	-- {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {item:13466} Plaguebloom
	["Gather {item:13463}, {item:13465} and {item:13466} and mine Small Thorium and Rich Thorium until 300"] = "Recolecta {item:13463}, {item:13465} y {item:13466} y extrae torio pequeño y torio enriquecido hasta 300",
}
