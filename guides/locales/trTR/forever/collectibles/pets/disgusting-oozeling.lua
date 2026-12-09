-- Turkish (trTR): the guide forever/collectibles/pets/disgusting-oozeling (forever/collectibles/pets/disgusting-oozeling.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Oozes
	["Oozes"] = "Ooze'lar",
	-- {item:20768} Oozing Bag · {npc:12387} Large Vile Slime · {zone:1422} Western Plaguelands · {item:20769} Disgusting Oozeling
	-- plural, as words: Vile Slimes = {npc:1806} Vile Slime · Devouring Oozes = {npc:1808} Devouring Ooze
	["Oozes drop the {item:20768} about once in 20-30 kills; the best are the Vile Slimes, Devouring Oozes and the {npc:12387} in the ooze field of eastern {zone:1422} (level 54-57). Open every bag: most hold potions or herbs, and only about one bag in 50 holds the {item:20769}, so expect over a thousand kills. Both the bags and the pet can be traded: unopened bags on the Auction House are lottery tickets, the pet itself the sure buy."] = "Ooze'lar {item:20768}'i yaklaşık 20-30 öldürmede bir düşürür; en iyileri {zone:1422} bölgesinin doğusundaki ooze alanında bulunan Vile Slimes, Devouring Oozes ve {npc:12387} yaratıklarıdır (54-57. seviye). Her çantayı aç: çoğundan iksir ya da bitki çıkar ve yalnızca yaklaşık 50 çantadan birinde {item:20769} vardır, yani binden fazla öldürme bekle. Hem çantalar hem evcil hayvan takas edilebilir: Auction House'taki açılmamış çantalar piyango biletidir, evcil hayvanın kendisi ise garantili alımdır.",
	-- plural, as words: Oozing Bags = {item:20768} Oozing Bag
	["Open your Oozing Bags"] = "Oozing Bag'lerini aç",
}
