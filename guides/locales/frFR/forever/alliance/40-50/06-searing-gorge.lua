-- French (frFR): the guide forever/alliance/40-50/06-searing-gorge (forever/alliance/40-50/06-searing-gorge.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "Vers {zone:1455}",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {area:144} Thelsamar
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn for the short gryphon flight to {area:144}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "Auberge de {zone:1455}",

	-- Step 2: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Prendre un vol pour {area:144}",

	-- Step 3: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "Vers la {zone:1427}",

	-- Step 4: Searing Gorge
	["The Grimesilt outhouse"] = "Les toilettes de Crasseboue",

	-- Step 5: The Grimesilt outhouse
	-- {area:144} Thelsamar · {zone:1418} Badlands · {area:340} Kargath · {zone:1427} Searing Gorge · {area:247} Grimesilt Dig Site · {item:4306} Silk Cloth
	-- plural, as words: Dark Iron Geologists = {npc:5839} Dark Iron Geologist
	["From {area:144} ride south into the {zone:1418}, then west past the Horde town of {area:340} (give it room) and up the trail into {zone:1427}: the {area:247} is just inside, in the south-east. The prisoner in the wooden outhouse wants 15 {item:4306} and eight dead Dark Iron Geologists from the dig site around it. The outhouse also opens with the key, if you found one."] = "Depuis {area:144}, chevauchez vers le sud jusqu'aux {zone:1418}, puis vers l'ouest en passant la ville hordeuse de {area:340} (gardez vos distances) et montez le sentier jusqu'à la {zone:1427} : {area:247} se trouve juste à l'entrée, au sud-est. Le prisonnier dans les latrines en bois veut 15 {item:4306} et huit Géologues Sombrefer tués sur le site de fouilles alentour. Les latrines s'ouvrent aussi avec la clé, si vous en avez trouvé une.",

	-- Step 6: The Grimesilt outhouse
	-- {quest:4450} Ledger from Tanaris · {item:11727} Goodsteel Ledger
	["{quest:4450}: {item:11727} right beside the outhouse"] = "",

	-- Step 7: Glassweb Spiders
	-- plural, as words: Glassweb Spiders = {npc:5856} Glassweb Spider
	["Glassweb Spiders"] = "",
	-- {area:247} Grimesilt Dig Site
	-- plural, as words: Glassweb Spiders = {npc:5856} Glassweb Spider · Solid Crystal Leg Shafts = {item:11725} Solid Crystal Leg Shaft
	["Sweep the south-eastern hills just outside the {area:247} for Glassweb Spiders (43-45) until you have 20 Solid Crystal Leg Shafts."] = "",

	-- Step 8: Dorius Stonetender
	-- {area:247} Grimesilt Dig Site · {area:1959} Dustfire Valley · {object:175704} Singed Letter
	["Dorius stands by the road beside the {area:247}. The escort runs north-east to {area:1959}, and the {object:175704} he leaves on the road takes the hand-in."] = "",
	-- {npc:8256} Curator Thorius · {zone:1455} Ironforge
	["For {npc:8256} in {zone:1455}, at the end of this guide"] = "Pour {npc:8256} à {zone:1455}, à la fin de ce guide",

	-- Step 9: Thorium Point
	-- {area:1446} Thorium Point
	["Ride west along the north of the Gorge to {area:1446}, the scaffolded camp on the north-west rim."] = "Chevauchez vers l'ouest par le nord de la gorge jusqu'au {area:1446}, le camp à échafaudages sur le rebord nord-ouest.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "Le panneau {object:179827}",

	-- Step 11: Zamael Lunthistle
	-- {npc:8436} Zamael Lunthistle · {area:1442} Firewatch Ridge · {area:1446} Thorium Point · {npc:8282} Highlord Mastrogonde · {quest:3377} Prayer to Elune
	-- plural, as words: Twilight Fire Guards = {npc:5861} Twilight Fire Guard
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:8436} stands inside the Twilight camp at {area:1442}, west of {area:1446}, among Twilight Fire Guards, Idolaters and Geomancers (level 48-49 elites), with {npc:8282} (level 51, rare elite) beside him: {quest:3377} needs a group of 4. Skip it if you are alone."] = "Ce sont des monstres élites : il est conseillé de se grouper, cherchez des joueurs avec qui le faire. {npc:8436} se tient dans le camp du Crépuscule de {area:1442}, à l'ouest de {area:1446}, parmi les Gardefeux, les Idolâtres et les Géomanciens du crépuscule (élites de niveau 48-49), avec {npc:8282} (niveau 51, élite rare) à côté de lui : {quest:3377} demande un groupe de 4. Passez-la si vous êtes seul.",

	-- Step 14: Prayer to Elune: the page
	-- {quest:3378} Prayer to Elune
	["{quest:3378}: the page"] = "",
	-- {npc:8436} Zamael Lunthistle · {quest:3378} Prayer to Elune
	["The Twilight elites of {npc:8436}'s camp drop the {quest:3378} page, about one in five: keep the group together here until one drops."] = "",

	-- Step 15: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands on the rim of the Cauldron, south of {area:1446}. Listen to his story."] = "{npc:8479} se tient sur le rebord du Chaudron, au sud du {area:1446}. Écoutez son histoire.",

	-- Step 18: Heavy War Golems: Cauldron rim
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems: Cauldron rim"] = "",
	-- {npc:8479} Velarok Windblade · {item:10511} Golem Oil · {npc:8283} Slave Master Blackheart
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems patrol the upper Cauldron rim below {npc:8479} along this four-point loop and drop {item:10511} too — pull the level 49 golems one at a time and watch for {npc:8283} (rare, 50) patrolling the rim. If the rim is contested, you can optionally ride down the Cauldron ramp for extra golems on the floor, staying clear of Dark Iron Sentries and Scald (rare, 49)."] = "",

	-- Step 19: Magma and Blazing Elementals
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental
	["Magma and Blazing Elementals"] = "",
	-- {area:1443} Slag Pit
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental · Infernus Siege Giants = {npc:228722} Infernus Siege Giant
	["Magma and Blazing Elementals roam the open lava floor east of the Cauldron along this loop and drop Hearts of Flame, staying away from the {area:1443} elites and patrolling Infernus Siege Giants."] = "",

	-- Step 21: Dark Iron Taskmasters
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster
	["Dark Iron Taskmasters"] = "",
	-- {area:1443} Slag Pit
	["Pull Taskmasters (46-47) singly on the open ledges around the Cauldron first; if you still need a few, take the lift (the scaffold cars) down into the {area:1443} below, where four more stand."] = "",

	-- Step 22: Dark Iron Slavers
	-- plural, as words: Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	["Dark Iron Slavers"] = "",
	["Careful: Slavers (44-45) can net you and call allies within 15 yards. A Taskmaster or Steamsmith may stand beside one: wait for a clean solo pull from the outer edges."] = "",

	-- Step 23: The furnaces and southern ridges
	["The furnaces and southern ridges"] = "",
	-- {item:18959} Smithing Tuyere · {item:11818} Grimesilt Outhouse Key
	["The Steamsmiths at the furnaces carry the {item:18959}; the Lookouts on the south-eastern ridge around 52.5,58.4 carry the Spyglass (keep clear of the level 48 elite Dark Iron Sentries by the four sentry towers and any patrolling siege giant). Keep the {item:11818} if a dwarf drops it."] = "",

	-- Step 24: Thorium Plated Daggers
	-- plural, as words: Thorium Plated Daggers = {item:10551} Thorium Plated Dagger
	["Thorium Plated Daggers"] = "",
	-- {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith · Thorium Plated Daggers = {item:10551} Thorium Plated Dagger
	["Dark Iron Steamsmiths at the surface furnaces carry Thorium Plated Daggers as well as the {item:18959}. Pull from the outside of the camp."] = "",

	-- Step 26: Searing Lava Spiders
	-- plural, as words: Searing Lava Spiders = {npc:5858} Searing Lava Spider
	["Searing Lava Spiders"] = "Araignées de lave incendiaires",
	-- plural, as words: Searing Lava Spiders = {npc:5858} Searing Lava Spider
	["Ride south-west onto the lava plateaus for the Searing Lava Spiders (47-49). Pull them one at a time, staying along this western stretch away from the Anvilrage elites to the east and Smoldar (rare, 50) to the north-east."] = "",

	-- Step 27: Weathered Etching
	-- {object:441061} Weathered Etching (no name in this language: may be words) · {npc:7506} Bloodmage Lynnore · {area:1438} Nethergarde Keep · {npc:8282} Highlord Mastrogonde · {area:1442} Firewatch Ridge
	-- plural, as words: Twilight Geomancers = {npc:5862} Twilight Geomancer
	["Just west of the lava plateaus, examine the {object:441061} on the western slope: its note hands in to {npc:7506} on the road out of {area:1438} at the end of this guide.\nCareful: Twilight Geomancers (49-50, elite) and {npc:8282} (51, rare elite) hold {area:1442} just north-east of the etching: approach from the lava slope and pull back west if a patrol nears."] = "",

	-- Step 30: Searing Gorge: kill these as you meet them
	-- {zone:1427} Searing Gorge
	["{zone:1427}: kill these as you meet them"] = "{zone:1427} : tuez-les au passage",
	-- {area:1443} Slag Pit · {npc:14621} Overseer Maltorius
	-- plural, as words: Incendosaurs = {npc:9318} Incendosaur
	["{area:1443} opens in the north of the Cauldron. The Secret Plans lie on its upper ledge; Incendosaurs swim in the lava pools further in, so pull them to the edge. Stay clear of {npc:14621} and his elite guards deep inside."] = "{area:1443} s'ouvre au nord du Chaudron. Les Plans secrets : Flux embrasé se trouvent sur sa corniche supérieure ; les Incendosaures nagent dans les bassins de lave plus loin, attirez-les vers le bord. Restez loin de {npc:14621} et de ses gardes élites au fond.",
	-- {item:18922} Secret Plans: Fiery Flux
	["{item:18922}; below ground"] = "{item:18922} ; sous terre",

	-- Step 31: Searing Gorge: kill these as you meet them
	-- {npc:14621} Overseer Maltorius
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:14621} is a level 50 elite: most classes solo it at level 52, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Ce sont des monstres élites : il est conseillé de se grouper, cherchez des joueurs avec qui le faire. {npc:14621} est un élite de niveau 50 : la plupart des classes le battent seules au niveau 52, mais vous aurez peut-être besoin d'aide. Passez-le si vous êtes seul : l'itinéraire vous fait regagner l'expérience en tuant des monstres.",

	-- Step 34: The Flame's Casing
	-- {npc:5860} Twilight Dark Shaman
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:5860} (level 50 elite) needs a group of 3. Skip it if you are alone: the route has you grind the XP back."] = "Ce sont des monstres élites : il est conseillé de se grouper, cherchez des joueurs avec qui le faire. {npc:5860} (élite de niveau 50) demande un groupe de 3. Passez-le si vous êtes seul : l'itinéraire vous fait regagner l'expérience en tuant des monstres.",

	-- Step 36: The Torch of Retribution
	-- {npc:8479} Velarok Windblade
	["Listen to {npc:8479}'s story once more."] = "Écoutez encore une fois l'histoire de {npc:8479}.",

	-- Step 37: Velarok Windblade
	-- {quest:3453} The Torch of Retribution · {npc:8479} Velarok Windblade · {quest:3462} Squire Maltrake
	["{quest:3453} lies on the ground at {npc:8479}'s feet; {quest:3462} stands beside him."] = "{quest:3453} se trouve par terre aux pieds de {npc:8479} ; {quest:3462} se tient à côté de lui.",
	-- {quest:3462} Squire Maltrake · {area:1446} Thorium Point
	["{quest:3462}: hand it in on the way back to {area:1446}"] = "{quest:3462} : rendez-la sur le chemin du retour vers le {area:1446}",

	-- Step 38: Sentry Braziers
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["Sentry Braziers"] = "Braseros de sentinelle",
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["The four Sentry Braziers sit along the rim of the Cauldron, from the south-west round to the south-east."] = "",

	-- Step 39: Margol's Horn
	-- {quest:3181} The Horn of the Beast
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:3181} needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Ce sont des monstres élites : il est conseillé de se grouper, cherchez des joueurs avec qui le faire. {quest:3181} demande un groupe de 2. Passez-la si vous êtes seul : l'itinéraire vous fait regagner l'expérience en tuant des monstres.",
	["Below ground"] = "Sous terre",

	-- Step 41: Squire Maltrake
	-- {npc:8509} Squire Maltrake · {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8509} and the dragonflight's hoard are beside {npc:8479}, on the rim south of {area:1446}."] = "L'{npc:8509} et le trésor du Vol draconique se trouvent à côté de {npc:8479}, sur le rebord au sud du {area:1446}.",
	-- {object:149502} Hoard of the Black Dragonflight · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous · {zone:1428} Burning Steppes
	["The {object:149502} it gives holds a {item:10575}: keep it for {npc:9459} in the {zone:1428}"] = "Le {object:149502} qu'elle vous donne contient une {item:10575} : gardez-la pour {npc:9459} dans les {zone:1428}",

	-- Step 43: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Prendre un vol pour {area:1537}",
	-- {area:1446} Thorium Point
	["{area:1446} flight master"] = "Maître de vol de {area:1446}",

	-- Step 44: Hall of Explorers
	-- {npc:8256} Curator Thorius · {quest:3371} Dwarven Justice · {npc:8417} Dying Archaeologist · {area:1443} Slag Pit
	["{npc:8256}: {quest:3371}, for the {npc:8417} in the {area:1443}"] = "",
	-- {npc:9616} Laris Geardawdle · {zone:1448} Felwood
	["{npc:9616}: the oozes are in {zone:1448}, keep it"] = "{npc:9616} : les limons sont au {zone:1448}, gardez-la",

	-- Step 45: Mystic Ward
	-- {zone:1447} Azshara
	["Four rune rubbings in {zone:1447}: keep it"] = "Quatre estampages de runes en {zone:1447} : gardez-la",

	-- Step 46: Mystic Ward: Azshara class errands
	-- {object:32362} Mystic Ward · {zone:1447} Azshara
	["{object:32362}: {zone:1447} class errands"] = "",
	-- {npc:11406} High Priest Rohan · {zone:1447} Azshara
	["{npc:11406}: for Ogtinc in {zone:1447}, keep it"] = "{npc:11406} : pour Ogtinc en {zone:1447}, gardez-la",
	-- {npc:7312} Dink · {npc:8395} Sanath Lim-yo · {zone:1447} Azshara
	["{npc:7312}, the mage trainer: for {npc:8395} in {zone:1447}, keep it"] = "{npc:7312}, le maître des mages : pour {npc:8395} en {zone:1447}, gardez-la",

	-- Step 47: Class trainer
	["Class trainer"] = "Maître de classe",

	-- Step 48: Xiggs Fuselighter
	-- {object:32359} Military Ward
	["Xiggs waits in the {object:32359}."] = "Xiggs attend dans le {object:32359}.",

	-- Step 49: Fly to Thorium Point
	-- {area:1446} Thorium Point
	["Fly to {area:1446}"] = "",
	-- {area:1446} Thorium Point · {npc:8417} Dying Archaeologist · {area:1443} Slag Pit · {area:1438} Nethergarde Keep
	["Fly back to {area:1446} for the quick hand-in to the {npc:8417} in the {area:1443} before heading south to {area:1438}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "Maître de vol de {zone:1455}",

	-- Step 50: Dying Archaeologist
	-- {area:1443} Slag Pit · {npc:8417} Dying Archaeologist
	["Drop into the northern {area:1443} entrance and speak with the {npc:8417} at 41.0,25.7 (skip his group follow-up Release Them)."] = "",
	-- {npc:8417} Dying Archaeologist
	["{npc:8417}, below ground"] = "",

	-- Step 51: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "Prendre un vol pour {area:1438}",
	-- {area:1438} Nethergarde Keep · {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows
	["Fly down to {area:1438} for the {zone:1419} hand-ins and {zone:1435} on your way to Kalimdor."] = "",

	-- Step 52: Lieutenant Connar
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {area:1440} Serpent's Coil · {zone:1419} Blasted Lands
	["{npc:266524} stands inside {area:1438} where the gryphon lands (leave his {area:1440} follow-up for the later {zone:1419} pass at 55+)."] = "",

	-- Step 53: Bloodmage Lynnore
	-- {area:1438} Nethergarde Keep · {zone:1435} Swamp of Sorrows · {npc:7506} Bloodmage Lynnore · {zone:1419} Blasted Lands
	["On the ride north out of {area:1438} toward the {zone:1435}, stop by {npc:7506} at the camp beside the northern road (leave Chains That Bind for the later {zone:1419} pass)."] = "",

	-- Step 54: Jarquia
	-- {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows · {npc:9916} Jarquia · {item:11723} Goodsteel's Balanced Flameberge
	["Ride north out of {zone:1419} and east to the {zone:1435} coast around 91.2,65.4: kill {npc:9916} (level 46) for {item:11723}."] = "",

	-- Step 55: A Soggy Scroll
	-- {zone:1435} Swamp of Sorrows · {object:2553} A Soggy Scroll
	["Ride west across the {zone:1435} to the bridge at the western border (22.7,48.1): {object:2553} sits under the bridge."] = "",

	-- Step 56: A Soggy Scroll
	-- {quest:624} Cortello's Riddle · {object:2555} Musty Scroll · {zone:1445} Dustwallow Marsh
	["{quest:624}: {object:2555} in {zone:1445}, next guide"] = "",

	-- Step 57: Darkshire
	-- {zone:1430} Deadwind Pass · {area:42} Darkshire · {area:150} Menethil Harbor
	["Ride west through {zone:1430} to {area:42} for the flight to {area:150}."] = "",
	-- {area:42} Darkshire
	["{area:42} flight master"] = "Maître de vol de {area:42}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Carry the {object:149047} south along the rim of the Cauldron and light the four Sentry Braziers, from the south-west round to the south-east."] = "Portez la {object:149047} vers le sud le long du rebord du Chaudron et allumez les quatre Braseros de sentinelle, du sud-ouest jusqu'au sud-est.",
	-- ["Dark Iron dwarves: kill these as you meet them"] = "Nains Sombrefer : tuez-les au passage",
	-- ["Dorius stands by the road beside the {area:247}. Escort him north-east to {area:1959} and keep him alive; when it is over, read the {object:175704} he leaves on the road."] = "Dorius Stonetender se tient au bord de la route, à côté de {area:247}. Escortez-le vers le nord-est jusqu'à la {area:1959} et gardez-le en vie ; une fois terminé, lisez la {object:175704} qu'il laisse sur la route.",
	-- ["For {npc:8256} in {area:1537}, later"] = "Pour {npc:8256} à {area:1537}, plus tard",
	-- ["For {npc:8256} in {zone:1455}, later"] = "Pour {npc:8256} à {zone:1455}, plus tard",
	-- ["From {area:144} ride south into the {zone:1418}, then west past the Horde town of {area:340} (give it room) and up the trail into {zone:1427}. {area:1446} is the scaffolded camp on the north-west rim."] = "Depuis {area:144}, chevauchez vers le sud jusqu'aux {zone:1418}, puis vers l'ouest au-delà de la ville horde de {area:340} (gardez vos distances) et montez la piste jusqu'à la {zone:1427}. Le {area:1446} est le camp échafaudé sur le rebord nord-ouest.",
	-- ["Golems and elementals"] = "Golems et élémentaires",
	-- ["Greater Lava Spiders"] = "Araignées de lave incendiaires",
	-- ["Hearth to {area:2101}"] = "Pierre de foyer vers {area:2101}",
	-- ["Heavy War Golems patrol the floor of the Cauldron below Velarok; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts."] = "Les Golems de guerre lourds patrouillent au fond du Chaudron sous Velarok Lamevent ; les Elémentaires de magma dérivent parmi eux. Golems et élémentaires laissent tomber l'huile, les élémentaires les cœurs.",
	-- ["Heavy War Golems patrol the floor of the Cauldron below {npc:8479}; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts."] = "Les Golems de guerre lourds patrouillent au fond du Chaudron sous {npc:8479} ; les Elémentaires de magma dérivent parmi eux. Golems et élémentaires laissent tomber l'huile, les élémentaires les cœurs.",
	-- ["If you skipped The {item:3985} or Facing Negolash, grind here to level 48.27 to stay on the route's plan."] = "Si vous avez passé {item:3985} ou Face à Negolash, tuez des monstres ici jusqu'au niveau 48.27 pour suivre le plan de l'itinéraire.",
	-- ["If you skipped {quest:3452}, grind here to level 48.98 to stay on the route's plan."] = "Si vous avez passé {quest:3452}, tuez des monstres ici jusqu'au niveau 48.98 pour suivre le plan de l'itinéraire.",
	-- ["If you skipped {quest:7701}, grind here to level 48.66 to stay on the route's plan."] = "Si vous avez passé {quest:7701}, tuez des monstres ici jusqu'au niveau 48.66 pour suivre le plan de l'itinéraire.",
	-- ["Level 48.27"] = "Niveau 48.27",
	-- ["Level 48.66"] = "Niveau 48.66",
	-- ["Level 48.98"] = "Niveau 48.98",
	-- ["Listen to Velarok's story once more."] = "Écoutez encore une fois l'histoire de Velarok.",
	-- ["On the way"] = "En chemin",
	-- ["Ride east across the Cauldron to the {area:247} in the south-east. The prisoner in the wooden outhouse wants 15 {item:4306} and eight dead Dark Iron Geologists from the dig site around it. The outhouse also opens with the key, if you found one.\nThe dwarf stands by the road at the dig site. When it is over, read the {object:175704} he leaves on the road in {area:1959}."] = "Chevauchez vers l'est à travers le Chaudron jusqu'au {area:247}, au sud-est. Le prisonnier des toilettes en bois veut 15 {item:4306} et huit Géologues Sombrefer tués sur le site de fouilles alentour. Les toilettes s'ouvrent aussi avec la clé, si vous en avez trouvé une.\nLe nain se tient près de la route, au site de fouilles. Une fois terminé, lisez {object:175704} qu'il laisse sur la route dans la {area:1959}.",
	-- ["Taskmasters and Slavers drive the slaves all over the Cauldron, and any of them can carry a {item:10551}. The Steamsmiths work at the furnaces in the middle (the {item:18959}), the Lookouts stand on the southern ridges (the Spyglass). Any {object:147516} may drop the {item:11818}: keep it.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee."] = "Les Sous-chefs Sombrefer et les Esclavagistes Sombrefer mènent les esclaves dans tout le Chaudron, et chacun d'eux peut porter une {item:10551}. Les Forge-vapeur Sombrefer travaillent aux fourneaux du centre (la {item:18959}), les Guetteurs Sombrefer se tiennent sur les crêtes sud (la Longue-vue de guetteur). Tout {object:147516} peut laisser tomber la {item:11818} : gardez-la.\nAttention : les Esclavagistes Sombrefer (niveau 45-46) appellent à l'aide les alliés dans un rayon de 15 m quand on les attire, lancent Filet jusqu'à 15 m et utilisent Pourfendre au corps à corps.",
	-- ["The night elf stands alone west of {area:1446}. Hear his story."] = "L'elfe de la nuit Zamael Lunthistle se tient seul à l'ouest du {area:1446}. Écoutez son histoire.",
	-- ["The prisoner's next task, Ledger from {zone:1446}, sends you to the {zone:1435} and {zone:1445}: skip it."] = "La tâche suivante du prisonnier, Grand livre de {zone:1446}, vous envoie au {zone:1435} et au {zone:1445} : passez-la.",
	-- ["The spiders roam the plateaus and lava pools in the south-west of the gorge.\nHeavy War Golems patrol the floor of the Cauldron below Kalaran; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts.\nTaskmasters and Slavers drive the slaves all over the Cauldron, and any of them can carry a {item:10551}. The Steamsmiths work at the furnaces in the middle (the {item:18959}), the Lookouts stand on the southern ridges (the Spyglass). Any {object:147516} may drop the {item:11818}: keep it.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee."] = "Les araignées parcourent les plateaux et les mares de lave au sud-ouest de la gorge.\nDes Golems de guerre lourds patrouillent au fond du Chaudron, sous Kalaran ; des Élémentaires de magma dérivent parmi eux. Golems et élémentaires lâchent l'huile, les élémentaires les cœurs.\nLes Sous-chefs et les Esclavagistes mènent les esclaves dans tout le Chaudron, et n'importe lequel peut porter une {item:10551}. Les Forge-vapeur travaillent aux fourneaux du centre (la {item:18959}), les Guetteurs se tiennent sur les crêtes du sud (la longue-vue). N'importe quel {object:147516} peut lâcher la {item:11818} : gardez-la.\nAttention : les Esclavagistes Sombrefer (niveau 45-46) appellent à l'aide les alliés dans un rayon de 15 m quand vous les attirez, lancent Filet jusqu'à 15 m et utilisent Pourfendre au corps à corps.",
	-- ["The spiders roam the plateaus and lava pools south of {npc:8436}, on the way to Velarok."] = "Les araignées errent sur les plateaux et autour des bassins de lave au sud de {npc:8436}, sur le chemin de Velarok.",
	-- ["The spiders roam the plateaus and lava pools south of {npc:8436}, on the way to {npc:8479}."] = "Les araignées errent sur les plateaux et autour des bassins de lave au sud de {npc:8436}, sur le chemin de {npc:8479}.",
	-- ["To {zone:1455}"] = "Vers {zone:1455}",
	-- ["Velarok Windblade"] = "Velarok Lamevent",
	-- ["Velarok stands on the rim of the Cauldron, south of {area:1446}. Listen to his story."] = "Velarok Lamevent se tient sur le rebord du Chaudron, au sud du {area:1446}. Écoutez son histoire.",
	-- ["With your group, look for Taskmasters on the open ledges first. Last stop, if you still need some: take the lift (the scaffold cars) down into the {area:1443} below, where four more stand."] = "Avec votre groupe, cherchez d'abord les Surveillants sur les corniches dégagées. Dernier arrêt, s'il vous en faut encore : prenez l'ascenseur (les wagonnets de l'échafaudage) jusqu'à {area:1443} en contrebas, où quatre autres se tiennent.",
	-- ["grind on {npc:5839}"] = "tuez en boucle : {npc:5839}",
	-- ["grind on {npc:5844}"] = "tuez en boucle : {npc:5844}",
	-- ["grind on {npc:9318}"] = "tuez en boucle : {npc:9318}",
	-- ["{item:10551} on the way"] = "{item:10551} en chemin",
	-- ["{npc:5844} along the way to {area:1446}"] = "{npc:5844} sur le chemin de {area:1446}",
	-- ["{npc:5846} along the way to {area:1446}"] = "{npc:5846} sur le chemin de {area:1446}",
	-- ["{npc:5858} on the way"] = "{npc:5858} en chemin",
	-- ["{npc:6734}: the last guide hearths you here, so this usually ticks at once"] = "{npc:6734} : le guide précédent vous ramène ici par la pierre de foyer, cette étape se coche donc généralement aussitôt",
	-- ["{npc:8509} and the dragonflight's hoard are beside Velarok, on the rim south of {area:1446}."] = "{npc:8509} et le trésor du Vol draconique se trouvent à côté de Velarok, sur le rebord au sud du {area:1446}.",
	-- ["{npc:9318} along the way to {area:1446}"] = "{npc:9318} sur le chemin de {area:1446}",
	-- ["{npc:9318} on the way"] = "{npc:9318} en chemin",
	-- ["{object:147516} dwarves"] = "Nains {object:147516}",
	-- ["{quest:3453} lies on the ground at Velarok's feet; {quest:3462} stands beside him."] = "{quest:3453} se trouve par terre aux pieds de Velarok ; {quest:3462} se tient à côté de lui.",
	-- ["{zone:1455} flight master"] = "Maître de vol de {zone:1455}",
}
