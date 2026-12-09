-- Turkish (trTR): the guide forever/class/warlock/tome-of-sacrifice (forever/class/warlock/tome-of-sacrifice.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:14463} Daio the Decrepit · {npc:12396} Doomguard Commander · {zone:1419} Blasted Lands
	["A rare off-hand at 60, {npc:14463}'s payment for capturing a {npc:12396} in the {zone:1419}."] = "60. seviyede Rare bir off-hand; {zone:1419} bölgesinde bir {npc:12396} yakalaman karşılığında {npc:14463}'in ödemesi.",

	-- Step 1: Daio the Decrepit
	-- {npc:14463} Daio the Decrepit · {area:73} Tainted Scar · {zone:1419} Blasted Lands
	["At 60 {npc:14463} waits in the {area:73}, the demon-filled hollow in the west of the {zone:1419}. The Scar is full of hard-hitting elites: Soulstone yourself first, then keep to the right-hand wall going in, or ride through mounted. {npc:14463} gives you two errands at once."] = "60. seviyede {npc:14463}, {zone:1419} bölgesinin batısındaki iblis dolu çukur {area:73} içinde bekler. Scar sert vuran elitlerle doludur: önce kendine Soulstone at, sonra içeri girerken sağdaki duvara yakın kal ya da binek üstünde geçip git. {npc:14463} sana aynı anda iki iş verir.",

	-- Step 2: Satyr Blood
	-- {area:2577} Dire Maul · {area:2518} Lariss Pavilion · {item:18249} Crescent Key · {zone:1444} Feralas
	["The Wildspawn satyrs (level 55-57, elite) fill the Warpwood Quarter, {area:2577}'s eastern wing: bring a group of five. Four in five drop a blood, but they do not come back for two hours and one full clear may come up short of fifteen; reset and run it again. The back door at {area:2518} needs the {item:18249}, which drops inside this wing; until someone has it, go in by {area:2577}'s main gate in central {zone:1444}."] = "Wildspawn satirleri (55-57. seviye, elit), {area:2577}'un doğu kanadı Warpwood Quarter'ı doldurur: beş kişilik grup getir. Beşte dördü bir kan düşürür, ama iki saat geri gelmezler ve tam bir temizleme on beşe ulaşmayabilir; zindanı sıfırla ve tekrar yap. {area:2518} yanındaki arka kapı {item:18249} ister; o da bu kanatta düşer; biri onu alana kadar {zone:1444} bölgesinin ortasındaki {area:2577}'un ana kapısından gir.",
	-- {item:18603} Satyr Blood
	["{item:18603}, from the Wildspawn inside"] = "{item:18603}, içerideki Wildspawn'lardan",

	-- Step 3: Tears of the Hederine
	-- {area:2256} Darkwhisper Gorge · {zone:1452} Winterspring · {spell:7645} Dominate Mind · {spell:710} Banish
	["The Hederine demons (level 57-60, elite) hold {area:2256} in the far south of {zone:1452}: grouping up is encouraged. Two Slayers guard the gorge past the bridge; the western tunnel leads to more Initiates, the easiest of them (watch for their {spell:7645}). A warlock can solo them one at a time with Fear or {spell:710} and damage over time, but slowly. Any of them can drop the Tears, four kills in five."] = "Hederine iblisleri (57-60. seviye, elit) {zone:1452} bölgesinin en güneyindeki {area:2256} boğazını tutar: grup kurman tavsiye edilir. Köprünün ötesindeki boğazı iki Slayer korur; batıdaki tünel daha fazla Initiate'e çıkar, aralarındaki en kolay olanlar onlardır ({spell:7645} büyülerine dikkat et). Bir Warlock onları Fear ya da {spell:710} ve zamanla hasar veren büyülerle teker teker, tek başına yenebilir, ama yavaş olur. Hepsi Tears düşürebilir: beş öldürmenin dördünde düşer.",

	-- Step 4: Suppression
	-- {npc:14463} Daio the Decrepit · {item:18601} Glowing Crystal Prison · {npc:12396} Doomguard Commander · {area:73} Tainted Scar · {spell:45} War Stomp · {item:18605} Imprisoned Doomguard
	["Hand both in to {npc:14463} and take the {item:18601}. Find a {npc:12396} (level 61, elite) standing alone in the {area:73}, open from about 30 yards with your voidwalker on him, and channel the prison on him for about 20 seconds: he attacks you to break free, and his {spell:45} can interrupt the channel, so sacrifice the voidwalker for its shield if you must. Grouping up is encouraged: a second player to tank makes it easy. When the channel finishes he becomes the {item:18605}: click it. If the channel breaks, kill him or run, and try another."] = "İkisini de {npc:14463}'e teslim et ve {item:18601}'ı al. {area:73} içinde tek başına duran bir {npc:12396} (61. seviye, elit) bul, voidwalker'ını üzerine salarak yaklaşık 30 yard'dan saldırıya başla ve hapishaneyi yaklaşık 20 saniye boyunca onun üzerine kanalize et: kurtulmak için sana saldırır ve {spell:45} kanalize etmeni kesebilir, bu yüzden gerekirse kalkanı için voidwalker'ı feda et. Grup kurman tavsiye edilir: tank yapacak ikinci bir oyuncu işi kolaylaştırır. Kanalize etme bitince {item:18605}'a dönüşür: ona tıkla. Kanalize etme kesilirse onu öldür ya da kaç ve bir başkasını dene.",
	-- {item:18601} Glowing Crystal Prison · {npc:12396} Doomguard Commander
	["{item:18601}, on a {npc:12396}"] = "{item:18601}, bir {npc:12396} üzerinde",
	-- {item:18605} Imprisoned Doomguard
	["{item:18605}, click it"] = "{item:18605}, ona tıkla",

	-- Step 5: Back to Daio the Decrepit
	-- {npc:14463} Daio the Decrepit
	["Back to {npc:14463}"] = "{npc:14463}'e dön",
}
