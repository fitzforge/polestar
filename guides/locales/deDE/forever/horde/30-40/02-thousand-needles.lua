-- German (deDE): the guide forever/horde/30-40/02-thousand-needles (forever/horde/30-40/02-thousand-needles.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "Zeppelin nach {zone:1454}",

	-- Step 2: Alliance Relations
	-- {zone:1454} Orgrimmar · {npc:5639} Craven Drok · {npc:5640} Keldran · {object:172961} Valley of Spirits
	["The zeppelin lands at the tower outside {zone:1454}'s main gate. {npc:5639} walks the Drag: if he isn't at the arrow, look along its streets to the south-west. {npc:5640} stands in the {object:172961} on the west side of the city."] = "Der Zeppelin landet am Turm vor dem Haupttor von {zone:1454}. {npc:5639} läuft durch die Gasse: Wenn er nicht am Pfeil ist, such ihn in ihren Straßen im Südwesten. {npc:5640} steht im {object:172961} auf der Westseite der Stadt.",
	-- {npc:5639} Craven Drok
	["{npc:5639}: offered from level 30"] = "{npc:5639}: wird ab Stufe 30 angeboten",
	-- {npc:5641} Takata Steelblade · {zone:1443} Desolace
	["for {npc:5641} in {zone:1443}, later in this guide"] = "für {npc:5641} in {zone:1443}, später in diesem Guide",

	-- Step 3: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "Lehrer in {zone:1454}",
	["Train while you are in the city."] = "Lerne, solange du in der Stadt bist.",

	-- Step 4: Searn Firewarder
	-- {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom
	["{npc:5892} stands in the {object:172957}."] = "{npc:5892} steht im {object:172957}.",
	-- {npc:5892} Searn Firewarder · {npc:5905} Prate Cloudseer · {area:484} Freewind Post
	["{npc:5892}: for {npc:5905} by {area:484}, next"] = "",

	-- Step 5: Orgrimmar flight master
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Flugmeister: {zone:1454}",

	-- Step 6: Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {area:484} Freewind Post
	["Fly from {zone:1454} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to {area:484} from there."] = "Flieg von {zone:1454} nach {area:1638} und lerne bei {npc:3033} auf {area:1639}; flieg von dort weiter nach {area:484}.",

	-- Step 7: Islen Waterseer
	-- {zone:1454} Orgrimmar · {area:392} Ratchet · {npc:5901} Islen Waterseer · {area:484} Freewind Post
	["Fly from {zone:1454} to {area:392}. {npc:5901} camps on the coast a short walk south of the town; fly on to {area:484} from {area:392}."] = "Flieg von {zone:1454} nach {area:392}. {npc:5901} lagert an der Küste einen kurzen Fußweg südlich der Stadt; flieg von {area:392} weiter nach {area:484}.",
	-- {npc:5901} Islen Waterseer · {npc:3527} Healing Stream Totem · {item:5177} Water Totem
	["{npc:5901}: {npc:3527} and your {item:5177}"] = "{npc:5901}: {npc:3527} und dein {item:5177}",

	-- Step 8: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Flieg zum {area:484}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Flugmeister von {zone:1456}",

	-- Step 9: Fly to Freewind Post
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Flugmeister in {area:392}",

	-- Step 11: Prate Cloudseer
	-- {npc:5905} Prate Cloudseer
	["{npc:5905} hides in a small cave in the canyon wall north-east of the post, on the way east."] = "{npc:5905} versteckt sich in einer kleinen Höhle in der Schluchtwand nordöstlich des Postens, auf dem Weg nach Osten.",
	-- {npc:5905} Prate Cloudseer · {item:5178} Air Totem
	["{npc:5905}: your {item:5178}"] = "{npc:5905}: dein {item:5178}",
	-- {npc:5905} Prate Cloudseer · {area:1717} Razorfen Kraul
	["{npc:5905} also starts Elemental Aid ({area:1717}), the 33-40 chain to The Tempest's Weapons: forever/class/shaman/call-of-air-horde."] = "{npc:5905} startet auch Elementare Hilfe ({area:1717}), die Kette (33-40) zu The Tempest's Weapons: forever/class/shaman/call-of-air-horde.",

	-- Step 12: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {area:484} Freewind Post · {quest:1149} Test of Faith
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\n{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges.\nTaking his {quest:1149} puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death."] = "",
	["the end of the planks"] = "Das Ende der Planken",

	-- Step 13: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {area:484} Freewind Post
	["{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges."] = "{npc:2986} wartet auf dem Tafelberg knapp nordöstlich vom {area:484}, über die Seilbrücken.",
	-- {npc:2986} Dorn Plainstalker · {npc:4490} Grenka Bloodscreech
	["{npc:2986}: {npc:4490}, in the harpy den west of the post"] = "{npc:2986}: {npc:4490}, im Harpyienbau westlich des Postens",

	-- Step 14: Jandia
	-- {npc:4877} Jandia · {area:484} Freewind Post
	["{npc:4877}, the trade supplies vendor, stands inside {area:484}'s inn. The previous guide works her harpies; this is for a character who arrives without them."] = "{npc:4877}, der Handelsware-Lieferant, steht im Gasthaus von {area:484}. Der vorherige Guide kümmert sich um seine Harpies; das ist für einen Charakter, der diese ohne sie ankommt.",
	-- {npc:4877} Jandia · {area:487} Roguefeather Den
	["{npc:4877}: the Screeching harpies of {area:487}"] = "{npc:4877}: die Kreischenden Harpyien vom {area:487}",
	-- {npc:4877} Jandia
	["{npc:4877}: her stolen supplies lie in the same harpy den"] = "{npc:4877}: Ihre gestohlenen Vorräte liegen in derselben Harpyienhöhle",

	-- Step 15: The Screeching Canyon: kill these as you meet them
	-- {area:483} The Screeching Canyon
	["{area:483}: kill these as you meet them"] = "{area:483}: Töte diese, wenn sie dir begegnen",
	-- {area:2097} Darkcloud Pinnacle · {area:487} Roguefeather Den · {npc:4490} Grenka Bloodscreech · {npc:2986} Dorn Plainstalker · {npc:4877} Jandia · {quest:98069} Stolen Freewind Supplies · {zone:1440} Ashenvale · {zone:1441} Thousand Needles
	["West of Freewind Post, below {area:2097}, the harpies of {area:487} (28-30). {npc:4490} (31) walks among them: thin out the harpies around her before you pull her, for {npc:2986}'s claw. {npc:4877}'s harpies and {quest:98069} (on the ground along the foot of the cliff and in the cave up on top) are here for a character who didn't do them in the {zone:1440} & {zone:1441} guide."] = "Westlich von Freewind Post, unterhalb von {area:2097}, die Harpyien von {area:487} (28-30). {npc:4490} (31) läuft unter ihnen: lichte die Harpyien um sie herum aus, bevor du sie ziehst, wegen {npc:2986}'s Klaue. {npc:4877}'s Harpyien und {quest:98069} (auf dem Boden entlang des Fußes der Klippe und in der Höhle oben) sind für einen Charakter da, der sie nicht im {zone:1440}- & {zone:1441}-Guide gemacht hat.",
	-- {quest:98069} Stolen Freewind Supplies
	["{quest:98069}, on the ground around the den"] = "{quest:98069}, auf dem Boden um die Höhle",
	-- {item:5843} Grenka's Claw · {npc:4490} Grenka Bloodscreech
	["{item:5843}, from {npc:4490}"] = "{item:5843}, von {npc:4490}",

	-- Step 16: Jandia
	-- {area:484} Freewind Post
	["Back east to {area:484}."] = "Zurück nach Osten zum {area:484}.",
	-- {npc:4877} Jandia
	["{npc:4877}, inside the inn"] = "{npc:4877}, im Gasthaus",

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
	-- was: ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "Das sind Elite-Mobs: Eine Gruppe wird empfohlen, such dir Leute dafür. {npc:270094} ist ein Elite der Stufe 30: Die meisten Klassen schaffen ihn auf Stufe 32 allein, aber du brauchst eventuell Hilfe. Überspring ihn, wenn du allein bist: Die Route lässt dich die EP wieder ergrinden.\n{npc:270094} läuft die Schluchtstraße östlich des Aufzugs vom {area:484} entlang, auf dem Weg zu den Salzebenen: Töte ihn für sein Herz."
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "",
	-- {item:279186} Stormheart's Still-beating Heart · {npc:270094} Stormheart
	["{item:279186}, from {npc:270094}"] = "{item:279186}, von {npc:270094}",

	-- Step 20: Moktar Krin
	-- {npc:4483} Moktar Krin
	["Take the lift down and follow the canyon east. {npc:4483} camps on the north-western edge of the salt flats."] = "Nimm den Aufzug nach unten und folge der Schlucht nach Osten. {npc:4483} lagert am nordwestlichen Rand der Salzebenen.",

	-- Step 21: Moktar Krin
	-- {quest:1146} The Swarm Grows · {npc:4483} Moktar Krin
	["{quest:1146}' second part is already handed in: take the third part from {npc:4483}, on the north-western edge of the salt flats."] = "{quest:1146}'s zweiter Teil ist bereits abgegeben: nimm den dritten Teil von {npc:4483} am nordwestlichen Rand der Salzwüste.",

	-- Step 22: Mirage Raceway
	-- {area:2240} Mirage Raceway
	["The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "Die Goblins und Gnome von {area:2240} sind neutral und geben Quests an beide Fraktionen.",
	-- {npc:4452} Kravel Koalbeard · {quest:5762} Hemet Nesingwary
	["{npc:4452}'s crate for {quest:5762} in Stranglethorn, later on the route"] = "Die Kiste von {npc:4452} für {quest:5762} im Schlingendorntal, später auf der Route",

	-- Step 23: Shimmering Flats: kill these as you meet them
	-- {area:439} Shimmering Flats
	["{area:439}: kill these as you meet them"] = "{area:439}: Töte diese, wenn sie dir begegnen",
	-- plural, as words: Saltstone Basilisks = {npc:4147} Saltstone Basilisk · Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise · Salt Flats Scavengers = {npc:4154} Salt Flats Scavenger · Sparkleshell Snappers = {npc:4143} Sparkleshell Snapper · Scorpid Terrors = {npc:4139} Scorpid Terror
	-- was: ["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "Nordöstlich der Rennstrecke auf die Ebenen. Die Salzsteinbasilisken (30-31) sonnen sich nordwestlich davon, und die Spiegelpanzerschildkröten (30-31) wandern zwischen ihnen auf den westlichen Ebenen; die Salzwüstenaasfresser und Geier kreisen über den östlichen Ebenen. Jeder Geier droppt einen Knochen, etwa jede dritte Schildkröte einen Panzer.\nVorsicht: Aasfresser und Geier nutzen Hinrichten, wenn deine Gesundheit niedrig ist. Die Spiegelpanzerschnapper (34-35) drängen sich im Nordosten um ein halb vergrabenes Schiff und sind hier über dir: Die Schildkröten der westlichen Ebenen droppen die Panzer genauso oft, also bleib bei ihnen. Hol dir das Gift von den Häschern (31-32) der nördlichen Hälfte und lass die Skorpidschrecker (33-34) weiter südlich in Ruhe."
	["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "",
	-- {item:5795} Hardened Tortoise Shell
	-- plural, as words: Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise
	["{item:5795}, from the Sparkleshell Tortoises of the western flats"] = "{item:5795}, von den Spiegelpanzerschildkröten der westlichen Ebenen",
	-- {object:19868} Rocket Car Rubble
	["{object:19868}, all over the northern flats: pick it on the western flats, away from the Snappers"] = "{object:19868}, überall auf den nördlichen Ebenen: Sammle sie auf den westlichen Ebenen, weg von den Schnappern",
	-- {quest:1104} Salt Flat Venom
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["{quest:1104}, from the Scorpid Reavers of the north half"] = "{quest:1104}, von den Skorpiden-Räubern der Nordhälfte",

	-- Step 24: Mirage Raceway
	["South-west back to the raceway."] = "Nach Südwesten zurück zur Rennstrecke.",
	-- {npc:4452} Kravel Koalbeard · {quest:1111} Wharfmaster Dizzywig · {area:392} Ratchet
	["{npc:4452}: his parts order goes to {quest:1111} in {area:392}, next guide"] = "",
	-- {npc:4454} Fizzle Brassbolts · {zone:1418} Badlands
	["{npc:4454}: his letter goes to Martek in the {zone:1418}, at 39"] = "{npc:4454}: Sein Brief geht an Martek in den {zone:1418}, bei 39",
	-- {npc:4630} Pozzik · {area:392} Ratchet
	["{npc:4630}: for Gazlowe in {area:392}, next guide"] = "",

	-- Step 25: Level 32
	["Level 32"] = "Stufe 32",
	-- {zone:1443} Desolace · {area:1717} Razorfen Kraul
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["The southern flats, the silithid dig and {zone:1443} ahead are 32-35. Still short of 32 after the raceway hand-ins? Kill Scorpid Reavers (31-32) north of the raceway until level 32. Or, with a group, run the {area:1717} dungeon instead."] = "",
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["Scorpid Reavers"] = "Skorpidhäscher",
	-- {npc:4140} Scorpid Reaver
	["grind on {npc:4140}"] = "grinde an {npc:4140}",

	-- Step 26: The southern flats
	["The southern flats"] = "Die südlichen Ebenen",
	-- {npc:5935} Ironeye the Invincible
	-- plural, as words: Saltstone Crystalhides = {npc:4151} Saltstone Crystalhide
	-- was: ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "Südlich der Rennstrecke streifen die Salzsteinkristallhäute (32-33) und Gaffer (34-35) durch das Ende der Ebenen.\nVorsicht: Die Gaffer der Stufe 35 können noch zwei Stufen über dir sein: Pull sie einzeln vom Rand des Lagers, nie zwei zusammen."
	["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats. Stay clear of {npc:5935} (37, rare) further south-east.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "",

	-- Step 27: The Rustmaul Dig Site
	-- {item:5877} Cracked Silithid Carapace · {npc:4132} Silithid Ravager
	-- was: ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "Westlich von ihnen befallen die Silithiden die Grabungsstätte. Sucher und Stockdrohnen laufen zwischen den Hügeln umher; die Eindringlinge (34-35) bleiben in der Stockhöhle. Der erste Silithid, den du tötest, lässt einen {item:5877} fallen: Öffne ihn.\nVorsicht: Stockdrohnen rufen um Hilfe, wenn sie auf 20% Gesundheit fallen, und der {npc:4132} (37, Rare) läuft durch die Grabung: Erledige zuerst draußen die Sucher und Drohnen (32-34) und zieh dann die Eindringlinge (34-35) einzeln vom Höhleneingang."
	["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (36-37, rare) patrols the centre of the dig: work the eastern Searchers and southern Drones outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "",

	-- Step 28: Parts of the Swarm
	["Keep killing silithid along the southern edge of the dig site for the heart, the talons and the carapaces."] = "",

	-- Step 29: Moktar Krin
	-- {npc:4483} Moktar Krin
	["North from the dig to {npc:4483}'s camp on the western edge of the flats."] = "Nördlich von der Grabung zum Lager von {npc:4483} am Westrand der Ebenen.",

	-- Step 30: Mirage Raceway
	-- {area:976} Gadgetzan
	["East to the raceway, on the way south to {area:976}."] = "Nach Osten zur Rennstrecke, auf dem Weg nach Süden nach {area:976}.",

	-- Step 31: Gadgetzan
	-- {zone:1446} Tanaris · {area:976} Gadgetzan · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["South from the raceway over the {zone:1446} border to {area:976}, the walled goblin town: learn its flight path and fly straight to {area:460} for {zone:1443}."] = "",

	-- Step 32: Fly to Sun Rock Retreat
	-- {area:460} Sun Rock Retreat
	["Fly to {area:460}"] = "Flieg nach {area:460}",

	-- Step 33: Braelyn Firehand
	-- {npc:4198} Braelyn Firehand · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["{npc:4198} stands just outside {area:460}, on your way out south to {zone:1443}."] = "",

	-- Step 35: Scrabblescrew's Camp
	-- {zone:1443} Desolace · {npc:11596} Smeed Scrabblescrew
	["Head south out of Stonetalon into {zone:1443} and follow the road south to {npc:11596}'s camp."] = "Geh südlich aus dem Steinkrallengebirge hinaus nach {zone:1443} und folge der Straße nach Süden zum Lager von {npc:11596}.",

	-- Step 36: Takata Steelblade
	-- {npc:5641} Takata Steelblade · {npc:4498} Maurin Bonesplitter · {area:597} Ghost Walker Post · {area:596} Kodo Graveyard
	["{npc:5641} and {npc:4498} wait on the rise west of {area:597}, above the {area:596}."] = "",

	-- Step 37: Takata Steelblade and Maurin Bonesplitter
	-- {npc:5641} Takata Steelblade · {npc:4498} Maurin Bonesplitter
	["{npc:5641} and {npc:4498}"] = "{npc:5641} und {npc:4498}",

	-- Step 38: Extinguished Campfire
	-- {area:597} Ghost Walker Post · {area:596} Kodo Graveyard · {object:417353} Extinguished Campfire (no name in this language: may be words) · {npc:11438} Bibbly F'utzbuckle · {area:603} Sargeron
	["Just west of {area:597} at the edge of the {area:596}, click the {object:417353}: {npc:11438} takes it on your walk back south-west from {area:603}."] = "",
	-- {quest:79229} Highway Robbery · {object:417353} Extinguished Campfire (no name in this language: may be words)
	["{quest:79229}: the {object:417353}"] = "{quest:79229}: das {object:417353}",

	-- Step 39: Ethel Rethor
	-- {area:2405} Ethel Rethor · {npc:11863} Azore Aldamort · {area:599} Thunder Axe Fortress
	["From the rise, north-west across the plain to the ruined tower of {area:2405}: {npc:11863} waits inside. His errand is in {area:599}, the next stop; he takes it back on the walk up the coast later in this guide."] = "Vom Aufschlag nordwestlich über die Ebene zum Ruinen-Turm von {area:2405}: {npc:11863} wartet drin. Sein Auftrag ist in {area:599}, dem nächsten Stop; er nimmt ihn auf dem Weg entlang der Küste später in diesem Guide ab.",

	-- Step 40: Thunder Axe Fortress
	-- {area:599} Thunder Axe Fortress · {item:6436} Burning Gem · {object:176581} Hand of Iruxos Crystal · {npc:11876} Demon Spirit · {zone:1443} Desolace · {npc:13019} Burning Blade Seer · {item:20310} Flayed Demon Skin · {quest:1480} The Corrupter · {npc:4498} Maurin Bonesplitter
	-- plural, as words: Burning Blade Augurs = {npc:4663} Burning Blade Augur
	["{area:599} is to the east. Work the Burning Blade Augurs (30-31) along the outer northern courtyard to fill the {item:6436} before each cultist dies; stay away from the red {object:176581} inside the main hall, whose {npc:11876} (37) waits for the second {zone:1443} visit. The {npc:13019} stands on the fortress's top floor with the Sceptre. Keep killing outer Augurs and Reavers until a {item:20310} drops: it starts {quest:1480} for {npc:4498}."] = "",
	["On the top floor"] = "Im obersten Stockwerk",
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
	["{npc:5641}: for {npc:5640} in {zone:1454}, next guide"] = "{npc:5641}: für {npc:5640} in {zone:1454}, nächster Guide",
	-- {npc:5641} Takata Steelblade
	-- was: ["{npc:5641}'s next errand sends you after a demon lord with an elite guard: skip it."] = "{npc:5641}s nächster Auftrag schickt dich zu einem Dämonenfürsten mit Elitewache: Überspring ihn."
	["{npc:5641}'s next errand sends you after a demon lord with an elite guard: leave it."] = "",

	-- Step 45: Kodo Graveyard
	-- {npc:4702} Ancient Kodo · {npc:11596} Smeed Scrabblescrew · {item:13892} Kodo Kombobulator · {npc:11521} Kodo Apparition
	-- plural, as words: Carrion Horrors = {npc:4695} Carrion Horror
	-- was: ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "Benutze {item:13892} von {npc:11596} an einem Alten, Sterbenden oder {npc:4702} auf dem Friedhof und führe den gezähmten Kodo zurück zu {npc:11596}. Sprich an seinem Lager mit dem Kodo: Das zählt ihn und lässt dich den nächsten zähmen. Fünf Kodos, einen nach dem anderen. Vorsicht: Lass die Kodoschädel am Boden in Ruhe: Wenn du einen öffnest, erscheint eine {npc:11521} (37-38), die hart zuschlägt."
	["Tame an Aged, Dying or {npc:4702} along the graveyard's northern edge (away from the level 35-37 Carrion Horrors further south) with {npc:11596}'s {item:13892} and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "",
	-- {npc:4702} Ancient Kodo
	["on an Aged, Dying or {npc:4702} at the graveyard's northern edge; don't kill it"] = "",
	-- {npc:11596} Smeed Scrabblescrew
	["the tamed kodo, at {npc:11596}'s camp: talk to it, five times"] = "das gezähmte Kodo, im Lager von {npc:11596}: sprich fünfmal mit ihm",

	-- Step 47: Shadowprey Village
	-- {area:606} Gelkis Village
	["Head west to the troll village on the coast, keeping clear of the {area:606} on the way."] = "Fahre nach Westen zum Küsten-Troll-Dorf, halte dich auf dem Weg von {area:606} fern.",
	-- {npc:11877} Roon Wildmane · {quest:5762} Hemet Nesingwary
	["{npc:11877}: for {quest:5762} in Stranglethorn, next guide"] = "{npc:11877}: für {quest:5762} im Schlingendorntal, nächster Guide",
	-- {npc:6726} Thalon
	["{npc:6726}, at the village's south-west end"] = "{npc:6726}, am südwestlichen Ende des Dorfes",

	-- Step 48: Drulzegar Skraghook
	-- {npc:12340} Drulzegar Skraghook · {npc:12031} Mai'Lahii · {quest:6143} Other Fish to Fry · {area:598} Sar'theris Strand
	["{npc:12340} stands at the village's south end, near {npc:12031}. At your level his {quest:6143} fits the walk north along the coast: the southern half of {area:598}, from level 34."] = "{npc:12340} steht am südlichen Ende des Dorfes, nahe bei {npc:12031}. Auf deiner Stufe passt sein {quest:6143} in den Weg die Küste entlang nach Norden: die Südhälfte von {area:598}, ab Stufe 34.",

	-- Step 49: Ethel Rethor
	-- {npc:11863} Azore Aldamort · {area:2406} Ranazjar Isle
	["North along the coast, then inland to {npc:11863}'s tower. The coast's clams and naga come next, on one walk north to {area:2406}."] = "Nördlich entlang der Küste, dann ins Land zu {npc:11863}'s Turm. Die Küsse und Naga der Küste folgen als nächstes, auf einem Spaziergang nach Norden zu {area:2406}.",
	-- {npc:11863} Azore Aldamort · {item:15803} Book of the Ancients · {npc:12369} Lord Kragaru · {area:2406} Ranazjar Isle · {zone:1443} Desolace
	["{npc:11863}'s next errand, the {item:15803}, needs {npc:12369} (38) out on {area:2406}: leave it for the second {zone:1443} visit."] = "",

	-- Step 50: Rackmore's Log
	-- {object:177787} Rackmore's Log · {npc:11863} Azore Aldamort
	["{object:177787} lies on the ground just south-west of {npc:11863}'s tower, on the way down to the shore, and its two keys drop only while its quest is in the log."] = "{object:177787} liegt auf dem Boden unmittelbar südwestlich von {npc:11863}s Turm, auf dem Weg zum Strand, und seine zwei Schlüssel fallen nur, solange seine Quest im Log ist.",

	-- Step 51: Clam beds
	["Clam beds"] = "Muschelbänke",
	-- {item:15874} Soft-shelled Clam · {item:15878} Rackmore's Silver Key
	-- plural, as words: Giant Softshell Clams = {object:177784} Giant Softshell Clam · Enraged Reef Crawlers = {npc:12347} Enraged Reef Crawler · Drysnap Crawlers = {npc:11562} Drysnap Crawler
	["West to the shore. Giant Softshell Clams lie in the shallows and the Enraged Reef Crawlers walk the beach: each clam you open on the sea floor, and some crawlers, give a {item:15874}. Open each one in your bags for its meat.\nThe Drysnap Crawlers and Pincers on the same beach carry {item:15878}, about one in seven."] = "Geh nach Westen zum Ufer. Riesen-Weichpanzermuscheln liegen im Flachwasser, und die Wütenden Riffkriecher laufen am Strand: Jede Muschel, die du am Meeresgrund öffnest, und manche Kriecher geben eine {item:15874}. Öffne jede davon in deinen Taschen für ihr Fleisch.\nDie Trockenschnappkriecher und -zwicker am selben Strand tragen {item:15878}, etwa jeder siebte.",
	-- plural, as words: Giant Softshell Clams = {object:177784} Giant Softshell Clam
	["Giant Softshell Clams, on the sea floor"] = "Riesige Weichschalenmuscheln, auf dem Meeresgrund",
	-- {item:15874} Soft-shelled Clam
	["{item:15874}: open it in your bags"] = "{item:15874}: Öffne sie in deinen Taschen",
	["Underwater"] = "Unter Wasser",
	-- {item:15878} Rackmore's Silver Key
	["{item:15878}, from the Drysnap crabs"] = "{item:15878}, von den Trockenschnappkrabben",

	-- Step 52: Sar'theris Strand
	-- {area:598} Sar'theris Strand · {item:15881} Rackmore's Golden Key · {zone:1443} Desolace
	-- was: ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at about 37."] = "Weiter nach Norden zum {area:598} für {item:15881}: Jeder Slitherblade kann ihn fallen lassen.\nVorsicht: Die Myrmidonen (34-35) halten mit den Meerhexen und Orakeln (34-36, Zauberwirker) die Nordhälfte des Strands, bis zu zwei Stufen über dir mit 33: Bearbeite die Naga und Zauberinnen (32-33) der Südhälfte, bis der Schlüssel fällt, und heb dir den Norden für den zweiten Besuch in {zone:1443} auf, bei etwa Stufe 37."
	["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters): work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at about 37."] = "",
	-- {item:15881} Rackmore's Golden Key
	["{item:15881}, from the southern Slitherblade naga"] = "",

	-- Step 53: Sar'theris Strand: Other Fish to Fry
	["Stay in the southern half of the strand, where Rackmore's key drops: eight Myrmidons (34-35) walk there among the Naga, Sorceresses and Warriors (32-34).\nCareful: the northern half belongs to the Sea Witches (35-36, casters) and, at its tip, the Tidehunters (36-37): keep south of the middle of the beach."] = "Bleib in der Südhälfte des Strands, wo Rackmores Schlüssel fällt: Acht Myrmidonen (34-35) laufen dort zwischen Naga, Zauberinnen und Kriegern (32-34) umher.\nVorsicht: Die Nordhälfte gehört den Meerhexen (35-36, Zauberwirker) und an ihrer Spitze den Gezeitenjägern (36-37): Bleib südlich der Mitte des Strands.",
	-- {npc:4714} Slitherblade Myrmidon
	["{npc:4714}, in the strand's southern half"] = "{npc:4714}, in der Südhälfte des Strands",

	-- Step 54: Rackmore's Chest
	-- {area:2406} Ranazjar Isle · {object:177786} Rackmore's Chest · {object:177673} Serpent Statue
	["Swim out to {area:2406} off the far northern tip: {object:177786} stands on the shore beside the {object:177673}. Open it with both keys; leave the statue alone."] = "Schwimm hinaus nach {area:2406} vor der äußersten Nordspitze: {object:177786} steht am Ufer neben der {object:177673}. Öffne sie mit beiden Schlüsseln; lass die Statue in Ruhe.",

	-- Step 55: Shadowprey Village
	-- {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff
	["Hearth to Shadowprey (you bound it on the way in), or walk back south along the coast. The next guide flies straight from here to {zone:1454} (or {zone:1456} for Druids)."] = "",
	-- {item:14547} Hand of Iruxos · {npc:12340} Drulzegar Skraghook · {quest:6143} Other Fish to Fry · {zone:1443} Desolace
	-- was: ["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at about 37: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "Taigas {item:14547}, {npc:12340}'s {quest:6143} (außer wenn du es am Strand gemacht hast) und die anderen 37-40-Quests von {zone:1443} warten auf den zweiten Besuch, bei etwa Stufe 37: die nächsten Guides fliegen nach {zone:1454} und nehmen das Zeppelin nach {zone:1434}."
	["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at about 37."] = "",

	-- Step 56: Drulzegar Skraghook
	-- {npc:12340} Drulzegar Skraghook · {npc:12031} Mai'Lahii
	["{npc:12340}, near {npc:12031}"] = "{npc:12340}, nahe bei {npc:12031}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back across to {npc:2986}'s mesa north-east of the post, then take the lift down to the canyon floor. {npc:2986}'s next test, {npc:4499}, is an elite: leave it."] = "Zurück hinüber zum Tafelberg von {npc:2986} nordöstlich des Postens, dann nimm den Aufzug hinunter auf den Schluchtboden. Die nächste Prüfung von {npc:2986}, {npc:4499}, ist ein Elite: Lass ihn aus.",
	-- ["Back north-west to the post, on your way west."] = "Wieder nordwestlich zurück zum Posten, auf dem Weg nach Westen.",
	-- ["Back south to {npc:11863}'s tower."] = "Zurück nach Süden zu {npc:11863}s Turm.",
	-- ["Back to {area:1637}"] = "Zurück nach {area:1637}",
	-- ["Back west to {npc:11863}."] = "Zurück nach Westen zu {npc:11863}.",
	-- ["Crossroads flight master"] = "Flugmeister des Wegekreuzes",
	-- ["East from the fortress along the northern hills to the satyrs' ruins of {area:603}. The Shadowstalkers walk unseen.\nCareful: Hatefury Rogues use Hide when they spawn, so they are stealthed until you find them."] = "Von der Festung nach Osten entlang der nördlichen Hügel zu den Satyrn-Ruinen von {area:603}. Die Shadowstalkers laufen unsichtbar umher.\nVorsicht: Schurken der Zornsäer benutzen Tarnung, wenn sie erscheinen, daher sind sie getarnt, bis du sie findest.",
	-- ["East onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it; the Sparkleshell tortoises crowd round a half-buried ship in the north-east, and the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low; the Snappers (34-35) hit hardest of the tortoises."] = "Östlich auf die Ebenen. Die Saltstone-Basilisken (30-31) sonnen sich nordwestlich davon; die Sparkleshell-Schildkröten drängen sich um ein halb vergrabenes Schiff im Nordosten, und die Aasfresser und Geier der Salzebenen kreisen über den östlichen Ebenen. Jeder Geier lässt einen Knochen fallen, etwa jede dritte Schildkröte einen Panzer.\nVorsicht: Aasfresser und Geier benutzen Hinrichten, wenn deine Gesundheit niedrig ist; die Schnapper (34-35) schlagen von den Schildkröten am härtesten zu.",
	-- ["Fly to the Crossroads"] = "Flieg zum Wegekreuz",
	-- ["Head east past {area:599} and along the northern hills to the satyrs' ruins of {area:603}. Kill every kind you meet for {npc:268705}; the Shadowstalkers walk unseen.\nCareful: Hatefury Rogues use Hide when they spawn, so they are stealthed until you find them."] = "Geh nach Osten an der {area:599} vorbei und entlang der nördlichen Hügel zu den Satyrruinen von {area:603}. Töte jede Art, der du begegnest, für {npc:268705}; die Schattenpirscher gehen unsichtbar.\nVorsicht: Hatefury-Schurken benutzen Verstecken, wenn sie erscheinen, also sind sie getarnt, bis du sie findest.",
	-- ["Head east to {area:599}. Beat a Burning Blade cultist down, then use the {item:6436} on it before it dies to fill one {item:6435}. The {npc:13019} stands on the fortress's top floor with the Sceptre. The cultists also drop a {item:20310} now and then (1-5%); if one drops, read it. Leave the red {object:176581} for now: its {npc:11876} is 37, and the second {zone:1443} visit comes back for it."] = "Geh nach Osten zur {area:599}. Prügle einen Kultisten der Brennenden Klinge nieder und benutze dann den {item:6436} an ihm, bevor er stirbt, um einen {item:6435} zu füllen. Der {npc:13019} steht im obersten Stockwerk der Festung mit dem Zepter. Die Kultisten lassen hin und wieder auch eine {item:20310} fallen (1-5%); wenn eine fällt, lies sie. Lass den roten {object:176581} vorerst in Ruhe: Sein {npc:11876} ist Stufe 37, und der zweite Besuch in {zone:1443} kommt dafür zurück.",
	-- ["Head east to {area:599}. Beat a Burning Blade cultist down, then use the {item:6436} on it before it dies to fill one {item:6435}. The {npc:13019} stands on the fortress's top floor with the Sceptre. The cultists also drop a {item:20310} now and then (1-5%); if one drops, read it. {quest:5381}: clear the middle of the largest building, then use the {item:14523} on the red {object:176581} there. A {npc:11876} (37) comes out: kill it for the {item:13542}."] = "Geh nach Osten zur {area:599}. Prügle einen Kultisten der Brennenden Klinge nieder und benutze dann den {item:6436} an ihm, bevor er stirbt, um einen {item:6435} zu füllen. Die {npc:13019} steht im obersten Stockwerk der Festung mit dem Zepter. Die Kultisten lassen hin und wieder auch eine {item:20310} fallen (1-5%); wenn eine fällt, lies sie. {quest:5381}: Räume die Mitte des größten Gebäudes und benutze den {item:14523} an dem roten {object:176581} dort. Ein {npc:11876} (37) kommt heraus: Töte ihn für die {item:13542}.",
	-- ["Head north along the coast, then inland to the ruined tower of {area:2405}: {npc:11863} waits inside. The coast's clams and naga come after {area:599}, on one walk north to {area:2406}."] = "Geh die Küste entlang nach Norden, dann landeinwärts zum verfallenen Turm von {area:2405}: {npc:11863} wartet darin. Die Muscheln und Naga der Küste kommen nach {area:599}, auf einem Weg nach Norden bis zur {area:2406}.",
	-- ["Head north up the coast. Giant Softshell Clams lie in the shallows and the Enraged Reef Crawlers walk the beach; open each clam in your bags for its meat."] = "Geh die Küste nach Norden hinauf. Riesen-Weichpanzermuscheln liegen im Flachwasser, und die Wütenden Riffkriecher laufen am Strand; öffne jede Muschel in deinen Taschen für ihr Fleisch.",
	-- ["Head west to the troll village on the coast, keeping clear of the {area:606} on the way. {npc:268705} stands on the path just north of the village.\n{npc:268705} may not be here on Forever: if {npc:268705} doesn't offer {quest:97265}, skip it."] = "Geh nach Westen zum Trolldorf an der Küste und halte dich unterwegs vom {area:606} fern. {npc:268705} steht auf dem Pfad direkt nördlich des Dorfes.\n{npc:268705} ist in Forever vielleicht nicht hier: Wenn {npc:268705} {quest:97265} nicht anbietet, überspringe sie.",
	-- ["Hearth to Shadowprey (you bound it on the way in), or walk back south along the coast."] = "Ruhestein zu Shadowprey (gebunden auf dem Weg herein), oder laufe südlich entlang der Küste zurück.",
	-- ["Keep killing silithid at the dig site for the heart, the talons and the carapaces."] = "Töte weiter Silithiden an der Grabungsstätte für das Herz, die Klauen und die Panzer.",
	-- ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at 38."] = "Weiter nach Norden zum {area:598} für {item:15881}: Jeder Slitherblade kann ihn fallen lassen.\nVorsicht: Die Myrmidonen (34-35) halten mit den Meerhexen und Orakeln (34-36, Zauberwirker) die Nordhälfte des Strands, bis zu zwei Stufen über dir mit 33: Bearbeite die Naga und Zauberinnen (32-33) der Südhälfte, bis der Schlüssel fällt, und heb dir den Norden für den zweiten Besuch in {zone:1443} auf, mit 38.",
	-- ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at about 37."] = "Weiter nach Norden zum {area:598} für {item:15881}: Jeder Slitherblade kann ihn fallen lassen.\nVorsicht: Die Myrmidonen (34-35) halten mit den Meerhexen und Orakeln (34-36, Zauberwirker) die Nordhälfte des Strands, bis zu zwei Stufen über dir mit 33: Bearbeite die Naga und Zauberinnen (32-33) der Südhälfte, bis der Schlüssel fällt, und heb dir den Norden für den zweiten Besuch in {zone:1443} auf, bei etwa Stufe 37.",
	-- ["Keep north to {area:598}. The Slitherblade Myrmidons, Naga and Sorceresses hold the beach; pull them one at a time. Any Slitherblade can drop {item:15881}."] = "Geh weiter nach Norden zum {area:598}. Die Myrmidonen, Naga und Zauberinnen der Schlangenschuppen halten den Strand; zieh sie einzeln. Jede Schlangenschuppe kann {item:15881} droppen.",
	-- ["Level 32.5"] = "Stufe 32,5",
	-- ["Level 33"] = "Stufe 33",
	-- ["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "Nordöstlich der Rennstrecke auf die Ebenen. Die Salzsteinbasilisken (30-31) sonnen sich nordwestlich davon, und die Spiegelpanzerschildkröten (30-31) wandern zwischen ihnen auf den westlichen Ebenen; die Salzwüstenaasfresser und Geier kreisen über den östlichen Ebenen. Jeder Geier droppt einen Knochen, etwa jede dritte Schildkröte einen Panzer.\nVorsicht: Aasfresser und Geier nutzen Hinrichten, wenn deine Gesundheit niedrig ist. Die Spiegelpanzerschnapper (34-35) drängen sich im Nordosten um ein halb vergrabenes Schiff und sind hier über dir: Die Schildkröten der westlichen Ebenen droppen die Panzer genauso oft, also bleib bei ihnen. Hol dir das Gift von den Häschern (31-32) der nördlichen Hälfte und lass die Skorpidschrecker (33-34) weiter südlich in Ruhe.",
	-- ["Run {area:133} with a group when it suits you: {npc:7800} at the end drops his Safe Combination; open his safe behind the northern bomb pillar for the {item:9153}."] = "Lauf {area:133} mit einer Gruppe, wenn es dir passt: {npc:7800} am Ende lässt seine Safe-Kombination fallen; öffne seinen Safe hinter der nördlichen Bombensäule für die {item:9153}.",
	-- ["Scorpashi Lashers"] = "Scorpashi-Peitscher",
	-- ["Shadowprey's {quest:5381} and the coast's naga want 33. Below that? The Kolkar centaurs (30-32) of {area:609}, a short way east of {npc:11596}'s camp, are the nearest camp at your level: kill them until level 33. The Scorpashi Lashers (34-35) on the slopes north of the camp are higher. Or, with a group, run the {area:1717} dungeon instead."] = "Shadowpreys {quest:5381} und die Naga der Küste wollen 33. Darunter? Die Kolkar-Zentauren (30-32) von {area:609}, ein kurzes Stück östlich vom Lager von {npc:11596}, sind das nächste Lager auf deiner Stufe: Töte sie, bis du Stufe 33 bist. Die Scorpashi-Peitscher (34-35) an den Hängen nördlich des Lagers sind höher. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:1717}.",
	-- ["South from the raceway over the {zone:1446} border to {area:976}, the walled goblin town: learn its flight path and fly back to {area:484} from there, which is quicker than the walk west across the flats, and the next guides fly straight to {area:976}."] = "Von der Rennstrecke nach Süden über die Grenze nach {zone:1446} bis {area:976}, der ummauerten Goblinstadt: Lerne dort die Flugroute und flieg von dort zurück zum {area:484}; das ist schneller als der Weg nach Westen über die Ebene, und die nächsten Guides fliegen direkt nach {area:976}.",
	-- ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats."] = "Südlich der Rennstrecke streifen die Saltstone-Kristallhäute (32-33) und Gaffer (34-35) durch das Ende der Ebenen.",
	-- ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "Südlich der Rennstrecke streifen die Salzsteinkristallhäute (32-33) und Gaffer (34-35) durch das Ende der Ebenen.\nVorsicht: Die Gaffer der Stufe 35 können noch zwei Stufen über dir sein: Pull sie einzeln vom Rand des Lagers, nie zwei zusammen.",
	-- ["South to {area:609}. {quest:1365} (35) walks among the tents on the east side with a Battle Lord or two (32-33): clear around him, then pull him alone at full health.\nCareful: Kolkar Battle Lords call nearby allies within 30 yd once they fall to 20% health."] = "Nach Süden zum {area:609}. {quest:1365} (35) läuft zwischen den Zelten auf der Ostseite umher, mit einem oder zwei Schlachtfürsten (32-33): Räume um ihn herum und zieh ihn dann allein bei voller Gesundheit.\nVorsicht: Kolkar-Schlachtfürsten rufen nahe Verbündete im Umkreis von 30 yd, sobald sie auf 20% Gesundheit fallen.",
	-- ["South to {area:609}. {quest:1365} (35) walks among the tents on the east side with a Battle Lord or two (32-33): clear around him, then pull him alone at full health.\nCareful: {quest:1365} is level 35, about two levels over you here, and Kolkar Battle Lords call nearby allies within 30 yd once they fall to 20% health."] = "Nach Süden bis {area:609}. {quest:1365} (35) geht zwischen den Zelten auf der Ostseite mit einem oder zwei Kolkar-Kampffürsten (32-33) umher: räume ringsum auf, dann zieh ihn allein mit voller Gesundheit.\nVorsicht: {quest:1365} ist Stufe 35, hier etwa zwei Stufen über dir, und die Kolkar-Kampffürsten rufen nahe Verbündete innerhalb von 30 Metern, sobald sie auf 20 % Gesundheit fallen.",
	-- ["South-east of Smeed's camp, the Magram centaurs camp in the hills. The Scouts and Outrunners (32-33) and the Wranglers (33-34) hold the camp's north-western edge; any centaur can drop an ear for {npc:5395} and a {item:254432} for Gurda. Careful on the way: Scorpashi Venomlashes (38-39) and Dread Rippers (39-40) roam the ground just west of the camp's edge: give them room.\nCareful: the Stormers and Pack Runners (34-35), Marauders and Maulers (35-36) and the Bonepaws (37-38) hold the middle and south of the camp: stay on its north-western edge and pull one at a time."] = "Südöstlich von Smeeds Lager lagern die Magram-Zentauren in den Hügeln. Die Scouts und Outrunners (32-33) sowie die Wranglers (33-34) halten den Nordwestrand des Lagers; jeder Zentaur kann ein Ohr für {npc:5395} und {item:254432} für Gurda fallen lassen. Vorsicht auf dem Weg: Scorpashi Venomlashes (38-39) und Schreckensschlitzer (39-40) streifen direkt westlich des Lagerrands umher: Gib ihnen Raum.\nVorsicht: Die Stormers und Pack Runners (34-35), Marauders und Maulers (35-36) und die Bonepaws (37-38) halten die Mitte und den Süden des Lagers: Bleibe am Nordwestrand und ziehe einen nach dem anderen.",
	-- ["South-west down the road to the post."] = "Nach Südwesten die Straße hinunter zum Posten.",
	-- ["South-west down the road to the post: {npc:5641} and {npc:4498} on the rise west of it, {npc:5395} and {npc:5412} side by side in the post."] = "Südwestlich entlang der Straße zum Posten: {npc:5641} und {npc:4498} auf der Anhebung westlich davon, {npc:5395} und {npc:5412} nebeneinander im Posten.",
	-- ["Sparkleshell Snappers"] = "Sparkleshell-Schnapper",
	-- ["Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}. He is well above you: rest to full first. {object:177786} stands on the shore beside the statue: open it with both keys."] = "Schwimm vor der äußersten Nordspitze hinaus zur {area:2406} und benutze den {item:15766} an der {object:177673}: {npc:12369} (38) erhebt sich; töte ihn für das {quest:6027}. Er ist deutlich stärker als du: Ruh dich vorher voll aus. {object:177786} steht am Ufer neben der Statue: Öffne sie mit beiden Schlüsseln.",
	-- ["Taiga's {item:14547}, Drulzegar's Other Fish to Fry and {zone:1443}'s other 37-40 quests wait for the second visit, at 38: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "Taigas {item:14547}, Drulzegars Andere Fische braten und die anderen Quests für 37-40 in {zone:1443} warten auf den zweiten Besuch, bei 38: Die nächsten Guides fliegen nach {zone:1454} und nehmen den Zeppelin nach {zone:1434}.",
	-- ["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at about 37: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "Taigas {item:14547}, {npc:12340}'s {quest:6143} (außer wenn du es am Strand gemacht hast) und die anderen 37-40-Quests von {zone:1443} warten auf den zweiten Besuch, bei etwa Stufe 37: die nächsten Guides fliegen nach {zone:1454} und nehmen das Zeppelin nach {zone:1434}.",
	-- ["The flats' south and the silithid dig are 32-35, {zone:1443}'s quests 32-38. Still below 32 after the raceway's hand-ins? Back north on the flats, the Scorpid Reavers (31-32) roam among the basilisks and tortoises: kill them until level 32; leave the Sparkleshell Snappers (34-35) and the Scorpid Terrors (33-34) alone. Or, with a group, run the {area:1717} dungeon instead."] = "Der Süden der Ebenen und die Silithidengrabung sind 32-35, die Quests in {zone:1443} 32-38. Nach den Abgaben an der Rennstrecke noch unter 32? Zurück nach Norden auf die Ebenen, dort streifen die Skorpidhäscher (31-32) zwischen Basilisken und Schildkröten umher: Töte sie bis Stufe 32; lass die Spiegelpanzerschnapper (34-35) und die Skorpidschrecker (33-34) in Ruhe. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:1717}.",
	-- ["The {quest:6027}"] = "Das {quest:6027}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "Das sind Elite-Mobs: Eine Gruppe wird empfohlen, such dir Leute dafür. {npc:270094} ist ein Elite der Stufe 30: Die meisten Klassen schaffen ihn auf Stufe 32 allein, aber du brauchst eventuell Hilfe. Überspring ihn, wenn du allein bist: Die Route lässt dich die EP wieder ergrinden.\n{npc:270094} läuft die Schluchtstraße östlich des Aufzugs vom {area:484} entlang, auf dem Weg zu den Salzebenen: Töte ihn für sein Herz.",
	-- ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time."] = "Benutze {item:13892} von {npc:11596} an einem Alten, Sterbenden oder {npc:4702} auf dem Friedhof und führe den gezähmten Kodo zurück zu {npc:11596}. Sprich an seinem Lager mit dem Kodo: Das zählt ihn und lässt dich den nächsten zähmen. Fünf Kodos, einen nach dem anderen.",
	-- ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "Benutze {item:13892} von {npc:11596} an einem Alten, Sterbenden oder {npc:4702} auf dem Friedhof und führe den gezähmten Kodo zurück zu {npc:11596}. Sprich an seinem Lager mit dem Kodo: Das zählt ihn und lässt dich den nächsten zähmen. Fünf Kodos, einen nach dem anderen. Vorsicht: Lass die Kodoschädel am Boden in Ruhe: Wenn du einen öffnest, erscheint eine {npc:11521} (37-38), die hart zuschlägt.",
	-- ["West of Freewind Post, below {area:2097}, the harpies of {area:487} (28-30). The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s; her {quest:98069} lie on the ground along the foot of the cliff and in the cave up on top. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her, for {npc:2986}'s claw."] = "Westlich vom Freiwindposten, unterhalb von {area:2097}, die Harpyien vom {area:487} (28-30). Die Kreischenden Harpyien, Schurkenfedern und Windrufer dort sind für {npc:4877}; ihre {quest:98069} liegen am Fuß der Klippe auf dem Boden und in der Höhle oben. {npc:4490} (31) läuft zwischen ihnen umher: Dünn die Harpyien um sie herum aus, bevor du sie pullst, für die Klaue für {npc:2986}.",
	-- ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "Westlich von ihnen befallen die Silithiden die Grabungsstätte. Sucher und Stockdrohnen laufen zwischen den Hügeln umher; die Eindringlinge (34-35) bleiben in der Stockhöhle. Der erste Silithid, den du tötest, lässt einen {item:5877} fallen: Öffne ihn.\nVorsicht: Stockdrohnen rufen um Hilfe, wenn sie auf 20% Gesundheit fallen, und der {npc:4132} (37, Rare) läuft durch die Grabung: Erledige zuerst draußen die Sucher und Drohnen (32-34) und zieh dann die Eindringlinge (34-35) einzeln vom Höhleneingang.",
	-- ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health."] = "Westlich von ihnen befallen die Silithiden die Grabungsstätte. Sucher und Stockdrohnen laufen zwischen den Hügeln umher; die Eindringlinge (34-35) bleiben in der Stockhöhle. Der erste Silithid, den du tötest, lässt einen {item:5877} fallen: Öffne ihn.\nVorsicht: Stockdrohnen rufen um Hilfe, wenn sie auf 20% Gesundheit fallen.",
	-- ["West to Shadowprey: your hearthstone is bound there."] = "Nach Westen nach Shadowprey: Dein Ruhestein ist dort gebunden.",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\n{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges.\nFor the {quest:1149}, walk off the end of the planks beside him: you land safely."] = "Das hast du beim früheren Besuch der Route hier verpasst: Es kommt jetzt zuerst. Es geht schnell und öffnet die Quests danach.\n{npc:2986} wartet auf dem Tafelberg knapp nordöstlich vom {area:484}, über die Seilbrücken.\nFür {quest:1149} geh über das Ende der Planken neben ihm hinaus: Du landest sicher.",
	-- ["for the second {zone:1443} visit, in forever/horde/30-40/04-dustwallow-marsh"] = "für den zweiten Besuch in {zone:1443}, in forever/horde/30-40/04-dustwallow-marsh",
	-- ["for {npc:4483} in the {area:439}, later in this guide"] = "für {npc:4483} in den {area:439}, später in diesem Guide",
	-- ["grind on {npc:4143}"] = "grinde an {npc:4143}",
	-- ["grind on {npc:4635}"] = "grinde an {npc:4635}",
	-- ["on an Aged, Dying or {npc:4702} in the graveyard; don't kill it"] = "an einem Aged Kodo, Dying Kodo oder {npc:4702} auf dem Friedhof; töte es nicht",
	-- ["{area:484} flight master"] = "Flugmeister von {area:484}",
	-- ["{area:599} is to the east. The {item:6436} fills one {item:6435} from a Burning Blade cultist brought low before it dies. The {npc:13019} stands on the fortress's top floor with the Sceptre. The cultists also drop a {item:20310} now and then (1-5%), which starts a quest. The red {object:176581} waits: its {npc:11876} is 37, and the second {zone:1443} visit comes back for it."] = "{area:599} liegt im Osten. Das {item:6436} füllt ein {item:6435} aus einem Kultisten der Brennenden Klinge, den du vor seinem Tod schwer verletzt hast. {npc:13019} steht im obersten Stockwerk der Festung mit dem Zepter. Die Kultisten lassen auch ab und zu ein {item:20310} fallen (1-5%), das eine Quest startet. Das rote {object:176581} wartet: Sein {npc:11876} ist 37, und der zweite Besuch in {zone:1443} holt es nach.",
	-- ["{item:14523}, on the {object:176581}"] = "{item:14523}, am {object:176581}",
	-- ["{item:15766}, on the {object:177673}"] = "{item:15766}, an {object:177673}",
	-- ["{item:15881}, from the Slitherblade naga"] = "{item:15881}, von den Schlangenschuppen-Naga",
	-- ["{item:254432}, from the same centaurs"] = "{item:254432}, von denselben Kentauren",
	-- ["{item:6067}, from the Magram Scouts, Outrunners and Wranglers"] = "{item:6067}, von den Magram-Aufklärern, Ausläufern und Konditionierern",
	-- ["{npc:10537} stands in the middle of the post, on the way to the flight master."] = "{npc:10537} steht in der Mitte des Postens, auf dem Weg zum Flugmeister.",
	-- ["{npc:10537}: for {npc:11259} in {zone:1443}, next"] = "{npc:10537}: für {npc:11259} in {zone:1443}, als Nächstes",
	-- ["{npc:11259}, up on the rise"] = "{npc:11259}, oben auf der Anhöhe",
	-- ["{npc:11624}'s Portals of the Legion and {zone:1443}'s other 38-40 quests wait for the second visit, at 38: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "Die Portale der Legion von {npc:11624} und die anderen Quests für 38-40 in {zone:1443} warten auf den zweiten Besuch, bei 38: Die nächsten Guides fliegen nach {zone:1454} und nehmen den Zeppelin nach {zone:1434}.",
	-- ["{npc:11863}'s next errand, the {item:15803}, needs {npc:12369} (38) out on {area:2406}: leave it, he is over your level."] = "Der nächste Auftrag von {npc:11863}, das {item:15803}, braucht {npc:12369} (38) draußen auf {area:2406}: Lass es, er ist über deiner Stufe.",
	-- ["{npc:268705}, on the path just north of the village"] = "{npc:268705}, auf dem Pfad direkt nördlich des Dorfes",
	-- ["{npc:268705}: the Hatefury satyrs of {area:603}, later in this guide"] = "{npc:268705}: die Hatefury-Satyrn von {area:603}, später in diesem Guide",
	-- ["{npc:3412}'s workshop is in the {object:172958}. {quest:2841} is {area:133}'s last boss: great XP if you run it with a group. Run it whenever your group is ready; hand it in on a later {zone:1454} stop."] = "Die Werkstatt von {npc:3412} ist im {object:172958}. {quest:2841} ist der letzte Boss von {area:133}: tolle EP, wenn du ihn mit einer Gruppe machst. Mach es, wann immer deine Gruppe bereit ist; gib es bei einem späteren Halt in {zone:1454} ab.",
	-- ["{npc:3428} stands beside the Crossroads flight master."] = "{npc:3428} steht neben dem Flugmeister des Wegekreuzes.",
	-- ["{npc:3428}'s {quest:1145} needed level 29 on the last guide's Crossroads stop: take it now, on a short flight to the Crossroads and back."] = "{quest:1145} von {npc:3428} brauchte beim Halt am Wegekreuz im letzten Guide Stufe 29: Nimm sie jetzt an, mit einem kurzen Flug zum Wegekreuz und zurück.",
	-- ["{npc:3428}: for {npc:4485} in {zone:1454}"] = "{npc:3428}: für {npc:4485} in {zone:1454}",
	-- ["{npc:4452}: his parts order goes to {quest:1111} in {area:392}, later on the route"] = "{npc:4452}: Seine Teilebestellung geht später auf der Route an {quest:1111} in {area:392}",
	-- ["{npc:4485} stands in the {object:172958}."] = "{npc:4485} steht im {object:172958}.",
	-- ["{npc:4630}: for Gazlowe in {area:392}, later on the route"] = "{npc:4630}: für Gazlowe in {area:392}, später auf der Route",
	-- ["{npc:4671}, on the way south"] = "{npc:4671}, auf dem Weg nach Süden",
	-- ["{npc:4877}, the trade supplies vendor, stands inside {area:484}'s inn."] = "{npc:4877}, die Handwerkswarenhändlerin, steht im Gasthaus vom {area:484}.",
	-- ["{npc:5395} now offers Centaur Bounty: the second {zone:1443} visit, at 38, takes it on its way to the {area:607}."] = "{npc:5395} bietet jetzt Centaur Bounty an: Der zweite Besuch in {zone:1443}, bei Stufe 38, nimmt die Quest auf dem Weg zum {area:607} an.",
	-- ["{npc:5395} stands in the post, {npc:11259} up on its rise; {npc:5641} and {npc:4498} wait on the rise west of it, above the {area:596}."] = "{npc:5395} steht im Posten, {npc:11259} oben auf seiner Anhöhe; {npc:5641} und {npc:4498} warten auf der Anhöhe westlich davon, über dem {area:596}.",
	-- ["{npc:5395}: the Magram centaurs south-east of the post, after {npc:11596}'s kodos"] = "{npc:5395}: die Magram-Kentaur-Osten des Postens, nach {npc:11596}'s Kodos",
	-- ["{npc:5412}: her totems drop from the same Magram centaurs"] = "{npc:5412}: ihre Totems fallen von denselben Magram-Kentauren",
	-- ["{npc:5641}'s next errand sends you after a demon lord with an elite guard, and {npc:4498}'s next Corrupter errand back to {area:603}: leave them."] = "{npc:5641}'s nächster Auftrag schickt dich auf eine Dämonenkönigs mit Elite-Begleitung, und {npc:4498}'s nächster Corrupter-Auftrag zurück zu {area:603}: lasse sie.",
	-- ["{npc:5641}'s next errand sends you after a demon lord with an elite guard: skip it."] = "{npc:5641}s nächster Auftrag schickt dich zu einem Dämonenfürsten mit Elitewache: Überspring ihn.",
	-- ["{npc:5892}: for {npc:5905} by {area:484}, later in this guide"] = "{npc:5892}: für {npc:5905} bei {area:484}, später in diesem Guide",
	-- ["{object:177787} lies on the ground just south-west of {npc:11863}'s tower, on the way down to the shore: read it. Its two keys drop only while you have the quest."] = "{object:177787} liegt knapp südwestlich von {npc:11863}s Turm auf dem Boden, auf dem Weg hinunter zum Ufer: Lies es. Seine beiden Schlüssel droppen nur, solange du die Quest hast.",
	-- ["{object:19868}, all over the northern flats"] = "{object:19868}, überall auf den nördlichen Ebenen",
	-- ["{zone:1443}'s quests are 33-38. Still below 32.5 after the raceway's hand-ins? Keep killing the Sparkleshell Snappers on the flats just north of the raceway until level 32.5. Or, with a group, run the {area:1717} dungeon instead."] = "Die Quests von {zone:1443} sind 33-38. Nach den Abgaben an der Rennstrecke noch unter 32,5? Töte weiter die Sparkleshell-Schnapper auf den Ebenen direkt nördlich der Rennstrecke, bis du Stufe 32,5 bist. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:1717}.",
}
