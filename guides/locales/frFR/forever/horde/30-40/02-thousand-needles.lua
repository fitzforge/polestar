-- French (frFR): the guide forever/horde/30-40/02-thousand-needles (forever/horde/30-40/02-thousand-needles.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "Zeppelin pour {zone:1454}",

	-- Step 2: Alliance Relations
	-- {zone:1454} Orgrimmar · {npc:5639} Craven Drok · {npc:5640} Keldran · {object:172961} Valley of Spirits
	["The zeppelin lands at the tower outside {zone:1454}'s main gate. {npc:5639} walks the Drag: if he isn't at the arrow, look along its streets to the south-west. {npc:5640} stands in the {object:172961} on the west side of the city."] = "Le zeppelin se pose à la tour devant la porte principale d'{zone:1454}. {npc:5639} parcourt la Herse : s'il n'est pas à la flèche, cherchez-le dans ses rues au sud-ouest. {npc:5640} se tient dans {object:172961}, à l'ouest de la ville.",
	-- {npc:5639} Craven Drok
	["{npc:5639}: offered from level 30"] = "{npc:5639} : proposée à partir du niveau 30",
	-- {npc:5641} Takata Steelblade · {zone:1443} Desolace
	["for {npc:5641} in {zone:1443}, later in this guide"] = "pour {npc:5641} en {zone:1443}, plus loin dans ce guide",

	-- Step 3: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "Maîtres d'{zone:1454}",
	["Train while you are in the city."] = "Entraînez-vous pendant que vous êtes en ville.",

	-- Step 4: Searn Firewarder
	-- {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom
	["{npc:5892} stands in the {object:172957}."] = "{npc:5892} se tient dans {object:172957}.",
	-- {npc:5892} Searn Firewarder · {npc:5905} Prate Cloudseer · {area:484} Freewind Post
	["{npc:5892}: for {npc:5905} by {area:484}, next"] = "",

	-- Step 5: Orgrimmar flight master
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Maître de vol d'{zone:1454}",

	-- Step 6: Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {area:484} Freewind Post
	["Fly from {zone:1454} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to {area:484} from there."] = "Prenez un vol d'{zone:1454} pour {area:1638} et allez vous entraîner auprès de {npc:3033} sur {area:1639} ; de là, continuez en vol jusqu'à {area:484}.",

	-- Step 7: Islen Waterseer
	-- {zone:1454} Orgrimmar · {area:392} Ratchet · {npc:5901} Islen Waterseer · {area:484} Freewind Post
	["Fly from {zone:1454} to {area:392}. {npc:5901} camps on the coast a short walk south of the town; fly on to {area:484} from {area:392}."] = "Prenez un vol d'{zone:1454} pour {area:392}. {npc:5901} campe sur la côte, à quelques pas au sud de la ville ; de {area:392}, continuez en vol jusqu'à {area:484}.",
	-- {npc:5901} Islen Waterseer · {npc:3527} Healing Stream Totem · {item:5177} Water Totem
	["{npc:5901}: {npc:3527} and your {item:5177}"] = "{npc:5901} : {npc:3527} et votre {item:5177}",

	-- Step 8: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Prendre un vol pour {area:484}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Maître de vol des {zone:1456}",

	-- Step 9: Fly to Freewind Post
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Maître de vol de {area:392}",

	-- Step 11: Prate Cloudseer
	-- {npc:5905} Prate Cloudseer
	["{npc:5905} hides in a small cave in the canyon wall north-east of the post, on the way east."] = "{npc:5905} se cache dans une petite grotte de la paroi du canyon au nord-est du poste, sur le chemin de l'est.",
	-- {npc:5905} Prate Cloudseer · {item:5178} Air Totem
	["{npc:5905}: your {item:5178}"] = "{npc:5905} : votre {item:5178}",
	-- {npc:5905} Prate Cloudseer · {area:1717} Razorfen Kraul
	["{npc:5905} also starts Elemental Aid ({area:1717}), the 33-40 chain to The Tempest's Weapons: forever/class/shaman/call-of-air-horde."] = "{npc:5905} lance aussi Elemental Aid ({area:1717}), la suite 33-40 menant à The Tempest's Weapons : forever/class/shaman/call-of-air-horde.",

	-- Step 12: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {area:484} Freewind Post · {quest:1149} Test of Faith
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\n{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges.\nTaking his {quest:1149} puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death."] = "",
	["the end of the planks"] = "Le bout des planches",

	-- Step 13: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {area:484} Freewind Post
	["{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges."] = "{npc:2986} attend sur la mesa juste au nord-est du {area:484}, de l'autre côté des ponts de corde.",
	-- {npc:2986} Dorn Plainstalker · {npc:4490} Grenka Bloodscreech
	["{npc:2986}: {npc:4490}, in the harpy den west of the post"] = "{npc:2986} : {npc:4490}, dans le repaire des harpies à l'ouest du poste",

	-- Step 14: Jandia
	-- {npc:4877} Jandia · {area:484} Freewind Post
	["{npc:4877}, the trade supplies vendor, stands inside {area:484}'s inn. The previous guide works her harpies; this is for a character who arrives without them."] = "",
	-- {npc:4877} Jandia · {area:487} Roguefeather Den
	["{npc:4877}: the Screeching harpies of {area:487}"] = "{npc:4877} : les harpies Hurleuses de {area:487}",
	-- {npc:4877} Jandia
	["{npc:4877}: her stolen supplies lie in the same harpy den"] = "{npc:4877} : ses fournitures volées se trouvent dans le même repaire de harpies",

	-- Step 15: The Screeching Canyon: kill these as you meet them
	-- {area:483} The Screeching Canyon
	["{area:483}: kill these as you meet them"] = "{area:483} : tuez-les au passage",
	-- {area:2097} Darkcloud Pinnacle · {area:487} Roguefeather Den · {npc:4490} Grenka Bloodscreech · {npc:2986} Dorn Plainstalker · {npc:4877} Jandia · {quest:98069} Stolen Freewind Supplies · {zone:1440} Ashenvale · {zone:1441} Thousand Needles
	["West of Freewind Post, below {area:2097}, the harpies of {area:487} (28-30). {npc:4490} (31) walks among them: thin out the harpies around her before you pull her, for {npc:2986}'s claw. {npc:4877}'s harpies and {quest:98069} (on the ground along the foot of the cliff and in the cave up on top) are here for a character who didn't do them in the {zone:1440} & {zone:1441} guide."] = "",
	-- {quest:98069} Stolen Freewind Supplies
	["{quest:98069}, on the ground around the den"] = "{quest:98069}, par terre autour du repaire",
	-- {item:5843} Grenka's Claw · {npc:4490} Grenka Bloodscreech
	["{item:5843}, from {npc:4490}"] = "{item:5843}, sur {npc:4490}",

	-- Step 16: Jandia
	-- {area:484} Freewind Post
	["Back east to {area:484}."] = "Retournez à l'est jusqu'au {area:484}.",
	-- {npc:4877} Jandia
	["{npc:4877}, inside the inn"] = "{npc:4877}, dans l'auberge",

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
	-- was: ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "Ce sont des monstres élites : il est conseillé de se grouper, cherchez des joueurs avec qui le faire. {npc:270094} est un élite de niveau 30 : la plupart des classes le battent seules au niveau 32, mais vous aurez peut-être besoin d'aide. Passez-le si vous êtes seul : l'itinéraire vous fait regagner l'expérience en tuant des monstres.\n{npc:270094} arpente la route du canyon à l'est de l'ascenseur du {area:484}, sur le chemin des Salines : tuez-le pour son cœur."
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "",
	-- {item:279186} Stormheart's Still-beating Heart · {npc:270094} Stormheart
	["{item:279186}, from {npc:270094}"] = "{item:279186}, sur {npc:270094}",

	-- Step 20: Moktar Krin
	-- {npc:4483} Moktar Krin
	["Take the lift down and follow the canyon east. {npc:4483} camps on the north-western edge of the salt flats."] = "Descendez par l'ascenseur et suivez le canyon vers l'est. {npc:4483} campe à la lisière nord-ouest des Salines.",

	-- Step 21: Moktar Krin
	-- {quest:1146} The Swarm Grows · {npc:4483} Moktar Krin
	["{quest:1146}' second part is already handed in: take the third part from {npc:4483}, on the north-western edge of the salt flats."] = "La deuxième partie de {quest:1146} est déjà rendue : prenez la troisième auprès de {npc:4483}, au bord nord-ouest des plaines salées.",

	-- Step 22: Mirage Raceway
	-- {area:2240} Mirage Raceway
	["The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "Les gobelins et les gnomes de {area:2240} sont neutres et donnent des quêtes aux deux factions.",
	-- {npc:4452} Kravel Koalbeard · {quest:5762} Hemet Nesingwary
	["{npc:4452}'s crate for {quest:5762} in Stranglethorn, later on the route"] = "La caisse de {npc:4452} pour {quest:5762} à Strangleronce, plus loin sur la route",

	-- Step 23: Shimmering Flats: kill these as you meet them
	-- {area:439} Shimmering Flats
	["{area:439}: kill these as you meet them"] = "{area:439} : tuez-les en chemin",
	-- plural, as words: Saltstone Basilisks = {npc:4147} Saltstone Basilisk · Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise · Salt Flats Scavengers = {npc:4154} Salt Flats Scavenger · Sparkleshell Snappers = {npc:4143} Sparkleshell Snapper · Scorpid Terrors = {npc:4139} Scorpid Terror
	-- was: ["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "Au nord-est de la piste, sur les Salines. Les Basilics du sel gemme (30-31) se chauffent au soleil au nord-ouest, et les Tortues nacrétoile (30-31) errent parmi eux à l'ouest des Salines ; les Charognards des Salines et les Vautours tournoient à l'est. Chaque vautour laisse un os, environ une tortue sur trois une carapace.\nAttention : Charognards et Vautours utilisent Exécution quand votre vie est basse. Les Mordeuses nacrétoile (34-35) se massent autour d'un navire à demi enterré au nord-est et sont trop fortes pour vous : les Tortues de l'ouest laissent les carapaces tout aussi souvent, restez donc avec elles. Prenez le venin sur les Ravageurs (31-32) de la moitié nord et laissez les Scorpides terrifiants (33-34) plus au sud."
	["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "",
	-- {item:5795} Hardened Tortoise Shell
	-- plural, as words: Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise
	["{item:5795}, from the Sparkleshell Tortoises of the western flats"] = "{item:5795}, sur les Tortues nacrétoile de l'ouest des Salines",
	-- {object:19868} Rocket Car Rubble
	["{object:19868}, all over the northern flats: pick it on the western flats, away from the Snappers"] = "{object:19868}, partout au nord des Salines : ramassez-les à l'ouest, loin des Mordeuses",
	-- {quest:1104} Salt Flat Venom
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["{quest:1104}, from the Scorpid Reavers of the north half"] = "{quest:1104}, sur les Scorpides ravageurs de la moitié nord",

	-- Step 24: Mirage Raceway
	["South-west back to the raceway."] = "Retour au sud-ouest vers la piste.",
	-- {npc:4452} Kravel Koalbeard · {quest:1111} Wharfmaster Dizzywig · {area:392} Ratchet
	["{npc:4452}: his parts order goes to {quest:1111} in {area:392}, next guide"] = "",
	-- {npc:4454} Fizzle Brassbolts · {zone:1418} Badlands
	["{npc:4454}: his letter goes to Martek in the {zone:1418}, at 39"] = "{npc:4454} : sa lettre va à Martek dans {zone:1418}, au niveau 39",
	-- {npc:4630} Pozzik · {area:392} Ratchet
	["{npc:4630}: for Gazlowe in {area:392}, next guide"] = "",

	-- Step 25: Level 32
	["Level 32"] = "Niveau 32",
	-- {zone:1443} Desolace · {area:1717} Razorfen Kraul
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["The southern flats, the silithid dig and {zone:1443} ahead are 32-35. Still short of 32 after the raceway hand-ins? Kill Scorpid Reavers (31-32) north of the raceway until level 32. Or, with a group, run the {area:1717} dungeon instead."] = "",
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["Scorpid Reavers"] = "Scorpides ravageurs",
	-- {npc:4140} Scorpid Reaver
	["grind on {npc:4140}"] = "tuez en boucle : {npc:4140}",

	-- Step 26: The southern flats
	["The southern flats"] = "Le sud des Salines",
	-- {npc:5935} Ironeye the Invincible
	-- plural, as words: Saltstone Crystalhides = {npc:4151} Saltstone Crystalhide
	-- was: ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "Au sud de la piste, les Peaux de cristal du sel gemme (32-33) et les Contemplateurs (34-35) parcourent l'extrémité des Salines.\nAttention : les Contemplateurs de niveau 35 peuvent encore avoir deux niveaux de plus que vous : attirez-les un par un depuis le bord du camp, jamais deux à la fois."
	["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats. Stay clear of {npc:5935} (37, rare) further south-east.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "",

	-- Step 27: The Rustmaul Dig Site
	-- {item:5877} Cracked Silithid Carapace · {npc:4132} Silithid Ravager
	-- was: ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "À l'ouest, les silithides grouillent sur le site de fouilles. Des Chercheurs et des Drones de la ruche se promènent parmi les monticules ; les Envahisseurs (34-35) restent dans la grotte de la ruche. Le premier silithide que vous tuez laisse tomber une {item:5877} : ouvrez-la.\nAttention : les Drones de la ruche appellent à l'aide quand ils tombent à 20 % de vie, et le {npc:4132} (37, rare) parcourt le site : tuez d'abord les Chercheurs et les Drones (32-34) à l'extérieur, puis attirez les Envahisseurs (34-35) un par un depuis l'entrée de la grotte."
	["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (36-37, rare) patrols the centre of the dig: work the eastern Searchers and southern Drones outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "",

	-- Step 28: Parts of the Swarm
	["Keep killing silithid along the southern edge of the dig site for the heart, the talons and the carapaces."] = "",

	-- Step 29: Moktar Krin
	-- {npc:4483} Moktar Krin
	["North from the dig to {npc:4483}'s camp on the western edge of the flats."] = "Du site de fouilles, allez vers le nord jusqu'au camp de {npc:4483}, à la lisière ouest des Salines.",

	-- Step 30: Mirage Raceway
	-- {area:976} Gadgetzan
	["East to the raceway, on the way south to {area:976}."] = "Vers l'est jusqu'à la piste, en descendant vers le sud jusqu'à {area:976}.",

	-- Step 31: Gadgetzan
	-- {zone:1446} Tanaris · {area:976} Gadgetzan · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["South from the raceway over the {zone:1446} border to {area:976}, the walled goblin town: learn its flight path and fly straight to {area:460} for {zone:1443}."] = "",

	-- Step 32: Fly to Sun Rock Retreat
	-- {area:460} Sun Rock Retreat
	["Fly to {area:460}"] = "Prenez un vol pour {area:460}",

	-- Step 33: Braelyn Firehand
	-- {npc:4198} Braelyn Firehand · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["{npc:4198} stands just outside {area:460}, on your way out south to {zone:1443}."] = "",

	-- Step 35: Scrabblescrew's Camp
	-- {zone:1443} Desolace · {npc:11596} Smeed Scrabblescrew
	["Head south out of Stonetalon into {zone:1443} and follow the road south to {npc:11596}'s camp."] = "Quittez les Serres-Rocheuses vers le sud pour entrer en {zone:1443} et suivez la route vers le sud jusqu'au camp de {npc:11596}.",

	-- Step 36: Takata Steelblade
	-- {npc:5641} Takata Steelblade · {npc:4498} Maurin Bonesplitter · {area:597} Ghost Walker Post · {area:596} Kodo Graveyard
	["{npc:5641} and {npc:4498} wait on the rise west of {area:597}, above the {area:596}."] = "",

	-- Step 37: Takata Steelblade and Maurin Bonesplitter
	-- {npc:5641} Takata Steelblade · {npc:4498} Maurin Bonesplitter
	["{npc:5641} and {npc:4498}"] = "{npc:5641} et {npc:4498}",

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
	["On the top floor"] = "Au dernier étage",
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
	["{npc:5641}: for {npc:5640} in {zone:1454}, next guide"] = "{npc:5641} : pour {npc:5640} à {zone:1454}, guide suivant",
	-- {npc:5641} Takata Steelblade
	-- was: ["{npc:5641}'s next errand sends you after a demon lord with an elite guard: skip it."] = "La mission suivante de {npc:5641} vous envoie contre un seigneur démon escorté d'élites : passez-la."
	["{npc:5641}'s next errand sends you after a demon lord with an elite guard: leave it."] = "",

	-- Step 45: Kodo Graveyard
	-- {npc:4702} Ancient Kodo · {npc:11596} Smeed Scrabblescrew · {item:13892} Kodo Kombobulator · {npc:11521} Kodo Apparition
	-- plural, as words: Carrion Horrors = {npc:4695} Carrion Horror
	-- was: ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "Utilisez le {item:13892} de {npc:11596} sur un kodo âgé, un kodo mourant ou un {npc:4702} du cimetière et ramenez le kodo apprivoisé à {npc:11596}. À son camp, parlez au kodo : il est alors compté et vous pouvez apprivoiser le suivant. Cinq kodos, un à la fois. Attention : ne touchez pas aux crânes de kodo au sol : en ouvrir un fait apparaître une {npc:11521} (37-38) qui frappe fort."
	["Tame an Aged, Dying or {npc:4702} along the graveyard's northern edge (away from the level 35-37 Carrion Horrors further south) with {npc:11596}'s {item:13892} and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "",
	-- {npc:4702} Ancient Kodo
	["on an Aged, Dying or {npc:4702} at the graveyard's northern edge; don't kill it"] = "",
	-- {npc:11596} Smeed Scrabblescrew
	["the tamed kodo, at {npc:11596}'s camp: talk to it, five times"] = "le kodo apprivoisé, au camp de {npc:11596} : parlez-lui, cinq fois",

	-- Step 47: Shadowprey Village
	-- {area:606} Gelkis Village
	["Head west to the troll village on the coast, keeping clear of the {area:606} on the way."] = "",
	-- {npc:11877} Roon Wildmane · {quest:5762} Hemet Nesingwary
	["{npc:11877}: for {quest:5762} in Stranglethorn, next guide"] = "{npc:11877} : pour {quest:5762} à Strangleronce, guide suivant",
	-- {npc:6726} Thalon
	["{npc:6726}, at the village's south-west end"] = "{npc:6726}, à l'extrémité sud-ouest du village",

	-- Step 48: Drulzegar Skraghook
	-- {npc:12340} Drulzegar Skraghook · {npc:12031} Mai'Lahii · {quest:6143} Other Fish to Fry · {area:598} Sar'theris Strand
	["{npc:12340} stands at the village's south end, near {npc:12031}. At your level his {quest:6143} fits the walk north along the coast: the southern half of {area:598}, from level 34."] = "{npc:12340} se tient à l'extrémité sud du village, près de {npc:12031}. À votre niveau, son {quest:6143} s'insère dans le trajet vers le nord le long de la côte : la moitié sud de {area:598}, à partir du niveau 34.",

	-- Step 49: Ethel Rethor
	-- {npc:11863} Azore Aldamort · {area:2406} Ranazjar Isle
	["North along the coast, then inland to {npc:11863}'s tower. The coast's clams and naga come next, on one walk north to {area:2406}."] = "",
	-- {npc:11863} Azore Aldamort · {item:15803} Book of the Ancients · {npc:12369} Lord Kragaru · {area:2406} Ranazjar Isle · {zone:1443} Desolace
	["{npc:11863}'s next errand, the {item:15803}, needs {npc:12369} (38) out on {area:2406}: leave it for the second {zone:1443} visit."] = "",

	-- Step 50: Rackmore's Log
	-- {object:177787} Rackmore's Log · {npc:11863} Azore Aldamort
	["{object:177787} lies on the ground just south-west of {npc:11863}'s tower, on the way down to the shore, and its two keys drop only while its quest is in the log."] = "",

	-- Step 51: Clam beds
	["Clam beds"] = "Bancs de praires",
	-- {item:15874} Soft-shelled Clam · {item:15878} Rackmore's Silver Key
	-- plural, as words: Giant Softshell Clams = {object:177784} Giant Softshell Clam · Enraged Reef Crawlers = {npc:12347} Enraged Reef Crawler · Drysnap Crawlers = {npc:11562} Drysnap Crawler
	["West to the shore. Giant Softshell Clams lie in the shallows and the Enraged Reef Crawlers walk the beach: each clam you open on the sea floor, and some crawlers, give a {item:15874}. Open each one in your bags for its meat.\nThe Drysnap Crawlers and Pincers on the same beach carry {item:15878}, about one in seven."] = "Vers l'ouest jusqu'au rivage. Les Praires géantes reposent dans les hauts-fonds et les Clampants des récifs enragés parcourent la plage : chaque praire que vous ouvrez au fond de l'eau, ainsi que certains clampants, donne une {item:15874}. Ouvrez-la dans vos sacs pour récupérer sa chair.\nLes Clampants claque-sec et les Pinceurs de la même plage portent la {item:15878}, environ un sur sept.",
	-- plural, as words: Giant Softshell Clams = {object:177784} Giant Softshell Clam
	["Giant Softshell Clams, on the sea floor"] = "Praires géantes, au fond de l'eau",
	-- {item:15874} Soft-shelled Clam
	["{item:15874}: open it in your bags"] = "{item:15874} : ouvrez-la dans vos sacs",
	["Underwater"] = "Sous l'eau",
	-- {item:15878} Rackmore's Silver Key
	["{item:15878}, from the Drysnap crabs"] = "{item:15878}, sur les crabes Sèchepince",

	-- Step 52: Sar'theris Strand
	-- {area:598} Sar'theris Strand · {item:15881} Rackmore's Golden Key · {zone:1443} Desolace
	-- was: ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at 38."] = "Continuez vers le nord jusqu'à {area:598} pour la {item:15881} : n'importe quel Ondulame peut la lâcher.\nAttention : les Myrmidons (34-35) tiennent la moitié nord de la plage avec les Sorcières des mers et les Oracles (34-36, lanceurs de sorts), jusqu'à deux niveaux au-dessus de vous à 33 : chassez les Nagas et Ensorceleuses (32-33) de la moitié sud jusqu'à obtenir la clé, et laissez le nord pour la seconde visite en {zone:1443}, au niveau 38."
	["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters): work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at about 37."] = "",
	-- {item:15881} Rackmore's Golden Key
	["{item:15881}, from the southern Slitherblade naga"] = "",

	-- Step 53: Sar'theris Strand: Other Fish to Fry
	["Stay in the southern half of the strand, where Rackmore's key drops: eight Myrmidons (34-35) walk there among the Naga, Sorceresses and Warriors (32-34).\nCareful: the northern half belongs to the Sea Witches (35-36, casters) and, at its tip, the Tidehunters (36-37): keep south of the middle of the beach."] = "Restez dans la moitié sud de la plage, là où la clé de Rackmore tombe : huit Myrmidons (34-35) s'y promènent parmi les Nagas, Ensorceleuses et Guerriers (32-34).\nAttention : la moitié nord appartient aux Sorcières des mers (35-36, lanceurs de sorts) et, à son extrémité, aux Chasse-marée (36-37) : restez au sud du milieu de la plage.",
	-- {npc:4714} Slitherblade Myrmidon
	["{npc:4714}, in the strand's southern half"] = "{npc:4714}, dans la moitié sud de la plage",

	-- Step 54: Rackmore's Chest
	-- {area:2406} Ranazjar Isle · {object:177786} Rackmore's Chest · {object:177673} Serpent Statue
	["Swim out to {area:2406} off the far northern tip: {object:177786} stands on the shore beside the {object:177673}. Open it with both keys; leave the statue alone."] = "Nagez jusqu'à {area:2406}, au large de la pointe nord : le {object:177786} se trouve sur le rivage à côté de la {object:177673}. Ouvrez-le avec les deux clés ; ne touchez pas à la statue.",

	-- Step 55: Shadowprey Village
	-- {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff
	["Hearth to Shadowprey (you bound it on the way in), or walk back south along the coast. The next guide flies straight from here to {zone:1454} (or {zone:1456} for Druids)."] = "",
	-- {item:14547} Hand of Iruxos · {npc:12340} Drulzegar Skraghook · {quest:6143} Other Fish to Fry · {zone:1443} Desolace
	["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at about 37."] = "",

	-- Step 56: Drulzegar Skraghook
	-- {npc:12340} Drulzegar Skraghook · {npc:12031} Mai'Lahii
	["{npc:12340}, near {npc:12031}"] = "{npc:12340}, près de {npc:12031}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back across to {npc:2986}'s mesa north-east of the post, then take the lift down to the canyon floor. {npc:2986}'s next test, {npc:4499}, is an elite: leave it."] = "Retraversez jusqu'à la mesa de {npc:2986} au nord-est du poste, puis descendez par l'ascenseur au fond du canyon. La prochaine épreuve de {npc:2986}, {npc:4499}, est un élite : laissez-le.",
	-- ["Back south to {npc:11863}'s tower."] = "Retournez au sud jusqu'à la tour de {npc:11863}.",
	-- ["Back to {area:1637}"] = "Retour à {area:1637}",
	-- ["Back west to {npc:11863}."] = "Retournez vers l'ouest voir {npc:11863}.",
	-- ["Crossroads flight master"] = "Maître de vol de la Croisée",
	-- ["East onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it; the Sparkleshell tortoises crowd round a half-buried ship in the north-east, and the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low; the Snappers (34-35) hit hardest of the tortoises."] = "Vers l'est, dans les Salines. Les Basilics du sel gemme (30-31) se dorent au soleil au nord-ouest ; les tortues nacrétoile se pressent autour d'un navire à moitié enseveli au nord-est, et les Charognards des Salines et les Vautours tournoient au-dessus des Salines de l'est. Chaque vautour laisse tomber un os, environ une tortue sur trois une carapace.\nAttention : les Charognards et les Vautours utilisent Exécution quand votre vie est basse ; les Mordeuses (34-35) frappent le plus fort parmi les tortues.",
	-- ["Fly to the Crossroads"] = "Vol pour la Croisée",
	-- ["Head east past {area:599} and along the northern hills to the satyrs' ruins of {area:603}. Kill every kind you meet for {npc:268705}; the Shadowstalkers walk unseen.\nCareful: Hatefury Rogues use Hide when they spawn, so they are stealthed until you find them."] = "Allez vers l'est au-delà de {area:599}, puis longez les collines du nord jusqu'aux ruines des satyres de {area:603}. Tuez chaque type que vous rencontrez pour {npc:268705} ; les Traqueurs de l'ombre se déplacent invisibles.\nAttention : les Voleurs Furie-haineuse utilisent Camouflage en apparaissant, ils restent donc camouflés jusqu'à ce que vous les trouviez.",
	-- ["Head east to {area:599}. Beat a Burning Blade cultist down, then use the {item:6436} on it before it dies to fill one {item:6435}. The {npc:13019} stands on the fortress's top floor with the Sceptre. The cultists also drop a {item:20310} now and then (1-5%); if one drops, read it. Leave the red {object:176581} for now: its {npc:11876} is 37, and the second {zone:1443} visit comes back for it."] = "Allez vers l'est jusqu'à {area:599}. Affaiblissez un cultiste de la Lame ardente, puis utilisez la {item:6436} sur lui avant qu'il ne meure pour remplir une {item:6435}. Le {npc:13019} se tient au dernier étage de la forteresse avec le Sceptre. Les cultistes laissent aussi parfois tomber une {item:20310} (1-5 %) ; si vous en obtenez une, lisez-la. Laissez le {object:176581} rouge pour l'instant : son {npc:11876} est de niveau 37, et la seconde visite en {zone:1443} y reviendra.",
	-- ["Head east to {area:599}. Beat a Burning Blade cultist down, then use the {item:6436} on it before it dies to fill one {item:6435}. The {npc:13019} stands on the fortress's top floor with the Sceptre. The cultists also drop a {item:20310} now and then (1-5%); if one drops, read it. {quest:5381}: clear the middle of the largest building, then use the {item:14523} on the red {object:176581} there. A {npc:11876} (37) comes out: kill it for the {item:13542}."] = "Allez vers l'est jusqu'à {area:599}. Affaiblissez un cultiste de la Lame ardente, puis utilisez la {item:6436} sur lui avant qu'il ne meure pour remplir une {item:6435}. Le {npc:13019} se tient au dernier étage de la forteresse avec le Sceptre. Les cultistes laissent aussi parfois tomber une {item:20310} (1-5 %) ; si vous en obtenez une, lisez-la. {quest:5381} : nettoyez le centre du plus grand bâtiment, puis utilisez la {item:14523} sur le {object:176581} rouge qui s'y trouve. Un {npc:11876} (37) en sort : tuez-le pour la {item:13542}.",
	-- ["Head north along the coast, then inland to the ruined tower of {area:2405}: {npc:11863} waits inside. The coast's clams and naga come after {area:599}, on one walk north to {area:2406}."] = "Remontez la côte vers le nord, puis enfoncez-vous dans les terres jusqu'à la tour en ruine d'{area:2405} : {npc:11863} attend à l'intérieur. Les praires et les nagas de la côte viendront après {area:599}, en une seule marche vers le nord jusqu'à {area:2406}.",
	-- ["Head north up the coast. Giant Softshell Clams lie in the shallows and the Enraged Reef Crawlers walk the beach; open each clam in your bags for its meat."] = "Remontez la côte vers le nord. Les Praires géantes reposent dans les hauts-fonds et les Clampants des récifs enragés parcourent la plage ; ouvrez chaque praire dans vos sacs pour récupérer sa chair.",
	-- ["Head west to the troll village on the coast, keeping clear of the {area:606} on the way. {npc:268705} stands on the path just north of the village.\n{npc:268705} may not be here on Forever: if {npc:268705} doesn't offer {quest:97265}, skip it."] = "Allez vers l'ouest jusqu'au village troll sur la côte, en restant à l'écart du {area:606} en chemin. {npc:268705} se tient sur le sentier juste au nord du village.\n{npc:268705} n'est peut-être pas présent sur Forever : si {npc:268705} ne propose pas {quest:97265}, passez-la.",
	-- ["Keep killing silithid at the dig site for the heart, the talons and the carapaces."] = "Continuez à tuer des silithides sur le site de fouilles pour le cœur, les serres et les carapaces.",
	-- ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at 38."] = "Continuez vers le nord jusqu'à {area:598} pour la {item:15881} : n'importe quel Ondulame peut la lâcher.\nAttention : les Myrmidons (34-35) tiennent la moitié nord de la plage avec les Sorcières des mers et les Oracles (34-36, lanceurs de sorts), jusqu'à deux niveaux au-dessus de vous à 33 : chassez les Nagas et Ensorceleuses (32-33) de la moitié sud jusqu'à obtenir la clé, et laissez le nord pour la seconde visite en {zone:1443}, au niveau 38.",
	-- ["Keep north to {area:598}. The Slitherblade Myrmidons, Naga and Sorceresses hold the beach; pull them one at a time. Any Slitherblade can drop {item:15881}."] = "Continuez vers le nord jusqu'à {area:598}. Les Myrmidons, Nagas et Ensorceleuses Lame-sinueuse tiennent la plage ; attirez-les un par un. N'importe quel Lame-sinueuse peut laisser tomber la {item:15881}.",
	-- ["Level 32.5"] = "Niveau 32.5",
	-- ["Level 33"] = "Niveau 33",
	-- ["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "Au nord-est de la piste, sur les Salines. Les Basilics du sel gemme (30-31) se chauffent au soleil au nord-ouest, et les Tortues nacrétoile (30-31) errent parmi eux à l'ouest des Salines ; les Charognards des Salines et les Vautours tournoient à l'est. Chaque vautour laisse un os, environ une tortue sur trois une carapace.\nAttention : Charognards et Vautours utilisent Exécution quand votre vie est basse. Les Mordeuses nacrétoile (34-35) se massent autour d'un navire à demi enterré au nord-est et sont trop fortes pour vous : les Tortues de l'ouest laissent les carapaces tout aussi souvent, restez donc avec elles. Prenez le venin sur les Ravageurs (31-32) de la moitié nord et laissez les Scorpides terrifiants (33-34) plus au sud.",
	-- ["Shadowprey's {quest:5381} and the coast's naga want 33. Below that? The Kolkar centaurs (30-32) of {area:609}, a short way east of {npc:11596}'s camp, are the nearest camp at your level: kill them until level 33. The Scorpashi Lashers (34-35) on the slopes north of the camp are higher. Or, with a group, run the {area:1717} dungeon instead."] = "{quest:5381}, à Proie-de-l'Ombre, et les nagas de la côte demandent le niveau 33. En dessous ? Les centaures kolkar (30-32) de {area:609}, un peu à l'est du camp de {npc:11596}, sont le camp le plus proche à votre niveau : tuez-les jusqu'au niveau 33. Les Flagellants scorpashi (34-35) des pentes au nord du camp sont plus forts. Ou, en groupe, faites plutôt le donjon {area:1717}.",
	-- ["South from the raceway over the {zone:1446} border to {area:976}, the walled goblin town: learn its flight path and fly back to {area:484} from there, which is quicker than the walk west across the flats, and the next guides fly straight to {area:976}."] = "Au sud depuis la piste, passez la frontière de {zone:1446} jusqu'à {area:976}, la ville gobeline fortifiée : apprenez son trajet aérien et revenez de là en vol au {area:484}, ce qui est plus rapide que de traverser les Salines à pied vers l'ouest, et les guides suivants volent directement vers {area:976}.",
	-- ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats."] = "Au sud de la piste, les Peaux de cristal du sel gemme (32-33) et les Contemplateurs (34-35) parcourent l'extrémité des Salines.",
	-- ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "Au sud de la piste, les Peaux de cristal du sel gemme (32-33) et les Contemplateurs (34-35) parcourent l'extrémité des Salines.\nAttention : les Contemplateurs de niveau 35 peuvent encore avoir deux niveaux de plus que vous : attirez-les un par un depuis le bord du camp, jamais deux à la fois.",
	-- ["South to {area:609}. {quest:1365} (35) walks among the tents on the east side with a Battle Lord or two (32-33): clear around him, then pull him alone at full health.\nCareful: Kolkar Battle Lords call nearby allies within 30 yd once they fall to 20% health."] = "Vers le sud jusqu'au {area:609}. {quest:1365} (35) se promène parmi les tentes du côté est avec un ou deux Seigneurs de guerre (32-33) : nettoyez les alentours, puis attirez-le seul, avec toute votre vie.\nAttention : les Seigneurs de guerre kolkars appellent les alliés à moins de 30 m quand ils tombent à 20 % de vie.",
	-- ["South-west down the road to the post."] = "Descendez la route vers le sud-ouest jusqu'au poste.",
	-- ["Sparkleshell Snappers"] = "Mordeuses nacrétoile",
	-- ["Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}. He is well above you: rest to full first. {object:177786} stands on the shore beside the statue: open it with both keys."] = "Nagez jusqu'à {area:2406}, au large de la pointe nord, et utilisez la {item:15766} sur la {object:177673} : {npc:12369} (38) surgit ; tuez-le pour obtenir le {quest:6027}. Il est bien plus fort que vous : reposez-vous d'abord. {object:177786} se trouve sur le rivage à côté de la statue : ouvrez-le avec les deux clés.",
	-- ["Taiga's {item:14547}, Drulzegar's Other Fish to Fry and {zone:1443}'s other 37-40 quests wait for the second visit, at 38: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "La {item:14547} de Taiga, D'autres poissons à frire de Drulzegar et les autres quêtes 37-40 de {zone:1443} attendent la seconde visite, au niveau 38 : les guides suivants prennent un vol pour {zone:1454} puis le zeppelin pour {zone:1434}.",
	-- ["The flats' south and the silithid dig are 32-35, {zone:1443}'s quests 32-38. Still below 32 after the raceway's hand-ins? Back north on the flats, the Scorpid Reavers (31-32) roam among the basilisks and tortoises: kill them until level 32; leave the Sparkleshell Snappers (34-35) and the Scorpid Terrors (33-34) alone. Or, with a group, run the {area:1717} dungeon instead."] = "Le sud des Salines et le site silithide sont 32-35, les quêtes de {zone:1443} 32-38. Toujours sous le niveau 32 après les rendus de la piste ? Retournez au nord des Salines : les Scorpides ravageurs (31-32) errent parmi les basilics et les tortues : tuez-les jusqu'au niveau 32 ; laissez les Mordeuses nacrétoile (34-35) et les Scorpides terrifiants (33-34). Ou, en groupe, faites plutôt le donjon de {area:1717}.",
	-- ["The {quest:6027}"] = "Le {quest:6027}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "Ce sont des monstres élites : il est conseillé de se grouper, cherchez des joueurs avec qui le faire. {npc:270094} est un élite de niveau 30 : la plupart des classes le battent seules au niveau 32, mais vous aurez peut-être besoin d'aide. Passez-le si vous êtes seul : l'itinéraire vous fait regagner l'expérience en tuant des monstres.\n{npc:270094} arpente la route du canyon à l'est de l'ascenseur du {area:484}, sur le chemin des Salines : tuez-le pour son cœur.",
	-- ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time."] = "Utilisez le {item:13892} de {npc:11596} sur un kodo âgé, un kodo mourant ou un {npc:4702} du cimetière et ramenez le kodo apprivoisé à {npc:11596}. À son camp, parlez au kodo : il est alors compté et vous pouvez apprivoiser le suivant. Cinq kodos, un à la fois.",
	-- ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "Utilisez le {item:13892} de {npc:11596} sur un kodo âgé, un kodo mourant ou un {npc:4702} du cimetière et ramenez le kodo apprivoisé à {npc:11596}. À son camp, parlez au kodo : il est alors compté et vous pouvez apprivoiser le suivant. Cinq kodos, un à la fois. Attention : ne touchez pas aux crânes de kodo au sol : en ouvrir un fait apparaître une {npc:11521} (37-38) qui frappe fort.",
	-- ["West of Freewind Post, below {area:2097}, the harpies of {area:487} (28-30). The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s; her {quest:98069} lie on the ground along the foot of the cliff and in the cave up on top. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her, for {npc:2986}'s claw."] = "À l'ouest du poste de Librevent, sous {area:2097}, les harpies de {area:487} (28-30). Les Harpies hurleuses, Plumes-de-Voleur et Mandevents sont pour {npc:4877} ; ses {quest:98069} gisent au sol au pied de la falaise et dans la grotte au sommet. {npc:4490} (31) se promène parmi elles : éclaircissez les harpies autour d'elle avant de l'attirer, pour la griffe de {npc:2986}.",
	-- ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "À l'ouest, les silithides grouillent sur le site de fouilles. Des Chercheurs et des Drones de la ruche se promènent parmi les monticules ; les Envahisseurs (34-35) restent dans la grotte de la ruche. Le premier silithide que vous tuez laisse tomber une {item:5877} : ouvrez-la.\nAttention : les Drones de la ruche appellent à l'aide quand ils tombent à 20 % de vie, et le {npc:4132} (37, rare) parcourt le site : tuez d'abord les Chercheurs et les Drones (32-34) à l'extérieur, puis attirez les Envahisseurs (34-35) un par un depuis l'entrée de la grotte.",
	-- ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health."] = "À l'ouest, les silithides grouillent sur le site de fouilles. Des Chercheurs et des Drones de la ruche se promènent parmi les monticules ; les Envahisseurs (34-35) restent dans la grotte de la ruche. Le premier silithide que vous tuez laisse tomber une {item:5877} : ouvrez-la.\nAttention : les Drones de la ruche appellent à l'aide quand ils tombent à 20 % de vie.",
	-- ["West to Shadowprey: your hearthstone is bound there."] = "Vers l'ouest jusqu'à Proie-de-l'Ombre : votre pierre de foyer y est liée.",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\n{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges.\nFor the {quest:1149}, walk off the end of the planks beside him: you land safely."] = "Vous avez manqué ceci lors du passage précédent de l'itinéraire ici : cela passe d'abord maintenant. C'est rapide et cela ouvre les quêtes qui suivent.\n{npc:2986} attend sur la mesa juste au nord-est du {area:484}, de l'autre côté des ponts de corde.\nPour {quest:1149}, avancez jusqu'au bout des planches à côté de lui et sautez : vous atterrissez sans dommage.",
	-- ["for {npc:4483} in the {area:439}, later in this guide"] = "pour {npc:4483} dans les {area:439}, plus loin dans ce guide",
	-- ["grind on {npc:4143}"] = "tuez en boucle : {npc:4143}",
	-- ["grind on {npc:4635}"] = "tuez en boucle : {npc:4635}",
	-- ["on an Aged, Dying or {npc:4702} in the graveyard; don't kill it"] = "sur un kodo âgé, un kodo mourant ou un {npc:4702} du cimetière ; ne le tuez pas",
	-- ["{area:484} flight master"] = "Maître de vol de {area:484}",
	-- ["{item:14523}, on the {object:176581}"] = "{item:14523}, sur le {object:176581}",
	-- ["{item:15766}, on the {object:177673}"] = "{item:15766}, sur la {object:177673}",
	-- ["{item:15881}, from the Slitherblade naga"] = "{item:15881}, sur les nagas Lame-sinueuse",
	-- ["{npc:10537} stands in the middle of the post, on the way to the flight master."] = "{npc:10537} se tient au milieu du poste, sur le chemin du maître de vol.",
	-- ["{npc:10537}: for {npc:11259} in {zone:1443}, next"] = "{npc:10537} : pour {npc:11259} en {zone:1443}, ensuite",
	-- ["{npc:11259}, up on the rise"] = "{npc:11259}, en haut de la butte",
	-- ["{npc:11624}'s Portals of the Legion and {zone:1443}'s other 38-40 quests wait for the second visit, at 38: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "Portals of the Legion de {npc:11624} et les autres quêtes 38-40 de {zone:1443} attendent la seconde visite, au niveau 38 : les guides suivants prennent un vol pour {zone:1454} puis le zeppelin pour {zone:1434}.",
	-- ["{npc:11863}'s next errand, the {item:15803}, needs {npc:12369} (38) out on {area:2406}: leave it, he is over your level."] = "La course suivante d'{npc:11863}, le {item:15803}, nécessite le {npc:12369} (38) sur {area:2406} : laissez-la, il est au-dessus de votre niveau.",
	-- ["{npc:268705}, on the path just north of the village"] = "{npc:268705}, sur le sentier juste au nord du village",
	-- ["{npc:268705}: the Hatefury satyrs of {area:603}, later in this guide"] = "{npc:268705} : les satyres Furie-haineuse de {area:603}, plus loin dans ce guide",
	-- ["{npc:3428} stands beside the Crossroads flight master."] = "{npc:3428} se tient à côté du maître de vol de la Croisée.",
	-- ["{npc:3428}'s {quest:1145} needed level 29 on the last guide's Crossroads stop: take it now, on a short flight to the Crossroads and back."] = "La quête {quest:1145} de {npc:3428} demandait le niveau 29 lors de l'étape à la Croisée du guide précédent : prenez-la maintenant, avec un court vol aller-retour jusqu'à la Croisée.",
	-- ["{npc:3428}: for {npc:4485} in {zone:1454}"] = "{npc:3428} : pour {npc:4485} à {zone:1454}",
	-- ["{npc:4452}: his parts order goes to {quest:1111} in {area:392}, later on the route"] = "{npc:4452} : sa commande de pièces va à {quest:1111} à {area:392}, plus loin sur la route",
	-- ["{npc:4485} stands in the {object:172958}."] = "{npc:4485} se tient dans la {object:172958}.",
	-- ["{npc:4630}: for Gazlowe in {area:392}, later on the route"] = "{npc:4630} : pour Gazlowe à {area:392}, plus loin sur la route",
	-- ["{npc:4671}, on the way south"] = "{npc:4671}, sur le chemin du sud",
	-- ["{npc:4877}, the trade supplies vendor, stands inside {area:484}'s inn."] = "{npc:4877}, la marchande de fournitures d'artisanat, se tient dans l'auberge du {area:484}.",
	-- ["{npc:5395} now offers Centaur Bounty: the second {zone:1443} visit, at 38, takes it on its way to the {area:607}."] = "{npc:5395} propose maintenant « La prime aux centaures » : acceptez-la lors du deuxième passage à {zone:1443}, au niveau 38, en route vers {area:607}.",
	-- ["{npc:5395} stands in the post, {npc:11259} up on its rise; {npc:5641} and {npc:4498} wait on the rise west of it, above the {area:596}."] = "{npc:5395} se tient dans le poste, {npc:11259} en haut de sa butte ; {npc:5641} et {npc:4498} attendent sur la butte à l'ouest, au-dessus du {area:596}.",
	-- ["{npc:5641}'s next errand sends you after a demon lord with an elite guard: skip it."] = "La mission suivante de {npc:5641} vous envoie contre un seigneur démon escorté d'élites : passez-la.",
	-- ["{npc:5892}: for {npc:5905} by {area:484}, later in this guide"] = "{npc:5892} : pour {npc:5905} près de {area:484}, plus loin dans ce guide",
	-- ["{object:177787} lies on the ground just south-west of {npc:11863}'s tower, on the way down to the shore: read it. Its two keys drop only while you have the quest."] = "{object:177787} gît sur le sol juste au sud-ouest de la tour de {npc:11863}, sur le chemin qui descend vers le rivage : lisez-le. Ses deux clés ne tombent que si vous avez la quête.",
	-- ["{object:19868}, all over the northern flats"] = "{object:19868}, partout au nord des Salines",
	-- ["{zone:1443}'s quests are 33-38. Still below 32.5 after the raceway's hand-ins? Keep killing the Sparkleshell Snappers on the flats just north of the raceway until level 32.5. Or, with a group, run the {area:1717} dungeon instead."] = "Les quêtes de {zone:1443} sont de niveau 33-38. Toujours en dessous de 32.5 après avoir rendu les quêtes de la piste ? Continuez à tuer les Mordeuses nacrétoile dans les Salines, juste au nord de la piste, jusqu'au niveau 32.5. Ou, en groupe, faites plutôt le donjon {area:1717}.",
}
