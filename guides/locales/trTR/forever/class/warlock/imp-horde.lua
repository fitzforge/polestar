-- Turkish (trTR): the guide forever/class/warlock/imp-horde (forever/class/warlock/imp-horde.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Imp (Horde)"] = "Imp (Horde)",
	["Your first demon at level 1-4: the imp, with a starter blade or staff for Orcs and Trolls."] = "1-4. seviyede ilk iblisin: imp; Orc ve Troll'lar için bir başlangıç bıçağı ya da asasıyla birlikte.",

	-- Step 1: Ruzan (Orcs and Trolls)
	-- {npc:5765} Ruzan
	["{npc:5765} (Orcs and Trolls)"] = "{npc:5765} (Orc ve Troll)",
	-- {item:9579} Tainted Parchment · {item:282346} Tainted Tablet · {npc:5765} Ruzan · {area:363} Valley of Trials
	-- plural, as words: Vile Familiar Heads = {item:6487} Vile Familiar Head
	["Your first letter ({item:9579} for Orcs, {item:282346} for Trolls, from Gornek after Cutting Teeth) points you to Nartok, the warlock trainer in the Den. {npc:5765} stands just outside the Den in the {area:363} and asks for six Vile Familiar Heads."] = "İlk mektubun (Orc'lar için {item:9579}, Troll'lar için {item:282346}; Cutting Teeth'ten sonra Gornek'ten) seni Den'deki Warlock eğitmeni Nartok'a yönlendirir. {npc:5765}, {area:363}'da Den'in hemen dışında durur ve altı Vile Familiar Head ister.",

	-- Step 2: Vile Familiars
	-- {quest:1485} Vile Familiars · {area:365} Burning Blade Coven
	["The {quest:1485} (level 3-4) swarm the {area:365}, the cave north of the Den, inside and around its mouth. Almost every kill drops a head (80%), so about eight kills does it; they throw small fireballs, so pull them one at a time. They respawn in just over three minutes. Other classes hunt the same imps for their own {quest:1485} quest."] = "{quest:1485} (3-4. seviye), Den'in kuzeyindeki {area:365} mağarasının içini ve ağzının çevresini doldurur. Neredeyse her öldürme bir kafa düşürür (%80), yani yaklaşık sekiz öldürme yeter; küçük ateş topları atarlar, bu yüzden onları tek tek çek. Üç dakikadan biraz fazla sürede yeniden doğarlar. Diğer sınıflar da aynı imp'leri kendi {quest:1485} görevleri için avlar.",
	-- plural, as words: Vile Familiar Heads = {item:6487} Vile Familiar Head
	["Vile Familiar Heads"] = "Vile Familiar Heads",

	-- Step 3: Summon Imp
	-- {npc:5765} Ruzan · {spell:688} Summon Imp · {npc:3145} Zureetha Fargaze
	["{npc:5765} teaches you {spell:688} when you hand in the heads: summon it right away, it costs nothing and fights beside you. Then speak with {npc:3145} a few steps away for a starter weapon."] = "Kafaları teslim edince {npc:5765} sana {spell:688} büyüsünü öğretir: hemen çağır, hiçbir bedeli yoktur ve yanında savaşır. Sonra bir başlangıç silahı için birkaç adım ötedeki {npc:3145} ile konuş.",

	-- Step 4: Venya Marthand (Undead)
	-- {npc:5667} Venya Marthand
	["{npc:5667} (Undead)"] = "{npc:5667} (Undead)",
	-- {item:9578} Tainted Scroll · {npc:1569} Shadow Priest Sarvis · {area:154} Deathknell · {npc:5667} Venya Marthand
	-- plural, as words: Rattlecage Skulls = {item:6281} Rattlecage Skull
	["Your first letter ({item:9578}, from {npc:1569} after The Mindless Ones) points you to Maximillion, the warlock trainer in {area:154}. {npc:5667} waits inside the building beside him and asks for three Rattlecage Skulls."] = "İlk mektubun ({item:9578}, The Mindless Ones'tan sonra {npc:1569}'ten) seni {area:154}'deki Warlock eğitmeni Maximillion'a yönlendirir. {npc:5667} onun yanındaki binanın içinde bekler ve üç Rattlecage Skull ister.",

	-- Step 5: Rattlecage Skulls
	-- plural, as words: Rattlecage Skulls = {item:6281} Rattlecage Skull
	["Rattlecage Skulls"] = "Rattlecage Skulls",
	-- {area:154} Deathknell
	-- plural, as words: Rattlecage Skeletons = {npc:1890} Rattlecage Skeleton
	["The Rattlecage Skeletons (level 2-3) stand around the old smithy buildings just north of {area:154}, often right against the walls. Four kills in five drop a skull, so plan on about five; twenty of them spawn there and each comes back after five minutes."] = "Rattlecage Skeletons (2-3. seviye), {area:154}'in hemen kuzeyindeki eski demirhane binalarının çevresinde, çoğu zaman tam duvarların dibinde durur. Beş öldürmeden dördünde bir kafatası düşer, yani yaklaşık beş öldürme hesapla; orada yirmi tane doğar ve her biri beş dakika sonra geri gelir.",

	-- Step 6: Summon Imp
	-- {npc:5667} Venya Marthand · {spell:688} Summon Imp
	["{npc:5667} teaches you {spell:688} when you hand in the skulls: summon it right away, it costs nothing and fights beside you."] = "Kafataslarını teslim edince {npc:5667} sana {spell:688} büyüsünü öğretir: hemen çağır, hiçbir bedeli yoktur ve yanında savaşır.",
}
