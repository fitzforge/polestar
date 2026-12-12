-- French (frFR): the guide forever/horde/40-50/05-the-hinterlands (forever/horde/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {zone:1425} The Hinterlands · {zone:1434} Stranglethorn Vale
	["{area:16727} and {zone:1427} first, then the {zone:1425} and {zone:1434}."] = "",

	-- Step 1: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "Bateau pour {area:16727}",

	-- Step 2: Powderfuse Port: Overseas Delivery
	-- {npc:255897} Friz Frazzlespark · {quest:95144} Overseas Delivery · {npc:7733} Innkeeper Fizzgrimble · {area:976} Gadgetzan
	["{npc:255897}: {quest:95144}, from {npc:7733} in {area:976}"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95327} All's Well That Ends Well · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95327}, from {npc:3945} in {area:35}"] = "",

	-- Step 3: Powderfuse Port: Eastsea pirates
	-- {area:16727} Powderfuse Port
	["{area:16727}: Eastsea pirates"] = "",
	-- {npc:259961} Wharfmaster Whizzbuzz · {npc:257915} Eastsea Raider · {quest:95124} Admiral Lamora
	["{npc:259961} on the north pier has the level 44-45 {npc:257915} and {quest:95124} finale ready now that you are on-level."] = "",

	-- Step 4: The pirates' second wave
	["The pirates' second wave"] = "La deuxième vague des pirates",
	-- {npc:259758} Gul'gash
	["North along the coast from the port: the Eastsea raiders (44-45) and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 5: Powderfuse Port: Admiral Lamora
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Back to {npc:259961} on the north pier."] = "",

	-- Step 6: The pirates' ships
	["The pirates' ships"] = "Les navires des pirates",
	-- {quest:95124} Admiral Lamora
	["Three ships lie moored below the pirates' camp, south to north. {quest:95124} (45) walks the middle ship's top deck; her loot chest is below deck."] = "",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the southern ship"] = "Posez une {item:268505} sur le navire du sud",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the middle ship"] = "Posez une {item:268505} sur le navire du milieu",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the northern ship"] = "Posez une {item:268505} sur le navire du nord",

	-- Step 8: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "Vers la {zone:1427}",

	-- Step 9: Searing Gorge
	-- {area:247} Grimesilt Dig Site
	["The {area:247}"] = "{area:247}",

	-- Step 10: The Grimesilt Dig Site
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {object:173265} Wooden Outhouse · {item:4306} Silk Cloth · {area:976} Gadgetzan
	-- plural, as words: Dark Iron Geologists = {npc:5839} Dark Iron Geologist
	["From {area:16727}, ride into the {zone:1427} by its eastern pass, then west to the dig site. The {object:173265} stands at its southern end; the Dark Iron Geologists dig just north of it. Bring the 15 {item:4306} from {area:976}'s Auction House: the Geologists drop it only now and then."] = "",
	-- {object:173265} Wooden Outhouse
	["the {object:173265}"] = "les {object:173265}",

	-- Step 12: Thorium Point
	-- {area:1446} Thorium Point
	["Ride north-west across the gorge; {area:1446} is the scaffolded camp in the north-west."] = "Traversez la gorge vers le nord-ouest ; {area:1446} est le camp entouré d'échafaudages au nord-ouest.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "Le panneau {object:179827}",

	-- Step 13: The Cauldron's slavers
	-- {area:246} The Cauldron
	["{area:246}'s slavers"] = "",
	-- {area:1446} Thorium Point · {npc:228721} Lieutenant Skarresh
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster
	["Ride south from {area:1446} into the Cauldron: stay south of {area:1446}'s ramp to keep clear of {npc:228721} (58-60). The Dark Iron Taskmasters and Slavers drive the slaves on the southern paths."] = "",

	-- Step 14: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands alone south of {area:1446}, at the edge of the Cauldron. Listen to his story."] = "{npc:8479} se tient seul au sud de {area:1446}, au bord du Chaudron. Écoutez son histoire.",

	-- Step 17: Searing Gorge: Heavy War Golems (Cauldron rim)
	-- {zone:1427} Searing Gorge
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["{zone:1427}: Heavy War Golems (Cauldron rim)"] = "",
	-- {npc:8479} Velarok Windblade · {item:10511} Golem Oil · {npc:8283} Slave Master Blackheart · {npc:14621} Overseer Maltorius
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems patrol the upper Cauldron rim below {npc:8479} along this four-point loop and drop {item:10511} too — pull the level 49 golems one at a time and watch for {npc:8283} (rare, 50) patrolling the rim. If the rim is contested, you can optionally ride down the Cauldron ramp for extra golems on the floor, staying clear of {npc:14621}, Dark Iron Sentries, and Scald (rare, 49)."] = "",

	-- Step 18: Searing Gorge: Hearts of Flame
	-- {zone:1427} Searing Gorge
	["{zone:1427}: Hearts of Flame"] = "",
	-- {area:1443} Slag Pit
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental · Infernus Siege Giants = {npc:228722} Infernus Siege Giant
	["Magma and Blazing Elementals roam the open lava floor east of the Cauldron along this loop and drop Hearts of Flame, staying away from the {area:1443} elites and patrolling Infernus Siege Giants."] = "",

	-- Step 19: Searing Gorge: kill these as you meet them
	-- {zone:1427} Searing Gorge
	["{zone:1427}: kill these as you meet them"] = "{zone:1427} : tuez-les au passage",
	-- {item:11818} Grimesilt Outhouse Key · {area:1443} Slag Pit
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster · Searing Lava Spiders = {npc:5858} Searing Lava Spider · Incendosaurs = {npc:9318} Incendosaur · Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	-- was: ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Les Golems de guerre lourds patrouillent dans le Chaudron sous {npc:8479} et lâchent l'huile ; les Élémentaires de magma et les Élémentaires flamboyants qui errent parmi eux lâchent les cœurs. Les Sous-chefs et les Esclavagistes Sombrefer mènent les esclaves sur les chemins ; un Esclavagiste peut lâcher la {item:11818} : gardez-la.\nLes Grandes araignées de lave parcourent les plateaux et les mares de lave au sud-ouest de la gorge.\n{area:1443} s'ouvre au nord du Chaudron. Des Incendosaures nagent dans ses mares de lave : attirez-les vers le bord. Les plans secrets se trouvent sur la corniche supérieure de la fosse.\nAttention : les Esclavagistes Sombrefer (niveau 45-46) appellent à l'aide les alliés à moins de 15 m quand ils sont attirés, lancent Filet jusqu'à 15 m et utilisent Pourfendre au corps à corps. Les plus gros Incendosaures et Araignées de lave sont niveau 49 : attirez-les un par un."
	["The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "",
	-- {item:11818} Grimesilt Outhouse Key
	["{item:11818}, a rare drop"] = "{item:11818}, butin rare",
	["Below ground"] = "Sous terre",
	-- {area:1443} Slag Pit
	["Below ground: the plans, on the {area:1443}'s upper ledge"] = "Sous terre : les plans, sur la corniche supérieure de {area:1443}",

	-- Step 21: Thorium Point
	-- {area:1446} Thorium Point · {npc:8479} Velarok Windblade
	["Ride back north to {area:1446}, just past {npc:8479}."] = "Remontez vers le nord jusqu'à {area:1446}, juste après {npc:8479}.",

	-- Step 22: The Steamsmiths' furnaces
	["The Steamsmiths' furnaces"] = "Les fourneaux des Forge-vapeur",
	-- {area:1446} Thorium Point · {item:10551} Thorium Plated Dagger · {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith
	["The Dark Iron Steamsmiths work the furnaces in the middle of the Cauldron, well south of {area:1446}'s ramp; half of them carry a {item:10551}, one in ten the {item:18959}. Slaves, Slavers and Taskmasters carry daggers too."] = "",

	-- Step 23: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {quest:3452} The Flame's Casing
	["{npc:8479}: {quest:3452}, for your next crossing of the gorge at about 52-54"] = "",
	-- {item:10552} Symbol of Ragnaros
	["His next request needs the {item:10552} from elite cultists: leave it."] = "Sa demande suivante exige le {item:10552} sur des cultistes élites : laissez-la.",

	-- Step 24: Dark Iron Lookouts
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["Dark Iron Lookouts"] = "Guetteurs Sombrefer",
	-- {item:18960} Lookout's Spyglass
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["The Dark Iron Lookouts stand on the ridges around the sentry towers south of the Cauldron; about one in ten carries the {item:18960}."] = "Les Guetteurs Sombrefer se tiennent sur les crêtes autour des tours de guet au sud du Chaudron ; environ un sur dix porte la {item:18960}.",

	-- Step 25: The Key to Freedom
	-- {item:11818} Grimesilt Outhouse Key · {object:173265} Wooden Outhouse
	["Only with the {item:11818}: back east to the {object:173265} at the dig site."] = "Seulement avec la {item:11818} : retournez à l'est jusqu'aux {object:173265} du site de fouilles.",

	-- Step 27: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "Prendre un vol pour {area:272}",

	-- Step 28: Tarren Mill: Alterac errands
	-- {area:272} Tarren Mill
	["{area:272}: Alterac errands"] = "",
	-- {zone:1425} The Hinterlands · {npc:2306} Baron Vardus · {npc:2229} Krusk · {quest:507} Lord Aliden Perenolde · {zone:1416} Alterac Mountains
	["Before riding east into the {zone:1425}, pick up {npc:2306} from the WANTED poster and {npc:2229}'s follow-up for {quest:507} in northern {zone:1416}."] = "",
	-- {npc:2229} Krusk · {quest:507} Lord Aliden Perenolde · {quest:506} Blackmoore's Legacy
	["{npc:2229}: {quest:507} (when {quest:506} is done)"] = "",

	-- Step 29: Northern Alterac Mountains
	-- {zone:1416} Alterac Mountains
	["Northern {zone:1416}"] = "",
	-- {area:281} Ruins of Alterac · {area:280} Strahnbrad · {quest:507} Lord Aliden Perenolde · {npc:2317} Elysa · {npc:2306} Baron Vardus · {area:272} Tarren Mill
	["Ride north past the {area:281} to the small Syndicate camp at {area:280}'s north-western ridge: kill {quest:507} (41), then talk to {npc:2317} beside him before hunting {npc:2306} (40) across the Syndicate camps to the east on your way back to {area:272}."] = "",
	-- {quest:508} Taretha's Gift · {npc:2229} Krusk · {area:272} Tarren Mill
	["{quest:508}, back to {npc:2229} in {area:272}"] = "",

	-- Step 30: Tarren Mill: hand-ins
	-- {area:272} Tarren Mill
	["{area:272}: hand-ins"] = "",

	-- Step 31: The Hinterlands
	-- {npc:7801} Gilveradin Sunchaser
	["{npc:7801}'s camp"] = "Camp de {npc:7801}",

	-- Step 32: Gilveradin Sunchaser's camp
	-- {area:272} Tarren Mill · {zone:1425} The Hinterlands · {npc:7801} Gilveradin Sunchaser · {area:350} Quel'Danil Lodge
	["Ride north-east from {area:272} into the {zone:1425} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "Depuis {area:272}, allez au nord-est jusqu'aux {zone:1425}, puis à l'est le long de la route ; {npc:7801} campe sur la colline au sud de {area:350}, le gîte des elfes.",

	-- Step 33: Highvale records
	["Highvale records"] = "",
	-- {area:350} Quel'Danil Lodge
	["Burn the report, the notes and the records in the Highvale camps around {area:350}."] = "",

	-- Step 34: Highvale
	["Highvale"] = "Haut-val",
	-- {npc:7780} Rin'ji · {area:350} Quel'Danil Lodge
	["{npc:7780} is held inside {area:350}: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "",

	-- Step 35: Violet Tragan
	["East of the village, the violet flower grows in the hills."] = "À l'est du village, le Tragan violet pousse dans les collines.",
	["Underwater"] = "Sous l'eau",

	-- Step 36: Revantusk Village
	-- {zone:1425} The Hinterlands
	["Follow the roads east across the {zone:1425} to the troll village on the eastern coast."] = "Suivez les routes vers l'est à travers les {zone:1425} jusqu'au village troll de la côte est.",
	-- {npc:270780} Qujo · {quest:98203} Witch Doctor Ti'ik · {area:1885} Hiri'watha
	["{npc:270780}: {quest:98203}, in the cave south of {area:1885}"] = "",

	-- Step 38: Revantusk Village
	-- {quest:7849} Separation Anxiety · {quest:7845} Kidnapped Elder Torntusk! · {quest:7850} Dark Vessels · {area:354} Jintha'Alor · {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{quest:7849}, {quest:7845} and {quest:7850} are group quests: they send you into {area:354}, whose trolls are elite (46-50). Take them with a group of three or more; skip them if you are alone, the route has you grind the experience back.\n{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{quest:7849}, {quest:7845} et {quest:7850} sont des quêtes de groupe : elles vous envoient à {area:354}, dont les trolls sont élites (46-50). Prenez-les avec un groupe de trois ou plus ; passez-les si vous êtes seul, la route vous fait regagner cette expérience en tuant des monstres.\n{npc:14736} se tient sur le toit de l'auberge, au-dessus de {npc:14731} : montez, la flèche ne distingue pas les niveaux.",

	-- Step 39: The Overlook Cliffs: kill these as you meet them
	-- {area:307} The Overlook Cliffs
	["{area:307}: kill these as you meet them"] = "{area:307} : tuez-les au passage",
	-- {npc:2491} Whiskey Slim · {area:307} The Overlook Cliffs
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["{npc:2491}'s bottles of port lie on the beaches north of the village, up to the {area:307}: pick them up as you go, and leave the Saltwater Snapjaws (49-50) until after your first Revantusk hand-ins."] = "",
	-- {object:2068} Pupellyverbos Port
	["{object:2068}, on the beaches"] = "{object:2068}, sur les plages",
	-- {item:8704} OOX-09/HL Distress Beacon
	["{item:8704}, a rare drop"] = "{item:8704}, butin rare",

	-- Step 40: The Overlook Cliffs: kill these as you meet them
	-- {npc:7977} Gammerita · {area:307} The Overlook Cliffs
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Ce sont des monstres élites : il est conseillé de se grouper, cherchez des joueurs avec qui le faire. {npc:7977} est une élite de niveau 48 : la plupart des classes la tuent seules au niveau 50, mais vous aurez peut-être besoin d'aide. Passez-la si vous êtes seul : la route vous fait regagner cette expérience en tuant des monstres.\n{npc:7977} arpente le rivage au pied de {area:307}, de la flèche vers le sud jusqu'à environ 75,66 et vers le nord jusqu'à environ 82,52 : si elle n'est pas à la flèche, suivez le rivage.",

	-- Step 41: Rin'ji's Secret
	-- {area:307} The Overlook Cliffs
	["The secret lies on the {area:307}, above the beach."] = "Le Secret de Rin'ji se trouve sur {area:307}, au-dessus de la plage.",
	-- {npc:7825} Oran Snakewrithe · {zone:1458} Undercity
	["for {npc:7825} in the {zone:1458}, around level 50"] = "pour {npc:7825} à {zone:1458}, vers le niveau 50",

	-- Step 43: Shaol'watha: kill these as you meet them
	-- {area:1917} Shaol'watha
	["{area:1917}: kill these as you meet them"] = "{area:1917} : tuez-les au passage",
	-- {area:1917} Shaol'watha · {area:351} Skulk Rock · {item:9618} Wildkin Muisek Vessel · {npc:14738} Otho Moji'ko · {spell:7367} Infected Bite · {npc:2925} Silvermane Howler
	-- plural, as words: Silvermane Stalkers = {npc:2926} Silvermane Stalker · Savage Owlbeasts = {npc:2929} Savage Owlbeast · Razorbeak Skylords = {npc:2659} Razorbeak Skylord
	["West of the island, the Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between {area:1917} and {area:351}. Slagtree's tools lie at the temple, the {item:9618} works on owlbeasts once they die, and the Skylords' Long Elegant Feathers count for {npc:14738}'s second message (ten).\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "",

	-- Step 44: Shaol'watha: Vilebranch trolls
	-- {area:1917} Shaol'watha
	["{area:1917}: Vilebranch trolls"] = "",
	-- {npc:14739} Mystic Yayo'jin · {area:1917} Shaol'watha · {area:351} Skulk Rock · {area:1884} Agol'watha
	-- plural, as words: Vilebranch Scalpers = {npc:4466} Vilebranch Scalper
	["Clear roughly half of {npc:14739}'s Vilebranch Scalpers and Soothsayers at {area:1917} along this temple loop before riding west to {area:351} (you finish the rest at {area:1884})."] = "",

	-- Step 45: Skulk Rock
	-- {item:8684} Hinterlands Honey Ripple · {area:351} Skulk Rock
	["The crates of {item:8684} lie around the abandoned Horde camp at {area:351}, among the oozes."] = "Les caisses de {item:8684} se trouvent autour du camp abandonné de la Horde à {area:351}, parmi les limons.",

	-- Step 46: Wildkin Muisek
	-- {area:1883} Valorwind Lake
	["Careful: Stealthed wolves and griffons roam the {area:1883} area."] = "Attention : des loups et des griffons camouflés rôdent dans les environs de {area:1883}.",

	-- Step 47: Agol'watha: finish Vilebranch trolls
	-- {area:1884} Agol'watha
	["{area:1884}: finish Vilebranch trolls"] = "",
	-- {area:351} Skulk Rock · {area:1884} Agol'watha · {area:355} Altar of Zul
	-- plural, as words: Vilebranch Scalpers = {npc:4466} Vilebranch Scalper
	["West past {area:351} to {area:1884}: finish the remaining Vilebranch Scalpers and Soothsayers along this northern temple loop without heading down near the {area:355} elites."] = "",

	-- Step 48: Silvermane Howlers
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	-- was: ["Silvermane Howlers"] = "Hurleurs Crins-d'argent"
	["Silvermane Howlers"] = "",
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	-- was: ["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "Au sud-ouest, les Hurleurs Crins-d'argent rôdent dans les collines à l'est des villages Witherbark."
	["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "",

	-- Step 49: OOX-09/HL
	["OOX-09/HL"] = "OOX-09/HL",
	-- {area:351} Skulk Rock · {area:307} The Overlook Cliffs · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	-- was: ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "Seulement avec la balise de détresse : le robot se trouve à la source de la rivière, à l'ouest de {area:351}. Escortez-le vers l'est jusqu'au rivage au-delà de {area:307} ; sa récompense vous attend auprès d'Oglethorpe, à {area:35}.\nAttention : deux embuscades surviennent pendant l'escorte : d'abord trois chouettards, puis trois trolls. Avant chacune, le robot s'arrête et annonce qu'il sent un danger. Des limons, des loups camouflés et une grande tortue le long du chemin peuvent se joindre aux combats, et ils réapparaissent même si vous les avez éliminés avant."
	["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with {npc:7406} in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "",

	-- Step 50: Gilveradin Sunchaser's camp
	-- {npc:6986} Dran Droffers · {zone:1454} Orgrimmar
	["for {npc:6986} in {zone:1454}, around level 50"] = "pour {npc:6986} à {zone:1454}, vers le niveau 50",

	-- Step 51: Highvale
	-- {area:350} Quel'Danil Lodge
	["Back west to {area:350}; rangers and marksmen stay near the lodge, scouts and outrunners on the slopes south of it."] = "Retournez à l'ouest jusqu'à {area:350} ; les Forestiers et Tireurs d'élite du Haut-val restent près du gîte, les Eclaireurs et Estafettes du Haut-val sur les pentes au sud.",

	-- Step 52: Jintha'Alor
	-- {area:354} Jintha'Alor · {npc:14757} Elder Torntusk
	["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of Tainted Blood sit on the lower terraces, and {npc:14757} is held at the top. The trolls inside are elite: stay with your group and keep to the paths."] = "Le Crâne du veneur Malkhor se trouve sur un tas sous les ruines Vilebranch, les Os du veneur Malkhor sur un tas au pied de {area:354}. Les Calices de sang corrompu sont posés sur les terrasses inférieures, et {npc:14757} est retenu au sommet. Les trolls à l'intérieur sont des élites : restez avec votre groupe et sur les chemins.",
	-- {npc:14757} Elder Torntusk · {area:354} Jintha'Alor
	["{npc:14757}, at the top of {area:354}"] = "{npc:14757}, au sommet de {area:354}",
	-- {area:355} Altar of Zul
	["His next request, going on to the {area:355}, is for a group."] = "Sa demande suivante, qui mène à {area:355}, est pour un groupe.",

	-- Step 54: Saltwater Snapjaws and Lard's lunch
	-- {npc:14731} Lard
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Saltwater Snapjaws and {npc:14731}'s lunch"] = "",
	-- {area:3317} Revantusk Village · {npc:14731} Lard · {npc:14748} Vilebranch Kidnapper
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Now at about 49, clear the Saltwater Snapjaws (49-50) along the shore north of {area:3317}, then swim out to the small island off the northern coast for {npc:14731}'s picnic basket (guarded by a level 49 {npc:14748})."] = "",
	-- {npc:14731} Lard
	["{npc:14731}, inside"] = "{npc:14731}, à l'intérieur",

	-- Step 55: Revantusk Village
	-- {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{npc:14736} se tient sur le toit de l'auberge, au-dessus de {npc:14731} : montez, la flèche ne distingue pas les niveaux.",

	-- Step 57: The Atal'ai Exile
	-- {area:353} Shadra'Alor
	["South-west again, the exile hides by the ruins of {area:353}."] = "De nouveau au sud-ouest, l'exilé se cache près des ruines de {area:353}.",
	-- {npc:1443} Fel'zerul · {area:75} Stonard
	["for {npc:1443} in {area:75}, on the 50-60 Eastern Kingdoms sweep"] = "",

	-- Step 58: Grim Message
	-- {item:15002} Nimboya's Pike
	["South of the lodge the Witherbark trolls hold their villages. Every one of them carries a skull: with twenty, use {item:15002} to make the Laden Pike, then plant it inside the village."] = "Au sud du gîte, les trolls Witherbark tiennent leurs villages. Chacun porte un crâne : avec vingt crânes, utilisez {item:15002} pour obtenir la Pique de Nimboya préparée, puis plantez-la dans le village.",
	-- {area:1885} Hiri'watha
	["inside {area:1885}: it can't be planted outside a village"] = "",

	-- Step 59: Venom Bottles
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1425} The Hinterlands
	["Pick up a {object:142702} from the tables in the western Witherbark village for {npc:2216} in {area:272} on your way out of the {zone:1425}."] = "",

	-- Step 60: Witch Doctor Ti'ik
	-- {quest:98203} Witch Doctor Ti'ik
	["South of Hiri'watha, {quest:98203} (49) holds a small cave west of the ruins; kill him for his head."] = "",

	-- Step 61: Aerie Peak
	-- {area:348} Aerie Peak
	["{area:348}, the Wildhammer town, is all the way west, and the message goes by the well in its centre. The town is full of Alliance guards."] = "",
	-- {area:348} Aerie Peak
	["{area:348} well"] = "Puits de {area:348}",

	-- Step 63: Fly to Tarren Mill
	-- {area:3317} Revantusk Village
	["{area:3317} flight master"] = "Maître de vol de {area:3317}",

	-- Step 64: Apothecary Lydon
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1458} Undercity · {object:3202} Grom'gol (no name in this language: may be words) · {item:9322} Undamaged Venom Sac
	["Hand the {object:142702} to {npc:2216} in {area:272}, then fly to {zone:1458} for the {object:3202} zeppelin. Leave his timed follow-up ({item:9322}) alone."] = "",

	-- Step 65: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "Prendre un vol pour {area:1497}",
	-- {area:272} Tarren Mill
	["{area:272} flight master"] = "Maître de vol de {area:272}",

	-- Step 67: Mirelle Tremayne
	-- {object:36070} War Quarter · {area:16723} Sunnyglade · {npc:5819} Mirelle Tremayne · {object:3202} Grom'gol (no name in this language: may be words)
	["In the {object:36070}: turn in the blacksmithing book from {area:16723} to {npc:5819} before taking the {object:3202} zeppelin."] = "",

	-- Step 68: Chemist Fuely
	-- {npc:10136} Chemist Fuely · {zone:1449} Un'Goro Crater · {zone:1448} Felwood · {npc:8390} Chemist Cuely · {zone:1447} Azshara · {zone:1458} Undercity
	["In the Apothecarium: {npc:10136} wants slime samples from {zone:1449} and {zone:1448}, and {npc:8390} beside him wants tide-pool samples from {zone:1447} — all gathered on the Kalimdor loop before your next {zone:1458} stop."] = "",
	-- {npc:10136} Chemist Fuely
	["{npc:10136}: ... and a Batch of Ooze (Un'Goro)"] = "",
	-- {npc:8390} Chemist Cuely · {quest:3568} Seeping Corruption · {zone:1447} Azshara
	["{npc:8390}: {quest:3568} ({zone:1447} tide pools)"] = "",

	-- Step 69: Zeppelin to Grom'gol
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Zeppelin to {object:3202}"] = "Zeppelin pour {object:3202}",

	-- Step 70: Grom'gol Base Camp
	-- {area:117} Grom'gol Base Camp · {npc:2497} Nimboya · {object:2076} Bubbling Cauldron
	["The zeppelin lands at {area:117}; {npc:2497} stands by the {object:2076}."] = "",

	-- Step 71: Speaking with Gan'zulah
	-- {object:2076} Bubbling Cauldron · {quest:586} Speaking with Gan'zulah · {npc:1059} Ana'thek the Cruel
	["the {object:2076}: {quest:586} ({npc:1059} 45)"] = "",

	-- Step 72: Zul'Mamwe
	["Zul'Mamwe"] = "Ruines de Zul'Mamwe",
	-- {npc:1059} Ana'thek the Cruel · {npc:1060} Mogh the Undying
	["Ride east to the Skullsplitter ruins east of the Venture Co. mine. {npc:1059} (45) walks the south-western ruins with two guards; pull the guards first. Watch for {npc:1060} (elite, 44) around 47.7,44.3."] = "",

	-- Step 73: Grom'gol Base Camp: Speaking with Gan'zulah
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Back west to {object:3202}."] = "Retournez à l'ouest jusqu'à {object:3202}.",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}"] = "le {object:2076}",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}: Yenniku's fate"] = "",
	-- {npc:2519} Kin'weelay · {area:35} Booty Bay
	["{npc:2519}: the basilisks bask beside the road south, on the ride to {area:35}"] = "{npc:2519} : les basilics se prélassent au bord de la route au sud, sur le chemin de {area:35}",

	-- Step 74: Ironjaw Basilisks
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ironjaw Basilisks"] = "Basilics gueule de fer",
	-- {area:35} Booty Bay
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ride south along the road towards {area:35}; the Ironjaw Basilisks bask on the rocks east of it in the middle of the jungle."] = "",

	-- Step 75: Booty Bay
	-- {area:35} Booty Bay · {npc:7406} Oglethorpe Obnoticus · {npc:2491} Whiskey Slim · {npc:2498} Crank Fizzlebub
	["Continue south into {area:35}. {npc:7406} has his workshop on the upper ring of the bay; {npc:2491} and {npc:2498} sit in the inn."] = "",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}, inside"] = "{npc:7406}, à l'intérieur",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}: OOX-09/HL"] = "",
	-- {zone:1446} Tanaris
	["\"Sea Wolf\" MacKinley, on the top floor: Stoley's shipment from {zone:1446}"] = "« Loup de mer » MacKinley, au dernier étage : la cargaison de Stoley venue de {zone:1446}",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, on the balcony of the same building"] = "{npc:2487}, sur le balcon du même bâtiment",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, in the inn"] = "{npc:2491}, dans l'auberge",

	-- Step 76: Booty Bay: carried errands
	-- {area:35} Booty Bay
	["{area:35}: carried errands"] = "",
	-- {npc:2498} Crank Fizzlebub · {quest:1118} Back to Booty Bay
	["{npc:2498}, inside the inn: {quest:1118}"] = "",

	-- Step 77: The Bloodsail ships
	["The Bloodsail ships"] = "Les navires de la Voile sanglante",
	-- {area:43} Wild Shore · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon
	["South of Booty Bay, three Bloodsail ships lie off the {area:43}: {npc:2550}, {npc:2548} and {npc:2546} each stand on a deck with their crews. Swim out and work from ship to ship."] = "Au sud de Baie-du-Butin, trois navires de la Voile sanglante mouillent au large du {area:43} : {npc:2550}, {npc:2548} et {npc:2546} se tiennent chacun sur un pont avec leur équipage. Nagez jusqu'à eux et passez d'un navire à l'autre.",

	-- Step 79: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone."] = "",

	-- Step 84: King Mukla
	-- {npc:1559} King Mukla · {area:297} Jaguero Isle · {npc:2634} Princess Poobah · {item:4103} Shackle Key
	["{npc:1559} (level 51, elite) sits on {area:297} a short walk south-east of {npc:2634}, with his gorillas around him: grouping up is advised. Clear the gorillas first, then pull him: he carries the {item:4103}."] = "",

	-- Step 85: Fly to Grom'gol
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Fly to {object:3202}"] = "",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "Maître de vol de {area:35}",

	-- Step 87: Back to Grom'gol
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Back to {object:3202}"] = "Retour à {object:3202}",

	-- Step 88: The Mind's Eye
	-- {npc:818} Mai'Zoth
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:818} (level 47 elite) needs a group of 2. Skip it if you are alone.\nCareful: Two elite caster guards, around level 45, stand with {npc:818} and join the fight together with him."] = "",

	-- Step 90: Saving Yenniku
	["while he is alive: the gem fills; don't kill him"] = "tant qu'il est en vie : la gemme se remplit ; ne le tuez pas",
	-- {item:3912} Soul Gem
	["Use the {item:3912} on Yenniku"] = "Utilisez {item:3912} sur Yenniku",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["East of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south."] = "À l'est de la route, les Sangliers cendrés et les Grunters fouillent les pentes près des Basilics Rougepierre. Restez à l'écart des Sangliers infernaux de niveau 52, plus au sud.",
	-- ["Fly to the {area:1497}"] = "Prendre un vol pour {area:1497}",
	-- ["Fly to {area:321}"] = "Prendre un vol pour {area:321}",
	-- ["Fly to {area:75}"] = "Prendre un vol pour {area:75}",
	-- ["Follow the roads east across the {area:47} to the troll village on the eastern coast."] = "Suivez les routes vers l'est à travers les {area:47} jusqu'au village troll sur la côte est.",
	-- ["From {area:1446}'s flight master."] = "Auprès du maître de vol de {area:1446}.",
	-- ["Grind to 48"] = "Montez au niveau 48",
	-- ["Hearth to {area:3317}"] = "Pierre de foyer vers {area:3317}",
	-- ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Les Golems de guerre lourds patrouillent dans le Chaudron sous {npc:8479} et lâchent l'huile ; les Élémentaires de magma et les Élémentaires flamboyants qui errent parmi eux lâchent les cœurs. Les Sous-chefs et les Esclavagistes Sombrefer mènent les esclaves sur les chemins ; un Esclavagiste peut lâcher la {item:11818} : gardez-la.\nLes Grandes araignées de lave parcourent les plateaux et les mares de lave au sud-ouest de la gorge.\n{area:1443} s'ouvre au nord du Chaudron. Des Incendosaures nagent dans ses mares de lave : attirez-les vers le bord. Les plans secrets se trouvent sur la corniche supérieure de la fosse.\nAttention : les Esclavagistes Sombrefer (niveau 45-46) appellent à l'aide les alliés à moins de 15 m quand ils sont attirés, lancent Filet jusqu'à 15 m et utilisent Pourfendre au corps à corps. Les plus gros Incendosaures et Araignées de lave sont niveau 49 : attirez-les un par un.",
	-- ["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of {spell:19478} sit on the lower terraces, and {npc:14757} is held at the top. Keep to the paths: the trolls inside are elite."] = "Le Crâne du veneur Malkhor repose sur un tas sous les ruines Vilebranch, ses os sur un tas au pied de {area:354}. Les Calices de {spell:19478} se trouvent sur les terrasses inférieures, et {npc:14757} est retenu au sommet. Restez sur les chemins : les trolls à l'intérieur sont des élites.",
	-- ["If you skipped {quest:7816} or the {area:354} group quests, grind here to level 49.02 to stay on the route's plan."] = "Si vous avez passé {quest:7816} ou les quêtes de groupe de {area:354}, tuez des monstres ici jusqu'au niveau 49.02 pour rester dans le plan de la route.",
	-- ["Level 49.02"] = "Niveau 49.02",
	-- ["No flight path to {area:75} yet: the arrow takes the quickest way there (by the {object:3202} flight and the road through {zone:1431} and {zone:1430}). Learn {area:75}'s flight path when you arrive."] = "Pas encore de trajet aérien vers {area:75} : la flèche prend le chemin le plus rapide (par le vol de {object:3202} et la route à travers {zone:1431} et le {zone:1430}). Apprenez le trajet aérien de {area:75} en arrivant.",
	-- ["North along the coast, {npc:14731}'s picnic basket is on the small island; a {npc:14748} guards it."] = "Au nord le long de la côte, le panier de pique-nique de {npc:14731} est sur la petite île ; un {npc:14748} le garde.",
	-- ["On the top floor"] = "Au dernier étage",
	-- ["On the way"] = "En chemin",
	-- ["On the way back east, the Vilebranch soothsayers hold the {area:355}, the troll temple south of the central hills. Qiaga and {npc:8636} (elite, 50) stand at its top: take the soothsayers on the lower steps."] = "En revenant vers l'est, les Devins Vilebranch tiennent {area:355}, le temple troll au sud des collines centrales. Qiaga la Gardienne et {npc:8636} (élite, 50) se tiennent au sommet : affrontez les devins sur les marches du bas.",
	-- ["Only if you are not level 48 yet."] = "Seulement si vous n'êtes pas encore niveau 48.",
	-- ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}."] = "Seulement avec la balise de détresse : le robot se trouve à la source de la rivière, à l'ouest de {area:351}. Escortez-le vers l'est jusqu'au rivage au-delà de {area:307} ; sa récompense vous attend auprès d'Oglethorpe Obnoticus à {area:35}.",
	-- ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "Seulement avec la balise de détresse : le robot se trouve à la source de la rivière, à l'ouest de {area:351}. Escortez-le vers l'est jusqu'au rivage au-delà de {area:307} ; sa récompense vous attend auprès d'Oglethorpe, à {area:35}.\nAttention : deux embuscades surviennent pendant l'escorte : d'abord trois chouettards, puis trois trolls. Avant chacune, le robot s'arrête et annonce qu'il sent un danger. Des limons, des loups camouflés et une grande tortue le long du chemin peuvent se joindre aux combats, et ils réapparaissent même si vous les avez éliminés avant.",
	-- ["Ride all the way west to the Wildhammer town of {area:348} and place the message by the well in its centre. The town is full of Alliance guards: get in, place it and get out."] = "Allez tout à l'ouest jusqu'à {area:348}, la ville des Wildhammer, et déposez le message près du puits en son centre. La ville est pleine de gardes de l'Alliance : entrez, déposez-le et repartez.",
	-- ["Ride back north through the canyon to {area:75}."] = "Remontez vers le nord par le canyon jusqu'à {area:75}.",
	-- ["Ride back north to the bloodmages."] = "Retournez au nord jusqu'aux mages de sang.",
	-- ["Ride north back to {area:75} and fly to the {area:1497}."] = "Retournez au nord jusqu'à {area:75} et prenez un vol pour {area:1497}.",
	-- ["Ride north-east from {area:272} into the {area:47} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "Allez vers le nord-est depuis {area:272} jusqu'aux {area:47}, puis vers l'est par la route ; {npc:7801} campe sur la colline au sud de {area:350}, chez les elfes.",
	-- ["Ride west out of {area:75} and south through the canyon into the {zone:1419}; the two bloodmages stand by the road just inside."] = "Sortez de {area:75} par l'ouest et descendez le canyon vers le sud jusqu'à {zone:1419} ; les deux mages de sang se tiennent au bord de la route, juste à l'entrée.",
	-- ["Saltwater Snapjaws"] = "Gueules d'acier des mers",
	-- ["Silvermane Howlers"] = "Hurleurs Crins-d'argent",
	-- ["South-west of the lake, the Vilebranch soothsayers hold the {area:355}, the troll temple south of the central hills. Qiaga and {npc:8636} (elite, 50) stand at its top: take the soothsayers on the lower steps.\nSouth-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "Au sud-ouest du lac, les devins Vilebranch tiennent l'{area:355}, le temple troll au sud des collines centrales. Qiaga et {npc:8636} (élite, 50) se tiennent au sommet : affrontez les devins sur les marches inférieures.\nAu sud-ouest, les Hurleurs Crins-d'argent parcourent les collines à l'est des villages Witherbark.",
	-- ["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "Au sud-ouest, les Hurleurs Crins-d'argent rôdent dans les collines à l'est des villages Witherbark.",
	-- ["The Highvale elves camp around {area:350}. Burn the report, the notes and the records in their camps. {npc:7780} is held inside the lodge: lead him out and fight off the ambush on the way."] = "Les elfes du Haut-val campent autour de {area:350}. Brûlez le Rapport du Haut-val, les Notes du Haut-val et les Registres du Haut-val dans leurs camps. {npc:7780} est retenu dans le gîte : faites-le sortir et repoussez l'embuscade en chemin.",
	-- ["The Highvale elves camp around {area:350}. Burn the report, the notes and the records in their camps. {npc:7780} is held inside the lodge: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "Les elfes de Highvale campent autour de {area:350}. Brûlez le rapport, les notes et les registres dans leurs camps. {npc:7780} est retenu dans le pavillon : faites-le sortir et repoussez l'embuscade en chemin.\nAttention : des groupes d'environ trois elfes attaquent l'escorte, généralement deux fois.",
	-- ["The Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. Use the {item:9618} on the owlbeasts you kill. The Skylords also drop Long Elegant Feathers: keep ten for {npc:14738}'s second message."] = "Les Traqueurs Crins-d'argent, les Chouettards sauvages et les Seigneurs du ciel Bec-rasoir se partagent les collines entre les temples et {area:351}. Utilisez {item:9618} sur les chouettards que vous tuez. Les Seigneurs du ciel Bec-rasoir laissent aussi tomber des Longues plumes élégantes : gardez-en dix pour le deuxième message d'{npc:14738} Moji'ko.",
	-- ["The Vilebranch temples"] = "Les temples Vilebranch",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it."] = "Les grosses tortues rampent sur les plages au nord du village, et les bouteilles de Porto Pupellyverbos de {npc:2491} jonchent ces mêmes plages, du village jusqu'à {area:307} : ramassez-les en chemin. Une Gueule d'acier des mers peut laisser tomber la Balise de détresse OOX-09/HL, rarement : gardez-la.",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it.\nCareful: the biggest Saltwater Snapjaws are 50: pull them one at a time."] = "Les grosses tortues rampent sur les plages au nord du village, et les bouteilles de Porto Pupellyverbos de {npc:2491} jonchent ces mêmes plages, du village jusqu'à {area:307} : ramassez-les en chemin. Une Gueule d'acier des mers peut laisser tomber la Balise de détresse OOX-09/HL, rarement : gardez-la.\nAttention : les plus grosses Gueules d'acier des mers sont niveau 50 : attirez-les une par une.",
	-- ["The bloodmages"] = "Les mages de sang",
	-- ["The central hills"] = "Les collines centrales",
	-- ["The eastern slopes"] = "Les pentes de l'est",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills."] = "Les cinq quêtes demandent les mêmes morceaux : récupérez-les tous en un seul passage. À l'ouest de la route, les vautours ({npc:5982}), les Raillecrocs affamées, les Aiguillonneurs scorpok et les basilics Oeil-de-mort se partagent les collines.",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers (50-51) use {spell:5416}; {npc:8301} adds Knockdown. Pull the Stingers one at a time."] = "Les cinq quêtes demandent les mêmes morceaux : ramassez-les tous en un seul passage. À l'ouest de la route, les vautours {npc:5982}, les Raillecrocs affamées, les Aiguillonneurs scorpok et les basilics Deatheye se partagent les collines.\nÀ l'est de la route, les sangliers Ashmane et les Grogneurs fouillent les pentes à côté des basilics Redstone. Restez à l'écart des Sangliers infernaux de niveau 52 plus au sud.\nAttention : les Aiguillonneurs scorpok (50-51) utilisent {spell:5416} ; {npc:8301} y ajoute Renversement. Attirez les Aiguillonneurs un par un.",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers use {spell:5416}; {npc:8301} adds Knockdown."] = "Les cinq quêtes demandent les mêmes morceaux : ramassez-les tous en un seul passage. À l'ouest de la route, les vautours {npc:5982}, les Raillecrocs affamées, les Aiguillonneurs scorpok et les basilics Deatheye se partagent les collines.\nÀ l'est de la route, les sangliers Ashmane et les Grogneurs fouillent les pentes à côté des basilics Redstone. Restez à l'écart des Sangliers infernaux de niveau 52 plus au sud.\nAttention : les Aiguillonneurs scorpok utilisent {spell:5416} ; {npc:8301} y ajoute Renversement.",
	-- ["The ghostly orc stands by the road where the swamp meets the canyon into the {zone:1419}. Listen to his story."] = "L'orc fantomatique se tient près de la route, là où le marais rejoint le canyon qui mène aux {zone:1419}. Écoutez son histoire.",
	-- ["The next guide starts here, at {area:3317}."] = "Le guide suivant commence ici, à {area:3317}.",
	-- ["The northern beasts"] = "Les bêtes du nord",
	-- ["Their follow-ups ask for the same parts again for a buff item and pay no experience: leave them."] = "Leurs quêtes suivantes redemandent les mêmes morceaux pour un objet d'amélioration et ne rapportent pas d'expérience : laissez-les.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Ce sont des monstres élites : il est conseillé de se grouper, cherchez des joueurs avec qui le faire. {npc:7977} est un élite de niveau 48 : la plupart des classes le tuent seules au niveau 50, mais vous aurez peut-être besoin d'aide. Passez-le si vous êtes seul : la route vous fait regagner cette expérience en tuant des monstres.",
	-- ["To {area:75}"] = "Vers {area:75}",
	-- ["Vilebranch soothsayers"] = "Devins Vilebranch",
	-- ["Vulture hills"] = "Collines des vautours",
	-- ["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples."] = "À l'ouest de l'île, les Scalpeurs Vilebranch tiennent les temples d'{area:1884} et de {area:1917}. Les outils du Forgeron Slagtree se trouvent dans l'un des temples.",
	-- ["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples.\nThe Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. Use the {item:9618} on the owlbeasts you kill. The Skylords also drop Long Elegant Feathers: keep ten for {npc:14738}'s second message.\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "À l'ouest de l'île, les scalpeurs Vilebranch tiennent les temples de {area:1884} et de {area:1917}. Les outils de Slagtree se trouvent près de l'un des temples.\nLes Traqueurs Crins-d'argent, les Chouettards sauvages et les Seigneurs du ciel Bec-rasoir se partagent les collines entre les temples et {area:351}. Utilisez le {item:9618} sur les chouettards que vous tuez. Les Seigneurs du ciel lâchent aussi des Longues plumes élégantes : gardez-en dix pour le second message de {npc:14738}.\nAttention : les Traqueurs Crins-d'argent sont de niveau 47-48 et restent camouflés hors combat. De près, ils utilisent {spell:7367}. Quand un {npc:2925} tombe à 50 % de vie ou moins, il appelle à l'aide tout ce qui se trouve à moins de 25 m.",
	-- ["for {npc:7623} in {area:75}, after the {zone:1419}"] = "pour {npc:7623} à {area:75}, après les {zone:1419}",
	-- ["grind on {npc:2505}"] = "tuez en boucle : {npc:2505}",
	-- ["grind on {npc:5982} at the northern hills, {zone:1419}"] = "tuez des {npc:5982} sur les collines du nord, {zone:1419}",
	-- ["{area:1440}: kill these as you meet them"] = "{area:1440} : tuez-les au passage",
	-- ["{area:1446} flight master"] = "Maître de vol de {area:1446}",
	-- ["{area:246}'s slavers and golems"] = "Esclavagistes et golems de {area:246}",
	-- ["{area:321} flight master"] = "Maître de vol de {area:321}",
	-- ["{area:355}: kill these as you meet them"] = "{area:355} : tuez-les au passage",
	-- ["{npc:14731}'s lunch"] = "Le repas de {npc:14731}",
	-- ["{npc:6741}: for {zone:1456}, around level 50"] = "{npc:6741} : pour {zone:1456}, vers le niveau 50",
	-- ["{npc:7643}'s The {npc:950} is a level 55 quest: leave it."] = "La quête {npc:950} de {npc:7643} est une quête de niveau 55 : laissez-la.",
	-- ["{npc:7825}, the {object:36126}"] = "{npc:7825}, {object:36126}",
	-- ["{zone:1425} first, then {area:75} and the {zone:1419}."] = "D'abord {zone:1425}, puis {area:75} et {zone:1419}.",
}
