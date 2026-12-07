-- Turkish (trTR): the guide forever/class/warrior/voodoo-feathers (forever/class/warrior/voodoo-feathers.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:1417} Sunken Temple
	["Experience at 50, ending in the {area:1417}; Classic's item choice may be gone on Forever."] = "50. seviyede XP kazandıran bir zincir, {area:1417} zindanında biter; Classic'teki eşya seçimi Forever'da kaldırılmış olabilir.",
	["Experience"] = "XP",

	-- Step 1: A Troubled Spirit (Stormwind)
	-- {npc:5479} Wu Shen · {npc:5480} Ilsa Corbin · {object:2100} Old Town · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:5479}, beside {npc:5480} in the warrior trainers' building of {object:2100}, sends you to the {npc:7572} in the {zone:1435}."] = "50. seviyede {object:2100} semtindeki Warrior eğitmenleri binasında, {npc:5480}'in yanında duran {npc:5479} seni {zone:1435} bölgesindeki {npc:7572}'a gönderir.",

	-- Step 2: A Troubled Spirit (Ironforge)
	-- {npc:5113} Kelv Sternhammer · {zone:1455} Ironforge · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:5113}, the warrior trainer of {zone:1455}, sends you to the {npc:7572} in the {zone:1435}."] = "50. seviyede {zone:1455}'un Warrior eğitmeni {npc:5113} seni {zone:1435} bölgesindeki {npc:7572}'a gönderir.",

	-- Step 3: A Troubled Spirit (Darnassus)
	-- {npc:7315} Darnath Bladesinger · {zone:1457} Darnassus · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:7315}, the warrior trainer of {zone:1457}, sends you to the {npc:7572} in the {zone:1435}."] = "50. seviyede {zone:1457}'un Warrior eğitmeni {npc:7315} seni {zone:1435} bölgesindeki {npc:7572}'a gönderir.",

	-- Step 4: A Troubled Spirit (Orgrimmar)
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:3354} in the {object:172958} sends you to the {npc:7572} in the {zone:1435}."] = "50. seviyede {object:172958} vadisindeki {npc:3354} seni {zone:1435} bölgesindeki {npc:7572}'a gönderir.",

	-- Step 5: A Troubled Spirit (Thunder Bluff)
	-- {npc:3041} Torm Ragetotem · {zone:1456} Thunder Bluff · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:3041}, the warrior trainer of {zone:1456}, sends you to the {npc:7572} in the {zone:1435}."] = "50. seviyede {zone:1456}'ın Warrior eğitmeni {npc:3041} seni {zone:1435} bölgesindeki {npc:7572}'a gönderir.",

	-- Step 6: A Troubled Spirit (Undercity)
	-- {npc:4593} Christoph Walker · {zone:1458} Undercity · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:4593}, a warrior trainer of the {zone:1458}, sends you to the {npc:7572} in the {zone:1435}."] = "50. seviyede {zone:1458}'nin Warrior eğitmenlerinden {npc:4593} seni {zone:1435} bölgesindeki {npc:7572}'a gönderir.",

	-- Step 7: The Fallen Hero of the Horde
	-- {npc:7572} Fallen Hero of the Horde
	["The {npc:7572}"] = "{npc:7572}",
	-- {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows · {zone:1419} Blasted Lands · {area:75} Stonard · {area:1438} Nethergarde Keep
	["The {npc:7572}, a ghost, stands in the south-west of the {zone:1435}, at the pass into the {zone:1419}, a short ride south-west of {area:75}. Horde: fly to {area:75}. Alliance: fly to {area:1438} in the {zone:1419} and ride north through the pass. High-level beasts roam the way."] = "Bir hayalet olan {npc:7572}, {zone:1435} bölgesinin güneybatısında, {zone:1419} bölgesine geçen geçitte, {area:75}'ın biraz güneybatısında durur. Horde: {area:75}'a uç. Alliance: {zone:1419} bölgesindeki {area:1438}'e uç ve geçitten kuzeye git. Yol boyunca yüksek seviyeli hayvanlar dolaşır.",

	-- Step 8: Helboars
	-- plural, as words: Helboars = {npc:5993} Helboar
	["Helboars"] = "Helboars",
	-- {zone:1419} Blasted Lands · {area:1438} Nethergarde Keep · {spell:8349} Fire Nova
	-- plural, as words: Helboars = {npc:5993} Helboar
	["Seven Helboars (level 52-53, not elite) roam the north-west of the {zone:1419}, south-west of {area:1438}; some stand near the ogres on the mountainside by the road. They charge from 25 yards and cast {spell:8349}. They share spawn points with the Felbeasts and scorpids: if no boars are around, kill those and boars may appear instead. Back in 5 minutes."] = "Yedi Helboar (52-53. seviye, elit değil) {zone:1419} bölgesinin kuzeybatısında, {area:1438}'in güneybatısında dolaşır; bazıları yol kenarındaki dağ yamacında ogrelerin yakınında durur. 25 yard'dan hücum ederler ve {spell:8349} atarlar. Felbeast'ler ve scorpid'lerle aynı doğma noktalarını paylaşırlar: etrafta domuz yoksa onları öldür, yerlerine domuzlar çıkabilir. 5 dakikada geri gelirler.",

	-- Step 10: Shadowsworn camps
	["Shadowsworn camps"] = "Shadowsworn kampları",
	-- {area:1440} Serpent's Coil · {area:1438} Nethergarde Keep · {area:72} Dark Portal · {spell:1766} Kick
	["The Shadowsworn camp around the mouth of the {area:1440} cave, south of {area:1438} on the way to the {area:72}. You need 20 Adepts (level 52-53, they leech blood and heal hurt allies: kill them first), 10 Cultists (51-52, they throw from range, so close in) and 20 Thugs (52-53, Thrash and {spell:1766}). Thugs can run short before the others: kill every Shadowsworn you pass."] = "{area:1438}'in güneyinde, {area:72}'a giden yolda, {area:1440} mağarasının ağzının çevresindeki Shadowsworn kampı. 20 Adept (52-53. seviye; kan emerler ve yaralı müttefiklerini iyileştirirler: önce onları öldür), 10 Cultist (51-52; uzaktan atış yaparlar, bu yüzden yanlarına git) ve 20 Thug (52-53; Thrash ve {spell:1766}) gerekiyor. Thug'lar diğerlerinden önce tükenebilir: yanından geçtiğin her Shadowsworn'u öldür.",

	-- Step 12: The Sunken Temple
	-- {area:1417} Sunken Temple
	["The {area:1417}"] = "{area:1417}",
	-- {area:1417} Sunken Temple · {npc:5710} Jammal'an the Prophet · {npc:5716} Zul'Lor · {area:74} Pool of Tears · {zone:1435} Swamp of Sorrows · {spell:9081} Shadow Bolt Volley · {spell:8282} Curse of Blood · {spell:139} Renew · {npc:3560} Healing Ward · {spell:331} Healing Wave
	["You need two feathers of each colour from the six Atal'ai troll guardians (level 51-52, elite) on the {area:1417}'s balcony, who hold the barrier in front of {npc:5710}: Gasher and {npc:5716} drop the amber, Hukku and Mijan the blue, Zolo and Loro the green, every kill; each player on the quest loots their own set. The {area:1417} is a five-player dungeon: needs a group of five. It lies in the {area:74} in eastern {zone:1435}: climb the temple's outer steps, dive into the flooded hall and follow the stairs down to the entrance. Inside, reach the balcony by the stairs or the path on the right, not the spiral stairs. Hukku calls guardians and casts {spell:9081} and {spell:8282}; Mijan heals the others ({spell:139}, a {npc:3560}, {spell:331} below half health): kill her or her ward fast; {npc:5716} cleaves."] = "{area:1417} zindanının balkonunda, {npc:5710}'in önündeki bariyeri tutan altı Atal'ai troll muhafızından (51-52. seviye, elit) her renkten iki tüy gerekiyor: kehribar rengini Gasher ve {npc:5716}, maviyi Hukku ve Mijan, yeşili Zolo ve Loro her öldürmede düşürür; görevdeki her oyuncu kendi takımını toplar. {area:1417} beş kişilik bir zindandır: beş kişilik grup gerekir. {zone:1435} bölgesinin doğusundaki {area:74} gölündedir: tapınağın dış basamaklarına tırman, su basmış salona dal ve merdivenleri aşağı izleyerek girişe in. İçeride balkona spiral merdivenlerden değil, merdivenlerden ya da sağdaki patikadan ulaş. Hukku muhafızlar çağırır, {spell:9081} ve {spell:8282} atar; Mijan diğerlerini iyileştirir ({spell:139}, bir {npc:3560}, canı yarının altına inince {spell:331}): onu ya da ward'ını hızla öldür; {npc:5716} Cleave vurur.",
	-- {item:20606} Amber Voodoo Feather · {npc:5716} Zul'Lor
	["{item:20606}, from Gasher and {npc:5716}"] = "{item:20606}, Gasher ve {npc:5716}'dan",
	-- {item:20607} Blue Voodoo Feather
	["{item:20607}, from Hukku and Mijan"] = "{item:20607}, Hukku ve Mijan'dan",
	-- {item:20608} Green Voodoo Feather
	["{item:20608}, from Zolo and Loro"] = "{item:20608}, Zolo ve Loro'dan",

	-- Step 13: Back to the Fallen Hero
	-- {npc:10996} Fallen Hero
	["Back to the {npc:10996}"] = "{npc:10996}'ya dön",
	-- {npc:10996} Fallen Hero · {item:20130} Diamond Flask · {item:20521} Fury Visor · {item:20517} Razorsteel Shoulders
	["In Classic the {npc:10996} let you choose the {item:20130}, the {item:20521} or the {item:20517} here. Forever's change notes say the choice is gone, though its quest page still lists three unnamed rewards: look at the reward window before you hand in."] = "Classic'te {npc:10996} burada {item:20130}, {item:20521} ya da {item:20517} arasında seçim yapmana izin veriyordu. Forever'ın değişiklik notları seçimin kalktığını söylüyor, ama görev sayfası hâlâ üç isimsiz ödül listeliyor: teslim etmeden önce ödül penceresine bak.",
}
