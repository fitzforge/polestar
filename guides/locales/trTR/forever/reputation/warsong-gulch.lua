-- Turkish (trTR): the guide forever/reputation/warsong-gulch (forever/reputation/warsong-gulch.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Warsong Gulch Reputation"] = "Warsong Gulch itibarı",
	["Flag captures and Marks of Honor raise it; Exalted gives a Legacy Point and epic bracers and legs."] = "Bayrak ele geçirmek ve Marks of Honor bu itibarı artırır; Exalted bir Legacy Point ile Epic bileklik ve bacaklıklar verir.",
	["Master of Warsong Gulch: a Legacy Point at Exalted"] = "Master of Warsong Gulch: Exalted'da bir Legacy Point",

	-- Step 1: Sentinel Farsong
	-- {zone:1460} Warsong Gulch · {npc:14733} Sentinel Farsong
	["{zone:1460} is a 10 against 10 capture-the-flag battle, from level 10. Queue at any battlemaster in the capitals or from the battleground screen. In Classic every flag your team captures pays everyone 35 reputation (45 on the {zone:1460} holiday weekend), and a game pays 3 Warsong Gulch Marks of Honor for a win, 1 for a loss. {npc:14733} pays 200 reputation for one mark, once per character: the best mark you will ever turn in. Forever's Legacy Diplomat perk adds up to 10% to every number in this guide."] = "{zone:1460}, 10. seviyeden itibaren girilebilen 10'a 10 bayrak kapma savaşıdır. Başkentlerdeki herhangi bir Battlemaster'dan ya da savaş alanı ekranından sıraya gir. Classic'te takımının ele geçirdiği her bayrak herkese 35 itibar verir ({zone:1460} tatil hafta sonunda 45); bir oyun ise galibiyette 3, yenilgide 1 Warsong Gulch Mark of Honor verir. {npc:14733} tek bir mark için 200 itibar verir, karakter başına bir kez: teslim edeceğin en değerli mark bu. Forever'ın Legacy avantajı Diplomat, bu rehberdeki her sayıya %10'a kadar ekler.",
	-- {item:20558} Warsong Gulch Mark of Honor
	["one {item:20558}: play a game"] = "bir {item:20558}: bir oyun oyna",

	-- Step 2: Alliance Brigadier General
	-- {npc:15351} Alliance Brigadier General · {quest:8402} Fight for Warsong Gulch · {area:3319} Silverwing Grove · {npc:14733} Sentinel Farsong · {zone:1453} Stormwind · {zone:1455} Ironforge · {zone:1457} Darnassus · {area:320} Refuge Pointe · {zone:1417} Arathi Highlands · {zone:1459} Alterac Valley · {zone:1460} Warsong Gulch
	["The {npc:15351} pays 100 reputation for 3 Warsong Gulch Marks of Honor the first time, then 50 for every 3 more ({quest:8402}). One stands right here at {area:3319} beside {npc:14733}; others in {zone:1453}, {zone:1455} and {zone:1457}, at {area:320} in the {zone:1417} and at both gates of {zone:1459}. Forever's PvP gear also costs Marks of Honor along with honor: decide what you want before you hand them in. You can carry at most 30 {zone:1460} marks: hand in or spend them before you reach that."] = "{npc:15351} ilk seferde 3 Warsong Gulch Mark of Honor için 100 itibar, sonra her 3 mark için 50 itibar verir ({quest:8402}). Biri tam burada, {area:3319} içinde {npc:14733}'un yanında durur; diğerleri {zone:1453}, {zone:1455} ve {zone:1457} şehirlerinde, {zone:1417} bölgesindeki {area:320} kampında ve {zone:1459} bölgesinin iki kapısında. Forever'ın PvP ekipmanı da honor puanının yanı sıra Marks of Honor ister: teslim etmeden önce ne istediğine karar ver. En fazla 30 {zone:1460} markı taşıyabilirsin: o sayıya ulaşmadan teslim et ya da harca.",
	["three Warsong Gulch Marks of Honor"] = "üç Warsong Gulch Mark of Honor",

	-- Step 3: Silverwing Sentinels to Friendly
	-- {faction:890} Silverwing Sentinels
	["{faction:890} to Friendly"] = "{faction:890} ile Friendly'ye",
	-- {npc:14733} Sentinel Farsong · {quest:8372} Fight for Warsong Gulch
	["Neutral to Friendly is 3000 reputation. In Classic a 3-capture win paid 105, and its 3 marks bring 50 more at the Brigadier General: about 155 a win, so some 20 wins. Losses still pay 35 for each flag your team captured. Forever has not published its battleground rates, so count the games as a rough guide. Below level 50, {npc:14733}'s one-mark quest and the Brigadier General's {quest:8372} come in a version for your bracket (from 20 and from 10): 200 once, then 100 and 50 per 3 marks."] = "Neutral'dan Friendly'ye 3000 itibar. Classic'te 3 bayraklı bir galibiyet 105 verirdi, onun 3 markı da Brigadier General'da 50 daha getirir: galibiyet başına yaklaşık 155, yani 20 kadar galibiyet. Yenilgiler de takımının ele geçirdiği her bayrak için yine 35 verir. Forever savaş alanı oranlarını yayımlamadı, bu yüzden oyun sayılarını kabaca bir yol gösterici olarak al. 50. seviyenin altında {npc:14733}'un tek marklık görevi ve Brigadier General'ın {quest:8372} görevi senin seviye aralığına uygun bir sürümle gelir (20'den ve 10'dan itibaren): bir kez 200, sonra 3 mark başına 100 ve 50.",
	-- {npc:15351} Alliance Brigadier General · {quest:8372} Fight for Warsong Gulch
	["{npc:15351}: {quest:8372} again, 50 reputation for 3 marks"] = "{npc:15351}: yine {quest:8372}, 3 mark için 50 itibar",

	-- Step 4: Silverwing Sentinels to Honored
	-- {faction:890} Silverwing Sentinels
	["{faction:890} to Honored"] = "{faction:890} ile Honored'a",
	-- {npc:14753} Illiyana Moonblaze · {npc:14733} Sentinel Farsong · {item:21567} Rune of Duty · {item:21565} Rune of Perfection
	["Friendly to Honored is 6000 reputation, about 39 wins at the Classic rate. Friendly opens the first rewards at {npc:14753} beside {npc:14733}: the {item:21567} and {item:21565} trinkets (2g at level 20, 4g at level 40) and food, bandages and draughts that work in the battleground (5s to 20s). She also gives one Sentinel care package at Friendly (pick the one for your level): 10 reputation and a bag of battleground food and bandages."] = "Friendly'den Honored'a 6000 itibar; Classic oranıyla yaklaşık 39 galibiyet. Friendly, {npc:14733}'un yanındaki {npc:14753}'de ilk ödülleri açar: {item:21567} ve {item:21565} trinket'leri (20. seviyede 2g, 40. seviyede 4g) ile savaş alanında işe yarayan yiyecek, bandaj ve iksirler (5s ile 20s arası). Ayrıca Friendly'de bir kez Sentinel yardım paketi verir (seviyene uygun olanı seç): 10 itibar ve bir torba savaş alanı yiyeceği ve bandajı.",
	-- {npc:14753} Illiyana Moonblaze
	["{npc:14753}: Friendly rewards"] = "{npc:14753}: Friendly ödülleri",
	-- {npc:15351} Alliance Brigadier General
	["{npc:15351}: 50 reputation for 3 marks"] = "{npc:15351}: 3 mark karşılığında 50 itibar",

	-- Step 5: Silverwing Sentinels to Revered
	-- {faction:890} Silverwing Sentinels
	["{faction:890} to Revered"] = "{faction:890} ile Revered'a",
	-- {item:19530} Caretaker's Cape · {item:19538} Sentinel's Medallion · {item:19522} Lorekeeper's Ring · {item:19514} Protector's Band
	["Honored to Revered is 12000 reputation, about 78 wins. Honored opens the {item:19530} (cloak), {item:19538} (neck), {item:19522} and {item:19514}, each sold for levels 18, 28, 38, 48 and 58 (cloak 36s50c to 8g55s, the rest 2g to 7g50s), and the Major Healing and Mana Draughts (10s)."] = "Honored'dan Revered'a 12000 itibar, yaklaşık 78 galibiyet. Honored şunları açar: {item:19530} (pelerin), {item:19538} (kolye), {item:19522} ve {item:19514}; her biri 18, 28, 38, 48 ve 58. seviyeler için satılır (pelerin 36s50c ile 8g55s, diğerleri 2g ile 7g50s arası). Bir de Major Healing ve Mana Draught'lar (10s).",
	-- {npc:14753} Illiyana Moonblaze
	["{npc:14753}: Honored rewards"] = "{npc:14753}: Honored ödülleri",

	-- Step 6: Silverwing Sentinels to Exalted
	-- {faction:890} Silverwing Sentinels
	["{faction:890} to Exalted"] = "{faction:890} ile Exalted'a",
	-- {item:19546} Sentinel's Blade · {item:19554} Protector's Sword · {item:19562} Outrunner's Bow · {item:19570} Lorekeeper's Staff · {item:211498} Trainee's Sentinel Nightsaber
	["Revered to Exalted is 21000 reputation, about 136 wins: half of the whole climb. Revered opens the weapons for levels 18 to 58: {item:19546} (dagger), {item:19554}, {item:19562} and {item:19570} (91s to 35g61s). Forever's quartermaster also sells level-25 versions of the four weapons, Resilient helms for level 20 (2g50s) and the {item:211498} mount (level 25, 10g) with no standing listed."] = "Revered'dan Exalted'a 21000 itibar, yaklaşık 136 galibiyet: tüm tırmanışın yarısı. Revered, 18-58. seviyeler için silahları açar: {item:19546} (hançer), {item:19554}, {item:19562} ve {item:19570} (91s ile 35g61s arası). Forever'ın levazımcısı ayrıca dört silahın 25. seviye sürümlerini, 20. seviye için Resilient miğferleri (2g50s) ve {item:211498} bineğini (25. seviye, 10g) listede itibar şartı olmadan satar.",
	-- {npc:14753} Illiyana Moonblaze
	["{npc:14753}: Revered rewards"] = "{npc:14753}: Revered ödülleri",

	-- Step 7: Illiyana Moonblaze
	-- {item:19578} Berserker Bracers · {item:19582} Windtalker's Wristguards · {item:19587} Forest Stalker's Bracers · {item:19595} Dryad's Wrist Bindings · {item:19506} Silverwing Battle Tabard
	["Exalted gives the Legacy Point \"Master of Warsong Gulch\" and opens the epics: {item:19578} (plate), {item:19582} (mail), {item:19587} (leather) and {item:19595} (cloth) for levels 40, 50 and 60 (2g47s to 12g11s), and the level 60 Sentinel's legs in plate, lamellar, chain, leather, lizardhide and silk (16g63s to 24g22s). The {item:19506} is 5g."] = "Exalted, \"Master of Warsong Gulch\" Legacy Point'ini verir ve Epic eşyaları açar: 40, 50 ve 60. seviyeler için {item:19578} (plate), {item:19582} (mail), {item:19587} (leather) ve {item:19595} (cloth) (2g47s ile 12g11s arası) ve plate, lamellar, chain, leather, lizardhide ve silk türlerinde 60. seviye Sentinel's bacaklıkları (16g63s ile 24g22s arası). {item:19506} 5g.",
	-- {item:19506} Silverwing Battle Tabard
	["{item:19506}, 5g"] = "{item:19506}, 5g",

	-- Step 8: Captain Shatterskull
	-- {zone:1460} Warsong Gulch · {area:1599} Mor'shan Base Camp · {npc:14781} Captain Shatterskull
	["{zone:1460} is a 10 against 10 capture-the-flag battle, from level 10. Queue at any battlemaster in the capitals or from the battleground screen; the Horde gate is here at {area:1599}. In Classic every flag your team captures pays everyone 35 reputation (45 on the {zone:1460} holiday weekend), and a game pays 3 Warsong Gulch Marks of Honor for a win, 1 for a loss. {npc:14781} pays 200 reputation for one mark, once per character: the best mark you will ever turn in. Forever's Legacy Diplomat perk adds up to 10% to every number in this guide."] = "{zone:1460}, 10. seviyeden itibaren girilebilen 10'a 10 bayrak kapma savaşıdır. Başkentlerdeki herhangi bir Battlemaster'dan ya da savaş alanı ekranından sıraya gir; Horde kapısı burada, {area:1599} kampında. Classic'te takımının ele geçirdiği her bayrak herkese 35 itibar verir ({zone:1460} tatil hafta sonunda 45); bir oyun ise galibiyette 3, yenilgide 1 Warsong Gulch Mark of Honor verir. {npc:14781} tek bir mark için 200 itibar verir, karakter başına bir kez: teslim edeceğin en değerli mark bu. Forever'ın Legacy avantajı Diplomat, bu rehberdeki her sayıya %10'a kadar ekler.",

	-- Step 9: Horde Warbringer
	-- {npc:15350} Horde Warbringer · {quest:8429} Battle of Warsong Gulch · {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff · {zone:1458} Undercity · {area:321} Hammerfall · {zone:1417} Arathi Highlands · {zone:1459} Alterac Valley · {zone:1416} Alterac Mountains · {zone:1460} Warsong Gulch
	["The {npc:15350} pays 100 reputation for 3 Warsong Gulch Marks of Honor the first time, then 50 for every 3 more ({quest:8429}). One stands right here at Mor'shan; others in {zone:1454}, {zone:1456} (and on the plain below it) and the {zone:1458}, at {area:321} in the {zone:1417} and at the {zone:1459} gate in the {zone:1416}. Forever's PvP gear also costs Marks of Honor along with honor: decide what you want before you hand them in. You can carry at most 30 {zone:1460} marks: hand in or spend them before you reach that."] = "{npc:15350} ilk seferde 3 Warsong Gulch Mark of Honor için 100 itibar, sonra her 3 mark için 50 itibar verir ({quest:8429}). Biri tam burada, Mor'shan'da durur; diğerleri {zone:1454}, {zone:1456} (ve altındaki ovada) ve {zone:1458} şehirlerinde, {zone:1417} bölgesindeki {area:321} kasabasında ve {zone:1416} bölgesindeki {zone:1459} kapısında. Forever'ın PvP ekipmanı da honor puanının yanı sıra Marks of Honor ister: teslim etmeden önce ne istediğine karar ver. En fazla 30 {zone:1460} markı taşıyabilirsin: o sayıya ulaşmadan teslim et ya da harca.",

	-- Step 10: Warsong Outriders to Friendly
	-- {faction:889} Warsong Outriders
	["{faction:889} to Friendly"] = "{faction:889} ile Friendly'ye",
	-- {npc:14781} Captain Shatterskull · {quest:8368} Battle of Warsong Gulch
	["Neutral to Friendly is 3000 reputation. In Classic a 3-capture win paid 105, and its 3 marks bring 50 more at the Warbringer: about 155 a win, so some 20 wins. Losses still pay 35 for each flag your team captured. Forever has not published its battleground rates, so count the games as a rough guide. Below level 50, {npc:14781}'s one-mark quest and the Warbringer's {quest:8368} come in a version for your bracket (from 20 and from 10): 200 once, then 100 and 50 per 3 marks."] = "Neutral'dan Friendly'ye 3000 itibar. Classic'te 3 bayraklı bir galibiyet 105 verirdi, onun 3 markı da Warbringer'da 50 daha getirir: galibiyet başına yaklaşık 155, yani 20 kadar galibiyet. Yenilgiler de takımının ele geçirdiği her bayrak için yine 35 verir. Forever savaş alanı oranlarını yayımlamadı, bu yüzden oyun sayılarını kabaca bir yol gösterici olarak al. 50. seviyenin altında {npc:14781}'un tek marklık görevi ve Warbringer'ın {quest:8368} görevi senin seviye aralığına uygun bir sürümle gelir (20'den ve 10'dan itibaren): bir kez 200, sonra 3 mark başına 100 ve 50.",
	-- {npc:15350} Horde Warbringer · {quest:8368} Battle of Warsong Gulch
	["{npc:15350}: {quest:8368} again, 50 reputation for 3 marks"] = "{npc:15350}: yine {quest:8368}, 3 mark için 50 itibar",

	-- Step 11: Warsong Outriders to Honored
	-- {faction:889} Warsong Outriders
	["{faction:889} to Honored"] = "{faction:889} ile Honored'a",
	-- {npc:14754} Kelm Hargunth · {npc:14781} Captain Shatterskull · {item:21567} Rune of Duty · {item:21565} Rune of Perfection
	["Friendly to Honored is 6000 reputation, about 39 wins at the Classic rate. Friendly opens the first rewards at {npc:14754} beside {npc:14781}: the {item:21567} and {item:21565} trinkets (2g at level 20, 4g at level 40) and food, bandages and draughts that work in the battleground (5s to 20s). He also gives one Outrider care package at Friendly (pick the one for your level): 10 reputation and a bag of battleground food and bandages."] = "Friendly'den Honored'a 6000 itibar; Classic oranıyla yaklaşık 39 galibiyet. Friendly, {npc:14781}'un yanındaki {npc:14754}'ta ilk ödülleri açar: {item:21567} ve {item:21565} trinket'leri (20. seviyede 2g, 40. seviyede 4g) ile savaş alanında işe yarayan yiyecek, bandaj ve iksirler (5s ile 20s arası). Ayrıca Friendly'de bir kez Outrider yardım paketi verir (seviyene uygun olanı seç): 10 itibar ve bir torba savaş alanı yiyeceği ve bandajı.",
	-- {npc:14754} Kelm Hargunth
	["{npc:14754}: Friendly rewards"] = "{npc:14754}: Friendly ödülleri",
	-- {npc:15350} Horde Warbringer
	["{npc:15350}: 50 reputation for 3 marks"] = "{npc:15350}: 3 mark karşılığında 50 itibar",

	-- Step 12: Warsong Outriders to Revered
	-- {faction:889} Warsong Outriders
	["{faction:889} to Revered"] = "{faction:889} ile Revered'a",
	-- {item:19526} Battle Healer's Cloak · {item:19534} Scout's Medallion · {item:19518} Advisor's Ring · {item:19510} Legionnaire's Band
	["Honored to Revered is 12000 reputation, about 78 wins. Honored opens the {item:19526}, {item:19534} (neck), {item:19518} and {item:19510}, each sold for levels 18, 28, 38, 48 and 58 (cloak 36s50c to 9g6s, the rest 2g to 7g50s), and the Major Healing and Mana Draughts (10s)."] = "Honored'dan Revered'a 12000 itibar, yaklaşık 78 galibiyet. Honored şunları açar: {item:19526}, {item:19534} (kolye), {item:19518} ve {item:19510}; her biri 18, 28, 38, 48 ve 58. seviyeler için satılır (pelerin 36s50c ile 9g6s, diğerleri 2g ile 7g50s arası). Bir de Major Healing ve Mana Draught'lar (10s).",
	-- {npc:14754} Kelm Hargunth
	["{npc:14754}: Honored rewards"] = "{npc:14754}: Honored ödülleri",

	-- Step 13: Warsong Outriders to Exalted
	-- {faction:889} Warsong Outriders
	["{faction:889} to Exalted"] = "{faction:889} ile Exalted'a",
	-- {item:19542} Scout's Blade · {item:19550} Legionnaire's Sword · {item:19558} Outrider's Bow · {item:19566} Advisor's Gnarled Staff · {item:211499} Trainee's Outrider Wolf
	["Revered to Exalted is 21000 reputation, about 136 wins: half of the whole climb. Revered opens the weapons for levels 18 to 58: {item:19542} (dagger), {item:19550}, {item:19558} and {item:19566} (91s to 35g9s). Forever's quartermaster also sells level-25 versions of the four weapons, Resilient helms for level 20 (2g50s) and the {item:211499} mount (level 25, 10g) with no standing listed."] = "Revered'dan Exalted'a 21000 itibar, yaklaşık 136 galibiyet: tüm tırmanışın yarısı. Revered, 18-58. seviyeler için silahları açar: {item:19542} (hançer), {item:19550}, {item:19558} ve {item:19566} (91s ile 35g9s arası). Forever'ın levazımcısı ayrıca dört silahın 25. seviye sürümlerini, 20. seviye için Resilient miğferleri (2g50s) ve {item:211499} bineğini (25. seviye, 10g) listede itibar şartı olmadan satar.",
	-- {npc:14754} Kelm Hargunth
	["{npc:14754}: Revered rewards"] = "{npc:14754}: Revered ödülleri",

	-- Step 14: Kelm Hargunth
	-- {item:19578} Berserker Bracers · {item:19582} Windtalker's Wristguards · {item:19587} Forest Stalker's Bracers · {item:19595} Dryad's Wrist Bindings · {item:19505} Warsong Battle Tabard
	["Exalted gives the Legacy Point \"Master of Warsong Gulch\" and opens the epics: {item:19578} (plate), {item:19582} (mail), {item:19587} (leather) and {item:19595} (cloth) for levels 40, 50 and 60 (2g47s to 12g11s), and the level 60 Outrider's legs in plate, chain, mail, leather, lizardhide and silk (16g57s to 25g33s). The {item:19505} is 5g."] = "Exalted, \"Master of Warsong Gulch\" Legacy Point'ini verir ve Epic eşyaları açar: 40, 50 ve 60. seviyeler için {item:19578} (plate), {item:19582} (mail), {item:19587} (leather) ve {item:19595} (cloth) (2g47s ile 12g11s arası) ve plate, chain, mail, leather, lizardhide ve silk türlerinde 60. seviye Outrider's bacaklıkları (16g57s ile 25g33s arası). {item:19505} 5g.",
	-- {item:19505} Warsong Battle Tabard
	["{item:19505}, 5g"] = "{item:19505}, 5g",
}
