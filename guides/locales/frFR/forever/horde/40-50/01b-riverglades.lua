-- French (frFR): the guide forever/horde/40-50/01b-riverglades (forever/horde/40-50/01b-riverglades.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16743} Rog'mar
	["About 70 quests in Forever's new zone, from the fort of {area:16743}."] = "Environ 70 quêtes dans la nouvelle zone de Forever, depuis le fort de {area:16743}.",

	-- Step 1: Fly to Kargath
	-- {area:340} Kargath
	["Fly to {area:340}"] = "Volez jusqu'à {area:340}",
	-- {zone:2548} Riverglades · {area:3} Badlands · {area:75} Stonard · {area:340} Kargath
	["The {zone:2548} lie south of the {area:3}. Fly from {area:75} to {area:340}: the way down into the zone starts there."] = "",
	-- {area:75} Stonard
	["{area:75} flight master"] = "Maître de vol de {area:75}",

	-- Step 2: Into the Riverglades
	-- {area:16591} Riverglades
	["Into the {area:16591}"] = "Vers {area:16591}",
	-- {area:16591} Riverglades · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {area:16743} Rog'mar
	["New in Forever: this guide follows what players did in the {area:16591}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nFrom {area:340}, ride south-east across the {area:3} to the zone's southern edge: the pass of {area:16685} leads down into the {area:16591}. {area:16743}, the Horde's fort, stands in the middle of the zone, east along the valley."] = "Nouveauté de Forever : ce guide suit ce que les joueurs ont fait dans {area:16591}. Si une étape est erronée, signalez-le sur le Discord ou le GitHub de Polestar en nommant l'étape.\nDepuis {area:340}, allez au sud-est à travers les {area:3} jusqu'au bord sud de la zone : le col de {area:16685} descend dans {area:16591}. {area:16743}, le fort de la Horde, se dresse au milieu de la zone, à l'est le long de la vallée.",

	-- Step 3: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Prendre un vol pour {area:484}",
	-- {zone:2548} Riverglades · {zone:1446} Tanaris · {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port · {area:484} Freewind Post · {zone:1441} Thousand Needles · {area:439} Shimmering Flats · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud
	["New in Forever: this guide follows what players did in the {zone:2548}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nThe {zone:2548} lie across the sea from {zone:1446}: a goblin boat sails from {area:977}, north-east of {area:976}, to {area:16727}. Fly to {area:484} in {zone:1441} and head south-east through the {area:439} to {area:976}. (If you already know {area:340} in the {area:3}, the way in through {area:16685} works too.)"] = "Nouveauté de Forever : ce guide suit ce que les joueurs ont fait dans les {zone:2548}. Si une étape est erronée, signalez-le sur le Discord ou le GitHub de Polestar en nommant l'étape.\nLes {zone:2548} se trouvent de l'autre côté de la mer depuis {zone:1446} : un bateau gobelin part de {area:977}, au nord-est de {area:976}, pour {area:16727}. Prenez un vol pour {area:484} dans {zone:1441} et allez au sud-est à travers {area:439} jusqu'à {area:976}. (Si vous connaissez déjà {area:340} dans les {area:3}, l'accès par {area:16685} fonctionne aussi.)",

	-- Step 4: Gadgetzan
	-- {area:976} Gadgetzan
	["Learn {area:976}'s flight path: it saves the ride next time."] = "Apprenez le trajet aérien de {area:976} : cela vous épargnera le trajet la prochaine fois.",

	-- Step 5: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "Bateau pour {area:16727}",
	-- {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port
	["{area:977} is on the coast north-east of {area:976}: wait on the pier for the goblin boat to {area:16727}."] = "{area:977} se trouve sur la côte au nord-est de {area:976} : attendez sur le quai le bateau gobelin pour {area:16727}.",

	-- Step 6: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark
	["New in Forever: if a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{npc:255897} keeps a stall at the west end of the docks. The port's other jobs are for later in this guide: this crate goes to the Horde's fort."] = "Nouveauté de Forever : si une étape est erronée, signalez-le sur le Discord ou le GitHub de Polestar en nommant l'étape.\n{npc:255897} tient un étal au bout ouest des quais. Les autres tâches du port viendront plus tard dans ce guide : cette caisse va au fort de la Horde.",
	-- {quest:95062} Frazzlespark's Crate · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95062}: for {npc:256418} in {area:16743}"] = "{quest:95062} : pour {npc:256418} à {area:16743}",

	-- Step 7: Sleebo Fizzlespout's workshop
	-- {npc:263367} Sleebo Fizzlespout
	["{npc:263367}'s workshop"] = "L'atelier de {npc:263367}",
	-- {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["West up the road from the port: {npc:263367} has his workshop on the hill. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "Remontez la route vers l'ouest depuis le port : {npc:263367} a son atelier sur la colline. Les évents de gaz sont dans le marais au sud-ouest, lors de votre première chasse pour {npc:258031}.",

	-- Step 8: Rog'mar
	-- {area:16743} Rog'mar · {npc:258031} Neza Bloodsnout · {npc:256657} Kreza Darkthorn · {npc:256418} Krom'rosh · {npc:255993} Grakna · {npc:256675} Innkeeper Toka · {npc:263190} Tan'jani
	["West to {area:16743}, the Horde's fort in the middle of the zone. {npc:258031} stands on its east side, {npc:256657} and {npc:256418} in the middle with {npc:255993}, the wind rider master; {npc:256675} and {npc:263190} on the west side."] = "À l'ouest jusqu'à {area:16743}, le fort de la Horde au milieu de la zone. {npc:258031} se tient du côté est, {npc:256657} et {npc:256418} au centre avec {npc:255993}, le maître des coursiers du vent ; {npc:256675} et {npc:263190} du côté ouest.",
	-- {npc:256418} Krom'rosh · {object:3202} Grom'gol (no name in this language: may be words)
	["{npc:256418}: Aggro'gosh's report from {object:3202}, if you carry it"] = "{npc:256418} : le rapport d'Aggro'gosh depuis Grom'gol, si vous l'avez",
	-- {npc:255993} Grakna
	["{npc:255993}, in the middle of the fort"] = "{npc:255993}, au milieu du fort",

	-- Step 9: Krom'rosh
	-- {npc:256418} Krom'rosh
	["Frazzlespark's crate from the port goes to {npc:256418}, in the middle of the fort."] = "La caisse de Frazzlespark venant du port va à {npc:256418}, au milieu du fort.",

	-- Step 10: Sleebo Fizzlespout's workshop
	-- {area:16727} Powderfuse Port · {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["East of Rog'mar, on the hill above the road to {area:16727}: {npc:263367} has his workshop there. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "À l'est de Rog'mar, sur la colline au-dessus de la route de {area:16727} : {npc:263367} y a son atelier. Les évents de gaz sont dans le marais au sud-ouest, lors de votre première chasse pour {npc:258031}.",

	-- Step 11: The plains and the marsh
	["The plains and the marsh"] = "Les plaines et le marais",
	-- {area:16729} Terral's Watch · {quest:96103} A Feast for Buzzards
	-- plural, as words: Low Plains Buzzards = {npc:263343} Low Plains Buzzard
	["South-east of Rog'mar the plains run down to {area:16729}. The Low Plains Buzzards circle everywhere; a picked carcass lies in the grass (its skull starts {quest:96103}), and the marsh vents are just past it."] = "Au sud-est de Rog'mar, les plaines descendent jusqu'à {area:16729}. Les Busards des basses plaines tournoient partout ; une carcasse dépecée gît dans l'herbe (son crâne lance {quest:96103}), et les évents du marais sont juste après.",

	-- Step 12: Sleebo Fizzlespout
	-- {npc:263367} Sleebo Fizzlespout
	["North-east to the workshop. {npc:263367}'s stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten."] = "Au nord-est jusqu'à l'atelier. Le test de résistance de {npc:263367} est un combat contre son G45-B4G à côté de l'atelier : rendez la quête une fois qu'il est vaincu.",
	["the stress test: beat G45-B4G beside the workshop"] = "le test de résistance : battez G45-B4G à côté de l'atelier",

	-- Step 13: Neza Bloodsnout
	-- {area:16743} Rog'mar
	["West back to {area:16743}'s east side."] = "Retournez vers l'ouest, jusqu'au côté est de {area:16743}.",

	-- Step 14: The vipers and the tallstriders
	["The vipers and the tallstriders"] = "Les vipères et les haut-trotteurs",
	-- {npc:257079} Cavalry Scout Alturin · {area:16729} Terral's Watch · {area:16725} Wheeler's Grange
	-- plural, as words: Glade Vipers = {npc:263307} Glade Viper · Roving Tallstriders = {npc:263348} Roving Tallstrider
	["The Glade Vipers hide in the long grass south-east of town; the Roving Tallstriders graze beside them. {npc:257079}, an Alliance elite (level 45), rides the road from {area:16729} to {area:16725} along the grass's south-west edge: keep clear of him."] = "Les Vipères des clairières se cachent dans les hautes herbes au sud-est de la ville ; les Haut-trotteurs en maraude broutent à côté. {npc:257079}, un élite de l'Alliance (niveau 45), parcourt la route de {area:16729} à {area:16725} le long de la lisière sud-ouest des herbes : tenez-vous à l'écart.",

	-- Step 16: King of the Wild Plains
	-- {npc:263315} Ombassa · {area:16743} Rog'mar
	["{npc:263315}, an elite lion (level 41), prowls the plains south of {area:16743}, where the lions are: grouping up is advised."] = "{npc:263315}, un lion élite (niveau 41), rôde dans les plaines au sud de {area:16743}, là où se trouvent les lions : il est conseillé de former un groupe.",

	-- Step 17: The lions
	["The lions"] = "Les lions",
	-- {area:16743} Rog'mar · {npc:263315} Ombassa · {npc:263380} Ghostmaw · {npc:257079} Cavalry Scout Alturin
	["The Wildplains lions roam the plains south-east of {area:16743}. Stay along this eastern loop away from {npc:263315} (41, elite) around 59.6,53.2, {npc:263380} along the river, and {npc:257079} to the north-west."] = "",

	-- Step 20: Neza Bloodsnout's elites
	-- {npc:258031} Neza Bloodsnout
	["{npc:258031}'s elites"] = "Les élites de {npc:258031}",

	-- Step 21: Snargl's Snout
	-- {npc:255906} Snargl · {area:16737} Bristle Hills
	["{npc:255906} is an elite gnoll (level 40) who roams the south-western camps of the {area:16737}: grouping up is advised."] = "{npc:255906} est un gnoll élite (niveau 40) qui erre dans les camps sud-ouest de {area:16737} : il est conseillé de grouper.",

	-- Step 23: Turner's Logging Camp
	-- {npc:263380} Ghostmaw
	-- plural, as words: Wood Bundles = {item:271629} Wood Bundle · Peasant Woodpiles = {object:645516} Peasant Woodpile · Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["South-west across the river to the Alliance lumber camp. The lumberjacks carry the axes. Loot Wood Bundles from the Peasant Woodpiles around the camp and use them to fletch Makeshift Stickin' Spears. {npc:263380}, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass."] = "Au sud-ouest, de l'autre côté de la rivière, jusqu'au camp de bûcherons de l'Alliance. Les bûcherons portent les haches. Ramassez des Tas de bois sur les Piles de bois de paysan autour du camp et utilisez-les pour fabriquer des Lances transperçantes de fortune. {npc:263380}, un élite (niveau 42), rôde le long de la rivière près du camp : s'il vient vers vous, reculez et laissez-le passer.",
	-- {item:271629} Wood Bundle
	-- plural, as words: Peasant Woodpiles = {object:645516} Peasant Woodpile
	["{item:271629}, from the Peasant Woodpiles"] = "{item:271629}, sur les Piles de bois de paysan",
	-- {item:271629} Wood Bundle
	-- plural, as words: Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["{item:271629}: fletch it into Makeshift Stickin' Spears"] = "{item:271629} : transformez-le en Lances transperçantes de fortune",

	-- Step 24: The Bristle Hills
	-- {area:16737} Bristle Hills
	["The {area:16737}"] = "{area:16737}",
	-- {area:16737} Bristle Hills · {npc:255906} Snargl
	["West into the {area:16737}: the Redridge gnolls camp along the slopes and carry the stolen ore. Work south-west through their camps.\nCareful: {npc:255906}, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him."] = "À l'ouest dans les {area:16737} : les gnolls des Carmines campent le long des pentes et portent le minerai volé. Progressez vers le sud-ouest à travers leurs camps.\nAttention : {npc:255906}, un gnoll élite (niveau 40), erre dans les camps du sud-ouest : attirez les gnolls loin de lui.",

	-- Step 26: Meadowsbrook
	-- {area:16735} Meadowsbrook · {area:16744} Southern Watch · {npc:263380} Ghostmaw
	["East to {area:16735}, the Alliance farm by the river: the farmhands work the fields and the feed satchels lie by the barns. {area:16744}, the Alliance outpost on the road, has guards: pass south of it.\nCareful: {npc:263380}, an elite (level 42), hunts along the river by the farm: keep an eye on the riverbank."] = "À l'est jusqu'à {area:16735}, la ferme de l'Alliance près de la rivière : les ouvriers agricoles travaillent aux champs et les sacoches de fourrage se trouvent près des granges. {area:16744}, l'avant-poste de l'Alliance sur la route, est gardé : passez au sud.\nAttention : {npc:263380}, un élite (niveau 42), chasse le long de la rivière près de la ferme : surveillez la berge.",

	-- Step 27: Rog'mar
	-- {area:16743} Rog'mar · {npc:263190} Tan'jani · {npc:256418} Krom'rosh · {npc:256655} Gorg · {npc:256657} Kreza Darkthorn · {npc:258031} Neza Bloodsnout
	["Back to {area:16743}, where your Hearthstone is set: {npc:263190} on the fort's west side first, then {npc:256418}, {npc:256655} by the cook fire, {npc:256657} and {npc:258031} on your way east through the fort."] = "Retournez à {area:16743}, où votre Pierre de foyer est liée : d'abord {npc:263190} du côté ouest du fort, puis {npc:256418}, {npc:256655} près du feu de cuisine, {npc:256657} et {npc:258031} en traversant le fort vers l'est.",
	-- {npc:263190} Tan'jani · {quest:95033} On the Other Side · {npc:8115} Witch Doctor Uzer'i · {area:1099} Camp Mojache · {zone:1444} Feralas
	-- was: ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190} : {quest:95033}, pour {npc:8115} au {area:1099} dans le guide de {zone:1444}"
	["{npc:263190}: {quest:95033} (min level 40), for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "",
	-- {npc:256655} Gorg
	["{npc:256655}, by the cook fire"] = "{npc:256655}, près du feu de cuisine",
	-- {quest:93976} The Goblin Trader · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{quest:93976}: for {npc:255897} in {area:16727}, keep it"] = "{quest:93976} : pour {npc:255897} à {area:16727}, gardez-la",

	-- Step 29: WANTED: Ghostmaw
	-- {npc:263380} Ghostmaw · {area:16743} Rog'mar
	["{npc:263380} is an elite (level 42) who hunts along the river south-west of {area:16743}, by the Farholde camp you go to next: grouping up is advised. The poster hangs in the middle of the fort."] = "{npc:263380} est un élite (niveau 42) qui chasse le long de la rivière au sud-ouest de {area:16743}, près du camp de Farholde où vous allez ensuite : il est conseillé de former un groupe. L'affiche est au milieu du fort.",
	-- {object:645164} WANTED! (no name in this language: may be words)
	["the {object:645164} poster"] = "l'affiche {object:645164}",

	-- Step 30: The training grounds
	["The training grounds"] = "Le terrain d'entraînement",
	-- {npc:256655} Gorg · {item:265066} Hearty Stew · {npc:263380} Ghostmaw
	-- plural, as words: Rog'mar Trainees = {npc:256749} Rog'mar Trainee
	["North of the fort the Rog'mar Trainees drill: use {npc:256655}'s {item:265066} on them.\nCareful: {npc:263380}, an elite (level 42), can come up from the river south of the fort: let him pass."] = "Au nord du fort, les Recrues de Rog'mar s'entraînent : utilisez le {item:265066} de {npc:256655} sur elles.\nAttention : {npc:263380}, un élite (niveau 42), peut remonter de la rivière au sud du fort : laissez-le passer.",

	-- Step 32: The river and the Farholde camp
	["The river and the Farholde camp"] = "La rivière et le camp de Farholde",
	-- {npc:263190} Tan'jani · {npc:257079} Cavalry Scout Alturin · {npc:263380} Ghostmaw
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["South-west of Rog'mar the river runs between the farms: impale the Freshwater Crocolisks with {npc:263190}'s spears. The Alliance trains its scouts and priests at a camp on the far bank. {npc:257079}, the Alliance elite, rides the road just east of the camp: pull the scouts and priests away from it.\nCareful: {npc:263380}, an elite (level 42), hunts along this river: if he comes your way, back off and let him pass."] = "Au sud-ouest de Rog'mar, la rivière coule entre les fermes : empalez les Crocilisques d'eau douce avec les lances de {npc:263190}. L'Alliance entraîne ses éclaireurs et ses prêtres dans un camp sur l'autre rive. {npc:257079}, l'élite de l'Alliance, patrouille sur la route juste à l'est du camp : attirez les éclaireurs et les prêtres loin d'elle.\nAttention : {npc:263380}, un élite (niveau 42), chasse le long de cette rivière : s'il vient vers vous, reculez et laissez-le passer.",
	-- {npc:263190} Tan'jani
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["{npc:263190}'s spears, on the Freshwater Crocolisks in the river"] = "les lances de {npc:263190}, sur les crocolisques d'eau douce de la rivière",

	-- Step 36: Tran'gul
	-- {npc:256710} Tran'gul · {npc:256418} Krom'rosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["{npc:256710} stands beside {npc:256418} in the middle of {area:16743}: now that the Farholde camp has had its lesson, he has work in {area:16723}."] = "{npc:256710} se tient à côté de {npc:256418} au milieu de {area:16743} : maintenant que le camp de Farholde a reçu sa leçon, il a du travail à {area:16723}.",

	-- Step 37: Fuzzle
	-- {area:16723} Sunnyglade · {npc:259158} Fuzzle
	["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, waits in a cage at the arrow."] = "",
	-- {quest:94961} Biting the Hand · {npc:259158} Fuzzle
	["{quest:94961}, {npc:259158} in his cage"] = "",

	-- Step 38: Sunnyglade
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade
	["The cultists fill the streets and fields; the Shadowmancers on the town's northern side carry the missives. The finger bones drop from all of them.\nCareful: {npc:256899}, an elite ogre (level 41), walks the western streets of {area:16723}, around 44-47,47-52. Pull the cultists out towards you and let him pass."] = "Les cultistes remplissent les rues et les champs ; les Ombremanciens du côté nord du village portent les missives. Les phalanges tombent sur tous.\nAttention : {npc:256899}, un ogre élite (niveau 41), arpente les rues ouest de {area:16723}, vers 44-47,47-52. Attirez les cultistes vers vous et laissez-le passer.",

	-- Step 39: Fuzzle
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["{npc:259158} wants out of {area:16723}: lead him west to his treasure at the edge of town and keep the cultists off him."] = "{npc:259158} veut quitter {area:16723} : escortez-le vers l'ouest jusqu'à son trésor à la lisière du village et protégez-le des cultistes.",
	-- {npc:259158} Fuzzle
	["{npc:259158} in his cage"] = "",
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["lead {npc:259158} out of {area:16723} to his treasure, west of the town"] = "menez {npc:259158} hors de {area:16723} jusqu'à son trésor, à l'ouest de la ville",

	-- Step 40: Tran'gul
	-- {area:16743} Rog'mar
	["East back to {area:16743}."] = "Retournez à l'est jusqu'à {area:16743}.",
	-- {quest:94727} Digging for Answers · {npc:260931} Clubtoe · {area:16723} Sunnyglade
	["{quest:94727}: for {npc:260931} in {area:16723}"] = "{quest:94727} : pour {npc:260931} à {area:16723}",

	-- Step 41: Clubtoe
	-- {area:16723} Sunnyglade · {npc:260931} Clubtoe · {npc:256710} Tran'gul
	["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits inside the cave under the town's eastern edge, a floor below the street. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "De nouveau vers l'ouest jusqu'à {area:16723} : {npc:260931}, un mineur du Crépuscule qui veut partir, attend dans la grotte sous le bord est de la ville, un étage sous la rue. Convainquez-le, puis rendez la quête de {npc:256710} ; l'un des ogres disparus se tient à quelques pas à l'ouest.",
	-- {npc:260931} Clubtoe
	["talk {npc:260931} round"] = "convainquez {npc:260931}",
	-- {npc:261208} Twilight Brute
	["{npc:261208}, a few steps west"] = "{npc:261208}, à quelques pas à l'ouest",

	-- Step 42: The ritual grounds
	["The ritual grounds"] = "Les terrains rituels",
	-- {area:16723} Sunnyglade · {npc:256899} Chogg'Zac
	["The ritualists and their empowered brutes gather at the ritual circles in the middle of {area:16723}: wreck five of the circles.\nCareful: {npc:256899}, the elite ogre (level 41), walks through here from the western streets: watch for him before each pull."] = "Les ritualistes et leurs brutes renforcées se rassemblent autour des cercles rituels au milieu de {area:16723} : détruisez cinq de ces cercles.\nAttention : {npc:256899}, l'ogre élite (niveau 41), passe par ici depuis les rues ouest : surveillez-le avant chaque attaque.",
	-- plural, as words: Twilight Ritual Circles = {npc:262006} Twilight Ritual Circle
	["destroy 5 Twilight Ritual Circles"] = "détruire 5 Cercles rituels du Crépuscule",

	-- Step 43: Armory of Sunnyglade
	-- {area:16723} Sunnyglade · {item:278868} Tremayne Family Blacksmithing Techniques · {npc:5819} Mirelle Tremayne · {zone:1458} Undercity
	["Just west of the ritual circles in {area:16723}'s forge: recover the {item:278868} for {npc:5819} in {zone:1458}."] = "",

	-- Step 45: Twilight No More!
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade · {npc:260931} Clubtoe · {quest:95420} Land of Giants · {npc:255829} Clugfist · {quest:94668} Bloodmaster's Ring · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised. {npc:260931} wants both his heads, and the rest of the zone's ogre story waits on them: {quest:95420}, {npc:255829}'s quests and the {quest:94668} in {area:16726}, then {npc:258570}'s camp in the west (about 21,000 XP in all). Skip him and the guide leaves those out."] = "",

	-- Step 46: Chogg'Zac
	["Clear the cultists around him first and come in with full health and mana."] = "",

	-- Step 47: Clubtoe
	-- {quest:95418} Spread the Word · {npc:256710} Tran'gul · {area:16743} Rog'mar
	["{quest:95418}: for {npc:256710} in {area:16743}"] = "{quest:95418} : pour {npc:256710} à {area:16743}",

	-- Step 48: Gelinda Coppergleam
	-- {area:16723} Sunnyglade · {npc:262399} Gelinda Coppergleam
	["South-west from {area:16723} into the Cinderscale dragonkin's hollow: {npc:262399}, a prospector who deals with both sides, camps by its mouth."] = "",

	-- Step 49: The Cinderscale hollow
	["The Cinderscale hollow"] = "Le creux Écaille-de-cendre",
	-- {item:271611} Cubic Draconia
	["The whelps nest all over the hollow; the warriors guard its back, by the {item:271611}. The warriors are level 41-42: pull them one at a time. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group."] = "Les dragonnets nichent dans tout le creux ; les guerriers en gardent le fond, près de la {item:271611}. Les guerriers sont de niveau 41-42 : attirez-les un par un. Scaldaron, un drake élite rare, peut aussi se trouver ici : laissez-le tranquille sauf si vous êtes en groupe.",

	-- Step 51: Tran'gul
	-- {area:16743} Rog'mar · {npc:260931} Clubtoe · {npc:256710} Tran'gul · {npc:255829} Clugfist
	["East back to {area:16743}: {npc:260931}'s word goes to {npc:256710}, and {npc:256710}'s to {npc:255829}, the ogres' chieftain."] = "Retournez à l'est jusqu'à {area:16743} : le message de {npc:260931} va à {npc:256710}, et celui de {npc:256710} à {npc:255829}, le chef des ogres.",
	-- {quest:95420} Land of Giants · {npc:255829} Clugfist · {area:16726} Bolder'ok
	["{quest:95420}: for {npc:255829} in {area:16726}"] = "{quest:95420} : pour {npc:255829} à {area:16726}",

	-- Step 52: WANTED: Scoutmaster Vargas
	-- {npc:260211} Scoutmaster Vargas · {npc:256728} Na'zok · {npc:258031} Neza Bloodsnout
	["{npc:260211} is an elite (level 42) at the Alliance scouts' camp in the hills south-east of {npc:256728}, where you go next: grouping up is advised. The poster hangs in the middle of the fort; {npc:258031} takes the eye, later in this guide."] = "{npc:260211} est un élite (niveau 42) au camp des éclaireurs de l'Alliance, dans les collines au sud-est de {npc:256728}, votre prochaine destination : un groupe est conseillé. L'affiche est accrochée au milieu du fort ; {npc:258031} récupère l'œil, plus loin dans ce guide.",
	["the Wanted poster"] = "",

	-- Step 53: Na'zok's camp
	-- {npc:256728} Na'zok
	["{npc:256728}'s camp"] = "Camp de {npc:256728}",
	-- {area:16743} Rog'mar · {npc:256728} Na'zok
	["North-east from {area:16743} up into the hills: {npc:256728} watches the Paletusk boars from his camp."] = "Au nord-est de {area:16743}, montez dans les collines : {npc:256728} surveille les sangliers brochepâles depuis son camp.",

	-- Step 54: Bolder'ok
	-- {area:16726} Bolder'ok · {npc:255829} Clugfist
	["North-west to {area:16726}, the ogres' town. {npc:255829}, its chieftain, sits on the hill. The ogres are friendly while you leave them alone."] = "Au nord-ouest jusqu'à {area:16726}, la ville des ogres. {npc:255829}, leur chef, est assis sur la colline. Les ogres restent amicaux tant que vous les laissez tranquilles.",

	-- Step 55: The Twilight ogres' camp
	["The Twilight ogres' camp"] = "Le camp des ogres du Crépuscule",
	-- {npc:256728} Na'zok · {npc:260973} Klunk · {item:269257} Skullbasher · {npc:260211} Scoutmaster Vargas
	-- plural, as words: Twilight Maulers = {npc:260968} Twilight Mauler · Farholde Ambushers = {npc:260023} Farholde Ambusher
	["The Twilight Maulers and Firecallers camp on the ridge east of {npc:256728}. {npc:260973}, who carries the {item:269257}, stands among them. Just south of the ogres, {npc:260211} (an Alliance elite, level 42) and his Farholde Ambushers hold the scouts' camp: keep north of it unless you came with a group for him."] = "Les Marteleurs du Crépuscule et les Invocateurs de feu campent sur la crête à l'est de {npc:256728}. {npc:260973}, qui porte {item:269257}, se tient parmi eux. Juste au sud des ogres, {npc:260211} (élite de l'Alliance, niveau 42) et ses Embusqués de Farholde tiennent le camp des éclaireurs : restez au nord à moins d'être venu en groupe pour lui.",
	-- {item:269257} Skullbasher · {npc:260973} Klunk
	["{item:269257}, from {npc:260973}"] = "{item:269257}, sur {npc:260973}",

	-- Step 57: The paletusks
	["The paletusks"] = "Les brochepâles",
	-- {npc:256728} Na'zok
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Mature Paletusks = {npc:255851} Mature Paletusk
	["South down the hills, round the west side of the Alliance scouts' camp: tap the Young Paletusks with {npc:256728}'s staff to send them home; the Mature Paletusks around the hills drop the boar meat."] = "Descendez les collines vers le sud en contournant par l'ouest le camp des éclaireurs de l'Alliance : touchez les Jeunes brochepâles avec le bâton de {npc:256728} pour les renvoyer chez eux ; les Brochepâles adultes autour des collines donnent la viande de sanglier.",
	-- {item:268521} Swineherd's Staff
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk
	["{item:268521}, on the Young Paletusks"] = "{item:268521}, sur les Jeunes brochepâles",
	-- {item:769} Chunk of Boar Meat
	-- plural, as words: Mature Paletusks = {npc:255851} Mature Paletusk
	["{item:769}, from the Mature Paletusks"] = "{item:769}, sur les Brochepâles adultes",

	-- Step 59: Jom-jom's Escape
	-- {npc:258048} Jom-jom · {npc:256728} Na'zok · {area:16726} Bolder'ok
	["{npc:258048} waits at the back of the cave by the Twilight ogres' camp north-east of {npc:256728}: go all the way in to find him, then take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "",
	-- {npc:258048} Jom-jom
	["{npc:258048}, in the cave"] = "{npc:258048}, dans la grotte",
	-- {npc:258048} Jom-jom · {area:16726} Bolder'ok
	["help {npc:258048} reach {area:16726}"] = "aidez {npc:258048} à rejoindre {area:16726}",

	-- Step 60: Bolder'ok
	-- {npc:255829} Clugfist · {npc:257062} Jezap Jinglesprocket · {quest:94668} Bloodmaster's Ring
	["Back to {npc:255829} on his hill. {npc:257062} runs the {quest:94668} just below it."] = "Retournez voir {npc:255829} sur sa colline. {npc:257062} gère {quest:94668} juste en contrebas.",

	-- Step 61: Clugfist
	-- {quest:95428} Clugfist's Decree · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95428}: for {npc:256418} in {area:16743}, later in this guide"] = "{quest:95428} : pour {npc:256418} à {area:16743}, plus loin dans ce guide",
	-- {quest:94669} Pay to Play
	["{quest:94669}: the Ring's bouts, one-on-one fights with elites (41-45); a deposit first"] = "{quest:94669} : les combats de l'Arène, en duel contre des élites (41-45) ; un dépôt d'abord",

	-- Step 62: The Bloodmaster's Ring: Buzzbeak
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Buzzbeak"] = "{quest:94670} : Buzzbeak",
	-- {npc:255829} Clugfist · {npc:258626} Mog'thar · {npc:257059} Chub'chob · {npc:257062} Jezap Jinglesprocket
	["Each bout is a fight in the ring below {npc:255829}'s hill against an elite: Buzzbeak (41), Kronk and Bonegnaw (42), {npc:258626} (43), Snufflesnout (44) and {npc:257059} (45). Come in rested, with full health and mana; if a bout goes wrong, {npc:257062} offers it again."] = "Chaque combat a lieu dans l'arène sous la colline de {npc:255829}, contre un élite : Buzzbeak (41), Kronk et Bonegnaw (42), {npc:258626} (43), Snufflesnout (44) et {npc:257059} (45). Arrivez reposé, vie et mana au maximum ; si un combat tourne mal, {npc:257062} vous le propose à nouveau.",
	-- {quest:94670} Bloodmaster's Ring
	["{quest:94670}: Buzzbeak"] = "{quest:94670} : Buzzbeak",
	["beat Buzzbeak"] = "battez Buzzbeak",

	-- Step 63: The Bloodmaster's Ring: Kronk and Bonegnaw
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Kronk and Bonegnaw"] = "{quest:94670} : Kronk et Bonegnaw",
	["Kronk"] = "Kronk",
	["Bonegnaw"] = "Bonegnaw",

	-- Step 64: The Bloodmaster's Ring: Mog'thar
	-- {quest:94962} Bloodmaster's Ring · {npc:258626} Mog'thar
	["The {quest:94962}: {npc:258626}"] = "{quest:94962} : {npc:258626}",
	-- {npc:258626} Mog'thar · {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:258626} is a level 43 elite, at or above your level here: a hard one-on-one fight in the ring, where nobody can help you. Take it only rested, with full health and mana; {npc:257058}'s and {npc:263440}'s errands and the last two bouts come after him."] = "",

	-- Step 65: Gobam and Hamur
	-- {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:257058} and {npc:263440}"] = "",
	-- {npc:258626} Mog'thar · {npc:257062} Jezap Jinglesprocket · {npc:257058} Gobam · {npc:263440} Hamur · {area:16727} Powderfuse Port · {item:265806} Riverweed · {area:16743} Rog'mar · {area:16726} Bolder'ok
	["With {npc:258626} beaten, {npc:257062} sends you to {npc:257058}, who keeps the Ring's beasts a few steps north-east of the ring; {npc:263440}, just south of the ring, wants good rock. {npc:257058}'s boar treat needs Sweetberries from the pirates' slopes north of {area:16727} and {item:265806} from the river between {area:16743} and {area:16726}: this guide gathers both and brings you back here after the port, for the Ring's last two bouts."] = "",

	-- Step 66: The rock piles
	["The rock piles"] = "",
	-- {area:16726} Bolder'ok · {npc:263440} Hamur
	["South-east from {area:16726} on the way down to the port: {npc:263440}'s rock piles lie in the hills just south of the town and on the slopes west of the Twilight ogres' camp."] = "",

	-- Step 67: Powderfuse Port
	-- {area:16727} Powderfuse Port · {npc:255897} Friz Frazzlespark · {npc:259962} Fimbo Greasemitz
	-- was: ["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks, {npc:259962} cooks by the inn, and {npc:259961} works the north pier."] = "Descendez des collines vers le sud-est jusqu'à {area:16727}, le port gobelin sur la côte. {npc:255897} tient un étal à l'extrémité ouest des quais, {npc:259962} cuisine près de l'auberge, et {npc:259961} travaille sur la jetée nord."
	["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks. {npc:259962} cooks by the inn."] = "",
	-- {object:628948} WANTED! (no name in this language: may be words) · {npc:260235} Trapclaw
	["The {object:628948} poster by the inn: {npc:260235}"] = "L'affiche {object:628948} près de l'auberge : {npc:260235}",

	-- Step 68: WANTED: Old Rot-Chum
	-- {npc:257001} Old Rot-Chum
	["{npc:257001} is an elite (level 42) on the south shore: grouping up is advised."] = "{npc:257001} est un élite (niveau 42) sur la rive sud : il est conseillé de former un groupe.",
	-- {object:628948} WANTED! (no name in this language: may be words)
	["The {object:628948} poster by the inn"] = "L'affiche {object:628948} près de l'auberge",

	-- Step 69: The north pier
	["The north pier"] = "",
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Find {npc:259961} on the north pier."] = "",

	-- Step 70: Wharfmaster Whizzbuzz
	-- {npc:259961} Wharfmaster Whizzbuzz · {item:277974} Twice Reordered Package
	["{npc:259961} on the north pier takes Lozgil's {item:277974}."] = "{npc:259961}, sur la jetée nord, prend le {item:277974} de Lozgil.",

	-- Step 71: The murlocs, south-west
	["The murlocs, south-west"] = "Les murlocs, au sud-ouest",
	-- {npc:257001} Old Rot-Chum · {quest:95260} Terrors From the Deep · {npc:260231} Argo Brinewhistle
	["South-west along the shore from the port: the saltwater murlocs camp along this northern stretch of the beach — stay along this loop clear of {npc:257001} (42, elite) patrolling south-east around 77,73. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "",

	-- Step 72: The sand crawlers, south-west
	["The sand crawlers, south-west"] = "",
	-- {npc:257001} Old Rot-Chum · {npc:257861} Admiral Lamora
	["Work the sand crawlers along this stretch of the south-west beach before heading back to port — clear of {npc:257001} to the south and {npc:257861} north of the docks."] = "",

	-- Step 74: Back through the port
	["Back through the port"] = "Retour par le port",
	-- {npc:259962} Fimbo Greasemitz
	["Back north along the shore: hand in the murlocs, the hide, and {npc:259962}'s Taste of the Sea on the docks on your way north."] = "",
	-- {quest:95261} It Takes Guts
	["{quest:95261}: the beasts' entrails come as you go; the mushrooms grow on the ridge west of the pirates"] = "{quest:95261} : les entrailles des bêtes viennent en chemin ; les champignons poussent sur la crête à l'ouest des pirates",

	-- Step 75: Beast Entrails as you go
	-- {item:268632} Beast Entrails
	["{item:268632} as you go"] = "{item:268632} en chemin",
	-- {zone:2548} Riverglades · {item:268632} Beast Entrails · {npc:260231} Argo Brinewhistle · {npc:257001} Old Rot-Chum · {npc:263380} Ghostmaw
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: work the Young Paletusks and Plains Prowlers along the ridge west of the pirates (72.4,39.9 to 73.0,41.0).\nCareful: {npc:257001} (elite, 42) wanders the south shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "",

	-- Step 76: Trapclaw
	-- {npc:260235} Trapclaw · {npc:259758} Gul'gash
	["East of the docks among the shore rocks: {npc:260235}, a big crab, scuttles along the outer rocks away from the town guards. {npc:259758}, a rare elite of level 49, roams the coast from the docks north to the pirates' camp: if you see him, keep well away."] = "",

	-- Step 77: The Eastsea pirates
	["The Eastsea pirates"] = "Les pirates de la mer de l'Est",
	-- {npc:259758} Gul'gash
	["North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. {npc:259758} walks the camp too: keep an eye out for him."] = "Au nord-est le long de la côte jusqu'au camp des pirates sur les falaises. Les boucaniers et les mousquetaires portent les marchandises de contrebande. {npc:259758} parcourt aussi le camp : surveillez-le.",

	-- Step 78: Powderfuse Port
	-- {npc:259961} Wharfmaster Whizzbuzz · {zone:1446} Tanaris · {area:16727} Powderfuse Port
	["Back to the port, from the north pier west through the docks. Leave {npc:259961}'s level 44-45 pirate follow-ups for when the {zone:1446} boat brings you back to {area:16727} later."] = "",
	-- {quest:95293} Smuggler's Special · {npc:260390} Captain Bentcoin
	["{quest:95293}: for {npc:260390} at the pirates' camp"] = "{quest:95293} : pour {npc:260390} au camp des pirates",

	-- Step 80: Sweetberries
	["Sweetberries"] = "",
	-- {npc:257058} Gobam · {item:265808} Sweetberry
	["North along the coast toward the pirates' camp: {npc:257058}'s {item:265808} bushes grow on the slopes west of the camp."] = "",

	-- Step 81: Captain Bentcoin
	-- {npc:260390} Captain Bentcoin · {npc:260391} Captain Haynes · {npc:259758} Gul'gash
	-- was: ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Vers l'est le long des falaises jusqu'au bout du camp des pirates : {npc:260390} attend au bord de l'eau, {npc:260391} à côté de lui."
	["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 82: Rotflesh Mushrooms
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom
	["Rotflesh Mushrooms"] = "Champignons cadavériques",
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom · Mature Paletusks = {npc:255851} Mature Paletusk
	-- was: ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "À l'ouest du navire nord, montez sur la crête : les Champignons cadavériques poussent parmi les rochers, près du camp des ogres du Crépuscule. Les Brochepâles adultes de la crête donnent aussi des entrailles."
	["West from the pirates' camp, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "",

	-- Step 83: Finish the Beast Entrails
	-- {item:268632} Beast Entrails
	["Finish the {item:268632}"] = "Terminez les {item:268632}",
	-- {item:268632} Beast Entrails · {npc:259758} Gul'gash
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Work the Young Paletusks and Plains Prowlers on this ridge south-east of the mushroom camp to finish {item:268632} safely away from the port bruisers and {npc:259758}."] = "",

	-- Step 84: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark · {area:35} Booty Bay · {area:977} Steamwheedle Port · {npc:260231} Argo Brinewhistle
	["Down to the port: {npc:255897} has two errands for {area:35} and {area:977}, and {npc:260231} wants the sea monster off the southern shallows."] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95295} I Know a Guy · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95295}, for {npc:3945} in {area:35} in the next guide"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95296} Shipping and Handling · {npc:260405} Wharfmaster Steamfizzle · {area:977} Steamwheedle Port
	-- was: ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897} : {quest:95296}, pour {npc:260405} à {area:977}, dans le guide {zone:1444} & {zone:1446}"
	["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the next guide"] = "",
	-- {quest:95267} The Monster Surfaces · {npc:260244} Monstrous Threshadon
	["{quest:95267}: summon the {npc:260244} (level 42) in the western shallows south-west of the port"] = "",

	-- Step 85: The Monster Surfaces
	-- {npc:260244} Monstrous Threshadon · {npc:257001} Old Rot-Chum
	["The {npc:260244} (level 42) surfaces in the western shallows south-west of the port, well clear of {npc:257001} along the eastern shore."] = "",
	-- {item:268633} Sea Monster's Head
	["{item:268633}, where the Threshadon surfaces when you call him"] = "{item:268633}, là où le Threshadon fait surface quand vous l'appelez",

	-- Step 87: The river: Riverweed
	-- {item:265806} Riverweed
	["The river: {item:265806}"] = "",
	-- {area:16726} Bolder'ok · {npc:257058} Gobam · {item:265806} Riverweed · {area:16743} Rog'mar
	["From the port, ride north-west to the river and follow it upstream towards {area:16726}: {npc:257058}'s {item:265806} grows along its banks between {area:16743} and {area:16726}."] = "",

	-- Step 89: Gobam
	-- {area:16726} Bolder'ok · {npc:263440} Hamur · {npc:257058} Gobam · {npc:257062} Jezap Jinglesprocket
	["North up the river to {area:16726}: {npc:263440} just south of the ring, {npc:257058} north-east of it, then {npc:257062}."] = "",

	-- Step 90: The Bloodmaster's Ring: Snufflesnout
	-- {quest:94965} Bloodmaster's Ring
	["The {quest:94965}: Snufflesnout"] = "",
	["Snufflesnout (44) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "",
	["Snufflesnout (44)"] = "Renifle-groin (44)",

	-- Step 91: The Bloodmaster's Ring: Chub'chob
	-- {quest:94965} Bloodmaster's Ring · {npc:257059} Chub'chob
	["The {quest:94965}: {npc:257059}"] = "",
	-- {npc:257059} Chub'chob
	["{npc:257059} (45) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "",
	-- {npc:255829} Clugfist
	["{npc:255829}, on the hill"] = "{npc:255829}, sur la colline",

	-- Step 92: Rog'mar
	-- {area:16743} Rog'mar · {area:16726} Bolder'ok · {npc:256418} Krom'rosh · {npc:255829} Clugfist · {npc:258570} Da'grosh
	-- was: ["Back to {area:16743} from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "Retournez du port à {area:16743}, où votre Pierre de foyer est liée. {npc:256418}, au milieu du fort : le message de {npc:255829} l'incite à chercher {npc:258570}, son guerrier parti à l'ouest."
	["Back to {area:16743}: from {area:16726} south-west down the river, or from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "",
	-- {quest:94744} The Wayward Warrior · {npc:258570} Da'grosh · {area:16723} Sunnyglade
	["{quest:94744}: for {npc:258570}, west of {area:16723}"] = "{quest:94744} : pour {npc:258570}, à l'ouest de {area:16723}",

	-- Step 94: Fly to Kargath
	-- {npc:258570} Da'grosh · {npc:256899} Chogg'Zac · {zone:2548} Riverglades · {area:16743} Rog'mar · {npc:255993} Grakna · {area:340} Kargath · {area:3} Badlands
	["The rest of this guide is {npc:258570}'s camp in the west, which waits on {npc:256899}: without him the {zone:2548} end here. Back to {area:16743} from the port, where your Hearthstone is set: {npc:255993}, the wind rider master in the middle of the fort, flies to {area:340} in the {area:3}, where the next guide starts."] = "",

	-- Step 95: Da'grosh
	-- {area:16743} Rog'mar · {area:16723} Sunnyglade · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {npc:256418} Krom'rosh
	["West from {area:16743} through {area:16723} and on up the valley towards {area:16685}: {npc:258570}, {npc:256418}'s wayward warrior, keeps a camp in the hills below the Twilight cult's fortress."] = "Allez vers l'ouest depuis {area:16743}, traversez {area:16723} et remontez la vallée vers {area:16685} : {npc:258570}, le guerrier égaré de {npc:256418}, a un camp dans les collines sous la forteresse du culte du Crépuscule.",

	-- Step 96: Crag'rog
	-- {npc:260993} Crag'rog · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:260993}, a {area:16726} ogre, hides in the cave west of {npc:258570}'s camp."] = "{npc:260993}, un ogre de {area:16726}, se cache dans la grotte à l'ouest du camp de {npc:258570}.",

	-- Step 97: The Twilight camps
	["The Twilight camps"] = "Les camps du Crépuscule",
	-- {npc:256881} Overlord Kilgar · {npc:256891} Executioner Morg · {npc:258032} Twilight Forgemaster · {item:265821} Twilight Key · {npc:257450} Rog'mar Scout
	-- plural, as words: Twilight Champions = {npc:256799} Twilight Champion · Twilight Enforcers = {npc:256800} Twilight Enforcer
	["Work the northern Twilight camp below the mine, well north of {npc:256881} and {npc:256891} (elites, 46) in the fortress and the {npc:258032} (46, rare) to the south. Twilight Champions drop the {item:265821} that frees a captive {npc:257450}. Watch for patrolling Twilight Enforcers (elites, 45)."] = "",
	-- plural, as words: Rog'mar Scouts = {npc:257450} Rog'mar Scout
	["free five captive Rog'mar Scouts"] = "libérer cinq Éclaireurs Rog'mar captifs",

	-- Step 98: The ogre mine
	["The ogre mine"] = "La mine des ogres",
	-- plural, as words: Twilight Enforcers = {npc:256800} Twilight Enforcer
	-- was: ["North of the camps the cult works ogre miners in a mine: talk five of them into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "Au nord des camps, le culte fait travailler des mineurs ogres dans une mine : convainquez-en cinq de se soulever contre leurs maîtres.\nAttention : des Massacreurs du Crépuscule (élites, niveau 45) passent devant l'entrée de la mine en traversant les camps. Attendez qu'un d'eux soit passé avant d'entrer."
	["North of the camps the cult works ogre miners in a mine, and five of them can be talked into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "",
	-- plural, as words: Ogre Miners = {npc:260995} Ogre Miner
	["recruit five Ogre Miners"] = "recruter cinq Mineurs ogres",

	-- Step 101: Bring Me His Head
	-- {npc:256881} Overlord Kilgar
	["{npc:256881} is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised."] = "{npc:256881} est un élite (niveau 46) dans la forteresse au fond de la vallée, entouré des Massacreurs : un groupe est conseillé.",

	-- Step 102: Twilight's Shroud
	-- {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["The next guide flies from {area:340} in the {area:3}: up through {area:16685}, the pass at the valley's north-west end, just north of {npc:258570}'s camp. Coming from {area:16743}, ride west through {area:16723} and keep north of the Twilight camps below the pass."] = "",

	-- Step 103: Kargath
	-- {area:3} Badlands · {area:340} Kargath · {npc:1068} Gorn · {npc:2944} Boss Tho'grun
	-- was: ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "Traversez les {area:3} jusqu'à {area:340}, la forteresse de la Horde bâtie dans les falaises à l'ouest de la zone : son Maître de vol se tient au pied de la forteresse."
	["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress, and {npc:1068} inside wants {npc:2944} in the south-western {area:3}."] = "",

	-- Step 104: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["East along the road to {npc:2921}: his Greater Rock Elementals (42-44) wait in the same south-western hills as {npc:2944}."] = "",

	-- Step 105: Boss Tho'grun
	-- {npc:2944} Boss Tho'grun · {area:3} Badlands · {area:342} Camp Boff · {npc:269756} Malevolent Mirage
	["{npc:2944} (41-42) does not stay in one spot: he walks a long loop across the southern {area:3} with his guards, from {area:342} in the west along the south to about 61,69, north to about 49,49 and back west. Follow his loop until you meet him; watch for {npc:269756} (level 42 elite), Anathemus (45, rare) and Zaricotl (55-56, rare) roaming the southern {area:3}."] = "",
	-- {item:4640} Sign of the Earth · {npc:2944} Boss Tho'grun
	["{item:4640}, from {npc:2944}"] = "",

	-- Step 106: Greater Rock Elementals
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Greater Rock Elementals"] = "Elémentaires de roche supérieurs",
	-- {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Just west of {npc:2944}, Greater Rock Elementals (42-44) roam the western slopes."] = "",
	-- {item:4628} Bracers of Rock Binding
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["{item:4628}, from Greater Rock Elementals"] = "",

	-- Step 108: Kargath: Broken Alliances
	-- {area:340} Kargath · {npc:1068} Gorn · {item:4640} Sign of the Earth · {object:3202} Grom'gol (no name in this language: may be words)
	["Back to {area:340}: {npc:1068} takes the {item:4640}, then the next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "Traversez les {area:3} jusqu'à {area:340}, la forteresse de la Horde bâtie dans les falaises à l'ouest de la zone : son Maître de vol se tient au pied de la forteresse.",
	-- ["Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers."] = "Revenez vers le nord le long du rivage : rendez les murlocs et la peau sur les quais en allant vers les rampants.",
	-- ["Back to the port, from the north pier west through the docks."] = "Retournez au port, depuis la jetée nord vers l'ouest à travers les quais.",
	-- ["Back to the port."] = "Retournez au port.",
	-- ["Back to {area:16743} from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "Retournez du port à {area:16743}, où votre Pierre de foyer est liée. {npc:256418}, au milieu du fort : le message de {npc:255829} l'incite à chercher {npc:258570}, son guerrier parti à l'ouest.",
	-- ["Careful: {npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised under 43. Clear the cultists around him first and come in with full health and mana: recorded players of 42-43 killed him alone. {npc:255829}'s quests in {area:16726} wait on this one: skip him and {quest:95420}, the {area:16726} quests and {npc:258570}'s camp in the west go with him (about 21,000 XP); the guide then leaves them out."] = "Attention : {npc:256899}, l'ogre à deux têtes à la lisière ouest de {area:16723}, est un élite (niveau 41) : un groupe est conseillé sous le niveau 43. Éliminez d'abord les cultistes autour de lui et engagez avec toute votre vie et votre mana : des joueurs de niveau 42-43 l'ont tué seuls. Les quêtes de {npc:255829} à {area:16726} en dépendent : si vous le passez, {quest:95420}, les quêtes de {area:16726} et le camp de {npc:258570} à l'ouest sautent aussi (environ 21 000 PX) ; le guide les omet alors.",
	-- ["Down to the port."] = "Descendez au port.",
	-- ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Vers l'est le long des falaises jusqu'au bout du camp des pirates : {npc:260390} attend au bord de l'eau, {npc:260391} à côté de lui.",
	-- ["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: the shore crawlers on this coast and the boars on the ridge west of the pirates.\nCareful: {npc:257001} (elite, 42) wanders the shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "La plupart des bêtes de {zone:2548} lâchent des {item:268632} pour {npc:260231} : les rampants du rivage sur cette côte et les sangliers sur la crête à l'ouest des pirates.\nAttention : {npc:257001} (élite, 42) erre sur le rivage et {npc:263380} (élite, 42) dans la rivière : éloignez vos bêtes d'eux.",
	-- ["North along the beach from the docks: the crawlers drop the meat for {npc:259962}, and their entrails count for {npc:260231}. {npc:260235}, a big crab, scuttles along the rocks east of the docks. {npc:259758}, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away."] = "Remontez la plage vers le nord depuis les quais : les rampants lâchent la viande pour {npc:259962}, et leurs entrailles comptent pour {npc:260231}. {npc:260235}, un gros crabe, se déplace sur les rochers à l'est des quais. {npc:259758}, un rare élite de niveau 49, parcourt cette côte des quais jusqu'au camp des pirates : si vous le voyez, restez bien à l'écart.",
	-- ["North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs.\nCareful: the Eastsea Raiders are level 44-45, a level or two over you here: pull them one at a time from the edge of the slopes and keep clear of the camp behind them."] = "Longez la côte vers le nord depuis le port : les écumeurs et bombardiers des mers de l'Est se sont retranchés sur les pentes à l'ouest du camp des boucaniers, parmi leurs barils de poudre. Méfiez-vous de {npc:259758} sur ces falaises.\nAttention : les Ecumeurs des mers de l'Est sont de niveau 44-45, un ou deux niveaux au-dessus de vous ici : attirez-les un par un depuis le bord des pentes et tenez-vous à l'écart du camp derrière eux.",
	-- ["North of the camps the cult works ogre miners in a mine: talk five of them into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "Au nord des camps, le culte fait travailler des mineurs ogres dans une mine : convainquez-en cinq de se soulever contre leurs maîtres.\nAttention : des Massacreurs du Crépuscule (élites, niveau 45) passent devant l'entrée de la mine en traversant les camps. Attendez qu'un d'eux soit passé avant d'entrer.",
	-- ["Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north; {quest:95124} stands by the middle one, with her loot chest beside her. Keep an eye out for {npc:259758} on the way.\nCareful: {quest:95124} is level 45, a level or two over you here: clear the deck around her first and come in with full health."] = "Retournez encore une fois aux falaises des pirates. Posez les charges de Whizzbuzz sur les trois navires amarrés sous le camp, du sud au nord ; {quest:95124} se tient près de celui du milieu, avec son coffre à butin à côté d'elle. Méfiez-vous de {npc:259758} en chemin.\nAttention : {quest:95124} est de niveau 45, un ou deux niveaux au-dessus de vous ici : nettoyez le pont autour d'elle d'abord et arrivez avec toute votre vie.",
	-- ["Plant a {item:268505} on the middle ship"] = "Posez une {item:268505} sur le navire du milieu",
	-- ["Plant a {item:268505} on the northern ship"] = "Posez une {item:268505} sur le navire du nord",
	-- ["Plant a {item:268505} on the southern ship"] = "Posez une {item:268505} sur le navire du sud",
	-- ["South-east back towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. {npc:259758} wanders down to this beach too."] = "Retournez vers le port au sud-est : les rampants du rivage sur la plage au nord des quais sont le moyen le plus rapide d'obtenir les entrailles. {npc:259758} descend aussi jusqu'à cette plage.",
	-- ["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks, {npc:259962} cooks by the inn, and {npc:259961} works the north pier."] = "Descendez des collines vers le sud-est jusqu'à {area:16727}, le port gobelin sur la côte. {npc:255897} tient un étal à l'extrémité ouest des quais, {npc:259962} cuisine près de l'auberge, et {npc:259961} travaille sur la jetée nord.",
	-- ["South-east out of the hills: {npc:262399}, a prospector who deals with both sides, has camped by the Cinderscale dragonkin's hollow."] = "Au sud-est en sortant des collines : {npc:262399}, une prospectrice qui traite avec les deux camps, s'est installée près du creux des dragonkin Écaille-de-cendre.",
	-- ["South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "Au sud-ouest le long du rivage depuis le port : les murlocs d'eau salée campent sur les plages. En chemin, une peau peinte est tendue à côté du sentier : elle lance {quest:95260} pour {npc:260231} sur les quais.",
	-- ["The Wildplains lions roam the plains just south of {area:16743}.\nCareful: {npc:263315}, an elite lion (level 41), prowls the same plains around 59.6,53.2: keep an eye out for him and pull the lions away from where he walks."] = "Les lions des Plaines sauvages errent dans les plaines juste au sud de {area:16743}.\nAttention : {npc:263315}, un lion élite (niveau 41), rôde dans ces mêmes plaines vers 59.6,53.2 : surveillez-le et attirez les lions loin de son chemin.",
	-- ["The crawlers and {npc:260235}"] = "Les rampants et {npc:260235}",
	-- ["The cult's camps fill the valley south and west of {npc:258570}. Free the captive Rog'mar Scouts as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. {npc:258023}'s Alliance camp sits at the valley's south end, and its Farholde Lookouts (level 46) attack the Horde: stay north of it."] = "Les camps du culte remplissent la vallée au sud et à l'ouest de {npc:258570}. Libérez les Éclaireurs Rog'mar captifs au fur et à mesure. Des Massacreurs du Crépuscule (élites, niveau 45) patrouillent entre les camps : observez leur trajet avant chaque attaque. {npc:256881} et {npc:256891} (élites, 46) tiennent la forteresse au fond de la vallée : attirez les cultistes loin d'eux. Le camp de l'Alliance de {npc:258023} se trouve à l'extrémité sud de la vallée, et ses Guetteurs de Farholde (niveau 46) attaquent la Horde : restez au nord.",
	-- ["The next guide flies from {area:340} in the {area:3}: north out of {npc:258570}'s valley and up through {area:16685}, the way through to the {area:3}."] = "Le guide suivant part en vol de {area:340}, dans les {area:3} : sortez par le nord de la vallée de {npc:258570} et montez par {area:16685}, le passage vers les {area:3}.",
	-- ["The pirates' second wave"] = "La deuxième vague des pirates",
	-- ["The pirates' ships"] = "Les navires des pirates",
	-- ["The {npc:260244} comes up when you call him: right-click the thing floating in the water at the arrow, in the shallows south-west of the port, and he surfaces there. {npc:257001}, an elite, walks the shore close by: give him room."] = "{npc:260244} remonte quand vous l'appelez : faites un clic droit sur la chose qui flotte dans l'eau à la flèche, dans les hauts-fonds au sud-ouest du port, et il fait surface là. {npc:257001}, un élite, marche sur le rivage tout près : gardez vos distances.",
	-- ["The {npc:260244} prowls the shallows south-west of the port, below the murlocs' beaches. {npc:257001}, an elite, walks the shore close by: give him room."] = "Le {npc:260244} rôde dans les hauts-fonds au sud-ouest du port, sous les plages des murlocs. {npc:257001}, un élite, arpente le rivage tout près : gardez vos distances.",
	-- ["The {quest:94964}: Snufflesnout and {npc:257059}"] = "Le {quest:94964} : Renifle-groin et {npc:257059}",
	-- ["The {zone:2548} lie south of the {area:3}. Ride east from the {area:657} to {area:75} and fly to {area:340}: the way down into the zone starts there."] = "Les {zone:2548} se trouvent au sud des {area:3}. Allez à l'est depuis {area:657} jusqu'à {area:75} et prenez un vol pour {area:340} : le chemin qui descend dans la zone commence là.",
	-- ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "À l'ouest du navire nord, montez sur la crête : les Champignons cadavériques poussent parmi les rochers, près du camp des ogres du Crépuscule. Les Brochepâles adultes de la crête donnent aussi des entrailles.",
	-- ["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, hides in the middle of the town."] = "À l'ouest de Rog'mar, le culte du Crépuscule tient le village fermier de {area:16723}. {npc:259158}, un kobold qui veut s'en sortir, se cache au milieu du village.",
	-- ["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits at the town's eastern edge. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "Retournez à l'ouest jusqu'à {area:16723} : {npc:260931}, un mineur du Crépuscule qui veut s'en sortir, attend à la lisière est du village. Convainquez-le, puis rendez la quête de {npc:256710} ; l'un des ogres disparus se tient à quelques pas à l'ouest.",
	-- ["on board, at the arrow"] = "à bord, à la flèche",
	-- ["the middle ship"] = "le navire du milieu",
	-- ["the northern ship"] = "le navire nord",
	-- ["the {object:707249} poster"] = "l'affiche {object:707249}",
	-- ["{item:268505}, the southern ship"] = "{item:268505}, le navire sud",
	-- ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897} : {quest:95296}, pour {npc:260405} à {area:977}, dans le guide {zone:1444} & {zone:1446}",
	-- ["{npc:257062} offers the last two once Gobam's errands are done (players' recordings), which this guide leaves out. They are level 44 and 45: leave them for later if {npc:258626} was a close fight."] = "{npc:257062} propose les deux derniers une fois les courses de Gobam terminées (d'après des enregistrements de joueurs), que ce guide laisse de côté. Ils sont de niveau 44 et 45 : gardez-les pour plus tard si le combat contre {npc:258626} a été serré.",
	-- ["{npc:258048} waits by the Twilight ogres' camp north-east of {npc:256728}: take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "{npc:258048} attend près du camp des ogres du Crépuscule, au nord-est de {npc:256728} : ramenez-le chez lui à {area:16726} en le protégeant des cultistes. S'il meurt, reprenez la quête auprès de lui.",
	-- ["{npc:263190}'s spears, on the Freshwater Crocolisks"] = "Les lances de {npc:263190}, sur les Crocilisques d'eau douce",
	-- ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190} : {quest:95033}, pour {npc:8115} au {area:1099} dans le guide de {zone:1444}",
	-- ["{quest:95267}: a big beast in the shallows south-west of the port, near {npc:257001}, the elite"] = "{quest:95267} : une grosse bête dans les hauts-fonds au sud-ouest du port, près de {npc:257001}, l'élite",
}
