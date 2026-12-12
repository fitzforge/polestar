-- Spanish (Spain) (esES): the guide forever/alliance/50-60/02-felwood (forever/alliance/50-60/02-felwood.guide).
-- Written by `forge i18n guides sync esES`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Spain) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Spain) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1457} Darnassus · {zone:1448} Felwood · {area:2255} Everlook · {zone:1444} Feralas
	["Rut'theran and {zone:1457} deliveries first, then southern {zone:1448}, {area:2255} and {zone:1444}."] = "",

	-- Step 1: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "Vuela a {area:702}",
	-- {area:541} Marshal's Refuge · {area:702} Rut'theran Village · {zone:1438} Teldrassil · {zone:1457} Darnassus · {zone:1448} Felwood
	["From {area:541}, fly north to {area:702} to clear your {zone:1438} and {zone:1457} hand-ins before heading into {zone:1448}."] = "",

	-- Step 2: Rut'theran Village
	-- {npc:7916} Erelas Ambersky · {quest:3661} Favored of Elune? · {zone:1425} Hinterlands
	["{npc:7916}: {quest:3661}, the feathers from the {zone:1425}"] = "",

	-- Step 3: Erelas Ambersky: Handle With Care
	-- {npc:7916} Erelas Ambersky · {quest:3022} Handle With Care · {npc:7763} Curgle Cranklehop · {zone:1446} Tanaris
	["{npc:7916}: {quest:3022}, from {npc:7763} in {zone:1446}"] = "",

	-- Step 4: Daryn Lightwind
	-- {npc:7907} Daryn Lightwind · {npc:7916} Erelas Ambersky
	["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907} está en el piso de arriba, encima de {npc:7916}: sube por dentro, la flecha no distingue los pisos.",
	-- {quest:2943} Return to Troyas · {area:1116} Feathermoon Stronghold
	["{quest:2943}: {area:1116}, later on this guide"] = "",

	-- Step 7: Astarii Starseeker
	-- {npc:4090} Astarii Starseeker · {quest:3378} Prayer to Elune · {zone:1427} Searing Gorge
	["{npc:4090}, in the Temple of the Moon: {quest:3378}, from the {zone:1427}"] = "",

	-- Step 8: Gracina Spiritmight
	-- {npc:7740} Gracina Spiritmight
	["{npc:7740} stands beside Tyrande in the Temple of the Moon."] = "",
	-- {npc:7740} Gracina Spiritmight · {quest:162} Rise of the Silithid · {area:976} Gadgetzan
	["{npc:7740}: {quest:162}, from {area:976}"] = "{npc:7740}: {quest:162}, de {area:976}",
	-- {npc:5594} Alchemist Pestlezugg · {area:976} Gadgetzan
	["For {npc:5594} in {area:976}, on the next guide: keep it"] = "",

	-- Step 9: Jenal
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave
	["{npc:9047} waits in the {area:1658}, west of the druids' building."] = "",
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil
	["{npc:9047}, in the {area:1658}: {quest:3764}"] = "",

	-- Step 11: Arch Druid Fandral Staghelm: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {zone:1457} Darnassus
	["Fandral stands at the top of the druids' building: take {quest:3764} now if you didn't have it at 47, collect twenty soil on the Un'Goro loop next guide, and hand it in on the next guide's {zone:1457} stop."] = "",
	-- {npc:3516} Arch Druid Fandral Staghelm
	["{npc:3516}, upstairs"] = "",

	-- Step 12: Arch Druid Fandral Staghelm
	-- {npc:4217} Mathrengyl Bearwalker
	["Fandral stands at the top of the druids' building; {npc:4217}, next, is lower down inside it."] = "",

	-- Step 14: Mathrengyl Bearwalker: Morrowgrain Research
	-- {npc:4217} Mathrengyl Bearwalker
	["{npc:4217}, upstairs"] = "{npc:4217}, arriba",
	-- {npc:4217} Mathrengyl Bearwalker · {item:11040} Morrowgrain
	["{npc:4217}'s next task grows ten {item:11040} from a pouch over several hours: skip it."] = "",

	-- Step 16: Mathrengyl Bearwalker
	-- {zone:1455} Ironforge
	["{zone:1455} has no druid trainer"] = "{zone:1455} no tiene instructor de druidas",

	-- Step 17: Portal to Teldrassil
	-- {zone:1438} Teldrassil
	["Portal to {zone:1438}"] = "Portal a {zone:1438}",

	-- Step 18: Erelas Ambersky: Moontouched Wildkin
	-- {quest:978} Moontouched Wildkin · {npc:7916} Erelas Ambersky
	["On the way from the portal to the flight master, take {quest:978} (from level 52) from {npc:7916}."] = "",
	-- {npc:7916} Erelas Ambersky · {zone:1452} Winterspring
	["{npc:7916}: the wildkin feathers lie along {zone:1452}'s road, on the next guide; {npc:7916} takes them at the end of 03-winterspring: keep it"] = "",

	-- Step 19: Fly to Astranaar
	-- {area:415} Astranaar
	-- was: ["Fly to {area:415}"] = "Vuela a {area:415}"
	["Fly to {area:415}"] = "Vuela a {area:415}",
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "Maestro de vuelo de {area:702}",

	-- Step 20: Felwood
	-- {area:415} Astranaar · {zone:1448} Felwood · {area:2479} Emerald Sanctuary · {zone:1440} Ashenvale
	["From {area:415}, ride east along the road, then north into {zone:1448}: the {area:2479} is the druids' camp on the road just past the {zone:1440} border."] = "",
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "El {area:2479}",

	-- Step 21: The Emerald Sanctuary
	-- {area:2479} Emerald Sanctuary · {zone:1448} Felwood
	["The {area:2479} is the druids' camp by the road in southern {zone:1448}."] = "",
	-- {npc:9528} Arathandris Silversky · {npc:11554} Grazle
	["{npc:9528}, in the ruins just east of {npc:11554}"] = "{npc:9528}, en las ruinas justo al este de {npc:11554}",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}, dentro",
	-- {npc:10920} Kelek Skykeeper · {quest:86577} A Sampling of Putrescence · {zone:1448} Felwood
	["{npc:10920}: {quest:86577}, from the bears and wolves you meet in {zone:1448}"] = "{npc:10920}: {quest:86577}, de los osos y lobos que encuentres en {zone:1448}",

	-- Step 22: Grazle
	-- {npc:11554} Grazle · {area:2479} Emerald Sanctuary
	["{npc:11554} the furbolg stands by the road just south of the {area:2479}."] = "{npc:11554}, el fúrbolg, está junto al camino, justo al sur del {area:2479}.",

	-- Step 23: Deadwood Village
	-- {npc:11554} Grazle · {npc:15395} Nafien
	-- plural, as words: Deadwood Headdress Feathers = {item:21377} Deadwood Headdress Feather
	-- was: ["The Deadwood furbolgs live in the village just south-west of {npc:11554}; keep the Deadwood Headdress Feathers they drop."] = "Los fúrbolgs Muertobosque viven en el poblado justo al suroeste de {npc:11554}; guarda las plumas de penacho Muertobosque que sueltan."
	["The Deadwood furbolgs live in the village just south-west of {npc:11554}; keep the Deadwood Headdress Feathers they drop: {npc:11554} and {npc:15395} each take five."] = "",

	-- Step 24: Grazle
	-- {npc:15395} Nafien · {zone:1448} Felwood
	["{npc:15395} waits at the north end of {zone:1448}"] = "{npc:15395} espera en el extremo norte de {zone:1448}",

	-- Step 25: Jaedenar
	-- {area:1763} Jaedenar · {npc:11141} Spirit of Trey Lightforge
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["{area:1763} is the ruined temple north of the glen, and Tainted Oozes slide around its fel pools. Careful: the {npc:11141} (53, elite) haunts the west end around 35,60."] = "",
	-- {item:11949} Filled Tainted Ooze Jar · {area:1763} Jaedenar
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["{item:11949}: Tainted Oozes slide about {area:1763}'s fel pools"] = "",

	-- Step 26: Putrescent organs: kill these as you meet them
	["Putrescent organs: kill these as you meet them"] = "Órganos putrefactos: mátalos según los encuentres",
	-- {zone:1448} Felwood · {npc:10920} Kelek Skykeeper · {area:1763} Jaedenar
	["{zone:1448}'s Angerclaw bears and Felpaw wolves carry the putrescent organs {npc:10920} wants: the Bears and Wolves (47-48) of the south and the Maulers and Scavengers (49-50) along the road north of {area:1763}. Kill them as you ride between the stops."] = "Los osos Zarpira y los lobos Zarpavil de {zone:1448} llevan los órganos putrefactos que quiere {npc:10920}: los osos y lobos (47-48) del sur y los vapuleadores y carroñeros (49-50) junto al camino al norte de {area:1763}. Mátalos mientras cabalgas entre paradas.",

	-- Step 27: Cursed Oozes
	-- plural, as words: Cursed Oozes = {npc:7086} Cursed Ooze
	["Cursed Oozes"] = "",
	-- {area:1763} Jaedenar
	-- plural, as words: Cursed Oozes = {npc:7086} Cursed Ooze
	["Cursed Oozes roam the streams in the ruins south of {area:1763} on the way back to the Sanctuary: fill the Cursed Ooze Jar here."] = "",

	-- Step 28: The Emerald Sanctuary
	-- {area:1763} Jaedenar · {npc:10920} Kelek Skykeeper
	["Ride back south to the Sanctuary to hand in {area:1763} and {npc:10920}'s organs before dipping back into {area:1763}'s moonwell."] = "",

	-- Step 29: Jaedenar again
	-- {area:1763} Jaedenar
	["{area:1763} again"] = "{area:1763} otra vez",
	-- {item:12922} Empty Canteen · {area:1763} Jaedenar
	["Use the {item:12922} at the corrupted moonwell in the middle of {area:1763}."] = "",

	-- Step 30: The Emerald Sanctuary
	-- {area:392} Ratchet
	["Ends in {area:392}, on the next guide: keep it"] = "",

	-- Step 31: Shatter Scar Vale
	-- {quest:5156} Verifying the Corruption · {area:2479} Emerald Sanctuary · {zone:1448} Felwood · {npc:7136} Infernal Sentry
	-- plural, as words: Entropic Beasts = {npc:9878} Entropic Beast
	["Follow the road north to the cratered vale and walk to each crater, killing the Entropic Beasts and Horrors between them; hand {quest:5156} in at the {area:2479} on the next guide's {zone:1448} stop.\nCareful: an {npc:7136} (53, elite) stands among the craters: walk round it."] = "",
	["First crater"] = "Primer cráter",
	["Second crater"] = "Segundo cráter",
	["Third crater"] = "Tercer cráter",

	-- Step 32: Nafien
	-- {area:1766} Shatter Scar Vale · {area:1769} Timbermaw Hold · {npc:15395} Nafien · {quest:8461} Deadwood of the North · {area:1762} Felpaw Village · {zone:1448} Felwood
	["Continue north up the road from {area:1766} to the cave mouth of {area:1769}; {npc:15395} guards it. Take {quest:8461} now and work {area:1762} on the next guide's {zone:1448} return."] = "",
	-- {zone:1448} Felwood
	["Worked on 03-winterspring's {zone:1448} return: keep it"] = "",

	-- Step 33: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "Hacia {zone:1452}",
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Walk through {area:1769}'s tunnel to its {zone:1452} end."] = "",

	-- Step 34: Donova Snowden
	-- {npc:9298} Donova Snowden
	["Ride south to {npc:9298}'s camp beside the hot springs."] = "",
	-- {npc:7775} Gregan Brewspewer · {zone:1444} Feralas
	["Keep it: {npc:7775} in {zone:1444}, next in this guide, brews the elixir"] = "",

	-- Step 35: Everlook
	-- {area:2255} Everlook · {area:1116} Feathermoon Stronghold
	["Ride east along the road to {area:2255} to learn the flight path and fly south-west to {area:1116}."] = "",

	-- Step 36: Feathermoon Stronghold
	-- {area:2255} Everlook · {area:1116} Feathermoon Stronghold
	["From {area:2255}, fly south-west to {area:1116}."] = "",
	-- {npc:11138} Maethrya
	["{npc:11138}, the Alliance flight master"] = "",

	-- Step 37: Feathermoon Stronghold
	-- {quest:2879} The Stave of Equinex · {area:1114} Ruins of Ravenwind · {npc:7774} Shay Leafrunner
	["{quest:2879}: the four flames and monolith stand in the {area:1114} beside {npc:7774}"] = "",

	-- Step 38: Feathermoon Stronghold: Jonespyre's Request
	-- {npc:7879} Quintis Jonespyre · {area:1116} Feathermoon Stronghold
	["{npc:7879} stands upstairs in {area:1116}'s keep."] = "",
	-- {npc:7879} Quintis Jonespyre · {area:1116} Feathermoon Stronghold
	["{npc:7879}, upstairs in {area:1116}"] = "",

	-- Step 39: Boat to The Forgotten Coast
	-- {area:1108} The Forgotten Coast
	["Boat to {area:1108}"] = "Barco a {area:1108}",

	-- Step 40: Zorbin Fandazzle
	-- {npc:14637} Zorbin Fandazzle
	["Take the boat to the mainland: {npc:14637} waits on the dock where it lands."] = "",

	-- Step 41: The Forgotten Coast: kill these as you meet them
	-- {area:1108} The Forgotten Coast
	["{area:1108}: kill these as you meet them"] = "{area:1108}: mátalos según te los encuentres",
	-- {item:18904} Zorbin's Ultra-Shrinker · {npc:14637} Zorbin Fandazzle
	-- plural, as words: Sea Sprays = {npc:5462} Sea Spray · Water Elemental Cores = {item:18958} Water Elemental Core · Sea Elementals = {npc:5461} Sea Elemental · Deep Striders = {npc:5360} Deep Strider
	["The Sea Sprays (46-47) wash along the shore just south of the dock: they drop the Water Elemental Cores as well as the Sea Elementals (47) do. The Wave and Deep Striders (47) wade in the water off the same beach: zap them with {item:18904} first, and shrunken they lose their elite strength.\nThe Ultra-Shrinker lasts two hours: hand both quests back to {npc:14637} before you leave the coast."] = "",
	-- {item:18958} Water Elemental Core
	-- plural, as words: Sea Sprays = {npc:5462} Sea Spray
	["{item:18958}, from the Sea Sprays"] = "{item:18958}, de los Rocíos marinos",
	-- {item:18904} Zorbin's Ultra-Shrinker
	-- plural, as words: Deep Striders = {npc:5360} Deep Strider
	["{item:18904}, on the Wave and Deep Striders in the water"] = "{item:18904}, sobre los Zancaolas y Zancaprofundas del agua",

	-- Step 42: Zorbin Fandazzle
	-- {npc:14637} Zorbin Fandazzle
	["Back to {npc:14637} on the dock."] = "Vuelve con {npc:14637}, en el muelle.",

	-- Step 43: Gregan Brewspewer
	-- {area:1119} Twin Colossals · {npc:7775} Gregan Brewspewer · {item:11243} Videre Elixir · {item:11242} Evoroot
	["Ride north-east from the dock past the {area:1119} to {npc:7775}'s camp. He brews the {item:11243} from an {item:11242}: take his errand for one."] = "",

	-- Step 44: Rockbiter
	-- {npc:7765} Rockbiter · {npc:7775} Gregan Brewspewer
	["The giant {npc:7765} sits just north-west of {npc:7775}'s camp."] = "El gigante {npc:7765} está sentado justo al noroeste del campamento de {npc:7775}.",

	-- Step 45: Evoroot
	-- {item:11242} Evoroot · {npc:7765} Rockbiter · {npc:9467} Miblon Snarltooth
	["The {item:11242} grows inside a ruined building north of {npc:7765}: climb in through the break in its wall from the ledge beside it.\nOr the front door: {npc:9467} guards it, and the Bait Gregan sells draws him off when you use it beside him. Half the players in our recordings went in that way, half through the wall."] = "",

	-- Step 46: The Stave of Equinex
	-- {area:1114} Ruins of Ravenwind · {object:144063} Equinex Monolith · {quest:2942} The Morrow Stone · {npc:7764} Troyas Moonbreeze
	["On the way into the {area:1114}: gather the four Essences from the Flames of Byltan, Lahassa, Imbel and Samha around the ruins, then charge the stave at the {object:144063} in the middle, turn it in, and take {quest:2942} for {npc:7764}."] = "",
	-- {item:9258} Byltan Essence · {object:142185} Flame of Byltan
	["{item:9258}, from {object:142185}"] = "",
	-- {item:9255} Lahassa Essence · {object:142186} Flame of Lahassa
	["{item:9255}, from {object:142186}"] = "",
	-- {item:9256} Imbel Essence · {object:142187} Flame of Imbel
	["{item:9256}, from {object:142187}"] = "",
	-- {item:9257} Samha Essence · {object:142188} Flame of Samha
	["{item:9257}, from {object:142188}"] = "",
	-- {item:9263} Troyas' Stave · {object:144063} Equinex Monolith
	["{item:9263} at the {object:144063}"] = "",
	-- {object:144063} Equinex Monolith · {quest:2942} The Morrow Stone · {npc:7764} Troyas Moonbreeze · {area:1116} Feathermoon Stronghold
	["{object:144063}: {quest:2942}, back to {npc:7764} at {area:1116}"] = "",
	-- {item:9307} A Sparkling Stone · {object:144063} Equinex Monolith
	["{item:9307}, from the {object:144063}"] = "",

	-- Step 47: Shay Leafrunner
	-- {npc:7774} Shay Leafrunner · {item:9189} Shay's Bell
	["Ride west into the Ravenwind Ruins: {npc:7774} hides in the small round building at the back. Open the chest beside her for {item:9189}: it lasts 15 minutes, like the quest."] = "Cabalga al oeste hasta las Ruinas de Viento Cuervo: {npc:7774} se esconde en el pequeño edificio redondo del fondo. Abre el cofre junto a ella para obtener {item:9189}: dura 15 minutos, igual que la misión.",

	-- Step 48: Wandering Shay
	-- {npc:7774} Shay Leafrunner · {npc:7765} Rockbiter
	["Lead {npc:7774} back to {npc:7765} at walking pace: she wanders off, so ring the bell to call her back (not in combat), and clear the harpies on the way before she reaches them."] = "Lleva a {npc:7774} de vuelta con {npc:7765} al paso: se aleja, así que toca la campana para llamarla (no en combate), y despeja las arpías del camino antes de que llegue a ellas.",

	-- Step 49: Gregan Brewspewer
	-- {npc:7775} Gregan Brewspewer · {npc:7765} Rockbiter · {item:11242} Evoroot · {npc:9298} Donova Snowden · {area:976} Gadgetzan
	-- plural, as words: Videre Elixirs = {item:11243} Videre Elixir
	["Back to {npc:7775}'s camp, just south-east of {npc:7765}: the {item:11242} buys three Videre Elixirs. Keep them: {npc:9298} takes one at the start of the next guide, and Gaeriyan in {area:976} shows himself only to someone who has drunk one."] = "",

	-- Step 50: Vale Screechers: Screecher Spirits
	-- {quest:3520} Screecher Spirits
	-- plural, as words: Vale Screechers = {npc:5307} Vale Screecher
	["Vale Screechers: {quest:3520}"] = "",
	-- {area:1108} The Forgotten Coast · {area:1114} Ruins of Ravenwind · {area:1105} Feral Scar Vale · {npc:8579} Yeh'kinya · {area:977} Steamwheedle Port
	-- plural, as words: Vale Screechers = {npc:5307} Vale Screecher
	["On the ride south back to the {area:1108} dock, Vale Screechers (41-43) glide over the open ground around the {area:1114} and {area:1105}. Kill one, release its spirit before looting, and speak to the friendly spirit that rises — three spirits in all for {npc:8579} in {area:977} on the next guide."] = "",

	-- Step 51: Boat to Feathermoon Stronghold
	-- {area:1116} Feathermoon Stronghold
	["Boat to {area:1116}"] = "Barco a {area:1116}",
	-- {area:1108} The Forgotten Coast · {area:1116} Feathermoon Stronghold · {quest:2942} The Morrow Stone
	["Ride south-west back to the {area:1108} dock and take the boat to {area:1116} to turn in {quest:2942}; the next guide flies straight out from Feathermoon."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Below ground"] = "Bajo tierra",
	-- ["Careful: {npc:9454} (54) stands at the back of the {area:2481}, at about 32.2,67.1, with Shadowstalkers around him: clear them one at a time, then pull him alone at full health."] = "Cuidado: {npc:9454} (54) está al fondo de {area:2481}, hacia 32.2,67.1, rodeado de acechasombras: elimínalos uno a uno y luego atráelo solo con la salud llena.",
	-- ["Ends in the {zone:1413}: keep it"] = "Termina en {zone:1413}: guárdala",
	-- ["Five feathers buy a little Timbermaw reputation"] = "Cinco plumas dan un poco de reputación con los Fauces de Madera",
	-- ["Fly from {area:1998} to the Sanctuary's end of the road, or ride south along it."] = "Vuela desde {area:1998} al extremo del camino del Santuario, o cabalga al sur por él.",
	-- ["Fly to {area:415}"] = "Vuela a {area:415}",
	-- ["Follow the road north to the cratered vale and walk to each crater, killing the Entropic Beasts and Horrors between them."] = "Sigue el camino al norte hasta el valle de cráteres y ve a cada cráter, matando las bestias entrópicas y los horrores entre ellos.",
	-- ["Follow the road north to the cratered vale and walk to each crater, killing the Entropic Beasts and Horrors between them.\nCareful: an {npc:7136} (53, elite) stands among the craters: walk round it."] = "Sigue el camino al norte hasta el valle de cráteres y ve a cada cráter, matando las bestias entrópicas y los horrores entre ellos.\nCuidado: un {npc:7136} (53, élite) está entre los cráteres: rodéalo.",
	-- ["From {area:702}, fly to {area:1116}."] = "Desde {area:702}, vuela a {area:1116}.",
	-- ["Keep her alive until she is out of the cave"] = "Mantenla con vida hasta que salga de la cueva",
	-- ["Oozes"] = "Mocos",
	-- ["Ride east along the road to {area:2255}."] = "Cabalga hacia el este por el camino hasta {area:2255}.",
	-- ["Ride east to the night elf camp at {area:1998}."] = "Cabalga al este hasta el campamento elfo de la noche de {area:1998}.",
	-- ["Ride north to {area:1769} (or fly back to {area:1998} first) and through the tunnel into {zone:1452}; follow the road east to the goblin town of {area:2255}."] = "Cabalga al norte hasta {area:1769} (o vuela antes a {area:1998}) y cruza el túnel hasta {zone:1452}; sigue el camino al este hasta el pueblo goblin de {area:2255}.",
	-- ["Ride north up the road from the Sanctuary, all the way to the cave mouth of {area:1769}; {npc:15395} guards it."] = "Cabalga al norte por el camino desde el Santuario, hasta llegar a la entrada de la cueva de {area:1769}; {npc:15395} la vigila.",
	-- ["Salfa stands at the {zone:1452} end of the tunnel: keep it"] = "Salfa está en la salida de {zone:1452} del túnel: guárdala",
	-- ["Step into the cave: {npc:11558} stands just inside."] = "Entra en la cueva: {npc:11558} está justo dentro.",
	-- ["Still short of level 52.9 after the {area:2479}'s hand-ins? Top up on the Entropic Beasts in {area:1766}, the next stop north."] = "¿Aún te falta para el nivel 52.9 tras las entregas de {area:2479}? Sube con las Bestias entrópicas de {area:1766}, la siguiente parada al norte.",
	-- ["Take the boat from {area:702} to {area:442} and fly to {area:415}."] = "Toma el barco de {area:702} a {area:442} y vuela a {area:415}.",
	-- ["The Cursed and Tainted Oozes slide about the streams and fel pools around {area:1763} and {area:1765}: kill them and use Laris's Empty Ooze Jars on their remains."] = "Los mocos malditos y corruptos se deslizan por los arroyos y charcas viles alrededor de {area:1763} y {area:1765}: mátalos y usa las jarras de moco vacías de Laris en sus restos.",
	-- ["The Deadwood furbolgs live in the village just south-west of {npc:11554}; keep the Deadwood Headdress Feathers they drop."] = "Los fúrbolgs Muertobosque viven en el poblado justo al suroeste de {npc:11554}; guarda las plumas de penacho Muertobosque que sueltan.",
	-- ["The Deadwood furbolgs of {area:1762} fill the hills west of the cave. Keep killing them until one drops a {quest:8470}, about one kill in thirty, then right-click it: {npc:11558} in {area:1769} takes it once the Timbermaw are Neutral to you, now if they already are, or when the last guide passes the cave again at 58.\nCareful: Den Watchers are level 53-54 and the Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%."] = "Los fúrbolgs Muertobosque de {area:1762} llenan las colinas al oeste de la cueva. Sigue matándolos hasta que uno suelte un {quest:8470}, aprox. uno de cada treinta, y luego haz clic derecho sobre él: {npc:11558} en {area:1769} lo acepta cuando los Fauces de Madera te sean neutrales, ahora si ya lo son, o cuando la última guía vuelva a pasar por la cueva a nivel 58.\nCuidado: los vigías de la guarida son de nivel 53-54 y los vengadores 54-55; llaman a los aliados cercanos en 25 m al bajar del 50% de salud y huyen a por ayuda por debajo del 15%.",
	-- ["The Deadwood furbolgs of {area:1762} fill the hills west of the cave. The Avengers can drop a {quest:8470}."] = "Los fúrbolgs Muertobosque de {area:1762} llenan las colinas al oeste de la cueva. Los vengadores pueden soltar un {quest:8470}.",
	-- ["The Jadefire satyrs hold the glen west of the road, with {npc:9454} at its back."] = "Los sátiros Fuego de Jade ocupan el claro al oeste del camino, con {npc:9454} al fondo.",
	-- ["The Warpwood treants of {area:1767}, east of {area:2618}, carry the {item:11503}."] = "Los antárboles Combadera de {area:1767}, al este de {area:2618}, llevan el {item:11503}.",
	-- ["The vial is filled in {zone:1457}: keep it; inside"] = "El vial se llena en {zone:1457}: guárdalo; dentro",
	-- ["The {item:11242} grows inside a ruined building north of {npc:7765}: climb in through the break in its wall from the ledge beside it."] = "La {item:11242} crece dentro de un edificio en ruinas al norte de {npc:7765}: entra por la brecha de su muro desde la cornisa de al lado.",
	-- ["Use the {item:12922} at the corrupted moonwell in the middle of {area:1763}. If you freed {npc:11018}, go back into {area:1770} for the succubus {npc:9518}; Trey Lightforge's remains lie beside her."] = "Usa la {item:12922} en el pozo de la luna corrupto del centro de {area:1763}. Si liberaste a {npc:11018}, vuelve a {area:1770} a por la súcubo {npc:9518}; los restos de Trey Lightforge yacen a su lado.",
	-- ["grind on {npc:7109}"] = "mata {npc:7109}",
	-- ["grind on {npc:7153}"] = "mata {npc:7153}",
	-- ["grind on {npc:7155}"] = "mata {npc:7155}",
	-- ["grind on {npc:9878}"] = "mata {npc:9878}",
	-- ["{area:1763} is the ruined temple north of the glen. Some of its cultists drop a {item:13140}, about one kill in thirty: it opens {npc:11018}'s cell in {area:1770}, the cave at the back. If it drops, clear the way out before you free her; if not, skip her quests."] = "{area:1763} es el templo en ruinas al norte del claro. Algunos de sus cultores sueltan una {item:13140}, más o menos una de cada treinta muertes: abre la celda de {npc:11018} en {area:1770}, la cueva del fondo. Si cae, despeja la salida antes de liberarla; si no, sáltate sus misiones.",
	-- ["{area:2618} is the satyr valley in the north-west, with {npc:10648} at its far end. He drops the {quest:939}; every Jadefire satyr can drop {item:11674}."] = "{area:2618} es el valle de sátiros del noroeste, con {npc:10648} al fondo. Él suelta la {quest:939}; cualquier sátiro Fuego de Jade puede soltar {item:11674}.",
	-- ["{area:2618} is the satyr valley in the north-west, with {npc:10648} at its far end. He drops the {quest:939}; every Jadefire satyr can drop {item:11674}.\nCareful: {npc:10648} (55) stands at the valley's far end with Hellcallers (53-54) around him: clear them one at a time before you pull him."] = "{area:2618} es el valle de sátiros del noroeste, con {npc:10648} al fondo. Él suelta la {quest:939}; cualquier sátiro Fuego de Jade puede soltar {item:11674}.\nCuidado: {npc:10648} (55) está al fondo del valle rodeado de clamainfiernos (53-54): elimínalos uno a uno antes de atraerlo.",
	-- ["{area:2618}: kill these as you meet them"] = "{area:2618}: mátalos según te los encuentres",
	-- ["{item:13140}, a rare drop"] = "{item:13140}, botín poco común",
	-- ["{npc:10924}: for {npc:11079} in {zone:1452}, keep it"] = "{npc:10924}: para {npc:11079} en {zone:1452}, guárdala",
	-- ["{npc:11016}, in {area:1770}"] = "{npc:11016}, en {area:1770}",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556} está justo en la salida a {zone:1452} del túnel de {area:1769}, por donde sales.",
	-- ["{npc:11557}: thirty {quest:6031}, handed in when you pass through again at 57"] = "{npc:11557}: treinta {quest:6031}, que entregas cuando vuelvas a pasar a nivel 57",
	-- ["{npc:11558}: the Timbermaw speak to you only from Neutral; walks around here: look inside the circle on the map"] = "{npc:11558}: los Fauces de Madera solo te hablan desde Neutral; recorre esta zona: busca dentro del círculo del mapa",
	-- ["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: recorre esta zona: busca dentro del círculo del mapa",
	-- ["{npc:15395} waits at the north end of {area:361}"] = "{npc:15395} espera en el extremo norte de {area:361}",
	-- ["{quest:8470}, a rare drop"] = "{quest:8470}, botín poco común",
	-- ["{zone:1448} and a stop in {area:2255}, then {zone:1457} and {zone:1444}."] = "{zone:1448} y una parada en {area:2255}, luego {zone:1457} y {zone:1444}.",
}
