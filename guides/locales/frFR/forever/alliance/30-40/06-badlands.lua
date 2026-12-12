-- French (frFR): the guide forever/alliance/30-40/06-badlands (forever/alliance/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Prendre un vol pour {area:144}",
	-- {area:144} Thelsamar · {zone:1432} Loch Modan
	["Fly to {area:144} in {zone:1432}."] = "",

	-- Step 2: To Thelsamar
	-- {area:144} Thelsamar
	["To {area:144}"] = "Vers {area:144}",
	-- {zone:1426} Dun Morogh · {zone:1432} Loch Modan · {area:144} Thelsamar
	["Follow the road east through {zone:1426} and the tunnel into {zone:1432} to {area:144}."] = "",

	-- Step 3: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}, sous terre",

	-- Step 4: Prospector Ironband
	-- {zone:1418} Badlands
	["South-east along the loch to Ironband's dig site, right on the way to the {zone:1418} pass."] = "",
	-- {npc:1344} Prospector Ironband · {zone:1455} Ironforge
	["{npc:1344}, from {zone:1455}"] = "",

	-- Step 5: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "Vers les {zone:1418}",

	-- Step 6: Dorgaron
	-- {npc:269577} Dorgaron · {area:346} Hammertoe's Digsite · {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["{npc:269577} of the Explorers' League camps at the foot of the pass. His artifacts drop from the Shadowforge diggers at {area:346} and the Stonevault Bonesnappers at {area:345}, and the helmet lies in the Shadowforge camp."] = "{npc:269577}, de la Ligue des explorateurs, campe au pied du col. Ses artéfacts sont lâchés par les terrassiers Ombreforge au {area:346} et les Briseurs d'os Cavepierre à {area:345}, et le casque se trouve dans le camp Ombreforge.",
	-- {npc:269577} Dorgaron · {item:278404} Pristine Mattock · {zone:1418} Badlands
	["{npc:269577}: keep it, the {item:278404} waits for the 40-50 {zone:1418} visit"] = "{npc:269577} : gardez-la, le {item:278404} attendra le passage dans les {zone:1418} en 40-50",

	-- Step 8: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2910} Prospector Ryedol · {npc:2860} Sigrun Ironhew
	["Head back west to the road and follow it south out of {zone:1432} through the pass into the {zone:1418}. {npc:2910} and {npc:2860} camp side by side at the dig."] = "Retournez vers l'ouest jusqu'à la route et suivez-la vers le sud hors du {zone:1432}, par le col, jusqu'aux {zone:1418}. {npc:2910} et {npc:2860} campent côte à côte au site de fouilles.",

	-- Step 9: Hammertoe's Digsite: kill these as you meet them
	-- {area:346} Hammertoe's Digsite
	["{area:346}: kill these as you meet them"] = "{area:346} : tuez-les au passage",
	-- {npc:269577} Dorgaron
	-- plural, as words: Crag Coyotes = {npc:2727} Crag Coyote · Shadowforge Ruffians = {npc:4845} Shadowforge Ruffian
	["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it. Careful: Shadowforge Ruffians (36-37, elite) walk among them, most on the slopes between the pass and the camp: pull the Tunnelers and Darkweavers away from them."] = "",
	-- {item:278403} Explorers' League Mining Helmet
	["{item:278403}, in the Shadowforge camp"] = "{item:278403}, dans le camp Ombreforge",
	-- {item:7847} Buzzard Gizzard
	-- plural, as words: Starving Buzzards = {npc:2829} Starving Buzzard · Giant Buzzards = {npc:2831} Giant Buzzard
	["{item:7847}: the Starving Buzzards (35-37) circling the hills north of the digsite drop it most often; leave the Giant Buzzards (39-41) of the far west"] = "{item:7847} : les Busards affamés (35-37) qui tournoient sur les collines au nord du site de fouilles le lâchent le plus souvent ; laissez les Busards géants (39-41) de l'extrême ouest",

	-- Step 10: The excavation crate
	["The excavation crate"] = "La caisse d'excavation",
	["Head north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres."] = "Allez au nord-est jusqu'au site de fouilles abandonné ; la caisse de ravitaillement s'y trouve, parmi les ogres Crache-poussières.",

	-- Step 11: Hammertoe's Digsite
	-- {area:1517} Uldaman
	["Ryedol's next errand goes into {area:1517}: skip it."] = "La mission suivante de Ryedol mène à {area:1517} : passez-la.",

	-- Step 12: Valley of Fangs
	-- {npc:4618} Martek the Exiled · {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {zone:1418} Badlands
	["{npc:4618} and {npc:2817} camp together in the {area:1877}, in the middle of the {zone:1418}."] = "{npc:4618} et {npc:2817} campent ensemble dans {area:1877}, au milieu des {zone:1418}.",
	-- {area:345} Agmond's End · {zone:1418} Badlands
	["Keep it: {area:345}'s Stonevault troggs (39-41) wait for the 40-50 {zone:1418} visit"] = "",

	-- Step 13: Agmond's End
	-- {area:345} Agmond's End · {quest:738} Find Agmond · {quest:739} Murdaloc · {zone:1418} Badlands
	["The battered skeleton lies at the outer edge of {area:345}: turn in {quest:738} and take {quest:739} for the 40-50 {zone:1418} visit without pulling the Stonevault troggs (39-41) deeper in the camp. Theldurin sits by the ruined camp further south."] = "",
	-- {quest:739} Murdaloc · {zone:1418} Badlands
	["Keep it: {quest:739} and the Bonesnappers wait for the 40-50 {zone:1418} visit"] = "",

	-- Step 14: Buzzards east of Agmond's End
	-- {area:345} Agmond's End
	["Buzzards east of {area:345}"] = "",
	-- {area:345} Agmond's End · {spell:5242} Battle Shout · {spell:1160} Demoralizing Shout · {area:340} Kargath
	-- plural, as words: Dustbelcher Maulers = {npc:2717} Dustbelcher Mauler · Dustbelcher Lords = {npc:2719} Dustbelcher Lord
	["Buzzards circle the plain east of {area:345}. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "",
	-- {item:7847} Buzzard Gizzard · {area:345} Agmond's End
	["{item:7847}, if you still need one: the Buzzards east of {area:345} drop it only rarely"] = "{item:7847}, s'il vous en manque encore un : les busards à l'est de {area:345} ne le lâchent que rarement",

	-- Step 15: Theldurin the Lost
	-- {area:1517} Uldaman
	["Theldurin sits by the ruined camp south of the trogg camp. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "Theldurin est assis près du camp en ruine au sud du camp des troggs. Sa tablette se trouve juste à l'entrée de la grotte d'{area:1517}, à côté d'élites de niveau 38 : une quête pour un groupe.",

	-- Step 16: Lotwil Veriatus
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus
	["Head west into the {area:1878}; {npc:2921} works by his machines in the middle of it."] = "Allez vers l'ouest dans {area:1878} ; {npc:2921} travaille près de ses machines, au milieu.",

	-- Step 17: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "Elémentaires de roche inférieurs ({npc:2735})",
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus · {npc:1470} Ghak Healtouch · {npc:2860} Sigrun Ironhew · {npc:269756} Malevolent Mirage
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard · Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards. The Dustbelcher Ogres (38-39) on the {area:1878}'s west side drop {npc:2860}'s scrap. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth.\nCareful: the Lesser Rock Elementals are 37-39 and hit hard: fight them one at a time."] = "Les Elémentaires de roche inférieurs errent dans {area:1878} à l'ouest de {npc:2921} ; tous les élémentaires de roche peuvent lâcher les Fragments d'élémentaire de roche de {npc:1470}. Les Ogres Crache-poussières (38-39) du côté ouest de {area:1878} lâchent la ferraille de {npc:2860}. Attention : un {npc:269756}, élite de niveau 42, dérive dans {area:1878} : tenez-vous à bonne distance.\nAttention : les Elémentaires de roche inférieurs sont de niveau 37-39 et frappent fort : affrontez-les un par un.",
	-- {item:4630} Scrap Metal
	-- plural, as words: Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["{item:4630}, from the Dustbelcher Ogres"] = "{item:4630}, sur les Ogres Crache-poussières",

	-- Step 19: The Ancient Chest
	-- {object:126260} Ancient Chest
	["The {object:126260}"] = "{object:126260}",
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Head north to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "Allez au nord jusqu'à l'entrée d'{area:1517}, dans le nord des {zone:1418} : le coffre se trouve juste à l'entrée de la grotte. {npc:2932} et les Golems d'obsidienne (38) se tiennent à côté, et des Terrassiers Ombreforge (35-36) creusent le tunnel, tous élites : restez groupés.",
	-- {item:4631} Tablet of Ryun'eh
	["{item:4631}; below ground"] = "{item:4631} ; sous terre",

	-- Step 20: Valley of Fangs
	-- {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {area:1517} Uldaman · {area:345} Agmond's End
	["{npc:2817} camps in the {area:1877}, on the road between {area:1517} and {area:345}."] = "",

	-- Step 21: Sigrun Ironhew
	-- {area:1877} Valley of Fangs · {area:346} Hammertoe's Digsite · {npc:2860} Sigrun Ironhew
	["East from the {area:1877} to {area:346}: {npc:2860} takes the scrap metal."] = "À l'est de la {area:1877} jusqu'au {area:346} : {npc:2860} prend la ferraille.",

	-- Step 22: Theldurin the Lost
	-- {area:345} Agmond's End
	["Head south to {area:345}."] = "Allez au sud jusqu'à {area:345}.",
	-- {quest:727} To Ironforge for Yagyin's Digest · {npc:2786} Gerrig Bonegrip · {zone:1455} Ironforge
	["{quest:727}: for {npc:2786} in {zone:1455}, keep it"] = "",

	-- Step 23: Rock Elementals
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Rock Elementals"] = "Elémentaires de roche",
	-- {npc:2921} Lotwil Veriatus · {npc:269756} Malevolent Mirage · {area:1878} Dustbowl
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Giant Buzzards = {npc:2831} Giant Buzzard · Elder Crag Coyotes = {npc:2729} Elder Crag Coyote
	["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth."] = "Les Elémentaires de roche errent au sud-est de {npc:2921} ; des Busards géants et des Anciens coyotes des rochers se partagent la plaine à leur ouest. Attention : un {npc:269756}, élite de niveau 42, dérive dans {area:1878} : tenez-vous à bonne distance.",

	-- Step 25: To Stoutlager Inn
	-- {area:2101} Stoutlager Inn
	["To {area:2101}"] = "Vers {area:2101}",

	-- Step 26: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, in the inn; below ground"] = "{npc:1470}, dans l'auberge ; sous terre",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {npc:217590} crawls about the {area:596}: catch one with the tool from {npc:217412}'s Entomology Starter Kit."] = "Un {npc:217590} rampe dans {area:596} : attrapez-en un avec l'outil du kit d'entomologiste débutant de {npc:217412}.",
	-- ["Buzzards circle the plain to the east. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: the Stonevault Bonesnappers are 39-40 and the Shamans 40-41, a level or two over you here: pull them from the camp's edge, one at a time.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Des busards tournoient au-dessus de la plaine à l'est. Attention : les Marteleurs, Chamans et Chasseurs de wyrms Crache-poussières (40-43) campent loin au sud-ouest : laissez-les.\nLe squelette abîmé se trouve en bordure du camp des troggs Cavepierre ; {quest:739}, le meurtrier d'Agmond, rôde parmi les Briseurs d'os.\nAttention : les Briseurs d'os Cavepierre sont de niveau 39-40 et les Chamans 40-41, un ou deux niveaux au-dessus de vous ici : attirez-les depuis la bordure du camp, un par un.\nAttention : les Seigneurs Crache-poussières sont de niveau 44-45. Ils utilisent {spell:5242} et {spell:1160}, et sous 50 % de vie ils appellent à l'aide les alliés dans un rayon de 15 m. Sept d'entre eux se tiennent à environ 750 m au sud de {area:340}.",
	-- ["Fly to Theramore"] = "Volez jusqu'à Theramore",
	-- ["Fly to {area:150}"] = "Prendre un vol pour {area:150}",
	-- ["Follow the road north to {area:608}."] = "Suivez la route vers le nord jusqu'à {area:608}.",
	-- ["Follow the road north to {area:608}: {npc:5396} stands at its south end, {npc:5638} in the middle, {npc:1182} to the north."] = "Suivez la route vers le nord jusqu'à {area:608} : {npc:5396} se tient à l'extrémité sud, {npc:5638} au milieu, {npc:1182} au nord.",
	-- ["Follow the road south to {area:2407}."] = "Suivez la route vers le sud jusqu'à {area:2407}.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the wreck."] = "Suivez la route vers l'ouest à travers le nord de {zone:1443} jusqu'aux ruines d'{area:2405}. La tour d'{npc:11863} se dresse sur la colline, sur le chemin de l'épave.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}; the wrecked ship's chest lies on the shore just west of them."] = "Suivez la route vers l'ouest à travers le nord de {zone:1443} jusqu'aux ruines d'{area:2405} ; le coffre du navire échoué se trouve sur le rivage, juste à l'ouest.",
	-- ["For {npc:4454} at the {area:2240}: the {zone:1446} guide passes him at 45, keep it"] = "Pour {npc:4454} à la {area:2240} : le guide de {zone:1446} passe le voir au niveau 45, gardez-la",
	-- ["Greater Rock Elementals"] = "Elémentaires de roche supérieurs",
	-- ["Head north-east to the dwarven ruins in the north of the {zone:1418}; the chest sits among the Shadowforge dwarves. {npc:2745} nearby is elite: give him room."] = "Allez au nord-est jusqu'aux ruines naines au nord des {zone:1418} ; le coffre se trouve parmi les nains Ombreforge. {npc:2745}, tout près, est un élite : gardez vos distances.",
	-- ["Hearth to {area:2101}"] = "Pierre de foyer vers {area:2101}",
	-- ["Hearth to {area:608}"] = "Pierre de foyer vers {area:608}",
	-- ["Lesser Rock Elementals"] = "Elémentaires de roche inférieurs",
	-- ["Maraudine centaurs"] = "Centaures maraudine",
	-- ["Ogres and buzzards"] = "Ogres et busards",
	-- ["Rackmore's chest lies just south-east of the {object:177673}."] = "Le coffre de Rackmore se trouve juste au sud-est de la {object:177673}.",
	-- ["Ride back west to the road and follow it south out of {zone:1432} through the pass into the {zone:1418}. {npc:2910} and {npc:2860} camp side by side at the dig."] = "Revenez vers l'ouest jusqu'à la route et suivez-la vers le sud hors du {zone:1432}, par le col, jusqu'aux {zone:1418}. {npc:2910} et {npc:2860} campent côte à côte sur le site de fouilles.",
	-- ["Ride north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres."] = "Partez au nord-est vers le site de fouilles abandonné ; la caisse de ravitaillement s'y trouve, parmi les ogres Crache-poussières.",
	-- ["Ride north-east to the dwarven ruins in the north of the {zone:1418}; the chest sits among the Shadowforge dwarves. {npc:2745} nearby is elite: give him room."] = "Partez au nord-est vers les ruines naines au nord des {zone:1418} ; le coffre se trouve parmi les nains Ombreforge. {npc:2745}, tout près, est élite : gardez vos distances.",
	-- ["Ride south to {area:345}."] = "Partez au sud jusqu'à {area:345}.",
	-- ["Ride west into the {area:1878}; {npc:2921} works by his machines in the middle of it."] = "Partez à l'ouest dans {area:1878} ; {npc:2921} travaille près de ses machines, en son milieu.",
	-- ["Shadowforge camp"] = "Camp Ombreforge",
	-- ["South-west into the gulches: only the Greater Rock Elementals there drop the bracers."] = "Au sud-ouest dans les ravins : seuls les Élémentaires de roche supérieurs qui s'y trouvent lâchent les brassards.",
	-- ["Take the boat to Theramore from the far pier."] = "Prenez le bateau pour Theramore au quai le plus éloigné.",
	-- ["The Dustbelcher ogres camp just south of the valley; any of them drops scrap. Buzzards circle the plain to the east."] = "Les ogres Crache-poussières campent juste au sud de la vallée ; chacun d'eux lâche des morceaux de métal. Des busards tournoient au-dessus de la plaine à l'est.",
	-- ["The Dustbelcher ogres camp just south of the valley; any of them drops scrap. Buzzards circle the plain to the east.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Les ogres Crache-poussières campent juste au sud de la vallée ; tous lâchent de la ferraille. Des busards tournoient au-dessus de la plaine à l'est.\nLe squelette abîmé se trouve en bordure du camp des troggs Cavepierre ; {quest:739}, le meurtrier d'Agmond, rôde parmi les Briseurs d'os.\nAttention : les Seigneurs Crache-poussières sont de niveau 44-45. Ils utilisent {spell:5242} et {spell:1160}, et sous 50 % de vie ils appellent à l'aide les alliés dans un rayon de 15 m. Sept d'entre eux se tiennent à environ 750 m au sud de {area:340}.",
	-- ["The Greater Rock Elementals (level 42) walk the far south-west corner below {area:342}; pull them one at a time. The Dustbelcher Wyrmhunters and Maulers at {area:342} also drop scrap."] = "Les Elémentaires de roche supérieurs (niveau 42) arpentent l'extrême sud-ouest, sous {area:342} ; attirez-les un par un. Les Chasseurs Wyrm Crache-poussières et les Marteleurs Crache-poussières de {area:342} lâchent aussi des morceaux de métal.",
	-- ["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards."] = "Les Elémentaires de roche inférieurs errent dans {area:1878}, à l'ouest de {npc:2921} ; tout élémentaire de roche peut lâcher les Éclats d'élémentaire de roche de {npc:1470}.",
	-- ["The Maraudine centaurs hold the {area:607} west of the graveyard; every kind drops the totems."] = "Les centaures maraudine tiennent {area:607}, à l'ouest du cimetière ; tous lâchent les totems.",
	-- ["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west."] = "Les Elémentaires de roche ({npc:92}) errent au sud-est de {npc:2921} ; Busards géants ({npc:2831}) et Anciens coyotes des rochers ({npc:2729}) se partagent la plaine à leur ouest.",
	-- ["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it."] = "Les nains Ombreforge campent juste au nord du site de fouilles ; la carte froissée et le casque de mineur de {npc:269577} se trouvent parmi leurs tentes. Les Tunneliers et les Tisseurs d'ombre portent la pioche de Ryedol et les artéfacts de {npc:269577}. Des Coyotes des rochers parcourent les pentes alentour.",
	-- ["The Shadowforge dwarves camp just north of the digsite; the crumpled map lies among their tents. Tunnelers and Darkweavers carry Ryedol's pick. Crag Coyotes roam the slopes around it."] = "Les nains Ombreforge campent juste au nord du site de fouilles ; la carte froissée se trouve parmi leurs tentes. Les Tunneliers Ombreforge et les Tisseurs d'ombre Ombreforge portent la pioche de Ryedol. Des Coyotes des rochers parcourent les pentes alentour.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it, and any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Les nagas Ondulame tiennent la côte nord-ouest au nord de la tour d'{npc:11863} ; la sacoche de Karnitol gît au fond de la mer, au large, et n'importe quel naga peut lâcher la clé en or de Rackmore. Nagez jusqu'à {area:2406}, au large de la pointe nord, et utilisez la {item:15766} sur la {object:177673} : {npc:12369} (38) surgit ; tuez-le pour le {quest:6027}.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Les nagas Ondulame tiennent la côte nord-ouest au nord de la tour d'{npc:11863} ; la sacoche de Karnitol gît au fond de la mer, au large. Nagez jusqu'à {area:2406}, au large de la pointe nord, et utilisez la {item:15766} sur la {object:177673} : {npc:12369} (38) surgit ; tuez-le pour le {quest:6027}.",
	-- ["The battered skeleton lies just east of the ogres, at the edge of the Stonevault trogg camp; the Bonesnappers and Shamans around it drop the flakes. Theldurin sits by the ruined camp further south."] = "Le squelette abîmé se trouve juste à l'est des ogres, en bordure du camp des troggs Cavepierre ; les Briseurs d'os et les Chamans alentour lâchent les éclats. Theldurin est assis près du camp en ruine plus au sud.",
	-- ["The clams lie on Stranglethorn's north-west coast, in the next guide: keep it"] = "Les palourdes se trouvent sur la côte nord-ouest de Strangleronce, dans le guide suivant : gardez-la",
	-- ["The demons gather at the {area:602} in southern {zone:1443}: felhounds (Mana Eaters, Mage and Ley Hunters), Nether Maidens and Sisters, and Doomwarder Captains around the pit."] = "Les démons se rassemblent à {area:602}, au sud de {zone:1443} : gangrechiens (Mange-mana, Chasseurs de mages et Chasseurs Ley), Vierges du néant et Sœurs du néant, et Capitaines de la Garde funeste autour de la fosse.",
	-- ["The demons gather at the {area:602} in southern {zone:1443}: felhounds (Mana Eaters, Mage and Ley Hunters), Nether Maidens and Sisters, and Doomwarder Captains around the pit.\nCareful: Most of the mobs here walk patrol routes, so you can easily pull extra mobs."] = "Les démons se rassemblent au {area:602}, dans le sud de {zone:1443} : des chiens corrompus (Mange-mana, Chasseurs de mages et Chasseurs Ley), des Vierges du néant et des Sœurs du néant, et des Capitaines de la Garde funeste autour de la fosse.\nAttention : la plupart des monstres ici suivent des trajets de patrouille : vous pouvez facilement attirer des monstres en plus.",
	-- ["The flight master stands by the gate of {area:514}; {npc:5083} and {npc:4964} are inside the citadel."] = "Le maître de vol se tient près de la porte de {area:514} ; {npc:5083} et {npc:4964} sont dans la citadelle.",
	-- ["The next guide starts in Theramore."] = "Le guide suivant commence à Theramore.",
	-- ["The skeleton's next task, Murdaloc, waits until the later {zone:1418} guide at 43."] = "La tâche suivante du squelette, Murdaloc, attend le guide des {zone:1418} suivant, au niveau 43.",
	-- ["The skeleton's next task, {quest:739}, waits until the later {area:3} guide at 43."] = "La tâche suivante du squelette, {quest:739}, attend le guide des {area:3} suivant, au niveau 43.",
	-- ["The wrecked ship's chest lies just south-west of {npc:11863}'s tower."] = "Le coffre du navire échoué se trouve juste au sud-ouest de la tour d'{npc:11863}.",
	-- ["The wrecked ship's chest lies on the shore just west of {npc:11863}'s tower."] = "Le coffre du navire échoué se trouve sur le rivage, juste à l'ouest de la tour d'{npc:11863}.",
	-- ["The {area:2657}"] = "{area:2657}",
	-- ["Theramore"] = "Theramore",
	-- ["Theramore flight master"] = "Maître de vol de Theramore",
	-- ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven; at the far south-east, use the {item:15848} to draw the Magrami Spectres."] = "Des Ravageurs morts-vivants parcourent les champs d'ossements au sud du Village des Magram, à l'est du Convent de Mannoroc ; à l'extrême sud-est, utilisez la {item:15848} pour attirer les Spectres magrami.",
	-- ["Underwater"] = "Sous l'eau",
	-- ["escort {npc:12277} back toward the graveyard"] = "escortez {npc:12277} jusqu'au cimetière",
	-- ["for the Dustwallow loop in the next guide"] = "pour la boucle du marécage d'Âprefange, dans le guide suivant",
	-- ["for {npc:2786} in {zone:1455}: keep it"] = "pour {npc:2786} à {zone:1455} : gardez-la",
	-- ["for {npc:3980} in {area:271}: keep it"] = "pour {npc:3980} à {area:271} : gardez-la",
	-- ["for {npc:5637} in {zone:1455}: keep it"] = "pour {npc:5637} à {zone:1455} : gardez-la",
	-- ["only if you carry {item:2868} (a blacksmith's craft)"] = "seulement si vous avez des {item:2868} (fabriqués par un forgeron)",
	-- ["{area:144} flight master"] = "Maître de vol de {area:144}",
	-- ["{area:345}: kill these as you meet them"] = "{area:345} : tuez-les au passage",
	-- ["{area:598}: kill these as you meet them"] = "{area:598} : tuez-les au passage",
	-- ["{item:15766}, on the {object:177673}"] = "{item:15766}, sur la {object:177673}",
	-- ["{item:15881}, from the Slitherblade naga"] = "{item:15881}, sur les nagas Ondulame",
	-- ["{item:278402}, from the Shadowforge diggers and the Bonesnappers"] = "{item:278402}, sur les terrassiers Ombreforge et les Briseurs d'os",
	-- ["{item:5797} on the way"] = "{item:5797} en chemin",
	-- ["{item:7337} Elementals roam south-east of Lotwil; Giant Buzzards and Elder Crag Coyotes share the plain to their west."] = "Les Elémentaires de roche ({item:7337}) rôdent au sud-est de Lotwil ; des Busards géants et des Anciens coyotes des rochers occupent la plaine à leur ouest.",
	-- ["{npc:11626}'s caravan stops on the road east of {area:606}. Take the quest and walk with the kodos past the {area:602}, killing the demons that jump them; talk to {npc:11596} at his camp east of the {area:596} afterwards."] = "La caravane de {npc:11626} s'arrête sur la route à l'est de {area:606}. Prenez la quête et accompagnez les kodos après {area:602}, en tuant les démons qui les attaquent ; parlez ensuite à {npc:11596}, à son camp à l'est de {area:596}.",
	-- ["{npc:11863}'s tower stands on the hill east of the wreck."] = "La tour d'{npc:11863} se dresse sur la colline à l'est de l'épave.",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard."] = "{npc:12277} est retenue dans le camp centaure à l'ouest du cimetière. Libérez-la et gardez-la en vie pendant la sortie ; elle s'arrête près du cimetière.",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: The scripted groups are linked and only appear during the escort, so you cannot clear them in advance or pull them one at a time. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} est retenue dans le camp de centaures à l'ouest du cimetière. Libérez-la et gardez-la en vie pendant la sortie ; elle s'arrête près du cimetière.\nAttention : les groupes scriptés sont liés et n'apparaissent que pendant l'escorte : vous ne pouvez ni les éliminer à l'avance ni les attirer un par un. Éliminer les centaures normaux sur le chemin avant de commencer aide quand même.",
	-- ["{npc:12369}, a centaur chieftain, camps on the north-west coast, north of {npc:11863}'s tower."] = "{npc:12369}, un chef centaure, campe sur la côte nord-ouest, au nord de la tour d'{npc:11863}.",
	-- ["{npc:1470}, in the inn"] = "{npc:1470}, à l'auberge",
	-- ["{npc:217590}: catch it, for My Little Friends"] = "{npc:217590} : attrapez-le, pour My Little Friends",
	-- ["{npc:2893} on the way"] = "{npc:2893} en chemin",
	-- ["{npc:2920}, beside {npc:2921}"] = "{npc:2920}, à côté de {npc:2921}",
	-- ["{npc:2920}, beside {npc:2921}, trades for {item:2868}, a blacksmith's craft: this step shows only when you carry a pair."] = "{npc:2920}, à côté de {npc:2921}, fait un échange contre des {item:2868}, un objet de forgeron : cette étape n'apparaît que si vous en portez une paire.",
	-- ["{npc:2921}'s last test is optional: five {item:4628}, which only the Greater Rock Elementals (42-44) in the south-western gulches drop, about one kill in five, well above your level. Take it only if you can handle them one at a time; otherwise hand in the slabs and move on."] = "La dernière épreuve de {npc:2921} est facultative : cinq {item:4628}, que seuls les Élémentaires de roche supérieurs (42-44) des ravins du sud-ouest lâchent, environ une fois sur cinq, bien au-dessus de votre niveau. Ne la prenez que si vous pouvez les affronter un par un ; sinon, rendez les plaques et passez à la suite.",
	-- ["{npc:2921}'s next test needs crafted gear: skip it."] = "Le test suivant de {npc:2921} demande de l'équipement fabriqué : passez-le.",
	-- ["{npc:4618} and {npc:2817} camp in the {area:1877}, on the road between {area:1517} and {area:345}."] = "{npc:4618} et {npc:2817} campent dans la {area:1877}, sur la route entre {area:1517} et {area:345}.",
	-- ["{npc:4964}, on the top floor"] = "{npc:4964}, au dernier étage",
	-- ["{npc:5083}, on the top floor"] = "{npc:5083}, au dernier étage",
	-- ["{npc:5638}'s next task, {item:6245}, is a drop on the far coast: skip it."] = "La tâche suivante de {npc:5638}, {item:6245}, est un butin sur la côte lointaine : passez-la.",
	-- ["{npc:5638}, if 30-40/02 didn't take it: the wreck lies below {npc:11863}'s tower"] = "{npc:5638}, si 30-40/02 ne l'a pas prise : l'épave se trouve sous la tour d'{npc:11863}",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons."] = "{npc:6019} se tient en bordure de {area:596}, au sud-ouest de {area:2407} ; des {object:176751} gisent parmi les squelettes.",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons. A {npc:217590} crawls about the graveyard: catch one with the Entomology Starter Kit, then tick it off."] = "{npc:6019} se tient en bordure de {area:596}, au sud-ouest de {area:2407} ; des {object:176751} gisent parmi les squelettes. Un {npc:217590} rampe dans le cimetière : attrapez-en un avec le Entomology Starter Kit, puis cochez-le.",
	-- ["{object:177787} lies beside {object:35251}. His silver key drops from the Drysnap crabs around the wreck; the golden one comes from the Slitherblade naga on the north-west coast, next."] = "{object:177787} se trouve à côté de {object:35251}. Sa clé en argent est lâchée par les crabes Claquesec autour de l'épave ; la clé en or provient des nagas Ondulame de la côte nord-ouest, ensuite.",
	-- ["{quest:739} himself (42) walks among the Bonesnappers: leave him for the later {zone:1418} guide at 43, and kill the Bonesnappers for this quest now."] = "{quest:739} en personne (42) rôde parmi les Briseurs d'os : laissez-le pour le guide ultérieur des {zone:1418}, au niveau 43, et tuez maintenant les Briseurs d'os pour cette quête.",
}
