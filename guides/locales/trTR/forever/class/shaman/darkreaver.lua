-- Turkish (trTR): the guide forever/class/shaman/darkreaver (forever/class/shaman/darkreaver.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:2057} Scholomance · {item:20134} Skyfury Helm
	["A {area:2057} fight at 60 for Horde reputation; the {item:20134} may be gone in Forever."] = "60. seviyede Horde itibarı için bir {area:2057} dövüşü; {item:20134} Forever'da kaldırılmış olabilir.",
	["200 Horde reputation"] = "200 Horde itibarı",

	-- Step 1: Sagorne Creststrider
	-- {npc:13417} Sagorne Creststrider · {object:172957} Valley of Wisdom
	["At 58 {npc:13417}, the shaman trainer in the {object:172957}, asks for two rare diamonds; every Horde shaman goes to him. Skyborne: Forever's quest page lists this quest for Orcs, Tauren and Trolls only: ask before you buy the diamonds."] = "58. seviyede {object:172957}'daki Shaman eğitmeni {npc:13417} iki nadir elmas ister; her Horde Shaman'ı ona gider. Skyborne: Forever'ın görev sayfası bu görevi yalnızca Orc, Tauren ve Troll ırkları için gösterir: elmasları almadan önce sor.",

	-- Step 2: Two diamonds
	["Two diamonds"] = "İki elmas",
	-- {item:12800} Azerothian Diamond · {area:2418} Morgan's Vigil · {zone:1428} Burning Steppes · {item:18335} Pristine Black Diamond
	-- plural, as words: Small Thorium Veins = {object:324} Small Thorium Vein
	["Both diamonds are rare: the auction house is the quick way. Miners find the {item:12800} in about one Thorium vein in a hundred (the Small Thorium Veins north of {area:2418} in the {zone:1428} respawn every five minutes). The {item:18335} drops from high-level elites at about one in a hundred, best from the rare elite Revanchion (about one in nine)."] = "İki elmas da nadirdir: en hızlı yol Auction House. Madenciler {item:12800}'ı yaklaşık yüz Thorium damarından birinde bulur ({zone:1428} bölgesinde {area:2418}'in kuzeyindeki Small Thorium Veins her beş dakikada bir yeniden doğar). {item:18335} yüksek seviyeli elitlerden yaklaşık yüzde bir ihtimalle düşer; en iyi kaynak nadir elit Revanchion (yaklaşık dokuzda bir).",

	-- Step 3: Sagorne Creststrider
	-- {quest:8258} The Darkreaver Menace
	["{quest:8258} needs level 60."] = "{quest:8258} görevi 60. seviye ister.",
	-- {item:18746} Divination Scryer
	["he hands you the {item:18746}"] = "sana {item:18746} verir",

	-- Step 4: The Great Ossuary
	-- {area:2057} Scholomance · {area:2298} Caer Darrow · {zone:1422} Western Plaguelands · {item:18746} Divination Scryer · {object:179746} The Great Ossuary · {npc:14516} Death Knight Darkreaver · {spell:686} Shadow Bolt · {spell:6958} Blood Leech
	-- plural, as words: Cleaves = {spell:845} Cleave
	["A five-player dungeon event: {area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}. The {item:18746} goes in the centre of the {object:179746}'s basement once every mob in the room is dead, and four waves of spirits follow, each closing with an Aspect mini-boss (the first wave weak and slow, the rest elite). A corner keeps other mobs out, and it is long. Then {npc:14516} (level 62 elite) appears: he Cleaves, casts {spell:686} and {spell:6958}, and Dominates a player's mind against the group. His head always drops."] = "Beş oyunculuk bir zindan etkinliği: {area:2057}, {zone:1422} bölgesinin güneydoğusundaki ada kasabası {area:2298}'nun altındadır. Odadaki bütün yaratıklar öldükten sonra {item:18746}, {object:179746}'nin bodrumunun ortasına konur; ardından dört ruh dalgası gelir, her biri bir Aspect mini-boss'uyla biter (ilk dalga zayıf ve yavaş, diğerleri elit). Bir köşe başka yaratıkların katılmasını önler; etkinlik uzun sürer. Sonra {npc:14516} (62. seviye elit) belirir: Cleave yapar, {spell:686} ve {spell:6958} kullanır ve bir oyuncunun zihnini ele geçirip (Dominate) gruba karşı çevirir. Kafası her zaman düşer.",

	-- Step 5: Sagorne Creststrider
	-- {npc:13417} Sagorne Creststrider · {item:20134} Skyfury Helm
	["{npc:13417}: 200 Horde reputation; the {item:20134} may be gone"] = "{npc:13417}: 200 Horde itibarı; {item:20134} kaldırılmış olabilir",
}
