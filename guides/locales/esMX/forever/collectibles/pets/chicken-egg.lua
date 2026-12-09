-- Spanish (Latin America) (esMX): the guide forever/collectibles/pets/chicken-egg (forever/collectibles/pets/chicken-egg.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Special Chicken Feed
	-- {item:11109} Special Chicken Feed · {npc:233} Farmer Saldean
	["Buy one {item:11109} (25 copper) from {npc:233} at his farm first: it is not a quest item, and the chicken stays friendly only for a short while."] = "Primero compra un {item:11109} (25 de cobre) a {npc:233} en su granja: no es un objeto de misión, y la gallina se queda amistosa solo un rato.",

	-- Step 2: CLUCK!
	-- {quest:3861} CLUCK!
	["A chicken around Saldean's farm offers {quest:3861} only after many /chicken emotes at it, which can take several minutes, and takes the feed only once a /cheer has turned it friendly (green); right-clicking one before that attacks it. The chicken then lays the egg on the ground."] = "Una gallina alrededor de la granja de Saldean ofrece {quest:3861} solo después de muchos /chicken dirigidos a ella, lo que puede llevar varios minutos, y acepta el pienso solo cuando un /cheer la vuelve amistosa (verde); hacerle clic derecho antes la ataca. Luego la gallina pone el huevo en el suelo.",
	-- {quest:3861} CLUCK!
	["/chicken at a chicken until it offers {quest:3861}"] = "/chicken a una gallina hasta que ofrezca {quest:3861}",
	["/cheer at the chicken until it turns friendly (green)"] = "/cheer a la gallina hasta que se vuelva amistosa (verde)",
	-- {object:161513} Farm Chicken Egg
	["Loot the {object:161513} the chicken lays"] = "Saquea {object:161513} que pone la gallina",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Find a chicken at {npc:233}'s farm and type /chicken at it until it offers {quest:3861}. Buy {item:11109} from {npc:233}, go back, /cheer at the same chicken, then hand in the feed. The chicken lays an egg: loot it for your {item:11110} pet."] = "Busca una gallina en la granja de {npc:233} y escríbele /chicken hasta que te ofrezca {quest:3861}. Compra {item:11109} a {npc:233}, regresa, haz /cheer a la misma gallina y entrégale el alimento. La gallina pone un huevo: saquéalo para obtener tu mascota {item:11110}.",
	-- ["Target one of the chickens around Saldean's farm and type /chicken at it, again and again, until it offers {quest:3861}; this can take several minutes. Then /cheer at a chicken until it turns friendly (green) and hand in the feed; right-clicking a chicken before it is friendly attacks it. The chicken lays an egg on the ground: loot it for your {item:11110}."] = "Selecciona una de las gallinas de la granja de Saldean y escríbele /chicken una y otra vez hasta que te ofrezca {quest:3861}; esto puede tardar varios minutos. Luego hazle /cheer a una gallina hasta que se vuelva amistosa (verde) y entrega el alimento; hacer clic derecho en una gallina antes de que sea amistosa la ataca. La gallina pone un huevo en el suelo: saquéalo para obtener tu {item:11110}.",
	-- ["{item:11109}, from {npc:233}"] = "{item:11109}, de {npc:233}",
}
