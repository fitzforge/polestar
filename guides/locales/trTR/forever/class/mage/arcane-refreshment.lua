-- Turkish (trTR): the guide forever/class/mage/arcane-refreshment (forever/class/mage/arcane-refreshment.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:10140} Conjure Water · {area:2577} Dire Maul
	["The level 60 {spell:10140}, from a {area:2577} library: drink for you and your group."] = "{area:2577}'daki bir kütüphaneden 60. seviye {spell:10140}: senin ve grubun için içecek.",
	["Shen'dralar reputation"] = "Shen'dralar itibarı",

	-- Step 1: Lorekeeper Lydros
	-- {area:1099} Camp Mojache · {area:2577} Dire Maul · {zone:1444} Feralas · {npc:14368} Lorekeeper Lydros · {item:18249} Crescent Key · {item:18594} Powerful Seaforium Charge
	["Fly to Feathermoon (Alliance) or {area:1099} (Horde) and ride to {area:2577} in central {zone:1444}. {npc:14368} waits in the Athenaeum, the library, reached through the West wing, or through the North wing's courtyard doors with a {item:18249} (it drops from the imp Pusillin in the East wing; a {item:18594} also opens them; Blink no longer gets past). Other mages in your group can take it too: share it."] = "Feathermoon'a (Alliance) ya da {area:1099} kampına (Horde) uç ve {zone:1444} bölgesinin ortasındaki {area:2577} zindanına git. {npc:14368} kütüphane olan Athenaeum'da bekler; oraya batı kanadından ya da bir {item:18249} ile kuzey kanadının avlu kapılarından ulaşılır (anahtar doğu kanadındaki imp Pusillin'den düşer; bir {item:18594} de kapıları açar; Blink ile artık geçilemiyor). Grubundaki diğer Mage'ler de alabilir: görevi paylaş.",

	-- Step 2: Hydrospawn
	["Hydrospawn"] = "Hydrospawn",
	["Hydrospawn, a level 57 elite water elemental, lives in the Warpwood Quarter (Dire Maul East): chase the imp Pusillin until he turns to fight, clear the satyr room, then take the spiral ramp down to the pool. A group of five. Frost does nothing to him, so frost mages switch to fire or arcane. His knockback hits everyone within 10 yards, so ranged stand back; at a quarter health he calls Hydrolings. The essence always drops; he does not come back until the instance resets."] = "57. seviye elit bir su elementali olan Hydrospawn, Warpwood Quarter'da (Dire Maul East) yaşar: imp Pusillin'i dönüp savaşana kadar kovala, satir odasını temizle, sonra spiral rampadan havuza in. Beş kişilik grup. Frost büyüleri ona hiçbir şey yapmaz, bu yüzden Frost Mage'ler Fire ya da Arcane'e geçsin. Geri itmesi 10 yard içindeki herkese vurur, bu yüzden uzak menzilliler geride dursun; canı dörtte bire inince Hydroling'ler çağırır. Öz her zaman düşer; zindan sıfırlanana kadar geri gelmez.",
	-- {item:18299} Hydrospawn Essence
	["{item:18299}: Hydrospawn"] = "{item:18299}: Hydrospawn",

	-- Step 3: Back to Lydros
	["Back to Lydros"] = "Lydros'a dön",
	-- {npc:14368} Lorekeeper Lydros · {spell:10140} Conjure Water
	["{npc:14368}: {spell:10140}, and 200 Shen'dralar reputation"] = "{npc:14368}: {spell:10140} ve 200 Shen'dralar itibarı",
}
