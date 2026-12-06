-- Turkish (trTR): the guide forever/collectibles/pets/tiny-crimson-whelpling (forever/collectibles/pets/tiny-crimson-whelpling.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: Wetlands whelps
	-- {zone:1437} Wetlands
	["{zone:1437} whelps"] = "{zone:1437} ejderha yavruları",
	-- {zone:1437} Wetlands · {area:1037} Grim Batol
	-- plural, as words: Red Whelps = {npc:1042} Red Whelp · Crimson Whelps = {npc:1069} Crimson Whelp · Flamesnorting Whelps = {npc:1044} Flamesnorting Whelp
	["The red whelps live in the hills of the eastern {zone:1437}, towards {area:1037}: about 50 of them, back about five minutes after a kill in Classic's data. Red Whelps (levels 23-24) and Crimson Whelps (25-26) drop the whelpling about once in 650 kills, the Flamesnorting Whelps (26-27) mixed in with them only once in 1,600, so expect a long farm. It can be traded, so the Auction House may be quicker."] = "Kırmızı ejderha yavruları {zone:1437} bölgesinin doğusundaki tepelerde, {area:1037} yönünde yaşar: yaklaşık 50 tanedir ve Classic verilerine göre öldürüldükten yaklaşık beş dakika sonra geri gelirler. Red Whelps (23-24. seviye) ve Crimson Whelps (25-26) bu evcil hayvanı yaklaşık 650 öldürmede bir düşürür, aralarına karışmış Flamesnorting Whelps (26-27) ise yalnızca 1.600'de bir, bu yüzden uzun süre farm etmeyi göze al. Takas edilebilir, bu yüzden Auction House daha hızlı olabilir.",
}
