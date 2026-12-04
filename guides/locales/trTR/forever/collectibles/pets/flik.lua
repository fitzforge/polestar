-- Turkish (trTR): the guide forever/collectibles/pets/flik (forever/collectibles/pets/flik.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Darkmoon Faire Frogs"] = "Darkmoon Faire kurbağaları",

	-- Step 1: Flik at the Darkmoon Faire
	-- {npc:14860} Flik
	["{npc:14860} at the Darkmoon Faire"] = "Darkmoon Faire'deki {npc:14860}",
	-- {npc:14860} Flik · {area:87} Goldshire · {zone:1429} Elwynn Forest · {zone:1456} Thunder Bluff · {zone:1412} Mulgore · {item:11027} Wood Frog Box
	["{npc:14860} sells two frogs (1g each) while the Darkmoon Faire is in town; Forever has not shown the Faire yet. In Classic it sets up south of {area:87} in {zone:1429} one month and near {zone:1456} in {zone:1412} the next; go to whichever is up. {npc:14860} runs all over the Faire grounds, so look around for him. He carries only one {item:11027} at a time and restocks it about every 30 minutes: if he has none, someone just bought it. Each pet item teaches its companion when you use it; the goals stay ticked afterwards."] = "{npc:14860}, Darkmoon Faire kuruluyken iki kurbağa satar (tanesi 1 altın); Forever'da Faire henüz görülmedi. Classic'te bir ay {zone:1429} bölgesinde {area:87}'ın güneyine, sonraki ay {zone:1412} bölgesinde {zone:1456} yakınına kurulur; hangisi kuruluysa oraya git. {npc:14860} Faire alanının her yanında koşturur, o yüzden etrafa bakıp onu ara. Aynı anda yalnızca bir {item:11027} taşır ve yaklaşık her 30 dakikada bir stoğunu yeniler: hiç yoksa biri az önce satın almıştır. Her evcil hayvan eşyasını kullandığında o evcil hayvanı öğrenirsin; hedefler sonrasında işaretli kalır.",
	-- {item:11026} Tree Frog Box
	["{item:11026}, 1g"] = "{item:11026}, 1 altın",
	-- {item:11027} Wood Frog Box
	["{item:11027}, 1g"] = "{item:11027}, 1 altın",
}
