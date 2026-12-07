-- Spanish (Latin America) (esMX): the guide forever/collectibles/mounts/horde/swift-raptor (forever/collectibles/mounts/horde/swift-raptor.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Raptor"] = "Raptor presto",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} de oficial",
	-- {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {area:367} Sen'jin Village · {zone:1411} Durotar · {skill:762} Riding · {faction:530} Darkspear Trolls · {quest:99201} Swift as the Wind
	["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 60 {npc:7953} teaches Journeyman {skill:762} to Trolls for 1,000g (10% less at Honored with {faction:530}). Take {npc:7953}'s quest, {quest:99201}, as you train: it sends you to {npc:7952} for your free first swift raptor. Other races train it at their own race's riding trainer. More swift raptors cost 200g each here."] = "",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, instructor de equitación",

	-- Step 2: Your free swift raptor
	["Your free swift raptor"] = "",
	-- {npc:7952} Zjolnir · {quest:99201} Swift as the Wind · {quest:99218} An Epic Ride
	["{npc:7952} takes {quest:99201} and offers {quest:99218}: talk to each armored raptor beside him, then go back to {npc:7952} and pick the one you like as your reward."] = "",
	["pick your swift raptor"] = "",

	-- Step 3: Raptor Riding for other races
	-- {spell:10861} Raptor Riding
	["{spell:10861} for other races"] = "{spell:10861} para otras razas",
	-- {spell:10861} Raptor Riding · {skill:762} Riding · {npc:7953} Xar'Ti · {faction:530} Darkspear Trolls
	["Any Horde race can buy these raptors, but riding one also takes {spell:10861}, which only Trolls get with {skill:762}. {npc:7953} teaches it to other races once they are Exalted with {faction:530} (the Darkspear Trolls Reputation guide shows the way). Until then, don't buy a raptor for this character."] = "Cualquier raza de la Horda puede comprar estos raptores, pero para montar uno también hace falta {spell:10861}, que solo los trols reciben con {skill:762}. {npc:7953} se la enseña a las demás razas una vez que están en Exaltado con {faction:530} (la guía de reputación de los Trols Lanza Negra muestra el camino). Hasta entonces, no le compres un raptor a este personaje.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Elige un color",
	-- {npc:7952} Zjolnir
	["Your first swift raptor is free through the quest above. {npc:7952} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18788} Swift Blue Raptor
	["{item:18788}, 200g"] = "{item:18788}, 200 o",
	-- {item:18789} Swift Olive Raptor
	["{item:18789}, 200g"] = "{item:18789}, 200 o",
	-- {item:18790} Swift Orange Raptor
	["{item:18790}, 200g"] = "{item:18790}, 200 o",
	-- {item:46102} Whistle of the Venomhide Ravasaur
	["{item:46102} (level 60) is in the Forever client, but its source is not known yet."] = "{item:46102} (nivel 60) está en el cliente de Forever, pero aún no se sabe cómo se obtiene.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:7952} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7952} vende los otros colores (200 o cada uno en el cliente de Forever). Compra los que quieras, o ninguno si te gusta la montura que te dieron.",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 60 {npc:7953} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift raptor for 200g at level 60."] = "{npc:7953} y los raptores de {npc:7952} están en {area:367}, en la costa de {zone:1411}. A nivel 60, {npc:7953} enseña {skill:762} de oficial (1000 o según los diseñadores de Blizzard); Blizzard dice que aprender equitación otorga una montura. El cliente de Forever vende cada raptor presto por 200 o a nivel 60.",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 60 {npc:7953} teaches Journeyman {skill:762} to Trolls for 1,000g (10% less at Honored with {faction:530}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift raptor costs 200g here."] = "Los raptores de {npc:7953} y {npc:7952} están en {area:367}, en la costa de {zone:1411}. A nivel 60 {npc:7953} enseña {skill:762} de oficial a los trols por 1.000 de oro (10% menos en Honorable con {faction:530}); Blizzard dice que viene con una montura. Las demás razas la entrenan con el instructor de equitación de su raza. Cada raptor veloz cuesta 200 de oro aquí.",
}
