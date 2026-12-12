-- Spanish (Latin America) (esMX): the guide forever/alliance/50-60/03-winterspring (forever/alliance/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1448} Felwood · {zone:1447} Azshara · {zone:1452} Winterspring · {area:493} Moonglade · {zone:1457} Darnassus
	["{zone:1448} and Un'Goro first, then one unified {zone:1447} sweep, {zone:1448}, {zone:1452}, {area:493} and {zone:1457}."] = "",

	-- Step 1: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "Vuela a {area:2255}",

	-- Step 2: Everlook
	-- {area:2255} Everlook · {npc:11754} Meggi Peppinrocker
	["The flight lands in {area:2255}: {npc:11754} and Umi stand around the town before you ride west."] = "El vuelo aterriza en {area:2255}: {npc:11754} y Umi andan por el pueblo antes de que cabalgues al oeste.",
	-- {npc:11754} Meggi Peppinrocker · {npc:9298} Donova Snowden · {area:2255} Everlook
	["{npc:11754}, for {npc:9298}: walks around {area:2255}, look inside the circle on the map"] = "{npc:11754}, para {npc:9298}: recorre {area:2255}, busca dentro del círculo del mapa",
	-- {npc:10305} Umi Rumplesnicker
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{npc:10305}: the Rogue Ice Thistles on the road west carry the furs"] = "{npc:10305}: los Cardo Nevado huidos del camino al oeste llevan los pelajes",

	-- Step 3: The road west: feathers
	["The road west: feathers"] = "",
	-- {npc:9298} Donova Snowden
	-- plural, as words: Moontouched Feathers = {item:12383} Moontouched Feather · Ragged Owlbeasts = {npc:7450} Ragged Owlbeast · Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride. Leave the Rogue Ice Thistles and Fledgling Chillwinds for the return pass at 54+."] = "",

	-- Step 4: Donova Snowden
	-- {npc:9298} Donova Snowden
	["{npc:9298} camps beside the hot springs at the western end of the road."] = "{npc:9298} acampa junto a las aguas termales, en el extremo oeste del camino.",
	-- {item:11243} Videre Elixir
	["With the {item:11243} from Gregan"] = "Con el {item:11243} de Gregan",

	-- Step 5: Donova Snowden
	-- {quest:5082} Threat of the Winterfall · {area:1769} Timbermaw Hold · {area:1998} Talonbranch Glade · {area:392} Ratchet
	["Take {quest:5082} now and clear the Winterfall camp on the return pass at 54+; head through {area:1769} to {area:1998} for {area:392} and Un'Goro first."] = "",
	["Worked on the return pass at 54+: keep it"] = "",
	-- {npc:9299} Gaeriyan · {area:976} Gadgetzan
	["{npc:9299}, at the graveyard just east of {area:976}, later in this guide"] = "{npc:9299}, en el cementerio justo al este de {area:976}, más adelante en esta guía",

	-- Step 6: Felwood
	-- {area:1769} Timbermaw Hold · {npc:9298} Donova Snowden · {zone:1448} Felwood · {area:1998} Talonbranch Glade
	-- was: ["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448}."] = "Por el túnel de {area:1769}, justo al norte de {npc:9298}, hasta {zone:1448}."
	["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448} and south to {area:1998}."] = "",
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["{area:1769}, {zone:1448} side"] = "{area:1769}, lado de {zone:1448}",

	-- Step 7: Talonbranch Glade
	-- {area:1998} Talonbranch Glade
	-- was: ["Ride south from the cave to {area:1998}, the night elves' camp on the road."] = "Cabalga al sur desde la cueva hasta {area:1998}, el campamento de los elfos de la noche en el camino."
	["Ride south to {area:1998}, the night elves' camp on the road."] = "",

	-- Step 8: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "Vuela a {area:392}",

	-- Step 9: Fly to Theramore
	["Fly to Theramore"] = "Vuela a Isla Theramore",

	-- Step 10: The Barrens
	-- {zone:1413} The Barrens · {area:392} Ratchet
	["From Theramore, ride west into the {zone:1413} and north up the coast to {area:392}."] = "Desde Theramore, cabalga al oeste hacia {zone:1413} y al norte por la costa hasta {area:392}.",

	-- Step 12: The Stone Circle
	-- {quest:3444} The Stone Circle
	["{quest:3444} stands on the hill just south-west of the flight master."] = "{quest:3444} está en la colina justo al suroeste del maestro de vuelo.",

	-- Step 13: Islen Waterseer
	-- {npc:5901} Islen Waterseer
	["{npc:5901} stands on the coast south-east of town."] = "{npc:5901} está en la costa al sureste del pueblo.",
	-- {zone:1448} Felwood
	["For Greta in {zone:1448}, next on this guide"] = "",

	-- Step 14: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "Vuela a {area:415}",
	-- {area:392} Ratchet · {area:415} Astranaar · {area:2479} Emerald Sanctuary · {quest:4101} Cleansing Felwood
	["Fly north from {area:392} to {area:415} for {area:2479} turn-ins and {quest:4101} before heading south to Un'Goro at 52+."] = "",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Maestro de vuelo de {area:392}",

	-- Step 15: Felwood: Emerald Sanctuary
	-- {area:415} Astranaar · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride east along the road from {area:415} and north into {zone:1448} to the {area:2479}."] = "",
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",

	-- Step 16: The Emerald Sanctuary: Verifying the Corruption
	-- {area:2479} Emerald Sanctuary · {quest:5156} Verifying the Corruption
	["The {area:2479}: {quest:5156}"] = "",

	-- Step 17: The Emerald Sanctuary: Shadow Hold
	-- {area:2479} Emerald Sanctuary · {area:1770} Shadow Hold
	["The {area:2479}: {area:1770}"] = "",
	-- {npc:10924} Ivy Leafrunner · {npc:11079} Wynd Nightchaser · {area:2253} Starfall Village
	["{npc:10924}: for {npc:11079} in {area:2253}, later in this guide; keep it"] = "{npc:10924}: para {npc:11079} en {area:2253}, más adelante en esta guía; guárdala",

	-- Step 18: Statue of Malorne
	-- {area:1767} Irontree Woods · {object:661778} Statue of Malorne (no name in this language: may be words) · {quest:86611} Stag Lord's Bauble
	["Ride north up the road toward {area:1767} first and click the {object:661778} for {quest:86611}."] = "",
	-- {object:661778} Statue of Malorne (no name in this language: may be words) · {npc:9465} Golhine the Hooded · {area:1998} Talonbranch Glade
	["{object:661778}: for {npc:9465} at {area:1998}"] = "",

	-- Step 19: Irontree Woods: Cleansing Felwood
	-- {area:1767} Irontree Woods · {item:11503} Blood Amber
	-- plural, as words: Warpwood Moss Flayers = {npc:7100} Warpwood Moss Flayer
	["Ride north-east to the western edge of {area:1767} for {item:11503} from Warpwood Moss Flayers (52-53)."] = "",
	-- {item:11503} Blood Amber
	-- plural, as words: Warpwood Moss Flayers = {npc:7100} Warpwood Moss Flayer
	["{item:11503}, from Warpwood Moss Flayers"] = "",

	-- Step 20: Talonbranch Glade: Stag Lord's Bauble
	-- {area:1998} Talonbranch Glade · {npc:9465} Golhine the Hooded
	["Step east into {area:1998} to hand the bauble to {npc:9465}."] = "",

	-- Step 21: Arathandris Silversky: Cleansing Felwood
	-- {area:2479} Emerald Sanctuary · {quest:4101} Cleansing Felwood · {zone:1446} Tanaris · {area:1770} Shadow Hold
	["Ride south to the ruins by the {area:2479} to turn in {quest:4101} before flying south to {zone:1446} and Un'Goro ({area:1770} runs on your return pass at 52+)."] = "",
	-- {npc:9528} Arathandris Silversky
	["{npc:9528}, in the ruins just east of the Sanctuary"] = "",

	-- Step 22: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Vuela a {area:976}",
	-- {area:1998} Talonbranch Glade · {area:415} Astranaar · {area:976} Gadgetzan · {zone:1446} Tanaris
	["Ride back to {area:1998} (or south to {area:415}) and fly to {area:976} in {zone:1446}."] = "",

	-- Step 23: Gadgetzan
	-- {area:976} Gadgetzan · {npc:9623} A-Me 01 · {quest:4243} Chasing A-Me 01 · {item:10561} Mithril Casing · {skill:202} Engineering
	["{area:976}'s Auction House is the last one before Un'Goro. There, {npc:9623} ({quest:4243}) asks for a {item:10561}, an {skill:202} item, before her escort: buy one here if you want that chain."] = "La casa de subastas de {area:976} es la última antes de Un'Goro. Allí {npc:9623} ({quest:4243}) pide un {item:10561}, un objeto de {skill:202}, antes de su escolta: compra uno aquí si quieres esa cadena.",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, adentro",
	-- {npc:7876} Tran'rek
	["{npc:7876}, north side of town: the tar is in Un'Goro"] = "{npc:7876}, en el lado norte del pueblo: el alquitrán está en Un'Goro",

	-- Step 24: Steamwheedle Port: Screecher Spirits
	-- {area:977} Steamwheedle Port · {quest:3520} Screecher Spirits · {npc:8579} Yeh'kinya
	["Quick ride east across the dunes to {area:977} to turn in {quest:3520} to {npc:8579}."] = "",

	-- Step 25: Gaeriyan
	-- {npc:9299} Gaeriyan · {item:11243} Videre Elixir
	["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299} es un fantasma en el cementerio justo al este del pueblo: bebe un {item:11243} allí, lo cual te mata, libera tu espíritu y habla con él como fantasma. Luego corre de vuelta a tu cuerpo para revivir: la lápida está cerca.",
	-- {npc:8737} Linken · {area:541} Marshal's Refuge
	["{npc:8737} in {area:541}, Un'Goro: keep it"] = "{npc:8737} en {area:541}, Un'Goro: guárdala",

	-- Step 26: Broken Pillar
	-- {npc:7771} Marvon Rivetseeker · {area:1938} Broken Pillar
	["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "Cabalga al suroeste hasta el campamento de {npc:7771} en {area:1938}.",
	-- {npc:7771} Marvon Rivetseeker · {area:1417} Sunken Temple
	["{npc:7771}'s next task, Into the Depths, is inside the {area:1417}: skip it."] = "La siguiente tarea de {npc:7771}, En las profundidades, está dentro de {area:1417}: omítela.",

	-- Step 28: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "Vuela a {area:541}",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "Maestro de vuelo de {area:976}",

	-- Step 29: Marshal's Refuge
	-- {area:976} Gadgetzan · {area:541} Marshal's Refuge · {npc:9997} Spraggle Frock · {npc:9999} Ringo · {npc:9117} J.D. Collie · {npc:9618} Karna Remtravel
	-- was: ["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him; {npc:9618} stands just outside, on the way out east."] = "Vuela de {area:976} a {area:541}. {npc:9999}, el amigo de {npc:9997}, desapareció; {npc:8737} está al fondo del refugio, con {npc:9117} en la cueva detrás de él; {npc:9618} está justo afuera, de camino a la salida al este."
	["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:9117} waits in the cave at the back of the refuge; {npc:9618} stands just outside, on the way out east."] = "",
	-- {npc:9997} Spraggle Frock
	["The wooden sign beside {npc:9997}"] = "El letrero de madera junto a {npc:9997}",

	-- Step 30: J.D. Collie: Northern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon"] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground: catch-up if not done on the first Un'Goro visit"] = "",

	-- Step 31: Linken
	-- {npc:8737} Linken · {npc:9117} J.D. Collie
	["{npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, bajo tierra",
	-- {npc:9116} Eridan Bluewind · {zone:1448} Felwood
	["For {npc:9116} in {zone:1448}, later in this guide: keep it"] = "Para {npc:9116} en {zone:1448}, más adelante en esta guía: guárdala",

	-- Step 32: Pterrordax
	-- {npc:9166} Pterrordax · {npc:9997} Spraggle Frock · {npc:6584} King Mosh
	-- was: ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "El pilón está en la ladera al este del refugio. Los {npc:9166} vuelan en círculos por las laderas a su alrededor: cuentan para {npc:9997}.\nCuidado: {npc:6584} (60), un demosaurio raro, recorre el oeste del cráter alrededor de 27,46: si te lo cruzas, aléjate cabalgando."
	["{npc:9166} circle the slopes east of the refuge: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "",

	-- Step 33: Northern Pylon
	["Northern Pylon"] = "Pilón norte",
	["The pylon stands on the slope east of the refuge."] = "La torre de cristal está en la ladera al este del refugio.",

	-- Step 34: A-Me 01
	-- {area:1943} Ironstone Plateau
	["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "Cabalga al este hasta {area:1943}, donde el robot está entre los gorilas. No entres en la cueva profunda de allí.",
	["Below ground"] = "Bajo tierra",

	-- Step 35: A-Me 01, with a Mithril Casing
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing
	["{npc:9623}, with a {item:10561}"] = "",
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing · {npc:9618} Karna Remtravel · {area:541} Marshal's Refuge
	["{npc:9623} takes your {item:10561}, then asks you to see her back to {npc:9618} at {area:541}."] = "",

	-- Step 36: Escort A-Me 01
	-- {npc:9623} A-Me 01
	["Escort {npc:9623}"] = "",
	-- {npc:9623} A-Me 01 · {area:541} Marshal's Refuge
	["Stay with {npc:9623} on the walk down to {area:541}: the plateau's gorillas and the crater's beasts go for her on the way."] = "",

	-- Step 37: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau
	["{area:1943}: kill these as you meet them"] = "{area:1943}: mata a estos según te los encuentres",
	-- {area:1943} Ironstone Plateau · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "Los gorilas viven en {area:1943}, justo al este del pilón: consigue ahora las pieles para {npc:9619}, ya que estás aquí arriba. No entres en la cueva más profunda: {npc:9622} es de nivel 55.\nCuidado: Los Gorilas de Un'Goro (nivel 50-51) piden ayuda a aliados a menos de 20 m cuando bajan al 25% de salud. Hay una cueva llena de simios en la zona, y pelear allí atrae a muchos enemigos más.",
	-- {item:11478} Un'Goro Gorilla Pelt
	["{item:11478}; below ground"] = "{item:11478}; bajo tierra",
	-- {item:11479} Un'Goro Stomper Pelt
	["{item:11479}; below ground"] = "{item:11479}; bajo tierra",
	-- {item:11480} Un'Goro Thunderer Pelt
	["{item:11480}; below ground"] = "{item:11480}; bajo tierra",

	-- Step 39: J.D. Collie: Eastern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon"] = "",

	-- Step 40: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder · {quest:4292} The Bait for Lar'korwi · {zone:1422} Western Plaguelands
	["Ride east across the crater floor to {npc:9619}'s camp at the foot of the ramp. Hold {quest:4292} (level 56) for the {zone:1422} guide's Un'Goro stop at 56+."] = "",
	-- {quest:4291} The Scent of Lar'korwi
	["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}, si aún la llevas de la primera visita",
	["Worked on 04-western-plaguelands at 56+: keep it"] = "",
	-- {area:1943} Ironstone Plateau
	["The pelts come from the gorillas on {area:1943}"] = "Las pieles salen de los gorilas de {area:1943}",
	-- {quest:87494} Microcrystal Contamination
	["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}, si un ravasaurio soltó la escama desde la primera visita",

	-- Step 41: Damaged Blue Crystal
	-- {item:280417} Damaged Blue Crystal · {npc:9619} Torwa Pathfinder
	["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "El {item:280417} está a poca distancia al oeste del campamento de {npc:9619}.",

	-- Step 44: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau · {area:541} Marshal's Refuge · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, east of {area:541}. Keep their pelts for {npc:9619}. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "Los gorilas viven en {area:1943}, al este de {area:541}. Guarda sus pieles para {npc:9619}. No entres en la cueva más profunda: {npc:9622} es de nivel 55.\nCuidado: Los gorilas de Un'Goro (nivel 50-51) piden ayuda a los aliados a menos de 20 m cuando bajan al 25% de salud. En la zona hay una cueva llena de simios, y pelear ahí trae muchos enemigos de más.",

	-- Step 45: Torwa Pathfinder
	-- {quest:4301} The Mighty U'cha · {zone:1422} Western Plaguelands
	["Hold {quest:4301} (level 55) for the {zone:1422} guide's Un'Goro stop at 56+."] = "",

	-- Step 46: The abandoned camp
	["The abandoned camp"] = "",
	-- {item:11113} Crate of Foodstuffs
	["The expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "",

	-- Step 47: Eastern Pylon
	["Eastern Pylon"] = "",
	["The pylon stands on the eastern cliffs above the eastern jungle."] = "",

	-- Step 48: Eastern Crater: Un'Goro Soil
	-- {item:11018} Un'Goro Soil
	["Eastern Crater: {item:11018}"] = "",
	-- {item:11018} Un'Goro Soil · {area:537} Fire Plume Ridge
	["Gather {item:11018} from the dirt piles along the eastern crater right beside the pylon, staying clear of the stegodons in the south-west and the fire elementals on {area:537}."] = "",

	-- Step 49: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {npc:9047} Jenal · {zone:1457} Darnassus
	-- plural, as words: Venomhide Ravasaurs = {npc:6508} Venomhide Ravasaur
	["Gather twenty {quest:3764} from the dirt piles and creatures along the eastern crater (staying clear of the level-60 Venomhide Ravasaurs in the south-east and the stegodons in the south-west) for {npc:9047} in {zone:1457}."] = "",
	-- {quest:3764} Un'Goro Soil · {npc:9047} Jenal · {zone:1457} Darnassus
	["{quest:3764}, 20 for {npc:9047} in {zone:1457}"] = "",

	-- Step 50: Lakkari Tar Pits: kill these as you meet them
	-- {area:538} Lakkari Tar Pits
	["{area:538}: kill these as you meet them"] = "{area:538}: mata a estos según te los encuentres",
	-- {area:538} Lakkari Tar Pits · {item:11834} Super Sticky Tar
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Tar Lords = {npc:6519} Tar Lord
	["Ride north-west to the {area:538} for {item:11834} from the Tar Beasts and Tar Lords (now at 52+)."] = "",

	-- Step 51: The Slithering Scar: Gorishi Scent Gland
	-- {area:540} The Slithering Scar
	-- plural, as words: Gorishi Workers = {npc:6552} Gorishi Worker
	["The Gorishi wasps of the {area:540} in the south carry the gland: work the south-eastern edge of the scar (54.8,82.4 to 54.2,84.6), clear of the higher packs and level 60 roaming demon to the north-west.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "",

	-- Step 52: The Gorishi hive
	["The Gorishi hive"] = "La colmena Gorishi",
	["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "Al oeste por el sur del cráter: la colmena Gorishi lo llena. Usa el Vial raspador en una sala de cría, una cámara con larvas colgando.",

	-- Step 53: Bones and equipment
	["Bones and equipment"] = "Huesos y equipo",
	-- {item:11112} Research Equipment
	-- plural, as words: Dinosaur Bones = {item:11114} Dinosaur Bone
	["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle.\nCareful: Gruff (57), a rare devilsaur, prowls the south around 38,75: if you meet him, ride away."] = "Al oeste cruzando el sur del cráter: los huesos de dinosaurio están en el suelo en el suroeste, entre los estegodontes: esos son élite, recoge los huesos que hay a su alrededor y saca el resto de los diemetradones. El {item:11112} de la expedición está en la jungla del suroeste.\nCuidado: Gruff (57), un demosaurio raro, merodea el sur alrededor de 38,75: si te lo cruzas, aléjate cabalgando.",

	-- Step 54: Western Pylon
	["Western Pylon"] = "Pilón del Oeste",
	["The pylon stands on the western cliffs."] = "El pilón está en los acantilados del oeste.",

	-- Step 55: Krakle
	-- {area:543} Golakka Hot Springs · {npc:10302} Krakle
	["North-east from the pylon to {area:543}: {npc:10302} the goblin sits by the water."] = "Al noreste del pilón hasta {area:543}: el goblin {npc:10302} está sentado junto al agua.",

	-- Step 56: Krakle's Thermometer
	-- {area:537} Fire Plume Ridge
	["The lava vents are near the top of {area:537}, to the east."] = "Las grietas de lava están cerca de la cima de {area:537}, al este.",

	-- Step 57: Krakle
	-- {npc:10302} Krakle
	["Back west to {npc:10302} at the hot springs."] = "De vuelta al oeste con {npc:10302} en las aguas termales.",
	-- {npc:9298} Donova Snowden · {zone:1452} Winterspring
	["Ends with {npc:9298} in {zone:1452}, later in this guide: keep it"] = "Termina con {npc:9298} en {zone:1452}, más adelante en esta guía: guárdala",

	-- Step 58: Ringo
	-- {npc:9999} Ringo · {area:537} Fire Plume Ridge
	["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999} está sentado en la ladera sureste de {area:537}, en medio del cráter.",

	-- Step 59: Escort Ringo
	-- {npc:9999} Ringo
	["Escort {npc:9999}"] = "Escolta a {npc:9999}",
	-- {npc:9999} Ringo · {area:541} Marshal's Refuge · {item:11804} Spraggle's Canteen
	["{npc:9999} faints along the way to {area:541}, and {item:11804} wakes him."] = "{npc:9999} se desmaya en el camino hasta {area:541}, y {item:11804} lo despierta.",

	-- Step 60: J.D. Collie: Northern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon hand-in"] = "",

	-- Step 61: J.D. Collie: Eastern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon hand-in"] = "",

	-- Step 63: Fly to Gadgetzan
	-- {area:541} Marshal's Refuge
	["{area:541} flight master"] = "Maestro de vuelo de {area:541}",

	-- Step 64: Gadgetzan
	-- {zone:1422} Western Plaguelands
	["Pestlezugg's next task, Pawn Captures Queen, runs on the {zone:1422} guide's Un'Goro stop at 56+."] = "",

	-- Step 65: Fly to Astranaar: Shadow Hold and Silver Heart
	-- {area:415} Astranaar · {area:1770} Shadow Hold · {quest:4084} Silver Heart
	["Fly to {area:415}: {area:1770} and {quest:4084}"] = "",
	-- {area:976} Gadgetzan · {area:415} Astranaar · {area:2479} Emerald Sanctuary · {area:1770} Shadow Hold · {quest:4084} Silver Heart · {zone:1447} Azshara
	["Fly north from {area:976} to {area:415} and stop at {area:2479} for {area:1770} and {quest:4084} (now at 52+) before sweeping {zone:1447} at 53+."] = "",

	-- Step 67: The Emerald Sanctuary: Silver Heart
	-- {area:2479} Emerald Sanctuary · {quest:4084} Silver Heart
	["The {area:2479}: {quest:4084}"] = "",
	-- {quest:4084} Silver Heart · {item:11172} Silvery Claws · {item:11173} Irontree Heart · {area:1767} Irontree Woods
	["{quest:4084}: {item:11172} from the bears and {item:11173} from {area:1767}"] = "",

	-- Step 68: Shadow Hold braziers
	-- {area:1770} Shadow Hold
	["{area:1770} braziers"] = "Braseros de {area:1770}",
	-- {area:1770} Shadow Hold · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {item:11511} Cenarion Beacon · {npc:9528} Arathandris Silversky · {quest:4101} Cleansing Felwood
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills (optional: skip {npc:11018}'s rescue if it does not drop). The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9528} hands out on request once {quest:4101} is done: without one, the shards are not there to get."] = "",
	-- {object:176159} Brazier of Malice
	["{object:176159}, below ground"] = "{object:176159}, bajo tierra",
	-- {object:176160} Brazier of Suffering
	["{object:176160}, below ground"] = "{object:176160}, bajo tierra",
	-- {object:176158} Brazier of Pain
	["{object:176158}, below ground"] = "{object:176158}, bajo tierra",
	-- {object:176161} Brazier of Hatred
	["{object:176161}, below ground"] = "{object:176161}, bajo tierra",
	-- {item:13140} Blood Red Key · {area:1770} Shadow Hold
	["{item:13140}, if one drops while clearing {area:1770}"] = "",
	-- {item:11515} Corrupted Soul Shard · {item:11511} Cenarion Beacon
	["{item:11515}, from the same cultists if you carry a {item:11511}"] = "",

	-- Step 69: A Strange Red Key
	-- {item:13140} Blood Red Key · {quest:5202} A Strange Red Key · {npc:11018} Arko'narin · {area:1770} Shadow Hold
	["Use the {item:13140} to start {quest:5202}, then free {npc:11018} from her cage in {area:1770}'s southern chamber."] = "",

	-- Step 70: Captured Arko'narin
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, in her cell; below ground"] = "{npc:11016}, en su celda; bajo tierra",

	-- Step 71: Arko'narin
	-- {area:1770} Shadow Hold
	["Lead her out of {area:1770} and keep her alive until she is outside the cave: clear the way back first."] = "Llévala fuera de {area:1770} y mantenla con vida hasta que esté afuera de la cueva: despeja antes el camino de vuelta.",

	-- Step 72: Irontree Woods: Irontree Heart
	-- {area:1767} Irontree Woods · {item:11173} Irontree Heart
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper · Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	["Ride north-east to the northern rim of {area:1767} for an {item:11173} from Irontree Stompers (52-53), staying along this northern loop well clear of the Ancient Irontree Walkers (59, elite)."] = "",
	-- {item:11173} Irontree Heart
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper
	["{item:11173}, from Irontree Stompers"] = "",

	-- Step 73: Silvery Claws
	-- {item:11172} Silvery Claws
	["Take {item:11172} from Angerclaw bears and Felpaw wolves along the road back south to the Sanctuary."] = "",
	-- {item:11172} Silvery Claws
	-- plural, as words: Angerclaw Bears = {npc:8956} Angerclaw Bear
	["{item:11172}, from Angerclaw Bears and Felpaw Wolves"] = "",

	-- Step 74: The Emerald Sanctuary: Shadow Hold and Silver Heart hand-ins
	-- {area:2479} Emerald Sanctuary · {area:1770} Shadow Hold · {quest:4084} Silver Heart
	["The {area:2479}: {area:1770} and {quest:4084} hand-ins"] = "",
	-- {area:1770} Shadow Hold · {quest:4084} Silver Heart · {zone:1447} Azshara · {quest:5242} A Final Blow · {npc:9517} Shadow Lord Fel'dan · {zone:1422} Western Plaguelands · {zone:1448} Felwood
	["Ride south to the Sanctuary to hand in {area:1770} and {quest:4084} before riding east into {zone:1447}. Hold {quest:5242} ({npc:9517} 57) for the {zone:1422} guide's {zone:1448} pass at 56+."] = "",
	-- {quest:5242} A Final Blow
	["{quest:5242}: worked on 04-western-plaguelands at 56+: keep it"] = "",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}, adentro",
	-- {quest:4005} Aquementas · {zone:1446} Tanaris · {zone:1422} Western Plaguelands
	["{quest:4005}: summoned in {zone:1446} on the {zone:1422} guide's southern pass: keep it"] = "",

	-- Step 75: Jessir Moonbow
	-- {npc:11018} Arko'narin · {area:1770} Shadow Hold · {npc:11019} Jessir Moonbow · {quest:5204} Retribution of the Light · {npc:9518} Rakaiah · {zone:1422} Western Plaguelands · {zone:1448} Felwood
	["If you rescued {npc:11018} from {area:1770}, hand her report to {npc:11019} and hold {quest:5204} ({npc:9518} 56) for the {zone:1422} guide's {zone:1448} pass at 56+."] = "",
	-- {quest:5204} Retribution of the Light
	["{quest:5204}: worked alongside 5242 on 04-western-plaguelands at 56+: keep it"] = "",

	-- Step 76: Arathandris Silversky
	-- {npc:9528} Arathandris Silversky · {area:1770} Shadow Hold
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{npc:9528} takes the six Corrupted Soul Shards from {area:1770} on the spot."] = "",

	-- Step 77: Jadefire Glen: satyrs
	-- {area:2480} Jadefire Glen
	["{area:2480}: satyrs"] = "",
	-- {zone:1448} Felwood · {zone:1440} Ashenvale · {npc:7109} Jadefire Felsworn · {area:2480} Jadefire Glen · {npc:9454} Xavathras · {area:2481} Ruins of Constellas
	["On your way south out of {zone:1448} toward {zone:1440}, clear the {npc:7109}, Shadowstalkers and Rogues (50-52) in {area:2480} just west of the road, leaving {npc:9454} (54) at the {area:2481} for your return {zone:1448} pass at 53+."] = "",

	-- Step 78: Into Azshara
	-- {zone:1447} Azshara
	["Into {zone:1447}"] = "Hacia {zone:1447}",
	-- {zone:1448} Felwood · {zone:1440} Ashenvale · {area:2358} Forest Song · {area:3137} Talrendis Point · {zone:1447} Azshara
	["Ride south out of {zone:1448} into {zone:1440} and east past {area:2358} to {area:3137} for one unified {zone:1447} sweep."] = "",

	-- Step 79: Talrendis Point: Azshara follow-ups
	-- {area:3137} Talrendis Point · {zone:1447} Azshara
	["{area:3137}: {zone:1447} follow-ups"] = "",

	-- Step 83: Honey Wasps
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["Honey Wasps"] = "",
	-- {area:3137} Talrendis Point · {item:238503} Wild Honey
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["The Honey Wasps (47-49) swarm the hills north of {area:3137}: knock down the hives and kill the wasps for {item:238503}."] = "",

	-- Step 84: Talrendis Point: Wild Honey
	-- {npc:240482} Berdun Cliffbrew · {area:3137} Talrendis Point
	["Back south to {npc:240482} at {area:3137}."] = "",

	-- Step 85: Sanath Lim-yo
	-- {npc:8395} Sanath Lim-yo · {npc:8379} Archmage Xylem
	["Get off your mount before you talk to {npc:8395}: he teleports you up to {npc:8379}'s tower on the cliff above his camp."] = "Bájate de la montura antes de hablar con {npc:8395}: te teletransporta arriba, a la torre de {npc:8379} en el acantilado sobre su campamento.",

	-- Step 86: Archmage Xylem
	["The apprentice at the top of the tower sends you back down."] = "El aprendiz de lo alto de la torre te manda de vuelta abajo.",
	-- {area:1220} Thalassian Base Camp · {npc:8420} Kim'jael
	["The blood elves are at the {area:1220}, on the way to {npc:8420}"] = "Los elfos de sangre están en {area:1220}, de camino a {npc:8420}",

	-- Step 87: Saria Fairmoon
	-- {npc:239831} Saria Fairmoon · {area:1228} Shattered Strand
	["Ride east across the hills to {npc:239831} overlooking the {area:1228}."] = "",

	-- Step 88: Sesspira's Hoard
	-- {area:1221} Ruins of Eldarath · {object:524759} Sesspira's Hoard (no name in this language: may be words)
	["Ride west into the {area:1221} for {object:524759} among the eastern ruins."] = "",

	-- Step 89: Ruins of Eldarath: Arcane Runes
	-- {quest:3449} Arcane Runes · {area:1221} Ruins of Eldarath
	["Take rubbings of the three {quest:3449} scattered through the {area:1221}."] = "",

	-- Step 90: Ruins of Eldarath: Preserving Eldarath
	-- {npc:239822} Commander Truesong · {npc:239939} Lord Sarthiss
	-- plural, as words: Eldarath Relics = {item:280608} Eldarath Relic
	["Gather {npc:239822}'s Eldarath Relics from the Spitelash naga (50-51) and slay {npc:239939} (52) in the southern ruins."] = "",
	-- {item:280608} Eldarath Relic
	["{item:280608}, from the Spitelash naga"] = "",

	-- Step 91: Saria Fairmoon: Highborne Tablets
	-- {npc:239831} Saria Fairmoon
	["Back east to {npc:239831}."] = "",

	-- Step 92: Southridge Beach: Highborne Tablets
	-- {quest:88884} Highborne Tablets · {npc:239831} Saria Fairmoon
	["The three {quest:88884} lie in the ruins along the beach south of {npc:239831}."] = "",

	-- Step 93: Rune of Sael'hai
	-- {area:1231} Southridge Beach
	["The fourth Arcane Rune stands just west of {area:1231}."] = "",

	-- Step 94: Saria Fairmoon: Murloc Thieves
	-- {npc:239831} Saria Fairmoon · {quest:89037} Murloc Thieves · {npc:239971} Razorgill
	["Back north to {npc:239831} to pick up {quest:89037} for {npc:239971} on the eastern shore."] = "",

	-- Step 95: Ogtinc
	-- {npc:8405} Ogtinc · {area:1224} Bear's Head
	["Ride north-west to {npc:8405} at the {area:1224} in the hills above the road."] = "",

	-- Step 96: Ogtinc: Of Coursers We Know
	-- {npc:8405} Ogtinc
	["{npc:8405}: catch-up if 8254 was handed in before this guide"] = "",

	-- Step 97: Mosshoof Coursers
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["Mosshoof Coursers"] = "Trotadores Pezuñamusgo",
	-- {area:1224} Bear's Head · {area:1219} Legashi Encampment
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224} toward the {area:1219}."] = "",

	-- Step 99: Ekkal
	-- {npc:235903} Ekkal · {npc:8420} Kim'jael
	["{npc:235903} camps by the road north to {npc:8420}: his satyrs are in {npc:8420}'s western camp."] = "",

	-- Step 100: Kim'jael
	-- {npc:8420} Kim'jael · {area:1219} Legashi Encampment · {area:1220} Thalassian Base Camp
	["{npc:8420} camps at the {area:1219} in the north; his equipment lies in crates at the eastern edge of the {area:1220} south-east of him."] = "",

	-- Step 101: Thalassian Base Camp: Kim'jael's Equipment
	-- {npc:8420} Kim'jael · {area:1220} Thalassian Base Camp · {npc:6647} Magister Hawkhelm
	-- plural, as words: Blackmaw Thralls = {npc:250023} Blackmaw Thrall · Blood Elf Surveyors = {npc:6198} Blood Elf Surveyor
	["Loot {npc:8420}'s four crates strictly along the eastern edge of the {area:1220}, clear of the Blackmaw Thralls (55-57, elite) patrolling the western and northern borders.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: pull the elves one at a time along the eastern crates."] = "",
	-- {item:274966} Silvermoon Shimmerwine
	["{item:274966}, from the blood elf surveyors and reclaimers"] = "",
	-- {item:20028} Glittering Dust
	["{item:20028}, from the blood elf surveyors and reclaimers"] = "{item:20028}, de los agrimensores y reclamadores elfos de sangre",

	-- Step 102: Kim'jael and Legashi satyrs
	-- {npc:8420} Kim'jael
	["{npc:8420} and Legashi satyrs"] = "",
	-- {npc:8420} Kim'jael · {area:1228} Shattered Strand · {npc:235903} Ekkal
	["Hand the equipment back to {npc:8420}, take his follow-up for the {area:1228}, and clear {npc:235903}'s satyrs, rogues and hellcallers (51-53) in the western camp around {npc:8420}."] = "",

	-- Step 103: Ekkal: Report to Rageroar
	-- {npc:235903} Ekkal · {quest:86752} Report to Rageroar · {area:1225} Ursolan
	["Back south-west to {npc:235903} to hand in his satyrs and pick up {quest:86752} for {area:1225}."] = "",

	-- Step 104: Ursolan
	-- {area:1225} Ursolan · {quest:86799} Encroaching Corruption · {npc:235909} Furze · {npc:235906} Elder Bramblesnap
	["Ride north-east up the road to the furbolg camp at {area:1225}: take {quest:86799} from {npc:235909} and speak with {npc:235906} just north-west of him."] = "",
	-- {npc:235906} Elder Bramblesnap · {object:506307} Legashi Cauldron (no name in this language: may be words)
	["{npc:235906}: {object:506307} to the east"] = "",

	-- Step 105: Gatekeeper Rageroar
	-- {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["{npc:236573}, beside {npc:235906}"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["{npc:236573}: {npc:236770} at {area:16234}"] = "",

	-- Step 106: Legashi Encampment
	-- {object:506307} Legashi Cauldron (no name in this language: may be words) · {item:235471} Fel Mote
	["Ride east to the {object:506307} in the satyr camp: kill nearby Legashi satyrs (51-54) for the Firewater Recipe, then gather a {item:235471} beside the cauldron."] = "",

	-- Step 107: Legashi Encampment: Satyrweed
	-- {item:235470} Satyrweed · {npc:250023} Blackmaw Thrall
	["Gather five {item:235470} along the northern and eastern side of the camp, well clear of the {npc:250023} (55-57, elite) patrolling to the west."] = "",

	-- Step 108: Legashi Cauldron: Running Firewater
	-- {quest:86927} Running Firewater · {npc:235906} Elder Bramblesnap · {area:1225} Ursolan
	["{quest:86927}: back to {npc:235906} at {area:1225}"] = "",

	-- Step 109: Korsa: Legashi Stronghold
	-- {npc:236770} Korsa · {area:16234} Legashi Stronghold · {quest:86777} Master Feardred · {quest:86792} Thinning Their Forces
	["Step east to {npc:236770} outside {area:16234} for {quest:86777} (53) and {quest:86792} (53-54)."] = "",

	-- Step 110: Legashi Stronghold: Blackguards
	-- {area:16234} Legashi Stronghold
	["{area:16234}: Blackguards"] = "",
	-- {npc:235892} Prince Halanox
	-- plural, as words: Legashi Blackguards = {npc:236876} Legashi Blackguard
	["Kill Legashi Blackguards along the northern rim of the stronghold, well clear of {npc:235892} (55, elite) deeper inside."] = "",

	-- Step 111: Graal: Later, Satyr
	-- {npc:237007} Graal · {area:16234} Legashi Stronghold · {npc:236770} Korsa
	["Find {npc:237007} caged along the northern edge of {area:16234} and escort him back to {npc:236770} outside the camp."] = "",
	-- {npc:237007} Graal · {area:16234} Legashi Stronghold
	["Help {npc:237007} break out of {area:16234}"] = "",

	-- Step 112: Korsa: hand-in
	-- {npc:236770} Korsa
	["{npc:236770}: hand-in"] = "",
	-- {quest:86797} Return to Rageroar · {area:1225} Ursolan
	["{quest:86797} at {area:1225}"] = "",

	-- Step 113: Elder Bramblesnap and Rageroar
	-- {npc:235906} Elder Bramblesnap
	["{npc:235906} and Rageroar"] = "",
	-- {area:1225} Ursolan · {npc:235906} Elder Bramblesnap · {npc:236573} Gatekeeper Rageroar · {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["Ride west back to {area:1225}: test {npc:235906}'s tincture and panacea on the beasts beside camp, and report back to {npc:236573} for {npc:11555} in {area:1769}."] = "",

	-- Step 114: Gatekeeper Rageroar: Timbermaw Reinforcements
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["For {npc:11555} in {area:1769}, ahead on this guide: keep it"] = "",

	-- Step 115: Shattered Strand
	-- {area:1228} Shattered Strand · {npc:8420} Kim'jael
	-- plural, as words: Spitelash Myrmidons = {npc:6196} Spitelash Myrmidon
	["Ride south to the {area:1228}: Spitelash Myrmidons (50-51) and Sirens (50-52) drop {npc:8420}'s rune."] = "",

	-- Step 116: Kim'jael: Rune hand-in
	-- {npc:8420} Kim'jael
	["{npc:8420}: Rune hand-in"] = "",
	-- {npc:8420} Kim'jael
	["Quick ride back north to {npc:8420} with his rune."] = "",

	-- Step 117: Razorgill
	-- {area:1229} Tower of Eldara · {npc:239971} Razorgill · {item:238385} Memory Crystal
	["Ride south-east to the coast near the {area:1229}: {npc:239971} (52) leads the murlocs there and drops the {item:238385}."] = "",

	-- Step 118: Saria Fairmoon: A Monumental Task
	-- {npc:239831} Saria Fairmoon · {item:238385} Memory Crystal · {quest:89038} A Monumental Task · {area:1232} Ravencrest Monument
	["Ride south-west to {npc:239831} with the {item:238385} and pick up {quest:89038} for {area:1232}."] = "",
	-- {quest:89038} A Monumental Task · {item:238517} Mark of the Queen · {area:1232} Ravencrest Monument
	["{quest:89038}: {item:238517} at {area:1232}"] = "",

	-- Step 119: Pilot Xiggs Fuselighter
	-- {zone:1447} Azshara · {npc:8392} Pilot Xiggs Fuselighter · {item:10444} Standard Issue Flare Gun
	["Swim to the small island off the southern tip of {zone:1447}: if {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land."] = "",
	-- {quest:3461} Return to Tymor · {zone:1455} Ironforge
	["{quest:3461}: handed in on {zone:1455} arrival in 01-burning-steppes"] = "",

	-- Step 120: Pilot Xiggs Fuselighter: Return to Tymor
	-- {npc:8392} Pilot Xiggs Fuselighter
	["{npc:8392}: catch-up if 3449 was handed in before this guide"] = "",

	-- Step 121: Ravencrest Monument: Mark of the Queen
	-- {area:1232} Ravencrest Monument · {item:238517} Mark of the Queen · {npc:239831} Saria Fairmoon
	-- plural, as words: Spitelash Battlemasters = {npc:7885} Spitelash Battlemaster
	["Ride north-east to {area:1232} and loot the {item:238517} (clear a path to the monument first), then hand it back to {npc:239831} before finishing the Spitelash Battlemasters and Enchantresses at 53+."] = "",

	-- Step 122: Saria Fairmoon: Your Final Reward
	-- {npc:239831} Saria Fairmoon · {quest:89053} Your Final Reward · {npc:239822} Commander Truesong
	["Ride back north-west to {npc:239831}: she springs an ambush on {quest:89053}, then loot her knapsack beside camp for {npc:239822}."] = "",

	-- Step 123: Talrendis Point: Eldarath and Ill Tidings
	-- {area:3137} Talrendis Point · {quest:89470} Ill Tidings
	["{area:3137}: Eldarath and {quest:89470}"] = "",
	-- {area:3137} Talrendis Point · {quest:88809} Preserving Eldarath · {quest:89470} Ill Tidings · {npc:239822} Commander Truesong · {area:1232} Ravencrest Monument
	["Ride west to {area:3137} to turn in {quest:88809} and {quest:89470} to {npc:239822} so you tackle {area:1232} cleanly at 53+."] = "",

	-- Step 124: Ravencrest Monument: Reclaiming Ravencrest
	-- {area:1232} Ravencrest Monument · {npc:239822} Commander Truesong
	-- plural, as words: Spitelash Battlemasters = {npc:7885} Spitelash Battlemaster
	["Ride south-east to {area:1232} (now at 53+) to slay five Spitelash Battlemasters (53-54) and five Enchantresses (54-55) and nullify the three Naga Power Stones with {npc:239822}'s ward."] = "",

	-- Step 125: Ichor of Undeath
	-- {item:7972} Ichor of Undeath · {npc:7864} Lingering Highborne
	["{item:7972}: the {npc:7864}, about 10%"] = "{item:7972}: {npc:7864}, cerca del 10%",

	-- Step 126: Sanath Lim-yo: Magic Dust
	-- {npc:8395} Sanath Lim-yo
	["Ride west to {npc:8395}'s camp and get off your mount: he teleports you up to Xylem again."] = "",

	-- Step 128: The Temple of Zin-Malor
	-- {area:1223} Temple of Zin-Malor
	["The {area:1223}"] = "{area:1223}",
	-- {area:1223} Temple of Zin-Malor · {npc:8395} Sanath Lim-yo
	-- plural, as words: Spitelash Sirens = {npc:6195} Spitelash Siren
	["The Spitelash Sirens wander the ruins and the beach around the {area:1223}, just south of {npc:8395}. Only the Sirens carry the coral, not the Screamers."] = "Las sirenas Látigo de Ira deambulan por las ruinas y la playa alrededor de {area:1223}, justo al sur de {npc:8395}. Solo las sirenas llevan el coral, no las chillonas.",

	-- Step 129: Sanath Lim-yo: The Siren's Coral
	-- {npc:8395} Sanath Lim-yo
	["Back north to {npc:8395}'s camp at the foot of the cliff and get off your mount: he teleports you up to Xylem again."] = "Vuelve al norte hasta el campamento de {npc:8395}, al pie del acantilado, y bájate de la montura: te teletransporta otra vez hasta Xylem.",

	-- Step 130: Archmage Xylem: The Siren's Coral
	-- {npc:8395} Sanath Lim-yo
	["Back up through {npc:8395}'s teleport."] = "De vuelta arriba por el teletransporte de {npc:8395}.",
	-- {area:1417} Sunken Temple
	["Xylem's last task, Destroy Morphaz, is in the {area:1417}: skip it."] = "La última tarea de Xylem, Destruir a Morphaz, está en {area:1417}: sáltala.",

	-- Step 131: Ogtinc: Ichor hand-in
	-- {npc:8405} Ogtinc
	["{npc:8405}: Ichor hand-in"] = "",

	-- Step 132: Talrendis Point: Reclaiming Ravencrest hand-in
	-- {area:3137} Talrendis Point · {quest:88812} Reclaiming Ravencrest
	["{area:3137}: {quest:88812} hand-in"] = "",

	-- Step 133: Commander Truesong: The Head of the Serpent
	-- {npc:8408} Warlord Krellian · {area:1221} Ruins of Eldarath · {zone:1448} Felwood
	["Optional: {npc:8408} in the {area:1221} is level 55; take him on if you are 54+ or skip straight west into {zone:1448}."] = "",
	-- {npc:239822} Commander Truesong · {npc:8408} Warlord Krellian · {area:1221} Ruins of Eldarath
	["{npc:239822}: {npc:8408} in the {area:1221}"] = "",

	-- Step 134: Warlord Krellian
	-- {area:1221} Ruins of Eldarath · {npc:8408} Warlord Krellian
	["Optional: ride east into the {area:1221} and slay {npc:8408} (55) for his head."] = "",

	-- Step 135: Talrendis Point: The Head of the Serpent
	-- {npc:239822} Commander Truesong · {zone:1448} Felwood
	["Back west to {npc:239822} before riding west into {zone:1448}."] = "",

	-- Step 136: Into Felwood
	-- {zone:1448} Felwood
	["Into {zone:1448}"] = "",
	-- {area:3137} Talrendis Point · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2480} Jadefire Glen
	["Ride west from {area:3137} across {zone:1440} and north up the road into {zone:1448} to {area:2480}."] = "",

	-- Step 137: Ruins of Constellas: Xavathras
	-- {area:2481} Ruins of Constellas · {npc:9454} Xavathras · {quest:4421} The Corruption of the Jadefire
	["Ride north to the back of the {area:2481} around 32.2,67.1 for {npc:9454} (54), finishing {quest:4421}. Clear the stealthed Shadowstalkers around him first, then pull {npc:9454} alone at full health."] = "",

	-- Step 138: The Emerald Sanctuary
	-- {npc:9116} Eridan Bluewind · {quest:4421} The Corruption of the Jadefire · {quest:4906} Further Corruption · {area:2618} Jadefire Run · {area:1762} Felpaw Village · {npc:10648} Xavaric
	["Ride south to {npc:9116} at the Sanctuary to turn in {quest:4421} and take {quest:4906}: clear the satyrs at {area:2618} on your ride north to {area:1762}, and leave {npc:10648} (55) for your return at 57+."] = "",
	-- {quest:4906} Further Corruption · {npc:10648} Xavaric
	["{quest:4906}: clear the satyrs now; {npc:10648} (55) waits for 04-western-plaguelands"] = "",

	-- Step 139: Jadefire Run: satyrs
	-- {area:2618} Jadefire Run
	["{area:2618}: satyrs"] = "",
	-- {area:2618} Jadefire Run · {area:1762} Felpaw Village · {npc:10648} Xavaric
	["Ride north up the road to {area:2618} on your way to {area:1762} and clear the level 52-54 Jadefire satyrs; skip {npc:10648} (55) at the back of the camp until your return pass at 57+."] = "",

	-- Step 140: Felpaw Village
	-- {area:1762} Felpaw Village · {area:1769} Timbermaw Hold · {quest:86798} Timbermaw Reinforcements · {npc:11555} Gorn One Eye · {quest:87346} Chieftain Bloodmaw · {zone:1422} Western Plaguelands
	["Ride north up the road to {area:1762}, west of {area:1769}'s cave mouth. Hand {quest:86798} to {npc:11555} inside the tunnel, and hold {quest:87346} (level 55-56) for the {zone:1422} guide's return through {area:1769} at 56+.\nCareful: Den Watchers are level 53-54 and the Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%."] = "",

	-- Step 141: Deadwood Ritual Totem
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a {quest:8470} about one kill in thirty, and {npc:11558} just inside {area:1769} takes it. Below Neutral she refuses the quest: skip it."] = "",

	-- Step 142: Nafien
	-- {npc:11556} Salfa · {zone:1452} Winterspring
	["{npc:11556} stands at the {zone:1452} end of the tunnel"] = "{npc:11556} está en el extremo de {zone:1452} del túnel",

	-- Step 143: Nafien: Feathers
	-- {npc:15395} Nafien
	["{npc:15395}: Feathers"] = "",

	-- Step 144: Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["Step into the cave mouth of {area:1769}."] = "",

	-- Step 145: Kernda
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["{npc:11558} stands just inside the {area:1769} cave: she takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "",
	-- {npc:11558} Kernda
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: recorre esta zona: busca dentro del círculo del mapa",

	-- Step 146: Gorn One Eye: Timbermaw Reinforcements
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold · {quest:87346} Chieftain Bloodmaw
	["Hand Rageroar's letter to {npc:11555} inside {area:1769} and hold {quest:87346} for your return pass at 56+."] = "",
	-- {quest:87346} Chieftain Bloodmaw
	["{quest:87346}, worked on 04-western-plaguelands at 56+"] = "",

	-- Step 147: Meilosh
	-- {npc:11557} Meilosh · {npc:11558} Kernda · {quest:6031} Runecloth
	["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} only from Friendly with the Timbermaw; otherwise skip it."] = "",
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	-- was: ["{item:14047}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "{item:14047}, para {npc:11557}, si eres Amistoso con los Fauces de Madera"
	["{quest:6031}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "",
	-- {npc:11557} Meilosh
	["{npc:11557}; below ground"] = "{npc:11557}; bajo tierra",

	-- Step 148: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "Hacia {zone:1452}",
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Through {area:1769}'s tunnel to its {zone:1452} end."] = "Por el túnel de {area:1769} hasta su extremo de {zone:1452}.",

	-- Step 149: Salfa
	-- {npc:11556} Salfa · {zone:1452} Winterspring · {area:1769} Timbermaw Hold
	["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556} está justo en la salida a {zone:1452} del túnel de {area:1769}, por donde sales.",

	-- Step 150: Donova Snowden
	-- {npc:9298} Donova Snowden · {npc:10302} Krakle · {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge · {area:2255} Everlook · {quest:5250} Starfall
	["Ride on to {npc:9298}'s camp beside the hot springs: hand in {npc:10302}'s note and take {quest:4842} (worked at {area:2256} later in this guide), then ride east along the road for {area:2255} and {quest:5250} before clearing the Winterfall camp at 56+."] = "",
	-- {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["{quest:4842}: worked at {area:2256} later in this guide"] = "",

	-- Step 151: The road to Everlook: yeti furs
	-- {area:2255} Everlook
	["The road to {area:2255}: yeti furs"] = "",
	-- {area:2255} Everlook
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti
	["The Rogue Ice Thistles (53-55) live along the road east toward {area:2255}. The hills east of {area:2255} hold the higher Ice Thistle Yetis (55-56), Matriarchs and Patriarchs: hunt the Rogue Ice Thistles here along the road."] = "",
	-- {item:12366} Thick Yeti Fur
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{item:12366}, from the Rogue Ice Thistles"] = "{item:12366}, de los Cardo Nevado huidos",

	-- Step 152: Everlook
	-- {area:2255} Everlook · {quest:977} Are We There, Yeti? · {zone:1422} Western Plaguelands
	["Ride east into {area:2255}: hold {quest:977} part 2 (Matriarchs 56-58) for the {zone:1422} guide's {area:2255} pass at 56+."] = "",
	-- {npc:11755} Harlo Wigglesworth · {npc:10301} Jaron Stoneshaper · {area:2253} Starfall Village
	["{npc:11755}: for {npc:10301} in {area:2253}, just back up the road"] = "{npc:11755}: para {npc:10301} en {area:2253}, un poco más atrás en el camino",
	-- {npc:10431} Gregor Greystone · {zone:1428} Burning Steppes
	["{npc:10431}: keep it for the Plaguelands, after {zone:1428}; inside"] = "",

	-- Step 153: Starfall Village
	-- {area:2253} Starfall Village · {npc:11079} Wynd Nightchaser · {npc:10301} Jaron Stoneshaper
	["Ride back north-west to {area:2253} on its hill: {npc:11079} and {npc:10301} stand together."] = "Cabalga de vuelta al noroeste hasta {area:2253}, en su colina: {npc:11079} y {npc:10301} están juntos.",
	-- {quest:5250} Starfall
	["The relics are in the ruins just south of {quest:5250}"] = "Las reliquias están en las ruinas justo al sur de {quest:5250}",

	-- Step 154: The Ruins of Kel'Theril
	-- {npc:10304} Aurora Skycaller · {zone:1423} Eastern Plaguelands
	-- was: ["{npc:10304} in the {zone:1423} takes the four relic fragments, in the next guide."] = "{npc:10304}, en {zone:1423}, recibe los cuatro fragmentos de reliquia, en la siguiente guía."
	["{npc:10304} in the {zone:1423} takes the four relic fragments, in the Plaguelands guide."] = "",

	-- Step 155: Jaron Stoneshaper's camp
	-- {npc:10301} Jaron Stoneshaper
	["{npc:10301}'s camp"] = "El campamento de {npc:10301}",
	-- {npc:10301} Jaron Stoneshaper · {area:2245} Mazthoril · {quest:4861} Enraged Wildkin · {zone:1422} Western Plaguelands · {area:2255} Everlook
	["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it. Leave {quest:4861} (56-58 owlbeasts) for the {zone:1422} guide's {area:2255} pass at 56+."] = "",

	-- Step 156: Darkwhisper Gorge
	-- {area:2245} Mazthoril · {area:2256} Darkwhisper Gorge · {quest:4842} Strange Sources · {area:2249} Frostwhisper Gorge
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["Skirt the road south from {area:2245} to {area:2256}'s mouth for {quest:4842}, and turn back as soon as discovery ticks.\nCareful: Frostmaul Giants and Preservers (59-60, elite) flank {area:2249} and Hederine demons (59-60, elite) hold {area:2256}: stay at the mouth."] = "",
	-- {area:2256} Darkwhisper Gorge
	["Discover {area:2256}"] = "",

	-- Step 157: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {npc:11556} Salfa
	["Ride north-west back to {npc:9298} beside {area:2246} on your way to {npc:11556}."] = "",

	-- Step 158: Salfa: Winterfall Activity
	-- {npc:9298} Donova Snowden · {npc:11556} Salfa · {quest:5082} Threat of the Winterfall · {zone:1422} Western Plaguelands · {area:2255} Everlook
	["Ride north-west back past {npc:9298} to {npc:11556} at the tunnel mouth (hold {quest:5082} 5082 for the {zone:1422} guide's {area:2255}-to-{npc:9298} pass at 56+)."] = "",
	-- {area:2255} Everlook
	["Worked from {area:2255} on 04-western-plaguelands at 56+: keep it"] = "",

	-- Step 159: Sindrayl
	-- {area:493} Moonglade · {area:1769} Timbermaw Hold · {npc:10897} Sindrayl · {area:2361} Nighthaven
	["Take the {area:493} branch of {area:1769}'s tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn."] = "",

	-- Step 160: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "Vuela a {area:702}",
	-- {area:493} Moonglade · {area:702} Rut'theran Village · {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["Fly west from {area:493} to {area:702} for your final Kalimdor deliveries before hearthing to {zone:1455} for the {zone:1419} and {zone:1428}."] = "",

	-- Step 161: Rut'theran Village
	-- {area:702} Rut'theran Village · {npc:7916} Erelas Ambersky
	["The flight lands in {area:702}. {npc:7916} stands a short walk north-west of the flight master."] = "El vuelo aterriza en {area:702}. {npc:7916} está a un paseo corto al noroeste del maestro de vuelo.",
	-- {quest:979} Find Ranshalla · {area:2255} Everlook
	["{quest:979}: worked from {area:2255} on 04-western-plaguelands at 56+: keep it"] = "",

	-- Step 163: Erelas Ambersky: Moontouched Wildkin
	-- {zone:1448} Felwood · {quest:978} Moontouched Wildkin · {zone:1452} Winterspring · {zone:1422} Western Plaguelands · {zone:2482} Mount Hyjal
	["If you were under 52 on the {zone:1448} guide's stop, take {quest:978} now for your {zone:1452} pass on the {zone:1422} guide before {zone:2482}."] = "",
	-- {npc:7916} Erelas Ambersky · {zone:1452} Winterspring
	["{npc:7916}: feathers along {zone:1452}'s road on 04-western-plaguelands"] = "",

	-- Step 165: Herald Moonstalker
	-- {npc:10878} Herald Moonstalker
	["{npc:10878} stands by the Temple of the Moon."] = "{npc:10878} está junto al Templo de la Luna.",

	-- Step 166: Jenal: Un'Goro Soil
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave
	["{npc:9047} waits in the {area:1658}, west of the druids' building."] = "{npc:9047} espera en {area:1658}, al oeste del edificio de los druidas.",
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil
	["{npc:9047}, in the {area:1658}: {quest:3764}"] = "{npc:9047}, en {area:1658}: {quest:3764}",

	-- Step 168: Arch Druid Fandral Staghelm
	-- {area:1658} Cenarion Enclave · {npc:4217} Mathrengyl Bearwalker
	["Fandral stands at the top of the druids' building of the {area:1658}; {npc:4217}, next, is lower down inside it."] = "Fandral está en lo alto del edificio de los druidas de {area:1658}; {npc:4217}, a continuación, está más abajo dentro de él.",
	-- {npc:3516} Arch Druid Fandral Staghelm
	["{npc:3516}, upstairs"] = "{npc:3516}, en el piso de arriba",

	-- Step 169: Fandral: Morrowgrain Research
	-- {quest:3781} Morrowgrain Research
	["Fandral: {quest:3781}"] = "",

	-- Step 171: Mathrengyl Bearwalker
	-- {npc:4217} Mathrengyl Bearwalker · {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["After {npc:4217}, the next guide hearths straight back to {zone:1455} for the {zone:1419} and {zone:1428}."] = "",
	-- {npc:4217} Mathrengyl Bearwalker
	["{npc:4217}, upstairs"] = "{npc:4217}, arriba",
	-- {quest:6762} Rabine Saturna · {area:493} Moonglade · {zone:2482} Mount Hyjal
	["{quest:6762} in {area:493}: {zone:2482}'s {area:493} errand takes you to her; keep it"] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} has no druid trainer"] = "{zone:1455} no tiene instructor de druidas",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any Winterfall furbolg can drop the totem, about one kill in thirty: if the top-up did not bring one, keep killing them here until it drops, then right-click it."] = "Cualquier fúrbolg Nevada puede soltar el tótem, más o menos uno de cada treinta: si no te salió al completar nivel, sigue matándolos aquí hasta que caiga, luego haz clic derecho en él.",
	-- ["Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need) and a {quest:8471} (about one in thirty): right-click whichever drops. Keep the {item:14047} the furbolgs drop for Meilosh."] = "Cualquier fúrbolg de aquí puede soltar un {item:12771} (más o menos uno de cada diez: sale con las muertes que piden estas misiones) y un {quest:8471} (más o menos uno de cada treinta): haz clic derecho en el que caiga. Guarda el {item:14047} que sueltan los fúrbolgs para Meilosh.",
	-- ["Back into {area:1770}: the succubus {npc:9518} (56) waits on the way to its deepest chamber, with Trey Lightforge's remains beside her.\nCareful: {npc:9518} is level 56: clear the cultists around her first and fight her at full health."] = "De vuelta a {area:1770}: la súcubo {npc:9518} (56) espera de camino a su cámara más profunda, con los restos de Trey Lightforge a su lado.\nCuidado: {npc:9518} es de nivel 56: limpia primero a los sectarios a su alrededor y pelea con ella con la salud llena.",
	-- ["Back north through {area:1769}'s tunnel to {npc:9298}."] = "De vuelta al norte por el túnel de {area:1769} hasta {npc:9298}.",
	-- ["Back through the tunnel to {zone:1448} and south past {area:1998}: the {quest:5086} (53) roam the north-eastern tip of {area:1767}."] = "De vuelta por el túnel a {zone:1448} y al sur pasando {area:1998}: los {quest:5086} (53) rondan la punta noreste de {area:1767}.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs (56-57) and Patriarchs (57-58) carry the horns.\nCareful: take the Matriarchs at the edge of the hills, one at a time, and leave the Patriarchs: their horns drop from both."] = "De vuelta a las colinas: solo las Matriarcas (56-57) y los Patriarcas (57-58) Cardo Nevado llevan los cuernos.\nCuidado: ve por las Matriarcas Cardo Nevado en el borde de las colinas, de una en una, y deja a los Patriarcas: los cuernos caen de ambos.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs and Patriarchs carry the horns."] = "De vuelta a las colinas: solo las matriarcas y patriarcas Cardo Nevado llevan los cuernos.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs and Patriarchs carry the horns. Keep killing yetis until level 54: Harlo's wildkin quests are red before that."] = "De vuelta a las colinas: solo las Matriarcas Cardo Nevado ({npc:7459}) y los Patriarcas llevan los cuernos. Sigue matando yetis hasta el nivel 54: antes de eso, las misiones de lechúcicos de Harlo están en rojo.",
	-- ["Back to {npc:11053} at {area:3197}."] = "Regresa con {npc:11053} en {area:3197}.",
	-- ["Boat to {area:150}"] = "Barco a {area:150}",
	-- ["Careful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull."] = "Cuidado: los Caminantes ancestrales Troncoferro, élites de nivel 59, están entre {quest:5086}: encárgate de los Horrores en la punta noreste del campamento (alrededor de 50.6,22.4), de uno en uno, y busca un caminante antes de cada atracción.",
	-- ["Check the two outdoor Matriarchs (56) on the western slope of the yetis' hills. Leave the Patriarchs (57) and the cave alone. If you don't get both horns on this pass, skip the hunt and Umi's hand-in."] = "Revisa las dos matriarcas (56) que están al aire libre en la ladera oeste de las colinas de los yetis. Deja en paz a los patriarcas (57) y la cueva. Si no consigues los dos cuernos en esta pasada, omite la cacería y la entrega de Umi.",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "Cruza el sur del cráter hasta {npc:9619}, junto a la rampa.",
	-- ["Eastern Pylon and the crate"] = "Pilón del este y el cajón",
	-- ["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him; {npc:9618} stands just outside, on the way out east."] = "Vuela de {area:976} a {area:541}. {npc:9999}, el amigo de {npc:9997}, desapareció; {npc:8737} está al fondo del refugio, con {npc:9117} en la cueva detrás de él; {npc:9618} está justo afuera, de camino a la salida al este.",
	-- ["Fly to {area:271}"] = "Vuela a {area:271}",
	-- ["Fly to {area:3197}"] = "Vuela a {area:3197}",
	-- ["Follow the road east across the zone to the chapel."] = "Sigue el camino al este a través de la zona hasta la capilla.",
	-- ["Follow the road west to {npc:9298}'s camp beside the hot springs."] = "Sigue el camino al oeste hasta el campamento de {npc:9298}, junto a las aguas termales.",
	-- ["Follow the southern road east into the {area:139}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "Sigue el camino del sur al este hacia {area:139}; las ruinas de {area:2262} están al sur de él. El fantasma de {npc:10926} juega junto a la casa en ruinas del extremo sur.",
	-- ["Follow the southern road east into the {zone:1423}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "Sigue el camino del sur al este hacia {zone:1423}; las ruinas de {area:2262} están al sur de él. El fantasma de {npc:10926} juega junto a la casa en ruinas del extremo sur.",
	-- ["Follow {npc:9298}'s directions to the mouth of {area:2256}, past the Frostmaul giants: pass them one at a time."] = "Sigue las indicaciones de {npc:9298} hasta la entrada de {area:2256}, pasando a los gigantes Machacahielo: pásalos de uno en uno.",
	-- ["For Greta in {zone:1448}, later in this guide: keep it"] = "Para Greta en {zone:1448}, más adelante en esta guía: guárdala",
	-- ["For Kernda in {area:1769}: keep it"] = "Para Kernda en {area:1769}: guárdalo",
	-- ["For {npc:11558} in {area:1769}, later in this guide: keep it"] = "Para {npc:11558} en {area:1769}, más adelante en esta guía: guárdalo",
	-- ["Free Darrowshire Spirits: talk to them"] = "Libera Espíritus de Villa Darrow ({npc:11064}): habla con ellos",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}."] = "Los yetis Cardo Nevado viven en las colinas al sur de {area:2244}, y las Quimeras Viento Gélido ({npc:7448}), en el valle hacia {area:2255}.",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}.\nCareful: the Ice Thistle Yetis are 55-56 and the Chimaeras 55-57: take the Rogue Ice Thistles (53-55) and the Fledgling Chillwinds (53-55) at the edge of the hills, and leave the Chillwind Ravagers (57-59) alone."] = "Los yetis Cardo Nevado viven en las colinas al sur de {area:2244}, y las Quimeras Viento Gélido en el valle hacia {area:2255}.\nCuidado: los Yetis Cardo Nevado son de nivel 55-56 y las Quimeras de 55-57: ve por los Cardo Nevado huidos (53-55) y los Volantones Viento Gélido (53-55) en el borde de las colinas, y deja en paz a los Devastadores Viento Gélido (57-59).",
	-- ["Inside"] = "Adentro",
	-- ["Into {zone:1423}"] = "Hacia {zone:1423}",
	-- ["Its jars are filled on the {zone:1451} guide's Un'Goro visit: keep it"] = "Sus frascos se llenan en la visita a Un'Goro de la guía de {zone:1451}: guárdala",
	-- ["Keep it: Gregan in {zone:1444} brews the elixir later"] = "Guárdalo: Gregan prepara el elixir más adelante en {zone:1444}",
	-- ["Lead {npc:9999} north to {area:541}. When he faints, use {item:11804} on him to wake him."] = "Lleva a {npc:9999} al norte hasta {area:541}. Cuando se desmaye, usa {item:11804} en él para despertarlo.",
	-- ["Level 55 at {area:2246}"] = "Nivel 55 en {area:2246}",
	-- ["Level 55.05"] = "Nivel 55.05",
	-- ["Loot the horns from Ice Thistle Matriarchs"] = "Toma los cuernos de las matriarcas Cardo Nevado",
	-- ["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride.\nThe same road crosses the Rogue Ice Thistles' ground (about one in three drops a {item:12366} for Umi) and the Fledgling Chillwinds' (about one in five drops an {item:12444} for {npc:10468}): work both here, around the road's middle.\nCareful: both are 53-55: pull the lower ones and take them one at a time."] = "Las plumas Lunadón están en el suelo a lo largo de todo el camino al oeste hasta {npc:9298}, donde rondan las lechubestias pulgosas (53): recógelas mientras cabalgas.\nEl mismo camino cruza el terreno de los Cardo Nevado huidos (más o menos uno de cada tres suelta un {item:12366} para Umi) y el de los volantones Viento Gélido (más o menos uno de cada cinco suelta un {item:12444} para {npc:10468}): trabaja los dos aquí, alrededor de la mitad del camino.\nCuidado: los dos son de nivel 53-55: atrae a los de menor nivel y de uno en uno.",
	-- ["North-west out of the camp to {area:199}, west of Andorhal: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54)."] = "Sal del campamento al noroeste hacia {area:199}, al oeste de Andorhal: {npc:11075} (53) protege el caldero entre los Necrófagos farfullantes (54).",
	-- ["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the same ghost in {area:2262}."] = "En el camino al este de {area:3197}, la granja de {npc:10927} está en {area:197}: su misión {quest:5142} va al mismo fantasma de {area:2262}.",
	-- ["On {npc:10978}, by the inn"] = "Sobre {npc:10978}, junto a la posada",
	-- ["Optional: {area:1417}"] = "Opcional: {area:1417}",
	-- ["Pestlezugg's next task, Pawn Captures Queen, sends you back to the {npc:10041} in the {area:540}: skip it."] = "La siguiente tarea de Pestlezugg, El señuelo atrapa a la reina, te manda de vuelta con la {npc:10041} en {area:540}: omítela.",
	-- ["Pick up the supplies around the wagon and take {npc:10301}'s amulet back from the owlbeasts nearby."] = "Recoge los suministros alrededor de la carreta y recupera el amuleto de {npc:10301} de las lechubestias cercanas.",
	-- ["Pristine Yeti Horns"] = "Cuernos prístinos de yeti ({item:12367})",
	-- ["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "Puricorazón, Dumah, Puño de Valor y MacDonnell están en el centro del campamento, junto al maestro de vuelo.",
	-- ["Ride back north up the valley and west along the road to the tunnel at {zone:1452}'s western end, where Salfa stands. Walk into {area:1769} and take the {area:493} branch of the tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn. The next guide flies on from here."] = "Cabalga de vuelta al norte valle arriba y al oeste por el camino hasta el túnel del extremo oeste de {zone:1452}, donde está Salfa. Entra en {area:1769} y toma el ramal del túnel hacia {area:493}, que baja hasta {area:493}. {npc:10897}, el maestro de vuelo de {area:493}, está al sur del lago, fuera de {area:2361}: aprende la ruta de vuelo con él. La maestra de vuelo de {area:2361} solo lleva druidas, desde su diálogo, y no tiene ruta de vuelo que aprender. La siguiente guía sigue en vuelo desde aquí.",
	-- ["Ride back south-east to the Sanctuary."] = "Cabalga de vuelta al sureste hasta el Santuario.",
	-- ["Ride east along the road to {area:2255}."] = "Cabalga al este por el camino hasta {area:2255}.",
	-- ["Ride east to {area:537}, climb it and use {npc:10541} at the lava vents near the top."] = "Cabalga al este hasta {area:537}, súbela y usa {npc:10541} en las grietas de lava cerca de la cima.",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "Cabalga al norte por el lado este hasta la meseta de los gorilas. {npc:9622}, un gorila de nivel 55, está en su cueva más profunda: limpia antes los gorilas de la boca de la cueva.",
	-- ["Ride north out of {area:415} into {zone:1448} to the {area:2479}, the druids' camp by the road."] = "Cabalga al norte saliendo de {area:415} hasta {zone:1448}, a {area:2479}, el campamento de los druidas junto al camino.",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby."] = "Cabalga al norte hasta {area:2627}. {npc:12384} vive en la choza en ruinas, y su libro de recibos está en la posada en ruinas cercana.",
	-- ["Ride north up the road to the cave mouth of {area:1769}."] = "Cabalga al norte por el camino hasta la entrada de la cueva de {area:1769}.",
	-- ["Ride north up the valley, past {area:2255}, to {area:2253}."] = "Cabalga al norte valle arriba, pasando {area:2255}, hasta {area:2253}.",
	-- ["Ride north-west back to the village."] = "Cabalga al noroeste de vuelta a la aldea.",
	-- ["Ride on to {npc:9298}'s camp beside the hot springs."] = "Sigue hasta el campamento de {npc:9298}, junto a las aguas termales.",
	-- ["Ride south from the cave to {area:1998}, the night elves' camp on the road."] = "Cabalga al sur desde la cueva hasta {area:1998}, el campamento de los elfos de la noche en el camino.",
	-- ["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "Cabalga al sureste valle abajo hasta la caja dañada de {npc:10301} en la nieve, en {area:2245}, con su carreta destrozada justo al este.",
	-- ["Ride south-east from {area:2255} down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "Cabalga al sureste desde {area:2255} valle abajo hasta la caja dañada de {npc:10301} en la nieve, en {area:2245}, con su carreta destrozada justo al este.",
	-- ["Ride west along the road to the night elf village."] = "Cabalga al oeste por el camino hasta la aldea de los elfos de la noche.",
	-- ["Ride west along the road to {npc:10301}."] = "Cabalga al oeste por el camino hasta {npc:10301}.",
	-- ["Scare {npc:10978} with {item:12928}"] = "Asusta a {npc:10978} con {item:12928}",
	-- ["Short of level 54 after the yetis? Running the {area:1417} (50-54) instead of grinding gets you there faster in a group. Come back to {area:2255} afterwards."] = "¿Te falta para el nivel 54 después de los yetis? Hacer {area:1417} (50-54) en grupo en vez de matar bichos te lleva ahí más rápido. Luego vuelve a {area:2255}.",
	-- ["Still short of Thick Yeti Furs or Uncracked Chillwind Horns? The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road west of {area:2255}, toward {npc:9298}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "¿Todavía te faltan pelajes de yeti gruesos o cuernos de quimera Orvallo? Los Cardo Nevado huidos y los volantones Viento Gélido (los dos de 53-55) viven a lo largo del camino al oeste de {area:2255}, hacia {npc:9298}. En las colinas al este de {area:2255} solo hay yetis Cardo Nevado (55-56), matriarcas y patriarcas, y quimeras (55-57) y devastadores (57-59) Viento Gélido: no caces ahí los pelajes y los cuernos.",
	-- ["Tar Beasts wallow in the {area:538}; the fire elementals of {area:537} in the middle carry the ash; the Gorishi wasps of the {area:540} in the south carry the gland. Every creature in the crater can drop {item:11018}.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "Las bestias de alquitrán se revuelcan en {area:538}; los elementales de fuego de {area:537}, en el centro, llevan la ceniza; las avispas Gorishi de {area:540}, en el sur, llevan la glándula. Cualquier criatura del cráter puede soltar {item:11018}.\nCuidado: Las obreras Gorishi que bajan del 45% de salud tienen un 50% de probabilidad de pedir ayuda a los aliados a menos de 25 m.",
	-- ["The Deadwood cauldron in {area:1762}, at the {zone:1448} end of the tunnel"] = "El caldero Muertobosque de {area:1762}, en el extremo de {zone:1448} del túnel",
	-- ["The Deadwood cauldron in {zone:1448}: keep it"] = "La Caldera de Muertobosque en {zone:1448}: guárdalo",
	-- ["The Deadwood cauldron stands at the top of {area:1762}, just west of the cave mouth."] = "El caldero Muertobosque está en lo alto de {area:1762}, justo al oeste de la entrada de la cueva.",
	-- ["The Scourge around {area:2264}, west of the chapel, drop both kinds of Scourgestone; Darrowshire Spirits rise from them: talk to each one to free it."] = "La Plaga alrededor de {area:2264}, al oeste de la capilla, suelta ambos tipos de Piedra de la Plaga; de ellos surgen Espíritus de Villa Darrow ({npc:11064}): habla con cada uno para liberarlo.",
	-- ["The Scourge around {area:2264}, west of the chapel, drop both kinds of Scourgestone; Darrowshire Spirits rise from them: talk to each one to free it.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "La Plaga alrededor de {area:2264}, al oeste de la capilla, suelta las dos clases de piedras de la Plaga; de ellos surgen espíritus de Villa Darrow: habla con cada uno para liberarlo.\nCuidado: {npc:10411} se vuelve invisible fuera de combate y llama a gárgolas Alarroca en cuanto empieza una pelea. Solo existen 3 y reaparecen cada 15 min.",
	-- ["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "Las Bestias de alquitrán y los Señores del alquitrán se revuelcan en {area:538}, al sur del refugio, de camino al cráter.",
	-- ["The Winterfall camp"] = "El campamento Nevada",
	-- ["The Winterfall furbolg village lies east of {area:2255}: Shaman (56-57), Den Watchers (55-56) and Ursa (57-58), all above you. Kill the Shaman first, they heal, and pull from the edge. {npc:10738} in the cave at the back is elite: stay out."] = "La aldea de los fúrbolgs Nevada está al este de {area:2255}: Chamanes (56-57), Vigías del cubil (55-56) y Ursas (57-58), todos por encima de ti. Mata primero a los Chamanes, que curan, y atrae desde el borde. {npc:10738}, en la cueva del fondo, es élite: no entres.",
	-- ["The crater"] = "El cráter",
	-- ["The next guide starts here and flies to {area:3197}."] = "La siguiente guía empieza aquí y vuela a {area:3197}.",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "El pilón está en los acantilados del este, sobre la guarida de {npc:9684}; el {item:11113} de la expedición está en el campamento abandonado de la jungla del este.",
	-- ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "El pilón está en la ladera al este del refugio. Los {npc:9166} vuelan en círculos por las laderas a su alrededor: cuentan para {npc:9997}.\nCuidado: {npc:6584} (60), un demosaurio raro, recorre el oeste del cráter alrededor de 27,46: si te lo cruzas, aléjate cabalgando.",
	-- ["The road to {area:2255}: furs and horns"] = "El camino a {area:2255}: pelajes y cuernos",
	-- ["The road west: feathers, furs and horns"] = "El camino al oeste: plumas, pelajes y cuernos",
	-- ["The ruins lie around the frozen lake south of {area:2253}. Pick up the four relic fragments lying in the ruins and the Moontouched Feathers on the ground where the wildkin roam."] = "Las ruinas rodean el lago helado al sur de {area:2253}. Recoge los cuatro fragmentos de reliquia que hay en las ruinas y las Plumas Lunadón ({item:12383}) del suelo, donde rondan los lechúcicos.",
	-- ["The ruins lie around the frozen lake south of {area:2253}. Pick up the four relic fragments lying in the ruins: {npc:10304} in the {zone:1423} takes them, on the next guide."] = "Las ruinas rodean el lago helado al sur de {area:2253}. Recoge los cuatro fragmentos de reliquia que hay en las ruinas: {npc:10304}, en {zone:1423}, los recibe en la siguiente guía.",
	-- ["The three pieces of the doll lie in the ruined houses of {area:2262}; picking one up can call out ghosts. Combine them into the doll."] = "Las tres piezas de la muñeca están en las casas en ruinas de {area:2262}; recoger una puede atraer fantasmas. Combínalas para formar la muñeca.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten) and, rarely, a {quest:8471}: right-click whichever drops. Keep the {quest:6031} the furbolgs drop for Meilosh."] = "El campamento Nevada del oeste está en las colinas entre {npc:11556} y {npc:9298}. Cualquier fúrbolg de aquí puede soltar un {item:12771} (uno de cada diez, más o menos) y, rara vez, un {quest:8471}: haz clic derecho en lo que suelte. Guarda el {quest:6031} que sueltan los fúrbolgs para Meilosh.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need) and a {quest:8471} (about one in thirty: it comes within the top-ups): right-click whichever drops. Keep the {item:14047} the furbolgs drop for Meilosh.\nThe rest of {zone:1452}'s work is level 55-58: stay on this camp until level 54, so your first kills also count for {npc:9298} and {npc:11556}."] = "El campamento Nevada del oeste está en las colinas entre {npc:11556} y {npc:9298}. Cualquier fúrbolg de aquí puede soltar un {item:12771} (más o menos uno de cada diez: sale con las muertes que piden estas misiones) y un {quest:8471} (más o menos uno de cada treinta: sale con las muertes para completar nivel): haz clic derecho en el que caiga. Guarda el {item:14047} que sueltan los fúrbolgs para Meilosh.\nEl resto del trabajo de {zone:1452} es de nivel 55-58: quédate en este campamento hasta el nivel 54, así tus primeras muertes también cuentan para {npc:9298} y {npc:11556}.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Top up here first to level 55 on its Pathfinders (53-54) at the camp's edge: the Den Watchers inside are 55-56. Killing them raises your Timbermaw reputation and fills your bags with {item:14047} for Meilosh. Or, with a group, run {area:1584} or {area:2577} instead."] = "El campamento Nevada del oeste está en las colinas entre {npc:11556} y {npc:9298}. Primero completa aquí hasta el nivel 55 con sus Rastreadores (53-54) en el borde del campamento: los Vigías del cubil de adentro son de nivel 55-56. Matarlos sube tu reputación con los Fauces de Madera y te llena las bolsas de {item:14047} para Meilosh. O, en grupo, haz {area:1584} o {area:2577}.",
	-- ["The western Winterfall camp sits in the hills between {npc:9298} and the tunnel. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need): right-click it. They also drop Winterfall Ritual Totems (about one in thirty) and {item:14047}, which only matter if you are Neutral (the totem) or Friendly ({npc:11557}'s {item:14047}) with the Timbermaw: keep them then.\nCareful: the Pathfinders are 53 and the Totemics 54, but the Den Watchers inside the camp are 55: take the camp from its edge and pull one at a time."] = "El campamento Nevada del oeste está en las colinas entre {npc:9298} y el túnel. Cualquier fúrbolg de aquí puede soltar un {item:12771} (más o menos uno de cada diez: cae dentro de las muertes que piden estas misiones): haz clic derecho sobre él. También sueltan tótems de ritual Nevada (más o menos uno de cada treinta) y {item:14047}, que solo importan si eres Neutral (el tótem) o Amistoso (el {item:14047} de {npc:11557}) con los Fauces de Madera: entonces guárdalos.\nCuidado: los abrecaminos son de nivel 53 y los totémicos de 54, pero los vigías del cubil dentro del campamento son de 55: toma el campamento desde su borde y atráelos de uno en uno.",
	-- ["The western Winterfall furbolgs drop the beads."] = "Los fúrbolgs Nevada del oeste sueltan las cuentas.",
	-- ["The {area:2247}"] = "{area:2247}",
	-- ["The {quest:5086}"] = "{quest:5086}",
	-- ["The {quest:5086} are just back through the tunnel, in {zone:1448}"] = "Los {quest:5086} están justo al volver por el túnel, en {zone:1448}",
	-- ["The {quest:5087} (57) carry their crates along the road between {area:2246} and {zone:1448}'s tunnel.\nCareful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with {spell:5384}, and they then gather by the lake so you can take the next quest.\nCareful: the {quest:5087} are 57, over you here: pull one at a time, away from the camp."] = "Los {quest:5087} (57) llevan sus cajas por el camino entre {area:2246} y el túnel de {zone:1448}.\nCuidado: al entregarla aparecen tres o cuatro emboscadores Nevada de nivel 56-57 que te atacan; puedes escapar de ellos montado, en sigilo o con {spell:5384}, y luego se juntan junto al lago para que puedas tomar la siguiente misión.\nCuidado: los {quest:5087} son de nivel 57, por encima de ti aquí: atráelos de uno en uno, lejos del campamento.",
	-- ["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448}."] = "Por el túnel de {area:1769}, justo al norte de {npc:9298}, hasta {zone:1448}.",
	-- ["To {zone:1455}"] = "A {zone:1455}",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need, one of them drops the {quest:8471}, and they fill your bags with the thirty Runecloth Meilosh asks for."] = "Completa aquí hasta el nivel 55.05 antes de las entregas de {area:2255}: te llevan al nivel 56. Mata a los fúrbolgs Nevada acampados junto a {area:2246} (rastreadores, totémicos, vigías del cubil): matarlos sube tu reputación con los Fauces de Madera, que necesitan las misiones de aquí y el paso por {area:1769}, uno de ellos suelta {quest:8471}, y te llenan las bolsas con los treinta paños de runas que pide Meilosh.",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need, one of them drops the {quest:8471}, and they fill your bags with the thirty Runecloth Meilosh asks for. Or, with a group, run {area:1584} or {area:2577} instead."] = "Completa aquí hasta el nivel 55.05 antes de las entregas de {area:2255}: te llevan al nivel 56. Mata a los fúrbolgs Nevada acampados junto a {area:2246} (rastreadores, totémicos, vigías del cubil): matarlos sube tu reputación con los Fauces de Madera, que necesitan las misiones de aquí y el paso por {area:1769}, uno de ellos suelta {quest:8471}, y te llenan las bolsas con los treinta paños rúnicos que pide Meilosh. O, en grupo, haz {area:1584} o {area:2577}.",
	-- ["Umi's next task scares three goblins in {area:2255}, {area:976} and Un'Goro, behind the route now: skip it."] = "La siguiente tarea de Umi asusta a tres goblins en {area:2255}, {area:976} y Un'Goro, ya detrás de la ruta: omítela.",
	-- ["Wait a moment for {npc:9116}"] = "Espera un momento a {npc:9116}",
	-- ["Walk through {area:1769} to {zone:1448} and fly on to the Eastern Kingdoms ({area:442}, the boat to {area:150}). Fly to {area:271} and ride north up the road through Alterac to {area:3197}."] = "Atraviesa {area:1769} hasta {zone:1448} y sigue volando hacia los Reinos del Este ({area:442}, el barco a {area:150}). Vuela a {area:271} y cabalga al norte por el camino a través de Alterac hasta {area:3197}.",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there at 47, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "Tu Piedra de hogar no está vinculada a {zone:1455} (la guía de {zone:1425} te vincula allí a nivel 47, y esta guía sale de {zone:1452} a través de allí): vincúlate en {area:2255}, para los viajes de vuelta al pueblo.",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "Tu Piedra de hogar no está vinculada a {zone:1455} (la guía de {zone:1425} te vincula allí, y esta guía sale de {zone:1452} a través de allí): vincúlate en {area:2255}, para los viajes de vuelta al pueblo.",
	-- ["Your Hearthstone is still set at {zone:1455}: from there the gryphon to {area:3197} is about ten minutes quicker than {area:2255}'s flight to Theramore and the boat."] = "Tu Piedra de hogar sigue vinculada a {zone:1455}: desde allí, el grifo a {area:3197} es unos diez minutos más rápido que el vuelo de {area:2255} a Isla Theramore y el barco.",
	-- ["Zaeldarr is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "Zaeldarr es élite: se recomienda ir en grupo. Espera en el fondo de {area:2261}, la cripta del suroeste de la zona.",
	-- ["grind on {npc:7442}"] = "farmea {npc:7442}",
	-- ["grind on {npc:7460} at the {area:2247}, {zone:1452}"] = "mata {npc:7460} en {area:2247}, {zone:1452}",
	-- ["{area:150} flight master"] = "Maestro de vuelo de {area:150}",
	-- ["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell."] = "{area:1770} está lleno de enemigos del Consejo de la Sombra de nivel 53-55 en grupos grandes y enlazados, muchos con aturdimientos. Los tejeoscuros, brujos y ejecutores sueltan la {item:13140} más o menos una vez cada treinta muertes, y abre la celda de {npc:11018}.",
	-- ["{area:1770} is the cave at the back of {area:1763}, west of the road. Use the {item:12906} on the four braziers inside.\nCareful: Shadow Council mobs of level 53-55 fill the cave and often come in large linked groups, many with stuns: pull at the edge of each group and fight one pack at a time.\nThe Jaedenar Darkweavers, Warlocks and Enforcers in here drop a {item:13140}, about one kill in thirty: keep killing them until it drops. It opens the cell of {npc:11018}, the night elf held in the cave."] = "{area:1770} es la cueva del fondo de {area:1763}, al oeste del camino. Usa el {item:12906} en los cuatro braseros de adentro.\nCuidado: la cueva está llena de enemigos del Consejo de la Sombra de nivel 53-55, que suelen venir en grandes grupos vinculados, muchos con aturdimientos: atráelos desde el borde de cada grupo y pelea con un grupo a la vez.\nLos tejeoscuros, brujos y déspotas Jaedenar de aquí sueltan una {item:13140}, más o menos una vez de cada treinta: sigue matándolos hasta que caiga. Abre la celda de {npc:11018}, la elfa de la noche prisionera en la cueva.",
	-- ["{area:1942}: kill these as you meet them"] = "{area:1942}: mata a estos según te los encuentres",
	-- ["{area:199} cauldron"] = "Caldero de {area:199}",
	-- ["{area:2246}: kill these as you meet them"] = "{area:2246}: mata a estos según te los encuentres",
	-- ["{area:2247}: kill these as you meet them"] = "{area:2247}: mata a estos según te los encuentres",
	-- ["{area:2255} first, then Un'Goro, then {zone:1448} and {zone:1452} again."] = "Primero {area:2255}, luego Un'Goro y después de nuevo {zone:1448} y {zone:1452}.",
	-- ["{area:2255} flight master"] = "Maestro de vuelo de {area:2255}",
	-- ["{area:2255}'s inn"] = "La posada de {area:2255}",
	-- ["{area:489} flight master"] = "Maestro de vuelo de {area:489}",
	-- ["{item:11515}, from the same cultists: {npc:9528} takes six by the Sanctuary if you did Cleansing Felwood"] = "{item:11515}, de los mismos sectarios: {npc:9528} recibe seis junto al Santuario si hiciste Purificación de Frondavil",
	-- ["{item:12383}, 110 yd north"] = "{item:12383}, 110 m al norte",
	-- ["{item:12444}, from the Fledgling Chillwinds"] = "{item:12444}, de los volantones Viento Gélido",
	-- ["{item:12771}, a rare drop"] = "{item:12771}, botín poco común",
	-- ["{item:12886}; inside"] = "{item:12886}; adentro",
	-- ["{item:12888}; inside"] = "{item:12888}; adentro",
	-- ["{item:14047}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "{item:14047}, para {npc:11557}, si eres Amistoso con los Fauces de Madera",
	-- ["{item:15785}; below ground"] = "{item:15785}; bajo tierra",
	-- ["{npc:10301}'s supplies"] = "Los suministros de {npc:10301}",
	-- ["{npc:10304} in the {zone:1423} takes the four relic fragments, in the next guide."] = "{npc:10304}, en {zone:1423}, recibe los cuatro fragmentos de reliquia, en la siguiente guía.",
	-- ["{npc:10431}: keep both for the Plaguelands"] = "{npc:10431}: guarda ambas para las Tierras de la Peste",
	-- ["{npc:10431}: keep both for the Plaguelands; inside"] = "{npc:10431}: guarda las dos para las Tierras de la Peste; adentro",
	-- ["{npc:10431}: keep it for the Plaguelands, on the next guide; inside"] = "{npc:10431}: guárdala para las Tierras de la Peste, en la siguiente guía; adentro",
	-- ["{npc:10431}: keep it for the Plaguelands; inside"] = "{npc:10431}: guárdala para las Tierras de la Peste; adentro",
	-- ["{npc:10739} stands by the farm at the {area:202}, on the road east to the {zone:1423}."] = "{npc:10739} está junto a la granja de {area:202}, en el camino al este hacia {zone:1423}.",
	-- ["{npc:10838}: the watchtowers are in Andorhal, keep it"] = "{npc:10838}: las atalayas están en Andorhal, guárdala",
	-- ["{npc:10926}'s doll"] = "La muñeca de {npc:10926}",
	-- ["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}: guárdala para {area:2262}",
	-- ["{npc:10978}: {npc:7583} and {npc:10977} come later"] = "{npc:10978}: {npc:7583} y {npc:10977} vienen después",
	-- ["{npc:11020}, below ground"] = "{npc:11020}, bajo tierra",
	-- ["{npc:11038}: Zaeldarr is a level 54 elite"] = "{npc:11038}: Zaeldarr es un élite de nivel 54",
	-- ["{npc:11038}: {npc:12250} is a level 54 elite"] = "{npc:11038}: {npc:12250} es un élite de nivel 54",
	-- ["{npc:11053}: the cauldron is at {area:200}, keep it"] = "{npc:11053}: el caldero está en {area:200}, guárdala",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "La siguiente tarea de {npc:11063}, en {area:2264}, transcurre entre la Plaga de nivel 57-60: omítela.",
	-- ["{npc:11118}: the last guide binds here, so this usually ticks at once"] = "{npc:11118}: la guía anterior te vincula aquí, así que esto suele marcarse de inmediato",
	-- ["{npc:11556} guards the mouth of {area:1769}, north-west of {npc:9298}."] = "{npc:11556} vigila la entrada de {area:1769}, al noroeste de {npc:9298}.",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556} está justo en la salida a {zone:1452} del túnel de {area:1769}, por donde sales.",
	-- ["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} from Friendly with the Timbermaw; the reputation guide gets you there."] = "{npc:11557}, justo dentro de la cueva junto a {npc:11558}, recibe treinta {quest:6031} desde Amistoso con los Fauces de Madera; la guía de reputación te lleva hasta ahí.",
	-- ["{npc:11558} stands just inside the {area:1769} cave: she needs Neutral with the Timbermaw; the reputation guide gets you there."] = "{npc:11558} está justo dentro de la cueva de {area:1769}: necesita Neutral con los Fauces de Madera; la guía de reputación te lleva hasta ahí.",
	-- ["{npc:11558} takes the totem; the quest needs Neutral with the Timbermaw; the reputation guide gets you there."] = "{npc:11558} recibe el tótem; la misión necesita Neutral con los Fauces de Madera; la guía de reputación te lleva hasta ahí.",
	-- ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}: las termitas vienen después, en {area:2627}",
	-- ["{npc:11629}: keep it for {area:2262}"] = "{npc:11629}: guárdala para {area:2262}",
	-- ["{npc:11629}: keep it for {area:2262}; inside"] = "{npc:11629}: guárdala para {area:2262}; adentro",
	-- ["{npc:11754} walks around {area:2255}: look inside the circle on the map"] = "{npc:11754} recorre {area:2255}: busca dentro del círculo del mapa",
	-- ["{npc:12250} is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "{npc:12250} es élite: se recomienda ir en grupo. Espera en el fondo de {area:2261}, la cripta del suroeste de la zona.",
	-- ["{npc:8496}, inside"] = "{npc:8496}, adentro",
	-- ["{npc:8496}: the ash is in Un'Goro; inside"] = "{npc:8496}: la ceniza está en Un'Goro; adentro",
	-- ["{npc:9116} stands inside, in the {area:2479}."] = "{npc:9116} está dentro, en {area:2479}.",
	-- ["{npc:9116}'s next task, Silver Heart, sends you to the Irontree Stompers in the north and back here: skip it."] = "La siguiente tarea de {npc:9116}, Corazón de plata, te manda a los vapuleadores Troncoferro del norte y de vuelta aquí: omítela.",
	-- ["{npc:9116}'s next task, {npc:222647}, ends with {npc:3848} at {area:2358}, south of the route once {zone:1448} is done: skip it."] = "La siguiente tarea de {npc:9116}, {npc:222647}, termina con {npc:3848} en {area:2358}, al sur de la ruta una vez terminada {zone:1448}: omítela.",
	-- ["{npc:9116}'s next task, {quest:4261}, ends with {npc:3848} at {area:2358}, south of the route once {zone:1448} is done: skip it."] = "La siguiente tarea de {npc:9116}, {quest:4261}, termina con {npc:3848} en {area:2358}, al sur de la ruta una vez terminada {zone:1448}: omítela.",
	-- ["{npc:9517}; below ground"] = "{npc:9517}; bajo tierra",
	-- ["{npc:9518}, below ground"] = "{npc:9518}, bajo tierra",
	-- ["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards (from both trips into {area:1770}) on the spot."] = "{npc:9528} está en las ruinas un poco más abajo por el camino desde el Santuario: recibe ahí mismo los seis fragmentos de alma corruptos (de las dos entradas a {area:1770}).",
	-- ["{npc:9616} works in the {object:32356}: hand him {zone:1448}'s ooze jars now, on your way through."] = "{npc:9616} trabaja en {object:32356}: entrégale ahora los frascos de moco de {zone:1448}, de paso.",
	-- ["{npc:9619} camps at the foot of the ramp into the crater."] = "{npc:9619} acampa al pie de la rampa de entrada al cráter.",
	-- ["{npc:9684} is level 56, a level or two above you here, and raptors surround his lair."] = "{npc:9684} es de nivel 56, uno o dos niveles por encima de ti aquí, y hay raptores alrededor de su guarida.",
	-- ["{npc:9684}'s lair lies in the jungle north of {npc:9619}, below the eastern cliffs: use {item:11568} there.\nCareful: {npc:9684} is level 56, a level or two over you here: start at full health, and clear the raptors around the lair first."] = "La guarida de {npc:9684} está en la jungla al norte de {npc:9619}, bajo los acantilados del este: usa la {item:11568} ahí.\nCuidado: {npc:9684} es de nivel 56, uno o dos por encima de ti aquí: empieza con la salud llena y limpia primero los raptores alrededor de la guarida.",
	-- ["{npc:9860}, below ground"] = "{npc:9860}, bajo tierra",
	-- ["{npc:9861} and {npc:9860} guard {npc:9517} in {area:1770}'s deepest chamber, just past {npc:9518}.\nCareful: The three bosses fight as a group. Kill the nearby mobs first so you don't pull extra enemies."] = "{npc:9861} y {npc:9860} custodian a {npc:9517} en la cámara más profunda de {area:1770}, justo pasando a {npc:9518}.\nCuidado: los tres jefes pelean juntos. Mata primero a los enemigos cercanos para no atraer enemigos de más.",
	-- ["{npc:9861}, below ground"] = "{npc:9861}, bajo tierra",
	-- ["{object:175894}, inside"] = "{object:175894}, adentro",
	-- ["{quest:5085}: {npc:9298}, on this guide's {zone:1452} loop: keep it"] = "{quest:5085}: {npc:9298}, en el recorrido por {zone:1452} de esta guía: guárdala",
	-- ["{quest:5152}, in the {area:28}: keep it"] = "{quest:5152}, en {area:28}: guárdala",
	-- ["{quest:5152}, in the {zone:1422}: keep it"] = "{quest:5152}, en {zone:1422}: guárdala",
	-- ["{quest:5242} is a group quest at this level: {npc:9861} (52), {npc:9860} (54) and {npc:9517} (57) fight together at the back of {area:1770}. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:5242} es una misión de grupo a este nivel: {npc:9861} (52), {npc:9860} (54) y {npc:9517} (57) pelean juntos al fondo de {area:1770}. Se recomienda ir en grupo; busca gente con quien hacerla. Omítela si vas solo.",
	-- ["{quest:6031}, for Meilosh later"] = "{quest:6031}, para Meilosh más adelante",
	-- ["{quest:8471}, a rare drop"] = "{quest:8471}, botín poco común",
	-- ["{quest:980}' follow-up, Strange Sources, is at {area:2256}'s mouth among elite giants and Hederine: skip it."] = "La continuación de {quest:980}, Fuentes extrañas, está en la entrada de {area:2256} entre gigantes élite y Hederine: omítela.",
	-- ["{zone:1452}: kill these as you meet them"] = "{zone:1452}: mata a estos según te los encuentres",
	-- ["{zone:1455} flight master"] = "Maestro de vuelo de {zone:1455}",
	-- ["{zone:1455} inn"] = "Posada de {zone:1455}",
}
