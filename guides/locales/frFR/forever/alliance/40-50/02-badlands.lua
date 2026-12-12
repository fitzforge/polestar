-- French (frFR): the guide forever/alliance/40-50/02-badlands (forever/alliance/40-50/02-badlands.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1418} Badlands · {zone:1432} Loch Modan
	["{zone:1418}, {zone:1432}, Arathi and Alterac clean-up, then Theramore."] = "",

	-- Step 1: Thelsamar
	-- {npc:1470} Ghak Healtouch · {area:144} Thelsamar · {area:1517} Uldaman · {zone:1418} Badlands
	["{npc:1470} is below ground in {area:144}, by the inn, where the flight lands. His mushrooms grow in the {area:1517} dig at the {zone:1418}' northern edge, on this guide's loop back north."] = "{npc:1470} se trouve sous terre à {area:144}, près de l'auberge, là où le vol atterrit. Ses champignons poussent dans les fouilles d'{area:1517}, à la limite nord des {zone:1418}, sur la boucle de retour vers le nord de ce guide.",
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}, sous terre",

	-- Step 3: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2860} Sigrun Ironhew
	["Ride south out of {zone:1432} through the pass into the {zone:1418}; {npc:2860} camps at the dig."] = "Partez au sud hors du {zone:1432}, par le col, jusqu'aux {zone:1418} ; {npc:2860} campe sur le site de fouilles.",
	-- {quest:706} Fiery Blaze Enchantments · {item:4612} Black Drake's Heart
	["{quest:706}: its {item:4612} is a rare drop, so the work and hand-in are optional too"] = "{quest:706} : son {item:4612} est un butin rare, donc le travail et le rendu sont facultatifs eux aussi",

	-- Step 4: Garek
	-- {npc:2888} Garek · {area:1898} Dustwind Gulch
	["{npc:2888} camps by himself in {area:1898}, south-east of the digsite."] = "{npc:2888} campe seul dans {area:1898}, au sud-est du site de fouilles.",

	-- Step 5: Agmond's End
	-- {npc:269577} Dorgaron · {item:278404} Pristine Mattock · {quest:739} Murdaloc · {npc:4618} Martek the Exiled · {area:345} Agmond's End
	-- plural, as words: Indurium Flakes = {item:5797} Indurium Flake · Unstudied Artifacts = {item:278402} Unstudied Artifact
	["{npc:269577}'s {item:278404} lies in the middle of the Stonevault trogg camp, where {quest:739} walks; the Stonevault troggs here also drop Indurium Flakes for {npc:4618} and any remaining Unstudied Artifacts for {npc:269577}.\nCareful: Zaricotl (level 55-56, rare) patrols the southern ridge above {area:345}: work the northern excavation entrance first and pull troggs one at a time away from the ridge."] = "",

	-- Step 6: Martek the Exiled
	-- {npc:4618} Martek the Exiled · {area:1877} Valley of Fangs
	["{npc:4618} camps right beside Rigglefuzz in the {area:1877}."] = "",

	-- Step 7: Martek the Exiled
	-- {quest:1137} News for Fizzle · {npc:4454} Fizzle Brassbolts · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["{quest:1137}: for {npc:4454} at the {area:2240} in {zone:1446}, keep it"] = "",

	-- Step 8: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {area:1877} Valley of Fangs · {npc:2944} Boss Tho'grun
	["{npc:2921} camps north-west of the {area:1877}, on the way to {npc:2944}'s western loop."] = "",

	-- Step 9: Greater Rock Elementals
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Greater Rock Elementals"] = "Elémentaires de roche supérieurs",
	-- {zone:1418} Badlands · {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["The Greater Rock Elementals (42-44) roam the rocky hills in the south-west of the {zone:1418}, beside {npc:2944}'s patrol path."] = "",

	-- Step 10: Boss Tho'grun
	-- {npc:2944} Boss Tho'grun · {area:342} Camp Boff · {zone:1418} Badlands
	["{npc:2944} does not stay at {area:342}: he walks a long loop around the {zone:1418} with his guards, from the camp in the west along the south of the zone to about 61,69, north to about 49,49 and back west to the camp. The arrow follows his loop west from here until you meet him."] = "{npc:2944} ne reste pas au {area:342} : il parcourt une longue boucle à travers les {zone:1418} avec ses gardes, du camp à l'ouest le long du sud de la zone jusque vers 61,69, puis au nord jusque vers 49,49 et de retour à l'ouest jusqu'au camp. La flèche suit sa boucle vers l'ouest à partir d'ici jusqu'à ce que vous le rencontriez.",

	-- Step 11: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {npc:2888} Garek
	["Hand the bracers back to {npc:2921} on the ride east to {npc:2888}."] = "",

	-- Step 12: Garek
	-- {area:1898} Dustwind Gulch
	["Ride back east to {area:1898}."] = "Revenez à l'est jusqu'à {area:1898}.",
	-- {npc:2888} Garek
	["{npc:2888}'s next task is an elite hunt: skip it."] = "La tâche suivante de {npc:2888} est une chasse élite : passez-la.",

	-- Step 13: Lethlor Ravine
	-- {npc:2888} Garek · {item:4612} Black Drake's Heart
	-- plural, as words: Scalding Whelps = {npc:2725} Scalding Whelp · Scorched Guardians = {npc:2726} Scorched Guardian
	["The Scalding Whelps nest in the ravine east of {npc:2888}; leave the Scorched Guardians (elite) alone. The {item:4612} drops rarely: take it if it comes while you grind."] = "Les Dragonnets flamboyants nichent dans le ravin à l'est de {npc:2888} ; laissez tranquilles les Gardiens des terres brûlées (élites). Le {item:4612} tombe rarement : prenez-le s'il tombe pendant que vous tuez des monstres.",

	-- Step 15: Dorgaron
	-- {npc:269577} Dorgaron · {zone:1432} Loch Modan
	["{npc:269577} camps at the foot of the pass into {zone:1432}, on the way north."] = "{npc:269577} campe au pied du col menant au {zone:1432}, sur le chemin du nord.",

	-- Step 16: Into Loch Modan
	-- {zone:1432} Loch Modan
	["Into {zone:1432}"] = "Vers le {zone:1432}",

	-- Step 17: Ironband's Excavation Site
	-- {zone:1432} Loch Modan
	["Ride north through the pass into {zone:1432} and east along the south shore to Ironband's camp."] = "Chevauchez vers le nord par le col jusqu'au {zone:1432}, puis vers l'est le long de la rive sud jusqu'aux Excavations de Baguefer.",

	-- Step 18: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "Vers les {zone:1418}",

	-- Step 19: Badlands
	-- {area:1517} Uldaman
	["The {area:1517} dig"] = "Les fouilles d'{area:1517}",

	-- Step 20: The Uldaman dig
	-- {area:1517} Uldaman · {zone:1418} Badlands
	["Back through the pass: the Stonevault troggs dig outside {area:1517} at the {zone:1418}' northern edge. The carved urns and the magenta mushroom clusters sit in their caves and tunnels, outside the dungeon itself."] = "Repassez le col : les troggs Cavepierre creusent devant {area:1517}, à la lisière nord des {zone:1418}. Les urnes sculptées et les touffes de champignons magenta se trouvent dans leurs grottes et leurs tunnels, hors du donjon lui-même.",
	-- {item:8047} Magenta Fungus Cap
	["{item:8047}; below ground"] = "{item:8047} ; sous terre",
	-- {object:2743} Carved Stone Urn
	["{object:2743}; below ground"] = "{object:2743} ; sous terre",

	-- Step 21: Back to Loch Modan
	-- {zone:1432} Loch Modan
	["Back to {zone:1432}"] = "Retour au {zone:1432}",

	-- Step 22: Ironband's Excavation Site
	["Ride back north to Ironband's camp."] = "Revenez vers le nord jusqu'aux Excavations de Baguefer.",

	-- Step 23: Thelsamar
	-- {area:144} Thelsamar
	["Ride west along the loch to {area:144}."] = "Chevauchez vers l'ouest le long du lac jusqu'à {area:144}.",

	-- Step 24: Fly to Refuge Pointe
	-- {area:320} Refuge Pointe
	["Fly to {area:320}"] = "",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "Maître de vol de {area:144}",

	-- Step 25: Faldir's Cove: Death From Below
	-- {area:320} Refuge Pointe · {area:327} Faldir's Cove · {npc:2610} Shakes O'Breen
	["Ride south-west from {area:320} to {area:327}: {npc:2610} takes Seahorn's letter and sends waves of level 40-41 Daggerspine naga at the cove. Hold them off beside him, then hand it in."] = "",
	-- {npc:2610} Shakes O'Breen
	["Defend {npc:2610}"] = "",

	-- Step 26: Faldir's Cove: Death From Below (catch-up)
	-- {area:327} Faldir's Cove · {quest:667} Death From Below
	["{area:327}: {quest:667} (catch-up)"] = "",
	-- {npc:2610} Shakes O'Breen
	["{npc:2610}: catch-up if 670 was handed in before this guide"] = "",

	-- Step 27: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "Prendre un vol pour {area:271}",
	-- {area:271} Southshore · {npc:1356} Prospector Stormpike · {npc:2276} Magistrate Henry Maleb
	["Fly to {area:271} for {npc:1356}'s errand to {npc:2276}."] = "",

	-- Step 28: Southshore: Dark Council
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}, inside the town hall"] = "",
	-- {quest:537} Dark Council · {npc:2320} Nagaz · {area:280} Strahnbrad
	-- plural, as words: Argus Shadow Mages = {npc:2318} Argus Shadow Mage
	["{quest:537}: Argus Shadow Mages and {npc:2320} north of {area:280}"] = "",

	-- Step 29: Southshore: Dark Council (catch-up)
	-- {area:271} Southshore · {quest:537} Dark Council
	["{area:271}: {quest:537} (catch-up)"] = "",
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}: catch-up if 525 was handed in before this guide"] = "",

	-- Step 30: Dark Council
	-- {area:271} Southshore · {area:280} Strahnbrad · {npc:2320} Nagaz · {object:1765} Worn Wooden Chest · {item:3706} Ensorcelled Parchment
	-- plural, as words: Argus Shadow Mages = {npc:2318} Argus Shadow Mage
	["Ride north from {area:271} past {area:280}: Argus Shadow Mages (35-36) hold the ridge north-east of the ruins, and {npc:2320} (40) waits at the Syndicate house further north-west. Loot the {object:1765} right beside him for the {item:3706} and right-click it."] = "",
	-- {object:1765} Worn Wooden Chest · {npc:2320} Nagaz · {item:3706} Ensorcelled Parchment
	["{object:1765} beside {npc:2320}: {item:3706}"] = "",

	-- Step 31: Southshore turn-ins
	-- {area:271} Southshore
	["{area:271} turn-ins"] = "",
	-- {area:271} Southshore · {npc:2276} Magistrate Henry Maleb · {npc:2277} Loremaster Dibbs
	["Ride back south to {area:271}: {npc:2276} and {npc:2277} both wait inside the town hall."] = "",
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}, inside"] = "{npc:2276}, à l'intérieur",
	-- {npc:2277} Loremaster Dibbs
	["{npc:2277}, inside"] = "",
	-- {quest:554} Stormpike's Deciphering · {npc:1356} Prospector Stormpike · {zone:1455} Ironforge
	["{quest:554}: for {npc:1356} in {zone:1455}"] = "",

	-- Step 32: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "",

	-- Step 33: Prospector Stormpike
	-- {object:32356} Hall of Explorers · {npc:1356} Prospector Stormpike
	["Ride into the {object:32356} to hand the deciphered parchment to {npc:1356}."] = "",

	-- Step 34: Gerrig Bonegrip
	-- {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["{npc:2786} stands in the {object:32383}."] = "",

	-- Step 35: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "Prendre un vol pour {area:150}",

	-- Step 37: Theramore
	["Theramore"] = "Theramore",
	-- {npc:4944} Captain Garran Vimes
	["{npc:4944}, on the top floor"] = "{npc:4944}, au dernier étage",

	-- Step 38: Morgan Stern
	-- {npc:4794} Morgan Stern
	["{npc:4794}, inside"] = "{npc:4794}, à l'intérieur",

	-- Step 39: Mudsprocket
	["Mudsprocket"] = "Gouffrefange",
	-- {area:511} Wyrmbog · {npc:270723} Drazzit Dripvalve · {npc:270727} Gizzix Grimegurgle
	["Take the road south-west out of Theramore to Mudsprocket, the goblin camp at the edge of the {area:511}. {npc:270723} and {npc:270727} stand together in the camp."] = "Prenez la route au sud-ouest de Theramore jusqu'à Gouffrefange, le camp gobelin en bordure de la {area:511}. {npc:270723} et {npc:270727} se tiennent ensemble dans le camp.",

	-- Step 40: The Wyrmbog
	-- {area:511} Wyrmbog
	["The {area:511}"] = "{area:511}",
	-- {item:280092} Wyrmtail
	-- plural, as words: Searing Hatchlings = {npc:4323} Searing Hatchling · Firemane Scalebanes = {npc:4328} Firemane Scalebane
	["The {item:280092} grows in the bog east of the camp: gather it first. Then the Searing Hatchlings and Whelps (41-43) and the Firemane dragonkin nest in the bog north and west of Mudsprocket, on the way back; all of them drop the shed scales.\nCareful: the Firemane Scalebanes and Flamecallers are 43-44 and cast fire: pull them one at a time."] = "La {item:280092} pousse dans le marais à l'est du camp : récoltez-la d'abord. Ensuite, les Jeunes incendiaires et les dragonnets (41-43) ainsi que les draconiens Crins-de-feu nichent dans le marais au nord et à l'ouest de Gouffrefange, sur le chemin du retour ; tous lâchent les écailles tombées.\nAttention : les Plaiedécailles Crins-de-feu et les Implorateurs des flammes sont de niveau 43-44 et lancent des sorts de feu : attirez-les un par un.",

	-- Step 41: Mudsprocket
	["Then ride back north-east to Theramore's flight master."] = "Puis retournez au nord-est jusqu'au maître de vol de Theramore.",

	-- Step 42: Theramore flight master
	["Theramore flight master"] = "Maître de vol de Theramore",

	-- Step 44: Warlock: Summon Felsteed
	-- {quest:3631} Summon Felsteed
	["Warlock: {quest:3631}"] = "Démoniste : {quest:3631}",
	-- {zone:1413} Barrens · {area:392} Ratchet · {npc:6251} Strahad Farsan
	["From Theramore, ride north into the {zone:1413} to {area:392}, or fly if you know its flight path. {npc:6251} teaches in the house by the bank."] = "Depuis Theramore, chevauchez vers le nord dans {zone:1413} jusqu'à {area:392}, ou volez-y si vous connaissez son trajet aérien. {npc:6251} enseigne dans la maison près de la banque.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Fly to {area:144}"] = "Prendre un vol pour {area:144}",
	-- ["Fly to {area:392}; {npc:6251} teaches in the house by the bank. Fly back to Theramore afterwards."] = "Volez jusqu'à {area:392} ; {npc:6251} enseigne dans la maison près de la banque. Revenez ensuite à Theramore en vol.",
	-- ["Fly to {area:608}, ride south through {zone:1443} into {zone:1444} and follow the road to the dock on the {area:1108}; the boat crosses to {area:1116}, where the next guide starts."] = "Volez jusqu'à {area:608}, descendez vers le sud à travers {zone:1443} jusqu'en {zone:1444} et suivez la route jusqu'au quai de {area:1108} ; le bateau rejoint {area:1116}, où commence le guide suivant.",
	-- ["Inside {area:498}"] = "À l'intérieur de {area:498}",
	-- ["Into {area:38}"] = "Vers le {area:38}",
	-- ["On to Feathermoon"] = "En route pour le Bastion de Pennelune",
	-- ["Raleigh's next errand is in the {area:796}: skip it."] = "La mission suivante de Raleigh se déroule au {area:796} : passez-la.",
	-- ["Ride north to {area:144} and fly to {area:271}. {npc:3980} preaches by the inn."] = "Partez au nord jusqu'à {area:144} et volez jusqu'à {area:271}. {npc:3980} prêche près de l'auberge.",
	-- ["Ride north-east out of {area:271} on the road into the {area:47}; {area:348} sits just past the border. {npc:5635} holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "Chevauchez vers le nord-est en sortant d'{area:271} par la route jusque dans les {area:47} ; {area:348} se trouve juste après la frontière. {npc:5635} tient sa cour au sommet, {quest:1450} s'occupe de la volière et {npc:7884} se tient près de l'auberge.",
	-- ["Ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border. Falstad holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "Partez au nord-est hors d'{area:271} par la route des {zone:1425} ; {area:348} se trouve juste après la frontière. Falstad tient sa cour au sommet, {quest:1450} s'occupe de la volière et {npc:7884} se tient près de l'auberge.",
	-- ["Ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border. {npc:5635} holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "Partez au nord-est hors d'{area:271} par la route des {zone:1425} ; {area:348} se trouve juste après la frontière. {npc:5635} tient sa cour au sommet, {quest:1450} s'occupe de la volière et {npc:7884} se tient près de l'auberge.",
	-- ["Ride south out of {zone:1432} through the pass into the {zone:1418}; {npc:2860} camps at the dig."] = "Partez au sud hors du {zone:1432}, par le col, jusqu'aux {zone:1418} ; {npc:2860} campe sur le site de fouilles.",
	-- ["Ride west across the {area:3} to the Dustbelcher camp at {area:342}. {npc:2944} stands in its middle with Wyrmhunters and Maulers around him."] = "Chevauchez vers l'ouest à travers les {area:3} jusqu'au camp Crache-poussières du {area:342}. {npc:2944} se tient au milieu, entouré de Chasseurs Wyrm et de Marteleurs.",
	-- ["Ride west across the {zone:1418} to the Dustbelcher camp at {area:342}. {npc:2944} stands in its middle with Wyrmhunters and Maulers around him."] = "Traversez les {zone:1418} vers l'ouest jusqu'au camp Crache-poussières de {area:342}. {npc:2944} se tient au centre, entouré de Chasseurs Wyrm et de Marteleurs Crache-poussières.",
	-- ["Ride west to the {area:1877} in the middle of the {zone:1418}; {npc:2817} camps beside Martek."] = "Partez à l'ouest vers {area:1877}, au milieu des {zone:1418} ; {npc:2817} campe à côté de Martek.",
	-- ["Take the boat to Theramore from the far pier."] = "Prenez le bateau pour Theramore au quai le plus éloigné.",
	-- ["Talonaxe's next task waits for a later {area:47} guide."] = "La tâche suivante de Talonaxe attend un guide des {area:47} ultérieur.",
	-- ["Talonaxe's next task waits for a later {zone:1425} guide."] = "La tâche suivante de Talonaxe attend un guide des {zone:1425} ultérieur.",
	-- ["The battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers."] = "Le squelette de nain décrépi se trouve en bordure du camp des troggs Cavepierre ; {quest:739}, le meurtrier d'Agmond, rôde parmi les Briseurs d'os Cavepierre.",
	-- ["The first two cages stand together in the Witherbark village south of {npc:5634}; the third is in the next village to the east. Every Witherbark troll can drop a necklace.\nCareful: {npc:270772} (49) and his Hexed Larvae (45) keep to the huts of the western village, around 25,64: take the necklaces from the trolls outside."] = "Les deux premières cages se trouvent ensemble dans le village de Fanécorce au sud de {npc:5634} ; la troisième est dans le village suivant, à l'est. Chaque troll Witherbark peut lâcher un collier.\nAttention : {npc:270772} (49) et ses Larves maléficiées (45) restent près des huttes du village de l'ouest, vers 25,64 : prenez les colliers sur les trolls de l'extérieur.",
	-- ["Witherbark villages"] = "Villages de Fanécorce",
	-- ["for {npc:4454} in the {area:439}: the {zone:1446} guide crosses them at 45, keep it"] = "pour {npc:4454} aux {area:439} : le guide de {zone:1446} les traverse au niveau 45, gardez-le",
	-- ["grind on {npc:2725} at {area:339}, {zone:1418}"] = "tuez des {npc:2725} au {area:339}, {zone:1418}",
	-- ["{area:348} flight master"] = "Maître de vol du {area:348}",
	-- ["{npc:1573}, the {object:32372}"] = "{npc:1573}, {object:32372}",
	-- ["{npc:2277} stands in {area:271}, by the inn."] = "Le {npc:2277} se tient à {area:271}, près de l'auberge.",
	-- ["{npc:2616} stands on the docks where the boat lands."] = "{npc:2616} se tient sur les quais où accoste le bateau.",
	-- ["{npc:269577}'s {item:278404} lies in the middle of the Stonevault trogg camp, where {quest:739} walks."] = "Le {item:278404} de {npc:269577} se trouve au milieu du camp des troggs Cavepierre, où rôde {quest:739}.",
	-- ["{npc:2817}'s next quest pays no experience: skip it."] = "La quête suivante de {npc:2817} ne rapporte pas d'expérience : passez-la.",
	-- ["{npc:2817}: Blue Pearls from Stranglethorn"] = "{npc:2817} : Perles bleues de Strangleronce",
	-- ["{npc:2888} camps by himself in {area:1898}, south-east of the digsite."] = "{npc:2888} campe seul dans {area:1898}, au sud-est du site de fouilles.",
	-- ["{npc:3980} preaches by the inn."] = "{npc:3980} prêche près de l'auberge.",
	-- ["{npc:3980}, upstairs"] = "{npc:3980}, à l'étage",
	-- ["{npc:4968}, on the top floor"] = "{npc:4968}, au dernier étage",
	-- ["{npc:5634} camps on the road east of {area:348}."] = "{npc:5634} campe sur la route à l'est de {area:348}.",
	-- ["{npc:5634}'s cocktail needs parts from Kalimdor: skip it."] = "Le cocktail de {npc:5634} demande des ingrédients de Kalimdor : passez-le.",
	-- ["{npc:5636}, beside the flight master at the top"] = "{npc:5636}, à côté du maître de vol au sommet",
	-- ["{npc:5636}, beside the flight master at the top; inside"] = "{npc:5636}, à côté du maître de vol au sommet ; à l'intérieur",
	-- ["{npc:7744}: the last guide binds here, so this usually ticks at once; below ground"] = "{npc:7744} : le guide précédent vous fait lier votre pierre de foyer ici, donc ceci se coche généralement tout de suite ; sous terre",
	-- ["{npc:7744}; below ground"] = "{npc:7744} ; sous terre",
	-- ["{npc:7884} keeps paying for necklaces: hand in any extras"] = "{npc:7884} paie toujours les colliers : rendez ceux en trop",
	-- ["{npc:7884}, inside"] = "{npc:7884}, à l'intérieur",
	-- ["{quest:1450}, inside"] = "{quest:1450}, à l'intérieur",
	-- ["{zone:1455} flight master"] = "Maître de vol de {zone:1455}",
}
