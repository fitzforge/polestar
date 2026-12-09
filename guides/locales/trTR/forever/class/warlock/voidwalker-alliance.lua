-- Turkish (trTR): the guide forever/class/warlock/voidwalker-alliance (forever/class/warlock/voidwalker-alliance.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Voidwalker (Alliance)"] = "Voidwalker (Alliance)",
	-- {npc:6122} Gakin the Darkbinder
	["Your tank demon at 10: the voidwalker, after a dark sorceress's choker and a fight in {npc:6122}'s crypt."] = "10. seviyede tank iblisin: kara bir büyücü kadının gerdanlığından ve {npc:6122}'ın yeraltı mezarındaki bir dövüşten sonra voidwalker.",

	-- Step 1: Gakin's Summons (Humans)
	-- {quest:1685} Gakin's Summons
	["{quest:1685} (Humans)"] = "{quest:1685} (Human)",
	-- {npc:6121} Remen Marcot · {area:87} Goldshire · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind
	["At 10 {npc:6121}, in the cellar of the Lion's Pride Inn in {area:87} (the stairs down are in the back room past the butcher's table), sends you to {npc:6122} in {zone:1453}."] = "10. seviyede {area:87}'daki Lion's Pride Inn'in mahzenindeki {npc:6121} (aşağı inen merdivenler kasap tezgâhının ötesindeki arka odada), seni {zone:1453}'deki {npc:6122}'a gönderir.",
	-- {npc:6121} Remen Marcot
	["{npc:6121}, Lion's Pride Inn cellar"] = "{npc:6121}, Lion's Pride Inn mahzeni",

	-- Step 2: The Slaughtered Lamb (Gnomes)
	-- {quest:1715} The Slaughtered Lamb
	["{quest:1715} (Gnomes)"] = "{quest:1715} (Gnome)",
	-- {npc:6120} Lago Blackwrench · {zone:1455} Ironforge · {object:32383} Forlorn Cavern · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind · {area:2257} Deeprun Tram · {object:171524} Tinker Town
	["At 10 {npc:6120}, the warlock trainer in {zone:1455}'s {object:32383}, sends you to {npc:6122} in {zone:1453}. Take the {area:2257} from {object:171524}. If {npc:6120} does not offer it, go to {npc:6122} anyway: he still gives you the next quest."] = "10. seviyede {zone:1455}'un {object:32383} kısmındaki Warlock eğitmeni {npc:6120}, seni {zone:1453}'deki {npc:6122}'a gönderir. {object:171524}'dan {area:2257} ile git. {npc:6120} görevi sunmazsa yine de {npc:6122}'a git: bir sonraki görevi sana yine verir.",

	-- Step 3: Gakin the Darkbinder
	-- {quest:1715} The Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6122} Gakin the Darkbinder
	["{quest:1715} is the tavern in the {object:2101}; {npc:6122} is in its cellar, down the stairs inside."] = "{quest:1715}, {object:2101}'daki meyhane; {npc:6122} onun mahzeninde, içerideki merdivenlerden aşağıda.",

	-- Step 4: Surena Caledon
	-- {npc:881} Surena Caledon · {area:62} Brackwell Pumpkin Patch · {npc:473} Morgan the Collector
	["{npc:881} (level 9) is inside the farmhouse at the {area:62}, south-east Elwynn near the Redridge road. {npc:473} (level 10) and a warrior stand with her and join the fight; Morgan gouges and goes for your imp, so keep him Feared. Put your damage over time on {npc:881} first, Fear the others, and loot her choker before you finish them: it stays yours even if you die after. She throws fireballs from range and is back three minutes after she dies. Have the quest before you kill her, or the choker does not drop."] = "{npc:881} (9. seviye), Elwynn'in güneydoğusunda, Redridge yolunun yakınındaki {area:62}'teki çiftlik evinin içinde. {npc:473} (10. seviye) ve bir savaşçı onunla birlikte durur ve dövüşe katılır; Morgan Gouge yapar ve imp'ine saldırır, bu yüzden onu Fear altında tut. Önce {npc:881}'un üzerine zamanla hasar veren büyülerini koy, diğerlerine Fear at ve onları bitirmeden önce gerdanlığını topla: sonra ölsen bile senin kalır. Uzaktan ateş topu atar ve öldükten üç dakika sonra geri gelir. Onu öldürmeden önce görevi almış ol, yoksa gerdanlık düşmez.",

	-- Step 5: The Binding
	-- {npc:6122} Gakin the Darkbinder · {item:6928} Bloodstone Choker · {spell:14868} Curse of Agony · {spell:348} Immolate
	["Back to {npc:6122}. He hands you the {item:6928}. The circle is hard to find: take the stairs behind {npc:6122} down; part way along the lowest corridor a side stair on the left leads into a room with a glowing purple circle in the middle. Stand on it and use the choker. The voidwalker (level 10, not elite) gets dangerous below 30% health: {spell:14868}, Corruption and {spell:348} with your imp on it, Fear when it gets close. If it beats you, use the choker again. Keep the choker: {npc:6122} takes it back."] = "{npc:6122}'a dön. Sana {item:6928} verir. Çemberi bulmak zor: {npc:6122}'ın arkasındaki merdivenlerden aşağı in; en alttaki koridorun ortalarında soldaki bir yan merdiven, ortasında parlayan mor bir çember olan odaya açılır. Çemberin üstünde dur ve gerdanlığı kullan. Voidwalker (10. seviye, elit değil) canı %30'un altına inince tehlikeli olur: imp'in de ona saldırırken {spell:14868}, Corruption ve {spell:348} kullan, yaklaşınca Fear at. Seni yenerse gerdanlığı yeniden kullan. Gerdanlığı sakla: {npc:6122} onu geri alır.",
	-- {item:6928} Bloodstone Choker
	["{item:6928}, on the circle in the crypt"] = "{item:6928}, yeraltı mezarındaki çemberin üzerinde",
}
