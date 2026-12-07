-- Spanish (Latin America) (esMX): the guide forever/collectibles/mounts/alliance/swift-saber (forever/collectibles/mounts/alliance/swift-saber.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Saber"] = "Sable presto",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} de oficial",
	-- {npc:4753} Jartsam · {npc:4730} Lelanai · {area:1658} Cenarion Enclave · {faction:69} Darnassus · {skill:762} Riding · {quest:99205} Swift as the Wind
	["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 60 {npc:4753} teaches Journeyman {skill:762} to Night Elves for 1,000g (10% less at Honored with {faction:69}). Take {npc:4753}'s quest, {quest:99205}, as you train: it sends you to {npc:4730} for your free first swift saber. Other races train it at their own race's riding trainer. More swift sabers cost 200g each here."] = "",
	-- {npc:4753} Jartsam
	["{npc:4753}, riding trainer"] = "{npc:4753}, instructor de equitación",

	-- Step 2: Your free swift saber
	["Your free swift saber"] = "",
	-- {npc:4730} Lelanai · {quest:99205} Swift as the Wind · {quest:99214} An Epic Ride
	["{npc:4730} takes {quest:99205} and offers {quest:99214}: talk to each armored saber in the riding grounds, then go back to {npc:4730} and pick the one you like as your reward."] = "",
	["pick your swift saber"] = "",

	-- Step 3: Tiger Riding for other races
	-- {spell:828} Tiger Riding
	["{spell:828} for other races"] = "{spell:828} para otras razas",
	-- {spell:828} Tiger Riding · {skill:762} Riding · {npc:4753} Jartsam · {faction:69} Darnassus
	["Any Alliance race can buy these sabers, but riding one also takes {spell:828}, which only Night Elves get with {skill:762}. {npc:4753} teaches it to other races once they are Exalted with {faction:69} (the Darnassus Reputation guide shows the way). Until then, don't buy a saber for this character."] = "Cualquier raza de la Alianza puede comprar estos sables, pero para montar uno también hace falta {spell:828}, que solo los elfos de la noche reciben con {skill:762}. {npc:4753} se la enseña a las demás razas una vez que están en Exaltado con {faction:69} (la guía de reputación de Darnassus muestra el camino). Hasta entonces, no le compres un sable a este personaje.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Elige un color",
	-- {npc:4730} Lelanai
	["Your first swift saber is free through the quest above. {npc:4730} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18766} Reins of the Swift Frostsaber
	["{item:18766}, 200g"] = "{item:18766}, 200 o",
	-- {item:18767} Reins of the Swift Mistsaber
	["{item:18767}, 200g"] = "{item:18767}, 200 o",
	-- {item:18902} Reins of the Swift Stormsaber
	["{item:18902}, 200g"] = "{item:18902}, 200 o",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:4730} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4730} vende los otros colores (200 o cada uno en el cliente de Forever). Compra los que quieras, o ninguno si te gusta la montura que te dieron.",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 60 {npc:4753} teaches Journeyman {skill:762} to Night Elves for 1,000g (10% less at Honored with {faction:69}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift saber costs 200g here."] = "Los sables de {npc:4753} y {npc:4730} están en el campo de equitación de {area:1658}, en {faction:69}. A nivel 60 {npc:4753} enseña {skill:762} de oficial a los elfos de la noche por 1.000 de oro (10% menos en Honorable con {faction:69}); Blizzard dice que viene con una montura. Las demás razas la entrenan con el instructor de equitación de su raza. Cada sable veloz cuesta 200 de oro aquí.",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {zone:1457}. At 60 {npc:4753} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift saber for 200g at level 60."] = "{npc:4753} y los sables de {npc:4730} están en el campo de equitación de {area:1658}, en {zone:1457}. A nivel 60, {npc:4753} enseña {skill:762} de oficial (1,000 o según los diseñadores de Blizzard); Blizzard dice que aprender equitación otorga una montura. El cliente de Forever vende cada sable presto por 200 o a nivel 60.",
}
