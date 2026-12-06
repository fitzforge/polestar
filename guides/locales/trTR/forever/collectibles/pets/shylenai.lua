-- Turkish (trTR): the guide forever/collectibles/pets/shylenai (forever/collectibles/pets/shylenai.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:8665} Shylenai
	["{npc:8665}'s Owls"] = "{npc:8665}'ın baykuşları",

	-- Step 1: Shylenai
	-- {npc:8665} Shylenai · {area:1659} Craftsmen's Terrace · {zone:1457} Darnassus · {item:280803} Eagle Owl
	["{npc:8665}, the owl trainer, stands on the {area:1659} in {zone:1457}, beside the food and general goods vendors. She sells three owls (50s each); the {item:280803} is new in Forever. Each pet item teaches its companion when you use it; the goals stay ticked afterwards."] = "Baykuş eğitmeni {npc:8665}, {zone:1457}'taki {area:1659}'te, yiyecek ve genel eşya satıcılarının yanında duruyor. Üç baykuş satar (her biri 50 gümüş); {item:280803} Forever'da yeni. Her evcil hayvan eşyası, kullandığında o hayvanı sana öğretir; hedefler sonrasında da işaretli kalır.",
	-- {item:8500} Great Horned Owl
	["{item:8500}, 50s"] = "{item:8500}, 50s",
	-- {item:8501} Hawk Owl
	["{item:8501}, 50s"] = "{item:8501}, 50s",
	["50s"] = "50 gümüş",
}
