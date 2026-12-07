-- Turkish (trTR): the guide forever/class/warlock/orb-of-soranruk (forever/class/warlock/orb-of-soranruk.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["A rare off-hand orb or staff for your 20s, for fragments from two dungeons."] = "20'li seviyeler için Rare bir off-hand küre ya da asa; karşılığında iki zindandan parçalar istenir.",

	-- Step 1: Doan Karhan
	-- {npc:6247} Doan Karhan · {npc:6244} Takar the Seer · {area:378} Camp Taurajo · {zone:1413} Barrens · {area:392} Ratchet · {area:2797} Blackfathom Deeps · {area:236} Shadowfang Keep
	["{npc:6247} camps beside {npc:6244}, at a tent just north-east of {area:378} in the southern {zone:1413}. Alliance warlocks reach him from {area:392} or Theramore; Horde ones head south from the Crossroads. He wants fragments from two dungeons: take the quest before your {area:2797} and {area:236} runs."] = "{npc:6247}, {zone:1413} bölgesinin güneyinde, {area:378} kampının hemen kuzeydoğusundaki bir çadırda {npc:6244}'in yanında kamp kurmuştur. Alliance Warlock'ları ona {area:392}'ten ya da Theramore'dan ulaşır; Horde'dakiler Crossroads'tan güneye gider. İki zindandan parçalar istiyor: {area:2797} ve {area:236} turlarından önce görevi al.",

	-- Step 2: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {zone:1440} Ashenvale · {area:414} Zoram Strand · {npc:4832} Twilight Lord Kelris · {npc:4829} Aku'mai
	-- plural, as words: Twilight Acolytes = {npc:4809} Twilight Acolyte
	["{area:2797} (level 24-32, a group of five) opens in the ruins on the north-west coast of {zone:1440}, under the water at {area:414}. The Twilight Acolytes (level 24-25, elite, healers) stand in the last halls, around {npc:4832} and the altar before {npc:4829}; each one drops a fragment, but only three spawn in a run and they do not come back for two hours, so one run covers one warlock: kill them first, before they heal the rest."] = "{area:2797} (24-32. seviye, beş kişilik grup), {zone:1440} bölgesinin kuzeybatı kıyısındaki harabelerde, {area:414} sahilinde su altında açılır. Twilight Acolytes (24-25. seviye, elit, şifacı) son salonlarda, {npc:4832} çevresinde ve {npc:4829}'dan önceki sunağın etrafında durur; her biri bir parça düşürür, ama bir turda yalnızca üç tane doğar ve iki saat geri gelmezler, yani bir tur bir Warlock'a yeter: diğerlerini iyileştirmelerine fırsat vermeden önce onları öldür.",
	-- plural, as words: Soran'ruk Fragments = {item:6914} Soran'ruk Fragment · Twilight Acolytes = {npc:4809} Twilight Acolyte
	["Soran'ruk Fragments, from the Twilight Acolytes inside"] = "Soran'ruk Fragments, içerideki Twilight Acolyte'lardan",

	-- Step 3: Shadowfang Keep
	-- {area:236} Shadowfang Keep · {area:228} Sepulcher
	-- plural, as words: Shadowfang Darksouls = {npc:3855} Shadowfang Darksoul
	["{area:236} (level 22-30, a group of five) stands on the hill south of the {area:228}. Free the prisoner in the cells right of the entrance and he opens the way into the courtyard. The Shadowfang Darksouls (level 20-21, elite) are not in the courtyard: they walk the halls past it, up the ramp that curves left and in the building after. About twelve stand in a run and one in five drops the Large Fragment, so clear every Darksoul and run it again if it does not drop."] = "{area:236} (22-30. seviye, beş kişilik grup), {area:228} bölgesinin güneyindeki tepede durur. Girişin sağındaki hücrelerde bulunan mahkûmu serbest bırak, o da avluya giden yolu açar. Shadowfang Darksouls (20-21. seviye, elit) avluda değildir: avlunun ötesindeki salonlarda, sola kıvrılan rampanın yukarısında ve ondan sonraki binada dolaşırlar. Bir turda yaklaşık on iki tane bulunur ve beşte biri Large Fragment düşürür, bu yüzden bütün Darksoul'ları temizle ve düşmezse zindanı tekrar yap.",
	-- {item:6915} Large Soran'ruk Fragment
	-- plural, as words: Shadowfang Darksouls = {npc:3855} Shadowfang Darksoul
	["{item:6915}, from the Shadowfang Darksouls inside"] = "{item:6915}, içerideki Shadowfang Darksoul'lardan",

	-- Step 4: Back to Doan Karhan
	-- {npc:6247} Doan Karhan
	["Back to {npc:6247}"] = "{npc:6247}'a dön",
	-- {item:6898} Orb of Soran'ruk · {item:15109} Staff of Soran'ruk
	["Choose the off-hand {item:6898} or the two-handed {item:15109}."] = "Off-hand {item:6898} ya da iki elli {item:15109} arasından seç.",
}
