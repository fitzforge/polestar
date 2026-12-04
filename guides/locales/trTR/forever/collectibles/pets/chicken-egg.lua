-- Turkish (trTR): the guide forever/collectibles/pets/chicken-egg (forever/collectibles/pets/chicken-egg.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: Special Chicken Feed
	-- {item:11109} Special Chicken Feed · {npc:233} Farmer Saldean
	["Buy one {item:11109} (25 copper) from {npc:233} at his farm first: it is not a quest item, and the chicken stays friendly only for a short while."] = "Önce çiftliğinde {npc:233} ile konuşup ondan bir {item:11109} (25 bakır) satın al: bu bir görev eşyası değil ve tavuk yalnızca kısa bir süre dost kalır.",

	-- Step 2: CLUCK!
	-- {quest:3861} CLUCK!
	["A chicken around Saldean's farm offers {quest:3861} only after many /chicken emotes at it, which can take several minutes, and takes the feed only once a /cheer has turned it friendly (green); right-clicking one before that attacks it. The chicken then lays the egg on the ground."] = "Saldean'ın çiftliğinin çevresindeki bir tavuk, {quest:3861} görevini ancak ona defalarca /chicken yaptıktan sonra verir, bu da birkaç dakika sürebilir; yemi ise ancak bir /cheer onu dost (yeşil) yaptıktan sonra alır. Ondan önce tavuğa sağ tıklarsan ona saldırırsın. Ardından tavuk yumurtayı yere bırakır.",
	-- {quest:3861} CLUCK!
	["/chicken at a chicken until it offers {quest:3861}"] = "{quest:3861} görevini verene kadar bir tavuğa /chicken yap",
	["/cheer at the chicken until it turns friendly (green)"] = "Tavuk dost (yeşil) olana kadar ona /cheer yap",
	-- {object:161513} Farm Chicken Egg
	["Loot the {object:161513} the chicken lays"] = "Tavuğun bıraktığı {object:161513}'i topla",
}
