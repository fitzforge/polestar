-- Turkish (trTR): the guide forever/alliance/50-60/03-winterspring (forever/alliance/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1448} Felwood · {zone:1447} Azshara · {zone:1452} Winterspring · {area:493} Moonglade · {zone:1457} Darnassus
	["{zone:1448} and Un'Goro first, then one unified {zone:1447} sweep, {zone:1448}, {zone:1452}, {area:493} and {zone:1457}."] = "",

	-- Step 1: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "{area:2255}'a uç",

	-- Step 2: Everlook
	-- {area:2255} Everlook · {npc:11754} Meggi Peppinrocker
	["The flight lands in {area:2255}: {npc:11754} and Umi stand around the town before you ride west."] = "Uçuş {area:2255}'ta iner: batıya gitmeden önce {npc:11754} ve Umi kasabanın içinde duruyor.",
	-- {npc:11754} Meggi Peppinrocker · {npc:9298} Donova Snowden · {area:2255} Everlook
	["{npc:11754}, for {npc:9298}: walks around {area:2255}, look inside the circle on the map"] = "{npc:11754}, {npc:9298} için: {area:2255} çevresinde dolaşıyor, haritadaki dairenin içine bak",
	-- {npc:10305} Umi Rumplesnicker
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{npc:10305}: the Rogue Ice Thistles on the road west carry the furs"] = "{npc:10305}: postlar batıya giden yoldaki Rogue Ice Thistle'larda",

	-- Step 3: The road west: feathers
	["The road west: feathers"] = "",
	-- {npc:9298} Donova Snowden
	-- plural, as words: Moontouched Feathers = {item:12383} Moontouched Feather · Ragged Owlbeasts = {npc:7450} Ragged Owlbeast · Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride. Leave the Rogue Ice Thistles and Fledgling Chillwinds for the return pass at 54+."] = "",

	-- Step 4: Donova Snowden
	-- {npc:9298} Donova Snowden
	["{npc:9298} camps beside the hot springs at the western end of the road."] = "{npc:9298}, yolun batı ucundaki kaplıcaların yanında kamp kurmuş.",
	-- {item:11243} Videre Elixir
	["With the {item:11243} from Gregan"] = "Gregan'dan aldığın {item:11243} ile",

	-- Step 5: Donova Snowden
	-- {quest:5082} Threat of the Winterfall · {area:1769} Timbermaw Hold · {area:1998} Talonbranch Glade · {area:392} Ratchet
	["Take {quest:5082} now and clear the Winterfall camp on the return pass at 54+; head through {area:1769} to {area:1998} for {area:392} and Un'Goro first."] = "",
	["Worked on the return pass at 54+: keep it"] = "",
	-- {npc:9299} Gaeriyan · {area:976} Gadgetzan
	["{npc:9299}, at the graveyard just east of {area:976}, later in this guide"] = "{npc:9299}, bu rehberde daha sonra, {area:976}'ın hemen doğusundaki mezarlıkta",

	-- Step 6: Felwood
	-- {area:1769} Timbermaw Hold · {npc:9298} Donova Snowden · {zone:1448} Felwood · {area:1998} Talonbranch Glade
	-- was: ["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448}."] = "{npc:9298}'ın hemen kuzeyindeki {area:1769} tünelinden geçerek {zone:1448}'a git."
	["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448} and south to {area:1998}."] = "",
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["{area:1769}, {zone:1448} side"] = "{area:1769}, {zone:1448} tarafı",

	-- Step 7: Talonbranch Glade
	-- {area:1998} Talonbranch Glade
	-- was: ["Ride south from the cave to {area:1998}, the night elves' camp on the road."] = "Mağaradan güneye, yol üzerindeki Night Elf kampı {area:1998}'e git."
	["Ride south to {area:1998}, the night elves' camp on the road."] = "",

	-- Step 8: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "{area:392}'e uç",

	-- Step 9: Fly to Theramore
	["Fly to Theramore"] = "Theramore'a uç",

	-- Step 10: The Barrens
	-- {zone:1413} The Barrens · {area:392} Ratchet
	["From Theramore, ride west into the {zone:1413} and north up the coast to {area:392}."] = "Theramore'dan batıya, {zone:1413} bölgesine git ve kıyı boyunca kuzeye, {area:392}'a çık.",

	-- Step 12: The Stone Circle
	-- {quest:3444} The Stone Circle
	["{quest:3444} stands on the hill just south-west of the flight master."] = "{quest:3444}, uçuş ustasının hemen güneybatısındaki tepede duruyor.",

	-- Step 13: Islen Waterseer
	-- {npc:5901} Islen Waterseer
	["{npc:5901} stands on the coast south-east of town."] = "{npc:5901}, kasabanın güneydoğusunda, kıyıda duruyor.",
	-- {zone:1448} Felwood
	["For Greta in {zone:1448}, next on this guide"] = "",

	-- Step 14: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "{area:415}'a uç",
	-- {area:392} Ratchet · {area:415} Astranaar · {area:2479} Emerald Sanctuary · {quest:4101} Cleansing Felwood
	["Fly north from {area:392} to {area:415} for {area:2479} turn-ins and {quest:4101} before heading south to Un'Goro at 52+."] = "",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392} uçuş ustası",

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
	["{npc:10924}: for {npc:11079} in {area:2253}, later in this guide; keep it"] = "{npc:10924}: bu rehberde daha sonra, {area:2253}'deki {npc:11079} için; elinde tut",

	-- Step 18: Statue of Malorne
	-- {area:1767} Irontree Woods · {object:661778} Statue of Malorne · {quest:86611} Stag Lord's Bauble
	["Ride north up the road toward {area:1767} first and click the {object:661778} for {quest:86611}."] = "",
	-- {object:661778} Statue of Malorne · {npc:9465} Golhine the Hooded · {area:1998} Talonbranch Glade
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
	["Fly to {area:976}"] = "{area:976}'a uç",
	-- {area:1998} Talonbranch Glade · {area:415} Astranaar · {area:976} Gadgetzan · {zone:1446} Tanaris
	["Ride back to {area:1998} (or south to {area:415}) and fly to {area:976} in {zone:1446}."] = "",

	-- Step 23: Gadgetzan
	-- {area:976} Gadgetzan · {npc:9623} A-Me 01 · {quest:4243} Chasing A-Me 01 · {item:10561} Mithril Casing · {skill:202} Engineering
	["{area:976}'s Auction House is the last one before Un'Goro. There, {npc:9623} ({quest:4243}) asks for a {item:10561}, an {skill:202} item, before her escort: buy one here if you want that chain."] = "Un'Goro'dan önceki son Auction House {area:976}'da. Un'Goro'da {npc:9623} ({quest:4243}) eskortundan önce bir {skill:202} eşyası olan {item:10561} ister: bu zinciri yapmak istiyorsan burada bir tane satın al.",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, içeride",
	-- {npc:7876} Tran'rek
	["{npc:7876}, north side of town: the tar is in Un'Goro"] = "{npc:7876}, kasabanın kuzey tarafında: katran Un'Goro'da",

	-- Step 24: Steamwheedle Port: Screecher Spirits
	-- {area:977} Steamwheedle Port · {quest:3520} Screecher Spirits · {npc:8579} Yeh'kinya
	["Quick ride east across the dunes to {area:977} to turn in {quest:3520} to {npc:8579}."] = "",

	-- Step 25: Gaeriyan
	-- {npc:9299} Gaeriyan · {item:11243} Videre Elixir
	["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299}, kasabanın hemen doğusundaki mezarlıkta bir hayalet: orada bir {item:11243} iç (seni öldürür), ruhunu serbest bırak ve hayalet olarak onunla konuş. Sonra dirilmek için cesedine geri koş: mezar taşı yakında duruyor.",
	-- {npc:8737} Linken · {area:541} Marshal's Refuge
	["{npc:8737} in {area:541}, Un'Goro: keep it"] = "Un'Goro'da, {area:541}'deki {npc:8737}: elinde tut",

	-- Step 26: Broken Pillar
	-- {npc:7771} Marvon Rivetseeker · {area:1938} Broken Pillar
	["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "Güneybatıya, {area:1938} yanındaki {npc:7771}'ın kampına git.",
	-- {npc:7771} Marvon Rivetseeker · {area:1417} Sunken Temple
	["{npc:7771}'s next task, Into the Depths, is inside the {area:1417}: skip it."] = "{npc:7771}'ın sonraki görevi Into the Depths, {area:1417} içinde: atla.",

	-- Step 28: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "{area:541}'e uç",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976} uçuş ustası",

	-- Step 29: Marshal's Refuge
	-- {area:976} Gadgetzan · {area:541} Marshal's Refuge · {npc:9997} Spraggle Frock · {npc:9999} Ringo · {npc:9117} J.D. Collie · {npc:9618} Karna Remtravel
	-- was: ["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him; {npc:9618} stands just outside, on the way out east."] = "{area:976}'dan {area:541}'e uç. {npc:9997}'un arkadaşı {npc:9999} kayboldu; {npc:8737} sığınağın arka tarafında, {npc:9117} ise onun arkasındaki mağarada; {npc:9618} hemen dışarıda, doğuya çıkış yolunda duruyor."
	["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:9117} waits in the cave at the back of the refuge; {npc:9618} stands just outside, on the way out east."] = "",
	-- {npc:9997} Spraggle Frock
	["The wooden sign beside {npc:9997}"] = "{npc:9997}'un yanındaki ahşap tabela",

	-- Step 30: J.D. Collie: Northern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon"] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground: catch-up if not done on the first Un'Goro visit"] = "",

	-- Step 31: Linken
	-- {npc:8737} Linken · {npc:9117} J.D. Collie
	["{npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, yerin altında",
	-- {npc:9116} Eridan Bluewind · {zone:1448} Felwood
	["For {npc:9116} in {zone:1448}, later in this guide: keep it"] = "Bu rehberde daha sonra, {zone:1448}'daki {npc:9116} için: elinde tut",

	-- Step 32: Pterrordax
	-- {npc:9166} Pterrordax · {npc:9997} Spraggle Frock · {npc:6584} King Mosh
	-- was: ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "Pylon, sığınağın doğusundaki yamaçta duruyor. Çevresindeki yamaçlarda {npc:9166}'ler daireler çiziyor: {npc:9997} için sayılırlar.\nDikkat: nadir bir devilsaur olan {npc:6584} (60), kraterin batısında yaklaşık 27,46 civarında dolaşıyor: karşılaşırsan binekle uzaklaş."
	["{npc:9166} circle the slopes east of the refuge: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "",

	-- Step 33: Northern Pylon
	["Northern Pylon"] = "Northern Pylon",
	["The pylon stands on the slope east of the refuge."] = "Pylon sığınağın doğusundaki yamaçta duruyor.",

	-- Step 34: A-Me 01
	-- {area:1943} Ironstone Plateau
	["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "Doğuya, robotun gorillerin arasında durduğu {area:1943}'ya git. Oradaki derin mağaraya girme.",
	["Below ground"] = "Yer altında",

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
	["{area:1943}: kill these as you meet them"] = "{area:1943}: bunları karşına çıktıkça öldür",
	-- {area:1943} Ironstone Plateau · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "Goriller pylon'un hemen doğusundaki {area:1943}'da yaşıyor: madem buradasın, {npc:9619} için postları şimdi topla. En derindeki mağaraya girme: {npc:9622} 55. seviye.\nDikkat: Un'Goro Gorilla'lar (seviye 50-51) canları %25'e düşünce 20 yard içindeki müttefiklerinden yardım ister. Bölgede maymunlarla dolu bir mağara var ve orada savaşmak çok sayıda ek yaratık çeker.",
	-- {item:11478} Un'Goro Gorilla Pelt
	["{item:11478}; below ground"] = "{item:11478}; yerin altında",
	-- {item:11479} Un'Goro Stomper Pelt
	["{item:11479}; below ground"] = "{item:11479}; yerin altında",
	-- {item:11480} Un'Goro Thunderer Pelt
	["{item:11480}; below ground"] = "{item:11480}; yerin altında",

	-- Step 39: J.D. Collie: Eastern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon"] = "",

	-- Step 40: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder · {quest:4292} The Bait for Lar'korwi · {zone:1422} Western Plaguelands
	["Ride east across the crater floor to {npc:9619}'s camp at the foot of the ramp. Hold {quest:4292} (level 56) for the {zone:1422} guide's Un'Goro stop at 56+."] = "",
	-- {quest:4291} The Scent of Lar'korwi
	["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}, ilk ziyaretten hâlâ üzerindeyse",
	["Worked on 04-western-plaguelands at 56+: keep it"] = "",
	-- {area:1943} Ironstone Plateau
	["The pelts come from the gorillas on {area:1943}"] = "Postlar {area:1943}'daki gorillerden düşer",
	-- {quest:87494} Microcrystal Contamination
	["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}, ilk ziyaretten bu yana bir ravasaur pulu düşürdüyse",

	-- Step 41: Damaged Blue Crystal
	-- {item:280417} Damaged Blue Crystal · {npc:9619} Torwa Pathfinder
	["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "{item:280417}, {npc:9619}'ın kampının biraz batısında.",

	-- Step 44: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau · {area:541} Marshal's Refuge · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, east of {area:541}. Keep their pelts for {npc:9619}. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "Goriller {area:541}'in doğusundaki {area:1943}'da yaşıyor. Postlarını {npc:9619} için sakla. En derindeki mağaraya girme: {npc:9622} 55. seviye.\nDikkat: Un'Goro Gorilla'lar (seviye 50-51) canları %25'e düşünce 20 yard içindeki müttefiklerinden yardım ister. Bölgede maymunlarla dolu bir mağara var ve orada savaşmak çok sayıda ek yaratık çeker.",

	-- Step 45: Torwa Pathfinder
	-- {quest:4301} The Mighty U'cha · {zone:1422} Western Plaguelands
	["Hold {quest:4301} (level 55) for the {zone:1422} guide's Un'Goro stop at 56+."] = "",

	-- Step 46: The abandoned camp
	["The abandoned camp"] = "",
	-- {item:11113} Crate of Foodstuffs
	["The expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "",

	-- Step 47: Eastern Pylon
	["Eastern Pylon"] = "Doğu pylon'u",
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
	["{area:538}: kill these as you meet them"] = "{area:538}: bunları karşına çıktıkça öldür",
	-- {area:538} Lakkari Tar Pits · {item:11834} Super Sticky Tar
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Tar Lords = {npc:6519} Tar Lord
	["Ride north-west to the {area:538} for {item:11834} from the Tar Beasts and Tar Lords (now at 52+)."] = "",

	-- Step 51: The Slithering Scar: Gorishi Scent Gland
	-- {area:540} The Slithering Scar
	-- plural, as words: Gorishi Workers = {npc:6552} Gorishi Worker
	["The Gorishi wasps of the {area:540} in the south carry the gland: work the south-eastern edge of the scar (54.8,82.4 to 54.2,84.6), clear of the higher packs and level 60 roaming demon to the north-west.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "",

	-- Step 52: The Gorishi hive
	["The Gorishi hive"] = "Gorishi kovanı",
	["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "Kraterin güneyi boyunca batıya: orayı Gorishi kovanı doldurur. Scraping Vial'ı bir kuluçkahanede, yani larvaların asılı durduğu bir odada kullan.",

	-- Step 53: Bones and equipment
	["Bones and equipment"] = "Kemikler ve ekipman",
	-- {item:11112} Research Equipment
	-- plural, as words: Dinosaur Bones = {item:11114} Dinosaur Bone
	["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle.\nCareful: Gruff (57), a rare devilsaur, prowls the south around 38,75: if you meet him, ride away."] = "Kraterin güneyinden batıya geç: Dinosaur Bone'lar güneybatıda, stegodon'ların arasında yerde duruyor: onlar elit, kemikleri çevrelerinden topla, gerisini Diemetradon'lardan al. Keşif ekibinin {item:11112}'ı güneybatı ormanında.\nDikkat: nadir bir devilsaur olan Gruff (57), güneyde yaklaşık 38,75 civarında dolaşıyor: karşılaşırsan binekle uzaklaş.",

	-- Step 54: Western Pylon
	["Western Pylon"] = "Western Pylon",
	["The pylon stands on the western cliffs."] = "Pylon batı uçurumlarında duruyor.",

	-- Step 55: Krakle
	-- {area:543} Golakka Hot Springs · {npc:10302} Krakle
	["North-east from the pylon to {area:543}: {npc:10302} the goblin sits by the water."] = "Pylon'dan kuzeydoğuya, {area:543}'e git: goblin {npc:10302} suyun kenarında oturuyor.",

	-- Step 56: Krakle's Thermometer
	-- {area:537} Fire Plume Ridge
	["The lava vents are near the top of {area:537}, to the east."] = "Lav bacaları doğudaki {area:537}'in tepesine yakındır.",

	-- Step 57: Krakle
	-- {npc:10302} Krakle
	["Back west to {npc:10302} at the hot springs."] = "Batıya, kaplıcalardaki {npc:10302}'a dön.",
	-- {npc:9298} Donova Snowden · {zone:1452} Winterspring
	["Ends with {npc:9298} in {zone:1452}, later in this guide: keep it"] = "Bu rehberde daha sonra, {zone:1452}'deki {npc:9298} ile biter: elinde tut",

	-- Step 58: Ringo
	-- {npc:9999} Ringo · {area:537} Fire Plume Ridge
	["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999}, kraterin ortasında, {area:537}'in güneydoğu yamacında oturuyor.",

	-- Step 59: Escort Ringo
	-- {npc:9999} Ringo
	["Escort {npc:9999}"] = "{npc:9999}'ya eskortluk et",
	-- {npc:9999} Ringo · {area:541} Marshal's Refuge · {item:11804} Spraggle's Canteen
	["{npc:9999} faints along the way to {area:541}, and {item:11804} wakes him."] = "{npc:9999}, {area:541}'e giderken yolda bayılır; {item:11804} onu uyandırır.",

	-- Step 60: J.D. Collie: Northern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon hand-in"] = "",

	-- Step 61: J.D. Collie: Eastern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon hand-in"] = "",

	-- Step 63: Fly to Gadgetzan
	-- {area:541} Marshal's Refuge
	["{area:541} flight master"] = "{area:541} uçuş ustası",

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
	["{area:1770} braziers"] = "{area:1770} mangalları",
	-- {area:1770} Shadow Hold · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {item:11511} Cenarion Beacon · {npc:9528} Arathandris Silversky · {quest:4101} Cleansing Felwood
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills (optional: skip {npc:11018}'s rescue if it does not drop). The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9528} hands out on request once {quest:4101} is done: without one, the shards are not there to get."] = "",
	-- {object:176159} Brazier of Malice
	["{object:176159}, below ground"] = "{object:176159}, yerin altında",
	-- {object:176160} Brazier of Suffering
	["{object:176160}, below ground"] = "{object:176160}, yerin altında",
	-- {object:176158} Brazier of Pain
	["{object:176158}, below ground"] = "{object:176158}, yerin altında",
	-- {object:176161} Brazier of Hatred
	["{object:176161}, below ground"] = "{object:176161}, yerin altında",
	-- {item:13140} Blood Red Key · {area:1770} Shadow Hold
	["{item:13140}, if one drops while clearing {area:1770}"] = "",
	-- {item:11515} Corrupted Soul Shard · {item:11511} Cenarion Beacon
	["{item:11515}, from the same cultists if you carry a {item:11511}"] = "",

	-- Step 69: A Strange Red Key
	-- {item:13140} Blood Red Key · {quest:5202} A Strange Red Key · {npc:11018} Arko'narin · {area:1770} Shadow Hold
	["Use the {item:13140} to start {quest:5202}, then free {npc:11018} from her cage in {area:1770}'s southern chamber."] = "",

	-- Step 70: Captured Arko'narin
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, in her cell; below ground"] = "{npc:11016}, hücresinde; yerin altında",

	-- Step 71: Arko'narin
	-- {area:1770} Shadow Hold
	["Lead her out of {area:1770} and keep her alive until she is outside the cave: clear the way back first."] = "Onu {area:1770}'dan dışarı çıkar ve mağaradan çıkana kadar hayatta tut: önce dönüş yolunu temizle.",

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
	["{npc:9116}, inside"] = "{npc:9116}, içeride",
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
	["Into {zone:1447}"] = "{zone:1447}'ya giriş",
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
	["Get off your mount before you talk to {npc:8395}: he teleports you up to {npc:8379}'s tower on the cliff above his camp."] = "{npc:8395} ile konuşmadan önce bineğinden in: seni kampının yukarısındaki uçurumda bulunan {npc:8379}'in kulesine ışınlar.",

	-- Step 86: Archmage Xylem
	["The apprentice at the top of the tower sends you back down."] = "Kulenin tepesindeki çırak seni tekrar aşağı gönderir.",
	-- {area:1220} Thalassian Base Camp · {npc:8420} Kim'jael
	["The blood elves are at the {area:1220}, on the way to {npc:8420}"] = "Blood elf'ler, {npc:8420}'e giden yol üzerindeki {area:1220}'te",

	-- Step 87: Saria Fairmoon
	-- {npc:239831} Saria Fairmoon · {area:1228} Shattered Strand
	["Ride east across the hills to {npc:239831} overlooking the {area:1228}."] = "",

	-- Step 88: Sesspira's Hoard
	-- {area:1221} Ruins of Eldarath · {object:524759} Sesspira's Hoard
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
	["Mosshoof Coursers"] = "Mosshoof Coursers",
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
	["{item:20028}, from the blood elf surveyors and reclaimers"] = "{item:20028}, blood elf surveyor ve reclaimer'lardan",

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
	-- {npc:235906} Elder Bramblesnap · {object:506307} Legashi Cauldron
	["{npc:235906}: {object:506307} to the east"] = "",

	-- Step 105: Gatekeeper Rageroar
	-- {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["{npc:236573}, beside {npc:235906}"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["{npc:236573}: {npc:236770} at {area:16234}"] = "",

	-- Step 106: Legashi Encampment
	-- {object:506307} Legashi Cauldron · {item:235471} Fel Mote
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
	["{item:7972}: the {npc:7864}, about 10%"] = "{item:7972}: {npc:7864}, yaklaşık %10",

	-- Step 126: Sanath Lim-yo: Magic Dust
	-- {npc:8395} Sanath Lim-yo
	["Ride west to {npc:8395}'s camp and get off your mount: he teleports you up to Xylem again."] = "",

	-- Step 128: The Temple of Zin-Malor
	-- {area:1223} Temple of Zin-Malor
	["The {area:1223}"] = "{area:1223}",
	-- {area:1223} Temple of Zin-Malor · {npc:8395} Sanath Lim-yo
	-- plural, as words: Spitelash Sirens = {npc:6195} Spitelash Siren
	["The Spitelash Sirens wander the ruins and the beach around the {area:1223}, just south of {npc:8395}. Only the Sirens carry the coral, not the Screamers."] = "Spitelash Siren'ler, {npc:8395}'nun hemen güneyinde, {area:1223} çevresindeki harabelerde ve kumsalda dolaşıyor. Mercanı Screamer'lar değil, yalnızca Siren'ler taşır.",

	-- Step 129: Sanath Lim-yo: The Siren's Coral
	-- {npc:8395} Sanath Lim-yo
	["Back north to {npc:8395}'s camp at the foot of the cliff and get off your mount: he teleports you up to Xylem again."] = "Kuzeye, uçurumun dibindeki {npc:8395}'nun kampına dön ve bineğinden in: seni yine Xylem'in yanına ışınlar.",

	-- Step 130: Archmage Xylem: The Siren's Coral
	-- {npc:8395} Sanath Lim-yo
	["Back up through {npc:8395}'s teleport."] = "{npc:8395}'nun ışınlamasıyla tekrar yukarı çık.",
	-- {area:1417} Sunken Temple
	["Xylem's last task, Destroy Morphaz, is in the {area:1417}: skip it."] = "Xylem'in son görevi Destroy Morphaz, {area:1417} içinde: atla.",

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
	["Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a {quest:8470} about one kill in thirty, and {npc:11558} just inside {area:1769} takes it. Below Neutral she refuses the quest: skip it."] = "Yalnızca Timbermaw sana karşı zaten Neutral ise: Deadwood furbolg'ları yaklaşık otuz öldürmede bir {quest:8470} düşürür ve {area:1769}'un hemen girişindeki {npc:11558} onu alır. Neutral'ın altındaysan görevi reddeder: bunu atla.",

	-- Step 142: Nafien
	-- {npc:11556} Salfa · {zone:1452} Winterspring
	["{npc:11556} stands at the {zone:1452} end of the tunnel"] = "{npc:11556}, tünelin {zone:1452} tarafındaki ucunda duruyor",

	-- Step 143: Nafien: Feathers
	-- {npc:15395} Nafien
	["{npc:15395}: Feathers"] = "",

	-- Step 144: Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["Step into the cave mouth of {area:1769}."] = "",

	-- Step 145: Kernda
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["{npc:11558} stands just inside the {area:1769} cave: she takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "{npc:11558}, {area:1769} mağarasının hemen girişinde duruyor: totemi yalnızca Timbermaw ile Neutral isen alır; değilsen bunu atla.",
	-- {npc:11558} Kernda
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: burada dolaşıyor: haritadaki dairenin içine bak",

	-- Step 146: Gorn One Eye: Timbermaw Reinforcements
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold · {quest:87346} Chieftain Bloodmaw
	["Hand Rageroar's letter to {npc:11555} inside {area:1769} and hold {quest:87346} for your return pass at 56+."] = "",
	-- {quest:87346} Chieftain Bloodmaw
	["{quest:87346}, worked on 04-western-plaguelands at 56+"] = "",

	-- Step 147: Meilosh
	-- {npc:11557} Meilosh · {npc:11558} Kernda · {quest:6031} Runecloth
	["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} only from Friendly with the Timbermaw; otherwise skip it."] = "Mağaranın hemen girişinde, {npc:11558}'nın yanındaki {npc:11557}, otuz {quest:6031}'u yalnızca Timbermaw ile Friendly isen alır; değilsen bunu atla.",
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	-- was: ["{item:14047}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "{item:14047}, {npc:11557} için, Timbermaw ile Friendly isen"
	["{quest:6031}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "",
	-- {npc:11557} Meilosh
	["{npc:11557}; below ground"] = "{npc:11557}; yerin altında",

	-- Step 148: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "{zone:1452}'e giriş",
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Through {area:1769}'s tunnel to its {zone:1452} end."] = "{area:1769}'un tünelinden geçerek {zone:1452} ucuna git.",

	-- Step 149: Salfa
	-- {npc:11556} Salfa · {zone:1452} Winterspring · {area:1769} Timbermaw Hold
	["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556}, {area:1769}'un tünelinin {zone:1452} çıkışında, tam çıktığın yerde duruyor.",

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
	["{item:12366}, from the Rogue Ice Thistles"] = "{item:12366}, Rogue Ice Thistle'lardan",

	-- Step 152: Everlook
	-- {area:2255} Everlook · {quest:977} Are We There, Yeti? · {zone:1422} Western Plaguelands
	["Ride east into {area:2255}: hold {quest:977} part 2 (Matriarchs 56-58) for the {zone:1422} guide's {area:2255} pass at 56+."] = "",
	-- {npc:11755} Harlo Wigglesworth · {npc:10301} Jaron Stoneshaper · {area:2253} Starfall Village
	["{npc:11755}: for {npc:10301} in {area:2253}, just back up the road"] = "{npc:11755}: yolun hemen gerisindeki {area:2253}'deki {npc:10301} için",
	-- {npc:10431} Gregor Greystone · {zone:1428} Burning Steppes
	["{npc:10431}: keep it for the Plaguelands, after {zone:1428}; inside"] = "",

	-- Step 153: Starfall Village
	-- {area:2253} Starfall Village · {npc:11079} Wynd Nightchaser · {npc:10301} Jaron Stoneshaper
	["Ride back north-west to {area:2253} on its hill: {npc:11079} and {npc:10301} stand together."] = "Kuzeybatıya, tepedeki {area:2253}'e geri dön: {npc:11079} ve {npc:10301} birlikte duruyor.",
	-- {quest:5250} Starfall
	["The relics are in the ruins just south of {quest:5250}"] = "Kalıntılar {quest:5250}'un hemen güneyindeki harabelerde",

	-- Step 154: The Ruins of Kel'Theril
	-- {npc:10304} Aurora Skycaller · {zone:1423} Eastern Plaguelands
	-- was: ["{npc:10304} in the {zone:1423} takes the four relic fragments, in the next guide."] = "{zone:1423} bölgesindeki {npc:10304} dört kalıntı parçasını sonraki rehberde alır."
	["{npc:10304} in the {zone:1423} takes the four relic fragments, in the Plaguelands guide."] = "",

	-- Step 155: Jaron Stoneshaper's camp
	-- {npc:10301} Jaron Stoneshaper
	["{npc:10301}'s camp"] = "{npc:10301}'ın kampı",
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
	["Fly to {area:702}"] = "{area:702}'e uç",
	-- {area:493} Moonglade · {area:702} Rut'theran Village · {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["Fly west from {area:493} to {area:702} for your final Kalimdor deliveries before hearthing to {zone:1455} for the {zone:1419} and {zone:1428}."] = "",

	-- Step 161: Rut'theran Village
	-- {area:702} Rut'theran Village · {npc:7916} Erelas Ambersky
	["The flight lands in {area:702}. {npc:7916} stands a short walk north-west of the flight master."] = "Uçuş {area:702} köyüne iner. {npc:7916}, uçuş ustasından kısa bir yürüme mesafesinde, kuzeybatıda durur.",
	-- {quest:979} Find Ranshalla · {area:2255} Everlook
	["{quest:979}: worked from {area:2255} on 04-western-plaguelands at 56+: keep it"] = "",

	-- Step 163: Erelas Ambersky: Moontouched Wildkin
	-- {zone:1448} Felwood · {quest:978} Moontouched Wildkin · {zone:1452} Winterspring · {zone:1422} Western Plaguelands · {zone:2482} Mount Hyjal
	["If you were under 52 on the {zone:1448} guide's stop, take {quest:978} now for your {zone:1452} pass on the {zone:1422} guide before {zone:2482}."] = "",
	-- {npc:7916} Erelas Ambersky · {zone:1452} Winterspring
	["{npc:7916}: feathers along {zone:1452}'s road on 04-western-plaguelands"] = "",

	-- Step 165: Herald Moonstalker
	-- {npc:10878} Herald Moonstalker
	["{npc:10878} stands by the Temple of the Moon."] = "{npc:10878}, Temple of the Moon'un yanında durur.",

	-- Step 166: Jenal: Un'Goro Soil
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave
	["{npc:9047} waits in the {area:1658}, west of the druids' building."] = "{npc:9047}, Druid binasının batısındaki {area:1658}'de bekliyor.",
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil
	["{npc:9047}, in the {area:1658}: {quest:3764}"] = "{npc:9047}, {area:1658}'de: {quest:3764}",

	-- Step 168: Arch Druid Fandral Staghelm
	-- {area:1658} Cenarion Enclave · {npc:4217} Mathrengyl Bearwalker
	["Fandral stands at the top of the druids' building of the {area:1658}; {npc:4217}, next, is lower down inside it."] = "Fandral, {area:1658} içindeki druid binasının en üst katında durur; sıradaki {npc:4217} ise aynı binanın içinde, daha aşağıdadır.",
	-- {npc:3516} Arch Druid Fandral Staghelm
	["{npc:3516}, upstairs"] = "{npc:3516}, üst katta",

	-- Step 169: Fandral: Morrowgrain Research
	-- {quest:3781} Morrowgrain Research
	["Fandral: {quest:3781}"] = "",

	-- Step 171: Mathrengyl Bearwalker
	-- {npc:4217} Mathrengyl Bearwalker · {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["After {npc:4217}, the next guide hearths straight back to {zone:1455} for the {zone:1419} and {zone:1428}."] = "",
	-- {npc:4217} Mathrengyl Bearwalker
	["{npc:4217}, upstairs"] = "{npc:4217}, üst katta",
	-- {quest:6762} Rabine Saturna · {area:493} Moonglade · {zone:2482} Mount Hyjal
	["{quest:6762} in {area:493}: {zone:2482}'s {area:493} errand takes you to her; keep it"] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} has no druid trainer"] = "{zone:1455}'da Druid eğitmeni yok",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back into {area:1770}: the succubus {npc:9518} (56) waits on the way to its deepest chamber, with Trey Lightforge's remains beside her.\nCareful: {npc:9518} is level 56: clear the cultists around her first and fight her at full health."] = "Yeniden {area:1770}'a gir: succubus {npc:9518} (56), en derin odaya giden yolda bekliyor; yanında Trey Lightforge'un kalıntıları var.\nDikkat: {npc:9518} 56. seviye: önce çevresindeki tarikatçıları temizle ve canın tamken onunla savaş.",
	-- ["Back north through {area:1769}'s tunnel to {npc:9298}."] = "{area:1769}'un tünelinden kuzeye, {npc:9298}'a dön.",
	-- ["Back through the tunnel to {zone:1448} and south past {area:1998}: the {quest:5086} (53) roam the north-eastern tip of {area:1767}."] = "Tünelden geçerek {zone:1448}'a dön ve {area:1998}'i geçerek güneye git: {quest:5086} (53), {area:1767}'un kuzeydoğu ucunda dolaşıyor.",
	-- ["Careful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull."] = "Dikkat: 59. seviye elit Ancient Irontree Walker'lar {quest:5086} arasında duruyor: Horror'ları kampın kuzeydoğu ucunda (yaklaşık 50.6,22.4) tek tek hallet ve her çekişten önce etrafta bir walker olup olmadığına bak.",
	-- ["Check the two outdoor Matriarchs (56) on the western slope of the yetis' hills. Leave the Patriarchs (57) and the cave alone. If you don't get both horns on this pass, skip the hunt and Umi's hand-in."] = "Yeti tepelerinin batı yamacında, dışarıda duran iki Matriarch'a (56) bak. Patriarch'lara (57) ve mağaraya bulaşma. Bu geçişte iki boynuzu da alamazsan avı ve Umi'ye teslimi atla.",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "Kraterin güneyinden geçerek rampanın yanındaki {npc:9619}'a git.",
	-- ["Eastern Pylon and the crate"] = "Eastern Pylon ve sandık",
	-- ["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him; {npc:9618} stands just outside, on the way out east."] = "{area:976}'dan {area:541}'e uç. {npc:9997}'un arkadaşı {npc:9999} kayboldu; {npc:8737} sığınağın arka tarafında, {npc:9117} ise onun arkasındaki mağarada; {npc:9618} hemen dışarıda, doğuya çıkış yolunda duruyor.",
	-- ["For Greta in {zone:1448}, later in this guide: keep it"] = "Bu rehberde daha sonra, {zone:1448}'daki Greta için: elinde tut",
	-- ["For {npc:11558} in {area:1769}, later in this guide: keep it"] = "Bu rehberde daha sonra, {area:1769}'daki {npc:11558} için: elinde tut",
	-- ["Loot the horns from Ice Thistle Matriarchs"] = "Boynuzları Ice Thistle Matriarch'lardan topla",
	-- ["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride.\nThe same road crosses the Rogue Ice Thistles' ground (about one in three drops a {item:12366} for Umi) and the Fledgling Chillwinds' (about one in five drops an {item:12444} for {npc:10468}): work both here, around the road's middle.\nCareful: both are 53-55: pull the lower ones and take them one at a time."] = "Moontouched Feather'lar, {npc:9298}'a giden batı yolu boyunca, Ragged Owlbeast'lerin (53) dolaştığı yerlerde yerde duruyor: giderken topla.\nAynı yol Rogue Ice Thistle'ların (yaklaşık üçte biri Umi için {item:12366} düşürür) ve Fledgling Chillwind'lerin (yaklaşık beşte biri {npc:10468} için {item:12444} düşürür) bölgesinden geçiyor: ikisini de burada, yolun ortası civarında hallet.\nDikkat: ikisi de 53-55: düşük seviyeli olanları çek ve tek tek hallet.",
	-- ["Pestlezugg's next task, Pawn Captures Queen, sends you back to the {npc:10041} in the {area:540}: skip it."] = "Pestlezugg'ın sonraki görevi Pawn Captures Queen, seni {area:540}'daki {npc:10041}'e geri gönderiyor: atla.",
	-- ["Pristine Yeti Horns"] = "Pristine Yeti Horns",
	-- ["Ride back north up the valley and west along the road to the tunnel at {zone:1452}'s western end, where Salfa stands. Walk into {area:1769} and take the {area:493} branch of the tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn. The next guide flies on from here."] = "Vadiden kuzeye geri çık ve yol boyunca batıya, {zone:1452}'in batı ucundaki, Salfa'nın durduğu tünele git. {area:1769}'a gir ve tünelin {area:493} koluna sapıp {area:493}'e in. {area:493}'in uçuş ustası {npc:10897}, gölün güneyinde, {area:2361}'ın dışında duruyor: uçuş noktasını ondan öğren. {area:2361}'ın kendi içindeki uçuş ustası yalnızca Druid'leri, konuşma seçeneğinden uçurur ve öğrenilecek bir uçuş noktası yoktur. Sonraki rehber buradan uçarak devam eder.",
	-- ["Ride back south-east to the Sanctuary."] = "Güneydoğuya, Sanctuary'ye geri dön.",
	-- ["Ride east along the road to {area:2255}."] = "Yol boyunca doğuya, {area:2255}'a git.",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "Doğu taraf boyunca kuzeye, goril platosuna git. 55. seviye bir goril olan {npc:9622} platonun en derin mağarasında oturuyor: önce mağara ağzındaki gorilleri temizle.",
	-- ["Ride north out of {area:415} into {zone:1448} to the {area:2479}, the druids' camp by the road."] = "{area:415}'dan kuzeye, {zone:1448}'a çık ve yolun kenarındaki Druid kampı {area:2479}'ye git.",
	-- ["Ride north up the road to the cave mouth of {area:1769}."] = "Yol boyunca kuzeye, {area:1769}'un mağara ağzına git.",
	-- ["Ride on to {npc:9298}'s camp beside the hot springs."] = "Kaplıcaların yanındaki {npc:9298}'ın kampına devam et.",
	-- ["Ride south from the cave to {area:1998}, the night elves' camp on the road."] = "Mağaradan güneye, yol üzerindeki Night Elf kampı {area:1998}'e git.",
	-- ["Ride south-east from {area:2255} down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "{area:2255}'tan güneydoğuya, vadiden aşağı, {area:2245}'de karların içinde duran {npc:10301}'ın hasarlı sandığına git; parçalanmış arabası hemen doğusunda.",
	-- ["Still short of Thick Yeti Furs or Uncracked Chillwind Horns? The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road west of {area:2255}, toward {npc:9298}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "Hâlâ Thick Yeti Fur veya Uncracked Chillwind Horn eksiğin mi var? Rogue Ice Thistle'lar ve Fledgling Chillwind'ler (ikisi de 53-55), {area:2255}'un batısında, {npc:9298}'a doğru giden yol boyunca yaşıyor. {area:2255}'un doğusundaki tepelerde yalnızca Ice Thistle Yeti'ler (55-56), Matriarch ve Patriarch'lar ile Chillwind Chimaera (55-57) ve Ravager'lar (57-59) var: postları ve boynuzları orada avlama.",
	-- ["Tar Beasts wallow in the {area:538}; the fire elementals of {area:537} in the middle carry the ash; the Gorishi wasps of the {area:540} in the south carry the gland. Every creature in the crater can drop {item:11018}.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "Tar Beast'ler {area:538}'te debeleniyor; ortadaki {area:537}'in ateş elementalleri külü, güneydeki {area:540}'ın Gorishi eşekarıları ise bezi taşıyor. Kraterdeki her yaratık {item:11018} düşürebilir.\nDikkat: Canı %45'in altına düşen Gorishi Worker'lar %50 olasılıkla 25 yard içindeki müttefiklerinden yardım ister.",
	-- ["The Deadwood cauldron in {area:1762}, at the {zone:1448} end of the tunnel"] = "Tünelin {zone:1448} ucunda, {area:1762}'deki Deadwood kazanı",
	-- ["The Deadwood cauldron stands at the top of {area:1762}, just west of the cave mouth."] = "Deadwood kazanı {area:1762}'in en üstünde, mağara ağzının hemen batısında.",
	-- ["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "Tar Beast ve Tar Lord'lar, sığınağın güneyinde, kratere inerken yol üzerindeki {area:538}'te debeleniyor.",
	-- ["The crater"] = "Krater",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "Pylon, {npc:9684}'nin ininin yukarısındaki doğu uçurumlarında duruyor; keşif ekibinin {item:11113}'ı doğu ormanındaki terk edilmiş kampta.",
	-- ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "Pylon, sığınağın doğusundaki yamaçta duruyor. Çevresindeki yamaçlarda {npc:9166}'ler daireler çiziyor: {npc:9997} için sayılırlar.\nDikkat: nadir bir devilsaur olan {npc:6584} (60), kraterin batısında yaklaşık 27,46 civarında dolaşıyor: karşılaşırsan binekle uzaklaş.",
	-- ["The road to {area:2255}: furs and horns"] = "{area:2255}'a giden yol: postlar ve boynuzlar",
	-- ["The road west: feathers, furs and horns"] = "Batıya giden yol: tüyler, postlar ve boynuzlar",
	-- ["The western Winterfall camp sits in the hills between {npc:9298} and the tunnel. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need): right-click it. They also drop Winterfall Ritual Totems (about one in thirty) and {item:14047}, which only matter if you are Neutral (the totem) or Friendly ({npc:11557}'s {item:14047}) with the Timbermaw: keep them then.\nCareful: the Pathfinders are 53 and the Totemics 54, but the Den Watchers inside the camp are 55: take the camp from its edge and pull one at a time."] = "Batıdaki Winterfall kampı, {npc:9298} ile tünel arasındaki tepelerde. Buradaki her furbolg {item:12771} düşürebilir (yaklaşık onda bir: bu görevlerin gerektirdiği öldürmeler içinde düşer): ona sağ tıkla. Ayrıca Winterfall Ritual Totem (yaklaşık otuzda bir) ve {item:14047} da düşürürler; bunlar yalnızca Timbermaw ile Neutral (totem) veya Friendly ({npc:11557}'un istediği {item:14047}) isen işe yarar: o durumda sakla.\nDikkat: Pathfinder'lar 53, Totemic'ler 54, ama kampın içindeki Den Watcher'lar 55: kampa kenarından gir ve tek tek çek.",
	-- ["The {quest:5086}"] = "{quest:5086}",
	-- ["The {quest:5086} are just back through the tunnel, in {zone:1448}"] = "{quest:5086}, tünelden geri dönünce hemen {zone:1448}'da",
	-- ["The {quest:5087} (57) carry their crates along the road between {area:2246} and {zone:1448}'s tunnel.\nCareful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with {spell:5384}, and they then gather by the lake so you can take the next quest.\nCareful: the {quest:5087} are 57, over you here: pull one at a time, away from the camp."] = "{quest:5087} (57), sandıklarını {area:2246} ile {zone:1448} tüneli arasındaki yol boyunca taşıyor.\nDikkat: Görevi teslim etmek, sana saldıran üç dört tane 56-57. seviye Winterfall pusucusu çıkarır; binekteyken, gizlenerek ya da {spell:5384} ile onlardan kaçabilirsin; sonra gölün yanında toplanırlar, böylece sonraki görevi alabilirsin.\nDikkat: {quest:5087} 57. seviye, burada senden yüksek: kamptan uzakta, tek tek çek.",
	-- ["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448}."] = "{npc:9298}'ın hemen kuzeyindeki {area:1769} tünelinden geçerek {zone:1448}'a git.",
	-- ["Umi's next task scares three goblins in {area:2255}, {area:976} and Un'Goro, behind the route now: skip it."] = "Umi'nin sonraki görevinde {area:2255}, {area:976} ve Un'Goro'daki üç goblini korkutursun; bunlar artık rotanın gerisinde kaldı: atla.",
	-- ["Wait a moment for {npc:9116}"] = "{npc:9116} için biraz bekle",
	-- ["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell."] = "{area:1770}, büyük ve birbirine bağlı gruplar hâlinde, çoğu sersemletme kullanan 53-55. seviye Shadow Council yaratıklarıyla doludur. Darkweaver, Warlock ve Enforcer'lar {item:13140}'i yaklaşık otuz öldürmede bir düşürür; bu anahtar {npc:11018}'in hücresini açar.",
	-- ["{area:1942}: kill these as you meet them"] = "{area:1942}: bunları karşına çıktıkça öldür",
	-- ["{area:2246}: kill these as you meet them"] = "{area:2246}: bunları karşına çıktıkça öldür",
	-- ["{area:2255} first, then Un'Goro, then {zone:1448} and {zone:1452} again."] = "Önce {area:2255}, sonra Un'Goro, ardından yine {zone:1448} ve {zone:1452}.",
	-- ["{item:11515}, from the same cultists: {npc:9528} takes six by the Sanctuary if you did Cleansing Felwood"] = "{item:11515}, aynı tarikatçılardan: Cleansing Felwood görevini yaptıysan {npc:9528} Sanctuary'nin yanında altı tane alır",
	-- ["{item:12444}, from the Fledgling Chillwinds"] = "{item:12444}, Fledgling Chillwind'lerden",
	-- ["{item:14047}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "{item:14047}, {npc:11557} için, Timbermaw ile Friendly isen",
	-- ["{npc:10304} in the {zone:1423} takes the four relic fragments, in the next guide."] = "{zone:1423} bölgesindeki {npc:10304} dört kalıntı parçasını sonraki rehberde alır.",
	-- ["{npc:10431}: keep it for the Plaguelands, on the next guide; inside"] = "{npc:10431}: sonraki rehberdeki Plaguelands için elinde tut; içeride",
	-- ["{npc:11020}, below ground"] = "{npc:11020}, yerin altında",
	-- ["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} from Friendly with the Timbermaw; the reputation guide gets you there."] = "Mağaranın hemen girişinde, {npc:11558}'nın yanındaki {npc:11557}, Timbermaw ile Friendly olduğunda otuz {quest:6031} alır; itibar rehberi seni oraya ulaştırır.",
	-- ["{npc:11558} stands just inside the {area:1769} cave: she needs Neutral with the Timbermaw; the reputation guide gets you there."] = "{npc:11558}, {area:1769} mağarasının hemen girişinde duruyor: onun için Timbermaw ile Neutral olman gerekir; itibar rehberi seni oraya ulaştırır.",
	-- ["{npc:11558} takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "{npc:11558} totemi yalnızca Timbermaw ile Neutral isen alır; değilsen bunu atla.",
	-- ["{npc:11558} takes the totem; the quest needs Neutral with the Timbermaw; the reputation guide gets you there."] = "Totemi {npc:11558} alır; görev için Timbermaw ile Neutral olman gerekir; itibar rehberi seni oraya ulaştırır.",
	-- ["{npc:8496}, inside"] = "{npc:8496}, içeride",
	-- ["{npc:8496}: the ash is in Un'Goro; inside"] = "{npc:8496}: kül Un'Goro'da; içeride",
	-- ["{npc:9116} stands inside, in the {area:2479}."] = "{npc:9116}, {area:2479}'de, içeride duruyor.",
	-- ["{npc:9116}'s next task, Silver Heart, sends you to the Irontree Stompers in the north and back here: skip it."] = "{npc:9116}'in sonraki görevi Silver Heart, seni kuzeydeki Irontree Stomper'lara gönderip buraya geri getiriyor: atla.",
	-- ["{npc:9116}'s next task, {quest:4261}, ends with {npc:3848} at {area:2358}, south of the route once {zone:1448} is done: skip it."] = "{npc:9116}'in sonraki görevi {quest:4261}, {zone:1448} bittikten sonra rotanın güneyinde kalan {area:2358}'daki {npc:3848} ile biter: atla.",
	-- ["{npc:9517}; below ground"] = "{npc:9517}; yerin altında",
	-- ["{npc:9518}, below ground"] = "{npc:9518}, yerin altında",
	-- ["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards (from both trips into {area:1770}) on the spot."] = "{npc:9528}, Sanctuary'den yolun biraz aşağısındaki harabelerde: altı Corrupted Soul Shard'ı ({area:1770}'a yaptığın iki seferden) orada hemen alır.",
	-- ["{npc:9619} camps at the foot of the ramp into the crater."] = "{npc:9619}, kratere inen rampanın dibinde kamp kurmuş.",
	-- ["{npc:9684} is level 56, a level or two above you here, and raptors surround his lair."] = "{npc:9684} 56. seviyedir, burada senden bir iki seviye yüksek; inini raptor'lar çevreler.",
	-- ["{npc:9860}, below ground"] = "{npc:9860}, yerin altında",
	-- ["{npc:9861} and {npc:9860} guard {npc:9517} in {area:1770}'s deepest chamber, just past {npc:9518}.\nCareful: The three bosses fight as a group. Kill the nearby mobs first so you don't pull extra enemies."] = "{npc:9861} ve {npc:9860}, {npc:9518}'nın hemen ötesinde, {area:1770}'un en derin odasında {npc:9517}'ı koruyor.\nDikkat: Üç boss bir grup halinde savaşır. Fazladan düşman çekmemek için önce yakındaki yaratıkları öldür.",
	-- ["{npc:9861}, below ground"] = "{npc:9861}, yerin altında",
	-- ["{quest:5085}: {npc:9298}, on this guide's {zone:1452} loop: keep it"] = "{quest:5085}: bu rehberin {zone:1452} turundaki {npc:9298}: elinde tut",
	-- ["{quest:5242} is a group quest at this level: {npc:9861} (52), {npc:9860} (54) and {npc:9517} (57) fight together at the back of {area:1770}. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:5242} bu seviyede bir grup görevi: {npc:9861} (52), {npc:9860} (54) ve {npc:9517} (57), {area:1770}'un arka tarafında birlikte savaşır. Grup kurman önerilir, birlikte yapacak oyuncular ara. Yalnızsan atla.",
	-- ["{quest:980}' follow-up, Strange Sources, is at {area:2256}'s mouth among elite giants and Hederine: skip it."] = "{quest:980} görevinin devamı olan Strange Sources, {area:2256}'un ağzında, elit devlerin ve Hederine'lerin arasında: atla.",
	-- ["{zone:1452}: kill these as you meet them"] = "{zone:1452}: bunları karşına çıktıkça öldür",
}
