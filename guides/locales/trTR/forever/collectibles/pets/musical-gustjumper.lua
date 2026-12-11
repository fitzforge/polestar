-- Turkish (trTR): the guide forever/collectibles/pets/musical-gustjumper (forever/collectibles/pets/musical-gustjumper.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Skyboat from Dalaran
	-- {area:279} Dalaran
	["Skyboat from {area:279}"] = "{area:279}'dan gök gemisi",
	-- {zone:2521} Zephras Isle · {area:279} Dalaran · {zone:1456} Thunder Bluff
	["{zone:2521} is the Skyborne starting island; by beta reports anyone may visit. A skyboat leaves the north side of {area:279} about every five minutes (another flies from north of {zone:1456}; either faction may take either)."] = "{zone:2521}, Skyborne'un başlangıç adasıdır; beta raporlarına göre herkes ziyaret edebilir. {area:279}'ın kuzey tarafından yaklaşık her beş dakikada bir gök gemisi kalkar (bir diğeri {zone:1456}'ın kuzeyinden uçar; iki taraf da ikisine de binebilir).",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "{zone:2521}'a gök gemisi",

	-- Step 2: Skyboat from Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["Skyboat from {zone:1456}"] = "{zone:1456}'tan gök gemisi",
	-- {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:279} Dalaran
	["{zone:2521} is the Skyborne starting island; by beta reports anyone may visit. A skyboat leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes (another flies from {area:279}; either faction may take either)."] = "{zone:2521}, Skyborne'un başlangıç adasıdır; beta raporlarına göre herkes ziyaret edebilir. {zone:1456}'ın kuzeyinde, {area:17045} platosunun güneyindeki kayalıklardan yaklaşık her beş dakikada bir gök gemisi kalkar (bir diğeri {area:279}'dan uçar; iki taraf da ikisine de binebilir).",

	-- Step 3: Sing to the frogs
	["Sing to the frogs"] = "Kurbağalara şarkı söyle",
	-- {area:16635} Thendal Village · {item:268109} Musical Gustjumper
	["From {area:16635} follow the road south, then cut across the field to the top of the waterfall: five frogs sit together on a rock there, by a log. Mobs patrol nearby, so a level 1 character should watch its back. A /sing at a frog by the rock makes them sing back, then the group disappears and one frog hops onto the log beside you: the {item:268109}, which teaches the pet. The item is not bound until used, so a friend on the island can sing again and trade you one."] = "{area:16635} köyünden yolu güneye takip et, sonra tarlayı kesip şelalenin tepesine git: orada bir kütüğün yanındaki kayada beş kurbağa bir arada oturur. Yakınlarda yaratıklar devriye gezer, bu yüzden 1. seviye bir karakter arkasını kollamalı. Kayanın yanında bir kurbağaya /sing yapınca kurbağalar şarkıyla karşılık verir, sonra grup kaybolur ve bir kurbağa yanındaki kütüğün üstüne zıplar: bu, evcil hayvanı öğreten {item:268109}'dır. Eşya kullanılana kadar bağlanmaz, bu yüzden adadaki bir arkadaşın yeniden şarkı söyleyip sana bir tane takas edebilir.",
	["/sing at a frog by the rock"] = "Kayanın yanındaki bir kurbağaya /sing",
}
