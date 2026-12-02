-- French (frFR): the guide forever/collectibles/mounts/alliance/horse (forever/collectibles/mounts/alliance/horse.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Horse"] = "Cheval",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Apprendre à monter",
	-- {npc:4732} Randal Hunter · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {skill:762} Riding · {faction:72} Stormwind · {quest:97170} Learning to Ride
	["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}). Take his quest, {quest:97170}, as you train: it sends you to {npc:384} for your free first horse. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:4732} Randal Hunter
	["{npc:4732}, riding trainer"] = "{npc:4732}, maître de monte",

	-- Step 2: Learning to Ride to Katie Hunter
	-- {quest:97170} Learning to Ride · {npc:384} Katie Hunter
	["{quest:97170} to {npc:384}"] = "",
	-- {npc:384} Katie Hunter · {quest:97170} Learning to Ride
	["{npc:384}, at the horse pen, takes {quest:97170} and then gives you your first horse for free through her quest."] = "",

	-- Step 3: Your free horse
	["Your free horse"] = "",
	-- {npc:384} Katie Hunter · {quest:97045} Your First Horse · {npc:268313} Black Stallion · {npc:1460} Unger Statforth · {area:150} Menethil Harbor
	["{npc:384}'s {quest:97045}: talk to each of the three horses in her pen, then go back to her and pick the one you like as your reward. It's one free mount per character. Want the {npc:268313}? It isn't one of hers: skip this step and take {npc:1460}'s {quest:97045} in {area:150} instead (the next-but-one step)."] = "",
	["pick your horse"] = "",

	-- Step 4: Horse Riding for other races
	-- {spell:824} Horse Riding
	["{spell:824} for other races"] = "{spell:824} pour les autres races",
	-- {spell:824} Horse Riding · {skill:762} Riding · {npc:4732} Randal Hunter · {faction:72} Stormwind
	["Any Alliance race can buy these horses, but riding one also takes {spell:824}, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "Toute race de l'Alliance peut acheter ces chevaux, mais en monter un demande aussi {spell:824}, que seuls les Humains reçoivent avec la {skill:762}. {npc:4732} l'enseigne aux autres races une fois Exaltées auprès de {faction:72} (le guide de réputation de Hurlevent montre le chemin). D'ici là, n'achetez pas de cheval pour ce personnage.",

	-- Step 5: Pick a colour
	["Pick a colour"] = "Choisissez une couleur",
	-- {npc:384} Katie Hunter
	["Your first horse is free through {npc:384}'s quest. She sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:2414} Pinto Bridle
	["{item:2414}, 20g"] = "{item:2414}, 20 po",
	-- {item:5655} Chestnut Mare Bridle
	["{item:5655}, 20g"] = "{item:5655}, 20 po",
	-- {item:5656} Brown Horse Bridle
	["{item:5656}, 20g"] = "{item:5656}, 20 po",

	-- Step 6: Your free Black Stallion
	-- {npc:268313} Black Stallion
	["Your free {npc:268313}"] = "",
	-- {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands · {quest:97171} Your First Horse · {npc:268313} Black Stallion · {npc:384} Katie Hunter
	["{npc:1460}, at the stables of {area:150} in the {zone:1437}, gives his own {quest:97171}, with the {npc:268313} among the choices: talk to each of his horses, then go back to him and pick it. It's the same one free mount per character, so only if you skipped {npc:384}'s."] = "",
	-- {npc:268313} Black Stallion
	["pick the {npc:268313}"] = "",

	-- Step 7: Black Stallion in Menethil Harbor
	-- {npc:268313} Black Stallion · {area:150} Menethil Harbor
	-- was: ["{npc:5404} in {area:150}"] = "{npc:5404} à {area:150}"
	["{npc:268313} in {area:150}"] = "",
	-- {npc:268313} Black Stallion · {npc:384} Katie Hunter · {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands
	-- was: ["The {npc:5404} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "L'{npc:5404} n'est pas chez {npc:384} : c'est {npc:1460} qui le vend, aux écuries de {area:150}, dans les {zone:1437} (20 po dans le client Forever). Passez cette étape si vous ne tenez pas à cette couleur."
	["The {npc:268313} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "",
	-- {item:2411} Black Stallion Bridle · {npc:1460} Unger Statforth
	["{item:2411}, 20g, {npc:1460}"] = "{item:2411}, 20 po, {npc:1460}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The {npc:5404} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "L'{npc:5404} n'est pas chez {npc:384} : c'est {npc:1460} qui le vend, aux écuries de {area:150}, dans les {zone:1437} (20 po dans le client Forever). Passez cette étape si vous ne tenez pas à cette couleur.",
	-- ["{item:2411} is in the client, but no vendor is confirmed to sell it in Forever."] = "{item:2411} existe dans le client, mais aucun marchand ne la vend de façon confirmée dans Forever.",
	-- ["{npc:384} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:384} vend les autres couleurs (20 po chacune dans le client Forever). Achetez celles que vous voulez, ou aucune si la monture reçue vous plaît.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Alliance race ride these."] = "L'enclos à chevaux de {npc:4732} et {npc:384} se trouve au {area:88}, dans l'est de la {zone:1429}. Au niveau 40, {npc:4732} enseigne {skill:762} (100 po selon les concepteurs de Blizzard), et l'apprendre vous donne une monture. Le client Forever permet à toutes les races de l'Alliance de les monter.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}), and it comes with a horse. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4732} et l'enclos à chevaux de {npc:384} sont au {area:88}, dans l'est de la {zone:1429}. Au niveau 40, {npc:4732} enseigne la {skill:762} aux Humains pour 100 po (10 % de moins à Honoré auprès de {faction:72}), avec un cheval. Les autres races apprennent la {skill:762}, avec leur propre première monture, auprès du maître de monte de leur race.",
	-- ["{npc:5404} in {area:150}"] = "{npc:5404} à {area:150}",
}
