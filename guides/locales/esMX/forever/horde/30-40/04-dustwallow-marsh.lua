-- Spanish (Latin America) (esMX): the guide forever/horde/30-40/04-dustwallow-marsh (forever/horde/30-40/04-dustwallow-marsh.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Ratchet
	-- {area:392} Ratchet · {area:35} Booty Bay · {item:3713} Soothing Spices · {quest:1361} Regthar Deathgate · {area:287} Hillsbrad · {area:976} Gadgetzan · {area:439} Shimmering Flats
	["You arrive in {area:392} on the boat from {area:35}. Buy three {item:3713} from a vendor here if you do not already carry them, then fly west to the Crossroads for {quest:1361} (if you took his errand in {area:287}) and south to {area:976} for the southern {area:439}."] = "",
	-- {item:3713} Soothing Spices
	["{item:3713}, for \"Swamp Eye\" Jarl"] = "{item:3713}, para \"Ojolodo\" Jarl",

	-- Step 2: Fly to the Crossroads
	["Fly to the Crossroads"] = "Vuela al Cruce",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Maestro de vuelo de {area:392}",

	-- Step 3: Regthar Deathgate
	-- {quest:1361} Regthar Deathgate
	["{quest:1361} camps just west of the Crossroads along the road."] = "",
	-- {quest:1361} Regthar Deathgate · {npc:5395} Felgur Twocuts · {zone:1443} Desolace
	["{quest:1361}: for {npc:5395} in {zone:1443}, later in this guide"] = "",

	-- Step 4: Regthar Deathgate: The Kolkar of Desolace
	-- {quest:1361} Regthar Deathgate
	["{quest:1361}: catch-up if 1361 was handed in before this guide"] = "",

	-- Step 5: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Vuela a {area:976}",
	-- {area:976} Gadgetzan · {area:439} Shimmering Flats · {npc:4452} Kravel Koalbeard · {zone:1445} Dustwallow Marsh
	["Fly south to {area:976} to finish the southern {area:439} and {npc:4452}'s parts at level before {zone:1445}."] = "",

	-- Step 6: The southern flats
	["The southern flats"] = "Las salinas del sur",
	-- {area:976} Gadgetzan · {area:439} Shimmering Flats · {npc:5935} Ironeye the Invincible
	-- plural, as words: Saltstone Crystalhides = {npc:4151} Saltstone Crystalhide
	["Head north out of {area:976} onto the southern end of the {area:439}: Saltstone Crystalhides (32-33) and Gazers (34-35) roam here. Stay clear of {npc:5935} (37, rare) further south-east."] = "",

	-- Step 7: The Rustmaul Dig Site
	-- {item:5877} Cracked Silithid Carapace · {npc:4132} Silithid Ravager
	["West of the basilisks, the silithid swarm the dig site: Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (36-37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "",

	-- Step 8: Parts of the Swarm
	-- {npc:3428} Korran
	["Keep killing silithid along the southern edge of the dig site for the heart, talons and carapaces (handed to {npc:3428} at the Crossroads on the exit leg)."] = "",

	-- Step 9: Moktar Krin
	-- {npc:4483} Moktar Krin
	["North from the dig to {npc:4483}'s camp on the western edge of the flats."] = "Al norte desde la excavación hasta el campamento de {npc:4483}, en el borde occidental de las salinas.",

	-- Step 10: Mirage Raceway
	-- {area:2240} Mirage Raceway · {npc:4629} Trackmaster Zherin · {npc:4452} Kravel Koalbeard
	["East to {area:2240} for {npc:4629} and {npc:4452}."] = "",
	-- {npc:4454} Fizzle Brassbolts · {npc:4452} Kravel Koalbeard
	["{npc:4454}, right beside {npc:4452}"] = "",
	-- {npc:4452} Kravel Koalbeard · {quest:1115} The Rumormonger · {area:35} Booty Bay
	["{npc:4452}: {quest:1115}, for Krazek in {area:35} next guide"] = "",

	-- Step 11: Mirage Raceway: Delivery to the Gnomes
	-- {npc:4452} Kravel Koalbeard
	["{npc:4452}: catch-up if 1112 was handed in before this guide"] = "",

	-- Step 12: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "Vuela a {area:378}",
	-- {area:976} Gadgetzan · {area:378} Camp Taurajo · {zone:1445} Dustwallow Marsh
	["Head south to {area:976} and fly to {area:378} for {zone:1445}."] = "",

	-- Step 14: Shady Rest Inn
	-- {area:378} Camp Taurajo · {area:403} Shady Rest Inn
	["Head east from {area:378} along the road into the marsh. The burned-out {area:403} stands beside it just past the border; the shield, the badge and the hoofprints are in and beside the ruin."] = "Ve al este desde {area:378} por el camino hacia el pantano. {area:403}, calcinada, está a un lado justo después de la frontera; el escudo, la insignia y las huellas de pezuña están dentro y junto a la ruina.",

	-- Step 16: Brackenwall Village
	["Take the road north at the fork to the ogre village of Brackenwall."] = "Toma el camino al norte en la bifurcación hasta el poblado ogro de Poblado Murohelecho.",
	-- {npc:4503} Mudcrush Durtfeet
	["{npc:4503}, at the south edge of the village where the road comes in"] = "{npc:4503}, en el borde sur del poblado, donde entra el camino",

	-- Step 17: Mirefin murlocs
	["Mirefin murlocs"] = "Múrlocs Ancalodo",
	-- {area:502} Witch Hill · {npc:14230} Burgle Eye
	-- plural, as words: Mirefin Puddlejumpers = {npc:4358} Mirefin Puddlejumper · Mirefin Warriors = {npc:4360} Mirefin Warrior
	["Head north-east past {area:502} to the southern coast (56.2,20.8 to 57.0,21.2): work the Mirefin Puddlejumpers (35-36) along the southern shore, clear of the higher Mirefin Warriors (37-38) and {npc:14230} further north."] = "",

	-- Step 18: Swamp Eye Jarl
	["Swamp Eye Jarl"] = "Swamp Eye Jarl",
	-- {area:497} Swamplight Manor · {area:502} Witch Hill
	["Jarl lives in the {area:497} south-east of {area:502}."] = "Jarl vive en {area:497}, al sureste de {area:502}.",
	-- {object:20985} Loose Dirt
	["{object:20985}, beside the manor"] = "{object:20985}, junto a la mansión",
	-- {quest:1218} Soothing Spices · {zone:1454} Orgrimmar
	["{quest:1218}, if you did not buy them in {zone:1454}"] = "{quest:1218}, si no las compraste en {zone:1454}",

	-- Step 19: Brackenwall Village: Darkfang spiders
	-- {area:496} Brackenwall Village
	["{area:496}: Darkfang spiders"] = "",
	-- plural, as words: Darkfang Spiders = {npc:4413} Darkfang Spider · Darkfang Venomspitters = {npc:4414} Darkfang Venomspitter
	["Head west across the marsh to the northern woods (42.7,13.9 to 42.9,14.2): work the Darkfang Spiders (35-36) here clear of the higher Darkfang Venomspitters and Creepers."] = "",
	-- plural, as words: Giant Darkfang Spiders = {npc:4415} Giant Darkfang Spider
	["Every Darkfang spider drops them: Lurkers, Spiders, Venomspitters and the Giant Darkfang Spiders"] = "Todas las arañas Colmillo Oscuro las sueltan: Acechadoras, Arañas, Escupeveneno y las Arañas Colmiumbrío gigantes",

	-- Step 20: Brackenwall Village: Theramore Infiltrators
	-- {area:496} Brackenwall Village
	-- plural, as words: Theramore Infiltrators = {npc:4834} Theramore Infiltrator
	["{area:496}: Theramore Infiltrators"] = "",
	-- {area:497} Swamplight Manor
	-- plural, as words: Theramore Infiltrators = {npc:4834} Theramore Infiltrator
	["Just west of {area:497} (42.1,26.0 to 44.0,27.3), kill the stealthed Theramore Infiltrators (35-36) hiding among the trees clear of the higher spiders."] = "",

	-- Step 21: Brackenwall Village
	-- {npc:4503} Mudcrush Durtfeet
	["{npc:4503}, at the south edge of the village"] = "",
	-- {npc:4791} Nazeer Bloodpike · {item:5882} Captain's Documents
	["{npc:4791}: {item:5882} at the outer east Theramore dock pilings"] = "",

	-- Step 22: Darkmist Spiders
	-- plural, as words: Darkmist Spiders = {npc:4376} Darkmist Spider
	["Darkmist Spiders"] = "",
	-- {npc:4380} Darkmist Widow
	-- plural, as words: Darkmist Spiders = {npc:4376} Darkmist Spider
	["Just north-west of Brackenwall, work the Darkmist Spiders (35-36) on the outer south-east slope outside the cavern, staying strictly on the southern slope away from {npc:4380} (40, rare) and the deeper Silkspinners (37-39)."] = "",

	-- Step 23: Questioning Reethe
	-- {npc:4983} Ogron · {area:2302} Quagmire · {npc:5045} Private Hallan
	-- plural, as words: Theramore Skirmishers = {npc:5044} Theramore Skirmisher
	["On the way east, {npc:4983} waits in the {area:2302} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out: {npc:5045} and Theramore Skirmishers (36) join it."] = "De camino al este, {npc:4983} espera en {area:2302}, al este del poblado. Síguelo hasta Reethe y mantenlo con vida durante la pelea que se desata: se unen {npc:5045} y Escaramuzadores de Theramonte (36).",

	-- Step 24: Swamp Eye Jarl
	-- {area:497} Swamplight Manor
	["On east to the {area:497}."] = "Sigue al este hasta {area:497}.",
	-- {object:20985} Loose Dirt · {npc:4791} Nazeer Bloodpike
	["{object:20985}, now that {npc:4791} has read the report"] = "{object:20985}, ahora que {npc:4791} leyó el informe",
	-- {item:3853} Moonsteel Broadsword · {skill:164} Blacksmithing
	["only if you carry a {item:3853} ({skill:164} or the Auction House)"] = "solo si llevas una {item:3853} ({skill:164} o la casa de subastas)",

	-- Step 25: The Theramore Docks
	-- {area:513} Theramore Isle · {object:20925} Captain's Footlocker
	-- plural, as words: Coral Sharks = {npc:5434} Coral Shark · Young Murk Threshers = {npc:4388} Young Murk Thresher
	["Swim well south-east around {area:513} and come in from open water on the outer east side of the dock pilings (71.8,51.2); stay off the piers because Theramore's guards are level 53-57 and a death here is a long run back from the spirit healer. Keep clear of the deep-water Coral Sharks (46-47, elite) further east, grab the {object:20925} off the sea floor and swim straight back out east, watching for Young Murk Threshers (39-41)."] = "",
	["Underwater, outer east dock pilings"] = "",

	-- Step 26: Brackenwall Village
	-- {npc:4791} Nazeer Bloodpike · {npc:4926} Krog
	["Head back west to Brackenwall with the head and documents: {npc:4791} and {npc:4926} wait in the village."] = "",
	-- {npc:2519} Kin'weelay · {object:3202} Grom'gol (no name in this language: may be words) · {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows
	["For {npc:2519} at {object:3202}, in the {zone:1434} & {zone:1435} guide"] = "Para {npc:2519} en Grom'gol, en la guía de {zone:1434} y {zone:1435}",
	-- {npc:4926} Krog · {quest:1276} The Black Shield · {npc:4943} Mosarn · {zone:1456} Thunder Bluff
	["{npc:4926}: {quest:1276}, for {npc:4943} in {zone:1456} on the exit leg"] = "",

	-- Step 27: Stinky Ignatz
	["Stinky Ignatz"] = "Stinky Ignatz",
	-- {area:502} Witch Hill · {area:497} Swamplight Manor · {npc:3446} Mebok Mizzyrix · {area:392} Ratchet
	["Head east from Brackenwall to the foot of {area:502} north-west of {area:497}: Stinky Ignatz offers his escort from level 36. Escort him while he gathers Bogbean Leaves south of the hill; {npc:3446} in {area:392} takes it on the exit leg."] = "",

	-- Step 28: Fly to Shadowprey Village
	-- {area:2408} Shadowprey Village
	["Fly to {area:2408}"] = "Vuela a {area:2408}",
	-- {area:496} Brackenwall Village
	["{area:496} flight master"] = "Maestro de vuelo de {area:496}",

	-- Step 29: Ethel Rethor
	-- {area:598} Sar'theris Strand · {npc:11863} Azore Aldamort · {area:2405} Ethel Rethor · {zone:1435} Swamp of Sorrows
	["On the way south from {area:598} toward Shadowprey, dip inland to {npc:11863}'s tower at {area:2405} to deliver Magtoor's message from the {zone:1435}."] = "",
	-- {npc:11863} Azore Aldamort · {item:15803} Book of the Ancients · {npc:12369} Lord Kragaru
	["{npc:11863}'s {item:15803} ({npc:12369} 38) is skipped here so the route stays on-level without grinding."] = "",

	-- Step 30: Shadowprey Village
	-- {npc:12340} Drulzegar Skraghook
	["{npc:12340} stands in the village. Bind your Hearthstone at the inn: it brings you back here at the end of the visit."] = "",
	-- {npc:12340} Drulzegar Skraghook
	["{npc:12340}: the Slitherblade of Sar'theris Strand"] = "",
	-- {npc:11624} Taiga Wisemane · {item:14547} Hand of Iruxos · {npc:11876} Demon Spirit
	["{npc:11624}'s {item:14547} ({npc:11876} 37) is skipped here so the route stays on-level without grinding."] = "",

	-- Step 31: Aka'rai
	-- {npc:268705} Aka'rai · {area:2408} Shadowprey Village · {area:603} Sargeron
	-- was: ["{npc:268705} stands by the path out of {area:2408}, on your way east: her Hatefury satyrs are at {area:603}, past {area:599} later on this visit."] = "{npc:268705} está junto al sendero que sale de {area:2408}, de camino al este: sus sátiros Odio Feroz están en {area:603}, pasando {area:599}, más adelante en esta visita."
	["{npc:268705} stands by the path out of {area:2408}, on your way east: her Hatefury satyrs are at {area:603} on the northern loop."] = "",

	-- Step 32: Melizza Brimbuzzle
	-- {area:607} Valley of Spears · {npc:12277} Melizza Brimbuzzle
	-- was: ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} está retenida en el campamento Maraudine del extremo oeste del valle; libérala y escóltala fuera del valle por el este.\nCuidado: seis centauros atacan durante la escolta, y no puedes limpiarlos antes: solo aparecen durante la escolta y vienen vinculados. En las grabaciones de los jugadores, 14 de las 30 personas que la aceptaron fallaron al menos una vez. Lleva a un amigo, o sáltala si vas solo. Limpiar antes los centauros normales del camino ayuda."
	["North-east into the {area:607}. {npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "",

	-- Step 33: Hornizz Brimbuzzle
	-- {npc:6019} Hornizz Brimbuzzle · {area:596} Kodo Graveyard
	["{npc:6019} waits at the goblin camp on the west side of the {area:596}."] = "{npc:6019} espera en el campamento goblin del lado oeste de {area:596}.",
	-- {npc:6019} Hornizz Brimbuzzle
	-- plural, as words: Magrami Spectres = {npc:11560} Magrami Spectre
	["{npc:6019}'s Ghost-o-plasm Round Up (Magrami Spectres 38-39 near level 45 Necrokhans) is skipped here to stay on-level without grinding."] = "",

	-- Step 34: Felgur Twocuts: The Kolkar of Desolace
	-- {npc:5395} Felgur Twocuts · {quest:1362} The Kolkar of Desolace · {quest:1365} Khan Dez'hepah
	["{npc:5395}: {quest:1362} (hand in before taking {quest:1365})"] = "",

	-- Step 35: Nataka Longhorn: Family Tree
	-- {npc:11259} Nataka Longhorn · {area:597} Ghost Walker Post · {npc:10537} Cliffwatcher Longhorn · {quest:5361} Family Tree
	["{npc:11259} stands up on the rise at {area:597}: hand her {npc:10537}'s {quest:5361} if you took it at 32+."] = "",
	-- {npc:11259} Nataka Longhorn · {quest:5361} Family Tree · {area:484} Freewind Post
	["{npc:11259}: {quest:5361} from {area:484}"] = "",

	-- Step 36: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {npc:11259} Nataka Longhorn · {npc:5395} Felgur Twocuts · {npc:5412} Gurda Wildmane
	["East along the road to {area:597}. {npc:11259} stands up on the rise; {npc:5395} and {npc:5412} stand side by side in the post."] = "",
	-- {npc:11259} Nataka Longhorn · {quest:5386} Catch of the Day
	["{npc:11259}: {quest:5386}, picked up on the Shadowprey stop"] = "",
	-- {npc:5395} Felgur Twocuts · {quest:1365} Khan Dez'hepah · {area:609} Kolkar Village
	["{npc:5395}: {quest:1365} at {area:609}, next"] = "",
	-- {npc:5412} Gurda Wildmane
	["{npc:5412}: totems drop from the Magram centaurs on the southern loop"] = "",

	-- Step 37: Scrabblescrew's Camp
	-- {area:597} Ghost Walker Post · {npc:11596} Smeed Scrabblescrew · {quest:5561} Kodo Roundup · {area:596} Kodo Graveyard
	["Just south-east of {area:597} along the road: {npc:11596}'s {quest:5561} pairs cleanly with the {area:596} stop on the southern loop."] = "",

	-- Step 38: Ghost Walker Post: The Corrupter
	-- {npc:4498} Maurin Bonesplitter · {zone:1443} Desolace · {area:598} Sar'theris Strand
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["If you did not take {npc:4498}'s next Corrupter quest on the earlier {zone:1443} visit, pick it up now for the Slitherblade Oracles along {area:598}."] = "",
	-- {npc:4498} Maurin Bonesplitter · {item:6442} Oracle Crystal
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["{npc:4498}: {item:6442} from Slitherblade Oracles"] = "",

	-- Step 39: Kormek's Hut
	-- {area:2407} Kormek's Hut · {npc:11438} Bibbly F'utzbuckle · {object:176751} Kodo Bones · {area:596} Kodo Graveyard
	["North-east up the road to {area:2407}: {npc:11438} stands outside the hut. His ten {object:176751} lie in the {area:596}, picked up on the way back on the southern loop."] = "",

	-- Step 40: Sargeron
	-- {area:2407} Kormek's Hut · {area:603} Sargeron
	-- was: ["East from the fortress to {area:603}, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind."] = "Al este de la fortaleza hasta {area:603}, las ruinas de los sátiros Odio Feroz en el noreste (32-33, muy por debajo de ti ahora): dos de cada tipo."
	["North-east from {area:2407} to {area:603}, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind."] = "",

	-- Step 41: Khan Dez'hepah
	-- {area:609} Kolkar Village · {quest:1365} Khan Dez'hepah
	-- plural, as words: Kolkar Battle Lords = {npc:4636} Kolkar Battle Lord
	["South to {area:609}. {quest:1365} (35) walks among the tents on the east side with Kolkar Battle Lords (32-33): clear around him, then pull him alone."] = "",

	-- Step 42: Sar'theris Strand
	-- {area:598} Sar'theris Strand
	-- plural, as words: Slitherblade Myrmidons = {npc:4714} Slitherblade Myrmidon · Deepstrider Searchers = {npc:4687} Deepstrider Searcher
	["West to the coast at {area:598}: kill the Slitherblade Myrmidons, Naga and Sorceresses (34-36) along the beach (inland from the Deepstrider Searchers along the water)."] = "",

	-- Step 43: Sar'theris Strand: Oracle Crystal
	-- {item:6442} Oracle Crystal · {npc:4498} Maurin Bonesplitter
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["Slitherblade Oracles (34-35) around the northern cove drop the {item:6442} for {npc:4498}."] = "",
	-- {item:6442} Oracle Crystal
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["{item:6442}, from Slitherblade Oracles"] = "",

	-- Step 44: Shadowprey Village
	-- {npc:268705} Aka'rai · {npc:12340} Drulzegar Skraghook · {npc:11317} Jinar'Zillen · {item:13546} Bloodbelly Fish · {npc:11259} Nataka Longhorn
	["South down the coast to Shadowprey: {npc:268705} first on the path into the village; {npc:12340} takes the naga; {npc:11317} on the piers gives you two {item:13546} for {npc:11259} (either buy them from him or trade shellfish from the traps off the pier)."] = "",
	-- {npc:11317} Jinar'Zillen
	["{npc:11317}, on the Shadowprey pier"] = "",

	-- Step 45: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {npc:11259} Nataka Longhorn · {npc:5395} Felgur Twocuts · {area:596} Kodo Graveyard
	["East along the road to {area:597} to hand in {npc:11259} and {npc:5395}'s quests before looping south to the {area:596}."] = "",
	-- {npc:5395} Felgur Twocuts · {quest:1366} Centaur Bounty
	["{npc:5395}: {quest:1366}, from the Magram centaurs next"] = "",

	-- Step 47: Ghost Walker Post: The Corrupter
	-- {item:6442} Oracle Crystal · {npc:4498} Maurin Bonesplitter · {npc:5641} Takata Steelblade
	["If you already handed the {item:6442} to {npc:4498}, take his follow-up for {npc:5641} beside him."] = "",

	-- Step 48: Kodo Graveyard: Bone Collector
	-- {area:596} Kodo Graveyard · {object:176751} Kodo Bones
	["South-west to the {area:596}: pick up ten {object:176751} from the skeletons (leave the glowing Kodo Skulls alone)."] = "",
	-- {object:176751} Kodo Bones
	["{object:176751} on the ground"] = "",

	-- Step 49: Kodo Graveyard: Kodo Roundup
	-- {npc:4702} Ancient Kodo · {npc:11596} Smeed Scrabblescrew · {item:13892} Kodo Kombobulator · {npc:11521} Kodo Apparition
	-- plural, as words: Carrion Horrors = {npc:4695} Carrion Horror
	["Tame an Aged, Dying or {npc:4702} along the graveyard's northern edge (away from the level 35-37 Carrion Horrors further south) with {npc:11596}'s {item:13892} and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "",
	-- {npc:4702} Ancient Kodo
	["on an Aged, Dying or {npc:4702} at the graveyard's northern edge; don't kill it"] = "",
	-- {npc:11596} Smeed Scrabblescrew
	["the tamed kodo, at {npc:11596}'s camp: talk to it, five times"] = "el kodo domado, en el campamento de {npc:11596}: habla con él, cinco veces",

	-- Step 51: Kormek's Hut
	-- {npc:11438} Bibbly F'utzbuckle · {area:2407} Kormek's Hut
	["Short walk north-east to {npc:11438} at {area:2407}."] = "",

	-- Step 52: Bodyguard for Hire
	-- {npc:11625} Cork Gizelton · {zone:1443} Desolace · {quest:5821} Bodyguard for Hire · {area:2407} Kormek's Hut · {area:609} Kolkar Village · {area:2617} Scrabblescrew's Camp
	["{npc:11625}'s caravan makes a roughly hour-long loop through {zone:1443} and offers {quest:5821} only while paused at its northern camp (just west of {area:2407} around 60.3,38.2) before heading south past {area:609} to {area:2617}. Join the escort if the caravan is waiting there; otherwise skip this escort rather than waiting for the next loop."] = "",

	-- Step 53: Valley of Spears
	-- {area:596} Kodo Graveyard · {area:607} Valley of Spears · {quest:93225} Carved Centaur Totems · {npc:5402} Khan Hratha
	-- plural, as words: Maraudine Wranglers = {npc:4655} Maraudine Wrangler · Centaur Ears = {item:6067} Centaur Ear · Rock Worms = {npc:11788} Rock Worm
	["West past the {area:596}, work the Maraudine Wranglers and Scouts (36-38) strictly along the eastern edge of the {area:607} (34.5,56.7 to 35.3,53.6) for {quest:93225} and Centaur Ears, well clear of the dense deeper camps, {npc:5402} and the Rock Worms (41-42, elite) further north-west."] = "",
	-- {item:254432} Carved Centaur Totem
	["{item:254432}, eastern edge Wranglers & Scouts"] = "",
	-- {item:6067} Centaur Ear
	["{item:6067}, eastern edge Wranglers & Scouts"] = "",

	-- Step 54: Ghost Walker Post
	-- {area:597} Ghost Walker Post
	["Back east to {area:597} to hand in the ears and totems before hearthing to Shadowprey."] = "",

	-- Step 55: Thunder Bluff
	-- {area:2408} Shadowprey Village · {area:1638} Thunder Bluff · {npc:4926} Krog · {object:20992} Black Shield · {npc:4943} Mosarn · {area:1639} Elder Rise
	["Hearth back to {area:2408} (bound on your arrival here) and fly to {area:1638} for {npc:4926}'s {object:20992} turn-in ({npc:4943} stands on the lower rise) and Druid training on {area:1639}."] = "",
	-- {area:2408} Shadowprey Village
	["{area:2408} flight master"] = "Maestro de vuelo de {area:2408}",
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1205} Deadmire · {zone:1445} Dustwallow Marsh
	["{npc:3441}, {area:1641}: {quest:1205} in {zone:1445}, killed on 40-50/03"] = "",

	-- Step 56: Crossroads
	["Crossroads"] = "",
	-- {zone:1456} Thunder Bluff · {npc:3428} Korran
	["Fly east from {zone:1456} to the Crossroads: {npc:3428} stands beside the flight master."] = "",
	-- {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["for {npc:4485} in {zone:1454}, next"] = "",

	-- Step 57: Fly to Ratchet for Fray Island
	-- {area:392} Ratchet · {area:720} Fray Island
	["Fly to {area:392} for {area:720}"] = "",
	-- {area:392} Ratchet · {area:720} Fray Island · {spell:2458} Berserker Stance
	["Fly to {area:392} for {area:720} and {spell:2458}."] = "",

	-- Step 58: Ratchet
	-- {area:392} Ratchet · {npc:3446} Mebok Mizzyrix
	["Fly to {area:392}: {npc:3446} stands below Gazlowe's house towards the docks."] = "",

	-- Step 59: The Affray
	-- {area:392} Ratchet · {area:720} Fray Island · {npc:6236} Klannoc Macleod · {npc:6238} Big Will
	["Head south along the coast from {area:392} to {area:720}. {npc:6236} stands by the arena: step on the grate to start the fight; the challengers come one at a time, then {npc:6238} (33)."] = "Dirígete al sur por la costa desde {area:392} hasta {area:720}. {npc:6236} está junto a la arena: pisa la rejilla para empezar la pelea; los retadores llegan de uno en uno, y luego {npc:6238} (33).",

	-- Step 60: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "Vuela a {area:1637}",
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}."] = "",

	-- Step 61: Belgrom Rockmaul
	-- {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor
	["{npc:4485} stands in the {object:172958}."] = "{npc:4485} está en {object:172958}.",

	-- Step 62: Nogg
	-- {npc:3412} Nogg · {object:172958} Valley of Honor · {npc:4485} Belgrom Rockmaul · {quest:2841} Rig Wars · {area:133} Gnomeregan
	["{npc:3412}'s workshop is in the {object:172958} beside {npc:4485}: hand in {quest:2841} if you ran {area:133}."] = "El taller de {npc:3412} está en {object:172958}, junto a {npc:4485}: entrega {quest:2841} si hiciste {area:133}.",

	-- Step 63: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "Instructores de {zone:1454}",
	-- {zone:1458} Undercity
	["Train while you are in the city; everyone else trains in the {zone:1458}, next."] = "Entrena mientras estás en la ciudad; los demás entrenan en {zone:1458}, a continuación.",
	-- {object:3202} Grom'gol (no name in this language: may be words)
	-- was: ["The next guide takes the {zone:1458} zeppelin from the tower outside the main gate."] = "La siguiente guía toma el zepelín de {zone:1458} desde la torre que está fuera de la puerta principal."
	["The next guide takes the {object:3202} zeppelin from the tower outside the main gate."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north along the coast to {area:392}'s flight master."] = "Regresa al norte por la costa hasta el maestro de vuelo de {area:392}.",
	-- ["Back to {area:1637}"] = "De vuelta a {area:1637}",
	-- ["Crossroads flight master"] = "Maestro de vuelo del Cruce",
	-- ["Darkfang spiders"] = "Arañas Colmiumbrío",
	-- ["Darkmist cavern"] = "Cueva Niebla Negra",
	-- ["Drywallow Crocolisks"] = "Crocoliscos secorrones",
	-- ["East along the road to {area:597}; {npc:5412} stands beside {npc:5395}."] = "Al este por el camino hasta {area:597}; {npc:5412} está junto a {npc:5395}.",
	-- ["East from the fortress to {area:603}, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind."] = "Al este de la fortaleza hasta {area:603}, las ruinas de los sátiros Odio Feroz en el noreste (32-33, muy por debajo de ti ahora): dos de cada tipo.",
	-- ["Fly from {area:2408} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to {zone:1454} from there."] = "Vuela de {area:2408} a {area:1638} y entrena con {npc:3033} en {area:1639}; desde allí, sigue volando a {zone:1454}.",
	-- ["Fly to {area:2408} from the flight master you are next to: {area:392}'s, or Brackenwall's if you had no errand in {area:392}."] = "Vuela a {area:2408} desde el maestro de vuelo que tengas al lado: el de {area:392}, o el de Poblado Murohelecho si no tenías nada que hacer en {area:392}.",
	-- ["Fly to {area:392}"] = "Vuela a {area:392}",
	-- ["For {npc:2519} at {object:3202}, in forever/horde/40-50/01-stranglethorn-vale"] = "Para {npc:2519} en {object:3202}, en forever/horde/40-50/01-stranglethorn-vale",
	-- ["For {npc:2519} at {object:3202}, in the next guide"] = "Para {npc:2519} en {object:3202}, en la siguiente guía",
	-- ["Head back west to Brackenwall with the head: {npc:4503} stands at the south edge of the village where the road comes in, {npc:4791} and {npc:4926} in the village."] = "Regresa al oeste a Poblado Murohelecho con la cabeza: {npc:4503} está en el borde sur del poblado, donde entra el camino, y {npc:4791} y {npc:4926} en el poblado.",
	-- ["Head back west to Brackenwall with the head: {npc:4503} stands at the south edge of the village where the road comes in, {npc:4791} in the village."] = "Regresa al oeste a Poblado Murohelecho con la cabeza: {npc:4503} está en el borde sur del poblado, donde entra el camino, y {npc:4791} en el poblado.",
	-- ["Head east back to the {area:497}."] = "Regresa al este a {area:497}.",
	-- ["Head east to {area:602}. With the {quest:5381} from {npc:11624} in your bags, open a demon portal's ring: a {npc:11937} (38-39) comes out; kill it to close that portal. Six portals. Careful: Infernals, Doomguards and Burning Blade Summoners walk close by many portals and may join in; kill nearby mobs first or drag the guardian away, for example toward the coven's central lake."] = "Dirígete al este hasta {area:602}. Con {quest:5381} de {npc:11624} en tus bolsas, abre el anillo de un portal demoníaco: sale un {npc:11937} (38-39); mátalo para cerrar ese portal. Seis portales. Cuidado: Los infernales, los guardias apocalípticos y los invocadores del Filo Ardiente caminan cerca de muchos portales y pueden unirse; mata primero a los enemigos cercanos o aleja al guardián, por ejemplo hacia el lago central del aquelarre.",
	-- ["Head north to {area:502}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it."] = "Ve al norte hasta {area:502}. Stinky está al pie de la colina; escóltalo mientras recoge hojas de frijol de pantano justo al sur.",
	-- ["Head south-east to the bone fields of the {area:2657}, where Undead Ravagers roam, at {zone:1443}'s southern edge. Use the {item:15848} at the arrow to draw the Magrami Spectres: they drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "Dirígete al sureste hasta los campos de huesos de {area:2657}, donde rondan los devastadores no muertos, en el borde sur de {zone:1443}. Usa {item:15848} en la flecha para atraer a los espectros Magrami: sueltan el ectoplasma.\nCuidado: Los necrokhans Magram y los devoracadáveres (45, élite) recorren los campos de huesos justo al oeste de la flecha y te superan bastante en nivel: usa la caja en la flecha, en el lado este del valle, y aleja a los espectros de ellos.",
	-- ["Head west back across the marsh. The Darkfang Lurkers (36-37) and Venomspitters (37-38) on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely.\nThe Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes. Work its outer edge, where the Spiders and Recluses (35-37) stand: the Lurkers and Silkspinners (37-39) deeper in are two or three over you.\nCareful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting.\nCareful: Stealthed spiders in the same area will attack you on sight.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "Regresa al oeste cruzando el pantano. Los Rondadores Colmiumbrío (36-37) y los Escupevenenos (37-38) de las lomas al norte de Poblado Murohelecho sueltan las bolsas de veneno. Los Infiltrados de Theramore (35-36) se mueven a escondidas por el mismo bosque: van en sigilo, así que mira con atención.\nLas arañas Niebla Negra pululan en la entrada de la cueva al noroeste de Poblado Murohelecho; todos los tipos sueltan ojos. Trabaja el borde exterior, donde están las Arañas y las Reclusas (35-37): los Rondadores y las Tejesedas (37-39) del interior están dos o tres niveles por encima de ti.\nCuidado: Los Rondadores Colmiumbrío (nivel 36-37) usan Sigilo para ocultarse fuera de combate y lanzan Veneno una vez en pelea.\nCuidado: Las arañas en sigilo de la misma zona te atacan en cuanto te ven.\nCuidado: Los Rondadores Niebla Negra se mueven en sigilo y usan veneno una vez en combate. Las arañas están muy juntas, así que es común que se sumen más; atraer objetivos sueltos desde el borde exterior lo reduce.",
	-- ["Head west back across the marsh. The Darkfang Venomspitters on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely.\nThe Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes.\nCareful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting.\nCareful: Stealthed spiders in the same area will attack you on sight.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "Regresa al oeste cruzando el pantano. Los Escupetósigos Colmiumbrío de las lomas al norte de Poblado Murohelecho sueltan las bolsas de veneno. Los Infiltrados de Theramore (35-36) se mueven a escondidas por el mismo bosque: van en sigilo, así que mira con atención.\nLas arañas Niebla Negra pululan en la entrada de la cueva al noroeste de Poblado Murohelecho; todos los tipos sueltan ojos.\nCuidado: Los acechadores Colmiumbrío (nivel 36-37) usan Sigilo para ocultarse fuera de combate y lanzan Veneno una vez en pelea.\nCuidado: Las arañas en sigilo de la misma zona te atacan en cuanto te ven.\nCuidado: Los acechadores Niebla Negra se mueven en sigilo y usan veneno una vez en combate. Las arañas están muy juntas, así que es común que se sumen más; atraer objetivos sueltos desde el borde exterior lo reduce.",
	-- ["Hearth to Shadowprey: your hearthstone is still bound there."] = "Usa la piedra de hogar para volver a Shadowprey: sigue vinculada allí.",
	-- ["Hearth to {area:392}"] = "Usa tu piedra de hogar para ir a {area:392}",
	-- ["Kodo bones and ghosts"] = "Huesos de kodo y fantasmas",
	-- ["Level 36"] = "Nivel 36",
	-- ["Level 37.5"] = "Nivel 37.5",
	-- ["Maraudine totems"] = "Tótems Maraudine",
	-- ["North to the goblin camp on the west side of the {area:596}."] = "Al norte, al campamento goblin en el lado oeste de {area:596}.",
	-- ["North to the post; {npc:5412} stands beside {npc:5395}."] = "Al norte, al puesto; {npc:5412} está junto a {npc:5395}.",
	-- ["North up the road to {area:599}. Clear the middle of the largest building, then use the {item:14523} on the red {object:176581} there. A {npc:11876} (37) comes out: kill it for the {item:13542}. The Burning Blade around it are well under you now."] = "Ve al norte por el camino hasta {area:599}. Despeja el centro del edificio más grande y luego usa {item:14523} en el {object:176581} rojo que está allí. Sale un {npc:11876} (37): mátalo para obtener {item:13542}. Los del Filo Ardiente de alrededor ya tienen bastante menos nivel que tú.",
	-- ["North-west to the goblin camp on the west side of the {area:596}, back past {area:602}: keep west of the Magram's village."] = "Al noroeste, al campamento goblin del lado oeste de {area:596}, pasando de nuevo por {area:602}: mantente al oeste del poblado Magram.",
	-- ["Pick up the kodo bones scattered across the graveyard, and use the {item:15848} among the bones: the ghosts it draws drop the ghost-o-plasm."] = "Recoge los huesos de kodo esparcidos por el cementerio y usa {item:15848} entre los huesos: los fantasmas que atrae sueltan el ectoplasma.",
	-- ["Ride back west to Brackenwall with the head."] = "Regresa cabalgando al oeste a Poblado Murohelecho con la cabeza.",
	-- ["Ride east to {area:602}. Use the Rod of Banishing by each demon portal to close six of them."] = "Cabalga al este hasta {area:602}. Usa la vara de destierro junto a cada portal demoníaco para cerrar seis de ellos.",
	-- ["Ride north from the coven to {npc:5412} at {area:597}."] = "Cabalga al norte desde el aquelarre hasta {npc:5412}, en {area:597}.",
	-- ["Ride north up the road to the hut by the road north of the graveyard."] = "Cabalga al norte por el camino hasta la choza junto al camino al norte del cementerio.",
	-- ["Ride north-east to the {area:607}. {npc:12277} is held in the Maraudine centaur camp; free her and escort her out east of the valley."] = "Cabalga al noreste hasta {area:607}. {npc:12277} está cautiva en el campamento de los centauros Maraudine; libérala y escóltala fuera del valle por el este.",
	-- ["Ride on south-west to Shadowprey."] = "Sigue cabalgando al suroeste hasta Aldea Cazasombras.",
	-- ["Ride south from {area:2405} into the {area:607}. The Maraudine Scouts, Wranglers, Maulers, Windchasers and Marauders (36-39) drop the {quest:93225}."] = "Cabalga al sur desde {area:2405} hacia {area:607}. Los Exploradores Maraudine ({npc:4654}), Retadores, Aplastadores, Cazavientos y Merodeadores (36-39) sueltan {quest:93225}.",
	-- ["Ride west back across the marsh. The Darkfang Venomspitters on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely."] = "Cabalga al oeste, de vuelta por el pantano. Los Escupetósigos Colmiumbrío ({npc:4414}) en las lomas al norte de Poblado Murohelecho sueltan las bolsas de veneno. Los Infiltrados de Theramore ({npc:4834}) (35-36) se mueven por el mismo bosque: usan sigilo, así que mira con atención.",
	-- ["Ride west to {npc:11863}'s tower at {area:2405} on the north-west coast."] = "Cabalga al oeste hasta la torre de {npc:11863} en {area:2405}, en la costa noroeste.",
	-- ["Shadowprey"] = "Aldea Cazasombras",
	-- ["Slitherblade coast"] = "Costa Filozante",
	-- ["South down the coast to Shadowprey: {npc:11624} takes the box and sends you to {area:602} with it; {npc:12340} takes the naga."] = "Al sur por la costa hasta Shadowprey: {npc:11624} toma la caja y te envía con ella a {area:602}; {npc:12340} recibe lo de las nagas.",
	-- ["South down the coast to Shadowprey: {npc:268705} first, on the path into the village; {npc:11624} takes the box and sends you to {area:602} with it; {npc:12340} takes the naga."] = "Al sur por la costa hasta Cazasombras: primero {npc:268705}, en el sendero que entra a la aldea; {npc:11624} toma la caja y te envía con ella a {area:602}; {npc:12340} recibe lo de las nagas.",
	-- ["South-east from the manor to {area:513}: the {object:20925} lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer."] = "Al sureste desde la mansión hasta {area:513}: {object:20925} está en el fondo del mar frente a los muelles del lado este de la isla. Entra y sal nadando y mantente lejos de los muelles y del pueblo: los guardias de Theramore son de nivel 53-57, y morir aquí implica una larga carrera de regreso desde el Ángel de la Resurrección.",
	-- ["South-east from the manor to {area:513}: the {object:20925} lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer. Young Murk Threshers (40-41) circle in the water around the docks: grab the footlocker and swim straight out."] = "Al sureste desde la mansión hasta {area:513}: {object:20925} está en el fondo del mar frente a los muelles del lado este de la isla. Entra y sal nadando y mantente lejos de los muelles y del pueblo: los guardias de Theramore son de nivel 53-57, y morir aquí implica una larga carrera de regreso desde el Ángel de la Resurrección. Trilladores de la oscuridad jóvenes (40-41) rondan en el agua alrededor de los muelles: toma el baúl y sal nadando directo.",
	-- ["South-east of the coven, the bone fields of the {area:2657}, where Undead Ravagers roam, at {zone:1443}'s southern edge: keep south of the Magram's village on the way. Use the {item:15848} at the arrow to draw the Magrami Spectres (38-39): they come in numbers, so fight them with your back to the valley's edge. They drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "Al sureste del aquelarre, los campos de huesos de {area:2657}, donde rondan los devastadores no-muertos, en el borde sur de {zone:1443}: mantente al sur del poblado Magram en el camino. Usa {item:15848} en la flecha para atraer a los espectros Magrami (38-39): llegan en grupo, así que pelea con la espalda hacia el borde del valle. Sueltan el ectoplasma.\nCuidado: Los necrokhans Magram y los devoracadáveres (45, élite) recorren los campos de huesos justo al oeste de la flecha y te superan bastante en nivel: usa la caja en la flecha, en el lado este del valle, y aleja a los espectros de ellos.",
	-- ["The Burning Blade hold the fortress north-west of {area:2407}. Use the {item:14523} on the {npc:11876} in the fortress to get the {item:13542}."] = "Los de Filo Ardiente ocupan la fortaleza al noroeste de {area:2407}. Usa {item:14523} en el {npc:11876} de la fortaleza para obtener {item:13542}.",
	-- ["The Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes."] = "Las arañas Niebla Negra pululan en la entrada de la cueva al noroeste de Poblado Murohelecho; todos los tipos sueltan ojos.",
	-- ["The Mirefin murlocs crowd the coast east and north-east of {area:502}; every kind drops heads."] = "Los múrlocs Ancalodo llenan la costa al este y noreste de {area:502}; todos los tipos sueltan cabezas.",
	-- ["The Slitherblade naga hold the coast north of {area:2405}, up to {area:598}. {npc:12369} guards the {quest:6027} at the far northern tip."] = "Las nagas Filozante ocupan la costa al norte de {area:2405}, hasta {area:598}. {npc:12369} custodia {quest:6027} en la punta norte.",
	-- ["The middle of {zone:1454}"] = "El centro de {zone:1454}",
	-- ["The next guide takes the {zone:1458} zeppelin from the tower outside the main gate."] = "La siguiente guía toma el zepelín de {zone:1458} desde la torre que está fuera de la puerta principal.",
	-- ["The next guide takes you back to {zone:1434}."] = "La siguiente guía te lleva de vuelta a {zone:1434}.",
	-- ["The {area:2657}"] = "{area:2657}",
	-- ["The {item:14547} opens the six portals' rings, and each releases a {npc:11937} (38-39). Infernals, Doomguards and Burning Blade Summoners patrol near many portals and can join the fight."] = "{item:14547} abre los anillos de los seis portales, y cada uno libera un {npc:11937} (38-39). Infernales, guardias apocalípticos e invocadores Filo Ardiente patrullan cerca de muchos portales y pueden sumarse a la pelea.",
	-- ["The {zone:1454} and Crossroads stops are on the way for players coming from the previous guide; opened with none of its quests in the log, the guide starts in {zone:1445}."] = "Las paradas de {zone:1454} y El Cruce quedan de camino para los jugadores que vienen de la guía anterior; abierta sin ninguna de sus misiones en el registro, la guía empieza en {zone:1445}.",
	-- ["Underwater"] = "Bajo el agua",
	-- ["West from the fortress to the coast at {area:598}: the Slitherblade Myrmidons, Naga and Sorceresses hold the beach. Pull them one at a time; the Sea Witches and Oracles (34-36) cast from range."] = "Al oeste de la fortaleza, hasta la costa en {area:598}: los mirmidones Filozante, las nagas y las hechiceras ocupan la playa. Atráelos de uno en uno; las brujas del mar y los oráculos (34-36) lanzan hechizos a distancia.",
	-- ["West of the post, the Maraudine centaurs hold the {area:607}. Every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Maraudine (36-39) in the valley: the Magram's village in the south-east has the same drops, but its Necromancers (42-43) and Guardians (39-41) are well above you."] = "Al oeste del puesto, los centauros Maraudine ocupan {area:607}. Cualquier Maraudine puede soltar un {item:254432} y una oreja para {quest:1366} de {npc:5395}. Quédate con los Maraudine (36-39) del valle: la aldea de los Magram en el sureste tiene el mismo botín, pero sus nigromantes (42-43) y guardianes (39-41) te superan bastante en nivel.",
	-- ["West of the post, the Maraudine centaurs hold the {area:607}; every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Scouts and Wranglers (36-38) at the valley's eastern edge; the Maulers and Windchasers (38-39) a little further in are up to two over you at 37: pull them one at a time.\nCareful: {npc:5402} and the Rock Worms (41-42, elite) hold the valley's north-western end with the Khan Guards and Marauders (39-40), and the Magram's village in the south-east has Necromancers (42-43): keep east of the arrow."] = "Al oeste del puesto, los centauros Maraudine ocupan {area:607}; cualquier Maraudine puede soltar un {item:254432} y una oreja para {quest:1366} de {npc:5395}. Quédate con los exploradores y los domadores (36-38) en el borde este del valle; los machacadores y los cazavientos (38-39), un poco más adentro, te superan hasta en dos niveles si eres nivel 37: atráelos de uno en uno.\nCuidado: {npc:5402} y los gusanos de piedra (41-42, élite) ocupan el extremo noroeste del valle junto con los guardias del Khan y los merodeadores (39-40), y el poblado Magram del sureste tiene nigromantes (42-43): mantente al este de la flecha.",
	-- ["West past the fortress to the coast at {area:598}: the Slitherblade Myrmidons, Naga and Sorceresses hold the beach. Pull them one at a time; the Sea Witches and Oracles (34-36) cast from range."] = "Al oeste de la fortaleza, hasta la costa en {area:598}: los mirmidones Filozante, las nagas y las hechiceras ocupan la playa. Atráelos de uno en uno; las brujas del mar y los oráculos (34-36) lanzan hechizos a distancia.",
	-- ["West to Shadowprey."] = "Al oeste, a Aldea Cazasombras.",
	-- ["Zeppelin to {zone:1454}"] = "Zepelín a {zone:1454}",
	-- ["for {npc:4485} in {zone:1454}, at the end of this guide"] = "para {npc:4485} en {zone:1454}, al final de esta guía",
	-- ["grind on {npc:4341}"] = "farmea {npc:4341}",
	-- ["grind on {npc:4377}"] = "farmea {npc:4377}",
	-- ["{area:496}: kill these as you meet them"] = "{area:496}: mata a estos según te los encuentres",
	-- ["{item:14523}, on the {object:176581}"] = "{item:14523}, en {object:176581}",
	-- ["{npc:11624} and {npc:12340} stand in the village."] = "{npc:11624} y {npc:12340} están en la aldea.",
	-- ["{npc:11624} stands in the village."] = "{npc:11624} está en la aldea.",
	-- ["{npc:11624}: the {quest:5381}, at {area:599} later on this visit"] = "{npc:11624}: {quest:5381}, en {area:599} más adelante en esta visita",
	-- ["{npc:11626}'s caravan stops on the road at the edge of {area:602}. Escort it east past the coven; demons attack it twice."] = "La caravana de {npc:11626} se detiene en el camino, al borde de {area:602}. Escóltala al este pasando el aquelarre; los demonios la atacan dos veces.",
	-- ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: The scripted groups are linked and only appear during the escort, so you cannot clear them in advance or pull them one at a time. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} está cautiva en el campamento Maraudine del extremo oeste del valle; libérala y escóltala fuera del valle por el este.\nCuidado: Los grupos programados están vinculados y solo aparecen durante la escolta, así que no puedes despejarlos antes ni atraerlos de uno en uno. Sí ayuda despejar a los centauros normales del camino antes de empezar.",
	-- ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} está retenida en el campamento Maraudine del extremo oeste del valle; libérala y escóltala fuera del valle por el este.\nCuidado: seis centauros atacan durante la escolta, y no puedes limpiarlos antes: solo aparecen durante la escolta y vienen vinculados. En las grabaciones de los jugadores, 14 de las 30 personas que la aceptaron fallaron al menos una vez. Lleva a un amigo, o sáltala si vas solo. Limpiar antes los centauros normales del camino ayuda.",
	-- ["{npc:12340}: the Slitherblade of Sar'theris Strand, on the way back from {area:599}"] = "{npc:12340}: los Filozante de la Playa de Sar'theris, de regreso de {area:599}",
	-- ["{npc:268705} stands by the path out of {area:2408}, on your way east: her Hatefury satyrs are at {area:603}, past {area:599} later on this visit."] = "{npc:268705} está junto al sendero que sale de {area:2408}, de camino al este: sus sátiros Odio Feroz están en {area:603}, pasando {area:599}, más adelante en esta visita.",
	-- ["{npc:3354}, {object:172958}: for {area:720}, later in this guide (offered from level 30)"] = "{npc:3354}, {object:172958}: para {area:720}, más adelante en esta guía (se ofrece desde el nivel 30)",
	-- ["{npc:3391}: for {npc:4631} in {area:35}, on the first {area:35} stop of 40-50"] = "{npc:3391}: para {npc:4631} en {area:35}, en la primera parada en {area:35} de 40-50",
	-- ["{npc:3428} stands beside the Crossroads flight master."] = "{npc:3428} está junto al maestro de vuelo del Cruce.",
	-- ["{npc:3446} stands below Gazlowe's house by the flight master, towards the docks."] = "{npc:3446} está debajo de la casa de Gazlowe, junto al maestro de vuelo, en dirección a los muelles.",
	-- ["{npc:4983} waits in the {area:2302} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out."] = "{npc:4983} espera en {area:2302}, al este del poblado. Síguelo hasta Reethe y mantenlo con vida durante la pelea que se desata.",
	-- ["{npc:5395} and {npc:5412} stand in the post just west of {npc:11596}'s camp."] = "{npc:5395} y {npc:5412} están en el poblado justo al oeste del campamento de {npc:11596}.",
	-- ["{npc:5395}: his {quest:1366}, from the same Maraudine"] = "{npc:5395}: su {quest:1366}, de los mismos Maraudine",
	-- ["{npc:5395}: his {quest:1366}, from the same Maraudine as Gurda's totems"] = "{npc:5395}: su {quest:1366}, de los mismos Maraudine que los tótems de Gurda",
	-- ["{npc:6019}: the ghost-o-plasm, after {area:602} at the end of this visit"] = "{npc:6019}: el ectoplasma, después de {area:602}, al final de esta visita",
	-- ["{npc:6236}: Berserker Stance"] = "{npc:6236}: Actitud rabiosa",
	-- ["{npc:6791}: the last guide binds here, so this usually ticks at once"] = "{npc:6791}: la guía anterior te vincula aquí, así que esto suele marcarse de inmediato",
	-- ["{zone:1443}'s last quests and Alterac are 38-41. Still below 37.5 after Brackenwall's hand-ins? The Darkmist spiders and Lurkers (35-38) by the cavern north-west of the village are the closest: kill them until level 37.5."] = "Las últimas misiones de {zone:1443} y Alterac son de nivel 38-41. ¿Sigues por debajo de 37.5 después de las entregas de Poblado Murohelecho? Las arañas y los acechadores Niebla Negra (35-38) junto a la cueva al noroeste del poblado son los más cercanos: mátalos hasta el nivel 37.5.",
	-- ["{zone:1443}'s last quests are 36-39. Still below 36 after Brackenwall's hand-ins? The Drywallow Crocolisks (35-36) along the river east of the village are the closest at your level: kill them until level 36."] = "Las últimas misiones de {zone:1443} son de nivel 36-39. ¿Sigues por debajo del nivel 36 tras las entregas de Poblado Murohelecho? Los Crocoliscos secorrones (35-36) del río al este del poblado son los más cercanos a tu nivel: mátalos hasta el nivel 36.",
	-- ["{zone:1454} flight master"] = "Maestro de vuelo de {zone:1454}",
	-- ["{zone:1456} flight master"] = "Maestro de vuelo de {zone:1456}",
}
