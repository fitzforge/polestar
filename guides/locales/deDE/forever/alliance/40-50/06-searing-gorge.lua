-- German (deDE): the guide forever/alliance/40-50/06-searing-gorge (forever/alliance/40-50/06-searing-gorge.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "Zum {zone:1455}",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {area:144} Thelsamar
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn for the short gryphon flight to {area:144}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "Gasthaus von {zone:1455}",

	-- Step 2: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Flieg nach {area:144}",

	-- Step 3: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "Hinein nach {zone:1427}",

	-- Step 4: Searing Gorge
	["The Grimesilt outhouse"] = "Das Grimesilt-Nebengebäude",

	-- Step 5: The Grimesilt outhouse
	-- {area:144} Thelsamar · {zone:1418} Badlands · {area:340} Kargath · {zone:1427} Searing Gorge · {area:247} Grimesilt Dig Site · {item:4306} Silk Cloth
	-- plural, as words: Dark Iron Geologists = {npc:5839} Dark Iron Geologist
	["From {area:144} ride south into the {zone:1418}, then west past the Horde town of {area:340} (give it room) and up the trail into {zone:1427}: the {area:247} is just inside, in the south-east. The prisoner in the wooden outhouse wants 15 {item:4306} and eight dead Dark Iron Geologists from the dig site around it. The outhouse also opens with the key, if you found one."] = "Reite von {area:144} nach Süden in das {zone:1418}, dann nach Westen an der Stadt {area:340} der Horde vorbei (halt Abstand) und den Pfad hinauf nach {zone:1427}: Die {area:247} liegt gleich hinter dem Eingang, im Südosten. Der Gefangene im hölzernen Abort will 15 {item:4306} und acht tote Dark Iron Geologists von der Grabungsstätte drumherum. Der Abort lässt sich auch mit dem Schlüssel öffnen, falls du einen gefunden hast.",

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
	["Dorius stands by the road beside the {area:247}. The escort runs north-east to {area:1959}, and the {object:175704} he leaves on the road takes the hand-in."] = "Dorius steht am Weg neben {area:247}. Die Eskorte läuft nordöstlich zu {area:1959}, und der {object:175704}, den er auf dem Weg hinterlässt, übernimmt die Abgabe.",
	-- {npc:8256} Curator Thorius · {zone:1455} Ironforge
	["For {npc:8256} in {zone:1455}, at the end of this guide"] = "Für {npc:8256} in {zone:1455}, am Ende dieses Guides",

	-- Step 9: Thorium Point
	-- {area:1446} Thorium Point
	["Ride west along the north of the Gorge to {area:1446}, the scaffolded camp on the north-west rim."] = "Reite nach Westen entlang des Nordens der Schlucht nach {area:1446}, dem Gerüstlager am nordwestlichen Rand.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "Das Brett {object:179827}",

	-- Step 11: Zamael Lunthistle
	-- {npc:8436} Zamael Lunthistle · {area:1442} Firewatch Ridge · {area:1446} Thorium Point · {npc:8282} Highlord Mastrogonde · {quest:3377} Prayer to Elune
	-- plural, as words: Twilight Fire Guards = {npc:5861} Twilight Fire Guard
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:8436} stands inside the Twilight camp at {area:1442}, west of {area:1446}, among Twilight Fire Guards, Idolaters and Geomancers (level 48-49 elites), with {npc:8282} (level 51, rare elite) beside him: {quest:3377} needs a group of 4. Skip it if you are alone."] = "Das sind Elite-Mobs: Eine Gruppe wird empfohlen, such dir Mitspieler dafür. {npc:8436} steht im Twilight-Lager bei {area:1442}, westlich von {area:1446}, zwischen Twilight-Feuerwachen, Twilight-Götzendienern und Twilight-Geomanten (Elites der Stufe 48-49), mit {npc:8282} (Stufe 51, Rare-Elite) neben sich: {quest:3377} braucht eine Gruppe von 4. Überspring sie, wenn du allein bist.",

	-- Step 14: Prayer to Elune: the page
	-- {quest:3378} Prayer to Elune
	["{quest:3378}: the page"] = "{quest:3378}: das Blatt",
	-- {npc:8436} Zamael Lunthistle · {quest:3378} Prayer to Elune
	["The Twilight elites of {npc:8436}'s camp drop the {quest:3378} page, about one in five: keep the group together here until one drops."] = "Die Twilight-Elite des Lagers von {npc:8436} fallen das {quest:3378}-Blatt, etwa eines von fünf: halte die Gruppe hier zusammen, bis eins abfällt.",

	-- Step 15: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands on the rim of the Cauldron, south of {area:1446}. Listen to his story."] = "{npc:8479} steht am Rand des Kessels, südlich von {area:1446}. Hör dir seine Geschichte an.",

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
	["Dark Iron Taskmasters"] = "DunkelEisen-Aufseher",
	-- {area:1443} Slag Pit
	["Pull Taskmasters (46-47) singly on the open ledges around the Cauldron first; if you still need a few, take the lift (the scaffold cars) down into the {area:1443} below, where four more stand."] = "",

	-- Step 22: Dark Iron Slavers
	-- plural, as words: Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	["Dark Iron Slavers"] = "DunkelEisen-Sklavenhändler",
	["Careful: Slavers (44-45) can net you and call allies within 15 yards. A Taskmaster or Steamsmith may stand beside one: wait for a clean solo pull from the outer edges."] = "",

	-- Step 23: The furnaces and southern ridges
	["The furnaces and southern ridges"] = "Die Schmelzöfen und die südlichen Rücken",
	-- {item:18959} Smithing Tuyere · {item:11818} Grimesilt Outhouse Key
	["The Steamsmiths at the furnaces carry the {item:18959}; the Lookouts on the south-eastern ridge around 52.5,58.4 carry the Spyglass (keep clear of the level 48 elite Dark Iron Sentries by the four sentry towers and any patrolling siege giant). Keep the {item:11818} if a dwarf drops it."] = "",

	-- Step 24: Thorium Plated Daggers
	-- plural, as words: Thorium Plated Daggers = {item:10551} Thorium Plated Dagger
	["Thorium Plated Daggers"] = "Thorium-Belachtete Dolche",
	-- {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith · Thorium Plated Daggers = {item:10551} Thorium Plated Dagger
	["Dark Iron Steamsmiths at the surface furnaces carry Thorium Plated Daggers as well as the {item:18959}. Pull from the outside of the camp."] = "DunkelEisen-Dampfschmiede an den Oberflächenschmelzöfen tragen Thorium-Belachtete Dolche zusätzlich zum {item:18959}. Jage von außen in das Lager.",

	-- Step 26: Searing Lava Spiders
	-- plural, as words: Searing Lava Spiders = {npc:5858} Searing Lava Spider
	["Searing Lava Spiders"] = "Versengende Lavaspinnen",
	-- plural, as words: Searing Lava Spiders = {npc:5858} Searing Lava Spider
	["Ride south-west onto the lava plateaus for the Searing Lava Spiders (47-49). Pull them one at a time, staying along this western stretch away from the Anvilrage elites to the east and Smoldar (rare, 50) to the north-east."] = "",

	-- Step 27: Weathered Etching
	-- {object:441061} Weathered Etching (no name in this language: may be words) · {npc:7506} Bloodmage Lynnore · {area:1438} Nethergarde Keep · {npc:8282} Highlord Mastrogonde · {area:1442} Firewatch Ridge
	-- plural, as words: Twilight Geomancers = {npc:5862} Twilight Geomancer
	["Just west of the lava plateaus, examine the {object:441061} on the western slope: its note hands in to {npc:7506} on the road out of {area:1438} at the end of this guide.\nCareful: Twilight Geomancers (49-50, elite) and {npc:8282} (51, rare elite) hold {area:1442} just north-east of the etching: approach from the lava slope and pull back west if a patrol nears."] = "",

	-- Step 30: Searing Gorge: kill these as you meet them
	-- {zone:1427} Searing Gorge
	["{zone:1427}: kill these as you meet them"] = "{zone:1427}: Töte diese, sobald sie dir begegnen",
	-- {area:1443} Slag Pit · {npc:14621} Overseer Maltorius
	-- plural, as words: Incendosaurs = {npc:9318} Incendosaur
	["{area:1443} opens in the north of the Cauldron. The Secret Plans lie on its upper ledge; Incendosaurs swim in the lava pools further in, so pull them to the edge. Stay clear of {npc:14621} and his elite guards deep inside."] = "{area:1443} öffnet sich im Norden des Kessels. Die Geheimpläne liegen auf ihrem oberen Vorsprung; Incendosaurier schwimmen weiter drinnen in den Lavateichen, also zieh sie an den Rand. Halte dich von {npc:14621} und seinen Elitewachen tief drinnen fern.",
	-- {item:18922} Secret Plans: Fiery Flux
	["{item:18922}; below ground"] = "{item:18922}; unter der Erde",

	-- Step 31: Searing Gorge: kill these as you meet them
	-- {npc:14621} Overseer Maltorius
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:14621} is a level 50 elite: most classes solo it at level 52, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Das sind Elite-Mobs: Eine Gruppe wird empfohlen, such dir Mitspieler dafür. {npc:14621} ist ein Elite der Stufe 50: Die meisten Klassen schaffen ihn allein auf Stufe 52, aber du brauchst vielleicht Hilfe. Überspring ihn, wenn du allein bist: Die Route lässt dich die Erfahrung wieder erfarmen.",

	-- Step 34: The Flame's Casing
	-- {npc:5860} Twilight Dark Shaman
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:5860} (level 50 elite) needs a group of 3. Skip it if you are alone: the route has you grind the XP back."] = "Das sind Elite-Mobs: Eine Gruppe wird empfohlen, such dir Mitspieler dafür. {npc:5860} (Elite der Stufe 50) braucht eine Gruppe von 3. Überspring ihn, wenn du allein bist: Die Route lässt dich die Erfahrung wieder erfarmen.",

	-- Step 36: The Torch of Retribution
	-- {npc:8479} Velarok Windblade
	["Listen to {npc:8479}'s story once more."] = "Hör dir die Geschichte von {npc:8479} noch einmal an.",

	-- Step 37: Velarok Windblade
	-- {quest:3453} The Torch of Retribution · {npc:8479} Velarok Windblade · {quest:3462} Squire Maltrake
	["{quest:3453} lies on the ground at {npc:8479}'s feet; {quest:3462} stands beside him."] = "{quest:3453} liegt zu Füßen von {npc:8479} auf dem Boden; {quest:3462} steht neben ihm.",
	-- {quest:3462} Squire Maltrake · {area:1446} Thorium Point
	["{quest:3462}: hand it in on the way back to {area:1446}"] = "{quest:3462}: Gib sie auf dem Rückweg zur {area:1446} ab",

	-- Step 38: Sentry Braziers
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["Sentry Braziers"] = "Wachkohlenbecken",
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["The four Sentry Braziers sit along the rim of the Cauldron, from the south-west round to the south-east."] = "Die vier Wachkohlenbecken liegen am Rand des Kessels, vom Südwesten herum bis zum Südosten.",

	-- Step 39: Margol's Horn
	-- {quest:3181} The Horn of the Beast
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:3181} needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Das sind Elite-Mobs: Eine Gruppe wird empfohlen, such dir Mitspieler dafür. {quest:3181} braucht eine Gruppe von 2. Überspring sie, wenn du allein bist: Die Route lässt dich die Erfahrung wieder erfarmen.",
	["Below ground"] = "Unter der Erde",

	-- Step 41: Squire Maltrake
	-- {npc:8509} Squire Maltrake · {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8509} and the dragonflight's hoard are beside {npc:8479}, on the rim south of {area:1446}."] = "{npc:8509} und der Hort des Drachenschwarms befinden sich neben {npc:8479}, am Rand südlich von {area:1446}.",
	-- {object:149502} Hoard of the Black Dragonflight · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous · {zone:1428} Burning Steppes
	["The {object:149502} it gives holds a {item:10575}: keep it for {npc:9459} in the {zone:1428}"] = "Der {object:149502}, den sie dir gibt, enthält eine {item:10575}: Behalte sie für {npc:9459} in der {zone:1428}",

	-- Step 43: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Flieg nach {area:1537}",
	-- {area:1446} Thorium Point
	["{area:1446} flight master"] = "Flugmeister von {area:1446}",

	-- Step 44: Hall of Explorers
	-- {npc:8256} Curator Thorius · {quest:3371} Dwarven Justice · {npc:8417} Dying Archaeologist · {area:1443} Slag Pit
	["{npc:8256}: {quest:3371}, for the {npc:8417} in the {area:1443}"] = "",
	-- {npc:9616} Laris Geardawdle · {zone:1448} Felwood
	["{npc:9616}: the oozes are in {zone:1448}, keep it"] = "{npc:9616}: Die Schlammbestien sind im {zone:1448}, behalte sie",

	-- Step 45: Mystic Ward
	-- {zone:1447} Azshara
	["Four rune rubbings in {zone:1447}: keep it"] = "Vier Runenabriebe in {zone:1447}: Behalte sie",

	-- Step 46: Mystic Ward: Azshara class errands
	-- {object:32362} Mystic Ward (no name in this language: may be words) · {zone:1447} Azshara
	["{object:32362}: {zone:1447} class errands"] = "",
	-- {npc:11406} High Priest Rohan · {zone:1447} Azshara
	["{npc:11406}: for Ogtinc in {zone:1447}, keep it"] = "{npc:11406}: für Ogtinc in {zone:1447}, behalte es",
	-- {npc:7312} Dink · {npc:8395} Sanath Lim-yo · {zone:1447} Azshara
	["{npc:7312}, the mage trainer: for {npc:8395} in {zone:1447}, keep it"] = "{npc:7312}, der Magierlehrer: für {npc:8395} in {zone:1447}, behalte es",

	-- Step 47: Class trainer
	["Class trainer"] = "Klassenlehrer",

	-- Step 48: Xiggs Fuselighter
	-- {object:32359} Military Ward (no name in this language: may be words)
	["Xiggs waits in the {object:32359}."] = "Xiggs wartet im {object:32359}.",

	-- Step 49: Fly to Thorium Point
	-- {area:1446} Thorium Point
	["Fly to {area:1446}"] = "",
	-- {area:1446} Thorium Point · {npc:8417} Dying Archaeologist · {area:1443} Slag Pit · {area:1438} Nethergarde Keep
	["Fly back to {area:1446} for the quick hand-in to the {npc:8417} in the {area:1443} before heading south to {area:1438}."] = "",
	-- {zone:1455} Ironforge
	-- was: ["{zone:1455} flight master"] = "Flugmeister von {zone:1455}"
	["{zone:1455} flight master"] = "",

	-- Step 50: Dying Archaeologist
	-- {area:1443} Slag Pit · {npc:8417} Dying Archaeologist
	["Drop into the northern {area:1443} entrance and speak with the {npc:8417} at 41.0,25.7 (skip his group follow-up Release Them)."] = "",
	-- {npc:8417} Dying Archaeologist
	["{npc:8417}, below ground"] = "",

	-- Step 51: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "Flieg nach {area:1438}",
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
	["{area:42} flight master"] = "Flugmeister von {area:42}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Careful: Slavers can net you and call allies within 15 yards. A Taskmaster or Steamsmith may be standing beside one. Wait for a clear pull or leave the pack; don't descend into the Cauldron for this bounty."] = "Vorsicht: Sklavenhändler können dich abfangen und innerhalb von 15 Yards Verbündete rufen. Ein Aufseher oder Dampfschmied steht oft neben einem. Warte auf einen sicheren Zugang oder verlasse das Rudel; fahr nicht in den Kaldern für diesen Preis herunter.",
	-- ["Carry the {object:149047} south along the rim of the Cauldron and light the four Sentry Braziers, from the south-west round to the south-east."] = "Trag die {object:149047} am Rand des Kessels entlang nach Süden und entzünde die vier Wachkohlenbecken, vom Südwesten herum bis zum Südosten.",
	-- ["Culling the Competition"] = "Konkurrenz ausmerzen",
	-- ["Dark Iron dwarves: kill these as you meet them"] = "Dunkeleisenzwerge: Töte diese, sobald sie dir begegnen",
	-- ["Dorius stands by the road beside the {area:247}. Escort him north-east to {area:1959} and keep him alive; when it is over, read the {object:175704} he leaves on the road."] = "Dorius steht an der Straße neben der {area:247}. Eskortiere ihn nach Nordosten nach {area:1959} und halte ihn am Leben; wenn es vorbei ist, lies den {object:175704}, den er auf der Straße zurücklässt.",
	-- ["For {npc:8256} in {area:1537}, later"] = "Für {npc:8256} in {area:1537}, später",
	-- ["From {area:144} ride south into the {zone:1418}, then west past the Horde town of {area:340} (give it room) and up the trail into {zone:1427}. {area:1446} is the scaffolded camp on the north-west rim."] = "Reite von {area:144} nach Süden ins {zone:1418}, dann nach Westen an der Hordestadt {area:340} vorbei (halte Abstand) und den Pfad hinauf in die {zone:1427}. Die {area:1446} ist das eingerüstete Lager am Nordwestrand.",
	-- ["Golems and elementals"] = "Golems und Elementare",
	-- ["Greater Lava Spiders"] = "Versengende Lavaspinnen",
	-- ["Heavy War Golems patrol the floor of the Cauldron below Kalaran; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts."] = "Schwere Kriegsgolems patrouillieren unterhalb von Kalaran über den Boden des Kessels; Magmaelementare treiben zwischen ihnen. Golems und Elementare droppen das Öl, Elementare die Herzen.",
	-- ["Heavy War Golems patrol the floor of the Cauldron below Velarok; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts."] = "Heavy War Golems patrouillieren auf dem Boden des Kessels unterhalb von Velarok; Magma Elementals treiben zwischen ihnen umher. Golems und Elementare lassen das Öl fallen, Elementare die Herzen.",
	-- ["Heavy War Golems patrol the floor of the Cauldron below {npc:8479}; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts."] = "Schwere Kriegsgolems patrouillieren unterhalb von {npc:8479} über den Boden des Kessels; Magmaelementare treiben zwischen ihnen. Golems und Elementare droppen das Öl, Elementare die Herzen.",
	-- ["If you skipped The {item:3985} or Facing Negolash, grind here to level 48.27 to stay on the route's plan."] = "Falls du {item:3985} oder Facing Negolash übersprungen hast, grinde hier bis Stufe 48,27, um im Plan der Route zu bleiben.",
	-- ["If you skipped {quest:3452}, grind here to level 48.98 to stay on the route's plan."] = "Falls du {quest:3452} übersprungen hast, grinde hier bis Stufe 48,98, um im Plan der Route zu bleiben.",
	-- ["If you skipped {quest:7701}, grind here to level 48.66 to stay on the route's plan."] = "Falls du {quest:7701} übersprungen hast, grinde hier bis Stufe 48,66, um im Plan der Route zu bleiben.",
	-- ["Kalaran stands on the rim of the Cauldron, south of {area:1446}. Listen to his story."] = "Kalaran steht am Rand des Kessels, südlich der {area:1446}. Hör dir seine Geschichte an.",
	-- ["Level 48.27"] = "Stufe 48,27",
	-- ["Level 48.66"] = "Stufe 48,66",
	-- ["Level 48.98"] = "Stufe 48,98",
	-- ["Listen to Velarok's story once more."] = "Hör dir die Geschichte von Velarok noch einmal an.",
	-- ["Ride east across the Cauldron to the {area:247} in the south-east. The prisoner in the wooden outhouse wants 15 {item:4306} and eight dead Dark Iron Geologists from the dig site around it. The outhouse also opens with the key, if you found one."] = "Reite nach Osten über den Kessel zur {area:247} im Südosten. Der Gefangene im hölzernen Abort will 15 {item:4306} und acht tote Geologen der Dunkeleisenzwerge von der Grabungsstätte drumherum. Der Abort lässt sich auch mit dem Schlüssel öffnen, falls du einen gefunden hast.",
	-- ["Still under level 48.66 after the {area:1443} (a solo player usually is; a group's Culling the Competition or {quest:7701} covers it)? Top up on the Incendosaurs (47) in the {area:1443}'s lava pools, pulled to the edge.\nCareful: {npc:14621} (50, elite) and his elite guards hold the {area:1443}'s depths: keep to the pools near the entrance and don't follow the tunnels in."] = "Noch unter Stufe 48.66 nach dem {area:1443} (bei einem Solospieler ist das üblich; Culling the Competition einer Gruppe oder {quest:7701} deckt es ab)? Toppe dich bei den Incendosauriern (47) in den Lavabecken des {area:1443} auf, an den Rand gezogen.\nVorsicht: {npc:14621} (50, Elite) und seine Elite-Wachen halten die Tiefen des {area:1443}: bleib bei den Becken nahe dem Eingang und folge den Tunneln nicht hinein.",
	-- ["Still under level 48.98 (a solo player usually is; a group's {quest:3452} covers it)? Top up on the Searing Lava Spiders (47-48) of the western plateaus, away from the {object:147516} camps.\nCareful: Magma Elementals (46-48) drift among the spiders: pull one at a time. Keep south of the Twilight camp at {area:1442}, whose cultists are elites."] = "Noch unter Stufe 48.98 (als Solospieler ist man das üblicherweise; eine Gruppe mit {quest:3452} deckt das ab)? Hole dir den Rest bei den Großen Lavaspinnen (47-48) der westlichen Hochebenen, weg von den Lagern bei {object:147516}.\nVorsicht: Magmaelementare (46-48) treiben unter den Spinnen umher: Ziehe sie einzeln. Bleibe südlich des Dämmerungslagers bei {area:1442}, dessen Kultisten Elites sind.",
	-- ["Take the bounty from the board only if you want to hunt the linked dwarf packs with a group."] = "Nimm den Preis vom Brett nur, wenn du die verknüpften Zwerg-Wacht mit einer Gruppe jagen willst.",
	-- ["Taskmasters and Slavers drive the slaves all over the Cauldron, and any of them can carry a {item:10551}. The Steamsmiths work at the furnaces in the middle (the {item:18959}), the Lookouts stand on the southern ridges (the Spyglass). Any {object:147516} may drop the {item:11818}: keep it."] = "Zuchtmeister und Sklavenhändler treiben die Sklaven überall im Kessel an, und jeder von ihnen kann einen {item:10551} tragen. Die Dampfschmiede arbeiten an den Schmelzöfen in der Mitte (die {item:18959}), die Ausgucke stehen auf den südlichen Graten (das Handfernrohr). Jeder {object:147516}-Zwerg kann den {item:11818} droppen: Behalte ihn.",
	-- ["Taskmasters and Slavers drive the slaves all over the Cauldron, and any of them can carry a {item:10551}. The Steamsmiths work at the furnaces in the middle (the {item:18959}), the Lookouts stand on the southern ridges (the Spyglass). Any {object:147516} may drop the {item:11818}: keep it.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee."] = "Taskmasters und Slavers treiben die Sklaven überall im Kessel an, und jeder von ihnen kann einen {item:10551} tragen. Die Steamsmiths arbeiten an den Öfen in der Mitte (der {item:18959}), die Lookouts stehen auf den südlichen Graten (das Spyglass). Jeder {object:147516} kann den {item:11818} fallen lassen: Behalte ihn.\nVorsicht: Dark Iron Slavers (Stufe 45-46) rufen beim Ziehen Verbündete im Umkreis von 15 Metern zu Hilfe, wirken Netz aus bis zu 15 Metern und benutzen im Nahkampf Wunden.",
	-- ["The Steamsmiths at the furnaces carry the {item:18959}; the Lookouts on the southern ridges carry the Spyglass. Keep the {item:11818} if a dwarf drops it."] = "Die Dampfsiedler am Schmelzturm tragen das {item:18959}; die Wächter an den südlichen Hängen das Spähers. Lass das {item:11818} stehen, falls ein Zwerge es ablegt.",
	-- ["The dwarf stands by the road at the dig site. Follow him north along the road and fight off the {object:147516} ambushes. When it is over, read the {object:175704} he leaves on the road in {area:1959}."] = "Der Zwerg steht an der Straße bei der Grabungsstätte. Folge ihm auf der Straße nach Norden und wehr die Hinterhalte der {object:147516}-Zwerge ab. Wenn es vorbei ist, lies den {object:175704}, den er im {area:1959} auf der Straße zurücklässt.",
	-- ["The night elf stands alone west of {area:1446}. Hear his story."] = "Der Nachtelf steht allein westlich der {area:1446}. Hör dir seine Geschichte an.",
	-- ["The prisoner's next task, Ledger from {zone:1446}, sends you to the {zone:1435} and {zone:1445}: skip it."] = "Die nächste Aufgabe des Gefangenen, Geschäftsbuch aus {zone:1446}, schickt dich in die {zone:1435} und in die {zone:1445}: Überspring sie.",
	-- ["The spiders roam the plateaus and lava pools in the south-west of the gorge."] = "Die Spinnen streifen über die Plateaus und Lavateiche im Südwesten der Schlucht.",
	-- ["The spiders roam the plateaus and lava pools south of {npc:8436}, on the way to Velarok."] = "Die Spinnen streifen über die Plateaus und Lavatümpel südlich von {npc:8436}, auf dem Weg zu Velarok.",
	-- ["The spiders roam the plateaus and lava pools south of {npc:8436}, on the way to {npc:8479}."] = "Die Spinnen streifen über die Plateaus und Lavatümpel südlich von {npc:8436}, auf dem Weg zu {npc:8479}.",
	-- ["To {zone:1455}"] = "Zum {zone:1455}",
	-- ["Velarok Windblade"] = "Velarok Windblade",
	-- ["Velarok stands on the rim of the Cauldron, south of {area:1446}. Listen to his story."] = "Velarok steht am Rand des Kessels, südlich von {area:1446}. Hör dir seine Geschichte an.",
	-- ["With your group, look for Taskmasters on the open ledges first. Last stop, if you still need some: take the lift (the scaffold cars) down into the {area:1443} below, where four more stand."] = "Mit deiner Gruppe suche zuerst die Aufseher an den offenen Scheiteln. Letzter Stop, falls du noch einige brauchst: nimm den Lifter (die Gerüst-Wagen) hinab in die {area:1443} darunter, wo noch vier weitere stehen.",
	-- ["grind on {npc:5839}"] = "Grinde an {npc:5839}",
	-- ["grind on {npc:5844}"] = "Grinde an {npc:5844}",
	-- ["grind on {npc:5858}"] = "Ertüchtigung auf {npc:5858}",
	-- ["grind on {npc:9318}"] = "Grinde an {npc:9318}",
	-- ["{npc:6734}: the last guide hearths you here, so this usually ticks at once"] = "{npc:6734}: Der letzte Guide bringt dich per Ruhestein hierher, daher ist das meist sofort abgehakt",
	-- ["{npc:8509} and the dragonflight's hoard are beside Velarok, on the rim south of {area:1446}."] = "{npc:8509} und der Hort des Drachenschwarms befinden sich neben Velarok, am Rand südlich der {area:1446}.",
	-- ["{object:147516} dwarves"] = "{object:147516}-Zwerge",
	-- ["{quest:3453} lies on the ground at Velarok's feet; {quest:3462} stands beside him."] = "{quest:3453} liegt zu Füßen von Velarok auf dem Boden; {quest:3462} steht neben ihm.",
	-- ["{zone:1455} flight master"] = "Flugmeister von {zone:1455}",
}
