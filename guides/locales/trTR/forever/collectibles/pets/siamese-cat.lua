-- Turkish (trTR): the guide forever/collectibles/pets/siamese-cat (forever/collectibles/pets/siamese-cat.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Siamese Cat"] = "Siamese Cat",

	-- Step 1: The Deadmines: Cookie
	-- {area:1581} The Deadmines
	["{area:1581}: Cookie"] = "{area:1581}: Cookie",
	-- {area:1581} The Deadmines · {area:20} Moonbrook
	["{area:1581} is a group of five under {area:20}: the mine mouth is in {area:20}, the instance portal deep inside the mine. Cookie, the murloc cook, waits on a small island under the pirate ship at the far end, an optional boss; his cooking heals him, so interrupt it. He drops the Siamese about 15% of the time in Classic's data: expect several runs. The carrier can be traded, so check the Auction House too."] = "{area:1581}, {area:20} köyünün altında beş kişilik bir zindandır: maden girişi {area:20} köyündedir, zindan portalı ise madenin derinliklerinde. Murloc aşçı Cookie, en uçtaki korsan gemisinin altındaki küçük bir adada bekler; isteğe bağlı bir boss'tur. Yemek pişirmesi onu iyileştirir, o yüzden pişirmesini kes. Classic verilerine göre Siamese'i yaklaşık %15 ihtimalle düşürür: birkaç kez girmeyi bekle. Taşıma kafesi takas edilebilir, o yüzden Auction House'a da bak.",
	-- {area:1581} The Deadmines · {area:20} Moonbrook
	["{area:1581}, in the {area:20} mine"] = "{area:1581}, {area:20} madeninde",
	-- {area:1581} The Deadmines · {area:20} Moonbrook
	["{area:1581} portal, inside the {area:20} mine"] = "{area:1581} portalı, {area:20} madeninin içinde",
	["Cookie"] = "Cookie",
}
