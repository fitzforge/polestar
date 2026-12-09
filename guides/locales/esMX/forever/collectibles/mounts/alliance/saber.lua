-- Spanish (Latin America) (esMX): the guide forever/collectibles/mounts/alliance/saber (forever/collectibles/mounts/alliance/saber.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Saber"] = "Sable",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Aprende a montar",
	-- {npc:4753} Jartsam · {npc:4730} Lelanai · {area:1658} Cenarion Enclave · {faction:69} Darnassus · {skill:762} Riding · {quest:97074} Learning to Ride
	["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 40 {npc:4753} teaches {skill:762} to Night Elves for 100g (10% less at Honored with {faction:69}). Take {npc:4753}'s quest, {quest:97074}, as you train: it sends you to {npc:4730} for your free first saber. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:4753} Jartsam
	["{npc:4753}, riding trainer"] = "{npc:4753}, instructor de equitación",

	-- Step 2: Your free saber
	["Your free saber"] = "",
	-- {npc:4730} Lelanai · {quest:97074} Learning to Ride · {quest:95511} Your First Feline Friend
	["{npc:4730} takes {quest:97074} and offers {quest:95511}: talk to each saber in the riding grounds, then go back to {npc:4730} and pick the one you like as your reward. It's one free mount per character."] = "",
	["pick your saber"] = "",

	-- Step 3: Tiger Riding for other races
	-- {spell:828} Tiger Riding
	["{spell:828} for other races"] = "{spell:828} para otras razas",
	-- {spell:828} Tiger Riding · {skill:762} Riding · {npc:4753} Jartsam · {faction:69} Darnassus
	["Any Alliance race can buy these sabers, but riding one also takes {spell:828}, which only Night Elves get with {skill:762}. {npc:4753} teaches it to other races once they are Exalted with {faction:69} (the Darnassus Reputation guide shows the way). Until then, don't buy a saber for this character."] = "Cualquier raza de la Alianza puede comprar estos sables, pero para montar uno también hace falta {spell:828}, que solo los elfos de la noche reciben con {skill:762}. {npc:4753} se la enseña a las demás razas una vez que están en Exaltado con {faction:69} (la guía de reputación de Darnassus muestra el camino). Hasta entonces, no le compres un sable a este personaje.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Elige un color",
	-- {npc:4730} Lelanai
	["Your first saber is free through the quest above. {npc:4730} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:8629} Reins of the Striped Nightsaber
	["{item:8629}, 20g"] = "{item:8629}, 20g",
	-- {item:8631} Reins of the Striped Frostsaber
	["{item:8631}, 20g"] = "{item:8631}, 20g",
	-- {item:8632} Reins of the Spotted Frostsaber
	["{item:8632}, 20g"] = "{item:8632}, 20g",
	["new in Forever, 20g; beta players found it here"] = "nuevo en Forever, 20 de oro; los jugadores de la beta lo encontraron aquí",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{item:274706} is a new Forever saber (level 40, 20g in the client) whose source is not known yet."] = "{item:274706} es un sable nuevo de Forever (nivel 40, 20g en el cliente) cuyo origen aún no se conoce.",
	-- ["{npc:4730} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4730} vende los demás colores (20g cada uno en el cliente de Forever). Compra los que quieras, o ninguno si te gusta la montura que te dieron.",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 40 {npc:4753} teaches {skill:762} to Night Elves for 100g (10% less at Honored with {faction:69}), and it comes with a saber. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "Los sables de {npc:4753} y {npc:4730} están en el campo de equitación de {area:1658}, en {faction:69}. A nivel 40 {npc:4753} enseña {skill:762} a los elfos de la noche por 100 de oro (10% menos en Honorable con {faction:69}), y viene con un sable. Las demás razas aprenden {skill:762}, con su propia primera montura, con el instructor de equitación de su raza.",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {zone:1457}. At 40 {npc:4753} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Alliance race ride these."] = "{npc:4753} y los sables de {npc:4730} están en el campo de equitación de {area:1658} en {zone:1457}. A nivel 40, {npc:4753} enseña {skill:762} (100g según los diseñadores de Blizzard), y al aprenderla recibes una montura. El cliente de Forever permite a todas las razas de la Alianza montarlos.",
}
