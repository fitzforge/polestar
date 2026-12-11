-- German (deDE): the guide forever/horde/30-40/04-dustwallow-marsh (forever/horde/30-40/04-dustwallow-marsh.guide).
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

	-- Step 2: Orgrimmar
	-- {zone:1454} Orgrimmar · {zone:1445} Dustwallow Marsh
	["The {zone:1454} and Crossroads stops are on the way for players coming from the previous guide; opened with none of its quests in the log, the guide starts in {zone:1445}."] = "Die Stopps in {zone:1454} und am Crossroads liegen auf dem Weg für Spieler aus dem vorherigen Guide; ohne eine seiner Quests im Questlog geöffnet, beginnt der Guide in {zone:1445}.",
	-- {zone:1454} Orgrimmar
	["The middle of {zone:1454}"] = "Die Mitte von {zone:1454}",

	-- Step 3: Orgrimmar
	-- {item:3713} Soothing Spices
	["{item:3713}, for \"Swamp Eye\" Jarl"] = "{item:3713}, für Sumpfauge Jarl",
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {area:720} Fray Island
	["{npc:3354}, {object:172958}: for {area:720}, later in this guide (offered from level 30)"] = "{npc:3354}, {object:172958}: für {area:720}, später in diesem Guide (wird ab Stufe 30 angeboten)",

	-- Step 4: Fly to the Crossroads
	["Fly to the Crossroads"] = "Flieg zum Wegekreuz",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Flugmeister: {zone:1454}",

	-- Step 5: Korran
	-- {npc:3428} Korran
	["{npc:3428} stands beside the Crossroads flight master."] = "{npc:3428} steht neben dem Flugmeister des Wegekreuzes.",
	-- {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["for {npc:4485} in {zone:1454}, at the end of this guide"] = "für {npc:4485} in {zone:1454}, am Ende dieses Guides",

	-- Step 6: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "Flieg nach {area:378}",
	["Crossroads flight master"] = "Flugmeister des Wegekreuzes",

	-- Step 8: Shady Rest Inn
	-- {area:378} Camp Taurajo · {area:403} Shady Rest Inn
	["Head east from {area:378} along the road into the marsh. The burned-out {area:403} stands beside it just past the border; the shield, the badge and the hoofprints are in and beside the ruin."] = "Geh von {area:378} entlang der Straße nach Osten in den Sumpf. Das ausgebrannte {area:403} steht direkt hinter der Grenze neben ihr; der Schild, das Abzeichen und die Hufspuren sind in und neben der Ruine.",

	-- Step 10: Brackenwall Village
	["Take the road north at the fork to the ogre village of Brackenwall."] = "Nimm an der Gabelung die Straße nach Norden zum Ogerdorf Brackenwall.",
	-- {npc:4503} Mudcrush Durtfeet
	["{npc:4503}, at the south edge of the village where the road comes in"] = "{npc:4503}, am Südrand des Dorfs, wo die Straße hereinkommt",

	-- Step 11: Stinky Ignatz
	["Stinky Ignatz"] = "Stinki Ignatz",
	-- {area:502} Witch Hill · {area:392} Ratchet · {area:720} Fray Island
	-- was: ["Head north to {area:502}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it."] = "Geh nach Norden zum {area:502}. Stinki steht am Fuß des Hügels; eskortiere ihn, während er Sumpfbohnenblätter direkt südlich davon sammelt."
	["Head north to {area:502}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it. Warriors hand this in at {area:392} on the {area:720} stop."] = "",

	-- Step 12: Mirefin murlocs
	["Mirefin murlocs"] = "Murlocs der Schlammflossen",
	-- {area:502} Witch Hill
	-- plural, as words: Mirefin Murlocs = {npc:4359} Mirefin Murloc
	["The Mirefin Murlocs and Puddlejumpers (35-36) hold the southern coast east of {area:502}; every kind drops heads. Stay south of the higher Mirefin camps to the north."] = "",

	-- Step 13: Swamp Eye Jarl
	["Swamp Eye Jarl"] = "Sumpfauge Jarl",
	-- {area:497} Swamplight Manor · {area:502} Witch Hill
	["Jarl lives in the {area:497} south-east of {area:502}."] = "Jarl wohnt im {area:497} südöstlich vom {area:502}.",
	-- {object:20985} Loose Dirt
	["{object:20985}, beside the manor"] = "{object:20985}, neben dem Anwesen",
	-- {quest:1218} Soothing Spices · {zone:1454} Orgrimmar
	["{quest:1218}, if you did not buy them in {zone:1454}"] = "{quest:1218}, wenn du sie nicht in {zone:1454} gekauft hast",

	-- Step 14: Brackenwall Village: kill these as you meet them
	-- {area:496} Brackenwall Village
	["{area:496}: kill these as you meet them"] = "{area:496}: Töte diese, wenn sie dir begegnen",
	-- {npc:4380} Darkmist Widow
	-- plural, as words: Darkfang Lurkers = {npc:4411} Darkfang Lurker · Theramore Infiltrators = {npc:4834} Theramore Infiltrator · Darkmist Spiders = {npc:4376} Darkmist Spider
	["Head west back across the marsh. The Darkfang Lurkers (36-37) and Venomspitters (37-38) on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely.\nThe Darkmist Spiders (35-36) hold the outer south-east slope outside the cavern north-west of Brackenwall: stay outside on that slope, clear of the {npc:4380} (40, rare) and deeper Silkspinners (37-39).\nCareful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting.\nCareful: Stealthed spiders in the same area will attack you on sight. Pull single targets from the outer edge."] = "",
	-- plural, as words: Giant Darkfang Spiders = {npc:4415} Giant Darkfang Spider
	["Every Darkfang spider drops them: Lurkers, Spiders, Venomspitters and the Giant Darkfang Spiders"] = "Jede Dunkelfang-Spinne lässt sie fallen: Lurker, Spinnen, Giftspucker und die Riesen-Dunkelfang-Spinnen",
	-- plural, as words: Darkmist Spiders = {npc:4376} Darkmist Spider
	["Darkmist Spiders on the outer slope, away from the Widow"] = "",

	-- Step 15: Brackenwall Village
	-- {npc:4791} Nazeer Bloodpike
	["{npc:4791}: optional because of the level 53-57 Theramore guards and 40-41 threshers"] = "",

	-- Step 16: Questioning Reethe
	-- {npc:4983} Ogron · {area:2302} Quagmire · {npc:5045} Private Hallan
	-- plural, as words: Theramore Skirmishers = {npc:5044} Theramore Skirmisher
	["On the way east, {npc:4983} waits in the {area:2302} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out: {npc:5045} and Theramore Skirmishers (36) join it."] = "Auf dem Weg nach Osten wartet {npc:4983} im Morast ({area:2302}) östlich des Dorfs. Folge ihm zu Reethe und halte ihn im ausbrechenden Kampf am Leben: {npc:5045} und Scharmützler von Theramore (36) greifen ein.",

	-- Step 17: Swamp Eye Jarl
	-- {area:497} Swamplight Manor
	["On east to the {area:497}."] = "Weiter nach Osten zum {area:497}.",
	-- {object:20985} Loose Dirt · {npc:4791} Nazeer Bloodpike
	["{object:20985}, now that {npc:4791} has read the report"] = "{object:20985}, jetzt wo {npc:4791} den Bericht gelesen hat",
	-- {item:3853} Moonsteel Broadsword · {skill:164} Blacksmithing
	["only if you carry a {item:3853} ({skill:164} or the Auction House)"] = "nur, wenn du ein {item:3853} dabeihast ({skill:164} oder Auktionshaus)",

	-- Step 18: The Theramore Docks
	-- {area:513} Theramore Isle · {object:20925} Captain's Footlocker
	-- plural, as words: Young Murk Threshers = {npc:4388} Young Murk Thresher
	["Optional: swim well south-east around {area:513} and come in from open water on the east side of the piers; stay off the piers and well away from the town (its guards are level 53-57). Grab the {object:20925} off the sea floor and swim straight back out, watching for Young Murk Threshers (40-41). Careful: a death there is a long run back from the spirit healer."] = "",
	["Underwater"] = "Unter Wasser",

	-- Step 19: Brackenwall Village
	-- {npc:4503} Mudcrush Durtfeet · {npc:4791} Nazeer Bloodpike · {npc:4926} Krog
	["Head back west to Brackenwall with the head: {npc:4503} stands at the south edge of the village where the road comes in, {npc:4791} and {npc:4926} in the village."] = "Geh mit dem Kopf zurück nach Westen nach Brackenwall: {npc:4503} steht am Südrand des Dorfes, wo die Straße hereinkommt, {npc:4791} und {npc:4926} im Dorf.",
	-- {npc:2519} Kin'weelay · {object:3202} Grom'gol (no name in this language: may be words) · {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows
	["For {npc:2519} at {object:3202}, in the {zone:1434} & {zone:1435} guide"] = "Für {npc:2519} bei {object:3202}, im Guide für {zone:1434} & {zone:1435}",

	-- Step 20: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "Flieg nach {area:392}",
	-- {area:496} Brackenwall Village
	["{area:496} flight master"] = "Flugmeister von {area:496}",

	-- Step 21: Ratchet
	-- {npc:3446} Mebok Mizzyrix
	["{npc:3446} stands below Gazlowe's house by the flight master, towards the docks."] = "{npc:3446} steht unterhalb von Gazlowes Haus beim Flugmeister, in Richtung der Docks.",

	-- Step 22: The Affray
	-- {area:392} Ratchet · {area:720} Fray Island · {npc:6236} Klannoc Macleod · {npc:6238} Big Will
	["Head south along the coast from {area:392} to {area:720}. {npc:6236} stands by the arena: step on the grate to start the fight; the challengers come one at a time, then {npc:6238} (33)."] = "Geh von {area:392} an der Küste nach Süden zu {area:720}. {npc:6236} steht an der Arena: Betritt das Gitter, um den Kampf zu beginnen; die Herausforderer kommen einzeln, dann {npc:6238} (33).",

	-- Step 23: Fly to Shadowprey Village
	-- {area:2408} Shadowprey Village
	["Fly to {area:2408}"] = "Flieg nach {area:2408}",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Flugmeister in {area:392}",

	-- Step 25: Shadowprey Village
	-- {npc:11624} Taiga Wisemane · {npc:12340} Drulzegar Skraghook
	["{npc:11624} and {npc:12340} stand in the village. Bind your Hearthstone at the inn: it brings you back here at the end of the visit."] = "",
	-- {npc:12340} Drulzegar Skraghook
	["{npc:12340}: the Slitherblade of Sar'theris Strand"] = "",
	-- {npc:11624} Taiga Wisemane · {quest:5381} Hand of Iruxos · {area:599} Thunder Axe Fortress
	-- was: ["{npc:11624}: the {quest:5381}, at {area:599} later on this visit"] = "{npc:11624}: {quest:5381}, später bei diesem Besuch in {area:599}"
	["{npc:11624}: the {quest:5381}, at {area:599}"] = "",

	-- Step 26: Aka'rai
	-- {npc:268705} Aka'rai · {area:2408} Shadowprey Village · {area:603} Sargeron
	["{npc:268705} stands by the path out of {area:2408}, on your way east: her Hatefury satyrs are at {area:603} on the northern loop."] = "",

	-- Step 27: Melizza Brimbuzzle
	-- {area:607} Valley of Spears · {npc:12277} Melizza Brimbuzzle
	-- was: ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} wird im Lager der Maraudine am Westende des Tals festgehalten; befreie sie und eskortiere sie nach Osten aus dem Tal.\nVorsicht: Während der Eskorte greifen sechs Zentauren an, und du kannst sie nicht vorher wegräumen: Sie erscheinen nur während der Eskorte und kommen gemeinsam. In den Aufzeichnungen der Spieler sind 14 von 30, die sie angenommen haben, mindestens einmal gescheitert. Nimm einen Freund mit oder überspring sie, wenn du allein bist. Die normalen Zentauren auf dem Weg vorher wegzuräumen hilft."
	["North-east into the {area:607}. {npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "",

	-- Step 28: Hornizz Brimbuzzle
	-- {npc:6019} Hornizz Brimbuzzle · {area:596} Kodo Graveyard
	["{npc:6019} waits at the goblin camp on the west side of the {area:596}."] = "{npc:6019} wartet im Goblinlager auf der Westseite des Friedhofs ({area:596}).",
	-- {npc:6019} Hornizz Brimbuzzle
	["{npc:6019}: the ghost-o-plasm, on the southern loop"] = "",

	-- Step 29: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {npc:11259} Nataka Longhorn · {npc:5395} Felgur Twocuts · {npc:5412} Gurda Wildmane
	["East along the road to {area:597}. {npc:11259} stands up on the rise; {npc:5395} and {npc:5412} stand side by side in the post."] = "",
	-- {npc:11259} Nataka Longhorn · {quest:5361} Family Tree · {area:484} Freewind Post
	["{npc:11259}: {quest:5361} from {area:484}"] = "",
	-- {npc:11259} Nataka Longhorn · {quest:5386} Catch of the Day
	["{npc:11259}: {quest:5386}, picked up on the Shadowprey stop"] = "",
	-- {npc:5395} Felgur Twocuts · {quest:1365} Khan Dez'hepah · {area:609} Kolkar Village
	["{npc:5395}: {quest:1365} at {area:609}, next"] = "",
	-- {npc:5412} Gurda Wildmane
	["{npc:5412}: totems drop from the Magram centaurs on the southern loop"] = "",

	-- Step 30: Ghost Walker Post: The Corrupter
	-- {npc:4498} Maurin Bonesplitter · {zone:1443} Desolace · {area:598} Sar'theris Strand
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["If you did not take {npc:4498}'s next Corrupter quest on the earlier {zone:1443} visit, pick it up now for the Slitherblade Oracles along {area:598}."] = "",
	-- {npc:4498} Maurin Bonesplitter · {item:6442} Oracle Crystal
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["{npc:4498}: {item:6442} from Slitherblade Oracles"] = "",

	-- Step 31: Kormek's Hut
	-- {area:2407} Kormek's Hut · {npc:11438} Bibbly F'utzbuckle · {object:176751} Kodo Bones · {area:596} Kodo Graveyard
	["North-east up the road to {area:2407}: {npc:11438} stands outside the hut. His ten {object:176751} lie in the {area:596}, picked up on the way back on the southern loop."] = "",

	-- Step 32: Thunder Axe Fortress
	-- {area:599} Thunder Axe Fortress · {item:14523} Demon Pick · {object:176581} Hand of Iruxos Crystal · {npc:11876} Demon Spirit · {item:13542} Demon Box
	-- was: ["North up the road to {area:599}. Clear the middle of the largest building, then use the {item:14523} on the red {object:176581} there. A {npc:11876} (37) comes out: kill it for the {item:13542}. The Burning Blade around it are well under you now."] = "Geh die Straße nach Norden hinauf zur {area:599}. Räum die Mitte des größten Gebäudes, dann benutze die {item:14523} am roten {object:176581} dort. Ein {npc:11876} (37) kommt heraus: Töte ihn für den {item:13542}. Die Brennende Klinge drumherum ist jetzt deutlich unter deiner Stufe."
	["North up the road to {area:599}. Clear the middle of the largest building, then use the {item:14523} on the red {object:176581} there. A {npc:11876} (37) comes out: kill it for the {item:13542}."] = "",
	-- {item:14523} Demon Pick · {object:176581} Hand of Iruxos Crystal
	["{item:14523}, on the {object:176581}"] = "{item:14523}, am {object:176581}",

	-- Step 33: Sargeron
	-- {area:599} Thunder Axe Fortress · {area:603} Sargeron
	-- was: ["East from the fortress to {area:603}, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind."] = "Von der Festung nach Osten bis {area:603}, die Ruinen der Hatefury-Satyrn im Nordosten (32-33, jetzt deutlich unter dir): zwei von jeder Art."
	["East from {area:599} to {area:603}, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind."] = "",

	-- Step 34: Khan Dez'hepah
	-- {area:609} Kolkar Village · {quest:1365} Khan Dez'hepah
	-- plural, as words: Kolkar Battle Lords = {npc:4636} Kolkar Battle Lord
	["South to {area:609}. {quest:1365} (35) walks among the tents on the east side with Kolkar Battle Lords (32-33): clear around him, then pull him alone."] = "",

	-- Step 35: Ethel Rethor
	-- {npc:11863} Azore Aldamort · {area:2405} Ethel Rethor · {quest:6027} Book of the Ancients · {area:2406} Ranazjar Isle · {area:598} Sar'theris Strand
	["West to {npc:11863}'s tower at {area:2405}: take his {quest:6027} for {area:2406}, right off the northern tip of {area:598}."] = "",

	-- Step 36: Sar'theris Strand and Ranazjar Isle
	-- {area:598} Sar'theris Strand · {area:2406} Ranazjar Isle
	["{area:598} and {area:2406}"] = "",
	-- {area:598} Sar'theris Strand · {area:2406} Ranazjar Isle · {npc:4498} Maurin Bonesplitter · {item:6442} Oracle Crystal · {object:177673} Serpent Statue · {npc:12369} Lord Kragaru · {quest:6027} Book of the Ancients
	-- plural, as words: Slitherblade Myrmidons = {npc:4714} Slitherblade Myrmidon · Deepstrider Searchers = {npc:4687} Deepstrider Searcher · Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["North-west to the coast at {area:598}: kill the Slitherblade Myrmidons, Naga and Sorceresses (34-36) along the beach (inland from the Deepstrider Searchers along the water), then swim out to {area:2406} off its northern tip. Kill Slitherblade Oracles (34-35) around the northern cove for {npc:4498}'s {item:6442}, and click the {object:177673} on the isle to summon {npc:12369} (38) for the {quest:6027}."] = "",
	-- {item:6442} Oracle Crystal
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["{item:6442}, from Slitherblade Oracles"] = "",
	-- {item:15766} Gem of the Serpent · {object:177673} Serpent Statue · {area:2406} Ranazjar Isle
	["{item:15766}, at the {object:177673} on {area:2406}"] = "",
	-- {quest:6027} Book of the Ancients · {npc:12369} Lord Kragaru · {object:177673} Serpent Statue
	["{quest:6027}, from {npc:12369} at the {object:177673}"] = "",

	-- Step 37: Ethel Rethor
	-- {npc:11863} Azore Aldamort
	["South down the coast back to {npc:11863}'s tower."] = "",

	-- Step 38: Shadowprey Village
	-- {npc:268705} Aka'rai · {npc:11624} Taiga Wisemane · {area:602} Mannoroc Coven · {npc:12340} Drulzegar Skraghook · {npc:11317} Jinar'Zillen · {item:13546} Bloodbelly Fish · {npc:11259} Nataka Longhorn
	["South down the coast to Shadowprey: {npc:268705} first on the path into the village; {npc:11624} takes the box and sends you to {area:602}; {npc:12340} takes the naga; {npc:11317} on the piers gives you two {item:13546} for {npc:11259} (either buy them from him or trade shellfish from the traps off the pier)."] = "",
	-- {npc:11317} Jinar'Zillen
	["{npc:11317}, on the Shadowprey pier"] = "",

	-- Step 39: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {area:602} Mannoroc Coven
	["East along the road to {area:597} on your way to {area:602}."] = "",
	-- {npc:5395} Felgur Twocuts · {quest:1366} Centaur Bounty
	["{npc:5395}: {quest:1366}, from the Magram centaurs next"] = "",

	-- Step 40: Ghost Walker Post: The Corrupter
	-- {item:6442} Oracle Crystal · {npc:4498} Maurin Bonesplitter · {npc:5641} Takata Steelblade
	["If you already handed the {item:6442} to {npc:4498}, take his follow-up for {npc:5641} beside him."] = "",

	-- Step 41: Valley of Spears
	-- {area:607} Valley of Spears · {item:254432} Carved Centaur Totem · {npc:5395} Felgur Twocuts · {quest:1366} Centaur Bounty · {npc:5402} Khan Hratha
	-- plural, as words: Rock Worms = {npc:11788} Rock Worm
	-- was: ["West of the post, the Maraudine centaurs hold the {area:607}; every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Scouts and Wranglers (36-38) at the valley's eastern edge; the Maulers and Windchasers (38-39) a little further in are up to two over you at 37: pull them one at a time.\nCareful: {npc:5402} and the Rock Worms (41-42, elite) hold the valley's north-western end with the Khan Guards and Marauders (39-40), and the Magram's village in the south-east has Necromancers (42-43): keep east of the arrow."] = "Westlich des Postens halten die Zentauren der Maraudine das {area:607}; jeder Maraudine kann ein {item:254432} und ein Ohr für {quest:1366} von {npc:5395} fallen lassen. Bleib bei den Spähern und Treibern (36-38) am Ostrand des Tals; die Zerfleischer und Windjäger (38-39) etwas weiter drinnen sind mit Stufe 37 bis zu zwei Stufen über dir: Zieh sie einzeln.\nVorsicht: {npc:5402} und die Felswürmer (41-42, Elite) halten das nordwestliche Ende des Tals mit den Khanwachen und Plünderern (39-40), und das Dorf der Magram im Südosten hat Nekromanten (42-43): Bleib östlich des Pfeils."
	["West of Ghost Walker Post, the Maraudine centaurs hold the {area:607}; every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Scouts and Wranglers (36-38) at the valley's eastern edge; pull the Maulers and Windchasers (38-39) one at a time.\nCareful: {npc:5402} and the Rock Worms (41-42, elite) hold the valley's north-western end with the Khan Guards and Marauders (39-40), and the Magram's village in the south-east has Necromancers (42-43): keep east of the arrow."] = "",

	-- Step 42: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {area:602} Mannoroc Coven
	["Back east to {area:597} to hand in the ears and totems before heading south to {area:602}."] = "",

	-- Step 43: Kodo Graveyard
	-- {area:596} Kodo Graveyard · {object:176751} Kodo Bones
	["South-west to the {area:596}: pick up ten {object:176751} from the skeletons (leave the glowing Kodo Skulls alone)."] = "",
	-- {object:176751} Kodo Bones
	["{object:176751} on the ground"] = "",

	-- Step 44: Kormek's Hut
	-- {npc:11438} Bibbly F'utzbuckle · {area:2407} Kormek's Hut
	["Short walk north-east to {npc:11438} at {area:2407}."] = "",

	-- Step 45: Portals of the Legion
	-- {area:602} Mannoroc Coven · {item:14547} Hand of Iruxos · {npc:11937} Demon Portal Guardian
	-- plural, as words: Burning Blade Summoners = {npc:4668} Burning Blade Summoner
	-- was: ["The {item:14547} opens the six portals' rings, and each releases a {npc:11937} (38-39). Infernals, Doomguards and Burning Blade Summoners patrol near many portals and can join the fight."] = "Das {item:14547} öffnet die Ringe der sechs Portale, und jedes gibt einen {npc:11937} (38-39) frei. Infernale, Verdammniswachen und Feuerklingen-Beschwörer patrouillieren nahe vieler Portale und können in den Kampf eingreifen."
	["South to {area:602}. The {item:14547} opens the six portals' rings, and each releases a {npc:11937} (38-39). Infernals, Doomguards and Burning Blade Summoners patrol near many portals and can join the fight."] = "",

	-- Step 46: The Valley of Bones
	-- {area:2657} Valley of Bones
	["The {area:2657}"] = "Das {area:2657}",
	-- {area:2657} Valley of Bones · {zone:1443} Desolace · {item:15848} Crate of Ghost Magnets
	-- plural, as words: Magrami Spectres = {npc:11560} Magrami Spectre · Magram Necrokhans = {npc:253274} Magram Necrokhan
	-- was: ["South-east of the coven, the bone fields of the {area:2657}, where Undead Ravagers roam, at {zone:1443}'s southern edge: keep south of the Magram's village on the way. Use the {item:15848} at the arrow to draw the Magrami Spectres (38-39): they come in numbers, so fight them with your back to the valley's edge. They drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "Südöstlich des Zirkels liegen die Knochenfelder des {area:2657}, wo Untote Verheerer umherstreifen, am Südrand von {zone:1443}: Bleib unterwegs südlich des Dorfs der Magram. Benutze die {item:15848} am Pfeil, um die Magrami-Gespenster (38-39) anzulocken: Sie kommen in Scharen, also kämpf mit dem Rücken zum Rand des Tals. Sie lassen das Ghost-o-Plasma fallen.\nVorsicht: Nekrokhane und Leichenfresser der Magram (45, Elite) laufen über die Knochenfelder direkt westlich des Pfeils, weit über deiner Stufe: Benutze die Kiste am Pfeil, auf der Ostseite des Tals, und zieh die Gespenster von ihnen weg."
	["South-east of the coven, the bone fields of the {area:2657}, at {zone:1443}'s southern edge: keep south of the Magram's village on the way. Use the {item:15848} at the arrow to draw the Magrami Spectres (38-39): they come in numbers, so fight them with your back to the valley's edge. They drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "",

	-- Step 47: Hornizz Brimbuzzle
	-- {area:596} Kodo Graveyard · {area:602} Mannoroc Coven
	["North-west to the goblin camp on the west side of the {area:596}, back past {area:602}: keep west of the Magram's village."] = "Geh nach Nordwesten zum Goblinlager auf der Westseite des Friedhofs ({area:596}), zurück am {area:602} vorbei: Bleib westlich des Dorfs der Magram.",

	-- Step 48: Shadowprey
	["Shadowprey"] = "Shadowprey",
	["Hearth to Shadowprey: you bound it on your arrival here."] = "",

	-- Step 49: Thunder Bluff
	-- {area:2408} Shadowprey Village · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {zone:1454} Orgrimmar
	["Fly from {area:2408} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to {zone:1454} from there."] = "Flieg von {area:2408} nach {area:1638} und lerne bei {npc:3033} auf {area:1639}; flieg von dort weiter nach {zone:1454}.",

	-- Step 50: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "Flieg nach {area:1637}",
	-- {area:2408} Shadowprey Village
	["{area:2408} flight master"] = "Flugmeister: {area:2408}",

	-- Step 51: Back to Orgrimmar
	-- {area:1637} Orgrimmar
	["Back to {area:1637}"] = "Zurück nach {area:1637}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Flugmeister von {zone:1456}",

	-- Step 52: Belgrom Rockmaul
	-- {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor
	["{npc:4485} stands in the {object:172958}."] = "{npc:4485} steht im {object:172958}.",

	-- Step 53: Nogg
	-- {npc:3412} Nogg · {object:172958} Valley of Honor · {npc:4485} Belgrom Rockmaul · {quest:2841} Rig Wars · {area:133} Gnomeregan
	["{npc:3412}'s workshop is in the {object:172958} beside {npc:4485}: hand in {quest:2841} if you ran {area:133}."] = "Die Werkstatt von {npc:3412} ist im {object:172958} neben {npc:4485}: Gib {quest:2841} ab, wenn du {area:133} gemacht hast.",

	-- Step 54: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "Lehrer in {zone:1454}",
	-- {zone:1458} Undercity
	["Train while you are in the city; everyone else trains in the {zone:1458}, next."] = "Lerne, solange du in der Stadt bist; alle anderen lernen als Nächstes in der {zone:1458}.",
	-- {zone:1458} Undercity
	["The next guide takes the {zone:1458} zeppelin from the tower outside the main gate."] = "Der nächste Guide nimmt den Zeppelin der {zone:1458} vom Turm vor dem Haupttor.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north along the coast to {area:392}'s flight master."] = "Zurück an der Küste nach Norden zum Flugmeister in {area:392}.",
	-- ["Darkfang spiders"] = "Dunkelzahnspinnen",
	-- ["Darkmist cavern"] = "Höhle der Darkmist",
	-- ["Drywallow Crocolisks"] = "Staubsuhlerkrokilisken",
	-- ["East along the road to {area:597}; {npc:5412} stands beside {npc:5395}."] = "Geh die Straße entlang nach Osten zum {area:597}; {npc:5412} steht neben {npc:5395}.",
	-- ["East from the fortress to {area:603}, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind."] = "Von der Festung nach Osten bis {area:603}, die Ruinen der Hatefury-Satyrn im Nordosten (32-33, jetzt deutlich unter dir): zwei von jeder Art.",
	-- ["Fly to {area:2408} from the flight master you are next to: {area:392}'s, or Brackenwall's if you had no errand in {area:392}."] = "Flieg nach {area:2408} vom Flugmeister, bei dem du gerade bist: dem in {area:392} oder dem in Brackenwall, falls du in {area:392} nichts zu erledigen hattest.",
	-- ["For {npc:2519} at {object:3202}, in forever/horde/40-50/01-stranglethorn-vale"] = "Für {npc:2519} bei {object:3202}, in forever/horde/40-50/01-stranglethorn-vale",
	-- ["For {npc:2519} at {object:3202}, in the next guide"] = "Für {npc:2519} in {object:3202}, im nächsten Guide",
	-- ["Head back west to Brackenwall with the head."] = "Geh mit dem Kopf zurück nach Westen nach Brackenwall.",
	-- ["Head back west to Brackenwall with the head: {npc:4503} stands at the south edge of the village where the road comes in, {npc:4791} in the village."] = "Geh mit dem Kopf zurück nach Westen nach Brackenwall: {npc:4503} steht am Südrand des Dorfes, wo die Straße hereinkommt, {npc:4791} im Dorf.",
	-- ["Head east back to the {area:497}."] = "Geh nach Osten zurück zum {area:497}.",
	-- ["Head east to {area:602}. Use the Rod of Banishing by each demon portal to close six of them."] = "Geh nach Osten zu {area:602}. Benutze den Rod of Banishing an jedem Dämonenportal, um sechs davon zu schließen.",
	-- ["Head east to {area:602}. With the {quest:5381} from {npc:11624} in your bags, open a demon portal's ring: a {npc:11937} (38-39) comes out; kill it to close that portal. Six portals. Careful: Infernals, Doomguards and Burning Blade Summoners walk close by many portals and may join in; kill nearby mobs first or drag the guardian away, for example toward the coven's central lake."] = "Geh nach Osten zum {area:602}. Mit der {quest:5381} von {npc:11624} in deinen Taschen öffne den Ring eines Dämonenportals: Ein {npc:11937} (38-39) kommt heraus; töte ihn, um das Portal zu schließen. Sechs Portale. Vorsicht: Höllenbestien, Verdammniswachen und Beschwörer der Brennenden Klinge laufen nahe an vielen Portalen umher und können eingreifen; töte nahe Mobs zuerst oder zieh den Wächter weg, zum Beispiel Richtung des zentralen Sees des Zirkels.",
	-- ["Head north to {area:502}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it."] = "Geh nach Norden zum {area:502}. Stinki steht am Fuß des Hügels; eskortiere ihn, während er Sumpfbohnenblätter direkt südlich davon sammelt.",
	-- ["Head north to {npc:5412} at {area:597}."] = "Geh nach Norden zu {npc:5412} bei {area:597}.",
	-- ["Head north up the road to the hut by the road north of the graveyard."] = "Geh die Straße nach Norden zur Hütte an der Straße nördlich des Friedhofs.",
	-- ["Head north-east to the {area:607}. {npc:12277} is held in the Maraudine centaur camp; free her and escort her out east of the valley."] = "Geh nach Nordosten zum {area:607}. {npc:12277} wird im Lager der Maraudine-Zentauren festgehalten; befreie sie und eskortiere sie östlich aus dem Tal.",
	-- ["Head on south-west to Shadowprey."] = "Geh weiter nach Südwesten zur Schattenbeute.",
	-- ["Head south from {area:2405} into the {area:607}. The Maraudine Scouts, Wranglers, Maulers, Windchasers and Marauders (36-39) drop the {quest:93225}."] = "Geh von {area:2405} nach Süden ins {area:607}. Die Späher, Treiber, Zermalmer, Windjäger und Marodeure der Maraudine (36-39) lassen {quest:93225} fallen.",
	-- ["Head south-east from the coven to the bone fields of the {area:2657}, where Undead Ravagers roam. At the far south-east, use the {item:15848} to draw the Magrami Spectres: they drop the ghost-o-plasm."] = "Geh vom Hexenzirkel nach Südosten zu den Knochenfeldern des {area:2657}, wo Untote Verheerer umherstreifen. Benutze ganz im Südosten {item:15848}, um die Schreckgespenster der Magram anzulocken: Sie lassen das Geisterplasma fallen.",
	-- ["Head south-east to the bone fields of the {area:2657}, where Undead Ravagers roam, at {zone:1443}'s southern edge. Use the {item:15848} at the arrow to draw the Magrami Spectres: they drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "Geh nach Südosten zu den Knochenfeldern des {area:2657}, wo Untote Verwüster umherstreifen, am Südrand von {zone:1443}. Benutze die {item:15848} am Pfeil, um die Magrami-Gespenster anzulocken: Sie lassen das Ghost-o-Plasma fallen.\nVorsicht: Nekrokhane und Leichenfresser der Magram (45, Elite) laufen über die Knochenfelder direkt westlich des Pfeils, weit über deiner Stufe: Benutze die Kiste am Pfeil, auf der Ostseite des Tals, und zieh die Gespenster von ihnen weg.",
	-- ["Head west back across the marsh. The Darkfang Lurkers (36-37) and Venomspitters (37-38) on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely.\nThe Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes. Work its outer edge, where the Spiders and Recluses (35-37) stand: the Lurkers and Silkspinners (37-39) deeper in are two or three over you.\nCareful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting.\nCareful: Stealthed spiders in the same area will attack you on sight.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "Geh nach Westen zurück über den Sumpf. Die Dunkelzahnlauerer (36-37) und Giftspucker (37-38) auf den Kämmen nördlich von Brackenwall lassen die Giftbeutel fallen. Spitzel von Theramore (35-36) schleichen durch dieselben Wälder: Sie sind getarnt, also sieh genau hin.\nDie Graunebelspinnen schwärmen am Höhleneingang nordwestlich von Brackenwall; jede Art lässt Augen fallen. Arbeite dich am äußeren Rand entlang, wo die Spinnen und Einsiedler (35-37) stehen: Die Lauerer und Seidenspinner (37-39) weiter drinnen sind zwei oder drei Stufen über dir.\nVorsicht: Dunkelzahnlauerer (Stufe 36-37) benutzen Schleichen, um außerhalb des Kampfes getarnt zu bleiben, und wirken im Kampf Gift.\nVorsicht: Getarnte Spinnen im selben Gebiet greifen dich auf Sicht an.\nVorsicht: Graunebellauerer bewegen sich getarnt und benutzen im Kampf Gift. Die Spinnen stehen dicht beieinander, daher sind Adds häufig; einzelne Ziele vom äußeren Rand zu ziehen verringert sie.",
	-- ["Head west back across the marsh. The Darkfang Venomspitters on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely."] = "Geh westlich zurück durch den Sumpf. Die Dunkelzahngiftspucker auf den Kämmen nördlich von Brackenwall lassen die Giftdrüsen fallen. Spitzel von Theramore (35-36) schleichen durch dieselben Wälder: Sie sind getarnt, sieh also genau hin.",
	-- ["Head west back across the marsh. The Darkfang Venomspitters on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely.\nThe Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes.\nCareful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting.\nCareful: Stealthed spiders in the same area will attack you on sight.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "Geh nach Westen zurück über den Sumpf. Die Giftspucker der Darkfang auf den Kämmen nördlich von Brackenwall lassen die Giftbeutel fallen. Infiltratoren von Theramore (35-36) schleichen durch dieselben Wälder: Sie sind getarnt, also sieh genau hin.\nDie Spinnen der Darkmist schwärmen am Höhleneingang nordwestlich von Brackenwall; jede Art lässt Augen fallen.\nVorsicht: Darkfang-Lauerer (Stufe 36-37) benutzen Schleichen, um außerhalb des Kampfes getarnt zu bleiben, und wirken im Kampf Gift.\nVorsicht: Getarnte Spinnen im selben Gebiet greifen dich auf Sicht an.\nVorsicht: Darkmist-Lauerer bewegen sich getarnt und benutzen im Kampf Gift. Die Spinnen stehen dicht beieinander, daher sind Adds häufig; einzelne Ziele vom äußeren Rand zu ziehen verringert sie.",
	-- ["Head west to {npc:11863}'s tower at {area:2405} on the north-west coast."] = "Geh nach Westen zum Turm von {npc:11863} bei {area:2405} an der Nordwestküste.",
	-- ["Hearth to Shadowprey"] = "Ruhestein nach Shadowprey",
	-- ["Hearth to Shadowprey: your hearthstone is still bound there."] = "Benutze deinen Ruhestein nach Schattenflucht: Er ist noch dort gebunden.",
	-- ["Hearth to {area:392}"] = "Ruhestein nach {area:392}",
	-- ["Kodo bones"] = "Kodoknochen",
	-- ["Kodo bones and ghosts"] = "Kodoknochen und Geister",
	-- ["Level 36"] = "Stufe 36",
	-- ["Level 37.5"] = "Stufe 37,5",
	-- ["Maraudine totems"] = "Totems der Maraudine",
	-- ["North to the goblin camp on the west side of the {area:596}."] = "Nach Norden zum Goblinlager auf der Westseite des {area:596}.",
	-- ["North to the post; {npc:5412} stands beside {npc:5395}."] = "Nach Norden zum Posten; {npc:5412} steht neben {npc:5395}.",
	-- ["North up the road to {area:599}. Clear the middle of the largest building, then use the {item:14523} on the red {object:176581} there. A {npc:11876} (37) comes out: kill it for the {item:13542}. The Burning Blade around it are well under you now."] = "Geh die Straße nach Norden hinauf zur {area:599}. Räum die Mitte des größten Gebäudes, dann benutze die {item:14523} am roten {object:176581} dort. Ein {npc:11876} (37) kommt heraus: Töte ihn für den {item:13542}. Die Brennende Klinge drumherum ist jetzt deutlich unter deiner Stufe.",
	-- ["Pick up the kodo bones scattered across the graveyard, and use the {item:15848} among the bones: the ghosts it draws drop the ghost-o-plasm."] = "Sammle die über den Friedhof verstreuten Kodoknochen und benutze die {item:15848} zwischen den Knochen: Die angelockten Geister lassen das Geisterplasma fallen.",
	-- ["Pick up the kodo bones scattered across the graveyard."] = "Sammle die über den Friedhof verstreuten Kodoknochen ein.",
	-- ["Ride back west to Brackenwall with the head."] = "Reite mit dem Kopf zurück nach Westen nach Brackenwall.",
	-- ["Ride east back to the {area:497}."] = "Reite nach Osten zurück zum {area:497}.",
	-- ["Ride east from {area:378} along the road into the marsh. The burned-out {area:403} stands beside it just past the border; the shield, the badge and the hoofprints are in and beside the ruin."] = "Reite von {area:378} die Straße entlang nach Osten in die Marschen. Das ausgebrannte {area:403} steht gleich hinter der Grenze daneben; der Schild, die Plakette und die Hufspuren sind in und neben der Ruine.",
	-- ["Ride east to {area:602}. Use the Rod of Banishing by each demon portal to close six of them."] = "Reite nach Osten zu {area:602}. Benutze den Rod of Banishing an jedem Dämonenportal, um sechs davon zu schließen.",
	-- ["Ride north from the coven to {npc:5412} at {area:597}."] = "Reite vom Koven nach Norden zu {npc:5412} am {area:597}.",
	-- ["Ride north to {area:502}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it."] = "Reite nach Norden zum {area:502}. Stinki steht am Fuß des Hügels; eskortiere ihn, während er gleich südlich davon Blätter von Sumpfbohnenpflanzen sammelt.",
	-- ["Ride north up the road to the hut by the road north of the graveyard."] = "Reite die Straße hinauf nach Norden zur Hütte an der Straße nördlich des Friedhofs.",
	-- ["Ride north-east to the {area:607}. {npc:12277} is held in the Maraudine centaur camp; free her and escort her out east of the valley."] = "Reite nach Nordosten ins Tal ({area:607}). {npc:12277} wird im Zentaurenlager der Maraudine festgehalten; befreie sie und eskortiere sie nach Osten aus dem Tal hinaus.",
	-- ["Ride on south-west to Shadowprey."] = "Reite weiter nach Südwesten nach Shadowprey.",
	-- ["Ride south from {area:2405} into the {area:607}. The Maraudine Scouts, Wranglers, Maulers, Windchasers and Marauders (36-39) drop the {quest:93225}."] = "Reite von {area:2405} nach Süden ins Tal ({area:607}). Die Späher, Zänker, Raufer, Windhetzer und Marodeure der Maraudine (36-39) lassen {quest:93225} fallen.",
	-- ["Ride west back across the marsh. The Darkfang Venomspitters on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely."] = "Reite nach Westen zurück durch die Marschen. Die Dunkelzahngiftspucker auf den Kämmen nördlich von Brackenwall lassen die Giftbeutel fallen. Spitzel von Theramore (35-36) schleichen durch dieselben Wälder: Sie sind getarnt, also schau genau hin.",
	-- ["Ride west to {npc:11863}'s tower at {area:2405} on the north-west coast."] = "Reite nach Westen zum Turm von {npc:11863} in {area:2405} an der Nordwestküste.",
	-- ["Slitherblade coast"] = "Küste der Zackenkämme",
	-- ["South down the coast to Shadowprey: {npc:11624} takes the box and sends you to {area:602} with it; {npc:12340} takes the naga."] = "Geh die Küste nach Süden hinunter nach Schattenflucht: {npc:11624} nimmt den Kasten und schickt dich damit zum {area:602}; {npc:12340} nimmt die Naga.",
	-- ["South down the coast to Shadowprey: {npc:268705} first, on the path into the village; {npc:11624} takes the box and sends you to {area:602} with it; {npc:12340} takes the naga."] = "Nach Süden die Küste hinab nach Shadowprey: Zuerst {npc:268705}, auf dem Weg ins Dorf; {npc:11624} nimmt die Kiste und schickt dich damit nach {area:602}; {npc:12340} nimmt die Naga.",
	-- ["South-east from the manor to {area:513}: the {object:20925} lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer."] = "Vom Gutshaus nach Südosten zu {area:513}: {object:20925} liegt auf dem Meeresgrund vor den Docks an der Ostseite der Insel. Schwimm hinein und wieder hinaus und halte dich von den Piers und der Stadt fern: Die Wachen von Theramore sind Stufe 53-57, und ein Tod hier bedeutet einen langen Weg zurück vom Geistheiler.",
	-- ["South-east from the manor to {area:513}: the {object:20925} lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer. Young Murk Threshers (40-41) circle in the water around the docks: grab the footlocker and swim straight out."] = "Vom Gutshaus nach Südosten zu {area:513}: {object:20925} liegt auf dem Meeresgrund vor den Docks an der Ostseite der Insel. Schwimm hinein und wieder hinaus und halte dich von den Piers und der Stadt fern: Die Wachen von Theramore sind Stufe 53-57, und ein Tod hier bedeutet einen langen Weg zurück vom Geistheiler. Junge Düsterdrescher (40-41) kreisen im Wasser um die Docks: Schnapp dir die Kiste und schwimm direkt wieder hinaus.",
	-- ["South-east of the coven, the bone fields of the {area:2657}, where Undead Ravagers roam, at {zone:1443}'s southern edge: keep south of the Magram's village on the way. Use the {item:15848} at the arrow to draw the Magrami Spectres (38-39): they come in numbers, so fight them with your back to the valley's edge. They drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "Südöstlich des Zirkels liegen die Knochenfelder des {area:2657}, wo Untote Verheerer umherstreifen, am Südrand von {zone:1443}: Bleib unterwegs südlich des Dorfs der Magram. Benutze die {item:15848} am Pfeil, um die Magrami-Gespenster (38-39) anzulocken: Sie kommen in Scharen, also kämpf mit dem Rücken zum Rand des Tals. Sie lassen das Ghost-o-Plasma fallen.\nVorsicht: Nekrokhane und Leichenfresser der Magram (45, Elite) laufen über die Knochenfelder direkt westlich des Pfeils, weit über deiner Stufe: Benutze die Kiste am Pfeil, auf der Ostseite des Tals, und zieh die Gespenster von ihnen weg.",
	-- ["The Burning Blade hold the fortress north-west of {area:2407}. Use the {item:14523} on the {npc:11876} in the fortress to get the {item:13542}."] = "Die Burning Blade hält die Festung nordwestlich von {area:2407}. Benutze {item:14523} an {npc:11876} in der Festung, um {item:13542} zu bekommen.",
	-- ["The Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes."] = "Die Graunebelspinnen wimmeln am Höhleneingang nordwestlich von Brackenwall; jede Art lässt Augen fallen.",
	-- ["The Mirefin murlocs crowd the coast east and north-east of {area:502}; every kind drops heads."] = "Die Murlocs der Schlammflossen drängen sich an der Küste östlich und nordöstlich vom {area:502}; jede Art lässt Köpfe fallen.",
	-- ["The Slitherblade naga hold the coast north of {area:2405}, up to {area:598}. {npc:12369} guards the {quest:6027} at the far northern tip."] = "Die Naga der Zackenkämme halten die Küste nördlich von {area:2405} bis zum {area:598}. {npc:12369} bewacht {quest:6027} an der äußersten Nordspitze.",
	-- ["The caravan ends at {npc:11596}'s camp on the east side of the {area:596}."] = "Die Karawane endet in {npc:11596}s Lager auf der Ostseite des Friedhofs ({area:596}).",
	-- ["The next guide takes you back to {zone:1434}."] = "Der nächste Guide bringt dich zurück ins {zone:1434}.",
	-- ["The {item:14547} opens the six portals' rings, and each releases a {npc:11937} (38-39). Infernals, Doomguards and Burning Blade Summoners patrol near many portals and can join the fight."] = "Das {item:14547} öffnet die Ringe der sechs Portale, und jedes gibt einen {npc:11937} (38-39) frei. Infernale, Verdammniswachen und Feuerklingen-Beschwörer patrouillieren nahe vieler Portale und können in den Kampf eingreifen.",
	-- ["West from the fortress to the coast at {area:598}: the Slitherblade Myrmidons, Naga and Sorceresses hold the beach. Pull them one at a time; the Sea Witches and Oracles (34-36) cast from range."] = "Geh von der Festung nach Westen zur Küste am {area:598}: Die Myrmidonen, Naga und Zauberinnen der Zackenkämme halten den Strand. Zieh sie einzeln; die Seehexen und Orakel (34-36) zaubern aus der Ferne.",
	-- ["West of the post, the Maraudine centaurs hold the {area:607}. Every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Maraudine (36-39) in the valley: the Magram's village in the south-east has the same drops, but its Necromancers (42-43) and Guardians (39-41) are well above you."] = "Westlich des Postens halten die Zentauren der Maraudine das {area:607}. Jeder Maraudine kann ein {item:254432} und ein Ohr für die {quest:1366} von {npc:5395} fallen lassen. Bleib bei den Maraudine (36-39) im Tal: Das Dorf der Magram im Südosten hat dieselbe Beute, aber seine Nekromanten (42-43) und Wächter (39-41) sind weit über deiner Stufe.",
	-- ["West of the post, the Maraudine centaurs hold the {area:607}; every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Scouts and Wranglers (36-38) at the valley's eastern edge; the Maulers and Windchasers (38-39) a little further in are up to two over you at 37: pull them one at a time.\nCareful: {npc:5402} and the Rock Worms (41-42, elite) hold the valley's north-western end with the Khan Guards and Marauders (39-40), and the Magram's village in the south-east has Necromancers (42-43): keep east of the arrow."] = "Westlich des Postens halten die Zentauren der Maraudine das {area:607}; jeder Maraudine kann ein {item:254432} und ein Ohr für {quest:1366} von {npc:5395} fallen lassen. Bleib bei den Spähern und Treibern (36-38) am Ostrand des Tals; die Zerfleischer und Windjäger (38-39) etwas weiter drinnen sind mit Stufe 37 bis zu zwei Stufen über dir: Zieh sie einzeln.\nVorsicht: {npc:5402} und die Felswürmer (41-42, Elite) halten das nordwestliche Ende des Tals mit den Khanwachen und Plünderern (39-40), und das Dorf der Magram im Südosten hat Nekromanten (42-43): Bleib östlich des Pfeils.",
	-- ["West past the fortress to the coast at {area:598}: the Slitherblade Myrmidons, Naga and Sorceresses hold the beach. Pull them one at a time; the Sea Witches and Oracles (34-36) cast from range."] = "Nach Westen an der Festung vorbei zur Küste bei {area:598}: die Myrmidonen, Naga und Zauberinnen der Schlitterklingen halten den Strand. Zieh sie einzeln; die Meereshexen und Orakel (34-36) zaubern aus der Ferne.",
	-- ["West to Shadowprey."] = "Nach Westen nach Shadowprey.",
	-- ["grind on {npc:4341}"] = "grinde an {npc:4341}",
	-- ["grind on {npc:4377}"] = "grinde an {npc:4377}",
	-- ["{npc:11624} and {npc:12340} stand in the village."] = "{npc:11624} und {npc:12340} stehen im Dorf.",
	-- ["{npc:11624} stands in the village."] = "{npc:11624} steht im Dorf.",
	-- ["{npc:11624}: the {quest:5381}, at {area:599} later on this visit"] = "{npc:11624}: {quest:5381}, später bei diesem Besuch in {area:599}",
	-- ["{npc:11626}'s caravan stops on the road at the edge of {area:602}. Escort it east past the coven; demons attack it twice."] = "Die Karawane von {npc:11626} hält auf der Straße am Rand von {area:602}. Eskortiere sie nach Osten am Koven vorbei; Dämonen greifen sie zweimal an.",
	-- ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: The scripted groups are linked and only appear during the escort, so you cannot clear them in advance or pull them one at a time. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} wird im Lager der Maraudine am westlichen Ende des Tals festgehalten; befreie sie und eskortiere sie östlich aus dem Tal.\nVorsicht: Die gescripteten Gruppen sind verbunden und erscheinen nur während der Eskorte, also kannst du sie nicht im Voraus räumen oder einzeln ziehen. Die normalen Zentauren auf dem Weg vor dem Start zu räumen hilft aber.",
	-- ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} wird im Lager der Maraudine am Westende des Tals festgehalten; befreie sie und eskortiere sie nach Osten aus dem Tal.\nVorsicht: Während der Eskorte greifen sechs Zentauren an, und du kannst sie nicht vorher wegräumen: Sie erscheinen nur während der Eskorte und kommen gemeinsam. In den Aufzeichnungen der Spieler sind 14 von 30, die sie angenommen haben, mindestens einmal gescheitert. Nimm einen Freund mit oder überspring sie, wenn du allein bist. Die normalen Zentauren auf dem Weg vorher wegzuräumen hilft.",
	-- ["{npc:12340}: the Slitherblade of Sar'theris Strand, on the way back from {area:599}"] = "{npc:12340}: die Naga der Zackenkämme am Strand von Sar'theris, auf dem Rückweg von {area:599}",
	-- ["{npc:268705} stands by the path out of {area:2408}, on your way east: her Hatefury satyrs are at {area:603}, past {area:599} later on this visit."] = "{npc:268705} steht am Weg aus {area:2408}, auf deinem Weg nach Osten: ihre Hatefury-Satyrn sind in {area:603}, hinter {area:599} später bei diesem Besuch.",
	-- ["{npc:3391}: for {npc:4631} in {area:35}, on the first {area:35} stop of 40-50"] = "{npc:3391}: für {npc:4631} in {area:35}, beim ersten Halt in {area:35} in 40-50",
	-- ["{npc:4983} waits in the {area:2302} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out."] = "{npc:4983} wartet im Morast ({area:2302}) östlich des Dorfs. Folge ihm zu Reethe und halte ihn im ausbrechenden Kampf am Leben.",
	-- ["{npc:5395} and {npc:5412} stand in the post just west of {npc:11596}'s camp."] = "{npc:5395} und {npc:5412} stehen im Posten gleich westlich von {npc:11596}s Lager.",
	-- ["{npc:5395}: his {quest:1366}, from the same Maraudine"] = "{npc:5395}: {quest:1366}, von denselben Maraudine",
	-- ["{npc:5395}: his {quest:1366}, from the same Maraudine as Gurda's totems"] = "{npc:5395}: {quest:1366}, von denselben Maraudine wie Gurdas Totems",
	-- ["{npc:6019}: the ghost-o-plasm, after {area:602} at the end of this visit"] = "{npc:6019}: das Ghost-o-Plasma, nach dem {area:602} am Ende dieses Besuchs",
	-- ["{npc:6236}: Berserker Stance"] = "{npc:6236}: Berserkerhaltung",
	-- ["{npc:6791}: the last guide binds here, so this usually ticks at once"] = "{npc:6791}: Der letzte Guide bindet dich hier, daher ist das meist sofort abgehakt",
	-- ["{quest:1218}, for \"Swamp Eye\" Jarl"] = "{quest:1218}, für „Sumpfauge“ Jarl",
	-- ["{zone:1443}'s last quests and Alterac are 38-41. Still below 37.5 after Brackenwall's hand-ins? The Darkmist spiders and Lurkers (35-38) by the cavern north-west of the village are the closest: kill them until level 37.5."] = "Die letzten Quests von {zone:1443} und Alterac sind 38-41. Nach den Abgaben in Brackenwall noch unter 37,5? Die Spinnen und Lauerer der Darkmist (35-38) bei der Höhle nordwestlich des Dorfes sind am nächsten: Töte sie, bis du Stufe 37,5 bist.",
	-- ["{zone:1443}'s last quests are 36-39. Still below 36 after Brackenwall's hand-ins? The Drywallow Crocolisks (35-36) along the river east of the village are the closest at your level: kill them until level 36."] = "Die letzten Quests in {zone:1443} sind Stufe 36-39. Nach den Abgaben in Brackenwall noch unter Stufe 36? Die Staubsuhlerkrokilisken (35-36) am Fluss östlich des Dorfs sind die nächsten Gegner deiner Stufe: Töte sie bis Stufe 36.",
}
