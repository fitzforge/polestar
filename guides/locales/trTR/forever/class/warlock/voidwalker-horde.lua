-- Turkish (trTR): the guide forever/class/warlock/voidwalker-horde (forever/class/warlock/voidwalker-horde.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Voidwalker (Horde)"] = "Voidwalker (Horde)",
	["Your tank demon at 10: the voidwalker, after a stolen book and a fight at a summoning circle."] = "10. seviyede tank iblisin: voidwalker; çalınmış bir kitap ve bir çağırma çemberindeki dövüşten sonra.",

	-- Step 1: Gan'rul's Summons (Orcs and Trolls)
	-- {quest:1506} Gan'rul's Summons
	["{quest:1506} (Orcs and Trolls)"] = "{quest:1506} (Orc ve Troll)",
	-- {npc:3294} Ophek · {npc:5875} Gan'rul Bloodeye · {area:362} Razor Hill · {npc:3172} Dhugru Gorelust · {object:172960} Cleft of Shadow · {zone:1454} Orgrimmar · {object:172982} Valley of Strength · {zone:1420} Tirisfal Glades · {zone:1458} Undercity · {npc:5724} Ageron Kargal · {area:159} Brill
	["At 10 {npc:3294} sends you to {npc:5875}. He stands outside at the back of {area:362}'s barracks, the big building on the east side of town (not the inn), a few steps from {npc:3172}, the warlock trainer. {npc:5875} stands with the senior warlocks in the {object:172960}, the cavern under {zone:1454}'s {object:172982}. An Orc or Troll leveling in {zone:1420} can take the {zone:1458} version from {npc:5724} in {area:159} instead (the {zone:1458} steps below): you can do only one of the two."] = "10. seviyede {npc:3294} seni {npc:5875}'a gönderir. Kendisi {area:362} kışlasının, yani kasabanın doğu tarafındaki büyük binanın (han değil) arka tarafında, dışarıda, Warlock eğitmeni {npc:3172}'tan birkaç adım ötede durur. {npc:5875}, {zone:1454}'daki {object:172982}'in altındaki mağara olan {object:172960}'da kıdemli Warlock'larla birlikte durur. {zone:1420} bölgesinde seviye atlayan bir Orc ya da Troll, bunun yerine {area:159}'deki {npc:5724}'dan {zone:1458} versiyonunu alabilir (aşağıdaki {zone:1458} adımları): ikisinden yalnızca birini yapabilirsin.",

	-- Step 2: Skull Rock
	-- {area:817} Skull Rock · {zone:1454} Orgrimmar · {object:58595} Burning Blade Stash · {npc:3204} Gazz'uz
	-- plural, as words: Burning Blade Apprentices = {npc:3198} Burning Blade Apprentice
	["{area:817} is the cave in the cliffs just east of {zone:1454}'s gate. Inside, take the right-hand ramp up and follow it to the top: the {object:58595} sits on that upper ledge, which cannot be reached from the lower floor. The cave is packed with Burning Blade Apprentices and Fanatics (level 9-11, many with voidwalkers) that respawn quickly, and {npc:3204}, a level 14 Burning Blade warlock, stands near the stash. Old notes call him elite; Forever's data lists him as normal. At 10 it is hard alone: pull one pack at a time and Fear the extra, wait for 11, or go with a friend. The stash always holds the tablet."] = "{area:817}, {zone:1454} kapısının hemen doğusundaki uçurumlarda bulunan mağaradır. İçeride sağdaki rampadan yukarı çık ve en üste kadar izle: {object:58595} o üst çıkıntıdadır ve alt kattan oraya ulaşılamaz. Mağara, çabuk yeniden doğan Burning Blade Apprentices ve Fanatics (9-11. seviye, çoğunun voidwalker'ı var) ile doludur ve zulanın yakınında 14. seviye bir Burning Blade Warlock'u olan {npc:3204} durur. Eski notlar onu elit sayar; Forever verileri normal gösterir. 10. seviyede tek başına zordur: her seferinde bir grup çek ve fazlasına Fear at, 11. seviyeyi bekle ya da bir arkadaşınla git. Zulada tablet her zaman bulunur.",
	-- {item:6535} Tablet of Verga · {object:58595} Burning Blade Stash
	["{item:6535}, in the {object:58595}"] = "{item:6535}, {object:58595} içinde",

	-- Step 3: The Binding (Orgrimmar)
	-- {npc:5875} Gan'rul Bloodeye · {item:7464} Glyphs of Summoning · {object:172960} Cleft of Shadow · {npc:3216} Neeru Fireblade · {spell:14868} Curse of Agony · {spell:348} Immolate
	["Back to {npc:5875}. He hands you the {item:7464}: take them across the {object:172960} to {npc:3216}'s tent, stand on the purple circle on its floor and use them. The voidwalker (level 10, not elite) hits hard at 30% health and leaves after three minutes, so start at once: {spell:14868}, Corruption and {spell:348}, send your imp in, and Fear it when you need a breather. If it beats you or leaves, the glyphs are not used up: use them again on the circle. Keep the glyphs: {npc:5875} takes them back."] = "{npc:5875}'a dön. Sana {item:7464} verir: onları {object:172960}'nun karşı tarafındaki {npc:3216}'in çadırına götür, zeminindeki mor çemberin üstünde dur ve kullan. Voidwalker (10. seviye, elit değil) canı %30'a inince sert vurur ve üç dakika sonra gider, bu yüzden hemen başla: {spell:14868}, Corruption ve {spell:348}, imp'ini üstüne gönder ve nefeslenmen gerektiğinde ona Fear at. Seni yenerse ya da giderse glifler tükenmez: çemberde yeniden kullan. Glifleri sakla: {npc:5875} onları geri alır.",
	-- {item:7464} Glyphs of Summoning
	["{item:7464}, on the circle in Neeru's tent"] = "{item:7464}, Neeru'nun çadırındaki çemberde",

	-- Step 4: Halgar's Summons (Undercity)
	-- {npc:5724} Ageron Kargal · {area:2119} Gallows' End Tavern · {area:159} Brill · {npc:5675} Carendin Halgar · {zone:1420} Tirisfal Glades · {npc:5875} Gan'rul Bloodeye · {zone:1458} Undercity · {object:36082} Magic Quarter
	["At 10 {npc:5724}, upstairs in the {area:2119} in {area:159}, sends you to {npc:5675}: the version for the Undead, and for Orcs and Trolls who level in {zone:1420} instead of taking {npc:5875}'s. {npc:5675} stands in the {zone:1458}'s {object:36082}, by the Temple of the Damned."] = "10. seviyede {area:159}'deki {area:2119} hanının üst katında duran {npc:5724}, seni {npc:5675}'a gönderir: Undead'ler için ve {npc:5875}'ın görevini almak yerine {zone:1420} bölgesinde seviye atlayan Orc ve Troll'lar için olan versiyon. {npc:5675}, {zone:1458}'nin {object:36082} kesiminde, Temple of the Damned'in yanında durur.",
	-- {npc:5724} Ageron Kargal · {area:159} Brill
	["{npc:5724}, upstairs in the {area:159} inn"] = "{npc:5724}, {area:159} hanının üst katında",

	-- Step 5: Perrine's Chest
	-- {zone:1458} Undercity · {area:154} Deathknell · {npc:1662} Captain Perrine · {npc:1537} Scarlet Zealot
	["The Scarlet tower stands in the fields west of the {zone:1458}'s ruins (not the tower near {area:154}). The grimoire is in the small chest on the ground floor, under the stairs; ignore the chest upstairs. {npc:1662} (level 9) and a {npc:1537} guard it: kill them, or Fear the zealot while you deal with Perrine. Scarlet Missionaries and Zealots (level 7-9) walk the fields around the tower. The chest is back three seconds after anyone opens it."] = "Scarlet kulesi, {zone:1458} harabelerinin batısındaki tarlalarda durur ({area:154} yakınındaki kule değil). Büyü kitabı zemin kattaki, merdivenlerin altındaki küçük sandıktadır; üst kattaki sandığı boş ver. Onu {npc:1662} (9. seviye) ve bir {npc:1537} korur: onları öldür ya da Perrine ile uğraşırken zealot'a Fear at. Kulenin çevresindeki tarlalarda Scarlet Missionaries ve Zealots (7-9. seviye) dolaşır. Biri açtıktan üç saniye sonra sandık geri gelir.",
	-- {item:6285} Egalin's Grimoire · {object:37098} Perrine's Chest
	["{item:6285}, in {object:37098}"] = "{item:6285}, {object:37098} içinde",

	-- Step 6: The Binding (Undercity)
	-- {npc:5675} Carendin Halgar · {item:6284} Runes of Summoning · {spell:14868} Curse of Agony · {spell:348} Immolate
	["Back to {npc:5675}. He hands you the {item:6284}: go down the stairs from him to the summoning circle and use them while standing on it. Fight the voidwalker (level 10, not elite) on the circle: if it wanders off, the city guards may kill it and the kill does not count. {spell:14868}, Corruption and {spell:348} with your imp tanking bring it down; it hits harder below 30%. If you lose, use the runes again. Keep the runes: {npc:5675} takes them back."] = "{npc:5675}'a dön. Sana {item:6284} verir: yanından merdivenlerle çağırma çemberine in ve üstünde dururken onları kullan. Voidwalker (10. seviye, elit değil) ile çemberin üstünde dövüş: uzaklaşırsa şehir muhafızları onu öldürebilir ve bu sayılmaz. İmp'in tank yaparken {spell:14868}, Corruption ve {spell:348} onu indirir; canı %30'un altına inince daha sert vurur. Kaybedersen rünleri yeniden kullan. Rünleri sakla: {npc:5675} onları geri alır.",
	-- {item:6284} Runes of Summoning · {npc:5675} Carendin Halgar
	["{item:6284}, on the circle below {npc:5675}"] = "{item:6284}, {npc:5675}'ın altındaki çemberde",
}
