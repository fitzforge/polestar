-- Spanish (Latin America) (esMX): the guide forever/collectibles/mounts/alliance/swift-horse (forever/collectibles/mounts/alliance/swift-horse.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Horse"] = "Caballo presto",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} de oficial",
	-- {npc:4732} Randal Hunter · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {skill:762} Riding · {faction:72} Stormwind · {quest:99206} Swift as the Wind
	["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 60 {npc:4732} teaches Journeyman {skill:762} to Humans for 1,000g (10% less at Honored with {faction:72}). Take {npc:4732}'s quest, {quest:99206}, as you train: it sends you to {npc:384} for your free first swift horse. Other races train it at their own race's riding trainer. More swift horses cost 200g each here."] = "",
	-- {npc:4732} Randal Hunter
	["{npc:4732}, riding trainer"] = "{npc:4732}, instructor de equitación",

	-- Step 2: Your free swift horse
	["Your free swift horse"] = "",
	-- {npc:384} Katie Hunter · {quest:99206} Swift as the Wind · {quest:99213} An Epic Ride
	["{npc:384} takes {quest:99206} and offers {quest:99213}: talk to each armored horse in her pen, then go back to {npc:384} and pick the one you like as your reward."] = "",
	["pick your swift horse"] = "",

	-- Step 3: Horse Riding for other races
	-- {spell:824} Horse Riding
	["{spell:824} for other races"] = "{spell:824} para otras razas",
	-- {spell:824} Horse Riding · {skill:762} Riding · {npc:4732} Randal Hunter · {faction:72} Stormwind
	["Any Alliance race can buy these horses, but riding one also takes {spell:824}, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "Cualquier raza de la Alianza puede comprar estos caballos, pero para montar uno también hace falta {spell:824}, que solo los humanos reciben con {skill:762}. {npc:4732} se la enseña a las demás razas una vez que están en Exaltado con {faction:72} (la guía de reputación de Ventormenta muestra el camino). Hasta entonces, no le compres un caballo a este personaje.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Elige un color",
	-- {npc:384} Katie Hunter
	["Your first swift horse is free through the quest above. {npc:384} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18776} Swift Palomino
	["{item:18776}, 200g"] = "{item:18776}, 200g",
	-- {item:18777} Swift Brown Steed
	["{item:18777}, 200g"] = "{item:18777}, 200g",
	-- {item:18778} Swift White Steed
	["{item:18778}, 200g"] = "{item:18778}, 200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:384} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:384} vende los demás colores (200g cada uno en el cliente de Forever). Compra los que quieras, o ninguno si te gusta la montura que te dieron.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 60 {npc:4732} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift horse for 200g at level 60."] = "{npc:4732} y el corral de caballos de {npc:384} están en {area:88}, en el este de {zone:1429}. A nivel 60, {npc:4732} enseña {skill:762} de oficial (1,000g según los diseñadores de Blizzard); Blizzard dice que aprender a montar te da una montura. El cliente de Forever vende cada caballo presto a 200g a nivel 60.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 60 {npc:4732} teaches Journeyman {skill:762} to Humans for 1,000g (10% less at Honored with {faction:72}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift horse costs 200g here."] = "El corral de caballos de {npc:4732} y {npc:384} está en {area:88}, en el este de {zone:1429}. A nivel 60 {npc:4732} enseña {skill:762} de oficial a los humanos por 1.000 de oro (10% menos en Honorable con {faction:72}); Blizzard dice que viene con una montura. Las demás razas la entrenan con el instructor de equitación de su raza. Cada caballo veloz cuesta 200 de oro aquí.",
}
