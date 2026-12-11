-- Turkish (trTR): the guide forever/collectibles/pets/weevil-k-neevil (forever/collectibles/pets/weevil-k-neevil.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: My Little Friends
	-- {npc:217412} Amaryllis Webb · {zone:1435} Swamp of Sorrows · {item:213565} Entomology Starter Kit · {zone:1417} Arathi Highlands · {zone:1443} Desolace
	["{npc:217412}, a Forsaken bug collector, keeps her menagerie in western {zone:1435}. Her {item:213565} holds the tools that catch the three bugs, which are far apart (northern Stranglethorn, {zone:1417} and {zone:1443}), so they fit best on the way. She sells another kit for 50s."] = "Forsaken bir böcek koleksiyoncusu olan {npc:217412}, hayvan koleksiyonunu {zone:1435} bölgesinin batısında tutar. Verdiği {item:213565}, üç böceği yakalayan aletleri içerir; böcekler birbirinden uzaktadır (kuzey Stranglethorn, {zone:1417} ve {zone:1443}), bu yüzden en iyisi onları yol üstünde yakalamaktır. Yeni bir seti 50 gümüşe satar.",

	-- Step 2: Arbor Tarantula in Stranglethorn Vale
	-- {npc:217588} Arbor Tarantula · {zone:1434} Stranglethorn Vale
	["{npc:217588} in {zone:1434}"] = "{zone:1434} bölgesinde {npc:217588}",
	-- {area:1740} Venture Co. Base Camp · {item:213565} Entomology Starter Kit · {item:213562} Bug Catching Net
	-- plural, as words: Arbor Tarantulas = {npc:217588} Arbor Tarantula
	["The Arbor Tarantulas sit in northern Stranglethorn around the {area:1740} (they roam logs across 43.7,18.6 to 45.6,23.3). Open the {item:213565} and use its {item:213562} on one to catch it: don't kill it."] = "",
	-- {item:213562} Bug Catching Net · {npc:217588} Arbor Tarantula
	["{item:213562}, on an {npc:217588}"] = "{item:213562}, bir {npc:217588} üzerinde",

	-- Step 3: Hay Weevil in Arathi Highlands
	-- {npc:217589} Hay Weevil · {zone:1417} Arathi Highlands
	["{npc:217589} in {zone:1417}"] = "{zone:1417} bölgesinde {npc:217589}",
	-- {area:313} Northfold Manor · {zone:1417} Arathi Highlands · {item:213562} Bug Catching Net
	-- plural, as words: Hay Weevils = {npc:217589} Hay Weevil
	["The Hay Weevils crawl around {area:313} in north-west {zone:1417} (30.6,28.4 to 32.1,31.2). Use the {item:213562} on one."] = "",
	-- {item:213562} Bug Catching Net · {npc:217589} Hay Weevil
	["{item:213562}, on a {npc:217589}"] = "{item:213562}, bir {npc:217589} üzerinde",

	-- Step 4: Flesh Picker in Desolace
	-- {npc:217590} Flesh Picker · {zone:1443} Desolace
	["{npc:217590} in {zone:1443}"] = "{zone:1443} bölgesinde {npc:217590}",
	-- {area:596} Kodo Graveyard · {zone:1443} Desolace · {item:213562} Bug Catching Net
	-- plural, as words: Flesh Pickers = {npc:217590} Flesh Picker
	["The Flesh Pickers feed in the {area:596} in the middle of southern {zone:1443}. Use the {item:213562} on one."] = "Flesh Pickers, {zone:1443} bölgesinin güneyinin ortasındaki {area:596} mezarlığında beslenir. Birinin üzerinde {item:213562}'i kullan.",
	-- {item:213562} Bug Catching Net · {npc:217590} Flesh Picker
	["{item:213562}, on a {npc:217590}"] = "{item:213562}, bir {npc:217590} üzerinde",

	-- Step 5: Back to Amaryllis Webb
	-- {npc:217412} Amaryllis Webb
	["Back to {npc:217412}"] = "{npc:217412}'e dön",
	-- {npc:217412} Amaryllis Webb · {item:280456} Weevil K. Neevil
	["Hand {npc:217412} the three specimens: she gives you {item:280456} and 35s."] = "Üç örneği {npc:217412}'e teslim et: sana {item:280456} ve 35 gümüş verir.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The Arbor Tarantulas sit in northern Stranglethorn. Open the {item:213565} and use its {item:213562} on one to catch it: don't kill it."] = "Arbor Tarantulas kuzey Stranglethorn'da bulunur. {item:213565}'i aç ve birini yakalamak için içindeki {item:213562}'i onun üzerinde kullan: öldürme.",
	-- ["The Hay Weevils crawl in the north-west of {zone:1417}. Use the {item:213562} on one."] = "Hay Weevils, {zone:1417} bölgesinin kuzeybatısında dolaşır. Birinin üzerinde {item:213562}'i kullan.",
}
