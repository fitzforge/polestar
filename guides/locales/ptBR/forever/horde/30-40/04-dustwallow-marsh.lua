-- Portuguese (Brazil) (ptBR): the guide forever/horde/30-40/04-dustwallow-marsh (forever/horde/30-40/04-dustwallow-marsh.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Ratchet
	-- {area:392} Ratchet · {area:35} Booty Bay · {item:3713} Soothing Spices · {quest:1361} Regthar Deathgate · {area:287} Hillsbrad · {area:976} Gadgetzan · {area:439} Shimmering Flats
	["You arrive in {area:392} on the boat from {area:35}. Buy three {item:3713} from a vendor here if you do not already carry them, then fly west to the Crossroads for {quest:1361} (if you took his errand in {area:287}) and south to {area:976} for the southern {area:439}."] = "",
	-- {item:3713} Soothing Spices
	["{item:3713}, for \"Swamp Eye\" Jarl"] = "{item:3713}, para Zé \"Olho de Lama\"",

	-- Step 2: Fly to the Crossroads
	["Fly to the Crossroads"] = "Voe para a Encruzilhada",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Mestre de voo de {area:392}",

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
	["Fly to {area:976}"] = "",
	-- {area:976} Gadgetzan · {area:439} Shimmering Flats · {npc:4452} Kravel Koalbeard · {zone:1445} Dustwallow Marsh
	["Fly south to {area:976} to finish the southern {area:439} and {npc:4452}'s parts at level before {zone:1445}."] = "",

	-- Step 6: The southern flats
	["The southern flats"] = "As planícies do sul",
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
	["North from the dig to {npc:4483}'s camp on the western edge of the flats."] = "Ao norte da escavação, até o acampamento de {npc:4483}, na borda oeste das planícies.",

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
	["Fly to {area:378}"] = "Voar para o {area:378}",
	-- {area:976} Gadgetzan · {area:378} Camp Taurajo · {zone:1445} Dustwallow Marsh
	["Head south to {area:976} and fly to {area:378} for {zone:1445}."] = "",

	-- Step 14: Shady Rest Inn
	-- {area:378} Camp Taurajo · {area:403} Shady Rest Inn
	["Head east from {area:378} along the road into the marsh. The burned-out {area:403} stands beside it just past the border; the shield, the badge and the hoofprints are in and beside the ruin."] = "Siga para leste de {area:378} pela estrada que entra no pântano. {area:403}, toda queimada, fica ao lado da estrada logo depois da divisa; o escudo, o distintivo e as pegadas de casco estão dentro e em volta da ruína.",

	-- Step 16: Brackenwall Village
	["Take the road north at the fork to the ogre village of Brackenwall."] = "Pegue a estrada para o norte na bifurcação até a aldeia ogra de Muralha Verde.",
	-- {npc:4503} Mudcrush Durtfeet
	["{npc:4503}, at the south edge of the village where the road comes in"] = "{npc:4503}, na borda sul da aldeia, onde chega a estrada",

	-- Step 17: Mirefin murlocs
	["Mirefin murlocs"] = "Murlocs Lamapina",
	-- {area:502} Witch Hill · {npc:14230} Burgle Eye
	-- plural, as words: Mirefin Puddlejumpers = {npc:4358} Mirefin Puddlejumper · Mirefin Warriors = {npc:4360} Mirefin Warrior
	["Head north-east past {area:502} to the southern coast (56.2,20.8 to 57.0,21.2): work the Mirefin Puddlejumpers (35-36) along the southern shore, clear of the higher Mirefin Warriors (37-38) and {npc:14230} further north."] = "",

	-- Step 18: Swamp Eye Jarl
	["Swamp Eye Jarl"] = "Zé \"Olho de Lama\"",
	-- {area:497} Swamplight Manor · {area:502} Witch Hill
	["Jarl lives in the {area:497} south-east of {area:502}."] = "Zé mora no {area:497} a sudeste do {area:502}.",
	-- {object:20985} Loose Dirt
	["{object:20985}, beside the manor"] = "{object:20985}, ao lado do solar",
	-- {quest:1218} Soothing Spices · {zone:1454} Orgrimmar
	["{quest:1218}, if you did not buy them in {zone:1454}"] = "{quest:1218}, se você não comprou em {zone:1454}",

	-- Step 19: Brackenwall Village: Darkfang spiders
	-- {area:496} Brackenwall Village
	["{area:496}: Darkfang spiders"] = "",
	-- plural, as words: Darkfang Spiders = {npc:4413} Darkfang Spider · Darkfang Venomspitters = {npc:4414} Darkfang Venomspitter
	["Head west across the marsh to the northern woods (42.7,13.9 to 42.9,14.2): work the Darkfang Spiders (35-36) here clear of the higher Darkfang Venomspitters and Creepers."] = "",
	-- plural, as words: Giant Darkfang Spiders = {npc:4415} Giant Darkfang Spider
	["Every Darkfang spider drops them: Lurkers, Spiders, Venomspitters and the Giant Darkfang Spiders"] = "Toda aranha Presanegra os solta: Rondadores, Aranhas, Cuspidores de Veneno e as Aranhas Presanegra Gigantes",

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
	["On the way east, {npc:4983} waits in the {area:2302} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out: {npc:5045} and Theramore Skirmishers (36) join it."] = "No caminho para leste, {npc:4983} espera no {area:2302} a leste da aldeia. Siga-o até Reethe e mantenha-o vivo na luta que começa: {npc:5045} e Escaramuçadores de Theramore (36) entram nela.",

	-- Step 24: Swamp Eye Jarl
	-- {area:497} Swamplight Manor
	["On east to the {area:497}."] = "Siga para leste até {area:497}.",
	-- {object:20985} Loose Dirt · {npc:4791} Nazeer Bloodpike
	["{object:20985}, now that {npc:4791} has read the report"] = "{object:20985}, agora que {npc:4791} leu o relatório",
	-- {item:3853} Moonsteel Broadsword · {skill:164} Blacksmithing
	["only if you carry a {item:3853} ({skill:164} or the Auction House)"] = "só se você tiver uma {item:3853} ({skill:164} ou a Casa de Leilões)",

	-- Step 25: The Theramore Docks
	-- {area:513} Theramore Isle · {object:20925} Captain's Footlocker
	-- plural, as words: Coral Sharks = {npc:5434} Coral Shark · Young Murk Threshers = {npc:4388} Young Murk Thresher
	["Swim well south-east around {area:513} and come in from open water on the outer east side of the dock pilings (71.8,51.2); stay off the piers because Theramore's guards are level 53-57 and a death here is a long run back from the spirit healer. Keep clear of the deep-water Coral Sharks (46-47, elite) further east, grab the {object:20925} off the sea floor and swim straight back out east, watching for Young Murk Threshers (39-41)."] = "",
	["Underwater, outer east dock pilings"] = "",

	-- Step 26: Brackenwall Village
	-- {npc:4791} Nazeer Bloodpike · {npc:4926} Krog
	["Head back west to Brackenwall with the head and documents: {npc:4791} and {npc:4926} wait in the village."] = "",
	-- {npc:2519} Kin'weelay · {object:3202} Grom'gol (no name in this language: may be words) · {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows
	["For {npc:2519} at {object:3202}, in the {zone:1434} & {zone:1435} guide"] = "",
	-- {npc:4926} Krog · {quest:1276} The Black Shield · {npc:4943} Mosarn · {zone:1456} Thunder Bluff
	["{npc:4926}: {quest:1276}, for {npc:4943} in {zone:1456} on the exit leg"] = "",

	-- Step 27: Stinky Ignatz
	["Stinky Ignatz"] = "Inácio \"Cascão\"",
	-- {area:502} Witch Hill · {area:497} Swamplight Manor · {npc:3446} Mebok Mizzyrix · {area:392} Ratchet
	["Head east from Brackenwall to the foot of {area:502} north-west of {area:497}: Stinky Ignatz offers his escort from level 36. Escort him while he gathers Bogbean Leaves south of the hill; {npc:3446} in {area:392} takes it on the exit leg."] = "",

	-- Step 28: Fly to Shadowprey Village
	-- {area:2408} Shadowprey Village
	["Fly to {area:2408}"] = "Voe para {area:2408}",
	-- {area:496} Brackenwall Village
	["{area:496} flight master"] = "Mestre de voo de {area:496}",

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
	["{npc:268705} stands by the path out of {area:2408}, on your way east: her Hatefury satyrs are at {area:603} on the northern loop."] = "",

	-- Step 32: Melizza Brimbuzzle
	-- {area:607} Valley of Spears · {npc:12277} Melizza Brimbuzzle
	-- was: ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} está presa no acampamento Maraudino na ponta oeste do vale; liberte-a e escolte-a para fora do vale a leste.\nCuidado: seis centauros atacam durante a escolta, e não dá para limpá-los antes: eles só aparecem durante a escolta e vêm juntos. Nas gravações dos jogadores, 14 das 30 pessoas que a pegaram falharam pelo menos uma vez. Traga um amigo, ou pule se estiver sozinho. Limpar os centauros comuns do caminho antes de começar ajuda."
	["North-east into the {area:607}. {npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "",

	-- Step 33: Hornizz Brimbuzzle
	-- {npc:6019} Hornizz Brimbuzzle · {area:596} Kodo Graveyard
	["{npc:6019} waits at the goblin camp on the west side of the {area:596}."] = "{npc:6019} espera no acampamento goblin no lado oeste do {area:596}.",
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
	["the tamed kodo, at {npc:11596}'s camp: talk to it, five times"] = "o kodo domado, no acampamento de {npc:11596}: fale com ele, cinco vezes",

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
	["{area:2408} flight master"] = "Mestre de voo da {area:2408}",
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
	["Head south along the coast from {area:392} to {area:720}. {npc:6236} stands by the arena: step on the grate to start the fight; the challengers come one at a time, then {npc:6238} (33)."] = "Siga para o sul pela costa de {area:392} até {area:720}. {npc:6236} fica junto à arena: pise na grade para começar a luta; os desafiantes vêm um de cada vez e, por fim, {npc:6238} (33).",

	-- Step 60: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "Voe para {area:1637}",
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}."] = "",

	-- Step 61: Belgrom Rockmaul
	-- {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor (no name in this language: may be words)
	["{npc:4485} stands in the {object:172958}."] = "{npc:4485} fica em {object:172958}.",

	-- Step 62: Nogg
	-- {npc:3412} Nogg · {object:172958} Valley of Honor (no name in this language: may be words) · {npc:4485} Belgrom Rockmaul · {quest:2841} Rig Wars · {area:133} Gnomeregan
	["{npc:3412}'s workshop is in the {object:172958} beside {npc:4485}: hand in {quest:2841} if you ran {area:133}."] = "A oficina de {npc:3412} fica em {object:172958}, ao lado de {npc:4485}: entregue {quest:2841} se você fez {area:133}.",

	-- Step 63: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "Instrutores de {zone:1454}",
	-- {zone:1458} Undercity
	["Train while you are in the city; everyone else trains in the {zone:1458}, next."] = "Treine enquanto estiver na cidade; todos os outros treinam em {zone:1458}, em seguida.",
	-- {object:3202} Grom'gol (no name in this language: may be words)
	-- was: ["The next guide takes the {zone:1458} zeppelin from the tower outside the main gate."] = "O próximo guia pega o zepelim de {zone:1458} na torre fora do portão principal."
	["The next guide takes the {object:3202} zeppelin from the tower outside the main gate."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north along the coast to {area:392}'s flight master."] = "Volte para o norte pela costa até o Mestre de voo de {area:392}.",
	-- ["Back to {area:1637}"] = "De volta a {area:1637}",
	-- ["Crossroads flight master"] = "Mestre de voo da Encruzilhada",
	-- ["Darkfang spiders"] = "Aranhas Presanegra",
	-- ["Darkmist cavern"] = "Caverna Névoa Negra",
	-- ["Dizzywig's parts go back to Kravel in the {area:439}, off the route: leave them."] = "As peças de Caruncho voltam para Kravel em {area:439}, fora da rota: deixe-as.",
	-- ["Drywallow Crocolisks"] = "Crocolíscos Secâmoro",
	-- ["East along the road to {area:597}; {npc:5412} stands beside {npc:5395}."] = "Siga a estrada para leste até {area:597}; {npc:5412} fica ao lado de {npc:5395}.",
	-- ["Fly from {area:2408} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to {zone:1454} from there."] = "Voe de {area:2408} para {area:1638} e treine com {npc:3033} em {area:1639}; de lá, siga voando até {zone:1454}.",
	-- ["Fly to {area:2408} from the flight master you are next to: {area:392}'s, or Brackenwall's if you had no errand in {area:392}."] = "Voe para {area:2408} a partir do Mestre de voo onde você está: o de {area:392}, ou o da Muralha Verde se não tinha nada a fazer em {area:392}.",
	-- ["Fly to {area:392}"] = "Voe para {area:392}",
	-- ["For {npc:2519} at {object:3202}, in forever/horde/40-50/01-stranglethorn-vale"] = "Para {npc:2519} em {object:3202}, em forever/horde/40-50/01-stranglethorn-vale",
	-- ["For {npc:2519} at {object:3202}, in the next guide"] = "Para {npc:2519} em {object:3202}, no próximo guia",
	-- ["Head back west to Brackenwall with the head: {npc:4503} stands at the south edge of the village where the road comes in, {npc:4791} and {npc:4926} in the village."] = "Volte para o oeste, até a Aldeia Muralha Verde, com a cabeça: {npc:4503} fica na borda sul da aldeia, onde a estrada chega, e {npc:4791} e {npc:4926}, na aldeia.",
	-- ["Head back west to Brackenwall with the head: {npc:4503} stands at the south edge of the village where the road comes in, {npc:4791} in the village."] = "Volte para o oeste, até a Aldeia Muralha Verde, com a cabeça: {npc:4503} fica na borda sul da aldeia, onde a estrada chega, e {npc:4791}, na aldeia.",
	-- ["Head east back to the {area:497}."] = "Volte para leste até {area:497}.",
	-- ["Head east to {area:602}. Use the Rod of Banishing by each demon portal to close six of them.\nCareful: Infernals, Doomguards and Burning Blade Summoners walk close by many portals and may join in; kill nearby mobs first or drag the guardian away, for example toward the coven's central lake."] = "Siga para leste até {area:602}. Use o bastão de banimento junto a cada portal demoníaco para fechar seis deles.\nCuidado: Infernais, Demonarcas e Evocadores da Lâmina Ardente andam perto de vários portais e podem entrar na briga; mate os monstros por perto primeiro ou arraste o guardião para longe, por exemplo rumo ao lago central do conciliábulo.",
	-- ["Head east to {area:602}. With the {quest:5381} from {npc:11624} in your bags, open a demon portal's ring: a {npc:11937} (38-39) comes out; kill it to close that portal. Six portals. Careful: Infernals, Doomguards and Burning Blade Summoners walk close by many portals and may join in; kill nearby mobs first or drag the guardian away, for example toward the coven's central lake."] = "Siga para leste até {area:602}. Com {quest:5381}, de {npc:11624}, nas bolsas, abra o anel de um portal demoníaco: sai um {npc:11937} (38-39); mate-o para fechar esse portal. São seis portais. Cuidado: Infernais, Demonarcas e Evocadores da Lâmina Ardente andam perto de muitos portais e podem entrar na briga; mate os mobs próximos primeiro ou arraste o guardião para longe, por exemplo em direção ao lago central do covil.",
	-- ["Head north to {area:502}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it."] = "Siga para o norte até {area:502}. O Cascão fica no pé do morro; escolte-o enquanto ele colhe as folhas logo ao sul dali.",
	-- ["Head south-east to the bone fields of the {area:2657}, where Undead Ravagers roam, at {zone:1443}'s southern edge. Use the {item:15848} at the arrow to draw the Magrami Spectres: they drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "Siga para sudeste até os campos de ossos de {area:2657}, onde Assoladores Mortos-vivos vagam, na borda sul de {zone:1443}. Use {item:15848} na seta para atrair os Espectros Magrami: eles deixam cair o fantasmoplasma.\nCuidado: Necrocãs e Come-cadáveres Magram (45, elite) andam pelos campos de ossos logo a oeste da seta, bem acima do seu nível: use o caixote na seta, no lado leste do vale, e puxe os espectros para longe deles.",
	-- ["Head west back across the marsh. The Darkfang Lurkers (36-37) and Venomspitters (37-38) on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely.\nThe Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes. Work its outer edge, where the Spiders and Recluses (35-37) stand: the Lurkers and Silkspinners (37-39) deeper in are two or three over you.\nCareful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting.\nCareful: Stealthed spiders in the same area will attack you on sight.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "Atravesse o pântano de volta para oeste. As Tocaieiras Presanegra (36-37) e as Cospeçonhas (37-38) nas cristas ao norte da Muralha Verde deixam cair as bolsas de veneno. Infiltradores de Theramore (35-36) se esgueiram pela mesma mata: estão furtivos, então olhe com atenção.\nAs aranhas Névoa Negra infestam a entrada da caverna a noroeste da Muralha Verde; todo tipo deixa cair olhos. Fique na borda externa, onde estão as Aranhas e as Reclusas (35-37): as Tocaieiras e as Fiadeiras (37-39) mais para dentro estão dois ou três níveis acima de você.\nCuidado: as Tocaieiras Presanegra (nível 36-37) ficam furtivas fora de combate e soltam Veneno quando a luta começa.\nCuidado: aranhas furtivas da mesma área atacam assim que veem você.\nCuidado: as Tocaieiras Névoa Negra andam furtivas e usam veneno no combate. As aranhas ficam bem juntas, então é comum vir monstro a mais; puxar um alvo de cada vez pela borda ajuda.",
	-- ["Head west back across the marsh. The Darkfang Venomspitters on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely.\nThe Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes.\nCareful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting.\nCareful: Stealthed spiders in the same area will attack you on sight.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "Atravesse o pântano de volta para oeste. As Cospeçonhas Presanegra nas cristas ao norte da Muralha Verde deixam cair as bolsas de veneno. Infiltradores de Theramore (35-36) se esgueiram pela mesma mata: estão furtivos, então olhe com atenção.\nAs aranhas Névoa Negra infestam a entrada da caverna a noroeste da Muralha Verde; todo tipo deixa cair olhos.\nCuidado: as Tocaieiras Presanegra (nível 36-37) ficam furtivas fora de combate e soltam Veneno quando a luta começa.\nCuidado: aranhas furtivas da mesma área atacam assim que veem você.\nCuidado: as Tocaieiras Névoa Negra andam furtivas e usam veneno no combate. As aranhas ficam bem juntas, então é comum vir monstro a mais; puxar um alvo de cada vez pela borda ajuda.",
	-- ["Hearth to Shadowprey"] = "Regressar para a Aldeia Pescassombra",
	-- ["Hearth to Shadowprey: your hearthstone is still bound there."] = "Use a Pedra de Regresso para a Vila Predassombra: ela ainda está vinculada lá.",
	-- ["Hearth to {area:392}"] = "Regressar para {area:392}",
	-- ["Kodo bones and ghosts"] = "Ossos de kodo e fantasmas",
	-- ["Level 36"] = "Nível 36",
	-- ["Level 37.5"] = "Nível 37.5",
	-- ["Maraudine totems"] = "Totens Maraudinos",
	-- ["North to the goblin camp on the west side of the {area:596}."] = "Ao norte, até o acampamento goblin no lado oeste de {area:596}.",
	-- ["North to the post; {npc:5412} stands beside {npc:5395}."] = "Ao norte, até o posto; {npc:5412} fica ao lado de {npc:5395}.",
	-- ["North up the road to {area:599}. Clear the middle of the largest building, then use the {item:14523} on the red {object:176581} there. A {npc:11876} (37) comes out: kill it for the {item:13542}. The Burning Blade around it are well under you now."] = "Siga a estrada ao norte até {area:599}. Limpe o meio do maior prédio e use {item:14523} no {object:176581} vermelho que fica lá. Sai um {npc:11876} (37): mate-o para pegar a {item:13542}. A Lâmina Ardente em volta já está bem abaixo do seu nível.",
	-- ["North-west to the goblin camp on the west side of the {area:596}, back past {area:602}: keep west of the Magram's village."] = "Siga para noroeste até o acampamento goblin no lado oeste do {area:596}, passando de novo por {area:602}: fique a oeste da aldeia dos Magram.",
	-- ["Pick up the kodo bones scattered across the graveyard, and use the {item:15848} among the bones: the ghosts it draws drop the ghost-o-plasm."] = "Pegue os Ossos de Kodo espalhados pelo cemitério e use o {item:15848} entre os ossos: os fantasmas que ele atrai deixam cair o fantasmoplasma.",
	-- ["Ride back west to Brackenwall with the head."] = "Cavalgue de volta para oeste até Muralha Verde com a cabeça.",
	-- ["Ride east back to the {area:497}."] = "Cavalgue para leste de volta ao {area:497}.",
	-- ["Ride east from {area:378} along the road into the marsh. The burned-out {area:403} stands beside it just past the border; the shield, the badge and the hoofprints are in and beside the ruin."] = "Cavalgue para leste do {area:378} pela estrada até o pântano. A {area:403} queimada fica ao lado dela, logo depois da divisa; o escudo, o distintivo e as pegadas estão dentro e ao lado da ruína.",
	-- ["Ride east to {area:602}. Use the Rod of Banishing by each demon portal to close six of them."] = "Cavalgue para leste até o {area:602}. Use o bastão de banimento junto a cada portal demoníaco para fechar seis deles.",
	-- ["Ride north from the coven to {npc:5412} at {area:597}."] = "Cavalgue para o norte do conciliábulo até {npc:5412} no {area:597}.",
	-- ["Ride north to {area:502}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it."] = "Cavalgue para o norte até o {area:502}. Cascão fica ao pé do morro; escolte-o enquanto ele colhe folhas de feijão-do-brejo logo ao sul.",
	-- ["Ride north up the road to the hut by the road north of the graveyard."] = "Cavalgue para o norte pela estrada até a cabana junto à estrada ao norte do cemitério.",
	-- ["Ride north-east to the {area:607}. {npc:12277} is held in the Maraudine centaur camp; free her and escort her out east of the valley."] = "Cavalgue para nordeste até o {area:607}. {npc:12277} está presa no acampamento dos centauros Maraudinos; liberte-a e escolte-a para fora, a leste do vale.",
	-- ["Ride on south-west to Shadowprey."] = "Siga cavalgando para sudoeste até a Aldeia Pescassombra.",
	-- ["Ride south from {area:2405} into the {area:607}. The Maraudine Scouts, Wranglers, Maulers, Windchasers and Marauders (36-39) drop the {quest:93225}."] = "Cavalgue para o sul de {area:2405} até o {area:607}. Os Batedores, Cavalgantes, Espancadores, Ventilhãs e Espoliadores Maraudinos (36-39) deixam cair os {quest:93225}.",
	-- ["Ride west back across the marsh. The Darkfang Venomspitters on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely."] = "Cavalgue para oeste atravessando o pântano. Os Cospeçonhas Presanegra nas cristas ao norte de Muralha Verde deixam cair as glândulas de veneno. Infiltradores de Theramore (35-36) se esgueiram pela mesma mata: estão furtivos, então olhe com atenção.",
	-- ["Ride west to {npc:11863}'s tower at {area:2405} on the north-west coast."] = "Cavalgue para oeste até a torre de {npc:11863} em {area:2405}, na costa noroeste.",
	-- ["Shadowprey"] = "Pescassombra",
	-- ["Slitherblade coast"] = "Costa dos Sibilâmina",
	-- ["South down the coast to Shadowprey: {npc:11624} takes the box and sends you to {area:602} with it; {npc:12340} takes the naga."] = "Desça a costa ao sul até a Vila Predassombra: {npc:11624} pega a caixa e manda você com ela para {area:602}; {npc:12340} recebe as nagas.",
	-- ["South-east from the manor to {area:513}: the {object:20925} lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer."] = "Para o sudeste do solar até {area:513}: o {object:20925} está no fundo do mar diante das docas, no lado leste da ilha. Entre e saia nadando e fique longe dos píeres e da cidade: os guardas de Theramore são de nível 53-57, e morrer aqui significa uma longa corrida de volta desde o curandeiro espiritual.",
	-- ["South-east from the manor to {area:513}: the {object:20925} lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer. Young Murk Threshers (40-41) circle in the water around the docks: grab the footlocker and swim straight out."] = "Para o sudeste do solar até {area:513}: a {object:20925} está no fundo do mar diante das docas, no lado leste da ilha. Entre e saia nadando e fique longe dos píeres e da cidade: os guardas de Theramore são de nível 53-57, e morrer aqui significa uma longa corrida de volta desde o curandeiro espiritual. Mangualamas Jovens (40-41) circulam na água em volta das docas: pegue a maleta e saia nadando direto.",
	-- ["South-east of the coven, the bone fields of the {area:2657}, where Undead Ravagers roam, at {zone:1443}'s southern edge: keep south of the Magram's village on the way. Use the {item:15848} at the arrow to draw the Magrami Spectres (38-39): they come in numbers, so fight them with your back to the valley's edge. They drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "A sudeste do covil, os campos de ossos de {area:2657}, onde Assoladores Mortos-vivos vagam, na borda sul de {zone:1443}: no caminho, fique ao sul da aldeia dos Magram. Use {item:15848} na seta para atrair os Espectros Magrami (38-39): eles vêm em bando, então lute de costas para a borda do vale. Eles deixam cair o fantasmoplasma.\nCuidado: Necrocãs e Come-cadáveres Magram (45, elite) andam pelos campos de ossos logo a oeste da seta, bem acima do seu nível: use o caixote na seta, no lado leste do vale, e puxe os espectros para longe deles.",
	-- ["The Burning Blade hold the fortress north-west of {area:2407}. Use the {item:14523} on the {npc:11876} in the fortress to get the {item:13542}."] = "Lâmina Ardente ocupa a fortaleza a noroeste de {area:2407}. Use a {item:14523} no {npc:11876} da fortaleza para obter a {item:13542}.",
	-- ["The Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes."] = "As aranhas Névoa Negra lotam a entrada da caverna a noroeste de Muralha Verde; todo tipo deixa cair olhos.",
	-- ["The Mirefin murlocs crowd the coast east and north-east of {area:502}; every kind drops heads."] = "Os murlocs Lamapina lotam a costa a leste e a nordeste do {area:502}; todo tipo deixa cair cabeças.",
	-- ["The Slitherblade naga hold the coast north of {area:2405}, up to {area:598}. {npc:12369} guards the {quest:6027} at the far northern tip."] = "Os nagas Sibilâmina ocupam a costa ao norte de {area:2405}, até a {area:598}. {npc:12369} guarda o {quest:6027} na ponta norte.",
	-- ["The caravan ends at {npc:11596}'s camp on the east side of the {area:596}."] = "A caravana termina no acampamento de {npc:11596}, no lado leste do {area:596}.",
	-- ["The middle of {zone:1454}"] = "O centro de {zone:1454}",
	-- ["The next guide takes the {zone:1458} zeppelin from the tower outside the main gate."] = "O próximo guia pega o zepelim de {zone:1458} na torre fora do portão principal.",
	-- ["The next guide takes you back to {zone:1434}."] = "O próximo guia leva você de volta à {zone:1434}.",
	-- ["The {area:2657}"] = "{area:2657}",
	-- ["The {zone:1454} and Crossroads stops are on the way for players coming from the previous guide; opened with none of its quests in the log, the guide starts in {zone:1445}."] = "As paradas de {zone:1454} e da Encruzilhada ficam no caminho para quem vem do guia anterior; aberto sem nenhuma das missões dele no registro, o guia começa em {zone:1445}.",
	-- ["Underwater"] = "Debaixo d'água",
	-- ["West from the fortress to the coast at {area:598}: the Slitherblade Myrmidons, Naga and Sorceresses hold the beach. Pull them one at a time; the Sea Witches and Oracles (34-36) cast from range."] = "A oeste da fortaleza, até a costa em {area:598}: os Mirmidões, Nagas e Feiticeiras Sibilâmina dominam a praia. Puxe um de cada vez; as Bruxas do Mar e Oráculos (34-36) lançam feitiços à distância.",
	-- ["West of the post, the Maraudine centaurs hold the {area:607}. Every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Maraudine (36-39) in the valley: the Magram's village in the south-east has the same drops, but its Necromancers (42-43) and Guardians (39-41) are well above you."] = "A oeste do posto, os centauros Maraudinos ocupam {area:607}. Todo Maraudino pode deixar cair {item:254432} e uma orelha para {quest:1366}, de {npc:5395}. Fique com os Maraudinos (36-39) no vale: a aldeia dos Magram, no sudeste, tem os mesmos saques, mas os Necromantes (42-43) e Guardiões (39-41) de lá estão bem acima do seu nível.",
	-- ["West of the post, the Maraudine centaurs hold the {area:607}; every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Scouts and Wranglers (36-38) at the valley's eastern edge; the Maulers and Windchasers (38-39) a little further in are up to two over you at 37: pull them one at a time.\nCareful: {npc:5402} and the Rock Worms (41-42, elite) hold the valley's north-western end with the Khan Guards and Marauders (39-40), and the Magram's village in the south-east has Necromancers (42-43): keep east of the arrow."] = "A oeste do posto, os centauros Maraudinos dominam {area:607}; todo Maraudino pode deixar cair um {item:254432} e uma orelha para a {quest:1366} de {npc:5395}. Fique com os Batedores e Laçadores (36-38) na borda leste do vale; os Espancadores e Persegue-ventos (38-39) um pouco mais para dentro estão até dois níveis acima de você no 37: puxe um de cada vez.\nCuidado: {npc:5402} e os Vermes Rochosos (41-42, elite) dominam a ponta noroeste do vale com os Guardas do Khan e Saqueadores (39-40), e a aldeia dos Magram no sudeste tem Necromantes (42-43): fique a leste da seta.",
	-- ["West to Shadowprey."] = "A oeste, até Pescassombra.",
	-- ["Zeppelin to {zone:1454}"] = "Zepelim para {zone:1454}",
	-- ["for {npc:4485} in {zone:1454}, at the end of this guide"] = "para {npc:4485}, em {zone:1454}, no fim deste guia",
	-- ["grind on {npc:4341}"] = "mate {npc:4341} até subir",
	-- ["grind on {npc:4362}"] = "mate {npc:4362} até subir",
	-- ["grind on {npc:4377}"] = "mate {npc:4377} até subir",
	-- ["{area:496}: kill these as you meet them"] = "{area:496}: vá matando estes pelo caminho",
	-- ["{item:14523}, on the {object:176581}"] = "{item:14523}, no {object:176581}",
	-- ["{npc:11624} and {npc:12340} stand in the village."] = "{npc:11624} e {npc:12340} ficam na aldeia.",
	-- ["{npc:11624} stands in the village."] = "{npc:11624} fica na aldeia.",
	-- ["{npc:11624}: the {quest:5381}, at {area:599} later on this visit"] = "{npc:11624}: {quest:5381}, na {area:599}, mais adiante nesta visita",
	-- ["{npc:11626}'s caravan stops on the road at the edge of {area:602}. Escort it east past the coven; demons attack it twice."] = "A caravana de {npc:11626} para na estrada na borda do {area:602}. Escolte-a para leste passando o conciliábulo; demônios a atacam duas vezes.",
	-- ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: The scripted groups are linked and only appear during the escort, so you cannot clear them in advance or pull them one at a time. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} está presa no acampamento Maraudino, na ponta oeste do vale; liberte-a e escolte-a para fora, a leste do vale.\nCuidado: os grupos da escolta vêm juntos e só aparecem durante ela, então não dá para limpar antes nem puxar um de cada vez. Limpar os centauros comuns do caminho antes de começar ajuda.",
	-- ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} está presa no acampamento Maraudino na ponta oeste do vale; liberte-a e escolte-a para fora do vale a leste.\nCuidado: seis centauros atacam durante a escolta, e não dá para limpá-los antes: eles só aparecem durante a escolta e vêm juntos. Nas gravações dos jogadores, 14 das 30 pessoas que a pegaram falharam pelo menos uma vez. Traga um amigo, ou pule se estiver sozinho. Limpar os centauros comuns do caminho antes de começar ajuda.",
	-- ["{npc:12340}: the Slitherblade of Sar'theris Strand, on the way back from {area:599}"] = "{npc:12340}: os Lâminas Serpeantes da Praia de Sar'theris, na volta da {area:599}",
	-- ["{npc:3354}, {object:172958}: for {area:720}, later in this guide (offered from level 30)"] = "{npc:3354}, {object:172958}: para {area:720}, mais adiante neste guia (oferecida a partir do nível 30)",
	-- ["{npc:3391} waits upstairs in the house by the flight master; {npc:3446} stands below it, towards the docks."] = "{npc:3391} espera no andar de cima da casa junto ao mestre de voo; {npc:3446} fica no andar de baixo, rumo às docas.",
	-- ["{npc:3391}'s next errand takes you to {area:35}, off this part of the route: leave it."] = "A próxima tarefa de {npc:3391} leva você a {area:35}, fora desta parte da rota: deixe de lado.",
	-- ["{npc:3391}: for {npc:4631} in {area:35}, on the first {area:35} stop of 40-50"] = "{npc:3391}: para {npc:4631}, em {area:35}, na primeira parada em {area:35} do guia 40-50",
	-- ["{npc:3412}, in the {object:172958} beside {npc:4485}: {quest:2841}, if you ran {area:133}"] = "{npc:3412}, em {object:172958}, ao lado de {npc:4485}: {quest:2841}, se você fez {area:133}",
	-- ["{npc:3428} stands beside the Crossroads flight master."] = "{npc:3428} fica ao lado do mestre de voo da Encruzilhada.",
	-- ["{npc:3446} stands below Gazlowe's house by the flight master, towards the docks."] = "{npc:3446} fica no andar de baixo da casa de Gazlowe, junto ao mestre de voo, rumo às docas.",
	-- ["{npc:4983} waits in the {area:2302} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out."] = "{npc:4983} espera no {area:2302} a leste da aldeia. Siga-o até Reethe e mantenha-o vivo na luta que começa.",
	-- ["{npc:5395} and {npc:5412} stand in the post just west of {npc:11596}'s camp."] = "{npc:5395} e {npc:5412} ficam no posto logo a oeste do acampamento de {npc:11596}.",
	-- ["{npc:5395}: his {quest:1366}, from the same Maraudine"] = "{npc:5395}: a {quest:1366} dele, dos mesmos Maraudinos",
	-- ["{npc:5395}: his {quest:1366}, from the same Maraudine as Gurda's totems"] = "{npc:5395}: a {quest:1366} dele, dos mesmos Maraudinos dos totens de Gurda",
	-- ["{npc:6019}: the ghost-o-plasm, after {area:602} at the end of this visit"] = "{npc:6019}: o fantasmoplasma, depois de {area:602}, no fim desta visita",
	-- ["{npc:6791}: the last guide binds here, so this usually ticks at once"] = "{npc:6791}: o guia anterior vincula você aqui, então isto costuma ser marcado na hora",
	-- ["{quest:1111}, on the docks"] = "{quest:1111}, nas docas",
	-- ["{zone:1443}'s last quests and Alterac are 38-41. Below 37.5? Keep killing the Mirefin murlocs along the north-east coast, past {area:502}, until level 37.5. Or, with a group, run the {area:1316} dungeon or the {area:796} dungeon (Armory) instead."] = "As últimas missões de {zone:1443} e Alterac são de nível 38-41. Abaixo de 37.5? Continue matando os murlocs Lamapina na costa nordeste, passando por {area:502}, até o nível 37.5. Ou, em grupo, faça a masmorra {area:1316} ou a masmorra {area:796} (Arsenal).",
	-- ["{zone:1443}'s last quests and Alterac are 38-41. Still below 37.5 after Brackenwall's hand-ins? The Darkmist spiders and Lurkers (35-38) by the cavern north-west of the village are the closest: kill them until level 37.5."] = "As últimas missões de {zone:1443} e Alterac são de nível 38-41. Ainda abaixo de 37.5 depois das entregas de Muralha Verde? As aranhas e Tocaieiras Névoa Negra (35-38) perto da caverna a noroeste da aldeia são as mais próximas: mate-as até o nível 37.5.",
	-- ["{zone:1443}'s last quests are 36-39. Still below 36 after Brackenwall's hand-ins? The Drywallow Crocolisks (35-36) along the river east of the village are the closest at your level: kill them until level 36."] = "As últimas missões de {zone:1443} são de nível 36-39. Ainda abaixo do 36 depois das entregas na Muralha Verde? Os Crocolíscos Secâmoro (35-36) ao longo do rio a leste da aldeia são os mais próximos do seu nível: mate-os até o nível 36.",
	-- ["{zone:1454} flight master"] = "Mestre de voo de {zone:1454}",
	-- ["{zone:1456} flight master"] = "Mestre de voo de {zone:1456}",
}
