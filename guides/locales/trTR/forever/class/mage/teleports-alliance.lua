-- Turkish (trTR): the guide forever/class/mage/teleports-alliance (forever/class/mage/teleports-alliance.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Teleports and Portals (Alliance)"] = "Teleport'lar ve Portal'lar (Alliance)",
	["Your city teleports at 20 and 30 and the group portals at 40 and 50, from each city's portal trainer."] = "Her şehrin portal eğitmeninden 20 ve 30. seviyede şehir teleport'ların, 40 ve 50. seviyede grup portalların.",

	-- Step 1: Teleport: Stormwind
	-- {zone:1453} Stormwind · {object:2101} Mage Quarter · {npc:2485} Larimaine Purdue · {spell:3561} Teleport: Stormwind · {item:17031} Rune of Teleportation · {npc:1308} Owen Vaughn
	["At 20 go to the Wizard's Sanctum, the violet tower of {zone:1453}'s {object:2101}. {npc:2485}, the portal trainer, stands at the very top: climb the spiral ramp and take the portal near the top. She teaches {spell:3561} for 20 silver. Every teleport burns one {item:17031} (10 silver at any reagent vendor; {npc:1308} sells them at the foot of the tower), so carry a few."] = "20. seviyede {zone:1453} şehrinin {object:2101} semtindeki mor kule Wizard's Sanctum'a git. Portal eğitmeni {npc:2485} en tepede durur: spiral rampaya tırman ve tepeye yakın portalı kullan. Sana 20 gümüşe {spell:3561} öğretir. Her teleport bir {item:17031} harcar (her malzeme satıcısında 10 gümüş; {npc:1308} kulenin dibinde satar), bu yüzden yanında birkaç tane taşı.",
	-- {item:17031} Rune of Teleportation
	["{item:17031}, 10s each"] = "{item:17031}, tanesi 10 gümüş",

	-- Step 2: Teleport: Ironforge
	-- {area:2257} Deeprun Tram · {zone:1453} Stormwind · {object:28027} Dwarven District · {zone:1455} Ironforge · {npc:2489} Milstaff Stormeye · {object:32362} Mystic Ward · {spell:3562} Teleport: Ironforge
	["Take the {area:2257} from {zone:1453}'s {object:28027} to {zone:1455}. {npc:2489}, the portal trainer, stands with the mage trainers in the {object:32362} at the back of the city: {spell:3562}, 20 silver."] = "{zone:1453} şehrinin {object:28027} semtinden {area:2257} ile {zone:1455} şehrine git. Portal eğitmeni {npc:2489}, şehrin arka tarafındaki {object:32362} bölümünde Mage eğitmenleriyle birlikte durur: {spell:3562}, 20 gümüş.",

	-- Step 3: Teleport: Darnassus
	-- {area:17203} Stormwind Harbor · {area:442} Auberdine · {zone:1439} Darkshore · {area:702} Rut'theran Village · {zone:1457} Darnassus · {npc:4165} Elissa Dumas · {spell:3565} Teleport: Darnassus
	["At 30. Take the boat from {area:17203} to {area:442} in {zone:1439}, then the boat to {area:702} and the pink portal up into {zone:1457}. {npc:4165}, the portal trainer, teaches {spell:3565} for 80 silver."] = "30. seviyede. {area:17203} limanından gemiye binip {zone:1439} bölgesindeki {area:442}'e, sonra gemiyle {area:702} köyüne git ve pembe portaldan yukarı, {zone:1457} şehrine çık. Portal eğitmeni {npc:4165} sana 80 gümüşe {spell:3565} öğretir.",

	-- Step 4: Portals to Stormwind and Ironforge
	-- {zone:1453} Stormwind · {zone:1455} Ironforge
	["Portals to {zone:1453} and {zone:1455}"] = "{zone:1453} ve {zone:1455} portalları",
	-- {item:17032} Rune of Portals · {npc:2485} Larimaine Purdue · {spell:10059} Portal: Stormwind · {npc:2489} Milstaff Stormeye · {zone:1455} Ironforge · {object:32362} Mystic Ward · {spell:11416} Portal: Ironforge
	["At 40 the portal trainers teach the portals: a gateway your whole group can step through, for 1 gold 50 silver each. Each portal burns one {item:17032} (20 silver at any reagent vendor). {npc:2485} has {spell:10059} at the top of the Wizard's Sanctum; then the tram to {npc:2489} in {zone:1455}'s {object:32362} for {spell:11416}."] = "40. seviyede portal eğitmenleri portalları öğretir: tüm grubunun içinden geçebileceği bir geçit, her biri 1 altın 50 gümüş. Her portal bir {item:17032} harcar (her malzeme satıcısında 20 gümüş). {npc:2485} Wizard's Sanctum'un tepesinde {spell:10059} öğretir; sonra {spell:11416} için tramla {zone:1455} şehrinin {object:32362} bölümündeki {npc:2489} yanına git.",
	-- {item:17032} Rune of Portals
	["{item:17032}, 20s each"] = "{item:17032}, tanesi 20 gümüş",

	-- Step 5: Portal: Darnassus
	-- {npc:4165} Elissa Dumas · {zone:1457} Darnassus · {spell:11419} Portal: Darnassus · {spell:3565} Teleport: Darnassus
	["At 50 {npc:4165} in {zone:1457} teaches the last one, {spell:11419}, for 3 gold 20 silver. {spell:3565} gets there."] = "50. seviyede {zone:1457} şehrindeki {npc:4165} sonuncusu olan {spell:11419} büyüsünü 3 altın 20 gümüşe öğretir. Oraya {spell:3565} ile gidebilirsin.",
}
