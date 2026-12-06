-- Turkish (trTR): the guide forever/class/mage/teleports-horde (forever/class/mage/teleports-horde.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Teleports and Portals (Horde)"] = "Teleport'lar ve portallar (Horde)",
	["Your city teleports at 20 and 30 and the group portals at 40 and 50, from each city's portal trainer."] = "Her şehrin portal eğitmeninden 20 ve 30. seviyede şehir teleport'ların, 40 ve 50. seviyede grup portalların.",

	-- Step 1: Teleport: Orgrimmar
	-- {object:173161} Darkbriar Lodge · {zone:1454} Orgrimmar · {object:172961} Valley of Spirits · {npc:5958} Thuul · {spell:3567} Teleport: Orgrimmar · {item:17031} Rune of Teleportation
	["At 20 go to {object:173161} in {zone:1454}'s {object:172961}, where the mage trainers live. {npc:5958}, the portal trainer, stands on the upper floor and teaches {spell:3567} for 20 silver. Every teleport burns one {item:17031} (10 silver at any reagent vendor), so carry a few."] = "20. seviyede Mage eğitmenlerinin bulunduğu, {zone:1454}'ın {object:172961} bölümündeki {object:173161}'a git. Portal eğitmeni {npc:5958} üst katta durur ve 20 gümüşe {spell:3567} öğretir. Her teleport bir {item:17031} harcar (herhangi bir malzeme satıcısında 10 gümüş), bu yüzden yanında birkaç tane taşı.",
	-- {item:17031} Rune of Teleportation
	["{item:17031}, 10s each"] = "{item:17031}, tanesi 10 gümüş",

	-- Step 2: Teleport: Undercity
	-- {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades · {zone:1458} Undercity · {npc:2492} Lexington Mortaim · {object:36082} Magic Quarter · {spell:3563} Teleport: Undercity · {npc:4575} Hannah Akeley
	["Take the zeppelin from the tower outside {zone:1454}'s gate to {zone:1420} and walk into the {zone:1458}. {npc:2492}, the portal trainer, stands in the {object:36082} with the mage trainers: {spell:3563}, 20 silver. {npc:4575} beside him sells the runes."] = "{zone:1454}'ın kapısının dışındaki kuleden zeplinle {zone:1420}'e git ve yürüyerek {zone:1458}'ye gir. Portal eğitmeni {npc:2492}, {object:36082}'da Mage eğitmenleriyle birlikte durur: {spell:3563}, 20 gümüş. Yanındaki {npc:4575} rünleri satar.",

	-- Step 3: Teleport: Thunder Bluff
	-- {zone:1456} Thunder Bluff · {zone:1412} Mulgore · {zone:1454} Orgrimmar · {npc:5957} Birgitte Cranston · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {spell:3566} Teleport: Thunder Bluff
	["At 30. {zone:1456} is in {zone:1412}: fly there from {zone:1454} or the Crossroads. {npc:5957}, the portal trainer, stands with the mage trainers in the {area:2197}, the cave under {area:1640}: go down inside, the arrow cannot tell the floors apart. She teaches {spell:3566} for 80 silver."] = "30. seviyede. {zone:1456}, {zone:1412}'dadır: oraya {zone:1454}'dan ya da Crossroads'dan uç. Portal eğitmeni {npc:5957}, {area:1640}'ın altındaki mağara olan {area:2197}'da Mage eğitmenleriyle birlikte durur: içeriden aşağı in, ok katları ayırt edemez. 80 gümüşe {spell:3566} öğretir.",

	-- Step 4: Portals to Orgrimmar and the Undercity
	-- {zone:1454} Orgrimmar · {zone:1458} Undercity
	["Portals to {zone:1454} and the {zone:1458}"] = "{zone:1454} ve {zone:1458} portalları",
	-- {item:17032} Rune of Portals · {npc:5958} Thuul · {object:173161} Darkbriar Lodge · {spell:11417} Portal: Orgrimmar · {zone:1458} Undercity · {npc:2492} Lexington Mortaim · {spell:11418} Portal: Undercity
	["At 40 the portal trainers teach the portals: a gateway your whole group can step through, for 1 gold 50 silver each. Each portal burns one {item:17032} (20 silver at any reagent vendor). {npc:5958} in {object:173161} has {spell:11417}; teleport to the {zone:1458} for {npc:2492}'s {spell:11418}."] = "40. seviyede portal eğitmenleri portalları öğretir: tüm grubunun içinden geçebileceği bir geçit, her biri 1 altın 50 gümüş. Her portal bir {item:17032} harcar (herhangi bir malzeme satıcısında 20 gümüş). {object:173161}'daki {npc:5958}'da {spell:11417} var; {spell:11418} için {zone:1458}'ye ışınlan, onu {npc:2492} öğretir.",
	-- {item:17032} Rune of Portals
	["{item:17032}, 20s each"] = "{item:17032}, tanesi 20 gümüş",

	-- Step 5: Portal: Thunder Bluff
	-- {npc:5957} Birgitte Cranston · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {zone:1456} Thunder Bluff · {spell:11420} Portal: Thunder Bluff · {spell:3566} Teleport: Thunder Bluff
	-- was: ["At 50 {npc:5957}, down in the {area:2197} under {area:1640} in {zone:1456}, teaches the last one, {spell:11420}, for 3 gold 20 silver. Use your {spell:3566} to get there."] = "Mit Stufe 50 bringt dir {npc:5957}, unten in den {area:2197} unter {area:1640} in {zone:1456}, das letzte bei, {spell:11420}, für 3 Gold 20 Silber. Nutze dein {spell:3566}, um hinzukommen."
	["At 50 {npc:5957}, down in the {area:2197} under {area:1640} in {zone:1456}, teaches the last one, {spell:11420}, for 3 gold 20 silver. {spell:3566} gets there."] = "50. seviyede {zone:1456}'ta, {area:1640}'ın altındaki {area:2197}'da bulunan {npc:5957}, son portal olan {spell:11420} büyüsünü 3 altın 20 gümüşe öğretir. Oraya {spell:3566} ile gidebilirsin.",
}
