-- Spanish (Latin America) (esMX): the guide forever/collectibles/mounts/alliance/swift-ram (forever/collectibles/mounts/alliance/swift-ram.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Ram"] = "Carnero presto",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} de oficial",
	-- {area:803} Amberstill Ranch · {area:131} Kharanos · {zone:1432} Loch Modan · {npc:4772} Ultham Ironhorn · {npc:1261} Veron Amberstill · {skill:762} Riding · {faction:47} Ironforge · {quest:99209} Swift as the Wind
	["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} to Dwarves for 1,000g (10% less at Honored with {faction:47}). Take {npc:4772}'s quest, {quest:99209}, as you train: it sends you to {npc:1261} for your free first swift ram. Other races train it at their own race's riding trainer. More swift rams cost 200g each here."] = "",
	-- {npc:4772} Ultham Ironhorn
	["{npc:4772}, riding trainer"] = "{npc:4772}, instructor de equitación",

	-- Step 2: Your free swift ram
	["Your free swift ram"] = "",
	-- {npc:1261} Veron Amberstill · {quest:99209} Swift as the Wind · {quest:99210} An Epic Ride
	["{npc:1261} takes {quest:99209} and offers {quest:99210}: talk to each armored ram at the ranch, then go back to {npc:1261} and pick the one you like as your reward."] = "",
	["pick your swift ram"] = "",

	-- Step 3: Ram Riding for other races
	-- {spell:826} Ram Riding
	["{spell:826} for other races"] = "{spell:826} para otras razas",
	-- {spell:826} Ram Riding · {skill:762} Riding · {npc:4772} Ultham Ironhorn · {faction:47} Ironforge
	["Any Alliance race can buy these rams, but riding one also takes {spell:826}, which only Dwarves get with {skill:762}. {npc:4772} teaches it to other races once they are Exalted with {faction:47} (the Ironforge Reputation guide shows the way). Until then, don't buy a ram for this character."] = "Cualquier raza de la Alianza puede comprar estos carneros, pero para montar uno también hace falta {spell:826}, que solo los enanos reciben con {skill:762}. {npc:4772} se la enseña a las demás razas una vez que están en Exaltado con {faction:47} (la guía de reputación de Forjaz muestra el camino). Hasta entonces, no le compres un carnero a este personaje.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Elige un color",
	-- {npc:1261} Veron Amberstill
	["Your first swift ram is free through the quest above. {npc:1261} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18785} Swift White Ram
	["{item:18785}, 200g"] = "{item:18785}, 200 o",
	-- {item:18786} Swift Brown Ram
	["{item:18786}, 200g"] = "{item:18786}, 200 o",
	-- {item:18787} Swift Gray Ram
	["{item:18787}, 200g"] = "{item:18787}, 200 o",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift ram for 200g at level 60."] = "La {area:803} está al este de {area:131}, en el camino a {zone:1432}; {npc:4772} está junto a los carneros de {npc:1261}. A nivel 60, {npc:4772} enseña {skill:762} de oficial (1000 o según los diseñadores de Blizzard); Blizzard dice que aprender equitación otorga una montura. El cliente de Forever vende cada carnero presto por 200 o a nivel 60.",
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} to Dwarves for 1,000g (10% less at Honored with {faction:47}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift ram costs 200g here."] = "{area:803} está al este de {area:131}, en el camino a {zone:1432}; {npc:4772} está junto a los carneros de {npc:1261}. A nivel 60 {npc:4772} enseña {skill:762} de oficial a los enanos por 1.000 de oro (10% menos en Honorable con {faction:47}); Blizzard dice que viene con una montura. Las demás razas la entrenan con el instructor de equitación de su raza. Cada carnero veloz cuesta 200 de oro aquí.",
	-- ["{npc:1261} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:1261} vende los otros colores (200 o cada uno en el cliente de Forever). Compra los que quieras, o ninguno si te gusta la montura que te dieron.",
}
