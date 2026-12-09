-- Turkish (trTR): the guide forever/professions/fishing (forever/professions/fishing.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Fishing
	-- {skill:356} Fishing
	["Learn {skill:356}"] = "{skill:356} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Buy a Fishing Pole
	-- {item:6256} Fishing Pole
	["Buy a {item:6256}"] = "Bir {item:6256} satın al",
	["Equipped like a weapon while you fish."] = "Balık tutarken silah gibi kuşanılır.",

	-- Step 3: Buy 2 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 2 Shiny Baubles"] = "2 Shiny Bauble satın al",
	-- {skill:356} Fishing
	["A lure: +25 {skill:356} for ten minutes."] = "Bir yem: on dakika boyunca +25 {skill:356}.",

	-- Step 4: Equip the Fishing Pole
	-- {item:6256} Fishing Pole
	["Equip the {item:6256}"] = "{item:6256}'u kuşan",
	-- {skill:356} Fishing
	["{skill:356} needs the pole in your hands."] = "{skill:356} için olta elinde olmalı.",

	-- Step 5: Fish lakes and coasts until 75 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish lakes and coasts until 75 · {skill:356}: Professions tab (K by default)"] = "75'e kadar göllerde ve kıyılarda balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	["Every catch gives a point below 75."] = "75'in altında her av bir puan verir.",
	["Cast, then right-click the bobber when it splashes."] = "Oltayı at, şamandıra suya çarpıp sıçrayınca ona sağ tıkla.",

	-- Step 6: Reach level 10
	["Reach level 10"] = "10. seviyeye ulaş",
	-- {skill:356} Fishing
	["Journeyman {skill:356} needs level 10."] = "Journeyman {skill:356} için 10. seviye gerekir.",

	-- Step 7: Train Journeyman Fishing
	-- {skill:356} Fishing
	["Train Journeyman {skill:356}"] = "Journeyman {skill:356} eğitimini al",
	-- {skill:356} Fishing
	["Needs {skill:356} skill 50 and level 10."] = "{skill:356} becerisi 50 ve 10. seviye gerekir.",

	-- Step 8: Buy 5 Nightcrawlers
	-- {item:6530} Nightcrawlers
	["Buy 5 {item:6530}"] = "5 {item:6530} satın al",
	-- {skill:356} Fishing
	["A lure: +50 {skill:356} for ten minutes."] = "Bir yem: on dakika boyunca +50 {skill:356}.",

	-- Step 9: Fish lakes and coasts until 150 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish lakes and coasts until 150 · {skill:356}: Professions tab (K by default)"] = "150'ye kadar göllerde ve kıyılarda balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	["With the lure on, these waters lose no fish."] = "Yem takılıyken bu sularda balık kaçmaz.",

	-- Step 10: Reach level 20
	["Reach level 20"] = "20. seviyeye ulaş",
	-- {skill:356} Fishing
	["Expert {skill:356} needs level 20."] = "Expert {skill:356} için 20. seviye gerekir.",

	-- Step 11: Buy Expert Fishing - The Bass and You · Old Man Heming, Booty Bay
	-- {item:16083} Expert Fishing - The Bass and You · {npc:2626} Old Man Heming · {area:35} Booty Bay
	["Buy {item:16083} · {npc:2626}, {area:35}"] = "{item:16083} satın al · {npc:2626}, {area:35}",
	["Sold there only, or at the Auction House."] = "Yalnızca orada ya da Auction House'ta satılır.",

	-- Step 12: Read Expert Fishing - The Bass and You
	-- {item:16083} Expert Fishing - The Bass and You
	["Read {item:16083}"] = "{item:16083} oku",
	-- {skill:356} Fishing
	["Teaches Expert {skill:356}: skill 125, level 20."] = "Expert {skill:356} öğretir: 125 beceri ve 20. seviye ister.",

	-- Step 13: Buy 11 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 11 {item:6532}"] = "11 {item:6532} satın al",
	-- {skill:356} Fishing
	["A lure: +75 {skill:356} for ten minutes."] = "Bir yem: on dakika boyunca +75 {skill:356}.",

	-- Step 14: Fish lakes and coasts until 225 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish lakes and coasts until 225 · {skill:356}: Professions tab (K by default)"] = "225'e kadar göllerde ve kıyılarda balık tut · {skill:356}: Professions sekmesi (varsayılan K)",

	-- Step 15: Reach level 35
	["Reach level 35"] = "35. seviyeye ulaş",
	-- {npc:12919} Nat Pagle
	["{npc:12919}'s quest needs level 35."] = "{npc:12919}'ın görevi 35. seviye ister.",

	-- Step 16: Accept Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Accept {quest:6607} · {npc:12919}, {zone:1445}"] = "{quest:6607} görevini al · {npc:12919}, {zone:1445}",
	["His island lies off the coast south of Theramore."] = "Adası Theramore'un güneyinde, kıyı açığındadır.",

	-- Step 17: Fish a Sar'theris Striker · Desolace · Fishing: Professions tab (K by default)
	-- {item:16968} Sar'theris Striker · {zone:1443} Desolace · {skill:356} Fishing
	["Fish a {item:16968} · {zone:1443} · {skill:356}: Professions tab (K by default)"] = "Bir {item:16968} tut · {zone:1443} · {skill:356}: Professions sekmesi (varsayılan K)",
	["It bites only here, about one catch in five."] = "Yalnızca burada oltaya gelir, yaklaşık beş avda bir.",

	-- Step 18: Buy 2 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 2 {item:6532}"] = "2 {item:6532} satın al",
	-- {zone:1444} Feralas
	["Fish get away in {zone:1444} below 300."] = "{zone:1444}'ta becerin 300'ün altındaysa balıklar kaçar.",

	-- Step 19: Fish a Feralas Ahi · Feralas · Fishing: Professions tab (K by default)
	-- {item:16967} Feralas Ahi · {zone:1444} Feralas · {skill:356} Fishing
	["Fish a {item:16967} · {zone:1444} · {skill:356}: Professions tab (K by default)"] = "Bir {item:16967} tut · {zone:1444} · {skill:356}: Professions sekmesi (varsayılan K)",

	-- Step 20: Fish a Savage Coast Blue Sailfin · Stranglethorn Vale · Fishing: Professions tab (K by default)
	-- {item:16969} Savage Coast Blue Sailfin · {zone:1434} Stranglethorn Vale · {skill:356} Fishing
	["Fish a {item:16969} · {zone:1434} · {skill:356}: Professions tab (K by default)"] = "Bir {item:16969} tut · {zone:1434} · {skill:356}: Professions sekmesi (varsayılan K)",

	-- Step 21: Fish a Misty Reed Mahi Mahi · Swamp of Sorrows · Fishing: Professions tab (K by default)
	-- {item:16970} Misty Reed Mahi Mahi · {zone:1435} Swamp of Sorrows · {skill:356} Fishing
	["Fish a {item:16970} · {zone:1435} · {skill:356}: Professions tab (K by default)"] = "Bir {item:16970} tut · {zone:1435} · {skill:356}: Professions sekmesi (varsayılan K)",

	-- Step 22: Hand in Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Hand in {quest:6607} · {npc:12919}, {zone:1445}"] = "{quest:6607} görevini teslim et · {npc:12919}, {zone:1445}",

	-- Step 23: Train Artisan Fishing
	-- {skill:356} Fishing
	["Train Artisan {skill:356}"] = "Artisan {skill:356} eğitimini al",
	-- {npc:12919} Nat Pagle
	["{npc:12919} teaches it after his quest."] = "{npc:12919} bunu görevinden sonra öğretir.",

	-- Step 24: Buy 16 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 16 {item:6532}"] = "16 {item:6532} satın al",

	-- Step 25: Fish lakes and coasts until 300 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish lakes and coasts until 300 · {skill:356}: Professions tab (K by default)"] = "300'e kadar göllerde ve kıyılarda balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
}
