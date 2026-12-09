-- Turkish (trTR): the guide forever/collectibles/mounts/neutral/deathcharger (forever/collectibles/mounts/neutral/deathcharger.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Deathcharger"] = "Deathcharger",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {item:13335} Deathcharger's Reins · {skill:762} Riding
	["{item:13335} needs level 60 and Journeyman {skill:762} to ride (Forever client). Train it at your race's riding trainer; see the Level 60 mount guides."] = "{item:13335} ile binmek için 60. seviye ve Journeyman {skill:762} gerekir (Forever istemcisi). Bunu ırkının binicilik eğitmeninden öğren; 60. seviye binek rehberlerine bak.",

	-- Step 2: Stratholme: Baron Rivendare
	-- {area:2279} Stratholme · {object:175461} Service Entrance · {object:175440} Elders' Square · {zone:1423} Eastern Plaguelands · {npc:10440} Baron Rivendare
	["{area:2279} is a group of five, level 58-60. The {object:175461} at {object:175440}, in north-western {zone:1423}, leads to the undead side; {npc:10440} waits in the Slaughter House at its end. Our data gives the reins a 0.02% drop chance (Era): one in about five thousand kills. Nothing shows Forever changing it."] = "{area:2279} beş kişilik bir grup ister, 58-60. seviye. {zone:1423} bölgesinin kuzeybatısında, {object:175440} meydanındaki {object:175461}, undead tarafına çıkar; {npc:10440} oranın sonundaki Slaughter House'ta bekler. Verilerimiz dizginlere %0,02 düşme şansı veriyor (Era): yaklaşık beş bin öldürmede bir. Forever'ın bunu değiştirdiğini gösteren bir şey yok.",
	-- {object:175461} Service Entrance
	["Stratholme {object:175461}"] = "Stratholme {object:175461}",
}
