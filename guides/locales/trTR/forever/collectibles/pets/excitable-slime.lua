-- Turkish (trTR): the guide forever/collectibles/pets/excitable-slime (forever/collectibles/pets/excitable-slime.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Nutritious Slime Sludge
	-- {item:278265} Nutritious Slime Sludge · {npc:4612} Boyle · {zone:1458} Undercity
	["Buy {item:278265} from {npc:4612} in the {zone:1458} canals first (25 copper for a stack of 5): you hand it in as soon as the slime offers its quest."] = "Önce {zone:1458} kanallarındaki {npc:4612}'dan {item:278265} satın al (5'lik yığın 25 bakır): balçık görevini verir vermez onu teslim edersin.",
	-- {item:278265} Nutritious Slime Sludge · {npc:4612} Boyle
	["{item:278265}: {npc:4612}, in the canals"] = "{item:278265}: {npc:4612}, kanallarda",

	-- Step 2: WRIGGLE.
	-- {npc:269452} Excitable Slime · {npc:4612} Boyle · {quest:97583} WRIGGLE.
	["An {npc:269452}, a little critter in the canal water beside {npc:4612}, offers {quest:97583} only after many /dance emotes at it, and it takes the sludge only while it still dances."] = "Bir {npc:269452}, yani {npc:4612}'un yanındaki kanal suyunda yaşayan küçük bir canlı, {quest:97583} görevini ancak ona defalarca /dance yaptıktan sonra verir; çamuru da yalnızca hâlâ dans ederken alır.",
	-- {npc:269452} Excitable Slime · {quest:97583} WRIGGLE.
	["/dance at an {npc:269452} until it dances back and offers {quest:97583}"] = "Sana karşılık olarak dans edip {quest:97583} görevini verene kadar bir {npc:269452} karşısında /dance yap",
	["/dance with the slime again if it seems tired"] = "Slime yorgun görünürse onunla yeniden /dance yap",
}
