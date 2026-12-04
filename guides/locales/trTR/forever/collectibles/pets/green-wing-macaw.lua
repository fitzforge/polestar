-- Turkish (trTR): the guide forever/collectibles/pets/green-wing-macaw (forever/collectibles/pets/green-wing-macaw.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: The Deadmines: Defias Pirates
	-- {area:1581} The Deadmines
	-- plural, as words: Defias Pirates = {npc:657} Defias Pirate
	["{area:1581}: Defias Pirates"] = "{area:1581}: Defias Pirates",
	-- {area:1581} The Deadmines · {area:20} Moonbrook
	-- plural, as words: Defias Pirates = {npc:657} Defias Pirate
	["{area:1581} is a group of five at level 17-26, under {area:20}: go in at the {area:20} mine and follow the tunnel down to the instance portal. The Defias Pirates (elite, level 19-20) on and around the ship at the far end drop the macaw about once in 30 kills, so plan on several runs; a character well past the dungeon's level clears it alone. The cage can be traded: look at the Auction House too."] = "{area:1581}, {area:20} köyünün altında, 17-26. seviyeler için beş kişilik bir zindandır: {area:20} madeninden gir ve tüneli aşağıya, zindan portalına kadar takip et. En uçtaki geminin üstündeki ve çevresindeki Defias Pirates (elit, 19-20. seviye) papağanı yaklaşık 30 öldürmede bir düşürür, bu yüzden birkaç kez girmeyi planla; zindanın seviyesini epey geçmiş bir karakter orayı tek başına temizler. Kafes takas edilebilir: Auction House'a da bak.",
	-- {area:1581} The Deadmines · {area:20} Moonbrook
	["{area:1581}, in the {area:20} mine"] = "{area:1581}, {area:20} madeninde",
	-- {area:1581} The Deadmines
	["{area:1581} portal, at the bottom of the mine"] = "{area:1581} portalı, madenin dibinde",
	-- plural, as words: Defias Pirates = {npc:657} Defias Pirate
	["Defias Pirates, on the ship"] = "Defias Pirates, geminin üstünde",
}
