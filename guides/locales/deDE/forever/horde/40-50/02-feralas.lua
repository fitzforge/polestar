-- German (deDE): the guide forever/horde/40-50/02-feralas (forever/horde/40-50/02-feralas.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1434} Stranglethorn Vale · {area:75} Stonard · {zone:1446} Tanaris · {zone:1444} Feralas
	["{zone:1434} and {area:75} first, then {zone:1446} and {zone:1444}."] = "Zuerst {zone:1434} und {area:75}, dann {zone:1446} und {zone:1444}.",

	-- Step 1: Fly to Grom'gol
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Fly to {object:3202}"] = "Flieg nach {object:3202}",
	-- {zone:2548} Riverglades · {area:340} Kargath
	["Coming from the {zone:2548}: {area:340}'s flight master stands at the foot of the fortress."] = "Aus {zone:2548} kommend: Der Flugmeister von {area:340} steht am Fuß der Festung.",
	-- {area:340} Kargath
	["{area:340} flight master"] = "Flugmeister in {area:340}",

	-- Step 2: Fly to Grom'gol
	-- {area:75} Stonard
	["{area:75} flight master"] = "Flugmeister in {area:75}",

	-- Step 3: Zul'Kunda
	["Zul'Kunda"] = "Ruinen von Zul'Kunda",
	-- {object:3202} Grom'gol (no name in this language: may be words) · {npc:1061} Gan'zulah · {npc:1062} Nezzliok the Dire · {npc:2635} Elder Saltwater Crocolisk · {npc:2495} Drizzlik
	["Ride north from {object:3202} to Zul'Kunda: the Bloodscalp chiefs {npc:1061} and {npc:1062} (41) stand together in the ruins. Clear their guards first, then pull them.\nOn the coast between Zul'Kunda and {object:3202} an {npc:2635} (level 38 elite) shares the spawns of the ordinary crocolisks: kill it if it is up and take its skin for {npc:2495}."] = "",

	-- Step 4: Grom'gol Base Camp: Bloodscalp Clan Heads
	-- {object:3202} Grom'gol (no name in this language: may be words) · {npc:1061} Gan'zulah · {npc:1062} Nezzliok the Dire · {object:2076} Bubbling Cauldron
	["Back to {object:3202}: hand {npc:1061} and {npc:1062}'s heads to the {object:2076} beside Nimboya. Leave Speaking with {npc:1061} (Ana'thek, 45) for your later Stranglethorn return."] = "",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}, beside Nimboya"] = "",

	-- Step 5: Grom'gol Base Camp: Speaking with Nezzliok
	-- {object:2076} Bubbling Cauldron · {quest:585} Speaking with Nezzliok
	["the {object:2076}: {quest:585}"] = "",

	-- Step 6: Zul'Mamwe and Balia'mah trophy skulls
	["Zul'Mamwe and Balia'mah trophy skulls"] = "Trophäen-Skelette von Zul'Mamwe und Balia'mah",
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Ride east to the Skullsplitter ruins for the trophy skulls in the small ruins north of Zul'Mamwe, then west through Balia'mah on the way back to {object:3202}."] = "",

	-- Step 7: Grom'gol Base Camp
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Back west to {object:3202}."] = "Zurück nach Westen nach {object:3202}.",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}"] = "{object:2076}",

	-- Step 9: Pirate ghosts and Zanzil's camps
	["Pirate ghosts and Zanzil's camps"] = "Piratengeister und Zanzils Lager",
	-- {npc:2535} Maury "Club Foot" Wilkins · {npc:2537} Chucky "Ten Thumbs" · {npc:2534} Zanzil the Outcast
	-- plural, as words: Zanzil Witch Doctors = {npc:1490} Zanzil Witch Doctor
	["On south-west to the jungle north-east of Mistvale: the three ghostly pirates haunt it beside Zanzil's camps. {npc:2535} and Jon-Jon stand together, {npc:2537} further east. Every one of Zanzil's followers can carry the mixture.\nCareful: the Zanzil Witch Doctors (44) cast and the camps are packed: pull from the edge, one at a time. {npc:2534} (46) himself stands in the southern camp around 39.6,58.6, a few steps from {npc:2537}'s ghost: pull {npc:2537} out to the north or east before you fight him."] = "Weiter nach Südwesten zum Dschungel nordöstlich vom Nebeltal: Dort spielen die drei Geisterpiraten neben Zanzils Lagern ihr Unwesen. {npc:2535} und Jon-Jon stehen zusammen, {npc:2537} weiter östlich. Jeder Anhänger Zanzils kann die Mixtur bei sich tragen.\nVorsicht: Die Hexendoktoren von Zanzil (44) wirken Zauber, und die Lager sind voll: Zieh von der Kante aus, einzeln. {npc:2534} (46) selbst steht im südlichen Lager um 39.6,58.6, wenige Schritte vom Geist von {npc:2537}: Zieh {npc:2537} vor dem Kampf nach Norden oder Osten hinaus.",

	-- Step 10: Witch Doctor Unbagwa
	-- {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["West into Mistvale: {npc:1449} sits among the gorillas. Any gorilla can drop a fang: hand him ten and stay by him, he calls three waves of gorillas, then {npc:1514}.\nCareful: three waves of gorillas come one after another with little rest between, then {npc:1514}. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy."] = "Nach Westen ins Nebeltal: {npc:1449} sitzt zwischen den Gorillas. Jeder Gorilla kann einen Reißzahn droppen: Gib ihm zehn und bleib bei ihm, er ruft drei Wellen Gorillas herbei, dann {npc:1514}.\nVorsicht: Drei Wellen Gorillas kommen kurz hintereinander, dann {npc:1514}. Starte mit voller Gesundheit und vollem Mana und bleib in Unbagwas Nähe. Manche Klassen tun sich allein schwer: Mit einem Freund ist es leicht.",

	-- Step 11: The Cape of Stranglethorn: kill these as you meet them
	-- {area:1577} The Cape of Stranglethorn
	["{area:1577}: kill these as you meet them"] = "{area:1577}: töte diese, wenn du sie triffst",
	-- {object:759} Holy Spring · {area:43} Wild Shore · {area:35} Booty Bay
	["West to the coast: the naga explorers wade along the shore and carry the reed bundles; the {object:759} bubbles in the hills just east of them.\nFollow the coast south. If you still need the {area:43} pirates, take the road past the {area:35} tunnel to the beach before going into town."] = "Westwärts zur Küste: Die Forscher der Naga waten am Ufer entlang und tragen die Röhrenbündel; der {object:759} sprudelt in den Hügeln knapp östlich von ihnen.\nFolge der Küste nach Süden. Wenn du die Piraten von {area:43} noch brauchst, nimm die Straße am Tunnel von {area:35} vorbei zum Strand, bevor du in die Stadt gehst.",

	-- Step 12: The Wild Shore
	-- {area:43} Wild Shore
	["The {area:43}"] = "{area:43}",
	-- {area:35} Booty Bay
	["From the north, take the outer shore east of the {area:35} tunnel. Work south-west through the swashbucklers (41-43) into the camp; the charts and the orders lie in their tents and in the rowboat beside the larger camp. Stay ashore."] = "Von Norden nimmst du das äußere Ufer östlich des Tunnels von {area:35}. Arbeite dich südwestwärts durch die Freibeuter (41-43) ins Lager; die Seekarten und die Befehle liegen in ihren Zelten und im Ruderboot neben dem größeren Lager. Bleib an Land.",

	-- Step 13: Bloodsail tents and rowboat
	["Bloodsail tents and rowboat"] = "Blutsegel-Zelte und Ruderboot",
	["Search the tents and the rowboat for both papers; if one place is empty, try the next. Neither paper is on a ship."] = "Durchsuche die Zelte und das Ruderboot nach beiden Papieren; wenn ein Ort leer ist, versuch es mit dem nächsten. Keines der Papiere liegt auf einem Schiff.",

	-- Step 16: Booty Bay
	-- {area:35} Booty Bay · {npc:2494} Privateer Bloads · {npc:2498} Crank Fizzlebub · {npc:737} Kebok · {npc:773} Krazek
	["In {area:35}: {npc:2494} on the docks, {npc:2498} inside the inn, MacKinley, {npc:737} and {npc:773} upstairs."] = "In {area:35}: {npc:2494} auf den Docks, {npc:2498} im Gasthaus, MacKinley, {npc:737} und {npc:773} oben.",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, drinnen",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "„Sea Wolf“ MacKinley, im obersten Stockwerk",

	-- Step 17: Fin Fizracket
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, by the inn"] = "{npc:2486}, am Gasthaus",

	-- Step 18: Whiskey Slim and Fin Fizracket
	-- {npc:2491} Whiskey Slim · {npc:2486} Fin Fizracket
	["{npc:2491} and {npc:2486}"] = "{npc:2491} und {npc:2486}",
	-- {area:35} Booty Bay · {npc:2491} Whiskey Slim
	["Under 40 on your first {area:35} visit? {npc:2491}, in the inn, and \"Sea Wolf\" MacKinley, on the top floor, have their quests for you now."] = "Unter 40 bei deinem ersten Besuch von {area:35}? {npc:2491}, im Gasthaus, und „Sea Wolf“ MacKinley, im obersten Stock, haben jetzt ihre Quests für dich.",
	-- {npc:2491} Whiskey Slim · {zone:1425} Hinterlands
	["{npc:2491}, in the inn: his bottles wash up on the {zone:1425} coast, around level 48"] = "{npc:2491}, im Gasthaus: Seine Flaschen werden an der Küste von {zone:1425} angespült, ungefähr auf Stufe 48",
	-- {quest:2872} Stoley's Debt · {npc:7881} Stoley · {zone:1446} Tanaris
	["MacKinley, on the top floor: {quest:2872}, for {npc:7881} in {zone:1446} on this guide"] = "MacKinley, im obersten Stock: {quest:2872}, für {npc:7881} in {zone:1446}, in diesem Guide",

	-- Step 19: Fin Fizracket
	-- {quest:348} Stranglethorn Fever · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["Group quest: {quest:348} ends at {npc:1449} in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then {npc:1514} (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along."] = "Gruppenquest: {quest:348} endet bei {npc:1449} im Nebeltal. Übergib ihm zehn Gorillafangzähne, und er ruft drei Wellen Gorillas (41-42), eine nach der anderen, dann {npc:1514} (44). In den Aufzeichnungen der Spieler starben 12 der 27, die ihn begannen, dort. Nimm ihn, wenn ein Freund oder zwei mit dir sind.",
	-- {npc:2486} Fin Fizracket · {quest:348} Stranglethorn Fever
	["{npc:2486}, beside the inn: {quest:348}"] = "{npc:2486}, neben dem Gasthaus: {quest:348}",

	-- Step 20: Witch Doctor Unbagwa
	-- {area:35} Booty Bay · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["North into Mistvale, a short ride from {area:35}: {npc:1449} sits among the gorillas. Hand him ten gorilla fangs and stay by him: three waves of gorillas, then {npc:1514}. Start at full health and mana."] = "Nach Norden ins Nebeltal, ein kurzer Ritt von {area:35}: {npc:1449} sitzt zwischen den Gorillas. Übergib ihm zehn Gorillafangzähne und bleib bei ihm: drei Wellen Gorillas, dann {npc:1514}. Beginne bei voller Gesundheit und Mana.",

	-- Step 22: Kebok
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, oben",

	-- Step 23: Krazek
	-- {npc:773} Krazek · {quest:2864} Tran'rek · {area:976} Gadgetzan
	["{npc:773}, upstairs: for {quest:2864} in {area:976}, later in this guide"] = "{npc:773}, oben: für {quest:2864} in {area:976}, später in diesem Guide",

	-- Step 24: Krazek: Rumors for Kravel
	-- {npc:773} Krazek · {npc:4452} Kravel Koalbeard · {area:2240} Mirage Raceway
	["{npc:773}, upstairs: catch-up for {npc:4452} at the {area:2240}"] = "",

	-- Step 25: Caravaneer Ruzzgot
	-- {npc:3945} Caravaneer Ruzzgot · {quest:95295} I Know a Guy · {zone:2548} Riverglades
	["{npc:3945}: {quest:95295}, from Friz in {zone:2548}"] = "",

	-- Step 26: Caravaneer Ruzzgot: Get the Goods
	-- {quest:95322} Get the Goods · {area:35} Booty Bay
	["{quest:95322}: Bloodsail Trunk just outside {area:35}"] = "",

	-- Step 27: Drizzlik
	-- {npc:2495} Drizzlik · {item:4105} Elder Crocolisk Skin
	["{npc:2495}, inside: {item:4105}"] = "",

	-- Step 30: Bloodsail Trunk
	["Bloodsail Trunk"] = "",
	-- {area:35} Booty Bay · {npc:3945} Caravaneer Ruzzgot
	["Just outside {area:35}'s tunnel along the cliff path, check the Bloodsail Trunk and return to {npc:3945}."] = "",

	-- Step 31: Caravaneer Ruzzgot: We've Been Robbed!
	-- {quest:95325} We've Been Robbed! · {object:630887} Venture Co. Ledger (no name in this language: may be words) · {area:37} Lake Nazferiti · {object:3202} Grom'gol (no name in this language: may be words)
	["{quest:95325}: {object:630887} near {area:37}, north-east of {object:3202}"] = "",

	-- Step 32: Unfinished Wild Shore errands
	-- {area:43} Wild Shore
	["Unfinished {area:43} errands"] = "Unerledigte Aufträge in {area:43}",
	["At 42 with pirate work still owed, the shore tents are the place, not the ships."] = "Auf Stufe 42, wenn die Piratenarbeit noch offen ist, sind die Strandzelte der Ort, nicht die Schiffe.",

	-- Step 36: Fly to Grom'gol
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "Flugmeister von {area:35}",

	-- Step 38: Lake Nazferiti: The Big Payback
	-- {object:3202} Grom'gol (no name in this language: may be words) · {area:37} Lake Nazferiti · {object:630887} Venture Co. Ledger (no name in this language: may be words) · {item:268810} Ruzzgot's Shipment
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["Ride north-east from {object:3202} to the Venture Co. camp by {area:37}: check the {object:630887} and kill Venture Co. Agents (39) until {item:268810} drops."] = "",
	-- {item:268810} Ruzzgot's Shipment
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["{item:268810}, from Venture Co. Agents"] = "",

	-- Step 39: Booty Bay: The Big Payback
	-- {area:35} Booty Bay · {item:268810} Ruzzgot's Shipment · {area:16727} Powderfuse Port · {area:75} Stonard
	["Quick flight down to {area:35} to hand in {item:268810} and take his return errand for Friz in {area:16727} (40-50/05), then fly straight on to {area:75}."] = "",
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["{object:3202} flight master"] = "Flugmeister von {object:3202}",
	-- {quest:95327} All's Well That Ends Well · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{quest:95327}, for {npc:255897} in {area:16727}"] = "",

	-- Step 40: Fly to Stonard
	-- {area:75} Stonard
	["Fly to {area:75}"] = "Flieg nach {area:75}",
	-- {area:75} Stonard · {area:1978} Misty Reed Post
	-- was: ["Stranglethorn's errands are done: from {object:3202}'s flight master, fly on to {area:75} for the swamp's coast and {area:1978}, which fit you now."] = "Schlingendorntals Aufträge sind erledigt: Vom Flugmeister von {object:3202} fliege weiter nach {area:75} für die Küste des Sümpfes und nach {area:1978}, die dir jetzt passen."
	["Stranglethorn's errands are done: fly on to {area:75} for the swamp's coast and {area:1978}, which fit you now."] = "",

	-- Step 41: To Stonard
	-- {area:75} Stonard
	["To {area:75}"] = "Nach {area:75}",
	-- {area:75} Stonard · {object:3202} Grom'gol (no name in this language: may be words) · {zone:1431} Duskwood · {zone:1430} Deadwind Pass
	["No flight path to {area:75} yet: ride north-east from {object:3202} through {zone:1431} and {zone:1430} into the swamp, then east along the road to {area:75}, and learn its flight path."] = "Noch keine Flugroute nach {area:75}: Reite von {object:3202} nach Nordosten durch {zone:1431} und {zone:1430} in den Sumpf, dann nach Osten die Straße entlang bis nach {area:75}, und lerne dort die Flugroute.",

	-- Step 42: Stonard
	-- {quest:698} Lack of Surplus · {quest:1424} Pool of Tears · {quest:1430} Fresh Meat · {npc:5593} Katar · {npc:5591} Dar · {area:75} Stonard · {npc:1443} Fel'zerul
	["The Stranglethorn & Swamp guide already finished {quest:698}' first part and the {quest:1424} with you; its {quest:1430} and {npc:5593}'s murlocs are in your log. Starting here: {npc:5591} stands inside {area:75}'s great hall and {npc:1443} on its top floor."] = "Der Schlingdorntal- und Sumpf-Guide hat den ersten Teil von {quest:698} und die {quest:1424} mit dir bereits erledigt; seine {quest:1430} und die Murlocs von {npc:5593} stehen in deinem Questlog. Hier beginnend: {npc:5591} steht in der Großen Halle von {area:75} und {npc:1443} im obersten Stock.",
	-- {npc:5591} Dar
	["{npc:5591}, inside"] = "{npc:5591}, drinnen",
	-- {npc:1443} Fel'zerul
	["{npc:1443}, on the top floor"] = "{npc:1443}, im obersten Stock",

	-- Step 43: A Soggy Scroll
	["Ride west along the road; the scroll lies at the water's edge in the swamp's far west."] = "Reite auf der Straße nach Westen; die Schriftrolle liegt am Wasser im äußersten Westen des Sumpfs.",
	-- {object:2555} Musty Scroll · {zone:1445} Dustwallow Marsh
	["for the {object:2555} in {zone:1445}, on the Dustwallow guide"] = "für den {object:2555} in {zone:1445}, im Guide zu Dustwallow Marsh",

	-- Step 44: A Soggy Scroll
	["The scroll lies at the water's edge in the swamp's far west."] = "Das Siegel liegt am Wasserfuß im Feuer der Sümpfe im westlichsten Teil der Moors.",

	-- Step 45: Sawtooth crocolisks
	["Sawtooth crocolisks"] = "Sägezahnkrokilisken",
	-- {area:75} Stonard
	["The crocolisks wallow in the pools around Galen's old camp, just north of {area:75}, on the way back east; about one in four drops a flank."] = "Die Krokolisken suhlen sich in den Tümpeln rund um Galens altes Lager, direkt nördlich von {area:75}, auf dem Rückweg nach Osten; etwa jede vierte lässt eine Flanke fallen.",

	-- Step 46: Pool of Tears
	-- {area:75} Stonard · {quest:1424} Pool of Tears
	["Back east past {area:75}: the Atal'ai artifacts lie in the water and on the banks of the {quest:1424}."] = "Zurück nach Osten an {area:75} vorbei: Die Artefakte der Atal'ai liegen im Wasser und an den Ufern des {quest:1424}.",

	-- Step 47: Misty Reed Post
	-- {npc:5592} Tok'Kar · {npc:5593} Katar
	["Follow the road south-east to the small Horde post on the shore: {npc:5592} and {npc:5593}."] = "Folge der Straße nach Südosten zum kleinen Hordenposten am Ufer: {npc:5592} und {npc:5593}.",

	-- Step 48: The Forbidding Sea: kill these as you meet them
	-- {area:2403} The Forbidding Sea
	["{area:2403}: kill these as you meet them"] = "{area:2403}: töte diese, wenn du sie triffst",
	-- {npc:272377} Methuselah Crab
	-- plural, as words: Monstrous Crawlers = {npc:1088} Monstrous Crawler
	["The snappers line the strand south of the post.\nThe Monstrous Crawlers walk the beaches of the east coast, few and far between: kill every one you see, the ones on the ride down from the pool too.\nCareful: a {npc:272377} (level 60) walks the south-east strand: give it a wide berth."] = "Die Snapper säumen den Strand südlich des Postens.\nDie Monströse Kriecher laufen an den Stränden der Ostküste, nur vereinzelt: Töte jeden, den du siehst, auch die auf dem Ritt hinab vom Teich.\nVorsicht: Am südöstlichen Strand läuft {npc:272377} (Stufe 60) umher: Mach einen weiten Bogen darum.",
	["Underwater"] = "Unter Wasser",

	-- Step 50: Murlocs of the Misty Reed
	["Murlocs of the Misty Reed"] = "Murlocs am Nebelschilf",
	-- {area:300} Misty Reed Strand · {npc:950} Swamp Talker
	-- plural, as words: Marsh Murlocs = {npc:747} Marsh Murloc · Marsh Flesheaters = {npc:751} Marsh Flesheater
	["The Marsh Murlocs and Inkspewers camp along the eastern {area:300} south-east of the post; the Marsh Flesheaters gather around the huts on the western shore (work the eastern edge of the huts to stay clear of {npc:950}, level 50, further west)."] = "",

	-- Step 52: Continued Threat
	-- {area:300} Misty Reed Strand · {npc:950} Swamp Talker
	-- plural, as words: Marsh Inkspewers = {npc:750} Marsh Inkspewer · Marsh Flesheaters = {npc:751} Marsh Flesheater
	["Take the Marsh Inkspewers and Oracles on the eastern {area:300} and the Marsh Flesheaters on the eastern edge of the western huts (stay clear of patrolling {npc:950}, level 50, further west)."] = "",

	-- Step 54: Stonard
	-- {npc:5598} Atal'ai Exile · {zone:1425} Hinterlands
	["for the {npc:5598} in the {zone:1425}, around level 49"] = "für den {npc:5598} in den {zone:1425}, etwa ab Stufe 49",

	-- Step 55: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "Flieg zur {area:1497}",
	-- {object:3202} Grom'gol (no name in this language: may be words) · {area:75} Stonard · {area:1497} Undercity
	["Without {object:3202}'s flight path, fly north from {area:75} to the {area:1497}."] = "",

	-- Step 56: Fly to Grom'gol
	-- {area:75} Stonard · {area:117} Grom'gol Base Camp · {zone:1458} Undercity
	["From {area:75}'s flight master, fly west to {area:117} and take the {zone:1458} zeppelin (about six minutes faster than the four-hop flight north)."] = "",

	-- Step 57: Zeppelin to the Undercity
	-- {zone:1458} Undercity
	["Zeppelin to the {zone:1458}"] = "Zeppelin nach {zone:1458}",
	-- {object:3202} Grom'gol (no name in this language: may be words) · {npc:12137} Squibby Overspeck · {zone:1458} Undercity
	["Take the zeppelin from {object:3202}'s tower ({npc:12137}'s side) north to the {zone:1458}."] = "",

	-- Step 58: Apothecary Zinge
	-- {npc:2934} Keeper Bel'dugur
	["{npc:2934}, on the way back to Zinge"] = "{npc:2934}, auf dem Rückweg zu Zinge",
	-- {item:8523} Field Testing Kit · {area:976} Gadgetzan
	["the {item:8523} from these errands: keep it, Tanaris Field Sampling hands it back in {area:976}"] = "{item:8523} von diesen Aufträgen: behalte es, Tanaris-Feldproben geben es in {area:976} zurück",

	-- Step 59: Undercity
	-- {npc:7825} Oran Snakewrithe · {object:36126} Royal Quarter
	["{npc:7825}, the {object:36126}"] = "{npc:7825}, {object:36126}",

	-- Step 60: Riding at 40
	["Riding at 40"] = "Reiten mit 40",
	-- {quest:97203} Learning to Ride · {npc:4773} Velma Warnam · {area:159} Brill · {npc:4731} Zachariah Post · {zone:1454} Orgrimmar
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97203}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (more colours 20 gold each) beside her. Ride back to the towers for the {zone:1454} zeppelin."] = "Reiten erfordert Stufe 40 und kostet 100 Gold, und dein erstes Reittier ist kostenlos: Nimm beim Training die Quest des Lehrers, {quest:97203}, dann die Reittierquest an den Ställen neben dem Lehrer. Jedes Volk lernt es beim Lehrer des eigenen Volkes: Bei dir ist es {npc:4773} in {area:159}, ein kurzer Ritt nördlich der Zeppelintürme, mit den Skelettpferden von {npc:4731} (weitere Farben je 20 Gold) neben ihr. Reite zurück zu den Türmen für den Zeppelin nach {zone:1454}.",
	-- {quest:97203} Learning to Ride
	["{quest:97203}: take it as you train"] = "{quest:97203}: nimm sie beim Training an",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, Reitlehrer",
	-- {npc:4731} Zachariah Post · {npc:4773} Velma Warnam · {area:159} Brill
	["Skeletal horses: {npc:4731}, beside {npc:4773} in {area:159}."] = "Skelettpferde: {npc:4731}, neben {npc:4773} in {area:159}.",

	-- Step 61: Learning to Ride to Zachariah Post
	-- {quest:97203} Learning to Ride · {npc:4731} Zachariah Post
	["{quest:97203} to {npc:4731}"] = "{quest:97203} zu {npc:4731}",
	-- {npc:4731} Zachariah Post · {quest:97203} Learning to Ride
	["{npc:4731} takes {quest:97203} once you have trained, then gives you your first skeletal horse for free through the next quest."] = "{npc:4731} nimmt {quest:97203} an, sobald du trainiert hast, und gibt dir über die nächste Quest dein erstes Skelettpferd kostenlos.",

	-- Step 62: Your free skeletal horse
	["Your free skeletal horse"] = "Dein kostenloses Skelettpferd",
	-- {npc:4731} Zachariah Post · {quest:96997} A Steed in Death as They Were in Life
	["{npc:4731}'s {quest:96997}: talk to each skeletal horse on show, then go back to {npc:4731} and pick the one you like as your reward. It's free, one first mount per character."] = "{quest:96997} von {npc:4731}: Sprich mit jedem ausgestellten Skelettpferd, geh dann zu {npc:4731} zurück und wähle das aus, das dir als Belohnung gefällt. Es ist kostenlos, ein erstes Reittier pro Charakter.",
	["pick your skeletal horse"] = "wähle dein Skelettpferd aus",

	-- Step 63: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "Zeppelin nach {zone:1454}",

	-- Step 64: Orgrimmar
	-- {zone:1454} Orgrimmar
	["The middle of {zone:1454}"] = "Die Mitte von {zone:1454}",

	-- Step 66: Riding at 40
	-- {quest:97194} Learning to Ride · {npc:4752} Kildar · {object:172958} Valley of Honor · {npc:3362} Ogunaro Wolfrunner · {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97194}, as you train, then the mount quest at the stables beside the trainer. {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel. Skyborne learn it from {npc:265756} at the {area:17684} in {area:16638} on Zephras Isle, with a free Galestrider through his quests: the skyboat to the isle leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes. Your race's other mounts are 20 gold each: Collectibles, Mounts · Level 40 has a guide for each."] = "Reiten erfordert Stufe 40 und kostet 100 Gold, und dein erstes Reittier ist kostenlos: Nimm beim Training die Quest des Lehrers, {quest:97194}, dann die Reittierquest an den Ställen neben dem Lehrer. {npc:4752} lehrt Orcs im {object:172958}, beim Zwinger von {npc:3362}. Himmelsgeborene lernen es bei {npc:265756} in {area:17684} in {area:16638} auf Zephras Isle, mit einem kostenlosen Galestrider über seine Quests: Das Himmelsboot zur Insel legt an den Klippen südlich von {area:17045}, nördlich von {zone:1456}, ungefähr alle fünf Minuten ab. Die anderen Reittiere deines Volkes kosten je 20 Gold: Sammelobjekte, Reittiere · Stufe 40 hat für jedes einen Guide.",
	-- {quest:97194} Learning to Ride
	["{quest:97194}: take it as you train"] = "{quest:97194}: nimm sie beim Training an",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}, Reitlehrer",
	-- {npc:3362} Ogunaro Wolfrunner · {npc:4752} Kildar
	["Wolves: {npc:3362}, beside {npc:4752}."] = "Wölfe: {npc:3362}, neben {npc:4752}.",
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Riding and Galestriders: {npc:265756}, at the {area:17684} in {area:16638} on Zephras Isle."] = "Reiten und Galestrider: {npc:265756}, in den {area:17684} in {area:16638} auf Zephras Isle.",

	-- Step 67: Learning to Ride to Ogunaro Wolfrunner
	-- {quest:97194} Learning to Ride · {npc:3362} Ogunaro Wolfrunner
	["{quest:97194} to {npc:3362}"] = "{quest:97194} zu {npc:3362}",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:97194} Learning to Ride
	["{npc:3362} takes {quest:97194} once you have trained, then gives you your first wolf for free through the next quest."] = "{npc:3362} nimmt {quest:97194} an, sobald du trainiert hast, und gibt dir über die nächste Quest deinen ersten Wolf kostenlos.",

	-- Step 68: Your free wolf
	["Your free wolf"] = "Dein kostenloser Wolf",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:96994} Your First Riding Wolf
	["{npc:3362}'s {quest:96994}: talk to each wolf on show, then go back to {npc:3362} and pick the one you like as your reward. It's free, one first mount per character."] = "{quest:96994} von {npc:3362}: Sprich mit jedem ausgestellten Wolf, geh dann zu {npc:3362} zurück und wähle den aus, der dir als Belohnung gefällt. Er ist kostenlos, ein erstes Reittier pro Charakter.",
	["pick your wolf"] = "wähle deinen Wolf aus",

	-- Step 70: Riding at 40
	-- {quest:97200} Learning to Ride · {npc:7953} Xar'Ti · {area:367} Sen'jin Village · {zone:1454} Orgrimmar · {zone:1411} Durotar · {npc:7952} Zjolnir
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97200}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:7953} in {area:367}, a short ride south of {zone:1454} down the {zone:1411} road, with {npc:7952}'s raptors (more colours 20 gold each) beside him. Ride back to {zone:1454}'s flight master afterwards."] = "Reiten erfordert Stufe 40 und kostet 100 Gold, und dein erstes Reittier ist kostenlos: Nimm beim Training die Quest des Lehrers, {quest:97200}, dann die Reittierquest an den Ställen neben dem Lehrer. Jedes Volk lernt es beim Lehrer des eigenen Volkes: Bei dir ist es {npc:7953} in {area:367}, ein kurzer Ritt südlich von {zone:1454} die Straße durch {zone:1411} entlang, mit den Raptoren von {npc:7952} (weitere Farben je 20 Gold) neben ihm. Reite danach zurück zum Flugmeister von {zone:1454}.",
	-- {quest:97200} Learning to Ride
	["{quest:97200}: take it as you train"] = "{quest:97200}: nimm sie beim Training an",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, Reitlehrer",
	-- {npc:7952} Zjolnir · {npc:7953} Xar'Ti · {area:367} Sen'jin Village
	["Raptors: {npc:7952}, beside {npc:7953} in {area:367}."] = "Raptoren: {npc:7952}, neben {npc:7953} in {area:367}.",

	-- Step 71: Learning to Ride to Zjolnir
	-- {quest:97200} Learning to Ride · {npc:7952} Zjolnir
	["{quest:97200} to {npc:7952}"] = "{quest:97200} zu {npc:7952}",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride
	["{npc:7952} takes {quest:97200} once you have trained, then gives you your first raptor for free through the next quest."] = "{npc:7952} nimmt {quest:97200} an, sobald du trainiert hast, und gibt dir über die nächste Quest deinen ersten Raptor kostenlos.",

	-- Step 72: Your free raptor
	["Your free raptor"] = "Dein kostenloser Raptor",
	-- {npc:7952} Zjolnir · {quest:96989} Your First Riding Raptor
	["{npc:7952}'s {quest:96989}: talk to each raptor on show, then go back to {npc:7952} and pick the one you like as your reward. It's free, one first mount per character."] = "{quest:96989} von {npc:7952}: Sprich mit jedem ausgestellten Raptor, geh dann zu {npc:7952} zurück und wähle den aus, der dir als Belohnung gefällt. Er ist kostenlos, ein erstes Reittier pro Charakter.",
	["pick your raptor"] = "wähle deinen Raptor aus",

	-- Step 73: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Flieg nach {area:1638}",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Flugmeister: {zone:1454}",

	-- Step 75: Thunder Bluff
	-- {zone:1456} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["Your trainer is in {zone:1456}: {npc:3033} (Druids) on {area:1639}, {npc:246344} (Paladins)."] = "Dein Lehrer ist in {zone:1456}: {npc:3033} (Druiden) auf {area:1639}, {npc:246344} (Paladine).",

	-- Step 77: Riding at 40
	-- {quest:97204} Learning to Ride · {npc:3690} Kar Stormsinger · {area:222} Bloodhoof Village · {npc:3685} Harb Clawhoof · {zone:1456} Thunder Bluff
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97204}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:3690} in {area:222}, with {npc:3685}'s kodos (more colours 20 gold each) beside him. Ride back up to {zone:1456}'s flight master afterwards."] = "Reiten erfordert Stufe 40 und kostet 100 Gold, und dein erstes Reittier ist kostenlos: Nimm beim Training die Quest des Lehrers, {quest:97204}, dann die Reittierquest an den Ställen neben dem Lehrer. Jedes Volk lernt es beim Lehrer des eigenen Volkes: Bei dir ist es {npc:3690} in {area:222}, mit den Kodos von {npc:3685} (weitere Farben je 20 Gold) neben ihm. Reite danach zurück hinauf zum Flugmeister von {zone:1456}.",
	-- {quest:97204} Learning to Ride
	["{quest:97204}: take it as you train"] = "{quest:97204}: nimm sie beim Training an",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "{npc:3690}, Reitlehrer",
	-- {npc:3685} Harb Clawhoof · {npc:3690} Kar Stormsinger · {area:222} Bloodhoof Village
	["Kodos: {npc:3685}, beside {npc:3690} in {area:222}."] = "Kodos: {npc:3685}, neben {npc:3690} in {area:222}.",

	-- Step 78: Learning to Ride to Harb Clawhoof
	-- {quest:97204} Learning to Ride · {npc:3685} Harb Clawhoof
	["{quest:97204} to {npc:3685}"] = "{quest:97204} zu {npc:3685}",
	-- {npc:3685} Harb Clawhoof · {quest:97204} Learning to Ride
	["{npc:3685} takes {quest:97204} once you have trained, then gives you your first kodo for free through the next quest."] = "{npc:3685} nimmt {quest:97204} an, sobald du trainiert hast, und gibt dir über die nächste Quest deinen ersten Kodo kostenlos.",

	-- Step 79: Your free kodo
	["Your free kodo"] = "Dein kostenloser Kodo",
	-- {npc:3685} Harb Clawhoof · {quest:96982} Your First Riding Kodo
	["{npc:3685}'s {quest:96982}: talk to each kodo on show, then go back to {npc:3685} and pick the one you like as your reward. It's free, one first mount per character."] = "{quest:96982} von {npc:3685}: Sprich mit jedem ausgestellten Kodo, geh dann zu {npc:3685} zurück und wähle den aus, der dir als Belohnung gefällt. Er ist kostenlos, ein erstes Reittier pro Charakter.",
	["pick your kodo"] = "wähle deinen Kodo aus",

	-- Step 80: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Flieg zum {area:484}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Flugmeister von {zone:1456}",

	-- Step 81: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Flieg nach {area:976}",

	-- Step 84: Ratchet for the Felsteed
	-- {area:392} Ratchet
	["{area:392} for the Felsteed"] = "{area:392} für das Teufelsross",
	-- {zone:1454} Orgrimmar · {area:392} Ratchet · {npc:6251} Strahad Farsan
	["Fly from {zone:1454} to {area:392}; {npc:6251} stands on the hill above the docks."] = "Flieg von {zone:1454} nach {area:392}; {npc:6251} steht auf dem Hügel über den Docks.",

	-- Step 85: Fly to Freewind Post
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Flugmeister in {area:392}",

	-- Step 91: Gadgetzan
	-- {area:976} Gadgetzan · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["Flown in: {area:976}'s quests first, by the flight master, then the {area:2240} is a short ride north over the {zone:1446} border."] = "Eingeflogen: Zuerst die Quests von {area:976} beim Flugmeister, dann ist {area:2240} ein kurzer Ritt nach Norden über die Grenze von {zone:1446}.",

	-- Step 92: Chief Engineer Bilgewhizzle
	-- {npc:7407} Chief Engineer Bilgewhizzle · {npc:5204} Apothecary Zinge · {item:8523} Field Testing Kit
	["{npc:7407}: {npc:5204}'s {item:8523}, if you carry it"] = "",
	-- {npc:7407} Chief Engineer Bilgewhizzle
	["{npc:7407}: the water pouches come from the same Wastewander camps"] = "{npc:7407}: die Wasserbeutel kommen aus denselben Wastewander-Lagern",

	-- Step 93: Gadgetzan
	-- {area:978} Zul'Farrak · {quest:2864} Tran'rek · {npc:7804} Trenton Lighthammer · {quest:3042} Troll Temper
	["For your {area:978} run, in the next guide: {quest:2864} wants scarab shells, and {npc:7804}, a short walk from the flight master, {quest:3042} from the Sandfury trolls."] = "Für deinen Run durch {area:978} im nächsten Guide: {quest:2864} will Skarabäuspanzer, und {npc:7804}, ein kurzes Stück vom Flugmeister entfernt, {quest:3042} von den Trollen der Sandfury.",

	-- Step 94: Mirage Raceway
	-- {area:976} Gadgetzan · {zone:1446} Tanaris · {area:484} Freewind Post · {area:2240} Mirage Raceway · {area:439} Shimmering Flats · {npc:4454} Fizzle Brassbolts · {npc:4630} Pozzik · {npc:4709} Zamek
	["Flown in to {area:976}: the raceway is a short ride north over the {zone:1446} border.\nThe road from {area:484} to {zone:1446} runs past the {area:2240} on the {area:439}: {npc:4454} is in the gnomes' camp beside the track, {npc:4630} and {npc:4709} by the goblins' camp. {npc:4630} first, then {npc:4709}, who runs off to keep Rizzle busy; then take Rizzle's plans from the gnomes' camp and bring them back to {npc:4630}."] = "Mit dem Flug in {area:976} angekommen: Die Rennstrecke liegt einen kurzen Ritt nördlich, gleich hinter der Grenze zu {zone:1446}.\nDie Straße von {area:484} nach {zone:1446} führt an {area:2240} auf {area:439} vorbei: {npc:4454} ist im Lager der Gnome neben der Piste, {npc:4630} und {npc:4709} beim Lager der Goblins. Erst {npc:4630}, dann {npc:4709}, der losrennt, um Rizzle zu beschäftigen; dann nimm Rizzles Pläne aus dem Lager der Gnome und bring sie zu {npc:4630} zurück.",
	-- {npc:4454} Fizzle Brassbolts · {quest:1137} News for Fizzle · {zone:1418} Badlands
	["{npc:4454}: {quest:1137}, from Martek in the {zone:1418}"] = "{npc:4454}: {quest:1137}, von Martek in {zone:1418}",
	-- {npc:4630} Pozzik · {npc:2496} Baron Revilgaz · {area:35} Booty Bay
	["{npc:4630}: {npc:2496}'s word, from {area:35}"] = "{npc:4630}: das Wort von {npc:2496}, aus {area:35}",
	-- {npc:4706} Razzeric · {npc:4630} Pozzik
	["{npc:4706}, beside {npc:4630}"] = "{npc:4706}, neben {npc:4630}",
	-- {quest:1187} Razzeric's Tweaking · {item:5862} Seaforium Booster · {zone:1445} Dustwallow Marsh
	["{quest:1187}: {item:5862} in {zone:1445} (40-50/03), handed in on 40-50/04"] = "",

	-- Step 95: Kravel Koalbeard
	-- {npc:4452} Kravel Koalbeard · {npc:4630} Pozzik · {area:2240} Mirage Raceway
	["{npc:4452} stands beside {npc:4630} at the {area:2240}."] = "",
	-- {npc:4452} Kravel Koalbeard · {quest:1117} Rumors for Kravel · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:4452}: {quest:1117}, from {npc:773} in {area:35}"] = "",
	-- {npc:4452} Kravel Koalbeard · {quest:1118} Back to Booty Bay · {npc:2498} Crank Fizzlebub · {zone:1425} Hinterlands · {area:35} Booty Bay
	["{npc:4452}: {quest:1118}, for {npc:2498} on the {zone:1425} guide's {area:35} stop"] = "",

	-- Step 96: To Gadgetzan
	-- {area:976} Gadgetzan
	["To {area:976}"] = "Nach {area:976}",

	-- Step 97: Gadgetzan
	-- {area:976} Gadgetzan · {zone:1446} Tanaris
	["{area:976} is the walled goblin town just past the {zone:1446} border."] = "{area:976} ist die ummauerte Goblinstadt gleich hinter der Grenze von {zone:1446}.",
	-- {npc:7407} Chief Engineer Bilgewhizzle · {npc:5204} Apothecary Zinge · {item:8523} Field Testing Kit
	-- was: ["{npc:7407}: {npc:5204}'s {item:8523}, from the {zone:1458}"] = "{npc:7407}: {item:8523} von {npc:5204}, aus der {zone:1458}"
	["{npc:7407}: {npc:5204}'s {item:8523}"] = "",

	-- Step 99: Noonshade Ruins: kill these as you meet them
	-- {area:1937} Noonshade Ruins
	["{area:1937}: kill these as you meet them"] = "{area:1937}: Töte diese, sobald sie dir begegnen",
	-- {area:976} Gadgetzan
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: Luglunket wants five, and Bilgewhizzle five more.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Die Banditen und Diebe lagern in den Dünen östlich von {area:976}. Jeder Wastewander kann einen Wasserbeutel tragen: Luglunket will fünf, und Bilgewhizzle noch einmal fünf.\nVorsicht: Schurken der Wüstenläufer (Stufe 43-44) bewegen sich getarnt, sodass sie sich unbemerkt nähern können.",

	-- Step 100: Gadgetzan
	-- {zone:1446} Tanaris
	["Keep the Model 4711-FTZ Power Source Bilgewhizzle gave you: it starts Tanaris Field Sampling, a two-hour timer, for the {zone:1446} guide at about 48, on the way back north from Scrimshank's hive."] = "Behalt die Energiequelle Modell 4711-FTZ, die Bilgewhizzle dir gegeben hat: Sie startet die Feldsammlung in Tanaris, einen Zwei-Stunden-Timer, für den {zone:1446}-Guide bei etwa 48, auf dem Rückweg nach Norden von Scrimschanks Bienenstock.",

	-- Step 101: Steamwheedle Port
	["Ride north-east to the goblin harbour on the coast."] = "Reite nach Nordosten zum Goblinhafen an der Küste.",
	-- {quest:2781} WANTED: Caliph Scorpidsting · {zone:1446} Tanaris
	["{quest:2781} (46): saved for the next {zone:1446} guide at 46.5+"] = "",
	-- {quest:2875} WANTED: Andre Firebeard · {zone:1446} Tanaris
	["{quest:2875} (45): saved for the next {zone:1446} guide at 46.5+"] = "",
	-- {npc:7882} Security Chief Bilgewhizzle
	["{npc:7882}, inside"] = "{npc:7882}, drinnen",
	-- {npc:7882} Security Chief Bilgewhizzle · {quest:97530} Dunemaul Dues · {zone:1446} Tanaris
	["{npc:7882}: {quest:97530}, worked on the {zone:1446} guide's Dunemaul stop"] = "",
	-- {npc:7881} Stoley
	["{npc:7881}, inside"] = "{npc:7881}, drinnen",
	-- {npc:8579} Yeh'kinya · {zone:1444} Feralas
	["{npc:8579}: the screechers live in {zone:1444}, on this guide's west sweep"] = "{npc:8579}: die Kreischer leben in {zone:1444}, auf der Westschwenkung dieses Guides",
	-- {npc:260405} Wharfmaster Steamfizzle · {zone:2548} Riverglades
	["{npc:260405}, on the pier: Friz's errand from the {zone:2548}, if you carry it"] = "{npc:260405}, auf dem Pier: Friz' Auftrag aus {zone:2548}, falls du ihn dabeihast",

	-- Step 102: Steamwheedle Port: Tazzik
	-- {npc:260857} Tazzik · {quest:95312} Coming to Collect · {npc:220984} Fizbuz Mithril · {area:976} Gadgetzan
	["{npc:260857}: {quest:95312}, for {npc:220984} in {area:976}"] = "",

	-- Step 103: Waterspring Field: kill these as you meet them
	-- {area:985} Waterspring Field
	["{area:985}: kill these as you meet them"] = "{area:985}: töte diese, wenn du sie triffst",
	-- {area:976} Gadgetzan · {npc:7847} Caliph Scorpidsting · {zone:1446} Tanaris
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["Ride south-west to the Wastewander camps south-east of {area:976}: shadow mages, rogues and assassins (43-45). Leave {npc:7847} (46) in the eastern camp for your next {zone:1446} visit at 47+.\nCareful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp."] = "",

	-- Step 105: Fizbuz Mithril
	-- {npc:220984} Fizbuz Mithril · {quest:95321} Tazzik's Dues · {area:977} Steamwheedle Port
	["{npc:220984}: {quest:95321}, back at {area:977}"] = "",

	-- Step 106: Lost Rigger Cove: kill these as you meet them
	-- {area:1336} Lost Rigger Cove
	["{area:1336}: kill these as you meet them"] = "{area:1336}: Töte diese, sobald sie dir begegnen",
	-- {npc:7883} Andre Firebeard · {zone:1446} Tanaris · {item:9276} Pirate's Footlocker · {item:9250} Ship Schedule · {area:977} Steamwheedle Port
	["Ride south-east to the coast, where the Southsea pirates hold the cove. The stolen cargo lies upstairs on the docks at its far end; leave {npc:7883} (45) for your next {zone:1446} visit at 46.5+. Any pirate can drop a hat, the kidnappers most often.\nThe cove's pirates sometimes drop a {item:9276}: open it, and if it holds a {item:9250}, read it to start a quest for the Security Chief in {area:977}."] = "",
	["Upstairs"] = "Oben",
	-- {item:9250} Ship Schedule · {item:9276} Pirate's Footlocker
	["{item:9250}, from a {item:9276}"] = "{item:9250}, aus einer {item:9276}",

	-- Step 107: Steamwheedle Port
	-- {npc:7881} Stoley · {npc:15165} Haughty Modiste · {area:1336} Lost Rigger Cove · {area:976} Gadgetzan
	["Ride north back to the port: {npc:7881}, the {npc:15165} and the Security Chief take what {area:1336} gave you. Then ride west to {area:976}'s flight master."] = "",
	-- {area:35} Booty Bay · {zone:1425} Hinterlands
	["for {area:35}, on the {zone:1425} guide's {area:35} stop"] = "",
	-- {npc:7882} Security Chief Bilgewhizzle · {item:9250} Ship Schedule
	["{npc:7882}: the {item:9250}, if the cove gave you one"] = "{npc:7882}: die {item:9250}, wenn die Bucht dir eine gegeben hat",

	-- Step 108: Steamwheedle Port: Tazzik's Dues
	-- {npc:260857} Tazzik · {zone:2548} Riverglades
	["{npc:260857}'s follow-up goes back to the {zone:2548}: skip it."] = "",

	-- Step 109: Fly to Freewind Post
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "Flugmeister von {area:976}",

	-- Step 111: Camp Mojache
	-- {npc:7777} Rok Orhan · {area:1099} Camp Mojache
	["{npc:7777} walks around {area:1099}: look inside the circle on the map"] = "{npc:7777} läuft um {area:1099} herum: schau in den Kreis auf der Karte",
	-- {npc:8115} Witch Doctor Uzer'i · {npc:263190} Tan'jani · {zone:2548} Riverglades
	["{npc:8115}: {npc:263190}'s errand from the {zone:2548}, if you carry it"] = "{npc:8115}: Auftrag von {npc:263190} aus {zone:2548}, falls du ihn dabeihast",
	-- {npc:8115} Witch Doctor Uzer'i · {zone:1454} Orgrimmar
	["{npc:8115}: for {zone:1454}, around level 47"] = "{npc:8115}: für {zone:1454}, etwa ab Stufe 47",
	-- {npc:7854} Jangdor Swiftstrider
	["{npc:7854}, inside"] = "{npc:7854}, drinnen",

	-- Step 112: Gordunni Outpost
	-- {npc:222233} Ohk'zi · {item:9466} Orwin's Shovel · {object:144064} Gordunni Dirt Mound
	["North of the gnolls the ogres hold a hilltop outpost; pull the ogre-magi to you. The cobalt is in the dirt mounds around the outpost, and the scroll lies on the ground inside it.\nCareful: {npc:222233} (level 43, elite) stands in the outpost: pull the ogres out to you, away from him.\nUse {item:9466} on each {object:144064} around the outpost: the arrow goes from mound to mound."] = "Nördlich der Gnolle halten die Oger einen Außenposten auf einem Hügel; zieh die Oger-Magier zu dir. Das Kobalt steckt in den Erdhaufen um den Außenposten, und die Schriftrolle liegt auf dem Boden darin.\nVorsicht: {npc:222233} (Stufe 43, Elite) steht im Außenposten: Zieh die Oger von ihm weg zu dir.\nBenutze {item:9466} an jedem {object:144064} um den Außenposten: Der Pfeil springt von Haufen zu Haufen.",

	-- Step 113: Woodpaw north camp
	["Woodpaw north camp"] = "Nördliches Lager der Waldpfoten",
	["The Woodpaw gnolls camp in the hills just north-west of Mojache; any of them can drop a mane.\nCareful: Every Woodpaw gnoll except the Alpha runs off for help at 15% health, which can pull more gnolls into the fight."] = "Die Woodpaw-Gnolle lagern in den Hügeln direkt nordwestlich von Mojache; jeder von ihnen kann eine Mähne fallen lassen.\nVorsicht: Jeder Woodpaw-Gnoll außer dem Alpha rennt bei 15% Gesundheit los, um Hilfe zu holen, wodurch weitere Gnolle in den Kampf gezogen werden können.",

	-- Step 114: Camp Mojache
	-- {quest:2863} Alpha Strike
	["{quest:2863}: one hour from now"] = "{quest:2863}: eine Stunde ab jetzt",

	-- Step 115: Feralas: kill these as you meet them
	-- {zone:1444} Feralas
	["{zone:1444}: kill these as you meet them"] = "{zone:1444}: töte diese, wenn du sie triffst",
	["The sprite darters flit over the grove just west of Mojache; nearly every one drops a wing. The Woodpaw alphas lead the camps south-west of it: kill them within the hour.\nCareful: Most Alphas sit in small tent camps with 2-4 other gnolls that join the fight, and other gnolls patrol between the camps."] = "Die Grimmlingflitzer schwirren über den Hain direkt westlich von Mojache; fast jeder lässt einen Flügel fallen. Die Alphas der Waldpfoten führen die Lager südwestlich davon an: Töte sie innerhalb einer Stunde.\nVorsicht: Die meisten Alphas sitzen in kleinen Zeltlagern mit 2-4 anderen Gnollen, die in den Kampf eingreifen, und zwischen den Lagern patrouillieren weitere Gnolle.",

	-- Step 117: Grimtotem camp
	["Grimtotem camp"] = "Lager der Grimmtotem",
	-- {npc:222286} Namida Grimtotem
	["The Grimtotem tauren camp beside the sprite darters' grove; raiders, naturalists and shamans all carry horns.\nCareful: {npc:222286} (level 43, elite) stands in the camp: pull the raiders and shamans away from her."] = "Die Tauren der Grimmtotem lagern neben dem Hain der Grimmlingflitzer; Räuber, Naturalisten und Schamanen tragen alle Hörner.\nVorsicht: {npc:222286} (Stufe 43, Elite) steht im Lager: Zieh die Räuber und Schamanen von ihr weg.",

	-- Step 118: Woodpaw battle map
	["Woodpaw battle map"] = "Schlachtplan der Waldpfoten",
	["The battle map lies in the Woodpaw camp south of Mojache."] = "Der Schlachtplan liegt im Lager der Waldpfoten südlich von Mojache.",

	-- Step 119: Camp Mojache
	-- {npc:7875} Hadoken Swiftstrider · {quest:7731} Stinglasher · {zone:1445} Dustwallow Marsh · {quest:7730} Zukk'ash Infestation · {area:1101} The Writhing Deep · {area:1099} Camp Mojache
	["Carrying Tabetha's Task? {npc:7875} doesn't offer {quest:7731} while it is in your quest log: hand it in to Tabetha in {zone:1445} or abandon it first. Keep {quest:7730} and {quest:7731} (47): you clear {area:1101} on your {area:1099} hearth at the end of the Dustwallow guide (at 46.5+)."] = "",
	-- {zone:1454} Orgrimmar
	["for {zone:1454}, around level 47"] = "für {zone:1454}, etwa ab Stufe 47",

	-- Step 120: Ruins of Isildien: kill these as you meet them
	-- {area:2522} Ruins of Isildien
	["{area:2522}: kill these as you meet them"] = "{area:2522}: töte diese, wenn du sie triffst",
	-- {area:1105} Feral Scar Vale
	["Ride west from the hive to the ogre ruins below {area:1105}. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb.\nCareful: the Mage-Lords (45-46) and the Shamans cast from range and the ruins are packed: pull one at a time from the edge."] = "Reite vom Bau nach Westen zu den Ogerruinen unterhalb von {area:1105}. Schamanen, Hexenmeister und Raufer füllen sie; die Magierfürsten am Südende tragen die Kugel.\nVorsicht: Die Magierfürsten (45-46) und die Schamanen zaubern aus der Ferne, und die Ruinen sind dicht besetzt: Zieh sie einzeln vom Rand aus.",
	-- {npc:5234} Gordunni Mauler · {area:2522} Ruins of Isildien
	["{npc:5234} walks around {area:2522}: look inside the circle on the map"] = "{npc:5234} läuft um {area:2522} herum: schau in den Kreis auf der Karte",

	-- Step 121: Feral Scar Vale yetis
	-- {area:1105} Feral Scar Vale
	["{area:1105} yetis"] = "Yetis in {area:1105}",
	-- {area:1105} Feral Scar Vale
	["North-west of the ruins, the yetis den in {area:1105}; every yeti there can drop a thick hide."] = "Nordwestlich der Ruinen hausen die Yetis in {area:1105}; jeder Yeti dort kann ein dickes Fell fallen lassen.",

	-- Step 122: Rogue Vale screechers
	["Rogue Vale screechers"] = "Kreischer",
	-- {area:1099} Camp Mojache · {area:1105} Feral Scar Vale · {item:10699} Yeh'kinya's Bramble · {npc:8579} Yeh'kinya · {area:977} Steamwheedle Port · {zone:1446} Tanaris
	-- plural, as words: Rogue Vale Screechers = {npc:5308} Rogue Vale Screecher
	["On the way back north-east towards {area:1099}, the Rogue Vale Screechers (44-46) hunt the open ground north of {area:1105}. Kill one, use {item:10699} on its body before you loot it, then talk to the spirit that rises: it is friendly. Three spirits in all; {npc:8579} takes them in {area:977} on your next {zone:1446} visit."] = "Auf dem Rückweg nach Nordosten Richtung {area:1099} jagen die Kreischer des Rogue Vale (44-46) auf dem offenen Land nördlich von {area:1105}. Töte einen, benutze {item:10699} an seiner Leiche, bevor du ihn plünderst, und sprich mit dem Geist, der aufsteigt: Er ist freundlich. Es sind drei Geister; {npc:8579} nimmt sie in {area:977} bei deinem nächsten Besuch in {zone:1446} auf.",

	-- Step 123: OOX-22/FE Distress Beacon
	-- {zone:1444} Feralas
	["Only with the distress beacon: any beast, gnoll or ogre in {zone:1444} can drop it, about one kill in a hundred; use it to start the quest."] = "Nur mit dem Notsignal: Jedes Tier, jeder Gnoll und jeder Oger in {zone:1444} kann es fallen lassen, ungefähr bei jedem hundertsten Kill; benutze es, um die Quest zu starten.",

	-- Step 124: Homing Robot OOX-22/FE
	-- {area:1105} Feral Scar Vale · {area:1108} Forgotten Coast · {area:35} Booty Bay
	["The robot sits in a small cave on the north side of {area:1105}, just north-west of the ruins. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit.\nCareful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock."] = "Der Roboter sitzt in einer kleinen Höhle an der Nordseite von {area:1105}, direkt nordwestlich der Ruinen. Eskortiere ihn zum Dock an der {area:1108}; Yetis und Gorillas überfallen dich unterwegs. Seine Belohnung wartet in {area:35} auf einen späteren Besuch.\nVorsicht: Während der Eskorte tauchen drei Hinterhalte auf, und der Roboter warnt dich vor jedem. Der erste sind 3 Yetis, direkt nachdem der Roboter die Höhle verlässt und zur Straße hinaufklettert. Der zweite sind 3 Gorillas, auf dem Pfad entlang der Klippe. Der dritte sind etwa 4 Gnolle, einer davon ein Zauberwirker, dort wo die Route zum Dock abbiegt.",

	-- Step 125: Camp Mojache
	-- {zone:1444} Feralas
	["the Rage Scar yetis, on the next visit to {zone:1444}"] = "die Wutschrammyetis, beim nächsten Besuch in {zone:1444}",
	-- {zone:1454} Orgrimmar · {zone:2652} Shen'dralas
	["for {zone:1454}, after {zone:2652}"] = "für {zone:1454}, nach {zone:2652}",
	-- {zone:2652} Shen'dralas · {area:1099} Camp Mojache · {zone:1443} Desolace · {zone:1454} Orgrimmar · {npc:4485} Belgrom Rockmaul · {npc:7311} Uthel'nay · {quest:7730} Zukk'ash Infestation · {quest:7731} Stinglasher
	["{zone:2652} is next, a ride north from {area:1099} into {zone:1443}: keep your {zone:1454} hand-ins (Neeru, {npc:4485}, {npc:7311}) for the flight there after it, and keep {quest:7730} and {quest:7731} for your {area:1099} hearth at the end of the Dustwallow guide."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back into town. The ships' captains, Seahorn's next request, are for your Stranglethorn stop at about 50."] = "Zurück in die Stadt. Die Schiffskapitäne, Seahorns nächste Bitte, sind für deinen Halt im Schlingendorntal mit etwa 50.",
	-- ["Below ground"] = "Unter der Erde",
	-- ["Carrying Tabetha's Task? {npc:7875} doesn't offer {quest:7731} while it is in your quest log: hand it in to Tabetha in {zone:1445} or abandon it first."] = "Hast du noch Tabethas Aufgabe? {npc:7875} bietet {quest:7731} nicht an, solange sie in deinem Questlog ist: Gib sie bei Tabetha in {zone:1445} ab oder brich sie zuerst ab.",
	-- ["Eastern Wastewander camps"] = "Östliche Lager der Wüstenläufer",
	-- ["Fly to Grom'gol for the {zone:1458} zeppelin"] = "Nach Grom'gol fliegen für den Zeppelin nach {zone:1458}",
	-- ["Fly to the {area:1497}"] = "Flieg nach {area:1497}",
	-- ["Fly to {area:1637}"] = "Flieg nach {area:1637}",
	-- ["Fly to {area:1637}. The Droffers brothers run their shop in the Drag."] = "Flieg nach {area:1637}. Die Gebrüder Droffers führen ihren Laden in der Gasse.",
	-- ["Fly to {area:484}, ride down the lift east of the post and across the salt flats, then south into {zone:1446}."] = "Flieg zum {area:484}, fahr mit dem Aufzug östlich des Postens hinunter und reite über die Salzebenen, dann nach Süden nach {zone:1446}.",
	-- ["Fly to {area:484}, then ride west through the canyons past {area:2237}; the road climbs into the {zone:1444} jungle and on to {area:1099}."] = "Flieg zum {area:484} und reite dann nach Westen durch die Schluchten am {area:2237} vorbei; die Straße steigt in den Dschungel von {zone:1444} hinauf und führt weiter zum {area:1099}.",
	-- ["Fly to {zone:1454}. From the flight master: the {object:172960}, then the Drag, then the {object:172958}."] = "Flieg nach {zone:1454}. Vom Flugmeister aus: {object:172960}, dann die Gasse, dann {object:172958}.",
	-- ["From {area:75}'s flight master, fly to the {area:1497} (by way of {area:340}): {npc:5204}'s errands and your {area:1497} training, then the zeppelin from the towers outside the city to {zone:1454}."] = "Vom Flugmeister von {area:75} fliege nach {area:1497} (über {area:340}): die Aufträge von {npc:5204} und deine Ausbildung in {area:1497}, dann der Zeppelin von den Türmen außerhalb der Stadt nach {zone:1454}.",
	-- ["From {area:75}'s flight master, fly to the {area:1497}: {npc:5204}'s errands and your {area:1497} training, then the zeppelin from the towers outside the city to {zone:1454}."] = "Flieg vom Flugmeister von {area:75} nach {area:1497}: die Besorgungen von {npc:5204} und deine Ausbildung in {area:1497}, dann der Zeppelin von den Türmen vor der Stadt nach {zone:1454}.",
	-- ["From {area:75}'s flight master, fly to {object:3202} and take the zeppelin from its tower to the {zone:1458}: a few minutes quicker than the long flight to the {zone:1458}. Then {npc:5204}'s errands and your {zone:1458} training, and the zeppelin from the towers outside the city to {zone:1454}."] = "Flieg vom Flugmeister von {area:75} nach {object:3202} und nimm den Zeppelin von seinem Turm nach {zone:1458}: ein paar Minuten schneller als der lange Flug nach {zone:1458}. Dann die Besorgungen von {npc:5204} und deine Ausbildung in {zone:1458}, und der Zeppelin von den Türmen vor der Stadt nach {zone:1454}.",
	-- ["Galestriders: {npc:265756}, in {area:16638} on Zephras Isle."] = "Windschreiter: {npc:265756}, in {area:16638} auf der Insel Zephras.",
	-- ["Hearth to {area:1099}"] = "Ruhestein zum {area:1099}",
	-- ["If the town rewards just brought you to 42 and you still owe pirate work, use the shore tents, not the ships."] = "Wenn die Belohnungen aus der Stadt dich gerade auf 42 gebracht haben und du Piratenarbeit noch schuldest, nutze die Zelte am Ufer, nicht die Schiffe.",
	-- ["In {area:35}: {npc:2494} on the docks, {npc:2486} by the inn, {npc:2498} inside it, MacKinley, {npc:737} and {npc:773} upstairs."] = "In {area:35}: {npc:2494} an den Docks, {npc:2486} beim Gasthaus, {npc:2498} darin, MacKinley, {npc:737} und {npc:773} oben.",
	-- ["Ironjaw Basilisks"] = "Eisenkieferbasilisken",
	-- ["Keep riding west to the coast. The Coast Crawl Deepseers and Snapclaws on the beaches drop OOX-22/FE's distress beacon about one kill in forty: if one drops, use it to start the quest."] = "Reite weiter nach Westen zur Küste. Die Küstenkriechertiefseher und Küstenkriecherschnappklauen an den Stränden lassen etwa bei jedem vierzigsten Kill das Notsignal von OOX-22/FE fallen: Fällt eins, benutze es, um die Quest zu starten.",
	-- ["North of the gnolls the ogres hold a hilltop outpost; pull the ogre-magi to you. The cobalt is in the dirt mounds around the outpost, and the scroll lies on the ground inside it.\nCareful: {npc:222233} (level 43, elite) stands in the outpost: pull the ogres out to you, away from him."] = "Nördlich der Gnolle halten die Oger einen Außenposten auf einem Hügel; zieh die Ogermagier zu dir. Das Kobalt ist in den Erdhügeln um den Außenposten, und die Schriftrolle liegt drinnen auf dem Boden.\nVorsicht: {npc:222233} (Stufe 43, Elite) steht im Außenposten: Zieh die Oger zu dir heraus, weg von ihm.",
	-- ["On south-west to the jungle north-east of Mistvale: the three ghostly pirates haunt it beside Zanzil's camps. {npc:2535} and {npc:2536} stand together, {npc:2537} further east. Every one of Zanzil's followers can carry the mixture.\nCareful: the Zanzil Witch Doctors (44) cast and the camps are packed: pull from the edge, one at a time. {npc:2534} (46) himself stands in the southern camp around 39.6,58.6, a few steps from {npc:2537}'s ghost: pull {npc:2537} out to the north or east before you fight him."] = "Weiter nach Südwesten in den Dschungel nordöstlich des Nebeltals: Die drei geisterhaften Piraten spuken dort neben Zanzils Lagern. {npc:2535} und {npc:2536} stehen zusammen, {npc:2537} weiter östlich. Jeder von Zanzils Anhängern kann die Mixtur tragen.\nVorsicht: Die Hexendoktoren von Zanzil (44) wirken Zauber und die Lager sind voll: Zieh vom Rand aus, einen nach dem anderen. {npc:2534} (46) selbst steht im südlichen Lager bei 39.6,58.6, ein paar Schritte von {npc:2537} entfernt: Zieh {npc:2537} nach Norden oder Osten heraus, bevor du gegen ihn kämpfst.",
	-- ["Only with the distress beacon: any beast, gnoll or ogre in {zone:1444} can drop it, about one kill in a hundred; use it to start the quest. The robot sits in a small cave on the north side of {area:1105}, just north-west of the ruins. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit.\nCareful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock."] = "Nur mit dem Notsignal: Jedes Tier, jeder Gnoll und jeder Oger in {zone:1444} kann es fallen lassen, ungefähr bei jedem hundertsten Kill; benutze es, um die Quest zu starten. Der Roboter sitzt in einer kleinen Höhle an der Nordseite von {area:1105}, direkt nordwestlich der Ruinen. Eskortiere ihn zum Dock an der {area:1108}; Yetis und Gorillas überfallen dich unterwegs. Seine Belohnung wartet in {area:35} auf einen späteren Besuch.\nVorsicht: Während der Eskorte tauchen drei Hinterhalte auf, und der Roboter warnt dich vor jedem. Der erste sind 3 Yetis, direkt nachdem der Roboter die Höhle verlässt und zur Straße hinaufklettert. Der zweite sind 3 Gorillas, auf dem Pfad entlang der Klippe. Der dritte sind etwa 4 Gnolle, einer davon ein Zauberwirker, dort wo die Route zum Dock abbiegt.",
	-- ["Only with the distress beacon: the robot sits in a small cave on the north side of {area:1105}. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit."] = "Nur mit dem Notsignalgeber: Der Roboter sitzt in einer kleinen Höhle auf der Nordseite von {area:1105}. Eskortiere ihn zum Steg an {area:1108}; Yetis und Gorillas überfallen euch unterwegs. Seine Belohnung wartet in {area:35} auf einen späteren Besuch.",
	-- ["Raptors: Zjolnir, beside {npc:7953} in {area:367}."] = "Raptoren: Zjolnir, neben {npc:7953} in {area:367}.",
	-- ["Ride back north-west from {area:1978} to {area:75} and fly to {object:3202}."] = "Reite von {area:1978} zurück nach Nordwesten nach {area:75} und flieg nach {object:3202}.",
	-- ["Ride back west to {area:976}."] = "Reite zurück nach Westen nach {area:976}.",
	-- ["Ride east to the Skullsplitter ruins east of the Venture Co. mine. The headhunters, berserkers and hunters roam the ruins.\n{npc:1059} (45) carries the Broken Armor for {quest:586}: he walks the south-western ruins with two guards and sometimes stands in a small cave there. Pull the guards first.\nCareful: {npc:1060}, an elite troll (level 44), stands in the southern ruins around 47.7,44.3: pull the headhunters and berserkers away from him."] = "Reite nach Osten zu den Ruinen der Skullsplitter östlich der Mine der Venture Co. Die Kopfjäger, Berserker und Jäger streifen durch die Ruinen.\n{npc:1059} (45) trägt die Zerbrochene Rüstung für {quest:586}: Er läuft mit zwei Wachen durch die südwestlichen Ruinen und steht manchmal in einer kleinen Höhle dort. Zieh zuerst die Wachen.\nVorsicht: {npc:1060}, ein Elite-Troll (Stufe 44), steht in den südlichen Ruinen bei 47.7,44.3: Zieh die Kopfjäger und Berserker von ihm weg.",
	-- ["Ride north-east back to the port: {npc:7881}, the {npc:15165} and the Security Chief take what {area:1336} gave you. {area:976} is west of it."] = "Reite nach Nordosten zurück zum Hafen: {npc:7881}, {npc:15165} und der Sicherheitschef nehmen, was {area:1336} dir gegeben hat. {area:976} liegt westlich davon.",
	-- ["Ride south along the road towards {area:35}; the basilisks bask on the rocks east of it in the middle of the jungle. Their shards drop often."] = "Reite auf der Straße nach Süden Richtung {area:35}; die Basilisken sonnen sich mitten im Dschungel auf den Felsen östlich davon. Ihre Splitter droppen oft.",
	-- ["Ride south-west to the ogre ruins below {area:1105}. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb."] = "Reite nach Südwesten zu den Ogerruinen unterhalb von {area:1105}. Schamanen, Hexenmeister und Raufer füllen sie; die Magierlords am Südende tragen die Kugel.",
	-- ["Ride west from the hive to the ogre ruins below {area:1105}. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb."] = "Reite vom Bienenstock nach Westen zu den Ogerruinen unterhalb von {area:1105}. Schamanen, Hexenmeister und Mauler füllen sie; die Magierlords am südlichen Ende tragen die Kugel.",
	-- ["Ride west into the middle of {zone:1444}. Kill a {npc:5308}, use {item:10699} on its body and kill the spirit that rises."] = "Reite nach Westen in die Mitte von {zone:1444}. Töte einen {npc:5308}, benutze {item:10699} an seiner Leiche und töte den Geist, der aufsteigt.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:3690} in {area:222}, with {npc:3685}'s kodos (20 gold each) beside him. Ride back up to {zone:1456}'s flight master afterwards."] = "Reiten erfordert Stufe 40 und kostet 100 Gold; wenn du es lernst, bekommst du ein Reittier. Jede Rasse lernt es bei ihrem eigenen Rassenlehrer: deiner ist {npc:3690} in {area:222}, mit den Kodos von {npc:3685} (je 20 Gold) neben ihm. Reite danach zurück zum Flugmeister von {zone:1456}.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (20 gold each) beside her. Ride back to the towers for the {zone:1454} zeppelin."] = "Reiten erfordert Stufe 40 und kostet 100 Gold; beim Lernen bekommst du ein Reittier. Jede Rasse lernt es beim eigenen Rassenlehrer: deiner ist {npc:4773} in {area:159}, ein kurzer Ritt nördlich der Zeppelintürme, mit den Skeletterossen von {npc:4731} (je 20 Gold) neben ihr. Reite zurück zu den Türmen für den Zeppelin nach {zone:1454}.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:7953} in {area:367}, a short ride south of {zone:1454} down the {zone:1411} road, with Zjolnir's raptors (20 gold each) beside him. Ride back to {zone:1454}'s flight master afterwards."] = "Reiten erfordert Stufe 40 und kostet 100 Gold; wenn du es lernst, bekommst du ein Reittier. Jede Rasse lernt es bei ihrem eigenen Rassenlehrer: deiner ist {npc:7953} in {area:367}, ein kurzes Stück südlich von {zone:1454} die Straße von {zone:1411} entlang, mit den Raptoren von Zjolnir (je 20 Gold) neben ihm. Reite danach zurück zum Flugmeister von {zone:1454}.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. In Classic each race learns it from its own race's trainer: yours is {npc:3690} in {area:222}, with {npc:3685}'s kodos (20 gold each) beside him. Forever may let any race learn from any riding trainer (not confirmed): try {npc:4752} in {zone:1454}'s {object:172958} first, as he is the nearest, and skip this step if he teaches you."] = "Reiten erfordert Stufe 40 und kostet 100 Gold; beim Erlernen erhältst du ein Reittier. In Classic lernt es jedes Volk beim Lehrer seines eigenen Volkes: Deiner ist {npc:3690} in {area:222}, mit den Kodos von {npc:3685} (je 20 Gold) neben ihm. Forever lässt vielleicht jedes Volk bei jedem Reitlehrer lernen (nicht bestätigt): Versuch es zuerst bei {npc:4752} im {object:172958} von {zone:1454}, er ist am nächsten, und überspring diesen Schritt, wenn er es dir beibringt.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. In Classic each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, with {npc:4731}'s skeletal horses (20 gold each) beside her. Forever may let any race learn from any riding trainer (not confirmed): try {npc:4752} in {zone:1454}'s {object:172958} first, as he is the nearest, and skip this step if he teaches you."] = "Reiten erfordert Stufe 40 und kostet 100 Gold; beim Erlernen erhältst du ein Reittier. In Classic lernt es jedes Volk beim Lehrer seines eigenen Volkes: Deiner ist {npc:4773} in {area:159}, mit den Skelettpferden von {npc:4731} (je 20 Gold) neben ihr. Forever lässt vielleicht jedes Volk bei jedem Reitlehrer lernen (nicht bestätigt): Versuch es zuerst bei {npc:4752} im {object:172958} von {zone:1454}, er ist am nächsten, und überspring diesen Schritt, wenn er es dir beibringt.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. In Classic each race learns it from its own race's trainer: yours is {npc:7953} in {area:367} on the {zone:1411} coast, with Zjolnir's raptors (20 gold each) beside him. Forever may let any race learn from any riding trainer (not confirmed): try {npc:4752} in {zone:1454}'s {object:172958} first, as he is the nearest, and skip this step if he teaches you."] = "Reiten erfordert Stufe 40 und kostet 100 Gold; beim Erlernen erhältst du ein Reittier. In Classic lernt es jedes Volk beim Lehrer seines eigenen Volkes: Deiner ist {npc:7953} in {area:367} an der Küste von {zone:1411}, mit Zjolnirs Raptoren (je 20 Gold) neben ihm. Forever lässt vielleicht jedes Volk bei jedem Reitlehrer lernen (nicht bestätigt): Versuch es zuerst bei {npc:4752} im {object:172958} von {zone:1454}, er ist am nächsten, und überspring diesen Schritt, wenn er es dir beibringt.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel. Skyborne learn it from {npc:265756} at the {area:17684} in {area:16638} on Zephras Isle, with a Galestrider: the skyboat to the isle leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes. Your race's other mounts are 20 gold each: Collectibles, Mounts · Level 40 has a guide for each."] = "Reiten erfordert Stufe 40 und kostet 100 Gold; wenn du es lernst, bekommst du ein Reittier. {npc:4752} unterrichtet Orcs im {object:172958}, beim Zwinger von {npc:3362}. Himmelsgeborene lernen es bei {npc:265756} in {area:17684} in {area:16638} auf Zephras Isle, mit einem Galestrider: Das Himmelsboot zur Insel legt an den Klippen südlich von {area:17045}, nördlich von {zone:1456}, ungefähr alle fünf Minuten ab. Die anderen Reittiere deiner Rasse kosten je 20 Gold: Sammelobjekte, Reittiere · Stufe 40 hat für jedes einen Guide.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel; no Skyborne riding trainer is known, so Skyborne try {npc:4752} too. Your race's other mounts are 20 gold each: Collectibles, Mounts · Level 40 has a guide for each."] = "Reiten erfordert Stufe 40 und kostet 100 Gold; beim Erlernen erhältst du ein Reittier. {npc:4752} lehrt Orcs im {object:172958}, beim Zwinger von {npc:3362}; es ist kein Reitlehrer der Himmelsgeborenen bekannt, also versuchen es Himmelsgeborene ebenfalls bei {npc:4752}. Die übrigen Reittiere deines Volkes kosten je 20 Gold: Sammelobjekte, Reittiere · Stufe 40 hat für jedes einen Guide.",
	-- ["South along the coast, the Southsea pirates hold the cove. {npc:7883} and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often."] = "Weiter südlich an der Küste halten die Südmeerfreibeuter die Bucht. {npc:7883} und die gestohlene Fracht sind auf den Docks am hinteren Ende. Jeder Pirat kann einen Hut fallen lassen, die Entführer am häufigsten.",
	-- ["South along the coast, the Southsea pirates hold the cove. {npc:7883} and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often.\nCareful: Two or three pirates stand with {npc:7883} (45), and many more pirates from the town join the fight once it starts: pull his guards away from him first."] = "Südlich an der Küste halten die Südmeerpiraten die Bucht. {npc:7883} und die gestohlene Fracht liegen an den Docks am Ende der Bucht. Jeder Pirat kann einen Hut fallen lassen, die Entführer am häufigsten.\nVorsicht: Zwei oder drei Piraten stehen bei {npc:7883} (45), und viele weitere Piraten aus der Stadt schließen sich dem Kampf an, sobald er beginnt: Zieh zuerst seine Wachen von ihm weg.",
	-- ["South along the coast, the Southsea pirates hold the cove. {npc:7883} and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often.\nCareful: Two or three pirates stand with {npc:7883} (45), and many more pirates from the town join the fight once it starts: pull his guards away from him first.\nThe cove's pirates sometimes drop a {item:9276}: open it, and if it holds a {item:9250}, read it to start a quest for the Security Chief in {area:977}."] = "Die Südmeerpiraten halten die Bucht. {npc:7883} und die gestohlene Fracht liegen auf den Docks am anderen Ende. Jeder Pirat kann einen Hut fallen lassen, die Entführer am häufigsten.\nVorsicht: Zwei oder drei Piraten stehen bei {npc:7883} (45), und viele weitere Piraten aus der Stadt steigen in den Kampf, sobald er beginnt: Zieh seine Wachen zuerst von ihm weg.\nDie Piraten der Bucht lassen manchmal eine {item:9276} fallen: Öffne sie, und wenn darin eine {item:9250} liegt, lies sie, um eine Quest für den Sicherheitschef in {area:977} zu starten.",
	-- ["South along the coast, the Southsea pirates hold the cove. {npc:7883} and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often.\nCareful: Two or three pirates stand with {npc:7883}, and many more pirates from the town join the fight once it starts."] = "Südlich an der Küste halten die Piraten der Südsee die Bucht. {npc:7883} und die gestohlene Fracht liegen an den Docks am Ende der Bucht. Jeder Pirat kann einen Hut fallen lassen, die Entführer am häufigsten.\nVorsicht: Zwei oder drei Piraten stehen bei {npc:7883}, und viele weitere Piraten aus der Stadt schließen sich dem Kampf an, sobald er beginnt.",
	-- ["South of Booty Bay the Bloodsail swashbucklers camp on the {area:43}; the charts and the orders lie in their tents and in the rowboat beside the larger camp. Any Bloodsail can carry snuff and {npc:2493}'s eye, so keep killing until you have both."] = "Südlich von Booty Bay lagern die Schwadroneure der Blutsegelbukaniere an der {area:43}; die Karten und Befehle liegen in ihren Zelten und im Ruderboot neben dem größeren Lager. Jeder Blutsegelbukanier kann Schnupftabak und {npc:2493}s Auge tragen, also töte weiter, bis du beides hast.",
	-- ["Southern Gordunni ruins"] = "Südliche Ruinen der Gordunni",
	-- ["Southern Wastewander camps"] = "Südliche Lager der Wüstenläufer",
	-- ["Sprite darters and Woodpaw alphas"] = "Grimmlingflitzer und Alphas der Waldpfoten",
	-- ["Stranglethorn's errands are done: from {object:3202}'s flight master, fly on to {area:75} for the swamp's coast and {area:1978}, which fit you now."] = "Schlingendorntals Aufträge sind erledigt: Vom Flugmeister von {object:3202} fliege weiter nach {area:75} für die Küste des Sümpfes und nach {area:1978}, die dir jetzt passen.",
	-- ["The Marsh Murlocs live on the strand south of the post; the Inkspewers are along the shore east of it and the Flesheaters further west, around the huts on the western shore."] = "Die Marschenmurlocs leben am Strand südlich des Postens; die Marschentintenspucker sind am Ufer östlich davon und die Marschenfleischfresser weiter westlich, um die Hütten am Westufer.",
	-- ["The Woodpaw gnolls camp in the hills just north-west of Mojache; any of them can drop a mane."] = "Die Gnolle der Waldpfoten lagern in den Hügeln gleich nordwestlich von Mojache; jeder kann eine Mähne fallen lassen.",
	-- ["The Zukk'ash hive burrows into the hills south-east of the camp; {quest:7731} waits in its deepest chamber."] = "Der Bau der Zukk'ash gräbt sich in die Hügel südöstlich des Lagers; {quest:7731} wartet in seiner tiefsten Kammer.",
	-- ["The Zukk'ash hive burrows into the hills south-east of the camp; {quest:7731} waits in its deepest chamber.\nCareful: {quest:7731} is level 47: clear the hive around him and pull him alone at full health."] = "Der Bau der Zukk'ash gräbt sich in die Hügel südöstlich des Lagers; {quest:7731} wartet in seiner tiefsten Kammer.\nVorsicht: {quest:7731} ist Stufe 47: Räum den Bau um ihn herum und zieh ihn allein mit voller Gesundheit.",
	-- ["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: Luglunket wants five.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Die Banditen und Diebe lagern in den Dünen östlich von {area:976}. Jeder Wüstenläufer kann einen Wasserbeutel tragen: Luglunket will fünf.\nVorsicht: Schurken der Wüstenläufer (Stufe 43-44) bewegen sich getarnt und können sich unbemerkt nähern.",
	-- ["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: keep ten, five for each of Luglunket's bounties."] = "Die Banditen und Diebe lagern in den Dünen östlich von {area:976}. Jeder Wüstenläufer kann einen Wasserbeutel tragen: Behalte zehn, fünf für jedes von Luglunkets Kopfgeldern.",
	-- ["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: keep ten, five for each of Luglunket's bounties.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Die Banditen und Diebe lagern in den Dünen östlich von {area:976}. Jeder Wastewander kann einen Wasserbeutel tragen: Behalte zehn, fünf für jedes von Luglunkets Kopfgeldern.\nVorsicht: Wastewander Rogues (Stufe 43-44) bewegen sich getarnt und können sich unbemerkt nähern.",
	-- ["The flight lands at {object:3202}. Stranglethorn's harder errands, carried from your first visit, fit you now: the Skullsplitter chief, Zanzil's camps, {area:35}'s pirates, the naga coast and {npc:1514}, before the zeppelin to {zone:1454}. The {object:2076} beside Nimboya has the Skullsplitter chief's quest."] = "Der Flug landet in {object:3202}. Die schwierigeren Aufträge im Schlingendorntal von deinem ersten Besuch passen jetzt zu dir: der Häuptling der Skullsplitter, Zanzils Lager, die Piraten von {area:35}, die Nagaküste und {npc:1514}, bevor du den Zeppelin nach {zone:1454} nimmst. Neben Nimboya steht ein {object:2076}: Er hat die Quest zum Häuptling der Skullsplitter.",
	-- ["The flight lands at {object:3202}. Stranglethorn's harder errands, carried from your first visit, fit you now: the Skullsplitter chief, Zanzil's camps, {area:35}'s pirates, the naga coast and {npc:1514}, before the {zone:1435} and the {zone:1458}. The {object:2076} beside Nimboya has the Skullsplitter chief's quest."] = "Der Flug landet bei {object:3202}. Schlingendorntals härtere Aufträge aus deinem ersten Besuch passen dir jetzt: der Häuptling der Skullsplitter, Zanzils Lager, die Piraten von {area:35}, die Naga-Küste und {npc:1514}, bevor es in die {zone:1435} und nach {zone:1458} weitergeht. Der {object:2076} neben Nimboya hat die Quest des Skullsplitter-Häuptlings.",
	-- ["The flight lands at {object:3202}: {npc:2519} and {npc:2465}, then back to the flight master."] = "Der Flug landet bei {object:3202}: {npc:2519} und {npc:2465}, dann zurück zum Flugmeister.",
	-- ["The flight lands at {object:3202}: {npc:2519} and {npc:2465}, then the zeppelin tower."] = "Der Flug landet in {object:3202}: {npc:2519} und {npc:2465}, dann der Zeppelinturm.",
	-- ["The hunters also drop {npc:737}'s tusks and {npc:2519}'s necklaces. Collect any you still need during the cauldron hunt."] = "Die Jäger lassen auch die Hauer von {npc:737} und die Halsketten von {npc:2519} fallen. Sammle alle, die du noch brauchst, bei der Kesseljagd ein.",
	-- ["The same murloc shore again: Inkspewers east of the post, Flesheaters around the western huts, and the Oracles among both."] = "Dieselbe Murloc-Küste noch einmal: Inkspewers östlich des Postens, Flesheaters rund um die westlichen Hütten und die Oracles unter beiden.",
	-- ["The shadow mages, rogues and assassins camp south-east of {area:976}."] = "Die Schattenmagier, Schurken und Auftragsmörder lagern südöstlich von {area:976}.",
	-- ["The shadow mages, rogues and assassins camp south-east of {area:976}.\nSouth-east of Gadgetzan the Wastewander bandits camp in the dunes; {npc:7847} stands in the eastern camp.\nCareful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp.\nCareful: Two stealthed Wastewander Rogues travel with him wherever he goes. At his spawn camp, two shadowmages and their minions are close enough to join a fight with him. Out by the towers you can fight him without them."] = "Die Schattenmagier, Schurken und Assassinen lagern südöstlich von {area:976}.\nSüdöstlich von Gadgetzan lagern die Banditen der Wastewander in den Dünen; {npc:7847} steht im östlichen Lager.\nVorsicht: Schurken der Wüstenläufer bleiben außerhalb des Kampfes in Verstohlenheit, sodass versteckte Schurken in einen Kampf eingreifen können, den du an einem Lager beginnst.\nVorsicht: Zwei getarnte Schurken der Wüstenläufer begleiten ihn, wohin er auch geht. An seinem Spawn-Lager sind zwei Schattenmagier und ihre Diener nah genug, um in den Kampf mit ihm einzugreifen. Draußen bei den Türmen kannst du ihn ohne sie bekämpfen.",
	-- ["The sprite darters flit over the grove just west of Mojache; nearly every one drops a wing. The Woodpaw alphas lead the camps south-west of it: kill them within the hour."] = "Die Grimmlingflitzer schwirren über dem Hain gleich westlich von Mojache; fast jeder lässt einen Flügel fallen. Die Alphas der Waldpfoten führen die Lager südwestlich davon: Töte sie innerhalb der Stunde.",
	-- ["The {object:3202} zeppelin leaves from the tower just north-east of {zone:1454}'s main gate."] = "Der Zeppelin nach {object:3202} startet vom Turm gleich nordöstlich des Haupttors von {zone:1454}.",
	-- ["The {zone:1454} zeppelin leaves from the tower beside {object:3202}; it lands just outside {zone:1454}'s main gate."] = "Der Zeppelin nach {zone:1454} startet vom Turm neben {object:3202}; er landet gleich vor dem Haupttor von {zone:1454}.",
	-- ["Thysta, the flight master, stands just east of the zeppelin tower. Fly to {area:75}: the next guide starts there."] = "Thysta, die Flugmeisterin, steht gleich östlich des Zeppelinturms. Flieg nach {area:75}: Dort beginnt der nächste Guide.",
	-- ["Tusks and necklaces on the Skullsplitter hunt"] = "Hauer und Halsketten auf der Skullsplitter-Jagd",
	-- ["West to the coast: the naga explorers wade along the shore and carry the reed bundles; the {object:759} bubbles in the hills just east of them. Then follow the coast south to {area:35}."] = "Nach Westen zur Küste: Die Naga-Forscher waten am Ufer entlang und tragen die Schilfbündel; {object:759} sprudelt in den Hügeln gleich östlich davon. Folge dann der Küste nach Süden nach {area:35}.",
	-- ["Your trainer is in {area:1638}: {npc:3033} (Druids) on {area:1639}, {npc:246344} (Paladins). Fly there from {zone:1454}, then on to {area:484}."] = "Dein Lehrer ist in {area:1638}: {npc:3033} (Druiden) auf der {area:1639}, {npc:246344} (Paladine). Flieg von {zone:1454} dorthin, dann weiter zum {area:484}.",
	-- ["Zeppelin to {object:3202}"] = "Zeppelin nach {object:3202}",
	-- ["Zeppelin tower"] = "Zeppelinturm",
	-- ["Zul'Mamwe"] = "Ruinen von Zul'Mamwe",
	-- ["for the {zone:1425}, around level 48"] = "für das {zone:1425}, etwa ab Stufe 48",
	-- ["for {area:35}, around level 50"] = "für {area:35}, etwa ab Stufe 50",
	-- ["for {area:35}, around level 51 (40-50/06)"] = "für {area:35}, etwa um Stufe 51 (40-50/06)",
	-- ["for {zone:1454}, around level 45"] = "für {zone:1454}, etwa ab Stufe 45",
	-- ["the {object:150075} in the square"] = "{object:150075} auf dem Platz",
	-- ["the {object:2076} again: Yenniku's fate"] = "noch einmal {object:2076}: Yennikus Schicksal",
	-- ["the {object:2076}: {quest:586}"] = "{object:2076}: {quest:586}",
	-- ["the {zone:1458}'s classes trained there on the way"] = "du hast die Klassen der {zone:1458} dort auf dem Weg trainiert",
	-- ["water pouches in your bags"] = "Wasserbeutel in deinen Taschen",
	-- ["{area:1099} flight master"] = "Flugmeister in {area:1099}",
	-- ["{area:976} is the walled goblin town just past the {area:440} border."] = "{area:976} ist die ummauerte Goblinstadt gleich hinter der Grenze von {area:440}.",
	-- ["{npc:2488}, on the top floor"] = "{npc:2488}, im obersten Stockwerk",
	-- ["{npc:2519}: the basilisks bask beside the road south, on the ride to {area:35}"] = "{npc:2519}: Die Basilisken sonnen sich neben der Straße nach Süden, auf dem Weg nach {area:35}",
	-- ["{npc:4630}: the {item:5852} from {npc:2496}, if you carry them"] = "{npc:4630}: die {item:5852} von {npc:2496}, falls du sie dabeihast",
	-- ["{npc:4773}, riding trainer"] = "{npc:4773}, Reitlehrerin",
	-- ["{npc:669} walks around here: look inside the circle on the map"] = "{npc:669} läuft hier herum: schau in den Kreis auf der Karte",
	-- ["{npc:6986}, the Drag"] = "{npc:6986}, die Gasse",
	-- ["{npc:7010}, the Drag"] = "{npc:7010}, die Gasse",
	-- ["{npc:7407}: {npc:5204}'s {item:8523}, from the {zone:1458}"] = "{npc:7407}: {item:8523} von {npc:5204}, aus der {zone:1458}",
	-- ["{npc:7875}: for {npc:7010} in {zone:1454}"] = "{npc:7875}: für {npc:7010} in {zone:1454}",
	-- ["{npc:7953}, riding trainer"] = "{npc:7953}, Reitlehrer",
	-- ["{npc:8115}: for {zone:1454}, around level 45"] = "{npc:8115}: für {zone:1454}, etwa ab Stufe 45",
	-- ["{npc:8579}: the screechers live in {zone:1444}"] = "{npc:8579}: Die Kreischer leben in {zone:1444}",
	-- ["{npc:8579}: the screechers live in {zone:1444}, on the next {zone:1444} visit"] = "{npc:8579}: Die Screechers leben in {zone:1444}, beim nächsten Besuch in {zone:1444}",
	-- ["{zone:2652} is next, a ride north from {area:1099} into {zone:1443}: keep your {zone:1454} hand-ins (Neeru, Zilzibin, {npc:4485}, {npc:7311}) for the flight there after it."] = "Als Nächstes kommt {zone:2652}, ein Ritt nach Norden von {area:1099} nach {zone:1443}: Behalte deine Abgaben für {zone:1454} (Neeru, Zilzibin, {npc:4485}, {npc:7311}) für den Flug dorthin danach.",
}
