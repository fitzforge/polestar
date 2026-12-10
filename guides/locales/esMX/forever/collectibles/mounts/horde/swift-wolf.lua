-- Spanish (Latin America) (esMX): the guide forever/collectibles/mounts/horde/swift-wolf (forever/collectibles/mounts/horde/swift-wolf.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Wolf"] = "Lobo veloz",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} de oficial",
	-- {npc:4752} Kildar · {npc:3362} Ogunaro Wolfrunner · {faction:76} Orgrimmar · {object:172958} Valley of Honor · {skill:762} Riding · {quest:99204} Swift as the Wind
	["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} to Orcs for 1,000g (10% less at Honored with {faction:76}). Take {npc:4752}'s quest, {quest:99204}, as you train: it sends you to {npc:3362} for your free first swift wolf. Other races train it at their own race's riding trainer. More swift wolves cost 200g each here."] = "",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}, instructor de equitación",

	-- Step 2: Your free swift wolf
	["Your free swift wolf"] = "",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:99204} Swift as the Wind · {quest:99215} An Epic Ride
	["{npc:3362} takes {quest:99204} and offers {quest:99215}: talk to each armored wolf at the kennel, then go back to {npc:3362} and pick the one you like as your reward."] = "",
	["pick your swift wolf"] = "",

	-- Step 3: Wolf Riding for other races
	-- {spell:825} Wolf Riding
	["{spell:825} for other races"] = "{spell:825} para otras razas",
	-- {spell:825} Wolf Riding · {skill:762} Riding · {npc:4752} Kildar · {faction:76} Orgrimmar
	["Any Horde race can buy these wolves, but riding one also takes {spell:825}, which only Orcs get with {skill:762}. {npc:4752} teaches it to other races once they are Exalted with {faction:76} (the Orgrimmar Reputation guide shows the way). Until then, don't buy a wolf for this character."] = "Cualquier raza de la Horda puede comprar estos lobos, pero para montar uno también hace falta {spell:825}, que solo los orcos reciben con {skill:762}. {npc:4752} se la enseña a las demás razas una vez que están en Exaltado con {faction:76} (la guía de reputación de Orgrimmar muestra el camino). Hasta entonces, no le compres un lobo a este personaje.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Elige un color",
	-- {npc:3362} Ogunaro Wolfrunner
	["Your first swift wolf is free through the quest above. {npc:3362} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18796} Horn of the Swift Brown Wolf
	["{item:18796}, 200g"] = "{item:18796}, 200g",
	-- {item:18797} Horn of the Swift Timber Wolf
	["{item:18797}, 200g"] = "{item:18797}, 200g",
	-- {item:18798} Horn of the Swift Gray Wolf
	["{item:18798}, 200g"] = "{item:18798}, 200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3362} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3362} vende los demás colores (200g cada uno en el cliente de Forever). Compra los que quieras, o ninguno si te gusta la montura que te dieron.",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} to Orcs for 1,000g (10% less at Honored with {faction:76}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift wolf costs 200g here."] = "La perrera de {npc:4752} y {npc:3362} está en {object:172958} de {faction:76}. A nivel 60 {npc:4752} enseña {skill:762} de oficial a los orcos por 1.000 de oro (10% menos en Honorable con {faction:76}); Blizzard dice que viene con una montura. Las demás razas la entrenan con el instructor de equitación de su raza. Cada lobo veloz cuesta 200 de oro aquí.",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {zone:1454}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift wolf for 200g at level 60."] = "{npc:4752} y la perrera de {npc:3362} están en {object:172958} de {zone:1454}. A nivel 60, {npc:4752} enseña {skill:762} de oficial (1,000g según los diseñadores de Blizzard); Blizzard dice que aprender equitación otorga una montura. El cliente de Forever vende cada lobo veloz por 200g a nivel 60.",
}
