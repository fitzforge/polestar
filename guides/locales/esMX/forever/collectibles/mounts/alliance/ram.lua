-- Spanish (Latin America) (esMX): the guide forever/collectibles/mounts/alliance/ram (forever/collectibles/mounts/alliance/ram.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Ram"] = "Carnero",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Aprende a montar",
	-- {area:803} Amberstill Ranch · {area:131} Kharanos · {zone:1432} Loch Modan · {npc:4772} Ultham Ironhorn · {npc:1261} Veron Amberstill · {skill:762} Riding · {faction:47} Ironforge · {quest:97018} Learning to Ride
	["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 40 {npc:4772} teaches {skill:762} to Dwarves for 100g (10% less at Honored with {faction:47}). Take {npc:4772}'s quest, {quest:97018}, as you train: it sends you to {npc:1261} for your free first ram. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:4772} Ultham Ironhorn
	["{npc:4772}, riding trainer"] = "{npc:4772}, instructor de equitación",

	-- Step 2: Your free ram
	["Your free ram"] = "",
	-- {npc:1261} Veron Amberstill · {quest:97018} Learning to Ride · {quest:97017} Your First Riding Ram
	["{npc:1261} takes {quest:97018} and offers {quest:97017}: talk to each ram at the ranch, then go back to {npc:1261} and pick the one you like as your reward. It's one free mount per character."] = "",
	["pick your ram"] = "",

	-- Step 3: Ram Riding for other races
	-- {spell:826} Ram Riding
	["{spell:826} for other races"] = "{spell:826} para otras razas",
	-- {spell:826} Ram Riding · {skill:762} Riding · {npc:4772} Ultham Ironhorn · {faction:47} Ironforge
	["Any Alliance race can buy these rams, but riding one also takes {spell:826}, which only Dwarves get with {skill:762}. {npc:4772} teaches it to other races once they are Exalted with {faction:47} (the Ironforge Reputation guide shows the way). Until then, don't buy a ram for this character."] = "Cualquier raza de la Alianza puede comprar estos carneros, pero para montar uno también hace falta {spell:826}, que solo los enanos reciben con {skill:762}. {npc:4772} se la enseña a las demás razas una vez que están en Exaltado con {faction:47} (la guía de reputación de Forjaz muestra el camino). Hasta entonces, no le compres un carnero a este personaje.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Elige un color",
	-- {npc:1261} Veron Amberstill
	["Your first ram is free through the quest above. {npc:1261} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:5864} Gray Ram
	["{item:5864}, 20g"] = "{item:5864}, 20 o",
	-- {item:5872} Brown Ram
	["{item:5872}, 20g"] = "{item:5872}, 20 o",
	-- {item:5873} White Ram
	["{item:5873}, 20g"] = "{item:5873}, 20 o",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 40 {npc:4772} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Alliance race ride these."] = "La {area:803} está al este de {area:131}, en el camino a {zone:1432}; {npc:4772} está junto a los carneros de {npc:1261}. A nivel 40, {npc:4772} enseña {skill:762} (100 o según los diseñadores de Blizzard), y aprenderla te da una montura. El cliente de Forever permite montarlos a todas las razas de la Alianza.",
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 40 {npc:4772} teaches {skill:762} to Dwarves for 100g (10% less at Honored with {faction:47}), and it comes with a ram. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{area:803} está al este de {area:131}, en el camino a {zone:1432}; {npc:4772} está junto a los carneros de {npc:1261}. A nivel 40 {npc:4772} enseña {skill:762} a los enanos por 100 de oro (10% menos en Honorable con {faction:47}), y viene con un carnero. Las demás razas aprenden {skill:762}, con su propia primera montura, con el instructor de equitación de su raza.",
	-- ["{npc:1261} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:1261} vende los otros colores (20 o cada uno en el cliente de Forever). Compra los que quieras, o ninguno si te gusta la montura que te dieron.",
}
