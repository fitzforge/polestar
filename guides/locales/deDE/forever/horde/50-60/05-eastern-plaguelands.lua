-- German (deDE): the guide forever/horde/50-60/05-eastern-plaguelands (forever/horde/50-60/05-eastern-plaguelands.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1423} Eastern Plaguelands · {zone:1448} Felwood
	["Western & {zone:1423} & {zone:1448}"] = "Westliche Pestländer, {zone:1423} & {zone:1448}",
	-- {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood · {zone:1452} Winterspring
	-- was: ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152} und beide Pestländer, dann {zone:1448} und {zone:1452}."
	["{area:152} and both Plaguelands, then {area:1237}, {zone:1448} and {zone:1452}."] = "",

	-- Step 1: The Bulwark
	-- {area:199} Felstone Field · {area:152} The Bulwark · {npc:11055} Shadow Priestess Vandis
	["Back west along the road from {area:199} to the {area:152}: {npc:11055} takes the cauldron's report."] = "Zurück nach Westen die Straße von {area:199} zum {area:152} entlang: {npc:11055} nimmt den Bericht des Kessels entgegen.",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: his termites are in {area:2627}, later in this guide"] = "{npc:11615}: seine Termiten sind in {area:2627}, später in diesem Guide",

	-- Step 2: Dalson's Tears
	-- {area:199} Felstone Field · {npc:11077} Cauldron Lord Malvinious · {area:200} Dalson's Tears
	["East along the road past {area:199}, {npc:11077} carries the key to the cauldron at {area:200}."] = "Weiter nach Osten die Straße an {area:199} vorbei, {npc:11077} hat den Schlüssel für den Kessel bei {area:200}.",

	-- Step 4: Dalson's Tears farmhouse
	-- {area:200} Dalson's Tears
	["{area:200} farmhouse"] = "Bauernhaus von {area:200}",
	-- {area:200} Dalson's Tears · {npc:10816} Wandering Skeleton · {npc:10836} Farmer Dalson
	["While at {area:200}, the diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A {npc:10816} (55) carries the outhouse key; {npc:10836} (56) comes out when you open the outhouse and carries the cabinet key."] = "",

	-- Step 6: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152}."] = "Nach Westen zu {area:152}.",

	-- Step 7: Mulgris Deepriver
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Das hast du beim früheren Besuch der Route hier verpasst: Es kommt jetzt zuerst. Es geht schnell und öffnet die Quests danach.",
	["Inside"] = "Drinnen",

	-- Step 10: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} The Writhing Haunt · {npc:10739} Mulgris Deepriver · {npc:11076} Cauldron Lord Razarch
	["Ride east past {area:200} to the {area:202} farmhouse: {npc:10739} waits inside, and his bears roam the hills north and east of it. Leave {npc:11076} (56) until after Andorhal."] = "",

	-- Step 11: Diseased Grizzlies
	["Diseased Grizzlies"] = "Kranke Grizzlys",
	["Careful: the grizzlies are 55-56: pull them one at a time."] = "Vorsicht: Die Grizzlys sind 55-56: Zieh sie einzeln.",

	-- Step 12: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {zone:1456} Thunder Bluff
	["{npc:10739}: {quest:4987}, for {npc:5770} in {zone:1456} later in this guide"] = "",

	-- Step 13: Sorrow Hill
	-- {area:202} The Writhing Haunt · {area:197} Sorrow Hill · {npc:10927} Marlene Redpath · {npc:10926} Pamela Redpath · {area:2262} Darrowshire
	["Ride south from the {area:202} to {area:197}: {npc:10927} stands upstairs in the house by the road and sends you across the bridge to {npc:10926} in {area:2262}."] = "",
	-- {npc:10927} Marlene Redpath
	["{npc:10927}, upstairs"] = "{npc:10927}, im Obergeschoss",

	-- Step 14: Pamela Redpath
	-- {zone:1423} Eastern Plaguelands · {area:2262} Darrowshire · {npc:10926} Pamela Redpath
	["Cross the Thondroril bridge east into the {zone:1423} and follow the southern edge to {area:2262}: {npc:10926}'s ghost stands in the ruins."] = "",

	-- Step 15: Pamela's Doll
	-- {npc:10926} Pamela Redpath
	["The doll's head and its two sides are in the houses around {npc:10926}."] = "Der Kopf der Puppe und ihre beiden Seiten liegen in den Häusern rund um {npc:10926}.",

	-- Step 16: Pamela Redpath
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["a message for {npc:11063} at {area:2268}"] = "eine Nachricht für {npc:11063} in der {area:2268}",

	-- Step 17: Sorrow Hill
	-- {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {npc:10936} Joseph Redpath
	["Ride back west across the bridge to {npc:10927} at {area:197}; {npc:10936}'s monument is in the graveyard behind her house."] = "",

	-- Step 18: Andorhal watchtowers and silos
	["Andorhal watchtowers and silos"] = "Wachtürme und Silos von Andorhal",
	-- {npc:10667} Chromie · {quest:4971} A Matter of Time · {quest:5154} The Annals of Darrowshire · {item:12815} Beacon Torch · {npc:10996} Fallen Hero
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord
	["Ride north-west into Andorhal: {npc:10667} waits upstairs in the ruined inn on the west side of town. Turn in Joseph's monument and take both {quest:4971} and {quest:5154}, then mark the four towers with the {item:12815} and summon Temporal Parasites (55-57) by the northern silos.\nCareful: a {npc:10996} (58-59 elite) can stand north of the town hall; keep to the south-west doorway for the Annals. Skeletal Warlords (56-57 elites) stand by the first and second towers: mark from the far side once they turn away."] = "",
	-- {npc:10667} Chromie
	["{npc:10667}, upstairs"] = "{npc:10667}, oben",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "Markiere {npc:10903} mit der {item:12815}",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "Markiere {npc:10904} mit der {item:12815}",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "Markiere {npc:10905} mit der {item:12815}",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "Markiere {npc:10902} mit der {item:12815}",

	-- Step 19: The Annals of Darrowshire
	-- {npc:10996} Fallen Hero
	-- plural, as words: Musty Tomes = {object:176150} Musty Tome
	["Enter Andorhal's town hall from the south-west side, clear of the {npc:10996} north of the hall, and open Musty Tomes until you find the Annals."] = "",

	-- Step 20: Chromie
	["Upstairs"] = "Im Obergeschoss",

	-- Step 21: Counting Out Time
	-- {npc:10667} Chromie · {npc:1805} Flesh Golem
	["The lockboxes sit in Andorhal's ruined houses around {npc:10667}'s inn. Careful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth. A {npc:1805}, a level 56-57 elite, stands among the houses just east of the inn: take the boxes on the west side first and keep clear of it."] = "Die Schließkästen liegen in den zerstörten Häusern von Andorhal rund um das Gasthaus von {npc:10667}. Vorsicht: Ghule und Skelette stehen meist neben den Kisten und greifen an, wenn du nahe kommst. Sengende Ghule verletzen auch alle in der Nähe und brechen Tarneffekte. Ein {npc:1805}, ein Elite der Stufe 56-57, steht unter den Häusern östlich des Gasthauses: Nimm zuerst die Kisten auf der Westseite und halte dich von ihm fern.",

	-- Step 23: Target: Writhing Haunt
	-- {area:202} The Writhing Haunt · {npc:11076} Cauldron Lord Razarch
	["Ride just east from Andorhal to the {area:202} cauldron: {npc:11076} (56) guards it."] = "",
	-- {npc:11055} Shadow Priestess Vandis · {area:152} The Bulwark
	["from the cauldron, for {npc:11055} at the {area:152}"] = "vom Kessel, für {npc:11055} bei {area:152}",

	-- Step 24: The Bulwark
	-- {area:152} The Bulwark · {zone:1423} Eastern Plaguelands · {area:201} Gahrron's Withering
	["Ride west to the {area:152} to turn in the towers and cauldron before heading east into the {zone:1423}. {area:201} (level 58 Cauldron Lord) is optional if you are under 57."] = "",
	-- {area:201} Gahrron's Withering
	["{area:201} (optional if under 57)"] = "",

	-- Step 25: Apothecary Dithers
	-- {quest:838} Scholomance · {area:152} The Bulwark
	["Derrington's {quest:838} is offered from level 55: still under 55 here, the next {area:152} stop offers it again."] = "Derringtons {quest:838} wird ab Stufe 55 angeboten: Hier noch unter 55, der nächste Halt am {area:152} bietet ihn erneut an.",

	-- Step 26: Skeletal Fragments
	-- {area:152} The Bulwark
	["The skeletons on the fields east of the {area:152} drop the fragments: take them on the ride east."] = "Die Skelette auf den Feldern östlich des {area:152} lassen die Fragmente fallen: Nimm sie auf dem Ritt nach Osten mit.",

	-- Step 27: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "Nach {zone:1423}",

	-- Step 28: Tirion Fordring
	-- {zone:1423} Eastern Plaguelands · {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride east along the road into the {zone:1423}. {npc:1855} lives in a small house by the {area:2619}, just north of the road at the border; his three hunts are on this guide's ground."] = "Reite auf der Straße nach Osten in die {zone:1423}. {npc:1855} wohnt in einem kleinen Haus am {area:2619}, direkt nördlich der Straße an der Grenze; seine drei Jagdaufträge liegen im Gebiet dieses Guides.",

	-- Step 30: Light's Hope Chapel
	-- {zone:1423} Eastern Plaguelands · {object:92525} Argent Dawn
	["Follow the road east across the {zone:1423} to the {object:92525}'s chapel in the far east."] = "",
	-- {quest:5211} Defenders of Darrowshire · {area:2264} Corin's Crossing · {npc:11063} Carlin Redpath · {area:190} Hearthglen
	["{quest:5211}'s spirits come with {area:2264} later in this guide; {npc:11063}'s Heroes of Darrowshire needs a group in {area:190}, leave it."] = "",

	-- Step 31: Caretaker Alen
	-- {npc:11038} Caretaker Alen · {quest:5281} The Restless Souls
	["{npc:11038} offers {quest:5281} from level 55."] = "",
	-- {npc:11038} Caretaker Alen · {npc:11140} Egan · {area:2627} Terrordale
	["{npc:11038}: for {npc:11140} in {area:2627} later in this guide"] = "{npc:11038}: für {npc:11140} in {area:2627}, später in diesem Guide",

	-- Step 32: Zaeldarr the Outcast
	-- {area:2262} Darrowshire
	["Ride south-west past {area:2262}: Zaeldarr lurks in the crypt just west of town."] = "",
	["Below ground"] = "Unter der Erde",

	-- Step 33: Eastern Plaguelands: kill these as you meet them
	-- {zone:1423} Eastern Plaguelands
	["{zone:1423}: kill these as you meet them"] = "{zone:1423}: Töte sie, wenn du ihnen begegnest",
	-- {item:12957} Shattered Sword of Marduk · {area:2264} Corin's Crossing
	-- plural, as words: Plaguehounds = {npc:8597} Plaguehound · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. The {item:12957} lies at the bottom of the gorge west of {area:2264}. Careful: the biggest Plaguehounds are 56, pull them one at a time."] = "Seuchenhunde und ihre Welpen streifen um den See südwestlich der Kapelle; Seuchenfledermäuse und Aaslarven teilen sich den Boden. Die {item:12957} liegt am Grund der Schlucht westlich von {area:2264}. Vorsicht: Die größten Seuchenhunde sind Stufe 56, zieh sie einzeln.",
	-- {area:2264} Corin's Crossing
	["At the bottom of the gorge west of {area:2264}"] = "Am Grund der Schlucht westlich von {area:2264}",

	-- Step 34: Pestilent Scar
	-- {area:2622} Pestilent Scar · {npc:10411} Eye of Naxxramas
	-- plural, as words: Blighted Horrors = {npc:8521} Blighted Horror · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	-- was: ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "Vorsicht: {npc:10411} wird außerhalb des Kampfes unsichtbar und ruft Felsschwingengargoyles herbei, sobald ein Kampf beginnt. Es gibt nur 3, und sie erscheinen alle 15 Min. neu."
	["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "",
	["Underwater"] = "Unter Wasser",
	["Scourgestones drop only while you wear it"] = "Geißelsteine fallen nur, solange du sie trägst",

	-- Step 35: Nathanos Blightcaller
	-- {npc:15193} The Banshee Queen · {area:2260} Marris Stead · {area:2261} Undercroft
	["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His Ranger hunt (Rangers 59-60, in the north) is above you on this trip: leave it."] = "Der Champion von {npc:15193} hält den Bauernhof von {area:2260}, nörlich von {area:2261}. Seine Rangerjagd (Ranger 59-60, im Norden) liegt auf dieser Reise über dir: Lass es.",

	-- Step 36: Corin's Crossing
	-- {item:15447} Living Rot
	-- plural, as words: Unseen Servants = {npc:8538} Unseen Servant
	["{item:15447} spoils within ten minutes. Unseen Servants call for help within 25 yd at 40% health and turn invisible out of combat, so a call inside the town can pull many mobs."] = "{item:15447} verdirbt innerhalb von zehn Minuten. Unsichtbare Diener rufen bei 40 % Gesundheit innerhalb von 25 Yard nach Hilfe und werden außerhalb des Kampfes unsichtbar, so kann ein Ruf im Ort viele Gegner anziehen.",
	-- {npc:8530} Cannibal Ghoul · {npc:8531} Gibbering Ghoul · {npc:8532} Diseased Flayer
	["each spirit rises where a {npc:8530}, {npc:8531} or {npc:8532} dies: talk to it before it fades"] = "Jeder Geist erhebt sich dort, wo ein {npc:8530}, {npc:8531} oder {npc:8532} stirbt: Sprich ihn an, bevor er verblasst",
	-- plural, as words: Darrowshire Spirits = {npc:11064} Darrowshire Spirit
	["Free Darrowshire Spirits: talk to them"] = "Befreie Geister von Darrowehr: Sprich mit ihnen",
	-- {npc:8530} Cannibal Ghoul · {npc:11064} Darrowshire Spirit
	["{npc:8530}: a {npc:11064} rises where one dies"] = "{npc:8530}: ein {npc:11064} erwacht, wo ein Tod passiert",
	-- {npc:8531} Gibbering Ghoul
	["{npc:8531}: leaves a spirit too"] = "{npc:8531}: lässt auch einen Geist zurück",
	-- {npc:8532} Diseased Flayer
	["{npc:8532}: leaves a spirit too"] = "{npc:8532}: lässt auch einen Geist zurück",

	-- Step 37: Carlin Redpath
	-- {area:2268} Light's Hope Chapel
	["Ride east along the road to {area:2268}."] = "Reite nach Osten die Straße entlang bis zum {area:2268}.",

	-- Step 38: Nathanos Blightcaller
	-- {area:2260} Marris Stead · {quest:6022} To Kill With Purpose · {area:2627} Terrordale
	["Ride back west along the road to the {area:2260} to turn in {quest:6022} before heading north to {area:2627}."] = "",

	-- Step 39: Eastern Plaguelands: kill these as you meet them
	-- {area:2260} Marris Stead · {area:2627} Terrordale
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehound Runts and Plaguebats roam the hills north of the {area:2260}, Carrion Grubs crawl among them; work north toward {area:2627}."] = "Kleine Seuchenhunde und Seuchenfledermäuse streifen durch die Hügel nördlich von {area:2260}, Aaslarven kriechen zwischen ihnen; arbeite dich nach Norden Richtung {area:2627} vor.",

	-- Step 40: Egan
	-- {npc:11140} Egan · {area:2627} Terrordale · {npc:16184} Nerubian Overseer · {area:2626} Terrorweb Tunnel
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit · Crypt Horrors = {npc:8557} Crypt Horror · Crypt Walkers = {npc:8556} Crypt Walker
	-- was: ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "{npc:11140}, der Geist, steht bei einer Hütte in {area:2627}, in der Nordwestecke; {npc:12384} sitzt in der Hütte.\nVorsicht: Schreckenstalgeister (59-60) treiben durch die Nordwestecke knapp nördlich von {npc:11140}s Hütte, und Gruftschrecken (57-58) sowie Gruftwandler (55-56) stehen um sie herum; manche von ihnen wurzeln dich. Geh langsam hinein und zieh sie einzeln.\nVorsicht: Ein {npc:16184} (60, Elite) läuft durch {area:2627} und das südwestlich davon liegende {area:2626}. Such ihn, bevor du hineinreitest, und warte, bis er vorbeigeht."
	["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "",

	-- Step 41: Terrordale: Plague Termites
	-- {area:2627} Terrordale
	["{area:2627}: Plague Termites"] = "",
	-- {area:2627} Terrordale · {npc:16117} Plagued Swine
	-- plural, as words: Ziggurat Protectors = {npc:12262} Ziggurat Protector
	["The undead in {area:2627} are level 54-56, and elite level 58 Ziggurat Protectors guard the ziggurats east and north-east of town. Gather Plague Termites from the mounds on the eastern side of {area:2627} clear of the level-60 {npc:16117} to the west."] = "",
	-- {item:12841} Invader's Scourgestone · {area:2627} Terrordale · {item:12846} Argent Dawn Commission
	["{item:12841}: {area:2627}'s undead drop them while you wear the {item:12846}"] = "",
	-- {area:152} The Bulwark · {npc:11610} Kirsta Deepshadow · {area:2277} Plaguewood
	["Take the termites west to the {area:152} and clear {npc:11610}'s Scarlets now so you hit 56+ before {area:2277} and Mercutio."] = "",

	-- Step 42: Kirsta Deepshadow
	-- {area:2627} Terrordale · {zone:1422} Western Plaguelands · {npc:11610} Kirsta Deepshadow · {area:192} Northridge Lumber Camp · {area:152} The Bulwark
	-- was: ["Ride west from {npc:1855}'s hut into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "Reite von der Hütte von {npc:1855} nach Westen in die {zone:1422}: {npc:11610} versteckt sich auf dem Hügel nordöstlich von {area:192}, auf dem Weg zum {area:152}."
	["Ride west from {area:2627} into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "",
	-- {npc:11615} Mickey Levine · {area:152} The Bulwark
	["Her Scarlets wait until {npc:11615} has given you the termite barrel at the {area:152}: the barrel goes down in the same lumber mill."] = "Die Scharlachroten warten, bis {npc:11615} dir das Termitenfass am {area:152} gegeben hat: Das Fass kommt in derselben Sägerei unter.",

	-- Step 44: The Bulwark
	-- {area:152} The Bulwark
	["On west to the {area:152}."] = "Weiter nach Westen zum {area:152}.",

	-- Step 48: High Executor Derrington
	-- {area:152} The Bulwark · {quest:838} Scholomance · {quest:964} Skeletal Fragments · {area:201} Gahrron's Withering
	["Under 55 on the first {area:152} stop? Derrington's {quest:838} is offered now: Dithers' {quest:964} come from the skeletons on the ride back west from {area:201}."] = "Unter 55 am ersten Halt am {area:152}? Derringtons {quest:838} wird jetzt angeboten: Dithers' {quest:964} stammen von den Skeletten auf dem Rückritt nach Westen von {area:201}.",

	-- Step 50: Scarlet Crusade
	["Scarlet Crusade"] = "Scharlachroter Kreuzzug",
	-- {area:192} Northridge Lumber Camp · {npc:11615} Mickey Levine · {object:177491} Termite Barrel · {quest:5902} A Plague Upon Thee · {npc:10996} Fallen Hero · {zone:1422} Western Plaguelands
	["Back north-east at the {area:192}, knights and magi work the camp, and the medics and hunters camp south of it. {npc:11615}'s barrel of termites goes on the crate in the middle of the lumber mill, and the {object:177491} that appears finishes {quest:5902} and gives the next part for {npc:11615}. Careful: a {npc:10996}, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the {zone:1422}."] = "Zurück nach Nordosten zum {area:192}: Ritter und Magier arbeiten im Holzlager, die Sanitäter und Jäger lagern südlich davon. Stell {npc:11615}s Termitenfass auf die Kiste in der Mitte des Sägewerks; klicke dann das erscheinende {object:177491} an: Es schließt {quest:5902} ab und gibt den nächsten Teil für {npc:11615}. Vorsicht: Ein {npc:10996}, ein Elite der Stufe 58-59, kann am Holzfällerlager stehen, wie an vielen anderen Orten des {zone:1422}.",

	-- Step 52: Radley and Durgen
	["Radley and Durgen"] = "Radley und Durgen",
	-- {npc:11613} Huntsman Radley · {npc:11611} Cavalier Durgen · {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11613} stands east of the lumber camp; {npc:11611} guards the road north-east of {npc:11610}, toward {area:190}.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613} steht östlich des Holzfällerlagers; {npc:11611} bewacht die Straße nordöstlich von {npc:11610}, in Richtung {area:190}.\nVorsicht: Wachen stehen am Fuß des Turms, und eine weitere kreist auf Patrouille darum. Räume sie weg, bevor du Durgen angreifst, damit sie nicht in den Kampf eingreifen.",

	-- Step 53: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11610}'s last errand looks over {area:190}, among Scarlets of 58-60: leave it."] = "{npc:11610}s letzter Auftrag führt über {area:190}, unter Scharlachroten von 58-60: Lass es.",

	-- Step 54: Plaguewood: kill these as you meet them
	-- {area:2277} Plaguewood
	["{area:2277}: kill these as you meet them"] = "{area:2277}: Töte sie, wenn du ihnen begegnest",
	-- {area:2277} Plaguewood · {area:2272} Northdale · {area:2271} Eastwall Tower · {area:2273} Zul'Mashar
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound · Noxious Plaguebats = {npc:8601} Noxious Plaguebat · Monstrous Plaguebats = {npc:8602} Monstrous Plaguebat
	-- was: ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "Rasende Pesthunde teilen sich die Felder um {area:2272} und {area:2271}, südlich von {area:2273}; Übelriechende Pestfledermäuse fliegen über den Feldern des Nordens, und Monströse Pestfledermäuse um {area:2272} und {area:2271}. Vorsicht: Die Hunde sind 57-58 und die Monströsen Pestfledermäuse bis 58: Nimm die 57er einzeln und lass die 58er."
	["Ride back east across the river into {area:2277} now that you are 56+. Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "",

	-- Step 55: Nathanos Blightcaller
	-- {area:2260} Marris Stead
	["Ride south-west back to the {area:2260}."] = "",

	-- Step 56: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride north-west to {npc:1855}'s hut by the {area:2619} and hear him out."] = "Reite nach Nordwesten zur Hütte von {npc:1855} bei {area:2619} und hör ihm bis Ende zu.",

	-- Step 57: Undercroft
	-- {npc:11886} Mercutio Filthgorger · {area:2261} Undercroft · {area:2260} Marris Stead
	["{npc:11886} lurks in the {area:2261}, the crypt just south of the {area:2260}.\nCareful: about four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "{npc:11886} lauert in der {area:2261}, der Gruft südlich von {area:2260}.\nVorsicht: Etwa vier Adds ohne Elite-Status kommen mit Mercutio. Sie gehen zum Grab, statt auf der Stelle zu erscheinen.",

	-- Step 58: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Back north-west to {npc:1855}'s hut."] = "Zurück nach Nordwesten zur Hütte von {npc:1855}.",
	-- {quest:5845} Of Lost Honor · {area:2272} Northdale
	["{quest:5845}: the symbol lies under {area:2272}'s lake to the north-east"] = "",

	-- Step 59: Of Lost Honor
	-- {area:2272} Northdale · {item:14625} Symbol of Lost Honor
	["Ride north-east to the lake beside {area:2272} and dive in from the south shore for the {item:14625}, keeping clear of the trolls around the village."] = "",

	-- Step 60: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Ride south back to {npc:1855}'s hut by the river."] = "",
	-- {quest:5846} Of Love and Family · {npc:11936} Artist Renfray · {area:2298} Caer Darrow
	["{quest:5846}: {npc:11936} on {area:2298}"] = "",

	-- Step 61: Artist Renfray
	-- {area:2298} Caer Darrow · {npc:11936} Artist Renfray
	["Ride south-west across the river and lake to {area:2298}: {npc:11936} stands outside the south gate of the island."] = "",

	-- Step 62: Augustus the Touched
	-- {area:2627} Terrordale · {npc:12384} Augustus the Touched · {npc:11140} Egan
	["Swing north-east back past {area:2627} on your final ride west: {npc:12384} sits inside {npc:11140}'s hut, and his receipt book lies upstairs in the inn across the road."] = "",
	-- {npc:12384} Augustus the Touched
	["{npc:12384}, inside"] = "{npc:12384}, drinnen",

	-- Step 63: Target: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {area:2298} Caer Darrow · {npc:11078} Cauldron Lord Soulwrath · {area:152} The Bulwark
	["Optional if under 57: {area:201} is the farm under the eastern hills to the north of {area:2298}, and {npc:11078} (58) carries the key to its cauldron. Clear the ghouls around the cauldron before pulling him, or skip it and continue to the {area:152}."] = "",

	-- Step 64: Skeletal Fragments
	-- {area:200} Dalson's Tears · {area:199} Felstone Field
	["On the ride back west, the skeletons on the fields around {area:200} and {area:199} (50-53) drop the fragments."] = "Auf dem Rückritt nach Westen lassen die Skelette auf den Feldern um {area:200} und {area:199} (50-53) die Fragmente fallen.",

	-- Step 66: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152} one last time."] = "Noch einmal nach Westen zu {area:152}.",

	-- Step 68: Class trainer
	["Class trainer"] = "Klassenlehrer",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Train before the flight."] = "Ruhestein nach {zone:1454} vom {area:152}: Dein Ruhestein ist dort noch aus dem {zone:1454}-Halt des vorherigen Guides angelegt (Magier teleportieren sich). Trainiere vor dem Flug.",

	-- Step 69: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Flieg nach {area:1638}",
	-- {area:1638} Thunder Bluff · {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {quest:1000} The New Frontier
	["Fly briefly to {area:1638} to hand {npc:10739}'s {quest:4987} to {npc:5770} on {area:1639} (and take {quest:1000} if still open)."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Flugmeister: {zone:1454}",

	-- Step 70: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff · {quest:1000} The New Frontier · {area:1237} Valormok
	["Only if {area:1638}'s {quest:1000} is still open for you: fly there before {area:1237}."] = "",

	-- Step 71: Fly to Valormok
	-- {area:1237} Valormok
	["Fly to {area:1237}"] = "Flieg nach {area:1237}",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Then fly to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",

	-- Step 72: Fly to Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop. Then the flight master."] = "Ruhestein nach {zone:1454} vom {area:152}: Dein Ruhestein ist dort noch aus dem {zone:1454}-Halt des vorherigen Guides angelegt. Danach zum Flugmeister.",

	-- Step 73: Thunder Bluff
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} (Druids) trains on {area:1639}, {npc:246344} (Paladins) in the city too."] = "{npc:3033} (Druiden) lehrt auf {area:1639}, {npc:246344} (Paladine) ebenfalls in der Stadt.",
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} on {area:1639}; {npc:246344}"] = "{npc:3033} auf der {area:1639}; {npc:246344}",

	-- Step 74: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {npc:5769} Arch Druid Hamuul Runetotem
	["{npc:5770} stands on {area:1639}, beside {npc:5769}."] = "{npc:5770} steht auf {area:1639}, neben {npc:5769}.",

	-- Step 75: Bluff Runner Windstrider
	-- {npc:10881} Bluff Runner Windstrider · {area:1641} Hunter Rise
	["{npc:10881} stands on {area:1641}."] = "{npc:10881} steht auf dem {area:1641}.",

	-- Step 76: Arch Druid Hamuul Runetotem
	-- {area:1639} Elder Rise
	["Hamuul is on {area:1639}."] = "Hamuul ist auf dem {area:1639}.",
	-- {quest:1123} Rabine Saturna · {zone:1450} Moonglade
	["{quest:1123} is in {zone:1450}, later in this guide."] = "{quest:1123} ist in {zone:1450}, später in diesem Guide.",

	-- Step 77: Fly to Valormok
	-- {zone:1456} Thunder Bluff · {area:1237} Valormok · {zone:1448} Felwood
	["Fly from {zone:1456} to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Flugmeister von {zone:1456}",

	-- Step 78: Jediga: Andron's Payment
	-- {npc:8587} Jediga
	["{npc:8587}: Andron's Payment"] = "",
	-- {npc:8587} Jediga · {area:1237} Valormok · {zone:1448} Felwood
	["Hand Andron's payment back to {npc:8587} in {area:1237}, then ride west straight into {zone:1448}."] = "",

	-- Step 79: A Final Blow
	-- {zone:1447} Azshara · {zone:1448} Felwood · {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {item:11511} Cenarion Beacon · {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "{npc:9861}, {npc:9860} und {npc:9517} (57) warten am Ende von {area:1770}, der Höhle im Norden von {area:1763}. Räume den Tunnel auf dem Weg ab. Vorsicht: Die drei Bosse kämpfen als Gruppe: Töte zuerst die nahen Mobs, damit du keine zusätzlichen Gegner anziehst. Die Kultisten lassen Verderbene Seelensplitter nur fallen, solange du {item:11511} bei dir trägst, das dir {npc:9529} nach „Reinigung des Teufelswalds“ auf Verlangen gibt: ohne eines sind die Splitter nicht zu bekommen."
	["Ride west out of {zone:1447} into {zone:1448} and north to {area:1763}'s {area:1770}. {npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The {area:1770} cultists also drop the {item:13140} for {npc:11018}'s rescue on the way out. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "",
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["Corrupted Soul Shards from the cultists, for {npc:9529}' Salve via Hunting"] = "Verdorbene Seelensplitter von den Kultisten, für {npc:9529}s Salve via Hunting",

	-- Step 80: A Strange Red Key
	-- {item:13140} Blood Red Key · {area:1770} Shadow Hold · {npc:11018} Arko'narin
	["Use the {item:13140} from {area:1770}'s cultists to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "",

	-- Step 81: Captured Arko'narin
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, below ground"] = "{npc:11016}, unterirdisch",
	-- {npc:11016} Captured Arko'narin · {area:1770} Shadow Hold
	["{npc:11016}: lead her out of {area:1770}"] = "{npc:11016}: führe sie aus {area:1770} hinaus",

	-- Step 82: Rescue From Jaedenar
	-- {npc:11018} Arko'narin · {npc:11019} Jessir Moonbow · {area:2479} Emerald Sanctuary
	["Escort {npc:11018}: she first goes to where Lightforge and her gear are held, then out through the cave. Keep her alive: she fights beside you, and the cultists you didn't clear on the way in come at you both. {npc:11019} takes her report at the {area:2479}, next."] = "Begleite {npc:11018}: Sie geht zuerst dorthin, wo Lightforge und ihre Ausrüstung festgehalten werden, und dann aus der Höhle heraus. Halte sie am Leben: Sie kämpft an deiner Seite, und die Kultisten, die du auf dem Weg nicht beseitigt hast, greifen euch beide an. {npc:11019} nimmt ihren Bericht beim {area:2479} entgegen, danach.",
	-- {area:1770} Shadow Hold
	["out of {area:1770}, at its mouth"] = "aus {area:1770}, am Eingang",

	-- Step 83: Maybess Riverbreeze
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["Back south to the Sanctuary: {npc:9529} takes the shards on the west side of the camp."] = "Zurück nach Süden zur Zuflucht: {npc:9529} nimmt die Splitter auf der Westseite des Lagers entgegen."
	["Back south to the Sanctuary: {npc:9529} takes six Corrupted Soul Shards on the west side of the camp (optional)."] = "",

	-- Step 85: Jessir Moonbow
	-- {npc:11019} Jessir Moonbow · {npc:11018} Arko'narin · {area:1770} Shadow Hold · {npc:9518} Rakaiah
	["{npc:11019}, at the Sanctuary's east side, takes {npc:11018}'s report and sends you back into {area:1770} for {npc:9518}."] = "",

	-- Step 86: Rakaiah
	-- {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:9518} Rakaiah · {npc:11020} Remains of Trey Lightforge · {npc:11019} Jessir Moonbow
	["Ride north back into {area:1763} and {area:1770} for {npc:9518} (56), then turn in at the {npc:11020} right beside her and take the follow-up for {npc:11019}."] = "",

	-- Step 87: Jessir Moonbow: Trey Lightforge
	-- {npc:11019} Jessir Moonbow
	["{npc:11019}: Trey Lightforge"] = "",
	-- {npc:11019} Jessir Moonbow · {area:2479} Emerald Sanctuary · {area:1997} Bloodvenom Post · {area:2255} Everlook
	["Back south to {npc:11019} at the {area:2479} before flying from {area:1997} to {area:2255}."] = "",

	-- Step 88: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "Flieg nach {area:2255}",
	-- {area:1997} Bloodvenom Post · {area:2255} Everlook · {npc:10468} Felnok Steelspring · {npc:11751} Rilan Howard · {quest:4842} Strange Sources
	["Ride north to {area:1997} and fly east to {area:2255} for {npc:10468}, {npc:11751}, Umi's horns and {quest:4842}."] = "",
	-- {area:1997} Bloodvenom Post
	["{area:1997} flight master"] = "{area:1997}-Flugmeister",

	-- Step 89: Felnok Steelspring
	-- {area:2255} Everlook · {quest:4808} Felnok Steelspring · {quest:4809} Chillwind Horns · {area:2251} Lake Kel'Theril
	["In {area:2255}, {quest:4808} takes Tinkee's letter and sends you for {quest:4809} beside {area:2251}."] = "",

	-- Step 90: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["Ride west to {npc:9298} at {area:2246} to pick up {quest:4842} ({area:2256}) on the way to the chimaeras."] = "",
	-- {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["{quest:4842}: {area:2256} to the south"] = "",

	-- Step 91: Chillwind chimaeras
	["Chillwind chimaeras"] = "Eiswindschimären",
	-- {area:2251} Lake Kel'Theril · {npc:9298} Donova Snowden · {area:2245} Mazthoril
	-- plural, as words: Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["The Fledgling Chillwinds (53-55) roam the hills beside {area:2251}, just east of {npc:9298}. Stay clear of {area:2245}'s cave: its blue dragonkin are elite."] = "",

	-- Step 92: Rilan Howard
	-- {area:2255} Everlook · {npc:11751} Rilan Howard · {area:2241} Frostsaber Rock
	-- plural, as words: Chillwind Ravagers = {npc:7449} Chillwind Ravager · Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["Ride north out of {area:2255} to {npc:11751} at {area:2241}'s southern ridge: his Chillwind Ravagers share the slopes right beside the Moontouched Owlbeasts."] = "",

	-- Step 93: Frostsaber slopes: Owlbeasts and Ravagers
	["Frostsaber slopes: Owlbeasts and Ravagers"] = "",
	-- {area:2241} Frostsaber Rock · {area:2255} Everlook
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast · Chillwind Ravagers = {npc:7449} Chillwind Ravager
	["Work the Moontouched Owlbeasts (57-58) and Chillwind Ravagers (57-59) across the northern slopes around {area:2241}, pulling them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "",

	-- Step 95: Pristine Yeti Horns
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Pristine Yeti Horns"] = "Makellose Yetihörner",
	-- {area:2255} Everlook
	["Ride south past {area:2255} to the yeti hills south-east of town for Umi's horns. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time."] = "",

	-- Step 96: Darkwhisper Gorge
	-- {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge · {quest:4842} Strange Sources
	["Ride south down {area:2249} to the mouth of {area:2256} to finish {quest:4842}. The Frostmaul giants along the gorge are level 59-60 elites: stay mounted in the middle and ride straight back north once the objective ticks."] = "",

	-- Step 98: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:4842} Strange Sources · {area:2255} Everlook · {zone:2482} Mount Hyjal
	["Quick ride west to {npc:9298} at {area:2246} to turn in {quest:4842}, then return east to {area:2255} for {zone:2482}."] = "",
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook · {zone:1448} Felwood · {zone:1452} Winterspring · {zone:1451} Silithus
	["{zone:2482} is next: its way in starts right back in {area:2255}, followed by {zone:1448}/{zone:1452} cleanup and {zone:1451}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A torn scroll lies at the entrance of the {area:2261}, the crypt south of the {area:2260}."] = "Eine zerrissene Schriftrolle liegt am Eingang von {area:2261}, der Gruft südlich von {area:2260}.",
	-- ["A {item:13140} dropped: the Jaedenar Enforcers, Darkweavers, Warlocks and Legionnaires of Shadow Hold carry one now and then. Use it to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "Ein {item:13140} ist gedroppt: Die Vollstrecker von Jaedenar, Darkweavers, Hexenmeister und Legionäre der Schattenfeste tragen ab und zu einen. Benutze ihn, um die Quest zu starten, und befreie dann auf dem Rückweg {npc:11018} aus ihrem Käfig im Südende der Höhle.",
	-- ["Back north-east to the {area:192}: knights and magi work the camp, the medics and hunters camp south of it. In the middle of the lumber mill, stand by the crate and use {npc:11615}'s {item:15044} from your bags to set it on top; then click the {object:177491} that appears: it finishes {quest:5902} and gives the next part for {npc:11615}. Careful: a {npc:10996}, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the {zone:1422}: give it room."] = "Zurück nach Nordosten zum {area:192}: Ritter und Magier arbeiten im Lager, die Mediker und Jäger lagern südlich davon. In der Mitte des Sägewerks steh bei der Kiste und benutze {npc:11615}s {item:15044} aus deinen Taschen, um sie daraufzustellen; klicke dann das erscheinende {object:177491} an: Es schließt {quest:5902} ab und gibt den nächsten Teil für {npc:11615}. Vorsicht: Ein {npc:10996}, ein Elite der Stufe 58-59, kann am Holzfällerlager stehen, wie an vielen anderen Orten des {zone:1422}: Gib ihm Raum.",
	-- ["Back north-east to the {area:192}: knights and magi work the camp, the medics and hunters camp south of it. Set {npc:11615}'s termite barrel down in the middle of the lumber mill while you are there.\nCareful: a {npc:10996}, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the {zone:1422}: give it room."] = "Zurück nach Nordosten zum {area:192}: Ritter und Magier arbeiten im Holzlager, die Sanitäter und Jäger lagern südlich davon. Stell {npc:11615}s Termitenfass in der Mitte der Sägerei ab, während du dort bist.\nVorsicht: Ein {npc:10996}, ein Elite der Stufe 58-59, kann im Sägewerk stehen, wie an vielen anderen Stellen der {zone:1422}: Lass ihm Raum.",
	-- ["Back south to the Sanctuary, a short ride."] = "Zurück nach Süden zum Refugium, ein kurzer Ritt.",
	-- ["Back south to the Sanctuary: {npc:9529} takes the shards on the west side of the camp."] = "Zurück nach Süden zur Zuflucht: {npc:9529} nimmt die Splitter auf der Westseite des Lagers entgegen.",
	-- ["Back through the tunnel and take the {area:618} exit, then ride south to {area:2246}."] = "Zurück durch den Tunnel, nimm den Ausgang nach {area:618} und reite dann nach Süden zu {area:2246}.",
	-- ["Back through the tunnel and take the {zone:1452} exit: {npc:11556} stands right where it comes out."] = "Zurück durch den Tunnel, nimm den Ausgang nach {zone:1452}: {npc:11556} steht genau dort, wo er herauskommt.",
	-- ["Back to {area:1638}"] = "Zurück nach {area:1638}",
	-- ["Back to {area:2268}"] = "Zurück zur {area:2268}",
	-- ["Both quests lead to {zone:1451}: keep them."] = "Beide Quests führen nach {zone:1451}: Behalte sie.",
	-- ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "Vorsicht: {npc:10411} wird außerhalb des Kampfes unsichtbar und ruft Felsschwingengargoyles herbei, sobald ein Kampf beginnt. Es gibt nur 3, und sie erscheinen alle 15 Min. neu.",
	-- ["Drink the {item:11243} at the graveyard just east of {area:976}: it kills you, and only as a ghost can you see {npc:9299}, in a rocky crevice in the hills due north of it. Talk to him there, then run back to your body and resurrect: the Conspicuous Gravestone he sends you to stands in that graveyard."] = "Trink das {item:11243} auf dem Friedhof direkt östlich von {area:976}: Es tötet dich, und nur als Geist kannst du {npc:9299} sehen, in einer Felsspalte in den Hügeln genau nördlich davon. Sprich dort mit ihm, lauf dann zurück zu deinem Körper und belebe dich wieder: Der Auffällige Grabstein, zu dem er dich schickt, steht auf diesem Friedhof.",
	-- ["East along the road past {area:199}, {npc:11077} guards the cauldron at {area:200}: kill him for the key, then use the cauldron."] = "Weiter nach Osten die Straße an {area:199} vorbei, {npc:11077} bewacht den Kessel bei {area:200}: Töte ihn für den Schlüssel und benutze dann den Kessel.",
	-- ["East past {area:200} to the {area:202}: {npc:11076} guards its cauldron."] = "Weiter nach Osten an {area:200} vorbei bis zum {area:202}: {npc:11076} bewacht seinen Kessel.",
	-- ["Fly to the {zone:1458}, take the zeppelin to {zone:1454} and fly on to {area:1638}."] = "Flieg nach {zone:1458}, nimm den Zeppelin nach {zone:1454} und flieg weiter nach {area:1638}.",
	-- ["Fly to {area:1099}"] = "Flieg zum {area:1099}",
	-- ["Fly to {area:1099}. The hippogryph nests are in the south of {zone:1444}; each holds an egg for the {object:142071}."] = "Flieg zum {area:1099}. Die Hippogryphennester sind im Süden von {zone:1444}; jedes enthält ein Ei für {object:142071}.",
	-- ["Fly to {area:1497}"] = "Flieg zur {area:1497}",
	-- ["Fly to {area:1997}"] = "Flieg nach {area:1997}",
	-- ["Fly to {area:2268}"] = "Flieg zur {area:2268}",
	-- ["Fly to {area:272}"] = "Flieg nach {area:272}",
	-- ["Fly to {area:431}"] = "Flieg nach {area:431}",
	-- ["Fly to {area:541}"] = "Flieg nach {area:541}",
	-- ["Fly to {area:541}, then ride south-west through Un'Goro to the pass into {zone:1451}. The next guide opens at {area:3077}, where the pass comes out."] = "Flieg zur {area:541} und reite dann nach Südwesten durch Un'Goro zum Pass nach {zone:1451}. Der nächste Guide beginnt bei {area:3077}, wo der Pass herauskommt.",
	-- ["Fly to {area:976}"] = "Flieg nach {area:976}",
	-- ["Follow the road east from the {zone:1422}, over the river and across the whole {zone:1423}, to the {object:92525}'s chapel in the far east."] = "Folge der Straße von den {zone:1422} nach Osten, über den Fluss und quer durch die gesamten {zone:1423}, bis zur Kapelle der {object:92525} im äußersten Osten.",
	-- ["Frenzied Plaguehounds and Monstrous Plaguebats share the fields around {area:2272} and {area:2271}, south of {area:2273}."] = "Rasende Seuchenhunde und Monströse Seuchenfledermäuse teilen sich die Felder um {area:2272} und den {area:2271}, südlich von {area:2273}.",
	-- ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "Rasende Pesthunde teilen sich die Felder um {area:2272} und {area:2271}, südlich von {area:2273}; Übelriechende Pestfledermäuse fliegen über den Feldern des Nordens, und Monströse Pestfledermäuse um {area:2272} und {area:2271}. Vorsicht: Die Hunde sind 57-58 und die Monströsen Pestfledermäuse bis 58: Nimm die 57er einzeln und lass die 58er.",
	-- ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the biggest Monstrous Plaguebats 58: pull them one at a time."] = "Rasende Seuchenhunde teilen sich die Felder um {area:2272} und {area:2271}, südlich von {area:2273}; Giftige Seuchenfledermäuse fliegen über die Felder im Norden, Monströse Seuchenfledermäuse um {area:2272} und {area:2271}. Vorsicht: Die Hunde sind Stufe 57-58 und die größten Monströsen Seuchenfledermäuse 58: Zieh sie einzeln.",
	-- ["From the tunnel's {zone:1452} exit, ride south to {area:2246}."] = "Reite vom Tunnelausgang nach {zone:1452} nach Süden zu {area:2246}.",
	-- ["Go through {area:1769} and take the {area:493} branch of the tunnel. {npc:11801} is in {area:2361}."] = "Geh durch die {area:1769} und nimm die Abzweigung des Tunnels nach {area:493}. {npc:11801} ist in {area:2361}.",
	-- ["Go through {area:1769} and take the {zone:1450} branch of the tunnel. {npc:11801} is in {area:2361}."] = "Geh durch die {area:1769} und nimm die Abzweigung des Tunnels nach {zone:1450}. {npc:11801} ist in {area:2361}.",
	-- ["Go through {area:1769} and take the {zone:1450} branch of the tunnel. {npc:11801} is in {area:2361}.\n{npc:11801} offers {quest:5527} only after you have been inside {area:2577} once: if he doesn't offer it, carry on without it."] = "Geh durch {area:1769} und nimm den Abzweig des Tunnels Richtung {zone:1450}. {npc:11801} ist in {area:2361}.\n{npc:11801} bietet {quest:5527} erst an, nachdem du einmal in {area:2577} drinnen warst: Wenn er es nicht anbietet, mach ohne es weiter.",
	-- ["Hameya hides among the Mossflayer trolls of {area:2273}, in the north-east corner."] = "Hameya versteckt sich zwischen den Trollen der Moosschinder in {area:2273}, in der Nordostecke.",
	-- ["Hameya's mound"] = "Hameyas Hügel",
	-- ["Hameya's scroll"] = "Hameyas Schriftrolle",
	-- ["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Then the flight master."] = "Ruhestein nach {zone:1454} vom {area:152}: Dein Ruhestein ist dort noch aus dem {zone:1454}-Halt des vorherigen Guides angelegt. Danach zum Flugmeister.",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide (Mages teleport). Then the flight master."] = "Ruhestein nach {zone:1454}: Er ist noch vom Guide für {zone:1447} dort gebunden (Magier teleportieren sich). Dann zum Flugmeister.",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide (Mages teleport). Train before the flight."] = "Ruhestein nach {zone:1454}: Er ist noch vom Guide für {zone:1447} dort gebunden (Magier teleportieren sich). Trainiere vor dem Flug.",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide. Then the flight master."] = "Ruhestein nach {zone:1454}: Er ist noch vom Guide für {zone:1447} dort gebunden. Dann zum Flugmeister.",
	-- ["Hippogryph eggs"] = "Hippogryphen-Eier",
	-- ["Inside: {quest:4493}, if you took it in {zone:1454} on the {zone:1447} guide"] = "Drinnen: {quest:4493}, falls du sie im Guide für {zone:1447} in {zone:1454} angenommen hast",
	-- ["Keep the termites: {npc:11615} at the {area:152} takes them on this guide's ride back west."] = "Behalt die Termiten: {npc:11615} am {area:152} nimmt sie auf dem Rückritt dieses Guides nach Westen mit.",
	-- ["Keep the termites: {npc:11615} at the {area:813} takes them on the next guide's ride into the {zone:1422}."] = "Behalte die Termiten: {npc:11615} am {area:813} nimmt sie beim Ritt in die {zone:1422} im nächsten Guide an.",
	-- ["Keep {quest:5152}: {npc:10927} lives at {area:197} in the {zone:1422}."] = "Behalte {quest:5152}: {npc:10927} wohnt am {area:197} in den {zone:1422}.",
	-- ["Lead {npc:11018} out through the cave: she fights beside you, and the cultists you didn't clear on the way in come at you both. {npc:11019} takes her report at the {area:2479}, next."] = "Führe {npc:11018} durch die Höhle hinaus: Sie kämpft an deiner Seite, und die Kultisten, die du auf dem Weg hinein nicht geräumt hast, kommen auf euch beide zu. {npc:11019} nimmt ihren Bericht am {area:2479} entgegen, als nächstes.",
	-- ["Level 56"] = "Stufe 56",
	-- ["Moontouched Owlbeasts"] = "Mondbestrahlte Eulenbestien",
	-- ["On to {zone:1451}"] = "Weiter nach {zone:1451}",
	-- ["On {area:1641}. Have the Wool, Silk and Mageweave in your bags."] = "Auf der {area:1641}. Hab Wolle, Seide und Magiestoff in deinen Taschen.",
	-- ["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw (the {area:1769} reputation guide gets you there): {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "Nur wenn dir ein {quest:8471} gefallen ist und du bei den Timbermaw neutral bist (der Rufguide von {area:1769} bringt dich dorthin): {npc:11558} wartet am Eingang von {area:1769} zur {zone:1448}.",
	-- ["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw: {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "Nur wenn dir eine {quest:8471} gedroppt ist und du Neutral bei der Holzschlundfeste bist: {npc:11558} wartet am Eingang von {zone:1448} zu {area:1769}.",
	-- ["Only if a {quest:8471} dropped for you: {npc:11558} waits at the {zone:1448} entrance of {area:1769}, and speaks to you only at Neutral with the Timbermaw."] = "Nur wenn {quest:8471} für dich gefallen ist: {npc:11558} wartet am Eingang der {area:1769} im {zone:1448} und spricht erst ab neutralem Ruf bei der Holzschlundfeste mit dir.",
	-- ["Only if you found a {item:12820} flask in {area:618}: ride north up the road. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "Nur wenn du in {area:618} eine Flasche {item:12820} gefunden hast: Reite die Straße nach Norden hinauf. Der Kessel steht in {area:1762}, gleich südwestlich der {area:1769}; die Furbolgs der Totenwaldfelle dort sind feindselig.",
	-- ["Only if you still carry {quest:2741}: ride south from {area:1099}; the hippogryph nests are in the south of {zone:1444}, each holds an egg for the Egg-O-Matic."] = "Nur wenn du {quest:2741} noch dabeihast: Reite vom {area:1099} nach Süden; die Hippogryphennester sind im Süden von {zone:1444}, jedes enthält ein Ei für den Eiomaten.",
	-- ["Only if {area:1638}'s {quest:1000} is still open for you (the {zone:1452} guide's stop offers it from level 54): it opens {quest:1123} in {zone:1450} and her {zone:1451} chain, so fly there first."] = "Nur wenn {area:1638}s {quest:1000} für dich noch offen ist (der Halt des {zone:1452}-Guides bietet ihn ab Stufe 54 an): Er eröffnet {quest:1123} in {zone:1450} und ihre {zone:1451}-Kette, also fliege zuerst dorthin.",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel."] = "Seuchenhunde und ihre Kleinen streifen an den Ufern des Sees südwestlich der Kapelle umher.",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground.\nThe shattered sword lies on the ground north-west of the lake."] = "Plaguehounds und ihre Runts streifen an den Ufern des Sees südwestlich der Kapelle umher; Plaguebats und Carrion Grubs teilen sich das Gelände.\nDas zerbrochene Schwert liegt am Boden nordwestlich des Sees.",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. Careful: the biggest Plaguehounds are 56, pull them one at a time.\nThe shattered sword lies on the ground north-west of the lake."] = "Seuchenhunde und ihre kleinen Artgenossen streifen an den Ufern des Sees südwestlich der Kapelle umher; Seuchenfledermäuse und Aaslarven teilen sich das Gelände. Vorsicht: Die größten Seuchenhunde sind Stufe 56, zieh sie einzeln.\nDas zerbrochene Schwert liegt am Boden nordwestlich des Sees.",
	-- ["Ride back south to {area:272} and fly to {area:2268}."] = "Reite zurück nach Süden nach {area:272} und flieg zur {area:2268}.",
	-- ["Ride back west along the road to the {area:2260}."] = "Reite zurück nach Westen die Straße entlang zum {area:2260}.",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Careful: they are 57-58: pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "Reite nach Osten nach {area:2255} und von dort nach Norden; die Mondbestrahlten Eulenbestien streifen durch die Hügel an den Südhängen von {area:2241}. Vorsicht: Sie sind Stufe 57-58: Zieh sie einzeln.\nVorsicht: Hailspite, Elites der Stufe 60, sammeln sich in den Schneefeldern südöstlich von {area:2255}, wo auch ein paar Mondbestrahlte Eulenbestien umherstreifen: Bleib an den Hängen nördlich der Stadt.",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "Reite nach Osten nach {area:2255} und von dort nach Norden; die Mondbestrahlten Eulenbestien streifen durch die Hügel an den Südhängen von {area:2241}. Zieh sie einzeln.\nVorsicht: Hailspite, Elites der Stufe 60, sammeln sich in den Schneefeldern südöstlich von {area:2255}, wo auch ein paar Mondbestrahlte Eulenbestien umherstreifen: Bleib an den Hängen nördlich der Stadt.",
	-- ["Ride north up the road from {area:272}. {npc:10927}'s house stands by the road at {area:197}, and {npc:10936}'s monument is in the graveyard behind it."] = "Reite von {area:272} die Straße nach Norden hinauf. Das Haus von {npc:10927} steht an der Straße am {area:197}, und das Denkmal von {npc:10936} ist auf dem Friedhof dahinter.",
	-- ["Ride north up the road. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "Reite die Straße nach Norden. Der Kessel steht in {area:1762}, direkt südwestlich von {area:1769}; die Deadwood-Furbolgs dort sind feindlich.",
	-- ["Ride north up the whole {zone:1448} road, past {area:1997}. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "Reite nach Norden die ganze Straße von {zone:1448} hinauf, an {area:1997} vorbei. Der Kessel steht in {area:1762}, knapp südwestlich von {area:1769}; die Deadwood-Fuchskolben dort sind feindselig.",
	-- ["Ride north-west along the road out of {zone:1440} into {zone:1448}. The {area:2479} is the druids' camp just past the border."] = "Reite nach Nordwesten die Straße aus {zone:1440} hinaus in {zone:1448}. Das {area:2479} ist das Druidenlager kurz hinter der Grenze.",
	-- ["Ride north-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town; the skeletons inside are 54-57, so keep to the edges."] = "Reite nach Nordwesten nach Andorhal. {npc:10667} wartet im zerstörten Gasthaus auf der Westseite der Stadt; die Skelette darin sind Stufe 54-57, also halte dich an die Ränder.",
	-- ["Ride north-west to {area:1763} and go down into {area:1770}, the cave in its north: the four braziers stand inside. Use Greta's {item:12906} from your bags on each one. Careful: Shadow Council mobs of level 53-55 fill the cave and often come in linked groups, many with stuns: pull them one group at a time."] = "Reite nach Nordwesten zu {area:1763} und geh in {area:1770} hinab, die Höhle im Norden: Die vier Kohlenpfannen stehen darin. Benutze Gretas {item:12906} aus deinen Taschen auf jede davon. Vorsicht: Mobs des Schattenrats der Stufen 53-55 füllen die Höhle und kommen oft in verbundenen Gruppen, viele mit Betäubungen: Zieh sie eine Gruppe nach der anderen.",
	-- ["Ride north-west to {area:1763}. The four braziers stand among the Shadow Council's buildings; use the Cleansed Water on each one.\nCareful: Shadow Council mobs of level 53-55 fill the cave and often come in linked groups, many with stuns: pull them one group at a time."] = "Reite nach Nordwesten zum {area:1763}. Die vier Feuerschalen stehen zwischen den Gebäuden des Schattenrates; benutze das gereinigte Wasser an jeder von ihnen.\nVorsicht: Mobs des Schattenrates der Stufe 53-55 füllen die Höhle und kommen oft in verbundenen Gruppen, viele mit Betäubungen: Zieh sie eine Gruppe nach der anderen.",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with Greater Invisibility. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "Reite von der Lodge nach Süden nach {area:2264}, an der Straße. {item:15447} verdirbt innerhalb von zehn Minuten: Töte das Scourge der Stadt schnell und grinde die sieben Stücke sofort mit {item:15454}.\nVorsicht: Unseen Servants rufen Verbündete im Umkreis von 25 yd zu Hilfe, sobald sie auf 40% Gesundheit fallen. Außerhalb des Kampfes werden sie außerdem mit Große Unsichtbarkeit unsichtbar. Wenn ein Hilferuf in der Stadt geschieht, kann eine große Zahl Mobs in den Kampf eingreifen. Kämpfen am Stadtrand senkt dieses Risiko.\nMit {quest:5211} in deinem Log (von {npc:11063} am Anfang dieses Guides) hinterlassen die Scourge rund um die Stadt Darrowshire Spirits: Sprich mit jedem, um ihn zu befreien. Befreie sie, bevor du dich an {item:15447} machst.",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the end of the Un'Goro guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "Reite von der Lodge auf der Straße nach Süden zu {area:2264}. {item:15447} verdirbt binnen zehn Minuten: Töte die Geißel des Orts zügig und zerreibe die sieben Stücke sofort mit {item:15454}.\nVorsicht: Unsichtbare Diener rufen im Umkreis von 25 Metern um Hilfe, sobald sie auf 40 % Gesundheit fallen. Außerhalb des Kampfes werden sie außerdem mit {spell:10228} unsichtbar. Wenn innerhalb des Orts um Hilfe gerufen wird, können sich sehr viele Gegner dem Kampf anschließen. Am Ortsrand zu kämpfen senkt dieses Risiko.\nMit {quest:5211} in deinem Questlog (von {npc:11063} am Ende des Un'Goro-Guides) hinterlässt die Geißel rund um den Ort Geister von Darrowehr: Sprich jeden an, um ihn zu befreien. Befreie sie, bevor du mit {item:15447} anfängst.",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "Reite von der Lodge auf der Straße nach Süden zu {area:2264}. {item:15447} verdirbt binnen zehn Minuten: Töte die Geißel des Orts zügig und zerreibe die sieben Stücke sofort mit {item:15454}.\nVorsicht: Unsichtbare Diener rufen im Umkreis von 25 Metern um Hilfe, sobald sie auf 40 % Gesundheit fallen. Außerhalb des Kampfes werden sie außerdem mit {spell:10228} unsichtbar. Wenn innerhalb des Orts um Hilfe gerufen wird, können sich sehr viele Gegner dem Kampf anschließen. Am Ortsrand zu kämpfen senkt dieses Risiko.\nMit {quest:5211} in deinem Questlog (von {npc:11063} zu Beginn dieses Guides) hinterlässt die Geißel rund um den Ort Geister von Darrowehr: Sprich jeden an, um ihn zu befreien. Befreie sie, bevor du mit {item:15447} anfängst.",
	-- ["Ride south from {area:1099}: the hippogryph nests are in the south of {zone:1444}; each holds an egg for the {object:142071}."] = "Reite vom {area:1099} nach Süden: Die Hippogryphennester sind im Süden von {zone:1444}; jedes enthält ein Ei für {object:142071}.",
	-- ["Ride south to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "Reite auf der Straße nach Süden zu {area:2264}. {item:15447} verdirbt binnen zehn Minuten: Töte die Geißel des Orts zügig und zerreibe die sieben Stücke sofort mit {item:15454}.\nVorsicht: Ungesehene Diener rufen im Umkreis von 25 Metern um Hilfe, sobald sie auf 40 % Gesundheit fallen. Außerhalb des Kampfes werden sie außerdem mit {spell:10228} unsichtbar. Wenn innerhalb des Orts um Hilfe gerufen wird, können sich sehr viele Gegner dem Kampf anschließen. Am Ortsrand zu kämpfen senkt dieses Risiko.\nMit {quest:5211} in deinem Questlog (von {npc:11063} zu Beginn dieses Guides) hinterlässt die Geißel rund um den Ort Geister von Darrowshire: Sprich jeden an, um ihn zu befreien. Befreie sie, bevor du mit {item:15447} anfängst.",
	-- ["Ride south-east to {area:201}, the farm under the eastern hills: {npc:11078} (58) guards its cauldron. Kill him for the key, then use the cauldron.\nCareful: Soulwrath is about two levels over you here: clear the ghouls around the cauldron first, start at full health and use your cooldowns on him."] = "Reite nach Südosten zum {area:201}, dem Bauernhof unter den östlichen Hügeln: {npc:11078} (58) bewacht seinen Kessel. Töte ihn für den Schlüssel und benutze dann den Kessel.\nVorsicht: Soulwrath ist hier etwa zwei Stufen über dir: Räume zuerst die Ghule um den Kessel herum ab, beginne bei voller Gesundheit und setze deine Cooldowns auf ihn ein.",
	-- ["Ride south-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town. Stand in the doorway of each of the four towers with the {item:12815} to mark it; keep to the edges of town. Use the {item:12627} by each grain silo on the north side of town, one silo after another, to bring out Temporal Parasites (55-57): fight them one at a time and let the biggest go.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room.\nCareful: Skeletal Warlords, level 56-57 elites, stand by the first and second towers (the south-western and the western one): mark those towers from the far side of the doorway once the Warlord has turned away, and never pull one. Putridius (58, rare) walks among the silos."] = "Reite nach Südwesten ins Andorhal. {npc:10667} wartet in dem zerstörten Gasthaus auf der Westseite des Orts. Stell dich mit der {item:12815} in das Türhaus jedes der vier Türme, um ihn zu markieren; bleib am Rande des Orts. Benutze den {item:12627} an jedem Getreidesilo auf der Nordseite des Orts, ein Silo nach dem anderen, um Zeitparasiten (55-57) hervorzulocken: Kämpfe sie einzeln ab und lass den größten gehen.\nVorsicht: Ein {npc:10996}, ein Elite der Stufe 58-59, kann in Andorhal stehen, wie an vielen anderen Stellen der {zone:1422}: Lass ihm Raum.\nVorsicht: Skelettkriegsherren, Eliten der Stufe 56-57, stehen beim ersten und zweiten Turm (dem südwestlichen und dem westlichen): Markiere diese Türme von der gegenüberliegenden Seite des Türhauses, sobald sich der Kriegsherr abgewandt hat, und zieh keinen. Putridius (58, selten) streift zwischen den Silos umher.",
	-- ["Ride south-west to the ruins of {area:2738}. The {object:179565} for {quest:1123} sits inside one of the ruined houses."] = "Reite nach Südwesten zu den Ruinen von {area:2738}. {object:179565} für {quest:1123} steht in einem der zerstörten Häuser.",
	-- ["Ride west from {npc:1855}'s hut into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "Reite von der Hütte von {npc:1855} nach Westen in die {zone:1422}: {npc:11610} versteckt sich auf dem Hügel nordöstlich von {area:192}, auf dem Weg zum {area:152}.",
	-- ["Ride west to the {area:2260}."] = "Reite nach Westen zu {area:2260}.",
	-- ["Scare {npc:7583} with {item:12928}"] = "Verscheuche {npc:7583} mit {item:12928}",
	-- ["Sword of Marduk"] = "Zertrümmertes Schwert von Marduk",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one."] = "Die Annalen liegen zwischen den Modrigen Folianten im Rathaus von Andorhal; öffne sie, bis du den richtigen findest.",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room."] = "Die Annalen liegen zwischen den Modrigen Folianten im Rathaus von Andorhal; öffne sie, bis du den richtigen findest.\nVorsicht: Ein {npc:10996}, ein Elite der Stufe 58-59, kann in Andorhal stehen, wie an vielen anderen Stellen der {zone:1422}: Halte Abstand.",
	-- ["The book lies in the ruined inn of {area:2627}; the undead in the town are 54-56, so pull them one at a time.\nThe Large Termite Mounds stand all over the hills east of {area:2627}. Use the {item:15042} on each mound you pass.\nCareful: Ziggurat Protectors (58, elite) stand by the ziggurats east and north-east of the town: take the mounds nearer the town and stay clear of them."] = "Das Buch liegt im zerstörten Gasthaus von {area:2627}; die Untoten im Ort sind Stufe 54-56, also zieh sie einzeln.\nDie Großen Termitenhügel stehen überall in den Hügeln östlich von {area:2627}. Benutze {item:15042} an jedem Hügel, an dem du vorbeikommst.\nVorsicht: Zigguratbeschützer (58, Elite) stehen bei den Zikkuraten östlich und nordöstlich des Orts: Nimm die Hügel näher am Ort und halte dich von ihnen fern.",
	-- ["The doll's head and its two sides lie in the houses around {npc:10926}; join them from your bags."] = "Der Kopf der Puppe und ihre beiden Hälften liegen in den Häusern rund um {npc:10926}; füge sie aus deinen Taschen zusammen.",
	-- ["The flight lands at {area:541}: {npc:9997} stands beside the flight master, and {npc:8737} by the cave a few steps away. {npc:9997}'s work is in Un'Goro on the next guide's way back north."] = "Der Flug landet bei {area:541}: {npc:9997} steht neben dem Flugmeister und {npc:8737} bei der Höhle ein paar Schritte entfernt. {npc:9997}s Arbeit liegt in Un'Goro auf dem Rückweg nach Norden im nächsten Guide.",
	-- ["The high elf Rangers, Pathstriders and Woodsmen guard the lodge by {area:2275}; the Registry lies inside. Rangers reach 60: pull one at a time. Noxious Plaguebats fly over the fields on the way."] = "Die Waldläufer, Pfadschreiter und Waldmänner der Hochelfen bewachen die Lodge beim {area:2275}; das Register liegt drinnen. Waldläufer erreichen Stufe 60: Zieh sie einzeln. Giftige Seuchenfledermäuse fliegen auf dem Weg über die Felder.",
	-- ["The high elf Rangers, Pathstriders and Woodsmen guard the lodge by {area:2275}; the Registry lies inside. Rangers reach 60: pull one at a time. Noxious Plaguebats fly over the fields on the way.\nThe skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "Die Hochelfen-Rangers, Pathstriders und Woodsmen bewachen die Lodge bei {area:2275}; das Register liegt darin. Rangers erreichen 60: Zieh sie einzeln. Noxious Plaguebats fliegen auf dem Weg über die Felder.\nDer Schädel liegt in {area:2622}, zwischen Blighted Horrors und Plague Monstrosities.",
	-- ["The pass from Un'Goro comes out at {area:3077}, the graveyard in north-east {zone:1451}. {npc:13220} stands among the graves."] = "Der Pass aus dem Un'Goro-Krater endet an der {area:3077}, dem Friedhof im Nordosten von {zone:1451}. {npc:13220} steht zwischen den Gräbern.",
	-- ["The shattered sword lies on the ground north-west of the lake."] = "Das zertrümmerte Schwert liegt nordwestlich des Sees auf dem Boden.",
	-- ["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "Der Schädel liegt in {area:2622}, zwischen Verseuchten Schrecken und Seuchenmonstern.",
	-- ["The undead in {area:2627} are level 54-56, and elite level 58 Ziggurat Protectors guard the ziggurats east and north-east of town."] = "Die Untoten in {area:2627} sind Stufe 54-56, und Elite-Zigguratbeschützer der Stufe 58 bewachen die Zikkurate östlich und nordöstlich des Orts.",
	-- ["The western hills"] = "Die westlichen Hügel",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["The {area:2622}"] = "{area:2622}",
	-- ["The {object:142071} machine"] = "Die Maschine {object:142071}",
	-- ["The {object:177675} is just behind the {area:2261}."] = "{object:177675} liegt gleich hinter {area:2261}.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:11897} is a level 60 elite: most classes solo it at level 62, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Das sind Elite-Mobs: Sich zu gruppieren ist empfohlen, such dir Leute dafür. {npc:11897} ist ein Elite der Stufe 60: Die meisten Klassen schaffen ihn solo auf Stufe 62, aber du brauchst vielleicht Hilfe. Überspring ihn, wenn du allein bist: Die Route lässt dich die EP wieder erarbeiten.",
	-- ["To {area:197}"] = "Zum {area:197}",
	-- ["Top up here to level 56 before the Frenzied Plaguehounds of Northdale (57-58): the Noxious Plaguebats (54-56) over the fields on the way east are at your level, and {npc:11878} wants twenty of them. Or, with a group, run the {area:1583} dungeon (Lower) instead."] = "Leve hier bis Stufe 56 auf, bevor du dich an die Rasenden Seuchenhunde von Nordtal (57-58) wagst: Die Giftigen Seuchenfledermäuse (54-56) über den Feldern auf dem Weg nach Osten passen zu deiner Stufe, und {npc:11878} will zwanzig davon. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:1583} (Untere).",
	-- ["Umi's horns, carried from your last {area:2255} stop: the yeti hills start just south-east of {area:2255}. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time."] = "Umis Hörner, mitgebracht von deinem letzten Halt in {area:2255}: Die Yetihügel beginnen direkt südöstlich von {area:2255}. Nur Matriarchen und Patriarchen lassen Hörner fallen, und die Patriarchen erreichen Stufe 58: Zieh sie einzeln.",
	-- ["Umi's third prank targets goblins in {area:976}, Un'Goro and {area:2255}: keep it for later."] = "Umis dritter Streich gilt Goblins in {area:976}, Un'Goro und {area:2255}: Behalte ihn für später.",
	-- ["Umi's third prank targets goblins in {area:976}, Un'Goro and {area:2255}: keep it. {zone:2482} is next: its way in starts here in {area:2255}; {area:976}, Linken's sword and {zone:1451} follow it."] = "Umis dritter Streich zielt auf Goblins in {area:976}, Un'Goro und {area:2255}: Behalt ihn. {zone:2482} kommt als nächstes: Der Weg dorthin beginnt hier in {area:2255}; {area:976}, Linkens Schwert und {zone:1451} folgen danach.",
	-- ["Use {item:12928} on {npc:7583}, the goblin girl in {area:976}. {npc:10977} and {npc:10978} are scared later in the route."] = "Benutze {item:12928} an {npc:7583}, dem Goblinmädchen in {area:976}. {npc:10977} und {npc:10978} erschreckst du später auf der Route.",
	-- ["Zaeldarr lurks just west of {area:2262}."] = "Zaeldarr lauert gleich westlich von {area:2262}.",
	-- ["Zeppelin to {zone:1454}"] = "Zeppelin nach {zone:1454}",
	-- ["from the cauldron, for {npc:11055} at the {area:152}: on the way back west, after the {zone:1423}"] = "vom Kessel, für {npc:11055} am {area:152}: auf dem Rückweg nach Westen, nach dem {zone:1423}",
	-- ["grind on {npc:8601}"] = "grinde {npc:8601}",
	-- ["keep it: the Rangers (59-60) wait for the next guide's second ride into the north"] = "behalte sie: Die Waldläufer (59-60) warten auf den zweiten Ritt in den Norden im nächsten Guide",
	-- ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152} und beide Pestländer, dann {zone:1448} und {zone:1452}.",
	-- ["{area:1770} is full of level 53-55 Shadow Council mobs, often in linked groups, and many of them can stun. The braziers take Greta's {item:12906}."] = "{area:1770} ist voller Gegner des Schattenrats der Stufen 53-55, oft in verbundenen Gruppen, und viele von ihnen können betäuben. Die Kohlenbecken nehmen Gretas {item:12906}.",
	-- ["{area:201} is the farm under the eastern hills to the south-east, and {npc:11078} (58) carries the key to its cauldron.\nCareful: Soulwrath is about two levels over you here, and ghouls stand around the cauldron."] = "{area:201} ist der Bauernhof unter den östlichen Hügeln im Südosten, und {npc:11078} (58) hat den Schlüssel zu seinem Kessel.\nVorsicht: Soulwrath ist hier etwa zwei Stufen über dir, und Ghule stehen um den Kessel herum.",
	-- ["{area:2255} flight master"] = "Flugmeister in {area:2255}",
	-- ["{area:2268} flight master"] = "Flugmeister in {area:2268}",
	-- ["{area:2627}: kill these as you meet them"] = "{area:2627}: Töte diese, wenn du ihnen begegnest",
	-- ["{area:272} flight master"] = "Flugmeister von {area:272}",
	-- ["{area:976} flight master"] = "Flugmeister von {area:976}",
	-- ["{item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once."] = "{item:15447} verdirbt binnen zehn Minuten: Töte die Geißel des Orts zügig und zerreibe die sieben Stücke sofort mit {item:15454}.",
	-- ["{npc:10739} camps by the {area:202}, beside the cauldron; his bears roam the hills north and east of it."] = "{npc:10739} lagert am {area:202}, neben dem Kessel; seine Bären streifen durch die Hügel nördlich und östlich davon.",
	-- ["{npc:10739} waits inside the farmhouse at the {area:202}, by the cauldron; his bears roam the hills north and east of it, towards the {zone:1423}."] = "{npc:10739} wartet im Bauernhaus beim {area:202}, am Kessel; seine Bären streifen durch die Hügel nördlich und östlich davon, Richtung {zone:1423}.",
	-- ["{npc:10880} walks the {object:172982} and the streets off it: look for him on the way to the flight master's tower; the circle on the map is his walk."] = "{npc:10880} läuft durch das {object:172982} und die angrenzenden Straßen: Halte auf dem Weg zum Turm des Flugmeisters nach ihm Ausschau; der Kreis auf der Karte ist sein Laufweg.",
	-- ["{npc:10880}: for {npc:7776} at {quest:7492}, at the end of this guide"] = "{npc:10880}: für {npc:7776} im {quest:7492}, am Ende dieses Guides",
	-- ["{npc:10922}: the Cleansed Water from Islen in the {zone:1413}"] = "{npc:10922}: das gereinigte Wasser von Islen in der {zone:1413}",
	-- ["{npc:10926}'s ghost stands in the ruins of {area:2262}, in the south-west."] = "Der Geist von {npc:10926} steht in den Ruinen von {area:2262}, im Südwesten.",
	-- ["{npc:11019}, at the Sanctuary's east side, takes {npc:11018}'s report."] = "{npc:11019}, an der Ostseite der Zuflucht, nimmt {npc:11018}s Bericht entgegen.",
	-- ["{npc:11019}: {npc:9518}, in {area:1763}, on the last guide's ride north through {zone:1448}"] = "{npc:11019}: {npc:9518}, in {area:1763}, auf dem Ritt des letzten Guides nach Norden durch {zone:1448}",
	-- ["{npc:11038} offers {quest:5281} from level 55; under it, the next {spell:437801} stop offers it again."] = "{npc:11038} bietet {quest:5281} ab Stufe 55 an; darunter bietet der nächste Halt bei {spell:437801} ihn erneut an.",
	-- ["{npc:11038}, if you didn't take {quest:5281} on the last stop"] = "{npc:11038}, wenn du {quest:5281} nicht am letzten Halt genommen hast",
	-- ["{npc:11063}'s Heroes of Darrowshire needs a group in {area:190} and a ride back here at the end: leave it."] = "{npc:11063}s Helden von Darrowshire braucht eine Gruppe in {area:190} und einen Ritt hierher zurück am Ende: Lass es.",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner."] = "Der Geist {npc:11140} steht bei einer Hütte im {area:2627}, in der Nordwestecke.",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut."] = "Der Geist {npc:11140} steht bei einer Hütte im {area:2627}, in der Nordwestecke; {npc:12384} sitzt in der Hütte.",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time."] = "{npc:11140}, der Geist, steht bei einer Hütte in {area:2627}, in der Nordwestecke; {npc:12384} sitzt in der Hütte.\nVorsicht: Terrordaler Geister (59-60) treiben durch die Nordwestecke knapp nördlich von {npc:11140}s Hütte, und Gruftschrecken (57-58) sowie Gruftläufer (55-56) stehen um sie herum; manche von ihnen wurzeln dich. Geh langsam hinein und zieh sie einzeln.",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "{npc:11140}, der Geist, steht bei einer Hütte in {area:2627}, in der Nordwestecke; {npc:12384} sitzt in der Hütte.\nVorsicht: Schreckenstalgeister (59-60) treiben durch die Nordwestecke knapp nördlich von {npc:11140}s Hütte, und Gruftschrecken (57-58) sowie Gruftwandler (55-56) stehen um sie herum; manche von ihnen wurzeln dich. Geh langsam hinein und zieh sie einzeln.\nVorsicht: Ein {npc:16184} (60, Elite) läuft durch {area:2627} und das südwestlich davon liegende {area:2626}. Such ihn, bevor du hineinreitest, und warte, bis er vorbeigeht.",
	-- ["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} läuft hier herum: schau in den Kreis auf der Karte",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}."] = "Der Champion von {npc:15193} hält das Bauernhaus von {area:2260}, nördlich vom Tiefgewölbe ({area:2261}).",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His {npc:8564} hunt, in the north of the zone, waits for the next guide's Plaguelands trip."] = "Der Champion von {npc:15193} hält das Bauernhaus von {area:2260}, nördlich vom {area:2261}. Seine Jagd auf {npc:8564} im Norden des Gebiets wartet auf die nächste Reise in die Pestländer im nächsten Guide.",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse."] = "Der Champion von {npc:15193} hält das Bauernhaus von {area:2260}.",
	-- ["{npc:1855}'s next errand, Of Lost Honor, leads into the Mossflayer trolls (57-59) of the far north-east: leave it."] = "{npc:1855}s nächster Auftrag, „Of Lost Honor“, führt zu den Moosschinder-Trollen (57-59) im äußersten Nordosten: Lass es.",
	-- ["{npc:7771} camps by the {area:1336} road, south of {area:976}."] = "{npc:7771} lagert an der Straße zur {area:1336}, südlich von {area:976}.",
	-- ["{npc:8565} walks around {area:2276}: look inside the circle on the map"] = "{npc:8565} läuft um {area:2276} herum: schau in den Kreis auf der Karte",
	-- ["{npc:9299} is a ghost at the graveyard just north of {area:976}; the Conspicuous Gravestone is south of it, outside the town wall."] = "{npc:9299} ist ein Geist auf dem Friedhof gleich nördlich von {area:976}; Ein verdächtiger Grabstein liegt südlich davon, außerhalb der Stadtmauer.",
	-- ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go.\nCareful: The three bosses fight as a group. Kill the nearby mobs first so you don't pull extra enemies."] = "{npc:9861}, {npc:9860} und {npc:9517} (57) warten am Ende von {area:1770}, der Höhle im Norden von {area:1763}. Räume den Tunnel auf dem Weg ab.\nVorsicht: Die drei Bosse kämpfen als Gruppe. Töte zuerst die nahen Mobs, damit du keine zusätzlichen Gegner anziehst.",
	-- ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "{npc:9861}, {npc:9860} und {npc:9517} (57) warten am Ende von {area:1770}, der Höhle im Norden von {area:1763}. Räume den Tunnel auf dem Weg ab. Vorsicht: Die drei Bosse kämpfen als Gruppe: Töte zuerst die nahen Mobs, damit du keine zusätzlichen Gegner anziehst. Die Kultisten lassen Verderbene Seelensplitter nur fallen, solange du {item:11511} bei dir trägst, das dir {npc:9529} nach „Reinigung des Teufelswalds“ auf Verlangen gibt: ohne eines sind die Splitter nicht zu bekommen.",
	-- ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists' Corrupted Soul Shards show only while you carry {npc:9529}'s {item:11511} (from Cleansing Felwood): without it, skip them."] = "{npc:9861}, {npc:9860} und {npc:9517} (57) warten am Ende von {area:1770}, der Höhle im Norden von {area:1763}. Räume den Tunnel auf dem Weg ab. Vorsicht: Die drei Bosse kämpfen als Gruppe: Töte zuerst die nahen Mobs, damit du keine zusätzlichen Gegner anziehst. Die verdorbenen Seelenscherben der Kultisten erscheinen nur, solange du {npc:9529}s {item:11511} (aus „Reinigung des Teufelswalds“) bei dir trägst: ohne es lass sie aus.",
	-- ["{object:1661}'s flight master is in the {object:36078}'s west tower, outside the walls."] = "Der Flugmeister von {object:1661} ist im Westturm des {object:36078}, außerhalb der Mauern.",
	-- ["{quest:3914} goes back to {npc:8737} in Un'Goro: keep it."] = "{quest:3914} geht zurück zu {npc:8737} in Un'Goro: Behalte sie.",
	-- ["{quest:3941} goes to {npc:9117} in the cave here, on the next guide's return to {area:541}: keep it."] = "{quest:3941} geht an {npc:9117} in der Höhle hier, bei der Rückkehr des nächsten Guides nach {area:541}: Behalte sie.",
	-- ["{quest:5086} are in {zone:1448}, on a later trip: keep it if you have it."] = "{quest:5086} sind im {zone:1448}, auf einer späteren Reise: Behalte sie, falls du sie hast.",
	-- ["{quest:5086} are in {zone:1448}, on a later trip: keep it."] = "{quest:5086} sind in {zone:1448}, bei einer späteren Reise: Behalte sie.",
	-- ["{quest:5168}'s items lie in the later Plaguelands zones: keep it."] = "Die Gegenstände für {quest:5168} liegen in den späteren Gebieten der Pestländer: Behalte sie.",
	-- ["{quest:5211}'s spirits come with the {area:2264} stop later in this guide: keep it."] = "Die Geister für {quest:5211} kommen mit dem Halt bei {area:2264} später in diesem Guide: Behalte sie.",
	-- ["{quest:5510}: the {area:2627} undead drop them while you wear the {item:12846}"] = "{quest:5510}: Die Untoten von {area:2627} lassen sie fallen, solange du {item:12846} trägst",
}
