-- Spanish (Spain) (esES): the guide forever/horde/30-40/02-thousand-needles (forever/horde/30-40/02-thousand-needles.guide).
-- Written by `forge i18n guides sync esES`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Spain) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Spain) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "Zepelín a {zone:1454}",

	-- Step 2: Alliance Relations
	-- {zone:1454} Orgrimmar · {npc:5639} Craven Drok · {npc:5640} Keldran · {object:172961} Valley of Spirits
	["The zeppelin lands at the tower outside {zone:1454}'s main gate. {npc:5639} walks the Drag: if he isn't at the arrow, look along its streets to the south-west. {npc:5640} stands in the {object:172961} on the west side of the city."] = "El zepelín aterriza en la torre que hay fuera de la puerta principal de {zone:1454}. {npc:5639} recorre La Calle Mayor: si no está en la flecha, búscalo por sus calles al suroeste. {npc:5640} está en {object:172961}, en el lado oeste de la ciudad.",
	-- {npc:5639} Craven Drok
	["{npc:5639}: offered from level 30"] = "{npc:5639}: se ofrece desde el nivel 30",
	-- {npc:5641} Takata Steelblade · {zone:1443} Desolace
	["for {npc:5641} in {zone:1443}, later in this guide"] = "para {npc:5641} en {zone:1443}, más adelante en esta guía",

	-- Step 3: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "Instructores de {zone:1454}",
	["Train while you are in the city."] = "Entrena mientras estás en la ciudad.",

	-- Step 4: Searn Firewarder
	-- {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom
	["{npc:5892} stands in the {object:172957}."] = "{npc:5892} está en {object:172957}.",
	-- {npc:5892} Searn Firewarder · {npc:5905} Prate Cloudseer · {area:484} Freewind Post
	["{npc:5892}: for {npc:5905} by {area:484}, next"] = "",

	-- Step 5: Orgrimmar flight master
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Maestro de vuelo de {zone:1454}",

	-- Step 6: Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {area:484} Freewind Post
	["Fly from {zone:1454} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to {area:484} from there."] = "Vuela de {zone:1454} a {area:1638} y entrena con {npc:3033} en {area:1639}; desde allí, sigue volando a {area:484}.",

	-- Step 7: Islen Waterseer
	-- {zone:1454} Orgrimmar · {area:392} Ratchet · {npc:5901} Islen Waterseer · {area:484} Freewind Post
	["Fly from {zone:1454} to {area:392}. {npc:5901} camps on the coast a short walk south of the town; fly on to {area:484} from {area:392}."] = "Vuela de {zone:1454} a {area:392}. {npc:5901} acampa en la costa, a poca distancia al sur del pueblo; desde {area:392}, sigue volando a {area:484}.",
	-- {npc:5901} Islen Waterseer · {npc:3527} Healing Stream Totem · {item:5177} Water Totem
	["{npc:5901}: {npc:3527} and your {item:5177}"] = "{npc:5901}: {npc:3527} y tu {item:5177}",

	-- Step 8: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Vuela a {area:484}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Maestro de vuelo de {zone:1456}",

	-- Step 9: Fly to Freewind Post
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Maestro de vuelo de {area:392}",

	-- Step 11: Prate Cloudseer
	-- {npc:5905} Prate Cloudseer
	["{npc:5905} hides in a small cave in the canyon wall north-east of the post, on the way east."] = "{npc:5905} se esconde en una pequeña cueva en la pared del cañón, al noreste del puesto, de camino al este.",
	-- {npc:5905} Prate Cloudseer · {item:5178} Air Totem
	["{npc:5905}: your {item:5178}"] = "{npc:5905}: tu {item:5178}",
	-- {npc:5905} Prate Cloudseer · {area:1717} Razorfen Kraul
	["{npc:5905} also starts Elemental Aid ({area:1717}), the 33-40 chain to The Tempest's Weapons: forever/class/shaman/call-of-air-horde."] = "{npc:5905} también inicia Elemental Aid ({area:1717}), la cadena de 33-40 hasta las armas de la Tempestad: forever/class/shaman/call-of-air-horde.",

	-- Step 12: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {area:484} Freewind Post · {quest:1149} Test of Faith
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\n{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges.\nTaking his {quest:1149} puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death."] = "",
	["the end of the planks"] = "el final de los tablones",

	-- Step 13: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {area:484} Freewind Post
	["{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges."] = "{npc:2986} espera en la meseta justo al noreste de {area:484}, cruzando los puentes de cuerda.",
	-- {npc:2986} Dorn Plainstalker · {npc:4490} Grenka Bloodscreech
	["{npc:2986}: {npc:4490}, in the harpy den west of the post"] = "{npc:2986}: {npc:4490}, en la guarida de arpías al oeste del puesto",

	-- Step 14: Jandia
	-- {npc:4877} Jandia · {area:484} Freewind Post
	["{npc:4877}, the trade supplies vendor, stands inside {area:484}'s inn. The previous guide works her harpies; this is for a character who arrives without them."] = "",
	-- {npc:4877} Jandia · {area:487} Roguefeather Den
	["{npc:4877}: the Screeching harpies of {area:487}"] = "{npc:4877}: las arpías chillonas de {area:487}",
	-- {npc:4877} Jandia
	["{npc:4877}: her stolen supplies lie in the same harpy den"] = "{npc:4877}: sus suministros robados están en la misma guarida de arpías",

	-- Step 15: The Screeching Canyon: kill these as you meet them
	-- {area:483} The Screeching Canyon
	["{area:483}: kill these as you meet them"] = "{area:483}: mátalos según te los encuentres",
	-- {area:2097} Darkcloud Pinnacle · {area:487} Roguefeather Den · {npc:4490} Grenka Bloodscreech · {npc:2986} Dorn Plainstalker · {npc:4877} Jandia · {quest:98069} Stolen Freewind Supplies · {zone:1440} Ashenvale · {zone:1441} Thousand Needles
	["West of Freewind Post, below {area:2097}, the harpies of {area:487} (28-30). {npc:4490} (31) walks among them: thin out the harpies around her before you pull her, for {npc:2986}'s claw. {npc:4877}'s harpies and {quest:98069} (on the ground along the foot of the cliff and in the cave up on top) are here for a character who didn't do them in the {zone:1440} & {zone:1441} guide."] = "",
	-- {quest:98069} Stolen Freewind Supplies
	["{quest:98069}, on the ground around the den"] = "{quest:98069}, en el suelo alrededor de la guarida",
	-- {item:5843} Grenka's Claw · {npc:4490} Grenka Bloodscreech
	["{item:5843}, from {npc:4490}"] = "{item:5843}, de {npc:4490}",

	-- Step 16: Jandia
	-- {area:484} Freewind Post
	["Back east to {area:484}."] = "Vuelve al este a {area:484}.",
	-- {npc:4877} Jandia
	["{npc:4877}, inside the inn"] = "{npc:4877}, dentro de la posada",

	-- Step 17: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {npc:4499} Rok'Alim the Pounder
	["Back across to {npc:2986}'s mesa north-east of the post. {npc:2986}'s next test, {npc:4499}, is an elite: leave it."] = "",

	-- Step 18: Freewind Post
	-- {npc:10537} Cliffwatcher Longhorn
	["{npc:10537} stands in the middle of the post, on the way to the lift down to the canyon floor."] = "",
	-- {npc:10537} Cliffwatcher Longhorn · {npc:11259} Nataka Longhorn · {zone:1443} Desolace
	["{npc:10537}: for {npc:11259} in {zone:1443}, on the second visit"] = "",

	-- Step 19: Stormheart
	-- {npc:270094} Stormheart · {area:484} Freewind Post
	-- was: ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "Son enemigos élite: se recomienda ir en grupo, busca gente con quien hacerlo. {npc:270094} es un élite de nivel 30: la mayoría de clases lo matan solas a nivel 32, pero puede que necesites ayuda. Sáltalo si vas solo: la ruta te hace recuperar la experiencia matando enemigos.\n{npc:270094} recorre el camino del cañón al este del elevador de {area:484}, de camino a las salinas: mátalo para obtener su corazón."
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "",
	-- {item:279186} Stormheart's Still-beating Heart · {npc:270094} Stormheart
	["{item:279186}, from {npc:270094}"] = "{item:279186}, de {npc:270094}",

	-- Step 20: Moktar Krin
	-- {npc:4483} Moktar Krin
	["Take the lift down and follow the canyon east. {npc:4483} camps on the north-western edge of the salt flats."] = "Baja por el elevador y sigue el cañón al este. {npc:4483} acampa en el borde noroeste de las salinas.",

	-- Step 21: Moktar Krin
	-- {quest:1146} The Swarm Grows · {npc:4483} Moktar Krin
	["{quest:1146}' second part is already handed in: take the third part from {npc:4483}, on the north-western edge of the salt flats."] = "La segunda parte de {quest:1146} ya está entregada: acepta la tercera de {npc:4483}, en el borde noroeste de las salinas.",

	-- Step 22: Mirage Raceway
	-- {area:2240} Mirage Raceway
	["The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "Los goblins y los gnomos de {area:2240} son neutrales y dan misiones a ambas facciones.",
	-- {npc:4452} Kravel Koalbeard · {quest:5762} Hemet Nesingwary
	["{npc:4452}'s crate for {quest:5762} in Stranglethorn, later on the route"] = "La caja de {npc:4452} para {quest:5762} en Tuercespina, más adelante en la ruta",

	-- Step 23: Shimmering Flats: kill these as you meet them
	-- {area:439} Shimmering Flats
	["{area:439}: kill these as you meet them"] = "{area:439}: mátalos según te los encuentres",
	-- plural, as words: Saltstone Basilisks = {npc:4147} Saltstone Basilisk · Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise · Salt Flats Scavengers = {npc:4154} Salt Flats Scavenger · Sparkleshell Snappers = {npc:4143} Sparkleshell Snapper · Scorpid Terrors = {npc:4139} Scorpid Terror
	-- was: ["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "Al noreste del circuito, hacia los llanos. Los Basiliscos Gapo Salino (30-31) toman el sol al noroeste, y las Tortugas brillavalva (30-31) deambulan entre ellos en los llanos occidentales; los Carroñeros de los Llanos de Sal y los buitres sobrevuelan los llanos orientales. Cada buitre suelta un hueso y más o menos una de cada tres tortugas un caparazón.\nCuidado: Carroñeros y buitres usan Ejecutar cuando tienes poca salud. Los Sacudidores caparallantes (34-35) se agolpan en torno a un barco semienterrado al noreste y te superan de nivel: las tortugas de los llanos occidentales sueltan caparazones con la misma frecuencia, así que quédate con ellas. Consigue el veneno de los Atracadores (31-32) de la mitad norte y deja los Terrores escórpidos (33-34) más al sur."
	["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "",
	-- {item:5795} Hardened Tortoise Shell
	-- plural, as words: Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise
	["{item:5795}, from the Sparkleshell Tortoises of the western flats"] = "{item:5795}, de las Tortugas brillavalva de los llanos occidentales",
	-- {object:19868} Rocket Car Rubble
	["{object:19868}, all over the northern flats: pick it on the western flats, away from the Snappers"] = "{object:19868}, por todos los llanos del norte: recógelos en los llanos occidentales, lejos de los Sacudidores",
	-- {quest:1104} Salt Flat Venom
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["{quest:1104}, from the Scorpid Reavers of the north half"] = "{quest:1104}, de los atracadores escórpidos de la mitad norte",

	-- Step 24: Mirage Raceway
	["South-west back to the raceway."] = "De vuelta al suroeste, a la pista de carreras.",
	-- {npc:4452} Kravel Koalbeard · {quest:1111} Wharfmaster Dizzywig · {area:392} Ratchet
	["{npc:4452}: his parts order goes to {quest:1111} in {area:392}, next guide"] = "",
	-- {npc:4454} Fizzle Brassbolts · {zone:1418} Badlands
	["{npc:4454}: his letter goes to Martek in the {zone:1418}, at 39"] = "{npc:4454}: su carta va para Martek en {zone:1418}, a nivel 39",
	-- {npc:4630} Pozzik · {area:392} Ratchet
	["{npc:4630}: for Gazlowe in {area:392}, next guide"] = "",

	-- Step 25: Level 32
	["Level 32"] = "Nivel 32",
	-- {zone:1443} Desolace · {area:1717} Razorfen Kraul
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["The southern flats, the silithid dig and {zone:1443} ahead are 32-35. Still short of 32 after the raceway hand-ins? Kill Scorpid Reavers (31-32) north of the raceway until level 32. Or, with a group, run the {area:1717} dungeon instead."] = "",
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["Scorpid Reavers"] = "Atracadores escórpidos",
	-- {npc:4140} Scorpid Reaver
	["grind on {npc:4140}"] = "sube nivel con {npc:4140}",

	-- Step 26: The southern flats
	["The southern flats"] = "Las salinas del sur",
	-- {npc:5935} Ironeye the Invincible
	-- plural, as words: Saltstone Crystalhides = {npc:4151} Saltstone Crystalhide
	-- was: ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "Al sur del circuito, los Vitropiel Gapo Salino (32-33) y los Contempladores (34-35) recorren el extremo de los llanos.\nCuidado: los Contempladores de nivel 35 aún pueden superarte en dos niveles: atráelos de uno en uno desde el borde del campamento, nunca dos a la vez."
	["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats. Stay clear of {npc:5935} (37, rare) further south-east.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "",

	-- Step 27: The Rustmaul Dig Site
	-- {item:5877} Cracked Silithid Carapace · {npc:4132} Silithid Ravager
	-- was: ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "Al oeste, los silítidos infestan la excavación. Buscadores y Zánganos de la colmena caminan entre los montículos; los Invasores (34-35) se quedan dentro de la cueva de la colmena. El primer silítido que mates suelta un {item:5877}: ábrelo.\nCuidado: los Zánganos piden ayuda al bajar al 20% de salud, y el {npc:4132} (37, raro) recorre la excavación: mata primero fuera a Buscadores y Zánganos (32-34) y luego atrae a los Invasores (34-35) de uno en uno desde la entrada de la cueva."
	["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (36-37, rare) patrols the centre of the dig: work the eastern Searchers and southern Drones outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "",

	-- Step 28: Parts of the Swarm
	["Keep killing silithid along the southern edge of the dig site for the heart, the talons and the carapaces."] = "",

	-- Step 29: Moktar Krin
	-- {npc:4483} Moktar Krin
	["North from the dig to {npc:4483}'s camp on the western edge of the flats."] = "Al norte desde la excavación hasta el campamento de {npc:4483}, en el borde occidental de las salinas.",

	-- Step 30: Mirage Raceway
	-- {area:976} Gadgetzan
	["East to the raceway, on the way south to {area:976}."] = "Ve al este hasta el circuito, de camino al sur hacia {area:976}.",

	-- Step 31: Gadgetzan
	-- {zone:1446} Tanaris · {area:976} Gadgetzan · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["South from the raceway over the {zone:1446} border to {area:976}, the walled goblin town: learn its flight path and fly straight to {area:460} for {zone:1443}."] = "",

	-- Step 32: Fly to Sun Rock Retreat
	-- {area:460} Sun Rock Retreat
	["Fly to {area:460}"] = "Vuela a {area:460}",

	-- Step 33: Braelyn Firehand
	-- {npc:4198} Braelyn Firehand · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["{npc:4198} stands just outside {area:460}, on your way out south to {zone:1443}."] = "",

	-- Step 35: Scrabblescrew's Camp
	-- {zone:1443} Desolace · {npc:11596} Smeed Scrabblescrew
	["Head south out of Stonetalon into {zone:1443} and follow the road south to {npc:11596}'s camp."] = "Dirígete al sur, saliendo de Sierra Espolón hacia {zone:1443}, y sigue el camino al sur hasta el campamento de {npc:11596}.",

	-- Step 36: Takata Steelblade
	-- {npc:5641} Takata Steelblade · {npc:4498} Maurin Bonesplitter · {area:597} Ghost Walker Post · {area:596} Kodo Graveyard
	["{npc:5641} and {npc:4498} wait on the rise west of {area:597}, above the {area:596}."] = "",

	-- Step 37: Takata Steelblade and Maurin Bonesplitter
	-- {npc:5641} Takata Steelblade · {npc:4498} Maurin Bonesplitter
	["{npc:5641} and {npc:4498}"] = "{npc:5641} y {npc:4498}",

	-- Step 38: Extinguished Campfire
	-- {area:597} Ghost Walker Post · {area:596} Kodo Graveyard · {object:417353} Extinguished Campfire (no name in this language: may be words) · {npc:11438} Bibbly F'utzbuckle · {area:603} Sargeron
	["Just west of {area:597} at the edge of the {area:596}, click the {object:417353}: {npc:11438} takes it on your walk back south-west from {area:603}."] = "",
	-- {quest:79229} Highway Robbery · {object:417353} Extinguished Campfire (no name in this language: may be words)
	["{quest:79229}: the {object:417353}"] = "",

	-- Step 39: Ethel Rethor
	-- {area:2405} Ethel Rethor · {npc:11863} Azore Aldamort · {area:599} Thunder Axe Fortress
	["From the rise, north-west across the plain to the ruined tower of {area:2405}: {npc:11863} waits inside. His errand is in {area:599}, the next stop; he takes it back on the walk up the coast later in this guide."] = "",

	-- Step 40: Thunder Axe Fortress
	-- {area:599} Thunder Axe Fortress · {item:6436} Burning Gem · {object:176581} Hand of Iruxos Crystal · {npc:11876} Demon Spirit · {zone:1443} Desolace · {npc:13019} Burning Blade Seer · {item:20310} Flayed Demon Skin · {quest:1480} The Corrupter · {npc:4498} Maurin Bonesplitter
	-- plural, as words: Burning Blade Augurs = {npc:4663} Burning Blade Augur
	["{area:599} is to the east. Work the Burning Blade Augurs (30-31) along the outer northern courtyard to fill the {item:6436} before each cultist dies; stay away from the red {object:176581} inside the main hall, whose {npc:11876} (37) waits for the second {zone:1443} visit. The {npc:13019} stands on the fortress's top floor with the Sceptre. Keep killing outer Augurs and Reavers until a {item:20310} drops: it starts {quest:1480} for {npc:4498}."] = "",
	["On the top floor"] = "En el piso superior",
	-- {item:20310} Flayed Demon Skin
	-- plural, as words: Burning Blade Augurs = {npc:4663} Burning Blade Augur
	["{item:20310}, from outer Burning Blade Augurs and Reavers"] = "",

	-- Step 41: Ghost Walker Post: The Corrupter
	-- {area:597} Ghost Walker Post · {item:20310} Flayed Demon Skin · {item:6436} Burning Gem · {npc:4498} Maurin Bonesplitter · {area:603} Sargeron · {item:6441} Shadowstalker Scalp
	["Head south to {area:597} to hand in the {item:20310} and the {item:6436} to {npc:4498} before heading north-east to {area:603}: his follow-up wants a {item:6441} from the Hatefury satyrs there."] = "",
	-- {npc:4498} Maurin Bonesplitter · {item:6441} Shadowstalker Scalp · {area:603} Sargeron
	["{npc:4498}: {item:6441} at {area:603}, next"] = "",

	-- Step 42: Sargeron
	-- {area:603} Sargeron · {item:6441} Shadowstalker Scalp · {npc:4498} Maurin Bonesplitter
	-- plural, as words: Hatefury Shadowstalkers = {npc:4674} Hatefury Shadowstalker · Hatefury Rogues = {npc:4670} Hatefury Rogue
	["North-east along the northern hills to the satyrs' ruins of {area:603}. Stay inside the ruins, away from the higher beasts roaming the hills outside. Hatefury Shadowstalkers (32-33) walk unseen and drop the {item:6441} for {npc:4498}.\nCareful: Hatefury Rogues and Shadowstalkers use stealth, so they can join a fight without warning."] = "",
	-- {item:6441} Shadowstalker Scalp
	-- plural, as words: Hatefury Shadowstalkers = {npc:4674} Hatefury Shadowstalker
	["{item:6441}, from Hatefury Shadowstalkers"] = "",

	-- Step 43: Kormek's Hut
	-- {area:603} Sargeron · {area:597} Ghost Walker Post · {npc:11438} Bibbly F'utzbuckle · {area:2407} Kormek's Hut
	["South-west from {area:603} towards {area:597}: {npc:11438} waits beside {area:2407} right on the way."] = "",
	-- {npc:11438} Bibbly F'utzbuckle · {area:35} Booty Bay
	["{npc:11438}: for Tokal in {area:35}, next guide"] = "",

	-- Step 44: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {npc:5600} Khan Dez'hepah · {zone:1443} Desolace
	["South-west down the road to the rise west of {area:597}. Felgur's {npc:5600} and Centaur Bounty, plus Gurda's totems, wait for the second {zone:1443} visit at about 37."] = "",
	-- {npc:4498} Maurin Bonesplitter · {item:6442} Oracle Crystal · {zone:1443} Desolace
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["{npc:4498}: {item:6442} from Slitherblade Oracles on the second {zone:1443} visit"] = "",
	-- {npc:5641} Takata Steelblade · {npc:5640} Keldran · {zone:1454} Orgrimmar
	["{npc:5641}: for {npc:5640} in {zone:1454}, next guide"] = "{npc:5641}: para {npc:5640} en {zone:1454}, siguiente guía",
	-- {npc:5641} Takata Steelblade
	-- was: ["{npc:5641}'s next errand sends you after a demon lord with an elite guard: skip it."] = "El siguiente encargo de {npc:5641} te manda a por un señor demoníaco con escolta élite: omítelo."
	["{npc:5641}'s next errand sends you after a demon lord with an elite guard: leave it."] = "",

	-- Step 45: Kodo Graveyard
	-- {npc:4702} Ancient Kodo · {npc:11596} Smeed Scrabblescrew · {item:13892} Kodo Kombobulator · {npc:11521} Kodo Apparition
	-- plural, as words: Carrion Horrors = {npc:4695} Carrion Horror
	-- was: ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "Usa el {item:13892} de {npc:11596} sobre un kodo envejecido, moribundo o {npc:4702} del cementerio y lleva el kodo domado de vuelta con {npc:11596}. En su campamento, habla con el kodo: así cuenta y puedes domar el siguiente. Cinco kodos, de uno en uno. Cuidado: no toques los cráneos de kodo del suelo: al abrir uno aparece una {npc:11521} (37-38) que pega fuerte."
	["Tame an Aged, Dying or {npc:4702} along the graveyard's northern edge (away from the level 35-37 Carrion Horrors further south) with {npc:11596}'s {item:13892} and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "",
	-- {npc:4702} Ancient Kodo
	["on an Aged, Dying or {npc:4702} at the graveyard's northern edge; don't kill it"] = "",
	-- {npc:11596} Smeed Scrabblescrew
	["the tamed kodo, at {npc:11596}'s camp: talk to it, five times"] = "el kodo domado, en el campamento de {npc:11596}: habla con él, cinco veces",

	-- Step 47: Shadowprey Village
	-- {area:606} Gelkis Village
	["Head west to the troll village on the coast, keeping clear of the {area:606} on the way."] = "",
	-- {npc:11877} Roon Wildmane · {quest:5762} Hemet Nesingwary
	["{npc:11877}: for {quest:5762} in Stranglethorn, next guide"] = "{npc:11877}: para {quest:5762} en Tuercespina, siguiente guía",
	-- {npc:6726} Thalon
	["{npc:6726}, at the village's south-west end"] = "{npc:6726}, en el extremo suroeste de la aldea",

	-- Step 48: Drulzegar Skraghook
	-- {npc:12340} Drulzegar Skraghook · {npc:12031} Mai'Lahii · {quest:6143} Other Fish to Fry · {area:598} Sar'theris Strand
	["{npc:12340} stands at the village's south end, near {npc:12031}. At your level his {quest:6143} fits the walk north along the coast: the southern half of {area:598}, from level 34."] = "{npc:12340} está en el extremo sur de la aldea, junto a {npc:12031}. A tu nivel, su {quest:6143} encaja con la caminata hacia el norte por la costa: la mitad sur del {area:598}, desde nivel 34.",

	-- Step 49: Ethel Rethor
	-- {npc:11863} Azore Aldamort · {area:2406} Ranazjar Isle
	["North along the coast, then inland to {npc:11863}'s tower. The coast's clams and naga come next, on one walk north to {area:2406}."] = "",
	-- {npc:11863} Azore Aldamort · {item:15803} Book of the Ancients · {npc:12369} Lord Kragaru · {area:2406} Ranazjar Isle · {zone:1443} Desolace
	["{npc:11863}'s next errand, the {item:15803}, needs {npc:12369} (38) out on {area:2406}: leave it for the second {zone:1443} visit."] = "",

	-- Step 50: Rackmore's Log
	-- {object:177787} Rackmore's Log · {npc:11863} Azore Aldamort
	["{object:177787} lies on the ground just south-west of {npc:11863}'s tower, on the way down to the shore, and its two keys drop only while its quest is in the log."] = "",

	-- Step 51: Clam beds
	["Clam beds"] = "Lechos de almejas",
	-- {item:15874} Soft-shelled Clam · {item:15878} Rackmore's Silver Key
	-- plural, as words: Giant Softshell Clams = {object:177784} Giant Softshell Clam · Enraged Reef Crawlers = {npc:12347} Enraged Reef Crawler · Drysnap Crawlers = {npc:11562} Drysnap Crawler
	["West to the shore. Giant Softshell Clams lie in the shallows and the Enraged Reef Crawlers walk the beach: each clam you open on the sea floor, and some crawlers, give a {item:15874}. Open each one in your bags for its meat.\nThe Drysnap Crawlers and Pincers on the same beach carry {item:15878}, about one in seven."] = "Ve al oeste hasta la orilla. Las almejas gigantes de concha blanda yacen en los bajíos y los reptadores de arrecife enfurecidos recorren la playa: cada almeja que abres en el fondo del mar, y algunos reptadores, dan una {item:15874}. Ábrela en tus bolsas para obtener su carne.\nLos reptadores y tenazas Pinzaseca de la misma playa llevan {item:15878}, aproximadamente uno de cada siete.",
	-- plural, as words: Giant Softshell Clams = {object:177784} Giant Softshell Clam
	["Giant Softshell Clams, on the sea floor"] = "Almejas gigantes de concha blanda, en el fondo del mar",
	-- {item:15874} Soft-shelled Clam
	["{item:15874}: open it in your bags"] = "{item:15874}: ábrela en tus bolsas",
	["Underwater"] = "Bajo el agua",
	-- {item:15878} Rackmore's Silver Key
	["{item:15878}, from the Drysnap crabs"] = "{item:15878}, de los cangrejos Pinzaseca",

	-- Step 52: Sar'theris Strand
	-- {area:598} Sar'theris Strand · {item:15881} Rackmore's Golden Key · {zone:1443} Desolace
	-- was: ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at 38."] = "Sigue al norte hasta {area:598} para la {item:15881}: cualquier Filozante puede soltarla.\nCuidado: los mirmidones (34-35) ocupan la mitad norte de la playa junto a las brujas del mar y los oráculos (34-36, lanzadores), hasta dos niveles por encima de ti a 33: mata a los naga y hechiceras (32-33) de la mitad sur hasta que caiga la llave, y deja el norte para la segunda visita a {zone:1443}, a nivel 38."
	["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters): work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at about 37."] = "",
	-- {item:15881} Rackmore's Golden Key
	["{item:15881}, from the southern Slitherblade naga"] = "",

	-- Step 53: Sar'theris Strand: Other Fish to Fry
	["Stay in the southern half of the strand, where Rackmore's key drops: eight Myrmidons (34-35) walk there among the Naga, Sorceresses and Warriors (32-34).\nCareful: the northern half belongs to the Sea Witches (35-36, casters) and, at its tip, the Tidehunters (36-37): keep south of the middle of the beach."] = "Quédate en la mitad sur de la playa, donde cae la llave de Rackmore: ocho mírmidas (34-35) caminan entre los nagas, hechiceras y guerreros (32-34).\nCuidado: la mitad norte pertenece a las brujas del mar (35-36, lanzadoras) y, en su punta, a los cazamareas (36-37): quédate al sur del centro de la playa.",
	-- {npc:4714} Slitherblade Myrmidon
	["{npc:4714}, in the strand's southern half"] = "{npc:4714}, en la mitad sur de la playa",

	-- Step 54: Rackmore's Chest
	-- {area:2406} Ranazjar Isle · {object:177786} Rackmore's Chest · {object:177673} Serpent Statue
	["Swim out to {area:2406} off the far northern tip: {object:177786} stands on the shore beside the {object:177673}. Open it with both keys; leave the statue alone."] = "Nada hasta {area:2406}, frente al extremo norte: {object:177786} está en la orilla junto a la {object:177673}. Ábrelo con ambas llaves; no toques la estatua.",

	-- Step 55: Shadowprey Village
	-- {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff
	["Hearth to Shadowprey (you bound it on the way in), or walk back south along the coast. The next guide flies straight from here to {zone:1454} (or {zone:1456} for Druids)."] = "",
	-- {item:14547} Hand of Iruxos · {npc:12340} Drulzegar Skraghook · {quest:6143} Other Fish to Fry · {zone:1443} Desolace
	-- was: ["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at 38: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "El {item:14547} de Taiga, el {quest:6143} de {npc:12340} (a menos que lo hicieras en la playa) y las demás misiones de 37-40 del {zone:1443} esperan a la segunda visita, a nivel 38: las siguientes guías vuelan a {zone:1454} y toman el zepelín a {zone:1434}."
	["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at about 37."] = "",

	-- Step 56: Drulzegar Skraghook
	-- {npc:12340} Drulzegar Skraghook · {npc:12031} Mai'Lahii
	["{npc:12340}, near {npc:12031}"] = "{npc:12340}, junto a {npc:12031}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back across to {npc:2986}'s mesa north-east of the post, then take the lift down to the canyon floor. {npc:2986}'s next test, {npc:4499}, is an elite: leave it."] = "Cruza de nuevo a la meseta de {npc:2986}, al noreste del poblado, y baja en el elevador al fondo del cañón. La siguiente prueba de {npc:2986}, {npc:4499}, es élite: déjala.",
	-- ["Back south to {npc:11863}'s tower."] = "Vuelve al sur hasta la torre de {npc:11863}.",
	-- ["Back to {area:1637}"] = "Vuelve a {area:1637}",
	-- ["Back west to {npc:11863}."] = "De vuelta al oeste, con {npc:11863}.",
	-- ["Crossroads flight master"] = "Maestro de vuelo del Cruce",
	-- ["Fly to the Crossroads"] = "Vuela al Cruce",
	-- ["Head east past {area:599} and along the northern hills to the satyrs' ruins of {area:603}. Kill every kind you meet for {npc:268705}; the Shadowstalkers walk unseen.\nCareful: Hatefury Rogues use Hide when they spawn, so they are stealthed until you find them."] = "Dirígete al este pasando {area:599} y por las colinas del norte hasta las ruinas de los sátiros en {area:603}. Mata a todos los tipos que encuentres para {npc:268705}; los acechasombras caminan sin ser vistos.\nCuidado: los pícaros Odio Feroz usan Esconderse al aparecer, así que van en sigilo hasta que los encuentras.",
	-- ["Head east to {area:599}. Beat a Burning Blade cultist down, then use the {item:6436} on it before it dies to fill one {item:6435}. The {npc:13019} stands on the fortress's top floor with the Sceptre. The cultists also drop a {item:20310} now and then (1-5%); if one drops, read it. Leave the red {object:176581} for now: its {npc:11876} is 37, and the second {zone:1443} visit comes back for it."] = "Ve al este hasta {area:599}. Debilita a un cultista Filo Ardiente y usa la {item:6436} sobre él antes de que muera para llenar una {item:6435}. El {npc:13019} está en el piso superior de la fortaleza con el Cetro. Los cultistas también sueltan a veces una {item:20310} (1-5%); si te sale una, léela. Deja por ahora el {object:176581} rojo: su {npc:11876} es de nivel 37, y la segunda visita a {zone:1443} vuelve a por él.",
	-- ["Head north along the coast, then inland to the ruined tower of {area:2405}: {npc:11863} waits inside. The coast's clams and naga come after {area:599}, on one walk north to {area:2406}."] = "Ve al norte por la costa y luego hacia el interior hasta la torre en ruinas de {area:2405}: {npc:11863} espera dentro. Las almejas y los naga de la costa vienen después de {area:599}, en un solo recorrido hacia el norte hasta {area:2406}.",
	-- ["Head west to the troll village on the coast, keeping clear of the {area:606} on the way. {npc:268705} stands on the path just north of the village.\n{npc:268705} may not be here on Forever: if {npc:268705} doesn't offer {quest:97265}, skip it."] = "Dirígete al oeste hasta la aldea trol de la costa, manteniéndote lejos de {area:606} en el camino. {npc:268705} está en el sendero justo al norte de la aldea.\nPuede que {npc:268705} no esté aquí en Forever: si {npc:268705} no ofrece {quest:97265}, omítela.",
	-- ["Keep killing silithid at the dig site for the heart, the talons and the carapaces."] = "Sigue matando silítidos en la excavación para obtener el corazón, las garras y los caparazones.",
	-- ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at 38."] = "Sigue al norte hasta {area:598} para la {item:15881}: cualquier Filozante puede soltarla.\nCuidado: los mirmidones (34-35) ocupan la mitad norte de la playa junto a las brujas del mar y los oráculos (34-36, lanzadores), hasta dos niveles por encima de ti a 33: mata a los naga y hechiceras (32-33) de la mitad sur hasta que caiga la llave, y deja el norte para la segunda visita a {zone:1443}, a nivel 38.",
	-- ["Keep north to {area:598}. The Slitherblade Myrmidons, Naga and Sorceresses hold the beach; pull them one at a time. Any Slitherblade can drop {item:15881}."] = "Sigue al norte hasta {area:598}. Los mirmidones, naga y hechiceras Filozante ocupan la playa; atráelos de uno en uno. Cualquier Filozante puede soltar {item:15881}.",
	-- ["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "Al noreste del circuito, hacia los llanos. Los Basiliscos Gapo Salino (30-31) toman el sol al noroeste, y las Tortugas brillavalva (30-31) deambulan entre ellos en los llanos occidentales; los Carroñeros de los Llanos de Sal y los buitres sobrevuelan los llanos orientales. Cada buitre suelta un hueso y más o menos una de cada tres tortugas un caparazón.\nCuidado: Carroñeros y buitres usan Ejecutar cuando tienes poca salud. Los Sacudidores caparallantes (34-35) se agolpan en torno a un barco semienterrado al noreste y te superan de nivel: las tortugas de los llanos occidentales sueltan caparazones con la misma frecuencia, así que quédate con ellas. Consigue el veneno de los Atracadores (31-32) de la mitad norte y deja los Terrores escórpidos (33-34) más al sur.",
	-- ["Shadowprey's {quest:5381} and the coast's naga want 33. Below that? The Kolkar centaurs (30-32) of {area:609}, a short way east of {npc:11596}'s camp, are the nearest camp at your level: kill them until level 33. The Scorpashi Lashers (34-35) on the slopes north of the camp are higher. Or, with a group, run the {area:1717} dungeon instead."] = "{quest:5381} de la Aldea Cazasombras y los naga de la costa piden nivel 33. ¿Estás por debajo? Los centauros Kolkar (30-32) de {area:609}, un poco al este del campamento de {npc:11596}, son el campamento más cercano de tu nivel: mátalos hasta el nivel 33. Los azotadores Scorpashi (34-35) de las laderas al norte del campamento son de nivel más alto. O, con un grupo, haz en su lugar la mazmorra {area:1717}.",
	-- ["South from the raceway over the {zone:1446} border to {area:976}, the walled goblin town: learn its flight path and fly back to {area:484} from there, which is quicker than the walk west across the flats, and the next guides fly straight to {area:976}."] = "Al sur desde el circuito, cruzando la frontera de {zone:1446}, hasta {area:976}, el pueblo goblin amurallado: aprende su ruta de vuelo y vuelve volando a {area:484} desde allí, que es más rápido que cruzar a pie las salinas hacia el oeste, y las siguientes guías vuelan directamente a {area:976}.",
	-- ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "Al sur del circuito, los Vitropiel Gapo Salino (32-33) y los Contempladores (34-35) recorren el extremo de los llanos.\nCuidado: los Contempladores de nivel 35 aún pueden superarte en dos niveles: atráelos de uno en uno desde el borde del campamento, nunca dos a la vez.",
	-- ["South to {area:609}. {quest:1365} (35) walks among the tents on the east side with a Battle Lord or two (32-33): clear around him, then pull him alone at full health.\nCareful: Kolkar Battle Lords call nearby allies within 30 yd once they fall to 20% health."] = "Al sur hasta {area:609}. {quest:1365} (35) camina entre las tiendas del lado este con uno o dos señores de batalla (32-33): limpia a su alrededor y luego atráelo solo, con la salud completa.\nCuidado: los señores de batalla Kolkar llaman a los aliados cercanos a 30 m cuando bajan al 20 % de salud.",
	-- ["South-west down the road to the post."] = "Al suroeste por el camino hasta el puesto.",
	-- ["Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}. He is well above you: rest to full first. {object:177786} stands on the shore beside the statue: open it with both keys."] = "Nada hasta {area:2406}, frente al extremo norte, y usa {item:15766} en {object:177673}: aparece {npc:12369} (38); mátalo para obtener {quest:6027}. Tiene bastante más nivel que tú: descansa hasta estar al máximo antes. {object:177786} está en la orilla junto a la estatua: ábrelo con ambas llaves.",
	-- ["Taiga's {item:14547}, Drulzegar's Other Fish to Fry and {zone:1443}'s other 37-40 quests wait for the second visit, at 38: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "La {item:14547} de Taiga, Other Fish to Fry de Drulzegar y las demás misiones de 37-40 de {zone:1443} esperan a la segunda visita, a nivel 38: las siguientes guías vuelan a {zone:1454} y toman el zepelín a {zone:1434}.",
	-- ["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at 38: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "El {item:14547} de Taiga, el {quest:6143} de {npc:12340} (a menos que lo hicieras en la playa) y las demás misiones de 37-40 del {zone:1443} esperan a la segunda visita, a nivel 38: las siguientes guías vuelan a {zone:1454} y toman el zepelín a {zone:1434}.",
	-- ["The flats' south and the silithid dig are 32-35, {zone:1443}'s quests 32-38. Still below 32 after the raceway's hand-ins? Back north on the flats, the Scorpid Reavers (31-32) roam among the basilisks and tortoises: kill them until level 32; leave the Sparkleshell Snappers (34-35) and the Scorpid Terrors (33-34) alone. Or, with a group, run the {area:1717} dungeon instead."] = "El sur de los llanos y la excavación silítida son de nivel 32-35, y las misiones de {zone:1443}, 32-38. ¿Sigues por debajo de 32 tras las entregas del circuito? Vuelve al norte de los llanos: los Atracadores escórpidos (31-32) deambulan entre basiliscos y tortugas; mátalos hasta el nivel 32 y deja en paz a los Sacudidores caparallantes (34-35) y los Terrores escórpidos (33-34). O, con grupo, haz la mazmorra {area:1717}.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "Son enemigos élite: se recomienda ir en grupo, busca gente con quien hacerlo. {npc:270094} es un élite de nivel 30: la mayoría de clases lo matan solas a nivel 32, pero puede que necesites ayuda. Sáltalo si vas solo: la ruta te hace recuperar la experiencia matando enemigos.\n{npc:270094} recorre el camino del cañón al este del elevador de {area:484}, de camino a las salinas: mátalo para obtener su corazón.",
	-- ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "Usa el {item:13892} de {npc:11596} sobre un kodo envejecido, moribundo o {npc:4702} del cementerio y lleva el kodo domado de vuelta con {npc:11596}. En su campamento, habla con el kodo: así cuenta y puedes domar el siguiente. Cinco kodos, de uno en uno. Cuidado: no toques los cráneos de kodo del suelo: al abrir uno aparece una {npc:11521} (37-38) que pega fuerte.",
	-- ["West of Freewind Post, below {area:2097}, the harpies of {area:487} (28-30). The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s; her {quest:98069} lie on the ground along the foot of the cliff and in the cave up on top. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her, for {npc:2986}'s claw."] = "Al oeste de Poblado Viento Libre, bajo {area:2097}, están las arpías de {area:487} (28-30). Las arpías chillonas, Plumaspícaras y Clamavientos de allí son para {npc:4877}; sus {quest:98069} están en el suelo al pie del acantilado y en la cueva de arriba. {npc:4490} (31) camina entre ellas: despeja las arpías a su alrededor antes de atraerla, para la garra de {npc:2986}.",
	-- ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "Al oeste, los silítidos infestan la excavación. Buscadores y Zánganos de la colmena caminan entre los montículos; los Invasores (34-35) se quedan dentro de la cueva de la colmena. El primer silítido que mates suelta un {item:5877}: ábrelo.\nCuidado: los Zánganos piden ayuda al bajar al 20% de salud, y el {npc:4132} (37, raro) recorre la excavación: mata primero fuera a Buscadores y Zánganos (32-34) y luego atrae a los Invasores (34-35) de uno en uno desde la entrada de la cueva.",
	-- ["West to Shadowprey: your hearthstone is bound there."] = "Al oeste, a Aldea Cazasombras: tu piedra de hogar está vinculada allí.",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\n{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges.\nFor the {quest:1149}, walk off the end of the planks beside him: you land safely."] = "Te perdiste esto en la visita anterior de la ruta a esta zona: ahora va primero. Es rápido y abre las misiones que le siguen.\n{npc:2986} espera en la meseta justo al noreste de {area:484}, cruzando los puentes de cuerda.\nPara {quest:1149}, salta desde el final de los tablones a su lado: aterrizarás sano y salvo.",
	-- ["for {npc:4483} in the {area:439}, later in this guide"] = "para {npc:4483} en {area:439}, más adelante en esta guía",
	-- ["grind on {npc:4635}"] = "sube nivel con {npc:4635}",
	-- ["on an Aged, Dying or {npc:4702} in the graveyard; don't kill it"] = "en un kodo viejo, moribundo o {npc:4702} en el cementerio; no lo mates",
	-- ["{area:484} flight master"] = "Maestro de vuelo de {area:484}",
	-- ["{item:15766}, on the {object:177673}"] = "{item:15766}, en {object:177673}",
	-- ["{item:15881}, from the Slitherblade naga"] = "{item:15881}, de los naga Filozante",
	-- ["{npc:10537} stands in the middle of the post, on the way to the flight master."] = "{npc:10537} está en medio del puesto, de camino al maestro de vuelo.",
	-- ["{npc:10537}: for {npc:11259} in {zone:1443}, next"] = "{npc:10537}: para {npc:11259} en {zone:1443}, a continuación",
	-- ["{npc:11259}, up on the rise"] = "{npc:11259}, arriba en la loma",
	-- ["{npc:11863}'s next errand, the {item:15803}, needs {npc:12369} (38) out on {area:2406}: leave it, he is over your level."] = "El siguiente encargo de {npc:11863}, el {item:15803}, requiere a {npc:12369} (38) en {area:2406}: déjalo, está por encima de tu nivel.",
	-- ["{npc:268705}, on the path just north of the village"] = "{npc:268705}, en el sendero justo al norte de la aldea",
	-- ["{npc:268705}: the Hatefury satyrs of {area:603}, later in this guide"] = "{npc:268705}: los sátiros Odio Feroz de {area:603}, más adelante en esta guía",
	-- ["{npc:3428} stands beside the Crossroads flight master."] = "{npc:3428} está junto al maestro de vuelo del Cruce.",
	-- ["{npc:3428}'s {quest:1145} needed level 29 on the last guide's Crossroads stop: take it now, on a short flight to the Crossroads and back."] = "{quest:1145} de {npc:3428} requería nivel 29 en la parada en el Cruce de la guía anterior: acéptala ahora, con un vuelo corto al Cruce y de vuelta.",
	-- ["{npc:3428}: for {npc:4485} in {zone:1454}"] = "{npc:3428}: para {npc:4485} en {zone:1454}",
	-- ["{npc:4452}: his parts order goes to {quest:1111} in {area:392}, later on the route"] = "{npc:4452}: su pedido de piezas va para {quest:1111} en {area:392}, más adelante en la ruta",
	-- ["{npc:4485} stands in the {object:172958}."] = "{npc:4485} está en {object:172958}.",
	-- ["{npc:4630}: for Gazlowe in {area:392}, later on the route"] = "{npc:4630}: para Gazlowe en {area:392}, más adelante en la ruta",
	-- ["{npc:4671}, on the way south"] = "{npc:4671}, de camino al sur",
	-- ["{npc:4877}, the trade supplies vendor, stands inside {area:484}'s inn."] = "{npc:4877}, la mercader de suministros comerciales, está dentro de la posada de {area:484}.",
	-- ["{npc:5395} now offers Centaur Bounty: the second {zone:1443} visit, at 38, takes it on its way to the {area:607}."] = "{npc:5395} ofrece ahora Centaur Bounty: la segunda visita a {zone:1443}, a nivel 38, la acepta de camino a {area:607}.",
	-- ["{npc:5395} stands in the post, {npc:11259} up on its rise; {npc:5641} and {npc:4498} wait on the rise west of it, above the {area:596}."] = "{npc:5395} está en el puesto, {npc:11259} arriba en su loma; {npc:5641} y {npc:4498} esperan en la loma al oeste, sobre {area:596}.",
	-- ["{npc:5641}'s next errand sends you after a demon lord with an elite guard: skip it."] = "El siguiente encargo de {npc:5641} te manda a por un señor demoníaco con escolta élite: omítelo.",
	-- ["{npc:5892}: for {npc:5905} by {area:484}, later in this guide"] = "{npc:5892}: para {npc:5905} junto a {area:484}, más adelante en esta guía",
	-- ["{object:177787} lies on the ground just south-west of {npc:11863}'s tower, on the way down to the shore: read it. Its two keys drop only while you have the quest."] = "{object:177787} está en el suelo justo al suroeste de la torre de {npc:11863}, de camino a la orilla: léelo. Sus dos llaves solo caen mientras tienes la misión.",
}
