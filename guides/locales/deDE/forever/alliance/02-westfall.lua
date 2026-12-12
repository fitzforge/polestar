-- German (deDE): the guide forever/alliance/02-westfall (forever/alliance/02-westfall.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Goldshire
	-- {zone:1453} Stormwind · {zone:1436} Westfall · {area:87} Goldshire · {npc:241} Remy "Two Times" · {npc:240} Marshal Dughan · {quest:40} A Fishy Peril · {quest:35} Further Concerns · {quest:109} Report to Gryan Stoutmantle
	["On the road from {zone:1453} to {zone:1436}, {area:87} is the first stop: {npc:241} stands outside the inn, {npc:240} beside him. {npc:241}'s {quest:40} goes straight to Dughan, who then gives {quest:35}; his {quest:109} goes with you to {zone:1436}."] = "Auf dem Weg von {zone:1453} nach {zone:1436} ist {area:87} die erste Station: {npc:241} steht vor dem Gasthaus, {npc:240} neben ihm. Die Quest {quest:40} von {npc:241} geht direkt zu Dughan, der dir danach {quest:35} gibt; seine Quest {quest:109} nimmst du mit nach {zone:1436}.",
	-- {npc:240} Marshal Dughan · {npc:234} Gryan Stoutmantle · {area:108} Sentinel Hill
	["{npc:240}: for {npc:234} at {area:108}"] = "{npc:240}: für {npc:234} in {area:108}",

	-- Step 2: The Tower of Azora
	-- {area:91} Tower of Azora
	["The {area:91}"] = "{area:91}",
	-- {area:18} Crystal Lake · {npc:248242} Hamish Bergwort · {npc:248248} Blixie Fitzwink
	["East along the road past {area:18}: {npc:248242} and {npc:248248} stand at the foot of the tower."] = "Folge der Straße nach Osten an {area:18} vorbei: {npc:248242} und {npc:248248} stehen am Fuß des Turms.",

	-- Step 3: The bridge
	["The bridge"] = "Die Brücke",
	-- {npc:261} Guard Thomas · {npc:248265} Ormin Pelford
	-- plural, as words: Prowlers = {npc:118} Prowler
	["{npc:261} guards the bridge on the road east; {npc:248265} stands just across it. His tools and Thomas's Prowlers and bears are south of the bridge, on the way back."] = "{npc:261} bewacht die Brücke an der Straße nach Osten; {npc:248265} steht direkt dahinter. Sein Werkzeug und Thomas' Streuner und Bären findest du südlich der Brücke, auf dem Rückweg.",

	-- Step 4: The Eastvale Logging Camp
	-- {area:88} Eastvale Logging Camp
	["The {area:88}"] = "{area:88}",
	["The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it."] = "Das Lager liegt nordöstlich der Brücke. Kleinholzbündel liegen rund um das Lager und in den Wäldern nördlich davon.",
	-- {npc:278} Sara Timberlain
	["{npc:278}, inside"] = "{npc:278}, drinnen",

	-- Step 5: A half-eaten body
	["It lies by the river north-west of the logging camp."] = "Er liegt am Fluss nordwestlich des Holzfällerlagers.",

	-- Step 6: Stone Cairn Lake
	-- {area:86} Stone Cairn Lake · {object:56} Rolf's corpse
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard · Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Defias Rogue Wizards camp on the shores of {area:86}; they drop the Red Linen Bandanas too. {object:56} lies in the murloc village on the north-east shore."] = "Abtrünnige Hexer der Defias lagern an den Ufern von {area:86}; sie lassen auch die Roten Leinenkopftücher fallen. {object:56} liegt im Murlocdorf am Nordostufer.",
	-- plural, as words: Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Red Linen Bandanas"] = "Rote Leinenkopftücher",

	-- Step 7: The gnoll camps
	["The gnoll camps"] = "Die Gnolllager",
	-- {area:86} Stone Cairn Lake · {quest:91725} Stolen Enchanting Supplies
	["Riverpaw gnolls camp in the hills west of {area:86}; the {quest:91725} lie in their camps."] = "Gnolle der Flusspfoten lagern in den Hügeln westlich von {area:86}; {quest:91725} liegen in ihren Lagern.",

	-- Step 8: The Tower of Azora
	["Follow the hills south to the tower."] = "Folge den Hügeln nach Süden zum Turm.",

	-- Step 9: Downstream
	-- {item:247813} Waterlogged Saw
	-- plural, as words: Prowlers = {npc:118} Prowler · Young Forest Bears = {npc:822} Young Forest Bear
	["East along the road, then into the river south of the bridge: the {item:247813}, Axe and Toolbox lie in it. Prowlers and Young Forest Bears roam its banks."] = "Folge der Straße nach Osten und geh dann südlich der Brücke in den Fluss: Dort liegen {item:247813}, Axt und Werkzeugkasten. An den Ufern streifen Streuner und Junge Waldbären umher.",

	-- Step 10: Surena Caledon
	-- {npc:6122} Gakin the Darkbinder · {quest:1689} The Binding · {item:6810} Surena's Choker · {npc:881} Surena Caledon · {area:62} Brackwell Pumpkin Patch
	["{npc:6122}'s {quest:1689} needs {item:6810}: {npc:881} (level 9) stands by the farmhouse of the {area:62}, just south of the river."] = "{quest:1689} von {npc:6122} braucht {item:6810}: {npc:881} (Stufe 9) steht beim Bauernhaus von {area:62}, gleich südlich des Flusses.",

	-- Step 13: Goldshire
	-- {area:87} Goldshire · {zone:1436} Westfall · {npc:240} Marshal Dughan
	["Follow the road west to {area:87}, on the way to {zone:1436}: {npc:240} stands outside the inn."] = "Folge der Straße nach Westen bis {area:87}, auf dem Weg nach {zone:1436}: {npc:240} steht vor dem Gasthaus.",

	-- Step 14: The Binding
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {zone:1453} Stormwind · {object:2101} Mage Quarter
	["{npc:6122} is in the cellar of the {object:2164}, in {zone:1453}'s {object:2101}."] = "{npc:6122} wartet im Keller des {object:2164}, im {object:2101} von {zone:1453}.",
	-- {npc:5676} Summoned Voidwalker · {item:6928} Bloodstone Choker
	["{npc:5676}: use the {item:6928} at the circle"] = "{npc:5676}: Benutze {item:6928} am Kreis",

	-- Step 16: The Jansen Stead
	-- {zone:1436} Westfall · {object:2724} Sack of Oats
	["Follow the road from Elwynn into {zone:1436}: the Furlbrows sit by their burned farm, the first one on the road. Pick up oats from any {object:2724} you pass on the loop: the rest are gathered in the fields here on the way back."] = "Folge der Straße von Elwynn nach {zone:1436}: Die Furlbrows wohnen bei ihrer abgebrannten Farm, die erste Familie an der Straße. Nimm Hafer von jedem {object:2724} mit, an dem du auf der Runde vorbeikommst: Der Rest wird auf dem Rückweg auf den Feldern hier gesammelt.",
	-- {npc:237} Farmer Furlbrow · {npc:963} Deputy Rainer
	["{npc:237}: Humans may have it already from {npc:963} in Elwynn"] = "{npc:237}: Menschen haben es vielleicht schon von {npc:963} in Elwynn",

	-- Step 18: The Jansen Stead
	-- {item:1972} Westfall Deed
	["Only if you looted a {item:1972} in Elwynn: right-click it"] = "Nur wenn du in Elwynn {item:1972} geplündert hast: Rechtsklicke sie",

	-- Step 19: Saldean's Farm
	-- {npc:233} Farmer Saldean · {npc:235} Salma Saldean · {npc:253395} Ozwin Ironsprocket
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["South along the road, past the fork. {npc:233} stands outside, {npc:235} in the house, {npc:253395} in the barn to the west. Young Goretusks and Fleshrippers roam the fields around the farm: start on livers and the stew's meat on the way."] = "Südlich der Straße, vorbei an der Gabelung. {npc:233} steht draußen, {npc:235} im Haus, {npc:253395} in der Scheune im Westen. Junge Hauerzähne und Fleischreißer streifen um die Felder der Farm: Beginne unterwegs mit Lebern und dem Eintopffleisch.",
	-- {npc:235} Salma Saldean
	["{npc:235}, inside"] = "{npc:235}, drinnen",

	-- Step 20: Goretusk Snouts
	-- plural, as words: Goretusk Snouts = {item:731} Goretusk Snout
	["Goretusk Snouts"] = "Geiferzahnschnauze",
	-- {area:108} Sentinel Hill
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["Young Goretusks root in the fields along the road south from Saldean's to {area:108}: take their snouts on the way."] = "Junge Geiferzähne wühlen auf den Feldern entlang der Straße südlich von Saldean's nach {area:108}: Nimm ihre Schnauzen auf dem Weg mit.",
	-- {item:731} Goretusk Snout · {area:107} Saldean's Farm
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["{item:731}: Young Goretusks east of {area:107}"] = "",

	-- Step 21: Sentinel Hill's tower and Thor
	-- {area:108} Sentinel Hill · {npc:523} Thor
	["{area:108}'s tower and {npc:523}"] = "Der Turm von {area:108} und {npc:523}",
	-- {npc:234} Gryan Stoutmantle · {npc:821} Captain Danuvin · {npc:491} Quartermaster Lewis · {npc:523} Thor · {npc:878} Scout Galiaan · {npc:1323} Osric Strang · {zone:1453} Stormwind · {npc:279} Morgan Pestle · {object:2096} Trade District · {object:2156} Limited Immunity · {object:2100} Old Town · {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {npc:352} Dungar Longdrink
	["{npc:234} and {npc:821} stand at the top of the stone tower, {npc:491} inside it, {npc:523} the gryphon master on the south side of the hill with {npc:878} beside him. {npc:523} gives you Lewis' note for {npc:1323} with a free flight to {zone:1453}: take it now. In {zone:1453}, {npc:279}'s shop is in the {object:2096} by the gryphons, {npc:1323}'s shop, {object:2156}, in {object:2100}; {npc:1646} stands in {object:2098} on the way back to {npc:352}, the gryphon master."] = "{npc:234} und {npc:821} stehen oben im Steinturm, {npc:491} darin, {npc:523}, der Greifenmeister, auf der Südseite des Hügels, mit {npc:878} neben sich. {npc:523} gibt dir Lewis' Notiz für {npc:1323} mit einem kostenlosen Flug nach {zone:1453}: Nimm sie jetzt mit. In {zone:1453} liegt der Laden von {npc:279} im {object:2096} bei den Greifen, der Laden von {npc:1323}, {object:2156}, in {object:2100}; {npc:1646} steht in {object:2098} auf dem Rückweg zu {npc:352}, dem Greifenmeister.",
	-- {npc:491} Quartermaster Lewis
	["{npc:491}, inside"] = "{npc:491}, drinnen",
	-- {npc:878} Scout Galiaan · {npc:523} Thor
	["{npc:878}, beside {npc:523}"] = "{npc:878}, neben {npc:523}",
	-- {npc:523} Thor · {zone:1453} Stormwind
	["{npc:523}: the free flight he offers goes to {zone:1453}"] = "{npc:523}: Der kostenlose Flug, den er anbietet, geht nach {zone:1453}",

	-- Step 22: Osric Strang
	-- {npc:279} Morgan Pestle · {object:2096} Trade District
	["{npc:279}, {object:2096}, by the gryphons"] = "{npc:279}, {object:2096}, bei den Greifen",
	-- {npc:1323} Osric Strang · {object:2156} Limited Immunity · {object:2100} Old Town
	["{npc:1323}, {object:2156} in {object:2100}"] = "{npc:1323}, {object:2156} in {object:2100}",

	-- Step 23: Defensive Stance
	-- {npc:5480} Ilsa Corbin · {object:2100} Old Town · {npc:1323} Osric Strang · {zone:1455} Ironforge · {object:28027} Dwarven District · {npc:6089} Harry Burlguard · {npc:6090} Bartleby · {object:2152} Pig and Whistle Tavern · {quest:1638} A Warrior's Training · {quest:1639} Bartleby the Drunk
	["{npc:5480} trains warriors in {object:2100}, near {npc:1323}'s shop; the tram from {zone:1455} arrives in the {object:28027}, north of it. {npc:6089} and {npc:6090} stand together by the {object:2152} there. {npc:6090} fights you for his mug. If {npc:5480} doesn't offer {quest:1638}, go straight to {npc:6089}: he gives {quest:1639} without it."] = "{npc:5480} bildet Krieger in {object:2100} aus, nahe dem Laden von {npc:1323}; die Tiefenbahn aus {zone:1455} kommt im {object:28027} nördlich davon an. {npc:6089} und {npc:6090} stehen dort zusammen beim {object:2152}. {npc:6090} kämpft mit dir um seinen Krug. Wenn {npc:5480} dir {quest:1638} nicht anbietet, geh direkt zu {npc:6089}: Er gibt dir {quest:1639} auch ohne sie.",

	-- Step 24: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {zone:1436} Westfall
	["{npc:1646}, {object:2098}: his compass is in his old house in {zone:1436}"] = "{npc:1646}, {object:2098}: Sein Kompass liegt in seinem alten Haus in {zone:1436}",

	-- Step 25: Class trainer
	["Class trainer"] = "Klassenlehrer",
	-- {object:2100} Old Town · {object:2098} Cathedral Square · {object:2101} Mage Quarter · {object:28027} Dwarven District
	["While you're in the city: Warriors and Rogues train in {object:2100}, Paladins and Priests in the Cathedral of Light across {object:2098}, Mages and Warlocks in the {object:2101}, Hunters in the {object:28027}."] = "Wenn du schon in der Stadt bist: Krieger und Schurken trainieren in {object:2100}, Paladine und Priester in der Kathedrale des Lichts gegenüber von {object:2098}, Magier und Hexenmeister im {object:2101}, Jäger im {object:28027}.",

	-- Step 27: High Priestess Laurena
	-- {npc:376} High Priestess Laurena · {object:2098} Cathedral Square · {npc:1646} Baros Alexston
	["{npc:376} is in the Cathedral of Light, across {object:2098} from {npc:1646}."] = "{npc:376} ist in der Kathedrale des Lichts, gegenüber von {npc:1646} auf {object:2098}.",

	-- Step 28: Dungar Longdrink
	-- {npc:352} Dungar Longdrink
	["{npc:352}, the gryphon master"] = "{npc:352}, der Greifenmeister",

	-- Step 29: Sentinel Hill
	-- {npc:234} Gryan Stoutmantle · {npc:821} Captain Danuvin · {npc:491} Quartermaster Lewis · {npc:878} Scout Galiaan · {npc:523} Thor
	["{npc:234} and {npc:821} stand at the top of the stone tower. {npc:491} is in the tower, {npc:878} on the south side of the hill, next to the inn and {npc:523} the gryphon master."] = "{npc:234} und {npc:821} stehen oben auf dem Steinturm. {npc:491} ist im Turm, {npc:878} auf der Südseite des Hügels, neben dem Gasthaus und {npc:523}, dem Greifenmeister.",
	-- {npc:491} Quartermaster Lewis · {zone:1453} Stormwind
	["{npc:491}, inside: back from {zone:1453}"] = "{npc:491}, drinnen: zurück aus {zone:1453}",
	-- {npc:8931} Innkeeper Heather · {npc:878} Scout Galiaan
	["{npc:8931}, beside {npc:878}: the walks back from the farms"] = "{npc:8931}, neben {npc:878}: die Wege zurück von den Farmen",
	-- {npc:253092} Alba Fairmoon · {npc:878} Scout Galiaan
	["{npc:253092}, beside {npc:878}"] = "{npc:253092}, neben {npc:878}",

	-- Step 31: Goretusk Livers as you go
	-- plural, as words: Goretusk Livers = {item:723} Goretusk Liver
	["Goretusk Livers as you go"] = "Geiferzahnlebern unterwegs",
	-- plural, as words: Goretusks = {npc:157} Goretusk · Young Goretusks = {npc:454} Young Goretusk
	["Goretusks and Young Goretusks root along every leg of this loop: kill the ones you pass for the pie's livers."] = "Goretusks und Junge Geiferzähne wühlen an jedem Abschnitt dieser Runde: Töte die, an denen du vorbeikommst, für die Lebern der Pastete.",

	-- Step 32: Stringy Vulture Meat as you go
	-- {item:729} Stringy Vulture Meat
	["{item:729} as you go"] = "{item:729} unterwegs",
	["Fleshrippers circle the fields along this loop: kill the ones you pass for the stew's meat."] = "Fleshrippers streifen auf dieser Runde über die Felder: Töte die, an denen du vorbeikommst, für das Fleisch des Eintopfs.",
	-- {item:729} Stringy Vulture Meat
	["{item:729}: Fleshrippers"] = "{item:729}: Fleischreißer",

	-- Step 33: Red Leather Bandanas as you go
	-- {quest:153} Red Leather Bandanas
	["{quest:153} as you go"] = "{quest:153} unterwegs",
	-- {item:829} Red Leather Bandana · {object:290} Furlbrow's Wardrobe
	["Every Defias on this loop can drop a {item:829}: the Trappers and Smugglers, and the guards at {object:290}."] = "Jeder Defias auf dieser Runde kann ein {item:829} fallen lassen: die Trappers und Smugglers sowie die Wachen bei {object:290}.",

	-- Step 34: Defias Trappers and Smugglers
	-- plural, as words: Defias Trappers = {npc:504} Defias Trapper
	["Defias Trappers and Smugglers"] = "Fallensteller der Defias und Schmuggler",
	-- {area:108} Sentinel Hill · {area:918} Molsen Farm
	-- plural, as words: Defias Trappers = {npc:504} Defias Trapper
	["North-west from {area:108} toward {area:918}: Defias Trappers and Smugglers camp in the fields between them."] = "Nordwestlich von {area:108} in Richtung {area:918}: Fallensteller der Defias und Schmuggler lagern auf den Feldern dazwischen.",

	-- Step 35: Molsen Farm's well
	-- {area:918} Molsen Farm
	["{area:918}'s well"] = "Der Brunnen von {area:918}",
	["Fill the vial at the farm's well"] = "Füll die Phiole am Brunnen des Hofs",

	-- Step 36: The gnoll hills
	["The gnoll hills"] = "Die Gnollhügel",
	-- {area:111} Jangolode Mine · {area:916} The Jansen Stead
	-- plural, as words: Riverpaw Gnolls = {npc:117} Riverpaw Gnoll
	["North to the hills above {area:111}: Riverpaw Gnolls and Scouts (level 11-13) roam there, east toward the {area:916}. The gnolls further south and west are 13-19: stay in the north hills.\nCareful: Gnolls that stand close together tend to join a fight as a group. Pulling one at a time is safer."] = "Nach Norden in die Hügel oberhalb von {area:111}: Dort streifen Gnolle der Flusspfoten und Späher (Stufe 11-13) umher, nach Osten hin zum {area:916}. Die Gnolle weiter südlich und westlich sind Stufe 13-19: Bleib in den nördlichen Hügeln.\nVorsicht: Gnolle, die nah beieinander stehen, greifen oft als Gruppe in den Kampf ein. Einzeln zu ziehen ist sicherer.",
	-- plural, as words: Gnoll Paws = {item:725} Gnoll Paw
	["Gnoll Paws"] = "Gnolltatzen",

	-- Step 37: The Longshore murlocs
	-- {area:2} Longshore
	["The {area:2} murlocs"] = "Die Murlocs von {area:2}",
	-- {area:916} The Jansen Stead
	-- plural, as words: Murloc Coastrunners = {npc:126} Murloc Coastrunner
	["Murloc Coastrunners and Raiders line the north coast from above the mine east toward the {area:916}: work along the beach eastward. They flee at low health: pull one at a time."] = "Murlocküstenläufer und Räuber säumen die Nordküste von oberhalb der Mine bis zum {area:916}: Arbeite dich am Strand nach Osten vor. Sie fliehen bei niedriger Gesundheit: Zieh sie einzeln.",
	-- plural, as words: Longshore Murloc Gills = {item:254548} Longshore Murloc Gill
	["Longshore Murloc Gills"] = "Murlockiemen von Longshore",

	-- Step 38: Furlbrow's Wardrobe
	-- {object:290} Furlbrow's Wardrobe · {area:916} The Jansen Stead · {npc:502} Benny Blaanco
	["{object:290} stands in the ruined house east of the mine, on the way to the {area:916}.\nCareful: Two Defias stand guard inside, one of them the level 15 named {npc:502}. They are linked, so attacking either one brings both."] = "{object:290} steht im zerstörten Haus östlich der Mine, auf dem Weg zum {area:916}.\nVorsicht: Zwei Defias bewachen das Innere, einer davon der benannte {npc:502} der Stufe 15. Sie sind verbunden, ein Angriff auf einen zieht also beide an.",
	-- {object:290} Furlbrow's Wardrobe
	["{object:290}; inside"] = "{object:290}; drinnen",

	-- Step 39: The Jansen Stead
	["Sacks of Oats in the fields around the farm"] = "Haferbündel auf den Feldern rund um die Farm",
	["Fill the vial at the well"] = "Füll die Phiole am Brunnen",

	-- Step 40: Harvest Watchers north of Saldean's Farm
	-- {area:107} Saldean's Farm
	-- plural, as words: Harvest Watchers = {npc:114} Harvest Watcher
	["Harvest Watchers north of {area:107}"] = "Erntebehüter nördlich von {area:107}",
	-- {area:916} The Jansen Stead · {area:107} Saldean's Farm · {quest:9} The Killing Fields · {item:732} Okra · {item:255155} Precessive Autocognition Assembly · {npc:573} Foe Reaper 4000
	-- plural, as words: Harvest Watchers = {npc:114} Harvest Watcher · Harvest Golems = {npc:36} Harvest Golem · Harvest Reapers = {npc:115} Harvest Reaper
	["On the way south from the {area:916} to {area:107}: Harvest Watchers (level 14-15) work the fields west of the road. Stick to them: they are the only mechanicals that count for {quest:9}, and they drop everything else here too: the isosprings, gyrostabilizers, {item:732} and sometimes a {item:255155}. Harvest Golems drop some of the parts but don't count, and the Harvest Reapers (17) are too high. {npc:573}, a level 20 rare, walks these fields: leave it alone."] = "Auf dem Weg nach Süden von {area:916} nach {area:107}: Erntewächter ({npc:114}, Stufe 14-15) arbeiten auf den Feldern westlich der Straße. Bleib bei ihnen: Sie sind die einzigen Mechanischen, die für {quest:9} zählen, und sie lassen hier auch alles andere fallen: die Isofedern, Gyrostabilisatoren, {item:732} und manchmal {item:255155}. Erntegolems ({npc:36}) lassen einige Teile fallen, zählen aber nicht, und die Erntemäher ({npc:115}, 17) sind zu hoch. {npc:573}, ein seltener Gegner der Stufe 20, läuft über diese Felder: Lass ihn in Ruhe.",
	-- {area:107} Saldean's Farm · {npc:573} Foe Reaper 4000
	-- plural, as words: Harvest Watchers = {npc:114} Harvest Watcher
	["Harvest Watchers, by {area:107} away from {npc:573}"] = "",
	-- {item:814} Flask of Oil · {npc:392} Captain Grayson · {area:115} Westfall Lighthouse
	["{item:814}: keep five for {npc:392} at the {area:115}, later on the route"] = "{item:814}: Behalte fünf für {npc:392} am {area:115}, später auf der Route",

	-- Step 41: Finish the Goretusk Livers
	-- plural, as words: Goretusk Livers = {item:723} Goretusk Liver
	["Finish the Goretusk Livers"] = "Schließe die Geiferzahnlebern ab",
	-- {area:107} Saldean's Farm
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["Still short of eight? Young Goretusks root in the fields just west of {area:107}."] = "Noch keine acht? Junge Geiferzähne wühlen auf den Feldern direkt westlich von {area:107}.",

	-- Step 42: Finish the Stringy Vulture Meat
	-- {item:729} Stringy Vulture Meat
	["Finish the {item:729}"] = "Schließe {item:729} ab",
	-- {area:107} Saldean's Farm
	-- plural, as words: Young Fleshrippers = {npc:199} Young Fleshripper
	["Still short of three? Young Fleshrippers circle the fields north-west of {area:107}."] = "Noch keine drei? Junge Fleischreißer streifen über die Felder nordwestlich von {area:107}.",

	-- Step 44: Finish the Red Leather Bandanas
	-- {quest:153} Red Leather Bandanas
	["Finish the {quest:153}"] = "Schließe {quest:153} ab",
	-- {area:108} Sentinel Hill
	-- plural, as words: Defias Smugglers = {npc:95} Defias Smuggler
	["Still short of fifteen? Defias Smugglers and Trappers camp in the fields west of {area:108}, away from Vultros."] = "",

	-- Step 45: Sentinel Hill
	-- {npc:266} Wiley the Black · {area:69} Lakeshire
	["For {npc:266} in {area:69}, Redridge"] = "Für {npc:266} in {area:69}, Rotkammgebirge",

	-- Step 46: Jangolode Mine
	-- {area:918} Molsen Farm · {area:111} Jangolode Mine
	-- plural, as words: Kobold Diggers = {npc:1236} Kobold Digger
	["Back north past {area:918} to the mine.\nCareful: pull the four Kobold Diggers from the mouth of {area:111}, one at a time. There is no need to go deeper."] = "Zurück nach Norden an {area:918} vorbei zur Mine.\nVorsicht: Zieh die vier Koboldbuddler ({npc:1236}) einzeln vom Eingang von {area:111} weg. Tiefer musst du nicht.",
	-- plural, as words: Kobold Diggers = {npc:1236} Kobold Digger
	["Kobold Diggers"] = "Koboldbuddler",

	-- Step 47: The Gold Coast Quarry
	-- {area:113} Gold Coast Quarry
	["The {area:113}"] = "{area:113}",
	-- {area:918} Molsen Farm
	-- plural, as words: Riverpaw Miners = {npc:1426} Riverpaw Miner
	["South-west to the coast, west of {area:918}. Riverpaw Miners work the quarry.\nCareful: pull the Riverpaw Miners away from the quarry mouth. The Defias stand close together inside the cave."] = "Nach Südwesten an die Küste, westlich von {area:918}. Flusspfotenbergarbeiter ({npc:1426}) arbeiten im Steinbruch.\nVorsicht: Zieh die Flusspfotenbergarbeiter vom Eingang des Steinbruchs weg. Die Defias stehen in der Höhle dicht beieinander.",
	-- plural, as words: Riverpaw Miners = {npc:1426} Riverpaw Miner
	["Riverpaw Miners"] = "Minenarbeiter der Flusspfoten",

	-- Step 48: Moonbrook: kill these as you meet them
	-- {area:20} Moonbrook
	["{area:20}: kill these as you meet them"] = "{area:20}: Töte diese, wenn sie dir begegnen",
	-- {area:108} Sentinel Hill · {area:20} Moonbrook · {object:1166} Alexston's Chest · {area:219} Alexston Farmstead · {npc:1646} Baros Alexston
	-- plural, as words: Defias Pillagers = {npc:589} Defias Pillager
	["Defias Pillagers and Looters hold the farms west of {area:108}, between the coast road and {area:20}. {object:1166} stands in the farmhouse at the {area:219}, among them: {npc:1646}' compass is inside.\nCareful: the Pillagers and Looters crowd the Alexston farm and the quarry entrance. Pull one out into the open before fighting it."] = "Defiasplünderer ({npc:589}) und Diebe halten die Höfe westlich von {area:108}, zwischen der Küstenstraße und {area:20}. {object:1166} steht im Bauernhaus von {area:219} zwischen ihnen: Darin liegt der Kompass von {npc:1646}.\nVorsicht: Die Plünderer und Diebe drängen sich auf dem Alexstonhof und am Eingang des Steinbruchs. Zieh einen ins Freie, bevor du kämpfst.",
	-- {item:2998} A Simple Compass · {object:1166} Alexston's Chest
	["{item:2998}, from {object:1166}"] = "{item:2998}, aus {object:1166}",

	-- Step 49: Sentinel Hill
	-- {npc:523} Thor
	["{npc:523}, on the south side of the hill"] = "{npc:523}, an der Südseite des Hügels",

	-- Step 51: High Priestess Laurena
	-- {npc:376} High Priestess Laurena
	["{npc:376} is in the Cathedral of Light."] = "{npc:376} ist in der Kathedrale des Lichts.",

	-- Step 53: The Tome of Divinity
	-- {npc:6171} Duthorian Rall · {npc:6173} Gazin Tenorm · {npc:6174} Stephanie Turner · {object:2096} Trade District · {item:2589} Linen Cloth
	["{npc:6171} and {npc:6173} are in the Cathedral of Light; {npc:6174} stands in the {object:2096} and asks for ten {item:2589} (humanoids drop it; the Auction House sells it)."] = "{npc:6171} und {npc:6173} sind in der Kathedrale des Lichts; {npc:6174} steht im {object:2096} und verlangt zehn {item:2589} (Humanoide lassen es fallen; das Auktionshaus verkauft es).",
	-- {quest:2998} Tome of Divinity
	["Right-click the {quest:2998} he gives you"] = "Rechtsklick auf das {quest:2998}, das er dir gibt",
	-- {item:2589} Linen Cloth · {zone:1436} Westfall · {object:2096} Trade District
	["{item:2589}: you have it from {zone:1436}'s Defias; if not, buy it at the Auction House in the {object:2096}"] = "",
	-- {npc:6172} Henze Faulk · {area:86} Stone Cairn Lake
	["{npc:6172}, by {area:86} in Elwynn, on the road to Redridge"] = "{npc:6172}, bei {area:86} im Wald von Elwynn, an der Straße nach Rotkammgebirge",

	-- Step 54: Stormwind
	-- {zone:1453} Stormwind · {object:28027} Dwarven District
	["{zone:1453}'s {object:28027}"] = "Das {object:28027} von {zone:1453}",

	-- Step 55: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "Tiefenbahn nach {zone:1455}",

	-- Step 56: Shaman training
	["Shaman training"] = "Schamanenausbildung",
	-- {zone:1453} Stormwind · {area:2257} Deeprun Tram · {object:28027} Dwarven District · {zone:1455} Ironforge · {npc:258098} Eldrun Stormbreaker
	["Head to {zone:1453}. It has no shaman trainer: take the {area:2257} from the {object:28027} to {zone:1455}, train with {npc:258098}, then ride the tram back for the boat."] = "Geh nach {zone:1453}. Dort gibt es keinen Schamanen-Lehrer: Nimm die {area:2257} vom {object:28027} nach {zone:1455}, trainiere bei {npc:258098} und fahre dann die Straßenbahn zurück für das Schiff.",

	-- Step 57: Tram to Ironforge
	-- {area:16919} Hall of Thanes · {area:2257} Deeprun Tram · {object:28027} Dwarven District · {zone:1455} Ironforge
	["For your {area:16919} run: the {area:2257} from the {object:28027} to {zone:1455}."] = "Für deinen Run durch {area:16919}: die {area:2257} vom {object:28027} nach {zone:1455}.",

	-- Step 58: Thom Filch and Afadra Dunwall
	-- {npc:265003} Thom Filch · {npc:264943} Afadra Dunwall
	["{npc:265003} and {npc:264943}"] = "{npc:265003} und {npc:264943}",
	-- {area:16919} Hall of Thanes · {npc:265003} Thom Filch · {npc:264943} Afadra Dunwall · {object:171709} High Seat
	["For your {area:16919} run: {npc:265003} and {npc:264943} stand a few steps apart on the city's west side, west of the {object:171709}. The hall's door is a short walk further west."] = "Für deinen Run durch {area:16919}: {npc:265003} und {npc:264943} stehen ein paar Schritte voneinander entfernt auf der Westseite der Stadt, westlich von {object:171709}. Die Tür der Halle liegt ein kurzes Stück weiter westlich.",

	-- Step 59: Hall of Thanes
	-- {area:16919} Hall of Thanes · {zone:1455} Ironforge · {npc:264943} Afadra Dunwall · {npc:261319} Durgen Dirgehammer · {object:147516} Dark Iron · {npc:265002} Ghostly Attendant · {npc:261306} Faldrim Anvilmar · {item:281030} Treaty of Understanding
	-- plural, as words: Enraged Apparitions = {npc:263389} Enraged Apparition · Tormented Souls = {npc:263390} Tormented Soul · Dwarven Heirlooms = {item:274289} Dwarven Heirloom
	["{area:16919} is a dungeon for a group of five at about level 15 to 16, under {zone:1455}. Its door is on the west side of the city, a short walk west of {npc:264943}.\nInside: the Enraged Apparitions and Tormented Souls are {npc:264943}'s, the Dwarven Heirlooms Thom's, and {npc:261319}, the {object:147516} commander deep in the vaults, carries the head King Magni wants. A {npc:265002} inside gives An Ancient Grudge, for {npc:261306}, and takes it back there; a {item:281030} found inside starts a quest for King Magni."] = "{area:16919} ist ein Dungeon für eine Gruppe aus fünf Spielern, etwa Stufe 15 bis 16, unter {zone:1455}. Der Eingang liegt auf der Westseite der Stadt, ein kurzes Stück westlich von {npc:264943}.\nDrinnen: Die wütenden Erscheinungen und gepeinigten Seelen sind für {npc:264943}, die zwergischen Erbstücke für Thom, und {npc:261319}, der Kommandant der {object:147516} tief in den Gewölben, trägt den Kopf, den König Magni haben will. Ein {npc:265002} drinnen gibt „Ein uralter Groll“ für {npc:261306} und nimmt die Quest dort auch wieder entgegen; {item:281030} (drinnen zu finden) startet eine Quest für König Magni.",
	-- {quest:96403} Important Heirlooms
	["{quest:96403}: the heirlooms, inside"] = "{quest:96403}: die Erbstücke, drinnen",
	-- {quest:96394} The Restless Dead
	["{quest:96394}, inside"] = "{quest:96394}, drinnen",
	-- {quest:96393} Old Ironforge Incursion · {npc:261319} Durgen Dirgehammer
	["{quest:96393}: {npc:261319}, inside"] = "{quest:96393}: {npc:261319}, drinnen",

	-- Step 62: King Magni Bronzebeard
	-- {quest:96393} Old Ironforge Incursion · {object:171709} High Seat
	["{quest:96393}: King Magni sits on the {object:171709}, east of the hall's door."] = "{quest:96393}: König Magni sitzt auf {object:171709}, östlich der Tür der Halle.",

	-- Step 64: Back to Stormwind
	-- {zone:1453} Stormwind
	["Back to {zone:1453}"] = "Zurück nach {zone:1453}",
	-- {object:171524} Tinker Town · {zone:1453} Stormwind · {object:28027} Dwarven District
	["Ride the tram back from {object:171524} to {zone:1453}'s {object:28027}."] = "Fahre mit der Tiefenbahn von {object:171524} zurück zum {object:28027} von {zone:1453}.",
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "Tiefenbahn nach {zone:1453}",

	-- Step 65: Stormwind
	-- {object:2100} Old Town · {object:2101} Mage Quarter · {object:28027} Dwarven District
	["Trainers: {object:2100} (Warriors, Rogues), the Cathedral (Paladins, Priests), the {object:2101} (Mages, Warlocks), the {object:28027} (Hunters), the Park (Druids)."] = "Lehrer: {object:2100} (Krieger, Schurken), die Kathedrale (Paladine, Priester), das {object:2101} (Magier, Hexenmeister), das {object:28027} (Jäger), der Park (Druiden).",
	["In through the main gate (already done if you are in the city)"] = "Durch das Haupttor hinein (schon erledigt, wenn du in der Stadt bist)",
	["Level 12, 14 and 16 spells"] = "Zauber der Stufen 12, 14 und 16",

	-- Step 66: Back to Stormwind
	-- {zone:1453} Stormwind · {object:28027} Dwarven District
	["Ride the tram back: it comes out in {zone:1453}'s {object:28027}, where the errands below start."] = "Fahr mit der Tiefenbahn zurück: Sie kommt im {object:28027} von {zone:1453} an, wo die Besorgungen unten beginnen.",

	-- Step 67: Stormwind
	-- {item:2449} Earthroot · {zone:1439} Darkshore · {npc:1313} Maria Lumere
	["{item:2449} for Gathering the Cure (6123) in {zone:1439}: {npc:1313}, Alchemy Supplies; herbalists pick it there instead"] = "{item:2449} für Das Heilmittel sammeln (6123) in {zone:1439}: {npc:1313}, Alchemiebedarf; Kräuterkundige pflücken es stattdessen dort",
	-- {npc:1416} Grimand Elmore · {npc:1343} Mountaineer Stormpike · {zone:1432} Loch Modan
	["{npc:1416}: his package for {npc:1343} in {zone:1432}, later on the route"] = "{npc:1416}: sein Paket für {npc:1343} in {zone:1432}, später auf der Route",
	-- {npc:7232} Borgus Steelhand · {object:28027} Dwarven District · {area:442} Auberdine
	["{npc:7232}, {object:28027}: for his brother in {area:442}"] = "{npc:7232}, {object:28027}: für seinen Bruder in {area:442}",
	-- {npc:268568} Roy Lewells
	["{npc:268568}, in the Park: wrapped reading material for the Royal Library"] = "",
	-- {npc:2504} Donyal Tovald · {object:2117} Stormwind Keep
	["{npc:2504}, in {object:2117}'s Royal Library"] = "",

	-- Step 68: Gelman Stonehand
	["talk to the trainer"] = "Sprich mit dem Lehrer",

	-- Step 71: Jennea Cannon
	-- {npc:5497} Jennea Cannon · {quest:1861} Mirror Lake
	["{npc:5497}, Wizard's Sanctum: {quest:1861}"] = "{npc:5497}, Magiersanktum: {quest:1861}",

	-- Step 73: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Warrior fastest."] = "Wenn du schon hier bist: Lerne {spell:202} bei {npc:11867} ({object:2096}, 10 Silber); Zweihandwaffen leveln einen Krieger am schnellsten.",

	-- Step 74: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Paladin fastest."] = "Wenn du schon hier bist: Lerne {spell:202} bei {npc:11867} ({object:2096}, 10 Silber); Zweihandwaffen leveln einen Paladin am schnellsten.",

	-- Step 75: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Wenn du schon hier bist: Lerne Stäbe bei {npc:11867} ({object:2096}, 10 Silber); die Nahkampfwaffe eines Jägers besteht vor allem aus ihren Werten, und Zweihandwaffen haben davon am meisten.",

	-- Step 76: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Swords from {npc:11867} ({object:2096}, 10 silver); a sword in the main hand levels a Rogue steadily."] = "Wenn du schon hier bist: Lerne Schwerter bei {npc:11867} ({object:2096}, 10 Silber); ein Schwert in der Haupthand levelt einen Schurken zuverlässig.",

	-- Step 77: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Wenn du schon hier bist: Lerne Stäbe bei {npc:11867} ({object:2096}, 10 Silber); ein Stab hat beim Leveln mehr Zauberwerte als eine Einhandwaffe.",

	-- Step 79: Fishin' Time
	-- {npc:5494} Catherine Leland · {object:2096} Trade District · {npc:267118} Gilbert Gray
	["{npc:5494} sells fishing supplies along the canal just west of the {object:2096}; {npc:267118} fishes at the harbor, on the way to the boat."] = "{npc:5494} verkauft Angelbedarf am Kanal direkt westlich von {object:2096}; {npc:267118} angelt am Hafen, auf dem Weg zum Schiff.",
	-- {item:6529} Shiny Bauble · {npc:5494} Catherine Leland
	["{item:6529}, from {npc:5494}"] = "{item:6529}, von {npc:5494}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north past {area:918} to the mine: Kobold Diggers work inside."] = "Zurück nach Norden an {area:918} vorbei zur Mine: Koboldbuddler arbeiten drinnen.",
	-- ["Back to {area:108}"] = "Zurück nach {area:108}",
	-- ["Defensive Stance"] = "Verteidigungshaltung",
	-- ["Defias Pathstalkers and Knuckledusters walk {area:20}; Highwaymen (level 17) patrol the hills south and east of it in pairs: pull them apart. {area:1581} entrance in the smithy is a group dungeon."] = "Pfadpirscher und Knöchelhauer der Defias streifen durch {area:20}; Straßenräuber der Defias (Stufe 17) patrouillieren paarweise durch die Hügel südlich und östlich davon: Zieh sie auseinander. Der Eingang zu {area:1581} in der Schmiede ist ein Gruppendungeon.",
	-- ["Defias Pillagers and Looters hold the farms west of {area:108}, between the coast road and {area:20}."] = "Plünderer und Ausplünderer der Defias halten die Höfe westlich von {area:108}, zwischen der Küstenstraße und {area:20}.",
	-- ["Defias Pillagers and Looters hold the farms west of {area:108}, between the coast road and {area:20}. {object:1166} stands in the farmhouse at the {area:219}, among them: {npc:1646}' compass is inside.\nCareful: The {area:113} cave holds many Defias packed together, so it is easy to pull several at once there."] = "Defias Pillagers und Looters halten die Höfe westlich von {area:108}, zwischen der Küstenstraße und {area:20}. {object:1166} steht im Bauernhaus bei {area:219}, mitten unter ihnen: Der Kompass von {npc:1646} liegt darin.\nVorsicht: In der Höhle des {area:113} stehen viele Defias dicht gedrängt, dort ist es leicht, mehrere auf einmal zu ziehen.",
	-- ["Fly or ride to {zone:1453}. Trainers: {object:2100} (Warriors, Rogues), the Cathedral (Paladins, Priests), the {object:2101} (Mages, Warlocks), the Park (Druids)."] = "Flieg oder reite nach {zone:1453}. Lehrer: {object:2100} (Krieger, Schurken), die Kathedrale (Paladine, Priester), {object:2101} (Magier, Hexenmeister), der Park (Druiden).",
	-- ["Fly or ride to {zone:1453}. Trainers: {object:2100} (Warriors, Rogues), the Cathedral (Paladins, Priests), the {object:2101} (Mages, Warlocks), the Park (Druids). {npc:11026} works in the {object:28027}, {npc:279} in the {object:2096}."] = "Flieg oder reite nach {zone:1453}. Lehrer: {object:2100} (Krieger, Schurken), die Kathedrale (Paladine, Priester), {object:2101} (Magier, Hexenmeister), der Park (Druiden). {npc:11026} arbeitet in {object:28027}, {npc:279} in {object:2096}.",
	-- ["Fly or ride to {zone:1453}. {npc:376} is in the Cathedral of Light."] = "Flieg oder reite nach {zone:1453}. {npc:376} ist in der Kathedrale des Lichts.",
	-- ["Fly or ride to {zone:1453}. {npc:5480} trains warriors in {object:2100}; {npc:6089} and {npc:6090} stand together by the {object:2152} there. {npc:6090} fights you for his mug."] = "Flieg oder reite nach {zone:1453}. {npc:5480} bildet in {object:2100} Krieger aus; {npc:6089} und {npc:6090} stehen dort zusammen bei {object:2152}. {npc:6090} kämpft mit dir um seinen Krug.",
	-- ["Fly or walk to {zone:1453}. Trainers: {object:2100} (Warriors, Rogues), the Cathedral (Paladins, Priests), the {object:2101} (Mages, Warlocks), the Park (Druids)."] = "Flieg oder geh nach {zone:1453}. Lehrer: {object:2100} (Krieger, Schurken), die Kathedrale (Paladine, Priester), {object:2101} (Magier, Hexenmeister), der Park (Druiden).",
	-- ["Fly or walk to {zone:1453}. {npc:376} is in the Cathedral of Light."] = "Flieg oder geh nach {zone:1453}. {npc:376} ist in der Kathedrale des Lichts.",
	-- ["Fly or walk to {zone:1453}. {npc:5480} trains warriors in {object:2100}; {npc:6089} and {npc:6090} stand together by the {object:2152} there. {npc:6090} fights you for his mug."] = "Flieg oder geh nach {zone:1453}. {npc:5480} bildet in {object:2100} Krieger aus; {npc:6089} und {npc:6090} stehen dort zusammen bei {object:2152}. {npc:6090} kämpft mit dir um seinen Krug.",
	-- ["Follow the road from Elwynn into {area:40}: the Furlbrows sit by their burned farm, the first one on the road. Pick up oats from any {object:2724} you pass on the loop: the rest are gathered in the fields here on the way back."] = "Folge der Straße von Elwynn nach {area:40}: Die Furlbrows wohnen bei ihrer abgebrannten Farm, die erste Familie an der Straße. Nimm Hafer von jedem {object:2724} mit, an dem du auf der Runde vorbeikommst: Der Rest wird auf dem Rückweg auf den Feldern hier gesammelt.",
	-- ["Follow the road from Elwynn into {zone:1436}: the Furlbrows sit by their burned farm, the first one on the road. Collect the oats from the Sacks of Oats in the fields as you go."] = "Folge der Straße aus Elwynn nach {zone:1436}: Die Furlbrows sitzen bei ihrem niedergebrannten Hof, dem ersten an der Straße. Sammle unterwegs den Hafer aus den Hafersäcken auf den Feldern.",
	-- ["Follow the road north. {npc:233} stands outside, {npc:235} in the house, {npc:253395} in the barn to the west."] = "Folge der Straße nach Norden. {npc:233} steht draußen, {npc:235} im Haus, {npc:253395} in der Scheune im Westen.",
	-- ["For {npc:11026} in {zone:1453}'s {object:28027}"] = "Für {npc:11026} in {object:28027} in {zone:1453}",
	-- ["Further north along the road. The Furlbrows sit by their burned farm. Collect the oats from the Sacks of Oats in the fields as you go and fill the vial at the stead's well."] = "Weiter nördlich an der Straße. Die Furlbrows sitzen bei ihrem niedergebrannten Hof. Sammle unterwegs den Hafer aus den Hafersäcken auf den Feldern und füll die Phiole am Brunnen des Hofs.",
	-- ["Further north along the road. The Furlbrows sit by their burned farm. Collect the oats from the Sacks of Oats in the fields as you go."] = "Weiter nördlich an der Straße. Die Furlbrows sitzen bei ihrem niedergebrannten Hof. Sammle unterwegs den Hafer aus den Hafersäcken auf den Feldern.",
	-- ["Harvest Watchers"] = "Erntebehüter",
	-- ["Harvest Watchers and Golems work the fields around {area:918}; they drop the isosprings, gyrostabilizers, {item:732} and sometimes a {item:255155}. {npc:573}, a level 20 rare, walks here: leave it alone."] = "Harvest Watchers und Golems bearbeiten die Felder rund um {area:918}; sie lassen die Isosprings, Gyrostabilisatoren, {item:732} und manchmal ein {item:255155} fallen. {npc:573}, ein Rare der Stufe 20, läuft hier herum: Lass ihn in Ruhe.",
	-- ["Hearthstone on cooldown? Follow the road north-east."] = "Ruhestein noch nicht bereit? Folge der Straße nach Nordosten.",
	-- ["Murloc Coastrunners and Raiders line the beach north of the mine. They flee at low health: pull one at a time."] = "Murlocküstenläufer und Murlocräuber säumen den Strand nördlich der Mine. Bei wenig Gesundheit fliehen sie: Zieh einen nach dem anderen.",
	-- ["North along the road from {area:87} to {zone:1453}: {npc:6122} waits in the cellar of the {object:2164}, in the {object:2101}. Use the {item:6928} at the summoning circle there and defeat the voidwalker it calls, then back south through {area:87} to {zone:1436}."] = "Folge der Straße von {area:87} nach Norden bis {zone:1453}: {npc:6122} wartet im Keller von {object:2164} im {object:2101}. Benutze dort am Beschwörungskreis {item:6928} und besiege den Leerwandler, der dabei erscheint; dann zurück nach Süden durch {area:87} nach {zone:1436}.",
	-- ["North of Molsen Farm. Defias Trappers and Smugglers camp outside the mine, Kobold Diggers work inside. {object:290} stands by the ruined house east of the mine."] = "Nördlich von Molsens Hof. Fallensteller und Schmuggler der Defias lagern vor der Mine, Koboldbuddler arbeiten drinnen. {object:290} steht beim zerstörten Haus östlich der Mine.",
	-- ["North of Molsen Farm. Defias Trappers and Smugglers camp outside the mine. {object:290} stands by the ruined house east of the mine."] = "Nördlich von Molsens Hof. Fallensteller und Schmuggler der Defias lagern vor der Mine. {object:290} steht beim zerstörten Haus östlich der Mine.",
	-- ["On the way south from the {area:916} to {area:107}: Harvest Watchers (level 14-15) and Golems work the fields west of the road; they drop the isosprings, gyrostabilizers, {item:732} and sometimes a {item:255155}. {npc:573}, a level 20 rare, walks these fields: leave it alone."] = "Auf dem Weg nach Süden von {area:916} nach {area:107}: Erntebehüter (Stufe 14-15) und Golems bearbeiten die Felder westlich der Straße; sie lassen die Isosprings, Gyrostabilisatoren, {item:732} und manchmal eine {item:255155} fallen. {npc:573}, ein Rare der Stufe 20, läuft über diese Felder: Lass ihn in Ruhe.",
	-- ["Only if he takes the isosprings alone"] = "Nur wenn er die Golemisofedern allein annimmt",
	-- ["Ride to {zone:1453}. It has no shaman trainer: take the {area:2257} from the {object:28027} to {zone:1455}, train with {npc:258098}, then ride the tram back for the boat."] = "Reite nach {zone:1453}. Dort gibt es keinen Schamanenlehrer: Nimm {area:2257} von {object:28027} nach {zone:1455}, trainiere bei {npc:258098} und fahr dann mit der Bahn zurück zum Schiff.",
	-- ["Riverpaw Gnolls and Scouts (level 11-13) roam the hills south of the coast, from above {area:111} east to the {area:916}. The gnolls further south and west are 13-19: stay in the north hills."] = "Flusszahngnolle und -späher (Stufe 11-13) streifen durch die Hügel südlich der Küste, von oberhalb {area:111} ostwärts bis zur {area:916}. Die Gnolle weiter südlich und westlich sind Stufe 13-19: Bleib in den nördlichen Hügeln.",
	-- ["Riverpaw Gnolls and Scouts roam the hills between the coast and the {area:916}."] = "Gnolle und Späher der Flusspfoten streifen durch die Hügel zwischen der Küste und {area:916}.",
	-- ["Sacks of Oats"] = "Hafersäcke",
	-- ["South-west to the coast, west of {area:918}. Riverpaw Miners work the quarry."] = "Nach Südwesten zur Küste, westlich von {area:918}. Minenarbeiter der Flusspfoten arbeiten im Steinbruch.",
	-- ["Still short of fifteen? Defias Trappers camp in the fields just west of {area:108}."] = "Noch keine fünfzehn? Fallensteller der Defias lagern auf den Feldern direkt westlich von {area:108}.",
	-- ["The gnoll hills"] = "Die Gnollhügel",
	-- ["The mine is south-west of the gnoll camps. {item:247816} lie near the entrance; Kobold Geomancers hold the tunnels."] = "Die Mine liegt südwestlich der Gnolllager. {item:247816} liegen nahe dem Eingang; Koboldgeomanten halten die Tunnel.",
	-- ["The mine is south-west of the gnoll camps. {item:247816} lie near the entrance; Kobold Geomancers hold the tunnels.\nCareful: {npc:471} (7-10), the Mine Spiders (7-9) and {npc:248474} (7) are elites deep in the mine: pull the kobolds one at a time near the entrance and back out if an elite comes; they're easier with a friend."] = "Die Mine liegt südwestlich der Gnolllager. {item:247816} liegen nahe dem Eingang; Koboldgeomanten halten die Tunnel.\nVorsicht: {npc:471} (7-10), die Minenspinnen (7-9) und {npc:248474} (7) sind Elitegegner tief in der Mine: Zieh die Kobolde nahe dem Eingang einzeln und zieh dich zurück, wenn eine Elite kommt; zu zweit sind sie leichter.",
	-- ["The north coast"] = "Die Nordküste",
	-- ["The western farms"] = "Die westlichen Höfe",
	-- ["The {area:54}'s entrance"] = "Der Eingang der {area:54}",
	-- ["West of Molsen Farm, toward the coast. Riverpaw Miners work the quarry."] = "Westlich von Molsens Hof, Richtung Küste. Minenarbeiter der Flusspfoten arbeiten im Steinbruch.",
	-- ["West of Saldean's. Harvest Watchers and Golems work the fields; they drop the isosprings, gyrostabilizers, {item:732} and sometimes a {item:255155}. {npc:573}, a level 20 rare, walks here: leave it alone. Keep killing Goretusks and Fleshrippers on every leg of this loop."] = "Westlich von Saldeans Hof. Erntebehüter und Erntegolems arbeiten auf den Feldern; sie lassen die Golemisofedern, Gyrostabilisatoren, {item:732} und manchmal {item:255155} fallen. {npc:573}, ein Rare der Stufe 20, läuft hier herum: Lass ihn in Ruhe. Töte auf jedem Abschnitt dieser Runde weiter Geiferzähne und Fleischreißer.",
	-- ["Young Goretusks and Fleshrippers roam the fields around the farm: start on livers and the stew's meat on the way back."] = "Junge Geiferzähne und Fleischreißer streifen über die Felder um den Hof: Fang auf dem Rückweg schon mit Lebern und dem Fleisch für den Eintopf an.",
	-- ["{area:20} and the Defias hills"] = "{area:20} und die Hügel der Defias",
	-- ["{area:54}: kill these as you meet them"] = "{area:54}: Töte diese, wenn sie dir begegnen",
	-- ["{area:918}'s Harvest Watchers"] = "Die Harvest Watchers von {area:918}",
	-- ["{item:254676}, from the crates around {area:20}"] = "{item:254676}, aus den Kisten rund um {area:20}",
	-- ["{item:2589}: you have it from {zone:1436}'s Defias; if not, the Auction House here in the {object:2096} (not the level 25 thugs in {object:2100})"] = "{item:2589}: Du hast ihn von den Defias in {zone:1436}; falls nicht, im Auktionshaus hier in {object:2096} (nicht von den Schlägern der Stufe 25 in der {object:2100})",
	-- ["{item:6810} is already with {npc:6122}: take {quest:1689} from him in the cellar of the {object:2164}, in the {object:2101}. Use the {item:6928} at the summoning circle there and defeat the voidwalker it calls."] = "{item:6810} ist bereits bei {npc:6122}: nimm {quest:1689} von ihm im Keller von {object:2164}, im {object:2101}. Benutze dort am Beschwörungskreis {item:6928} und besiege den beschworenen Leerwandler.",
	-- ["{npc:234} and {npc:821} stand at the top of the stone tower. {npc:491} is in the tower, {npc:878} and {npc:253092} on the south side of the hill, next to the inn and {npc:523} the gryphon master."] = "{npc:234} und {npc:821} stehen oben auf dem Steinturm. {npc:491} ist im Turm, {npc:878} und {npc:253092} auf der Südseite des Hügels, neben dem Gasthaus und {npc:523}, dem Greifenmeister.",
	-- ["{npc:237}; Humans took it from {npc:963} in Elwynn"] = "{npc:237}; Menschen haben es von {npc:963} in Elwynn genommen",
	-- ["{npc:476} walks around {area:54}: look inside the circle on the map"] = "{npc:476} läuft um {area:54} herum: Schau auf der Karte in den Kreis",
	-- ["{npc:523}; skip the free flight it offers"] = "{npc:523}; überspring den kostenlosen Flug, den er anbietet",
	-- ["{npc:6089}: Defensive Stance"] = "{npc:6089}: Verteidigungshaltung",
	-- ["{quest:153}: every Defias drops them"] = "{quest:153}: Jeder Defias lässt sie fallen",
}
