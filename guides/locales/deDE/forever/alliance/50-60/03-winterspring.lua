-- German (deDE): the guide forever/alliance/50-60/03-winterspring (forever/alliance/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:2255} Everlook · {zone:1448} Felwood · {zone:1452} Winterspring
	["{area:2255} first, then Un'Goro, then {zone:1448} and {zone:1452} again."] = "Zuerst {area:2255}, dann Un'Goro, danach wieder {zone:1448} und {zone:1452}.",

	-- Step 1: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "Flieg nach {area:2255}",

	-- Step 2: Everlook
	-- {area:2255} Everlook · {npc:11754} Meggi Peppinrocker
	["The flight lands in {area:2255}: {npc:11754} and Umi stand around the town before you ride west."] = "Der Flug landet in {area:2255}: {npc:11754} und Umi stehen um die Stadt herum, ehe du nach Westen reitest.",
	-- {npc:11754} Meggi Peppinrocker · {npc:9298} Donova Snowden · {area:2255} Everlook
	["{npc:11754}, for {npc:9298}: walks around {area:2255}, look inside the circle on the map"] = "{npc:11754}, für {npc:9298}: wandert um {area:2255} herum, schau im Kreis auf der Landkarte",
	-- {npc:10305} Umi Rumplesnicker
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{npc:10305}: the Rogue Ice Thistles on the road west carry the furs"] = "{npc:10305}: die bösen Eiszapfen auf dem westlichen Weg tragen die Pelze",

	-- Step 3: The road west: feathers
	["The road west: feathers"] = "",
	-- {npc:9298} Donova Snowden
	-- plural, as words: Moontouched Feathers = {item:12383} Moontouched Feather · Ragged Owlbeasts = {npc:7450} Ragged Owlbeast · Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride. Leave the Rogue Ice Thistles and Fledgling Chillwinds for the return pass at 54+."] = "",

	-- Step 4: Donova Snowden
	-- {npc:9298} Donova Snowden
	["{npc:9298} camps beside the hot springs at the western end of the road."] = "{npc:9298} herrscht bei den heißen Quellen am westlichen Ende der Straße.",
	-- {item:11243} Videre Elixir
	["With the {item:11243} from Gregan"] = "Mit dem {item:11243} von Gregan",

	-- Step 5: Donova Snowden
	-- {quest:5082} Threat of the Winterfall · {area:1769} Timbermaw Hold · {area:1998} Talonbranch Glade · {area:392} Ratchet
	["Take {quest:5082} now and clear the Winterfall camp on the return pass at 54+; head through {area:1769} to {area:1998} for {area:392} and Un'Goro first."] = "",
	["Worked on the return pass at 54+: keep it"] = "",
	-- {npc:9299} Gaeriyan · {area:976} Gadgetzan
	["{npc:9299}, at the graveyard just east of {area:976}, later in this guide"] = "{npc:9299} im Friedhof direkt östlich von {area:976}, später in diesem Guide",

	-- Step 6: Felwood
	-- {area:1769} Timbermaw Hold · {npc:9298} Donova Snowden · {zone:1448} Felwood · {area:1998} Talonbranch Glade
	-- was: ["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448}."] = "Durch den tunnel von {area:1769}, gerade nördlich von {npc:9298}, nach {zone:1448}."
	["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448} and south to {area:1998}."] = "",
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["{area:1769}, {zone:1448} side"] = "{area:1769}, {zone:1448}-Seite",

	-- Step 7: Talonbranch Glade
	-- {area:1998} Talonbranch Glade
	-- was: ["Ride south from the cave to {area:1998}, the night elves' camp on the road."] = "Reite nach Süden aus dem Loch zu {area:1998}, das Lager der Nachtfälzer auf der Straße."
	["Ride south to {area:1998}, the night elves' camp on the road."] = "",

	-- Step 8: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "Flieg nach {area:392}",

	-- Step 9: Fly to Theramore
	["Fly to Theramore"] = "Flieg nach Theramore",

	-- Step 10: The Barrens
	-- {zone:1413} The Barrens · {area:392} Ratchet
	["From Theramore, ride west into the {zone:1413} and north up the coast to {area:392}."] = "Reite von Theramore nach Westen in {zone:1413} und die Küste nach Norden hinauf bis {area:392}.",

	-- Step 11: Ratchet
	-- {npc:8496} Liv Rizzlefix
	["{npc:8496}: the ash is in Un'Goro; inside"] = "{npc:8496}: das Asche ist in Un'Goro; innen",

	-- Step 12: The Stone Circle
	-- {quest:3444} The Stone Circle
	["{quest:3444} stands on the hill just south-west of the flight master."] = "{quest:3444} steht auf dem Hügel direkt südwestlich des Flugmeisters.",

	-- Step 13: Islen Waterseer
	-- {npc:5901} Islen Waterseer
	["{npc:5901} stands on the coast south-east of town."] = "{npc:5901} steht am Meer, südöstlich der Stadt.",
	-- {zone:1448} Felwood
	["For Greta in {zone:1448}, later in this guide: keep it"] = "Für Greta in {zone:1448}, später in diesem Guide: behalte es",

	-- Step 14: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Flieg nach {area:976}",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Flugmeister in {area:392}",

	-- Step 15: Gadgetzan
	-- {area:976} Gadgetzan · {npc:9623} A-Me 01 · {quest:4243} Chasing A-Me 01 · {item:10561} Mithril Casing · {skill:202} Engineering
	["{area:976}'s Auction House is the last one before Un'Goro. There, {npc:9623} ({quest:4243}) asks for a {item:10561}, an {skill:202} item, before her escort: buy one here if you want that chain."] = "Der Auktionshaus von {area:976} ist das letzte davor in Un'Goro. Dort bittet {npc:9623} ({quest:4243}) um ein {item:10561}, ein {skill:202}-Item, bevor sie ihren Begleiter besucht: kaufe hier eins, falls du diese Kette meinst.",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, drinnen",
	-- {npc:7876} Tran'rek
	["{npc:7876}, north side of town: the tar is in Un'Goro"] = "{npc:7876}, nördliche Seite der Stadt: das Harz ist in Un'Goro",

	-- Step 16: Gaeriyan
	-- {npc:9299} Gaeriyan · {item:11243} Videre Elixir
	["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299} ist ein Geist auf dem Friedhof direkt östlich der Stadt: Trink dort ein {item:11243}, das dich tötet, lass deinen Geist frei und sprich als Geist mit ihm. Lauf dann zurück zu deinem Körper, um wiederbelebt zu werden: Der Grabstein steht in der Nähe.",
	-- {npc:8737} Linken · {area:541} Marshal's Refuge
	["{npc:8737} in {area:541}, Un'Goro: keep it"] = "{npc:8737} in {area:541}, Un'Goro: behalte es",

	-- Step 17: Broken Pillar
	-- {npc:7771} Marvon Rivetseeker · {area:1938} Broken Pillar
	["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "Reite nach Südwesten zum Lager von {npc:7771} bei {area:1938}.",
	-- {npc:7771} Marvon Rivetseeker · {area:1417} Sunken Temple
	["{npc:7771}'s next task, Into the Depths, is inside the {area:1417}: skip it."] = "{npc:7771}'s nächste Aufgabe, Into the Depths, ist in {area:1417}: überspringe es.",

	-- Step 19: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "Flieg nach {area:541}",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "Flugmeister von {area:976}",

	-- Step 20: Marshal's Refuge
	-- {area:976} Gadgetzan · {area:541} Marshal's Refuge · {npc:9997} Spraggle Frock · {npc:9999} Ringo · {npc:9117} J.D. Collie · {npc:9618} Karna Remtravel
	-- was: ["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him; {npc:9618} stands just outside, on the way out east."] = "Fliege von {area:976} zu {area:541}. {npc:9997}'s Freund {npc:9999} ist verschwunden; {npc:8737} steht am Eingang des Refuges, mit {npc:9117} im Höhlenhintergrund; {npc:9618} steht gerade draußen, auf dem Weg nach Osten."
	["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:9117} waits in the cave at the back of the refuge; {npc:9618} stands just outside, on the way out east."] = "",
	-- {npc:9997} Spraggle Frock
	["The wooden sign beside {npc:9997}"] = "Das Holzschild neben {npc:9997}",

	-- Step 21: J.D. Collie: Northern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon"] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground: catch-up if not done on the first Un'Goro visit"] = "",

	-- Step 22: Linken
	-- {npc:8737} Linken · {npc:9117} J.D. Collie
	["{npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, unter der Erde",
	-- {npc:9116} Eridan Bluewind · {zone:1448} Felwood
	["For {npc:9116} in {zone:1448}, later in this guide: keep it"] = "Für {npc:9116} in {zone:1448}, später in diesem Guide: behalte es",

	-- Step 23: Pterrordax
	-- {npc:9166} Pterrordax · {npc:9997} Spraggle Frock · {npc:6584} King Mosh
	-- was: ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "Der Pylon steht am Hang östlich des Refugiums. {npc:9166} kreisen die Hänge darum: sie zählen für {npc:9997}.\nVorsicht: {npc:6584} (60), ein seltener Devilsaur, streift im Westen des Kraters um 27,46 umher: wenn du ihm begegnest, reite weg."
	["{npc:9166} circle the slopes east of the refuge: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "",

	-- Step 24: Northern Pylon
	["Northern Pylon"] = "Nördlicher Kristallpylon",
	["The pylon stands on the slope east of the refuge."] = "Der Pylon steht am Hang östlich der Zuflucht.",

	-- Step 25: A-Me 01
	-- {area:1943} Ironstone Plateau
	["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "Reite nach Osten zum {area:1943}, wo der Roboter zwischen den Gorillas steht. Bleib dort aus der tiefen Höhle fern.",
	["Below ground"] = "Unter der Erde",

	-- Step 26: A-Me 01, with a Mithril Casing
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing
	["{npc:9623}, with a {item:10561}"] = "",
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing · {npc:9618} Karna Remtravel · {area:541} Marshal's Refuge
	["{npc:9623} takes your {item:10561}, then asks you to see her back to {npc:9618} at {area:541}."] = "",

	-- Step 27: Escort A-Me 01
	-- {npc:9623} A-Me 01
	["Escort {npc:9623}"] = "",
	-- {npc:9623} A-Me 01 · {area:541} Marshal's Refuge
	["Stay with {npc:9623} on the walk down to {area:541}: the plateau's gorillas and the crater's beasts go for her on the way."] = "",

	-- Step 28: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau
	["{area:1943}: kill these as you meet them"] = "{area:1943}: Töte diese, wenn du ihnen begegnest",
	-- {area:1943} Ironstone Plateau · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "Die Gorillas leben auf dem {area:1943}, gleich östlich des Pylons: Sammle die Felle für {npc:9619} jetzt, solange du hier oben bist. Halte dich von der tiefsten Höhle fern: {npc:9622} ist Stufe 55.\nVorsicht: Un'Goro-Gorillas (Stufe 50-51) rufen Verbündete im Umkreis von 20 Metern zu Hilfe, sobald sie auf 25 % Gesundheit fallen. In der Gegend gibt es eine Höhle voller Affen, und Kämpfe dort ziehen viele zusätzliche Gegner an.",
	-- {item:11478} Un'Goro Gorilla Pelt
	["{item:11478}; below ground"] = "{item:11478}; unterirdisch",
	-- {item:11479} Un'Goro Stomper Pelt
	["{item:11479}; below ground"] = "{item:11479}; unterirdisch",
	-- {item:11480} Un'Goro Thunderer Pelt
	["{item:11480}; below ground"] = "{item:11480}; unterirdisch",

	-- Step 30: J.D. Collie: Eastern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon"] = "",

	-- Step 31: Lakkari Tar Pits: kill these as you meet them
	-- {area:538} Lakkari Tar Pits
	["{area:538}: kill these as you meet them"] = "{area:538}: Töte sie, wenn du ihnen begegnest",
	-- {area:538} Lakkari Tar Pits
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Tar Lords = {npc:6519} Tar Lord
	["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "Die Teerbestien und Teerlords suhlen sich in den {area:538}, südlich der Zuflucht auf dem Weg hinab in den Krater.",

	-- Step 32: The crater
	["The crater"] = "Der Krater",
	-- {area:538} Lakkari Tar Pits · {area:537} Fire Plume Ridge · {area:540} Slithering Scar · {item:11018} Un'Goro Soil
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Gorishi Workers = {npc:6552} Gorishi Worker
	["Tar Beasts wallow in the {area:538}; the fire elementals of {area:537} in the middle carry the ash; the Gorishi wasps of the {area:540} in the south carry the gland. Every creature in the crater can drop {item:11018}.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "Teerbestien suhlen sich im {area:538}; die Feuerelementare von {area:537} in der Mitte tragen die Asche; die Gorishi-Wespen des {area:540} im Süden tragen die Drüse. Jede Kreatur im Krater kann {item:11018} fallen lassen.\nVorsicht: Arbeiter der Gorishi, die unter 45 % Gesundheit fallen, rufen mit 50 % Wahrscheinlichkeit Verbündete in 25 yd Umkreis zu Hilfe.",

	-- Step 33: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder · {quest:4292} The Bait for Lar'korwi · {zone:1451} Silithus
	["{npc:9619} camps at the foot of the ramp into the crater. Hold {quest:4292} (level 56) for the {zone:1451} guide's Un'Goro stop at 58+."] = "",
	-- {quest:4291} The Scent of Lar'korwi
	["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}, falls du sie noch vom ersten Besuch hast",
	["Worked on 06-silithus at 58+: keep it"] = "",
	-- {area:1943} Ironstone Plateau
	["The pelts come from the gorillas on {area:1943}"] = "Die Felle stammen von den Gorillas auf {area:1943}",
	-- {quest:87494} Microcrystal Contamination
	["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}, falls ein Ravasaurus seit dem ersten Besuch die Schuppe fallen gelassen hat",

	-- Step 34: Damaged Blue Crystal
	-- {item:280417} Damaged Blue Crystal · {npc:9619} Torwa Pathfinder
	["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "Der {item:280417} liegt ein kurzes Stück westlich von {npc:9619}s Lager.",

	-- Step 37: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau · {area:541} Marshal's Refuge · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, east of {area:541}. Keep their pelts for {npc:9619}. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "Die Gorillas leben auf {area:1943}, östlich von {area:541}. Behalte ihre Felle für {npc:9619}. Halte dich aus der tiefsten Höhle fern: {npc:9622} ist Stufe 55.\nVorsicht: Un'Goro-Gorillas (Stufe 50-51) rufen Verbündete in 20 yd Umkreis zu Hilfe, sobald sie auf 25 % Gesundheit fallen. In der Gegend gibt es eine Höhle voller Affen, und ein Kampf dort bringt viele Adds.",

	-- Step 38: Torwa Pathfinder
	-- {quest:4301} The Mighty U'cha · {zone:1451} Silithus
	["Hold {quest:4301} (level 55) for the {zone:1451} guide's Un'Goro stop at 59+."] = "",
	["Worked on 06-silithus at 59+: keep it"] = "",

	-- Step 39: The abandoned camp
	["The abandoned camp"] = "",
	-- {item:11113} Crate of Foodstuffs
	["The expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "",

	-- Step 40: Eastern Pylon
	["Eastern Pylon"] = "Östlicher Kristallpylon",
	["The pylon stands on the eastern cliffs above the eastern jungle."] = "",

	-- Step 41: The Marshlands: kill these as you meet them
	-- {area:1942} The Marshlands
	["{area:1942}: kill these as you meet them"] = "{area:1942}: Töte sie, wenn du ihnen begegnest",

	-- Step 42: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {zone:1457} Darnassus
	["Gather twenty {quest:3764} from dirt piles and creatures around the crater for Jenal in {zone:1457} (handed in on the next guide)."] = "",
	-- {quest:3764} Un'Goro Soil · {zone:1457} Darnassus
	["{quest:3764}, 20 for Jenal in {zone:1457}"] = "",

	-- Step 43: The Gorishi hive
	["The Gorishi hive"] = "Der Schwarm der Gorishi",
	["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "Nach Westen am Südrand des Kraters entlang: Der Gorishi-Bau füllt ihn. Benutze die Schabphiole an einer Brutstätte, einer Kammer mit hängenden Larven.",

	-- Step 44: Bones and equipment
	["Bones and equipment"] = "Knochen und Ausrüstung",
	-- {item:11112} Research Equipment
	-- plural, as words: Dinosaur Bones = {item:11114} Dinosaur Bone
	["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle.\nCareful: Gruff (57), a rare devilsaur, prowls the south around 38,75: if you meet him, ride away."] = "Nach Westen durch den Süden des Kraters: Dinosaurierknochen liegen im Südwesten auf dem Boden, zwischen den Stegodonten: die sind Elite, sammle die Knochen um sie herum auf und nimm den Rest von den Diemetradonen. Der {item:11112} der Expedition liegt im Südwesten des Dschungels.\nVorsicht: Gruff (57), ein seltener Teufelssaurier, pirscht im Süden um 38,75 herum: wenn du ihm begegnest, reite weg.",

	-- Step 45: Western Pylon
	["Western Pylon"] = "Westlicher Kristallpylon",
	["The pylon stands on the western cliffs."] = "Der Pylon steht auf den westlichen Klippen.",

	-- Step 46: Krakle
	-- {area:543} Golakka Hot Springs · {npc:10302} Krakle
	["North-east from the pylon to {area:543}: {npc:10302} the goblin sits by the water."] = "Nordostlich vom Pyramide zu {area:543}: {npc:10302} die Goblin sitzt am Wasser.",

	-- Step 47: Krakle's Thermometer
	-- {area:537} Fire Plume Ridge
	["The lava vents are near the top of {area:537}, to the east."] = "Die Lavaschlote liegen nahe dem Gipfel von {area:537}, im Osten.",

	-- Step 48: Krakle
	-- {npc:10302} Krakle
	["Back west to {npc:10302} at the hot springs."] = "Nach Westen zurück zu {npc:10302} am heißen Quellen.",
	-- {npc:9298} Donova Snowden · {zone:1452} Winterspring
	["Ends with {npc:9298} in {zone:1452}, later in this guide: keep it"] = "Endet mit {npc:9298} in {zone:1452}, später in diesem Guide: behalte es",

	-- Step 49: Ringo
	-- {npc:9999} Ringo · {area:537} Fire Plume Ridge
	["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999} sitzt am Südosthang des {area:537}, in der Mitte des Kraters.",

	-- Step 50: Escort Ringo
	-- {npc:9999} Ringo
	["Escort {npc:9999}"] = "Eskortiere {npc:9999}",
	-- {npc:9999} Ringo · {area:541} Marshal's Refuge · {item:11804} Spraggle's Canteen
	["{npc:9999} faints along the way to {area:541}, and {item:11804} wakes him."] = "{npc:9999} wird auf dem Weg nach {area:541} ohnmächtig, und {item:11804} weckt ihn wieder.",

	-- Step 51: J.D. Collie: Northern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon hand-in"] = "",

	-- Step 52: J.D. Collie: Eastern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon hand-in"] = "",

	-- Step 54: Fly to Gadgetzan
	-- {area:541} Marshal's Refuge
	["{area:541} flight master"] = "Flugmeister in {area:541}",

	-- Step 55: Gadgetzan
	-- {npc:10041} Gorishi Hive Queen · {area:540} Slithering Scar
	["Pestlezugg's next task, Pawn Captures Queen, sends you back to the {npc:10041} in the {area:540}: skip it."] = "Pestlezugg's nächste Aufgabe, Bauer schlägt Dame, sendet dich zurück zu {npc:10041} in {area:540}: überspringe es.",

	-- Step 57: Liv Rizzlefix
	-- {npc:8496} Liv Rizzlefix
	["{npc:8496}, inside"] = "{npc:8496}, drinnen",

	-- Step 58: Fly to Talrendis Point
	-- {area:3137} Talrendis Point
	["Fly to {area:3137}"] = "Flieg nach {area:3137}",
	-- {area:3137} Talrendis Point · {zone:1447} Azshara · {zone:1448} Felwood · {area:1225} Ursolan
	["Fly north to {area:3137} in {zone:1447} (on the same flight line to {zone:1448}) to clear northern {zone:1447}'s level 53-54 {area:1225} and Legashi quests at level before riding west into {zone:1448}."] = "",

	-- Step 59: Ekkal: Report to Rageroar
	-- {area:3137} Talrendis Point · {npc:235903} Ekkal · {quest:86752} Report to Rageroar
	["Ride north-east up the road from {area:3137}: stop by {npc:235903} to pick up {quest:86752}."] = "",

	-- Step 60: Ursolan
	-- {area:1225} Ursolan · {quest:86799} Encroaching Corruption · {npc:235909} Furze · {npc:235906} Elder Bramblesnap
	["Ride north-east up the road to the furbolg camp at {area:1225}: take {quest:86799} from {npc:235909} and speak with {npc:235906} just north-west of him."] = "",
	-- {npc:235906} Elder Bramblesnap · {object:506307} Legashi Cauldron (no name in this language: may be words)
	["{npc:235906}: {object:506307} to the east"] = "",

	-- Step 61: Gatekeeper Rageroar
	-- {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["{npc:236573}, beside {npc:235906}"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["{npc:236573}: {npc:236770} at {area:16234}"] = "",

	-- Step 62: Legashi Encampment
	-- {object:506307} Legashi Cauldron (no name in this language: may be words) · {item:235470} Satyrweed · {item:235471} Fel Mote · {npc:250023} Blackmaw Thrall
	["Ride east to the {object:506307} in the satyr camp: kill nearby Legashi satyrs (51-54) for the Firewater Recipe, then gather five {item:235470} and a {item:235471} right around the camp.\nCareful: {npc:250023} (55-57, elite) patrols the western edge of the camp: steer around him while gathering {item:235470}."] = "",
	-- {quest:86927} Running Firewater · {npc:235906} Elder Bramblesnap · {area:1225} Ursolan
	["{quest:86927}: back to {npc:235906} at {area:1225}"] = "",

	-- Step 63: Korsa: Legashi Stronghold
	-- {npc:236770} Korsa · {area:16234} Legashi Stronghold · {quest:86777} Master Feardred · {quest:86792} Thinning Their Forces · {npc:235892} Prince Halanox
	["Step east to {npc:236770} outside {area:16234} for {quest:86777} (53) and {quest:86792} (53-54).\nCareful: {npc:235892} (55, elite) stands deep inside the stronghold: pull the Hellraisers, Soulstealers and Blackguards at the outer edge away from him."] = "",

	-- Step 64: Elder Bramblesnap: Tincture and Panacea
	-- {npc:235906} Elder Bramblesnap
	["{npc:235906}: Tincture and Panacea"] = "",
	-- {npc:235906} Elder Bramblesnap · {area:1225} Ursolan · {npc:235909} Furze
	["Ride west back to {npc:235906} at {area:1225}: test his tincture on three weakened beasts right beside camp, then deliver the panacea to {npc:235909}."] = "",

	-- Step 65: Felwood
	-- {zone:1447} Azshara · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride south-west out of {zone:1447} into {zone:1440} and north along the road into {zone:1448} to the {area:2479}, the druids' camp by the road."] = "",
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",

	-- Step 66: The Emerald Sanctuary
	-- {npc:10924} Ivy Leafrunner · {npc:11079} Wynd Nightchaser · {area:2253} Starfall Village
	["{npc:10924}: for {npc:11079} in {area:2253}, later in this guide; keep it"] = "{npc:10924}: für {npc:11079} in {area:2253}, später in diesem Guide; behalte es",
	-- {quest:4084} Silver Heart · {item:11172} Silvery Claws · {item:11173} Irontree Heart · {area:1767} Irontree Woods · {area:1770} Shadow Hold
	["{quest:4084}: {item:11172} from the bears and {item:11173} from {area:1767} north of {area:1770}"] = "",

	-- Step 67: Jadefire Glen and Ruins of Constellas
	-- {area:2480} Jadefire Glen · {area:2481} Ruins of Constellas
	["{area:2480} and {area:2481}"] = "",
	-- {npc:9454} Xavathras · {area:2481} Ruins of Constellas
	["The Jadefire satyrs hold the glen west of the road, with {npc:9454} (54) at the back of the {area:2481} around 32.2,67.1. Clear the stealthed Shadowstalkers around him first, then pull {npc:9454} alone at full health."] = "",

	-- Step 68: Shadow Hold braziers
	-- {area:1770} Shadow Hold
	["{area:1770} braziers"] = "Kohlenbecken in {area:1770}",
	-- {area:1770} Shadow Hold · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {npc:9528} Arathandris Silversky
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell."] = "{area:1770} ist voller Gegner des Schattenrats der Stufen 53-55 in großen verbundenen Gruppen, viele mit Betäubungen. Die Dunkelweber, Hexenmeister und Vollstrecker lassen {item:13140} etwa bei jedem dreißigsten Kill fallen, und es öffnet die Zelle von {npc:11018}."
	["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell. Keep six Corrupted Soul Shards for {npc:9528} by the Sanctuary."] = "",
	-- {object:176159} Brazier of Malice
	["{object:176159}, below ground"] = "{object:176159}, unterirdisch",
	-- {object:176160} Brazier of Suffering
	["{object:176160}, below ground"] = "{object:176160}, unterirdisch",
	-- {object:176158} Brazier of Pain
	["{object:176158}, below ground"] = "{object:176158}, unterirdisch",
	-- {object:176161} Brazier of Hatred
	["{object:176161}, below ground"] = "{object:176161}, unterirdisch",
	-- {item:11515} Corrupted Soul Shard · {npc:9528} Arathandris Silversky
	["{item:11515}, from the same cultists for {npc:9528}"] = "",
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, in her cell; below ground"] = "{npc:11016}, in ihrer Zelle; unterirdisch",

	-- Step 69: Arko'narin
	-- {area:1770} Shadow Hold
	["Lead her out of {area:1770} and keep her alive until she is outside the cave: clear the way back first."] = "Führ sie aus {area:1770} hinaus und halte sie am Leben, bis sie draußen vor der Höhle ist: Räume zuerst den Weg zurück.",

	-- Step 70: Statue of Malorne
	-- {area:1770} Shadow Hold · {area:1767} Irontree Woods · {object:661778} Statue of Malorne (no name in this language: may be words) · {quest:86611} Stag Lord's Bauble
	["On the ride north-east from {area:1770} toward {area:1767}, click the {object:661778} for {quest:86611}."] = "",
	-- {object:661778} Statue of Malorne (no name in this language: may be words) · {npc:9465} Golhine the Hooded · {area:1998} Talonbranch Glade
	["{object:661778}: for {npc:9465} at {area:1998}"] = "",

	-- Step 71: Irontree Woods: Silver Heart
	-- {area:1767} Irontree Woods · {item:11173} Irontree Heart · {item:11172} Silvery Claws
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper · Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	["Ride north-east to the northern edge of {area:1767} for an {item:11173} from the Irontree Stompers (52-53), staying north of the Ancient Irontree Walkers (59, elite), and take {item:11172} from the Angerclaw bears along the road back south."] = "",
	-- {item:11173} Irontree Heart
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper
	["{item:11173}, from Irontree Stompers"] = "",
	-- {item:11172} Silvery Claws
	-- plural, as words: Angerclaw Bears = {npc:8956} Angerclaw Bear
	["{item:11172}, from Angerclaw Bears and Felpaw Wolves"] = "",

	-- Step 72: Talonbranch Glade: Stag Lord's Bauble
	-- {area:1998} Talonbranch Glade · {npc:9465} Golhine the Hooded
	["Step east into {area:1998} to hand the bauble to {npc:9465}."] = "",

	-- Step 73: The Emerald Sanctuary
	-- {quest:4906} Further Corruption · {npc:10648} Xavaric · {quest:5204} Retribution of the Light · {npc:9518} Rakaiah · {quest:5242} A Final Blow · {npc:9517} Shadow Lord Fel'dan · {zone:1451} Silithus · {zone:1448} Felwood
	["Ride back south to the Sanctuary. Hold {quest:4906} ({npc:10648} 55), {quest:5204} ({npc:9518} 56) and {quest:5242} ({npc:9517} 57) for the {zone:1451} guide's {zone:1448} pass at 59+."] = "",
	-- {quest:5242} A Final Blow
	["{quest:5242}: worked on 06-silithus at 59+: keep it"] = "",
	-- {quest:5204} Retribution of the Light
	["{quest:5204}: worked alongside 5242 on 06-silithus at 59+: keep it"] = "",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}, drinnen",
	-- {quest:4906} Further Corruption
	["{quest:4906}: worked on 06-silithus at 59+: keep it"] = "",
	-- {quest:4005} Aquementas · {zone:1446} Tanaris · {zone:1451} Silithus
	["{quest:4005}: summoned in {zone:1446} on the {zone:1451} guide's way south: keep it"] = "",

	-- Step 74: Arathandris Silversky
	-- {npc:9528} Arathandris Silversky · {area:1770} Shadow Hold
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards (from both trips into {area:1770}) on the spot."] = "{npc:9528} ist in den Ruinen direkt die Strasse hinab vom Heiligtum: er nimmt die sechs Korrupten-Seelen-Schädel (von beiden Trips in {area:1770}) unmittelbar."
	["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards from {area:1770} on the spot."] = "",

	-- Step 75: Felpaw Village
	-- {area:1762} Felpaw Village · {area:1769} Timbermaw Hold
	["Ride north up the road to {area:1762}, west of {area:1769}'s cave mouth.\nCareful: Den Watchers are level 53-54 and the Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%."] = "",

	-- Step 76: Deadwood Ritual Totem
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a {quest:8470} about one kill in thirty, and {npc:11558} just inside {area:1769} takes it. Below Neutral she refuses the quest: skip it."] = "",

	-- Step 77: Nafien
	-- {npc:11556} Salfa · {zone:1452} Winterspring
	["{npc:11556} stands at the {zone:1452} end of the tunnel"] = "{npc:11556} steht am {zone:1452}-Ende des Tunnel",

	-- Step 78: Nafien: Feathers
	-- {npc:15395} Nafien
	["{npc:15395}: Feathers"] = "",

	-- Step 79: Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["Step into the cave mouth of {area:1769}."] = "",

	-- Step 80: Kernda
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["{npc:11558} stands just inside the {area:1769} cave: she takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "",
	-- {npc:11558} Kernda
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: läuft hier umher: Schau in den Kreis auf der Karte",

	-- Step 81: Meilosh
	-- {npc:11557} Meilosh · {npc:11558} Kernda · {quest:6031} Runecloth
	["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} only from Friendly with the Timbermaw; otherwise skip it."] = "",
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	-- was: ["{item:14047}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "{item:14047} für {npc:11557}, falls du Freundlich mit den Timbermaw bist"
	["{quest:6031}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "",
	-- {npc:11557} Meilosh
	["{npc:11557}; below ground"] = "{npc:11557}; unterirdisch",

	-- Step 82: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "Nach {zone:1452}",
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Through {area:1769}'s tunnel to its {zone:1452} end."] = "Durch den tunnel von {area:1769} bis zum {zone:1452}-Ende.",

	-- Step 83: Salfa
	-- {npc:11556} Salfa · {zone:1452} Winterspring · {area:1769} Timbermaw Hold
	["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556} steht direkt am Ausgang des Tunnels von {area:1769} nach {zone:1452}, wo du herauskommst.",

	-- Step 84: Donova Snowden
	-- {npc:9298} Donova Snowden · {npc:10302} Krakle · {quest:4842} Strange Sources · {zone:1451} Silithus · {area:2255} Everlook · {quest:5250} Starfall
	["Ride on to {npc:9298}'s camp beside the hot springs: hand in {npc:10302}'s note and take {quest:4842} (worked at 58+ on the {zone:1451} guide), then ride east along the road for {area:2255} and {quest:5250} before clearing the Winterfall camp at 54+."] = "",
	-- {quest:4842} Strange Sources · {area:2249} Frostwhisper Gorge
	["{quest:4842}: worked from {area:2249} on 06-silithus at 58+: keep it"] = "",

	-- Step 85: The road to Everlook: furs and horns
	-- {area:2255} Everlook
	["The road to {area:2255}: furs and horns"] = "Die Straße zu {area:2255}: Pelze und Hörner",
	-- {area:2255} Everlook
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Fledgling Chillwinds = {npc:7447} Fledgling Chillwind · Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti · Chillwind Chimaeras = {npc:7448} Chillwind Chimaera
	-- was: ["Still short of Thick Yeti Furs or Uncracked Chillwind Horns? The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road west of {area:2255}, toward {npc:9298}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "Fehlen dir noch Dicke Yetifelle oder Unversehrte Chillwindhörner? Die Wilden Eisdistelyetis und die Eiswindjunge (beide 53-55) leben entlang der Straße westlich von {area:2255}, Richtung {npc:9298}. In den Hügeln östlich von {area:2255} gibt es nur die Eisdistelyetis (55-56), Matriarchinnen und Patriarchen, sowie die Eiswindschimären (55-57) und Ravagers (57-59): Jage dort nicht nach Fellen und Hörnern."
	["The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road east toward {area:2255}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "",
	-- {item:12366} Thick Yeti Fur
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{item:12366}, from the Rogue Ice Thistles"] = "{item:12366} von den bösen Eiszapfen",
	-- {item:12444} Uncracked Chillwind Horn
	-- plural, as words: Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["{item:12444}, from the Fledgling Chillwinds"] = "{item:12444} von den Welpen Kältewindhunden",

	-- Step 86: Everlook
	-- {area:2255} Everlook · {quest:977} Are We There, Yeti? · {zone:1451} Silithus
	["Ride east into {area:2255}: hold {quest:977} part 2 (Matriarchs 56-58) for the {zone:1451} guide's {area:2255} pass at 58+."] = "",
	-- {npc:11755} Harlo Wigglesworth · {npc:10301} Jaron Stoneshaper · {area:2253} Starfall Village
	["{npc:11755}: for {npc:10301} in {area:2253}, just back up the road"] = "{npc:11755}: für {npc:10301} in {area:2253}, gerade wieder auf der Straße hoch",
	-- {npc:10431} Gregor Greystone
	["{npc:10431}: keep it for the Plaguelands, on the next guide; inside"] = "{npc:10431}: behalte es für die Plaguelands, auf dem nächsten Guide; innen",

	-- Step 87: Starfall Village
	-- {area:2253} Starfall Village · {npc:11079} Wynd Nightchaser · {npc:10301} Jaron Stoneshaper
	["Ride back north-west to {area:2253} on its hill: {npc:11079} and {npc:10301} stand together."] = "Reite nach Nordwesten zurück zu {area:2253} auf seinem Hügel: {npc:11079} und {npc:10301} stehen zusammen.",
	-- {quest:5250} Starfall
	["The relics are in the ruins just south of {quest:5250}"] = "Die Reliquien liegen in den Ruinen direkt südlich von {quest:5250}",

	-- Step 88: The Ruins of Kel'Theril
	-- {npc:10304} Aurora Skycaller · {zone:1423} Eastern Plaguelands
	["{npc:10304} in the {zone:1423} takes the four relic fragments, in the next guide."] = "{npc:10304} in {zone:1423} nimmt die vier Reliktfragmente, im nächsten Guide.",

	-- Step 89: Jaron Stoneshaper's camp
	-- {npc:10301} Jaron Stoneshaper
	["{npc:10301}'s camp"] = "{npc:10301}s Lager",
	-- {npc:10301} Jaron Stoneshaper · {area:2245} Mazthoril
	["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "Reite nach Südosten das Tal hinunter zu {npc:10301}s beschädigter Kiste im Schnee bei {area:2245}; sein zerstörter Wagen steht gleich östlich davon.",

	-- Step 90: Frostfire Hot Springs: kill these as you meet them
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: kill these as you meet them"] = "{area:2246}: Töte sie, wenn du ihnen begegnest",
	-- {npc:9298} Donova Snowden · {item:12771} Empty Firewater Flask · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	-- plural, as words: Winterfall Ritual Totems = {quest:8471} Winterfall Ritual Totem
	["Ride back north up the valley and west along the road to the Winterfall camp beside {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need): right-click it. They also drop Winterfall Ritual Totems (about one in thirty), which {npc:11558} takes inside {area:1769} if you are Neutral with the Timbermaw.\nCareful: the Pathfinders are 53 and the Totemics 54, but the Den Watchers inside the camp are 55: take the camp from its edge and pull one at a time."] = "",

	-- Step 91: Winterfall Ritual Totem
	-- {npc:11558} Kernda
	["{npc:11558} takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "",
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold · {area:493} Moonglade
	["For {npc:11558} in {area:1769} on the way into {area:493}"] = "",

	-- Step 92: Donova Snowden
	-- {area:1762} Felpaw Village · {zone:1448} Felwood
	-- was: ["The Deadwood cauldron in {area:1762}, at the {zone:1448} end of the tunnel"] = "Der Totholz-Kessel in {area:1762}, am {zone:1448}-Ende des tunnels"
	["The Deadwood cauldron in {area:1762}, just outside the {zone:1448} end of the tunnel"] = "",

	-- Step 93: Salfa: Winterfall Activity
	-- {area:1769} Timbermaw Hold · {quest:8464} Winterfall Activity · {npc:11556} Salfa · {zone:1451} Silithus · {area:2255} Everlook
	["On the way north into {area:1769}, take {quest:8464} from {npc:11556} at the tunnel mouth for the {zone:1451} guide's {area:2255} pass at 58+."] = "",
	-- {area:2255} Everlook
	["Worked from {area:2255} on 06-silithus at 58+: keep it"] = "",

	-- Step 94: Deadwood Cauldron
	-- {area:1769} Timbermaw Hold · {area:1762} Felpaw Village · {area:493} Moonglade · {npc:9298} Donova Snowden · {quest:5085} Mystery Goo · {zone:1451} Silithus · {zone:1452} Winterspring
	["Step into {area:1769}'s tunnel to the Deadwood cauldron at the top of {area:1762}, just west of the cave mouth, then take the {area:493} branch straight down to {area:493} ({npc:9298} takes {quest:5085} on the {zone:1451} guide's return through {zone:1452})."] = "",
	-- {quest:5085} Mystery Goo · {npc:9298} Donova Snowden
	["{quest:5085}: handed to {npc:9298} on 06-silithus at 58+: keep it"] = "",

	-- Step 95: Kernda: Winterfall totem
	-- {npc:11558} Kernda
	["{npc:11558}: Winterfall totem"] = "",
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold · {area:493} Moonglade
	["Hand the {quest:8471} to {npc:11558} inside {area:1769} on your way into {area:493}."] = "",

	-- Step 96: Sindrayl
	-- {area:493} Moonglade · {area:1769} Timbermaw Hold · {npc:10897} Sindrayl · {area:2361} Nighthaven
	["Take the {area:493} branch of {area:1769}'s tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn. The next guide flies on from here."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any Winterfall furbolg can drop the totem, about one kill in thirty: if the top-up did not bring one, keep killing them here until it drops, then right-click it."] = "Jeder Winterquell-Furbolg kann das Totem fallen lassen, etwa bei jedem dreißigsten Kill: Wenn der Grind keines gebracht hat, töte sie hier weiter, bis es fällt, und klicke es dann mit Rechtsklick an.",
	-- ["Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need) and a {quest:8471} (about one in thirty): right-click whichever drops. Keep the {item:14047} the furbolgs drop for Meilosh."] = "Jeder Furbolg hier kann ein {item:12771} (etwa bei jedem zehnten: Es kommt innerhalb der Kills, die diese Quests brauchen) und ein {quest:8471} (etwa bei jedem dreißigsten) fallen lassen: Klicke mit Rechtsklick an, was auch immer fällt. Behalte den {item:14047}, den die Furbolgs fallen lassen, für Meilosh.",
	-- ["Back into {area:1770}: the succubus {npc:9518} (56) waits on the way to its deepest chamber, with Trey Lightforge's remains beside her.\nCareful: {npc:9518} is level 56: clear the cultists around her first and fight her at full health."] = "Zurück in {area:1770}: Die Succubus {npc:9518} (56) wartet auf dem Weg zur tiefsten Kammer, mit Trey Lightfords Überresten neben ihr.\nVorsicht: {npc:9518} ist Stufe 56: Räum zuerst die Kultisten um sie herum weg und kämpfe mit voller Gesundheit gegen sie.",
	-- ["Back north through {area:1769}'s tunnel to {npc:9298}."] = "Nach Norden durch den tunnel von {area:1769} zu {npc:9298}.",
	-- ["Back through the tunnel to {zone:1448} and south past {area:1998}: the {quest:5086} (53) roam the north-eastern tip of {area:1767}."] = "Zurück durch den Tunnel nach {zone:1448} und nach Süden an {area:1998} vorbei: Die {quest:5086} (53) streifen durch die nordöstliche Spitze von {area:1767}.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs (56-57) and Patriarchs (57-58) carry the horns.\nCareful: take the Matriarchs at the edge of the hills, one at a time, and leave the Patriarchs: their horns drop from both."] = "Zurück in die Hügel: Nur die Eisdistelmatriarchinnen (56-57) und -patriarchen (57-58) tragen die Hörner.\nVorsicht: Nimm die Matriarchinnen am Rand der Hügel einzeln und lass die Patriarchen in Ruhe: Die Hörner droppen bei beiden.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs and Patriarchs carry the horns."] = "Zurück in die Hügel: Nur die Ice Thistle Matriarchs und Patriarchs tragen die Hörner.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs and Patriarchs carry the horns. Keep killing yetis until level 54: Harlo's wildkin quests are red before that."] = "Zurück in die Hügel: Nur die Eisdistelmatriarchinnen und Eisdistelpatriarchen tragen die Hörner. Töte weiter Yetis bis Stufe 54: Harlos Wildekinquests sind vorher rot.",
	-- ["Back to {npc:11053} at {area:3197}."] = "Zurück zu {npc:11053} im {area:3197}.",
	-- ["Boat to {area:150}"] = "Schiff nach {area:150}",
	-- ["Careful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull."] = "Vorsicht: Ancient Irontree Walkers, Elites der Stufe 59, stehen zwischen den {quest:5086}: Bekämpfe die Horrors an der Nordostspitze des Lagers (etwa 50.6,22.4) einzeln und halte vor jedem Pull nach einem Walker Ausschau.",
	-- ["Check the two outdoor Matriarchs (56) on the western slope of the yetis' hills. Leave the Patriarchs (57) and the cave alone. If you don't get both horns on this pass, skip the hunt and Umi's hand-in."] = "Schaue die zwei ausgebauten Matriarchs (56) auf dem westlichen Hang der Yetishügel an. Lass die Patriarchs (57) und das Loch in Ruhe. Falls du nicht beide Hörner auf diesem Pass erhältst, überspringe die Jäger und Umi's Einlieferung.",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "Durchquere den Süden des Kraters zu {npc:9619} an der Rampe.",
	-- ["Eastern Pylon and the crate"] = "Östlicher Pylon und die Kiste",
	-- ["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him; {npc:9618} stands just outside, on the way out east."] = "Fliege von {area:976} zu {area:541}. {npc:9997}'s Freund {npc:9999} ist verschwunden; {npc:8737} steht am Eingang des Refuges, mit {npc:9117} im Höhlenhintergrund; {npc:9618} steht gerade draußen, auf dem Weg nach Osten.",
	-- ["Fly to {area:271}"] = "Flieg nach {area:271}",
	-- ["Fly to {area:3197}"] = "Flieg nach {area:3197}",
	-- ["Fly to {area:415}"] = "Flieg nach {area:415}",
	-- ["Follow the road east across the zone to the chapel."] = "Folge der Straße nach Osten durch das Gebiet zur Kapelle.",
	-- ["Follow the road west to {npc:9298}'s camp beside the hot springs."] = "Folge der Straße nach Westen zu {npc:9298}s Lager neben den heißen Quellen.",
	-- ["Follow the southern road east into the {area:139}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "Folge der südlichen Straße nach Osten nach {area:139}; die Ruinen von {area:2262} liegen südlich davon. {npc:10926}s Geist spielt beim zerstörten Haus am Südende.",
	-- ["Follow the southern road east into the {zone:1423}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "Folge der südlichen Straße nach Osten nach {zone:1423}; die Ruinen von {area:2262} liegen südlich davon. {npc:10926}s Geist spielt beim zerstörten Haus am Südende.",
	-- ["Follow {npc:9298}'s directions to the mouth of {area:2256}, past the Frostmaul giants: pass them one at a time."] = "Folge {npc:9298}s Wegbeschreibung zum Eingang von {area:2256}, vorbei an den Frosthagelriesen: Passiere sie einzeln.",
	-- ["For Kernda in {area:1769}: keep it"] = "Für Kernda in {area:1769}: behalten",
	-- ["For {npc:11558} in {area:1769}, later in this guide: keep it"] = "Für {npc:11558} in {area:1769}, später in diesem Guide: behalte es",
	-- ["Free Darrowshire Spirits: talk to them"] = "Befreie Geister von Darrowshire: Sprich mit ihnen",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}."] = "Eisdistelyetis leben in den Hügeln südlich von {area:2244}, Eiswindschimären im Tal Richtung {area:2255}.",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}.\nCareful: the Ice Thistle Yetis are 55-56 and the Chimaeras 55-57: take the Rogue Ice Thistles (53-55) and the Fledgling Chillwinds (53-55) at the edge of the hills, and leave the Chillwind Ravagers (57-59) alone."] = "Eisdistelyetis leben in den Hügeln südlich von {area:2244}, Eiswindschimären im Tal Richtung {area:2255}.\nVorsicht: Die Eisdistelyetis sind 55-56 und die Schimären 55-57: Nimm die Wilden Eisdistelyetis (53-55) und die Eiswindjungen (53-55) am Rand der Hügel und lass die Eiswindverheerer (57-59) in Ruhe.",
	-- ["Inside"] = "Drinnen",
	-- ["Into {zone:1423}"] = "Nach {zone:1423}",
	-- ["Its jars are filled on the {zone:1451} guide's Un'Goro visit: keep it"] = "Die Gefäße werden beim Besuch in Un'Goro im {zone:1451}-Guide gefüllt: Behalten",
	-- ["Keep it: Gregan in {zone:1444} brews the elixir later"] = "Behalten: Gregan in {zone:1444} braut das Elixier später",
	-- ["Lead {npc:9999} north to {area:541}. When he faints, use {item:11804} on him to wake him."] = "Führ {npc:9999} nach Norden nach {area:541}. Wenn er ohnmächtig wird, benutze {item:11804} an ihm, um ihn zu wecken.",
	-- ["Level 55 at {area:2246}"] = "Stufe 55 bei {area:2246}",
	-- ["Level 55.05"] = "Stufe 55,05",
	-- ["Loot the horns from Ice Thistle Matriarchs"] = "Erobere die Hörner von Eisdistelmatriarchinnen",
	-- ["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride.\nThe same road crosses the Rogue Ice Thistles' ground (about one in three drops a {item:12366} for Umi) and the Fledgling Chillwinds' (about one in five drops an {item:12444} for {npc:10468}): work both here, around the road's middle.\nCareful: both are 53-55: pull the lower ones and take them one at a time."] = "Mondberührte Federn liegen überall entlang der Straße nach Westen zu {npc:9298}, wo die Struppigen Eulenbestien (53) umherstreifen: Sammle sie beim Reiten auf.\nDieselbe Straße führt durch das Gebiet der Wilden Eisdistelyetis (etwa einer von drei lässt {item:12366} für Umi fallen) und der Eiswindjunge (etwa einer von fünf lässt {item:12444} für {npc:10468} fallen): Erledige beides hier, in der Mitte der Straße.\nVorsicht: Beide sind 53-55: Ziehe die schwächeren und nimm sie einzeln.",
	-- ["North-west out of the camp to {area:199}, west of Andorhal: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54)."] = "Nach Nordwesten aus dem Lager zu {area:199}, westlich von Andorhal: {npc:11075} (53) bewacht den Kessel zwischen den Plappernden Ghulen (54).",
	-- ["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the same ghost in {area:2262}."] = "An der Straße nach Osten aus dem {area:3197} steht {npc:10927}s Bauernhaus auf {area:197}: Ihre Quest {quest:5142} geht an denselben Geist in {area:2262}.",
	-- ["On {npc:10978}, by the inn"] = "Bei {npc:10978}, am Gasthaus",
	-- ["Optional: {area:1417}"] = "Optional: {area:1417}",
	-- ["Pick up the supplies around the wagon and take {npc:10301}'s amulet back from the owlbeasts nearby."] = "Sammle die Vorräte um den Wagen auf und hol dir {npc:10301}s Amulett von den Eulenbestien in der Nähe zurück.",
	-- ["Pristine Yeti Horns"] = "Makellose Yetihörner",
	-- ["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "Reinherz, Dumah, Tapferfaust und MacDonnell stehen in der Mitte des Lagers, beim Flugmeister.",
	-- ["Ride back north up the valley and west along the road to the tunnel at {zone:1452}'s western end, where Salfa stands. Walk into {area:1769} and take the {area:493} branch of the tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn. The next guide flies on from here."] = "Reite nördlich die Talgegend hinauf und entlang der Straße zum tunnel am westlichen {zone:1452}-Ende, wo Salfa steht. Geh in {area:1769} und nimm den {area:493}-Zug des tunnels hinab zu {area:493}. {npc:10897}, der Flugmeister von {area:493}, steht südlich des Sees, draußen bei {area:2361}: lerne von ihm die Flugroute. Der Flugmeister von {area:2361} selbst fliegt nur Druiden, von seiner Gossip her, hat keine Flugroute zum Lernen. Der nächste Guide startet von hier.",
	-- ["Ride back south-east to the Sanctuary."] = "Reite zurück nach Südosten zum Refugium.",
	-- ["Ride east along the road to {area:2255}."] = "Reite auf der Straße nach Osten nach {area:2255}.",
	-- ["Ride east to {area:537}, climb it and use {npc:10541} at the lava vents near the top."] = "Reite nach Osten zum {area:537}, klettere hinauf und benutze {npc:10541} an den Lavaschloten nahe dem Gipfel.",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "Reite an der Ostseite nach Norden zum Gorillaplateau. {npc:9622}, ein Gorilla der Stufe 55, sitzt in dessen tiefster Höhle: Säubere zuerst die Gorillas am Höhleneingang.",
	-- ["Ride north out of {area:415} into {zone:1448} to the {area:2479}, the druids' camp by the road."] = "Reite von {area:415} nach Norden hinaus nach {zone:1448} zum {area:2479}, dem Lager der Druiden an der Straße.",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby."] = "Reite nach Norden nach {area:2627}. {npc:12384} lebt in der zerstörten Hütte, sein Quittungsbuch liegt im zerstörten Gasthaus in der Nähe.",
	-- ["Ride north up the road to the cave mouth of {area:1769}."] = "Reite nach Norden die Straße zum Höhleneingang von {area:1769}.",
	-- ["Ride north up the valley, past {area:2255}, to {area:2253}."] = "Reite das Tal nach Norden hinauf, an {area:2255} vorbei, bis {area:2253}.",
	-- ["Ride north-west back to the village."] = "Reite nach Nordwesten zurück ins Dorf.",
	-- ["Ride on to {npc:9298}'s camp beside the hot springs."] = "Reite weiter zu {npc:9298}'s Lager bei den heißen Quellen.",
	-- ["Ride south from the cave to {area:1998}, the night elves' camp on the road."] = "Reite nach Süden aus dem Loch zu {area:1998}, das Lager der Nachtfälzer auf der Straße.",
	-- ["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "Reite nach Südosten das Tal hinunter zu {npc:10301}s beschädigter Kiste im Schnee bei {area:2245}; sein zerstörter Wagen steht gleich östlich davon.",
	-- ["Ride south-east from {area:2255} down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "Reite südöstlich von {area:2255} die Talgegend zu {npc:10301}'s beschädigtem Kistenlager in der Schnee bei {area:2245}, mit seinem zerstörten Wegzeugs gerade östlich.",
	-- ["Ride west along the road to the night elf village."] = "Reite auf der Straße nach Westen zum Nachtelfendorf.",
	-- ["Ride west along the road to {npc:10301}."] = "Reite auf der Straße nach Westen zu {npc:10301}.",
	-- ["Scare {npc:10978} with {item:12928}"] = "Verscheuche {npc:10978} mit {item:12928}",
	-- ["Short of level 54 after the yetis? Running the {area:1417} (50-54) instead of grinding gets you there faster in a group. Come back to {area:2255} afterwards."] = "Nach den Yetis noch nicht Stufe 54? {area:1417} (50-54) in einer Gruppe statt Grinden bringt dich schneller dorthin. Kehr danach nach {area:2255} zurück.",
	-- ["Still short of Thick Yeti Furs or Uncracked Chillwind Horns? The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road west of {area:2255}, toward {npc:9298}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "Fehlen dir noch Dicke Yetifelle oder Unversehrte Chillwindhörner? Die Wilden Eisdistelyetis und die Eiswindjunge (beide 53-55) leben entlang der Straße westlich von {area:2255}, Richtung {npc:9298}. In den Hügeln östlich von {area:2255} gibt es nur die Eisdistelyetis (55-56), Matriarchinnen und Patriarchen, sowie die Eiswindschimären (55-57) und Ravagers (57-59): Jage dort nicht nach Fellen und Hörnern.",
	-- ["The Deadwood cauldron in {area:1762}, at the {zone:1448} end of the tunnel"] = "Der Totholz-Kessel in {area:1762}, am {zone:1448}-Ende des tunnels",
	-- ["The Deadwood cauldron in {zone:1448}: keep it"] = "Der Kessel der Totenwaldfelle in {zone:1448}: behalten",
	-- ["The Deadwood cauldron stands at the top of {area:1762}, just west of the cave mouth."] = "Der Totholz-Kessel steht am Gipfel von {area:1762}, gerade westlich des Höhleneingangs.",
	-- ["The Scourge around {area:2264}, west of the chapel, drop both kinds of Scourgestone; Darrowshire Spirits rise from them: talk to each one to free it."] = "Die Geißel um {area:2264}, westlich der Kapelle, lässt beide Arten von Geißelsteinen fallen; aus ihnen erheben sich Geister von Darrowshire: Sprich mit jedem, um ihn zu befreien.",
	-- ["The Scourge around {area:2264}, west of the chapel, drop both kinds of Scourgestone; Darrowshire Spirits rise from them: talk to each one to free it.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "Die Geißel um {area:2264}, westlich der Kapelle, lässt beide Arten von Geißelsteinen fallen; Darrowshire Spirits steigen aus ihnen auf: Sprich jeden an, um ihn zu befreien.\nVorsicht: {npc:10411} wird unsichtbar, wenn er nicht im Kampf ist, und ruft Rockwing Gargoyles, sobald ein Kampf beginnt. Es gibt nur 3, und sie respawnen alle 15 Min.",
	-- ["The Winterfall camp"] = "Das Lager der Winterfelle",
	-- ["The Winterfall furbolg village lies east of {area:2255}: Shaman (56-57), Den Watchers (55-56) and Ursa (57-58), all above you. Kill the Shaman first, they heal, and pull from the edge. {npc:10738} in the cave at the back is elite: stay out."] = "Das Furbolgdorf der Winterfelle liegt östlich von {area:2255}: Schamanen (56-57), Höhlenbehüter (55-56) und Ursas (57-58), alle über deiner Stufe. Töte zuerst die Schamanen, sie heilen, und lock vom Rand aus. {npc:10738} in der Höhle hinten ist Elite: Bleib draußen.",
	-- ["The next guide starts here and flies to {area:3197}."] = "Der nächste Guide beginnt hier und fliegt nach {area:3197}.",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "Der Pylon steht auf den östlichen Klippen über dem Bau von {npc:9684}; die {item:11113} der Expedition steht im verlassenen Lager im östlichen Dschungel.",
	-- ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "Der Pylon steht am Hang östlich des Refugiums. {npc:9166} kreisen die Hänge darum: sie zählen für {npc:9997}.\nVorsicht: {npc:6584} (60), ein seltener Devilsaur, streift im Westen des Kraters um 27,46 umher: wenn du ihm begegnest, reite weg.",
	-- ["The road west: feathers, furs and horns"] = "Die westliche Straße: Federn, Pelze und Hörner",
	-- ["The ruins lie around the frozen lake south of {area:2253}. Pick up the four relic fragments lying in the ruins and the Moontouched Feathers on the ground where the wildkin roam."] = "Die Ruinen liegen um den gefrorenen See südlich von {area:2253}. Sammle die vier Reliktfragmente in den Ruinen und die Mondbestrahlten Federn am Boden, wo die Wildekin umherstreifen.",
	-- ["The ruins lie around the frozen lake south of {area:2253}. Pick up the four relic fragments lying in the ruins: {npc:10304} in the {zone:1423} takes them, on the next guide."] = "Die Ruinen liegen um den gefrorenen See südlich von {area:2253}. Erhebe die vier Reliquiendeschlag in den Ruinen: {npc:10304} in {zone:1423} nimmt sie, auf dem nächsten Guide.",
	-- ["The three pieces of the doll lie in the ruined houses of {area:2262}; picking one up can call out ghosts. Combine them into the doll."] = "Die drei Teile der Puppe liegen in den zerstörten Häusern von {area:2262}; beim Aufheben können Geister erscheinen. Füge sie zur Puppe zusammen.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten) and, rarely, a {quest:8471}: right-click whichever drops. Keep the {quest:6031} the furbolgs drop for Meilosh."] = "Das westliche Lager der Winterfelle liegt in den Hügeln zwischen {npc:11556} und {npc:9298}. Jeder Furbolg hier kann {item:12771} (etwa einer von zehn) und selten {quest:8471} fallen lassen: Rechtsklicke, was immer fällt. Behalte {quest:6031}, das die Furbolgs fallen lassen, für Meilosh.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need) and a {quest:8471} (about one in thirty: it comes within the top-ups): right-click whichever drops. Keep the {item:14047} the furbolgs drop for Meilosh.\nThe rest of {zone:1452}'s work is level 55-58: stay on this camp until level 54, so your first kills also count for {npc:9298} and {npc:11556}."] = "Das westliche Lager der Winterquell liegt in den Hügeln zwischen {npc:11556} und {npc:9298}. Jeder Furbolg hier kann einen {item:12771} fallen lassen (etwa bei jedem zehnten: Er kommt innerhalb der Kills, die diese Quests brauchen) und ein {quest:8471} (etwa bei jedem dreißigsten: Es kommt innerhalb der Grind-Runden): Klicke mit Rechtsklick an, was auch immer fällt. Behalte die {item:14047}, die die Furbolgs fallen lassen, für Meilosh.\nDie übrige Arbeit in {zone:1452} ist Stufe 55-58: Bleib bis Stufe 54 in diesem Lager, damit deine ersten Kills auch für {npc:9298} und {npc:11556} zählen.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Top up here first to level 55 on its Pathfinders (53-54) at the camp's edge: the Den Watchers inside are 55-56. Killing them raises your Timbermaw reputation and fills your bags with {item:14047} for Meilosh. Or, with a group, run {area:1584} or {area:2577} instead."] = "Das westliche Lager der Winterfelle liegt in den Hügeln zwischen {npc:11556} und {npc:9298}. Grinde hier zuerst bis Stufe 55 an den Pfadfindern (53-54) am Rand des Lagers: Die Höhlenwächter drinnen sind 55-56. Sie zu töten erhöht deinen Ruf bei den Holzschlundfeste-Furbolgs und füllt deine Taschen mit {item:14047} für Meilosh. Oder lauf mit einer Gruppe stattdessen {area:1584} oder {area:2577}.",
	-- ["The western Winterfall camp sits in the hills between {npc:9298} and the tunnel. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need): right-click it. They also drop Winterfall Ritual Totems (about one in thirty) and {item:14047}, which only matter if you are Neutral (the totem) or Friendly ({npc:11557}'s {item:14047}) with the Timbermaw: keep them then.\nCareful: the Pathfinders are 53 and the Totemics 54, but the Den Watchers inside the camp are 55: take the camp from its edge and pull one at a time."] = "Das westliche Winterfall-Lager liegt in den Hügeln zwischen {npc:9298} und dem Tunnel. Jeder Furbolg hier kann einen {item:12771} fallen lassen (etwa bei jedem zehnten: Er kommt innerhalb der Kills, die diese Quests brauchen): Klicke mit der rechten Maustaste darauf. Sie lassen auch Ritualtoteme der Winterfelle (etwa bei jedem dreißigsten) und {item:14047} fallen, die nur wichtig sind, wenn du bei den Timbermaw Neutral (das Totem) oder Freundlich ({npc:11557}s {item:14047}) bist: Behalte sie dann.\nVorsicht: Die Pathfinders sind 53 und die Totemics 54, aber die Den Watchers im Lager sind 55: Nimm das Lager vom Rand her und zieh einen nach dem anderen.",
	-- ["The western Winterfall furbolgs drop the beads."] = "Die westlichen Furbolgs der Winterfelle lassen die Perlen fallen.",
	-- ["The {area:2247}"] = "{area:2247}",
	-- ["The {quest:5086}"] = "{quest:5086}",
	-- ["The {quest:5086} are just back through the tunnel, in {zone:1448}"] = "Die {quest:5086} sind gerade aus dem tunnel zurück in {zone:1448}",
	-- ["The {quest:5087} (57) carry their crates along the road between {area:2246} and {zone:1448}'s tunnel.\nCareful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with {spell:5384}, and they then gather by the lake so you can take the next quest.\nCareful: the {quest:5087} are 57, over you here: pull one at a time, away from the camp."] = "Die {quest:5087} (57) tragen ihre Kisten entlang der Straße zwischen {area:2246} und dem Tunnel von {zone:1448}.\nVorsicht: Bei der Abgabe erscheinen drei oder vier Winterfelle-Hinterhalter der Stufe 56-57, die dich angreifen; du kannst ihnen zu Pferde, in Tarnung oder mit {spell:5384} entkommen, und dann sammeln sie sich am See, damit du die nächste Quest annehmen kannst.\nVorsicht: Die {quest:5087} sind 57, hier über dir: zieh einen nach dem anderen weg vom Lager.",
	-- ["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448}."] = "Durch den tunnel von {area:1769}, gerade nördlich von {npc:9298}, nach {zone:1448}.",
	-- ["To {zone:1455}"] = "Zum {zone:1455}",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need, one of them drops the {quest:8471}, and they fill your bags with the thirty Runecloth Meilosh asks for."] = "Grinde hier bis Stufe 55,05, bevor du bei {area:2255} abgibst: Das bringt dich auf Stufe 56. Grinde die Winterquell-Furbolgs am {area:2246} (Pathfinders, Totemics, Den Watchers): Sie zu töten erhöht deinen Ruf bei den Timbermaw, den die Quests hier und der Weg durch {area:1769} brauchen; einer von ihnen lässt das {quest:8471} fallen, und sie füllen deine Taschen mit den dreißig Runenstoffen, die Meilosh verlangt.",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need, one of them drops the {quest:8471}, and they fill your bags with the thirty Runecloth Meilosh asks for. Or, with a group, run {area:1584} or {area:2577} instead."] = "Grinde hier bis Stufe 55.05, bevor du in {area:2255} abgibst: Das bringt dich auf Stufe 56. Grinde die Furbolgs der Winterfelle bei {area:2246} (Pfadfinder, Totemiker, Höhlenwächter): Sie zu töten erhöht deinen Ruf bei den Holzschlundfeste-Furbolgs, den die Quests hier und der Weg durch {area:1769} brauchen; einer von ihnen lässt das {quest:8471} fallen, und sie füllen deine Taschen mit den dreißig Runenstoffen, die Meilosh verlangt. Oder lauf mit einer Gruppe stattdessen {area:1584} oder {area:2577}.",
	-- ["Umi's next task scares three goblins in {area:2255}, {area:976} and Un'Goro, behind the route now: skip it."] = "Umi's nächste Aufgabe erschreckt drei Goblin in {area:2255}, {area:976} und Un'Goro, hinter der Route: überspringe es.",
	-- ["Wait a moment for {npc:9116}"] = "Warte kurz auf {npc:9116}",
	-- ["Walk through {area:1769} to {zone:1448} and fly on to the Eastern Kingdoms ({area:442}, the boat to {area:150}). Fly to {area:271} and ride north up the road through Alterac to {area:3197}."] = "Geh durch {area:1769} nach {zone:1448} und flieg weiter in die Östlichen Königreiche ({area:442}, das Schiff nach {area:150}). Flieg nach {area:271} und reite auf der Straße nach Norden durch das Alteracgebirge nach {area:3197}.",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there at 47, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "Dein Ruhestein ist nicht auf {zone:1455} gesetzt (der Guide für {zone:1425} bindet dich dort mit Stufe 47, und dieser Guide verlässt {zone:1452} darüber): Binde dich stattdessen in {area:2255}, für die Wege zurück in die Stadt.",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "Dein Ruhestein ist nicht auf {zone:1455} gesetzt (der Guide für {zone:1425} bindet dich dort, und dieser Guide verlässt {zone:1452} darüber): Binde dich stattdessen in {area:2255}, für die Wege zurück in die Stadt.",
	-- ["Your Hearthstone is still set at {zone:1455}: from there the gryphon to {area:3197} is about ten minutes quicker than {area:2255}'s flight to Theramore and the boat."] = "Dein Ruhestein ist noch auf {zone:1455} gesetzt: Von dort ist der Greif nach {area:3197} etwa zehn Minuten schneller als der Flug von {area:2255} nach Theramore und das Schiff.",
	-- ["Zaeldarr is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "Zaeldarr ist Elite: Eine Gruppe wird empfohlen. Er wartet ganz unten in {area:2261}, der Krypta im Südwesten des Gebiets.",
	-- ["grind on {npc:7442}"] = "Grinde an {npc:7442}",
	-- ["grind on {npc:7460} at the {area:2247}, {zone:1452}"] = "grinde {npc:7460} bei {area:2247}, {zone:1452}",
	-- ["{area:150} flight master"] = "Flugmeister von {area:150}",
	-- ["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell."] = "{area:1770} ist voller Gegner des Schattenrats der Stufen 53-55 in großen verbundenen Gruppen, viele mit Betäubungen. Die Dunkelweber, Hexenmeister und Vollstrecker lassen {item:13140} etwa bei jedem dreißigsten Kill fallen, und es öffnet die Zelle von {npc:11018}.",
	-- ["{area:1770} is the cave at the back of {area:1763}, west of the road. Use the {item:12906} on the four braziers inside.\nCareful: Shadow Council mobs of level 53-55 fill the cave and often come in large linked groups, many with stuns: pull at the edge of each group and fight one pack at a time.\nThe Jaedenar Darkweavers, Warlocks and Enforcers in here drop a {item:13140}, about one kill in thirty: keep killing them until it drops. It opens the cell of {npc:11018}, the night elf held in the cave."] = "{area:1770} ist die Höhle am hinteren Ende von {area:1763}, westlich der Straße. Benutze {item:12906} an den vier Wachkohlenbecken drinnen.\nVorsicht: Mobs des Shadow Council der Stufen 53-55 füllen die Höhle und kommen oft in großen verbundenen Gruppen, viele mit Betäubungen: Ziehe am Rand jeder Gruppe und bekämpfe eine Gruppe nach der anderen.\nDie Dunkelwirker von Jaedenar, Warlocks und Enforcers hier lassen {item:13140} fallen, etwa eine von dreißig Tötungen: Töte sie weiter, bis es fällt. Es öffnet die Zelle von {npc:11018}, der Nachtelfe, die in der Höhle festgehalten wird.",
	-- ["{area:199} cauldron"] = "Kessel im {area:199}",
	-- ["{area:2247}: kill these as you meet them"] = "{area:2247}: Töte sie, wenn du ihnen begegnest",
	-- ["{area:2255} flight master"] = "Flugmeister in {area:2255}",
	-- ["{area:2255}'s inn"] = "Gasthaus von {area:2255}",
	-- ["{area:489} flight master"] = "Flugmeister von {area:489}",
	-- ["{item:11515}, from the same cultists: {npc:9528} takes six by the Sanctuary if you did Cleansing Felwood"] = "{item:11515}, von denselben Heiligen: {npc:9528} nimmt sechs am Heiligtum, falls du Gereinigte Felwälder (Cleansing Felwood) abgelegt hast.",
	-- ["{item:12383}, 110 yd north"] = "{item:12383}, 110 yd nördlich",
	-- ["{item:12771}, a rare drop"] = "{item:12771}, eine seltene Beute",
	-- ["{item:12886}; inside"] = "{item:12886}; drinnen",
	-- ["{item:12888}; inside"] = "{item:12888}; drinnen",
	-- ["{item:14047}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "{item:14047} für {npc:11557}, falls du Freundlich mit den Timbermaw bist",
	-- ["{item:15785}; below ground"] = "{item:15785}; unterirdisch",
	-- ["{npc:10301}'s supplies"] = "{npc:10301}s Vorräte",
	-- ["{npc:10431}: keep both for the Plaguelands"] = "{npc:10431}: beide für die Pestländer behalten",
	-- ["{npc:10431}: keep both for the Plaguelands; inside"] = "{npc:10431}: Behalte beides für das Pestland; drinnen",
	-- ["{npc:10431}: keep it for the Plaguelands; inside"] = "{npc:10431}: Behalte es für die Pestländer; drinnen",
	-- ["{npc:10739} stands by the farm at the {area:202}, on the road east to the {zone:1423}."] = "{npc:10739} steht am Hof bei {area:202}, an der Straße nach Osten in die {zone:1423}.",
	-- ["{npc:10838}: the watchtowers are in Andorhal, keep it"] = "{npc:10838}: Die Wachtürme sind in Andorhal, behalte es",
	-- ["{npc:10926}'s doll"] = "{npc:10926}s Puppe",
	-- ["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}: Behalte es für {area:2262}",
	-- ["{npc:10978}: {npc:7583} and {npc:10977} come later"] = "{npc:10978}: {npc:7583} und {npc:10977} folgen später",
	-- ["{npc:11020}, below ground"] = "{npc:11020}, unterirdisch",
	-- ["{npc:11038}: Zaeldarr is a level 54 elite"] = "{npc:11038}: Zaeldarr ist ein Elite der Stufe 54",
	-- ["{npc:11038}: {npc:12250} is a level 54 elite"] = "{npc:11038}: {npc:12250} ist ein Elitegegner der Stufe 54",
	-- ["{npc:11053}: the cauldron is at {area:200}, keep it"] = "{npc:11053}: Der Kessel ist in {area:200}, behalte es",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "{npc:11063}s nächste Aufgabe bei {area:2264} liegt zwischen Geißel-Mobs der Stufe 57-60: Überspringe sie.",
	-- ["{npc:11118}: the last guide binds here, so this usually ticks at once"] = "{npc:11118}: Der letzte Guide bindet dich hier, daher ist das meist sofort abgehakt",
	-- ["{npc:11556} guards the mouth of {area:1769}, north-west of {npc:9298}."] = "{npc:11556} bewacht den Eingang von {area:1769}, nordwestlich von {npc:9298}.",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556} steht direkt am Ausgang des Tunnels von {area:1769} nach {zone:1452}, wo du herauskommst.",
	-- ["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} from Friendly with the Timbermaw; the reputation guide gets you there."] = "{npc:11557}, gerade in der Höhle neben {npc:11558}, nimmt dreißig {quest:6031} von Freundlich mit den Timbermaw; der Ruf-Guide bringt dich dorthin.",
	-- ["{npc:11558} stands just inside the {area:1769} cave: she needs Neutral with the Timbermaw; the reputation guide gets you there."] = "{npc:11558} steht gerade drin in der Höhle von {area:1769}: sie braucht Neutral mit den Timbermaw; der Ruf-Guide bringt dich dorthin.",
	-- ["{npc:11558} takes the totem; the quest needs Neutral with the Timbermaw; the reputation guide gets you there."] = "{npc:11558} nimmt das Totem; die Quest benötigt Neutral mit den Timbermaw; der Ruf-Guide bringt dich dorthin.",
	-- ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}: Die Termiten kommen später, im {area:2627}",
	-- ["{npc:11629}: keep it for {area:2262}"] = "{npc:11629}: für {area:2262} behalten",
	-- ["{npc:11629}: keep it for {area:2262}; inside"] = "{npc:11629}: Behalte es für {area:2262}; drinnen",
	-- ["{npc:11754} walks around {area:2255}: look inside the circle on the map"] = "{npc:11754} läuft um {area:2255} umher: Schau in den Kreis auf der Karte",
	-- ["{npc:12250} is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "{npc:12250} ist Elite: Eine Gruppe wird empfohlen. Er wartet ganz unten im {area:2261}, der Krypta im Südwesten des Gebiets.",
	-- ["{npc:9116} stands inside, in the {area:2479}."] = "{npc:9116} steht innen, in {area:2479}.",
	-- ["{npc:9116}'s next task, Silver Heart, sends you to the Irontree Stompers in the north and back here: skip it."] = "{npc:9116}'s nächste Aufgabe, Silver Heart, sendet dich nach Norden zu den Irontree-Stompern und zurück zu hier: überspringe es.",
	-- ["{npc:9116}'s next task, {npc:222647}, ends with {npc:3848} at {area:2358}, south of the route once {zone:1448} is done: skip it."] = "{npc:9116}'s nächste Aufgabe, {npc:222647}, endet mit {npc:3848} in {area:2358}, südlich der Route, sobald {zone:1448} erledigt ist: überspringe es.",
	-- ["{npc:9116}'s next task, {quest:4261}, ends with {npc:3848} at {area:2358}, south of the route once {zone:1448} is done: skip it."] = "{npc:9116}'s nächste Aufgabe, {quest:4261}, endet mit {npc:3848} in {area:2358}, südlich der Route, sobald {zone:1448} erledigt ist: überspringe es.",
	-- ["{npc:9517}; below ground"] = "{npc:9517}; unterirdisch",
	-- ["{npc:9518}, below ground"] = "{npc:9518}, unterirdisch",
	-- ["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards (from both trips into {area:1770}) on the spot."] = "{npc:9528} ist in den Ruinen direkt die Strasse hinab vom Heiligtum: er nimmt die sechs Korrupten-Seelen-Schädel (von beiden Trips in {area:1770}) unmittelbar.",
	-- ["{npc:9616} works in the {object:32356}: hand him {zone:1448}'s ooze jars now, on your way through."] = "{npc:9616} arbeitet in {object:32356}: Gib ihm jetzt auf dem Weg die Schlammgefäße aus {zone:1448}.",
	-- ["{npc:9619} camps at the foot of the ramp into the crater."] = "{npc:9619} lagert am Fuß der Rampe in den Krater.",
	-- ["{npc:9684} is level 56, a level or two above you here, and raptors surround his lair."] = "{npc:9684} ist Stufe 56, ein bis zwei Stufen über dir hier, und Raptoren umgeben seinen Unterschlupf.",
	-- ["{npc:9684}'s lair lies in the jungle north of {npc:9619}, below the eastern cliffs: use {item:11568} there.\nCareful: {npc:9684} is level 56, a level or two over you here: start at full health, and clear the raptors around the lair first."] = "{npc:9684}s Höhle liegt im Dschungel nördlich von {npc:9619}, unter den östlichen Klippen: Benutze {item:11568} dort.\nVorsicht: {npc:9684} ist Stufe 56, hier eine oder zwei Stufen über dir: Beginne mit voller Gesundheit und beseitige zuerst die Raptoren um die Höhle.",
	-- ["{npc:9860}, below ground"] = "{npc:9860}, unterirdisch",
	-- ["{npc:9861} and {npc:9860} guard {npc:9517} in {area:1770}'s deepest chamber, just past {npc:9518}.\nCareful: The three bosses fight as a group. Kill the nearby mobs first so you don't pull extra enemies."] = "{npc:9861} und {npc:9860} bewachen {npc:9517} in der tiefsten Kammer von {area:1770}, direkt hinter {npc:9518}.\nVorsicht: Die drei Bosse kämpfen als Gruppe. Töte zuerst die Mobs in der Nähe, damit du keine zusätzlichen Gegner ziehst.",
	-- ["{npc:9861}, below ground"] = "{npc:9861}, unterirdisch",
	-- ["{object:175894}, inside"] = "{object:175894}, drinnen",
	-- ["{quest:5085}: {npc:9298}, on this guide's {zone:1452} loop: keep it"] = "{quest:5085}: {npc:9298}, auf diesem Guide's {zone:1452}-Loop: behalte es",
	-- ["{quest:5152}, in the {area:28}: keep it"] = "{quest:5152}, in {area:28}: behalten",
	-- ["{quest:5152}, in the {zone:1422}: keep it"] = "{quest:5152}, in {zone:1422}: behalten",
	-- ["{quest:5242} is a group quest at this level: {npc:9861} (52), {npc:9860} (54) and {npc:9517} (57) fight together at the back of {area:1770}. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:5242} ist eine Gruppenquest auf dieser Stufe: {npc:9861} (52), {npc:9860} (54) und {npc:9517} (57) kämpfen zusammen am Hintergrund von {area:1770}. Gruppierung wird empfohlen, suche Leute: überspringe es, falls du allein bist.",
	-- ["{quest:6031}, for Meilosh later"] = "{quest:6031}, später für Meilosh",
	-- ["{quest:8471}, a rare drop"] = "{quest:8471}, eine seltene Beute",
	-- ["{quest:980}' follow-up, Strange Sources, is at {area:2256}'s mouth among elite giants and Hederine: skip it."] = "{quest:980}''s Follow-up, Strange Sources, liegt am Mündung von {area:2256} unter Elite-Giganten und Hederine: überspringe es.",
	-- ["{zone:1452}: kill these as you meet them"] = "{zone:1452}: Töte sie, wenn du ihnen begegnest",
	-- ["{zone:1455} flight master"] = "Flugmeister in {zone:1455}",
	-- ["{zone:1455} inn"] = "Gasthaus von {zone:1455}",
}
