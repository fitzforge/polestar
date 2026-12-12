-- German (deDE): the guide forever/horde/50-60/07-felwood (forever/horde/50-60/07-felwood.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook · {zone:1448} Felwood · {zone:1452} Winterspring · {area:1769} Timbermaw Hold · {zone:1451} Silithus
	["Right out of {zone:2482} in {area:2255}: {zone:1448}, {zone:1452} and {area:1769} before flying south to {zone:1451}."] = "",

	-- Step 1: Innkeeper Vizzie
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook · {npc:11118} Innkeeper Vizzie · {zone:1452} Winterspring
	-- plural, as words: Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti
	["Back from {zone:2482} in {area:2255}: {npc:11118} inside the inn has more mail for you from the Ice Thistle Yetis south-east of town, picked up on this guide's {zone:1452} loop."] = "",

	-- Step 2: Fly to Bloodvenom Post
	-- {area:1997} Bloodvenom Post
	["Fly to {area:1997}"] = "Flieg nach {area:1997}",
	["Yugrek, the Horde flight master"] = "Yugrek, der Horde-Flugmeister",

	-- Step 3: Rakaiah
	-- {npc:11019} Jessir Moonbow · {npc:9518} Rakaiah · {item:13140} Blood Red Key · {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:11020} Remains of Trey Lightforge
	["Only if {npc:11019} sent you after {npc:9518} (the {item:13140}'s chain): ride south to {area:1763} and enter {area:1770}, the cave at the back of the camp. Kill {npc:9518} (56) first, then the {npc:11020} take her quest and give the next for {npc:11019}."] = "",

	-- Step 5: Trull Failbane
	-- {area:1997} Bloodvenom Post
	["Back north to {area:1997}."] = "",

	-- Step 6: Bloodvenom Post
	-- {npc:10306} Trull Failbane · {quest:4721} Wild Guardians · {area:2255} Everlook · {zone:1452} Winterspring
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["{npc:10306}'s last {quest:4721} are the Berserk Owlbeasts north of {area:2255}, on this guide's {zone:1452} loop; he takes them at the end of the guide, back here."] = "{npc:10306}'s letzte {quest:4721} sind die Berserk-Eulwölfe nordlich von {area:2255}, auf deinem {zone:1452}-Loop dieses Guides; er nimmt sie am Ende des Guides hier zurück.",

	-- Step 7: Toxic Horrors
	-- {zone:1448} Felwood · {area:1767} Irontree Woods · {quest:5086} Toxic Horrors · {npc:14524} Vartrus the Ancient
	-- plural, as words: Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	-- was: ["Ride north up the {zone:1448} road to {area:1767}; the {quest:5086} ooze between the trees, and most of them drop a droplet.\nCareful: Ancient Irontree Walkers, level 59 elites, walk among the {quest:5086}, and {npc:14524} (63, elite) roams the woods: work the Horrors at the north tip of {area:1767}, one at a time."] = "Reite die Straße von {zone:1448} nach Norden zu {area:1767}; die {quest:5086} sickern zwischen den Bäumen umher, und die meisten lassen ein Tröpfchen fallen.\nVorsicht: Uralte Eisenbaumwandler, Elites der Stufe 59, laufen zwischen den {quest:5086} umher, und {npc:14524} (63, Elite) streift durch die Wälder: Kümmere dich einzeln um die Schrecken an der Nordspitze von {area:1767}."
	["Ride north up the {zone:1448} road to {area:1767}; the {quest:5086} ooze between the trees, and most of them drop a droplet.\nCareful: Ancient Irontree Walkers, level 59 elites, walk among the {quest:5086}, and {npc:14524} (63, elite) roams the woods: work the Horrors at the north tip of {area:1767}, one at a time."] = "Reite die Straße von {zone:1448} nach Norden zu {area:1767}; die {quest:5086} sickern zwischen den Bäumen umher, und die meisten lassen ein Tröpfchen fallen.\nVorsicht: Uralte Eisenbaumwandler, Elites der Stufe 59, laufen zwischen den {quest:5086} umher, und {npc:14524} (63, Elite) streift durch die Wälder: Kümmere dich einzeln um die Schrecken an der Nordspitze von {area:1767}.",

	-- Step 8: Class trainer
	["Class trainer"] = "Klassenlehrer",

	-- Step 10: Donova Snowden
	-- {zone:1452} Winterspring · {npc:9298} Donova Snowden
	["Through the Timbermaw tunnel to its {zone:1452} exit; {npc:9298} camps by the hot springs just outside."] = "",
	["From Krakle in Un'Goro, if you didn't bring it to her earlier"] = "Von Krakle in Un'Goro, falls du es ihr nicht früher mitgebracht hast",

	-- Step 11: Donova Snowden: Strange Sources
	-- {quest:4842} Strange Sources · {zone:1423} Eastern Plaguelands · {area:2255} Everlook
	["If you skipped {quest:4842} on the {zone:1423} guide's {area:2255} stop"] = "",

	-- Step 12: Winterfall Runners
	-- {area:1769} Timbermaw Hold · {area:2244} Winterfall Village · {npc:9298} Donova Snowden · {spell:5384} Feign Death
	["The runners walk the road from {area:1769} toward {area:2244} in small groups; wait by the road near {npc:9298} and kill them as they pass. Each one carries a crate.\nCareful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with {spell:5384}, and they then gather by the lake so you can take the next quest."] = "Die Läufer gehen in kleinen Gruppen die Straße von {area:1769} in Richtung {area:2244} entlang; warte an der Straße bei {npc:9298} und töte sie, wenn sie vorbeikommen. Jeder trägt eine Kiste.\nVorsicht: Beim Abgeben erscheinen drei oder vier Winterquell-Hinterhalte der Stufen 56-57, die dich angreifen; du kannst ihnen auf einem Reittier, in Tarnung oder mit {spell:5384} entkommen, und dann sammeln sie sich am See, sodass du die nächste Quest annehmen kannst.",

	-- Step 13: Salfa
	-- {quest:8464} Winterfall Activity · {area:2255} Everlook · {area:2256} Darkwhisper Gorge
	["{quest:8464}'s village is north-east of {area:2255}, on this guide's way back from {area:2256}."] = "Das Dorf zu {quest:8464} liegt nordöstlich von {area:2255}, auf dem Rückweg dieses Guides von {area:2256}.",

	-- Step 14: Meilosh
	-- {quest:6031} Runecloth · {area:1769} Timbermaw Hold · {npc:11557} Meilosh
	["With 30 {quest:6031} in your bags: follow the road north to {area:1769}; {npc:11557} trades just inside the entrance."] = "Mit 30 {quest:6031} in deinen Taschen: Folge der Straße nach Norden zu {area:1769}; {npc:11557} handelt direkt hinter dem Eingang.",
	["Below ground"] = "Unter der Erde",

	-- Step 15: Kernda
	-- {area:1762} Felpaw Village · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["The Deadwood totem from {area:1762}, if you are Neutral with the Timbermaw now: {npc:11558} waits at the tunnel mouth of {area:1769}."] = "Das Totenwald-Totem aus {area:1762}, wenn du jetzt Neutral bei der Holzschlundfeste bist: {npc:11558} wartet am Tunneleingang von {area:1769}.",
	-- {npc:11558} Kernda
	["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} läuft hier herum: schau in den Kreis auf der Karte",

	-- Step 16: Witch Doctor Mau'ari
	-- {area:2255} Everlook · {npc:11755} Harlo Wigglesworth · {npc:10307} Witch Doctor Mau'ari · {area:2249} Frostwhisper Gorge · {npc:11188} Evie Whirlbrew
	-- was: ["Ride east along the road to {area:2255}: {npc:11755} sends you to {npc:10307}, who stands in the town, on the way to {area:2249}."] = "Fahre östlich entlang der Straße zu {area:2255}: {npc:11755} schickt dich zu {npc:10307}, der im Dorf steht, auf dem Weg zu {area:2249}."
	["Ride east along the road to {area:2255}: {npc:11755} sends you to {npc:10307}, who stands in the town, on the way to {area:2249}; {npc:11188} inside town wants Chimaera Fur and Owl Feathers."] = "",

	-- Step 18: Darkwhisper Gorge
	-- {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge
	["Ride east, then south down {area:2249}. The Frostmaul giants there are elite level 59-60: keep to the middle and keep moving. The strange source is at the mouth of {area:2256}, at the south end."] = "Fahre östlich, dann südlich entlang von {area:2249}. Die Frostmaul-Riesen sind Elite Level 59-60: bleibe in der Mitte und halte die Bewegung. Die seltsame Quelle liegt am Mund von {area:2256}, am südlichen Ende.",

	-- Step 19: Frostmaul Shards
	-- {area:2249} Frostwhisper Gorge · {npc:10198} Kashoch the Reaver
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["The shards lie on the ground along the west side of {area:2249}, among the Frostmaul Giants and Preservers. Careful: the giants are elites of 59-60: pick up the shards that lie clear of them, wait for a patrol to pass, and leave {npc:10198} (60, east side) alone."] = "Die Splitter liegen am Boden entlang der Westseite von {area:2249}, zwischen den Frosthagelriesen und Preservers. Vorsicht: Die Riesen sind Eliten der Stufen 59-60: Heb die Splitter auf, die frei von ihnen liegen, warte, bis eine Patrouille vorbeizieht, und lass {npc:10198} (60, Ostseite) in Ruhe.",

	-- Step 20: Shroud of the Winter Wilds
	-- {area:2255} Everlook · {npc:11188} Evie Whirlbrew
	-- plural, as words: Chillwind Chimaeras = {npc:7448} Chillwind Chimaera · Winterspring Owls = {npc:7455} Winterspring Owl
	["On the ride north toward {area:2255}, Chillwind Chimaeras and Winterspring Owls roam the snowfields west and south of town for {npc:11188}'s fur and feathers."] = "",

	-- Step 21: Ice Thistle yetis
	["Ice Thistle yetis"] = "Eisdistelyetis",
	-- {area:2255} Everlook · {item:258323} Missing Mail
	-- plural, as words: Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti
	["On the ride north to {area:2255}, the Ice Thistle Yetis (55-56) in the hills south-east of the town carry Vizzie's {item:258323}: four pieces."] = "Auf der nordwärts fahrenden Routen zu {area:2255} tragen die Eististel-Jetzt (55-56) im Südosten des Dorfes Vizzie's {item:258323}: vier Stücke.",

	-- Step 22: Are We There, Yeti?
	-- {npc:10978} Legacki · {area:2255} Everlook
	["Only if you carry Umi's third prank: {npc:10978} stands in {area:2255}, to the north."] = "",
	-- {npc:10978} Legacki · {item:12928} Umi's Mechanical Yeti
	["Scare {npc:10978} with {item:12928}"] = "Verscheuche {npc:10978} mit {item:12928}",

	-- Step 23: Innkeeper Vizzie
	-- {npc:11118} Innkeeper Vizzie · {quest:93406} Unfrozen Deliveries
	["{npc:11118}, in the inn: {quest:93406}"] = "{npc:11118}, im Gasthaus: {quest:93406}",

	-- Step 26: Winterfall Village
	-- {area:2255} Everlook · {quest:5121} High Chief Winterfall
	["The furbolg village fills the valley north-east of {area:2255}. Kill Shamans first; they heal. {quest:5121} (59, elite) and Xandivious (62) are in the cave at the back: stay out."] = "Das Fuchskolben-Dorf füllt das Tal nordöstlich von {area:2255}. Töte zuerst die Schamanen, die heilen. {quest:5121} (59, Elite) und Xandivious (62) sind in der Höhle im Hintergrund: bleibe draußen.",

	-- Step 27: Berserk Owlbeasts
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["Berserk Owlbeasts"] = "Berserk-Eulwölfe",
	-- {area:2241} Frostsaber Rock · {area:2255} Everlook · {item:12558} Blue-feathered Necklace · {quest:4882} Guarding Secrets
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["The Berserk Owlbeasts (58-59) roam the slopes of {area:2241}, north of {area:2255} and west of the furbolg valley. Now and then an owlbeast drops a {item:12558}: use it to start {quest:4882}."] = "Die Berserk-Eulwölfe (58-59) patrouillieren die Hänge von {area:2241}, nördlich von {area:2255} und westlich des Fuchskolben-Tals. Immer wieder lässt ein Eulwolf ein {item:12558} fallen: nutze es, um {quest:4882} zu beginnen.",

	-- Step 28: Donova Snowden
	-- {area:2246} Frostfire Hot Springs
	["Ride back west along the road to {area:2246}."] = "Reite auf der Straße zurück nach Westen zu {area:2246}.",

	-- Step 29: Donova Snowden: turn in Strange Sources
	-- {npc:9298} Donova Snowden · {quest:4842} Strange Sources
	["{npc:9298}: turn in {quest:4842}"] = "",

	-- Step 30: High Chief Winterfall
	-- {npc:9298} Donova Snowden · {quest:5121} High Chief Winterfall · {area:2244} Winterfall Village · {area:2255} Everlook · {npc:10920} Kelek Skykeeper · {area:2479} Emerald Sanctuary
	-- was: ["A group choice: {npc:9298} sends you after {quest:5121} (59, elite, with his guards) in the cave at the back of {area:2244}, back east past {area:2255}; Xandivious (62) shares the cave: leave him. The High Chief carries a log for {npc:9298}, and her next errand goes to {npc:10920} at the {area:2479}, this guide's last stop."] = "Eine Gruppenwahl: {npc:9298} schickt dich auf {quest:5121} (59, Elite, mit seinen Wächtern) in der Höhle im Hintergrund von {area:2244}, zurück östlich von {area:2255}; Xandivious (62) teilt die Höhle: lass ihn. Der Hoheitliche Häuptling trägt ein Holz für {npc:9298}, und sein nächster Ruf führt zu {npc:10920} am {area:2479}, dem letzten Stop dieses Guides."
	["A group choice: {npc:9298} sends you after {quest:5121} (59, elite, with his guards) in the cave at the back of {area:2244}, back east past {area:2255}; Xandivious (62) shares the cave: leave him. The High Chief carries a log for {npc:9298}, and her next errand goes to {npc:10920} at the {area:2479}."] = "",
	-- {quest:5121} High Chief Winterfall
	["{quest:5121}, in the cave"] = "{quest:5121}, in der Höhle",
	["the log he carries"] = "das Holz, das er trägt",
	-- {npc:9298} Donova Snowden
	["{npc:9298}, back west at the hot springs"] = "{npc:9298}, zurück westlich am Hot Spring",
	-- {npc:10920} Kelek Skykeeper · {area:2479} Emerald Sanctuary
	["for {npc:10920} at the {area:2479}"] = "für {npc:10920} am {area:2479}",

	-- Step 31: Salfa
	-- {zone:1452} Winterspring
	["North of Donova, at the tunnel's {zone:1452} exit."] = "Nördlich von Donova, am Tunnelausgang nach {zone:1452}.",

	-- Step 32: Beads for Salfa
	-- {item:21383} Winterfall Spirit Beads · {npc:11556} Salfa
	["Optional repeatable Timbermaw turn-in: if you looted five {item:21383} from the furbolgs, hand them in to {npc:11556} now."] = "",

	-- Step 34: Trull Failbane
	-- {zone:1448} Felwood · {area:1997} Bloodvenom Post
	["Back through the Timbermaw tunnel and south down the {zone:1448} road to {area:1997}."] = "Durch den Timbermaw-Tunnel zurück und südlich der {zone:1448}-Straße zu {area:1997}.",

	-- Step 35: Trull Failbane
	-- {quest:4882} Guarding Secrets · {item:12558} Blue-feathered Necklace
	["{quest:4882}, from the {item:12558}"] = "{quest:4882}, von dem {item:12558}",
	-- {quest:4882} Guarding Secrets · {npc:5770} Nara Wildmane · {zone:1456} Thunder Bluff
	["{quest:4882} goes on to {npc:5770} in {zone:1456}, off this route: leave it."] = "{quest:4882} geht weiter zu {npc:5770} in {zone:1456}, außerhalb dieser Route: lass sie.",

	-- Step 36: Jessir Moonbow
	-- {area:2479} Emerald Sanctuary · {npc:11019} Jessir Moonbow
	["South along the road to the {area:2479}: {npc:11019}, at its east side, takes Trey Lightforge's remains."] = "Südlich entlang der Straße zu {area:2479}: {npc:11019}, an seiner Ostseite, nimmt Trey Lightforge's Trümmer.",

	-- Step 37: Kelek Skykeeper
	-- {npc:10920} Kelek Skykeeper · {area:2479} Emerald Sanctuary
	["{npc:10920}, at the {area:2479}, takes the High Chief's words."] = "{npc:10920}, am {area:2479}, nimmt das Wort der Hochhexe.",

	-- Step 38: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Flieg nach {area:976}",
	-- {area:1997} Bloodvenom Post
	["{area:1997} flight master"] = "{area:1997}-Flugmeister",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A group choice: {npc:9298} sends you after {quest:5121} (59, elite, with his guards) in the cave at the back of {area:2244}, back east past {area:2255}; Xandivious (62) shares the cave: leave him. The High Chief carries a log for {npc:9298}, and her next errand goes to {npc:10920} at the {area:2479}, this guide's last stop."] = "Eine Gruppenwahl: {npc:9298} schickt dich auf {quest:5121} (59, Elite, mit seinen Wächtern) in der Höhle im Hintergrund von {area:2244}, zurück östlich von {area:2255}; Xandivious (62) teilt die Höhle: lass ihn. Der Hoheitliche Häuptling trägt ein Holz für {npc:9298}, und sein nächster Ruf führt zu {npc:10920} am {area:2479}, dem letzten Stop dieses Guides.",
	-- ["A {item:13140} dropped: the Jaedenar Enforcers, Darkweavers, Warlocks and Legionnaires of Shadow Hold carry one now and then. Use it to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "Ein {item:13140} ist gedroppt: Die Vollstrecker von Jaedenar, Darkweavers, Hexenmeister und Legionäre der Schattenfeste tragen ab und zu einen. Benutze ihn, um die Quest zu starten, und befreie dann auf dem Rückweg {npc:11018} aus ihrem Käfig im Südende der Höhle.",
	-- ["Any Winterfall furbolg can carry the beads; the camps just south of {npc:11556} are the closest."] = "Jeder Furbolg der Winterfelle kann die Perlen tragen; die Lager gleich südlich von {npc:11556} sind am nächsten.",
	-- ["Back into the Timbermaw tunnel and take the {area:618} exit; {npc:9298} camps by the hot springs just outside."] = "Zurück in den Tunnel der Holzschlundfeste und nimm den Ausgang nach {area:618}; {npc:9298} lagert gleich draußen bei den heißen Quellen.",
	-- ["Back into the Timbermaw tunnel and take the {zone:1452} exit; {npc:9298} camps by the hot springs just outside."] = "Zurück in den Tunnel der Holzschlundfeste und nimm den Ausgang nach {zone:1452}; {npc:9298} lagert gleich draußen bei den heißen Quellen.",
	-- ["Back south to the Sanctuary, a short ride."] = "Zurück nach Süden zum Refugium, ein kurzer Ritt.",
	-- ["Corrupted Soul Shards from the cultists, {quest:5887}"] = "Verderbte Seelensplitter von den Kultisten, {quest:5887}",
	-- ["Dungeon instead of grinding"] = "Dungeon statt Grinden",
	-- ["Fly to {area:431}"] = "Flieg nach {area:431}",
	-- ["Fly to {area:431} and ride north-west along the road out of {zone:1440} into {area:361}. The {area:2479} is the druids' camp just past the border."] = "Flieg zum {area:431} und reite auf der Straße nach Nordwesten aus {zone:1440} in den {area:361}. {area:2479} ist das Lager der Druiden gleich hinter der Grenze.",
	-- ["Fly to {area:431} and ride north-west along the road out of {zone:1440} into {zone:1448}. The {area:2479} is the druids' camp just past the border."] = "Flieg zum {area:431} und reite auf der Straße nach Nordwesten aus {zone:1440} in den {zone:1448}. {area:2479} ist das Lager der Druiden gleich hinter der Grenze.",
	-- ["From Krakle in Un'Goro"] = "Von Krakle in Un'Goro",
	-- ["From the {zone:1458}, take the zeppelin from the tower outside the city to {zone:1454}."] = "Nimm in {zone:1458} den Zeppelin am Turm vor der Stadt nach {zone:1454}.",
	-- ["Frostfire Winterfall camp"] = "Lager der Winterfelle an den Frostfeuerquellen",
	-- ["Grind to 60"] = "Grinde bis 60",
	-- ["In the {object:172961}."] = "Im {object:172961}.",
	-- ["In {zone:1454}: fly from {area:2255}"] = "In {zone:1454}: Flieg von {area:2255}",
	-- ["In {zone:1454}: fly from {area:431}"] = "In {zone:1454}: fliege von {area:431}",
	-- ["In {zone:1456}"] = "In {zone:1456}",
	-- ["In {zone:1456}: fly from {area:2255}"] = "In {zone:1456}: Flieg von {area:2255}",
	-- ["Level 59.7"] = "Level 59,7",
	-- ["Level 59.9"] = "Stufe 59,9",
	-- ["On the way back south to Greta, {npc:9529} takes the shards on the west side of the Sanctuary."] = "Auf dem Rückweg nach Süden zu Greta nimmt {npc:9529} auf der Westseite des Refugiums die Splitter entgegen.",
	-- ["Only if you carry {quest:5087}: the runners walk the road from {area:1769} toward {area:2244} in small groups; wait by the road near {npc:9298} and kill them as they pass. Each one carries a crate."] = "Nur wenn du {quest:5087} hast: Die Läufer gehen in kleinen Gruppen die Straße von der {area:1769} zum {area:2244}; warte an der Straße nahe {npc:9298} und töte sie im Vorbeigehen. Jeder trägt eine Kiste.",
	-- ["Only if {npc:11019} sent you after {npc:9518} (the {item:13140}'s chain): on the ride north, turn west into {area:1763} and go into {area:1770}, the cave at the back of the camp. {npc:9518} (56) and the remains of Trey Lightforge are inside: kill her first, then the remains take her quest and give the next, which goes back to {npc:11019} at the end of this guide."] = "Nur wenn {npc:11019} dich nach {npc:9518} geschickt hat (die Kette zum {item:13140}): Auf dem Ritt nach Norden biege nach Westen in {area:1763} ab und geh in {area:1770}, die Höhle am hinteren Ende des Lagers. {npc:9518} (56) und die Überreste von Trey Lightforge sind darin: Töte zuerst sie, dann nehmen die Überreste ihre Quest an und geben die nächste, die am Ende dieses Guides zurück zu {npc:11019} führt.",
	-- ["Only if {npc:11019} sent you after {npc:9518} (the {item:13140}'s chain): on the ride north, turn west into {area:1763}. {npc:9518} (56) stands by the remains of Trey Lightforge at the edge of the camp, well under you now; Trey's remains go back to {npc:11019} at the end of this guide."] = "Nur falls {npc:11019} dich auf {npc:9518} (das {item:13140}'s Kette) geschickt hat: auf der nordwärts Fahrt nach links abbiegen in {area:1763}. {npc:9518} (56) steht am Rand des Lagers bei den Trümmern von Trey Lightforge, weit unter dir: Trey's Trümmer gehören am Ende dieses Guides zurück an {npc:11019}.",
	-- ["Only if {npc:9298} gave you {quest:5086}: ride north up the {area:361} road to {area:1767}; the {quest:5086} ooze between the trees."] = "Nur wenn {npc:9298} dir {quest:5086} gegeben hat: Reite die Straße im {area:361} nach Norden zum Gebiet {area:1767}; die {quest:5086} kriechen zwischen den Bäumen.",
	-- ["Only with 30 {quest:6031}, and only at Neutral with the Timbermaw: follow the road north to {area:1769}; {npc:11557} trades just inside the entrance."] = "Nur mit 30 {quest:6031} und nur bei Neutral mit der Holzschlundfeste: Folge der Straße nach Norden zur {area:1769}; {npc:11557} handelt gleich hinter dem Eingang.",
	-- ["Optional. Running {area:2279}, {area:2057}, Lower Blackrock Spire or {area:1584} with a group instead of grinding gets you there faster."] = "Optional. {area:2279}, {area:2057}, die Untere Blackrockspitze oder {area:1584} mit einer Gruppe statt Grinden bringt dich schneller ans Ziel.",
	-- ["Optional: with a group, a 55-60 dungeon replaces the grind below."] = "Optional: Mit einer Gruppe ersetzt ein Dungeon der Stufe 55-60 das Grinden unten.",
	-- ["Ride back west to {area:2246}."] = "Reite zurück nach Westen zu {area:2246}.",
	-- ["Ride east along the road to {area:2255}."] = "Reite auf der Straße nach Osten nach {area:2255}.",
	-- ["Ride east along the road to {area:2255}: {npc:11755} sends you to {npc:10307}, who stands in the town, on the way to {area:2249}."] = "Fahre östlich entlang der Straße zu {area:2255}: {npc:11755} schickt dich zu {npc:10307}, der im Dorf steht, auf dem Weg zu {area:2249}.",
	-- ["Ride east, then south down {area:2249}. The Frostmaul giants there are elite level 59: keep to the middle and keep moving. The strange source is at the mouth of {area:2256}, at the south end."] = "Reite nach Osten, dann nach Süden die {area:2249} hinunter. Die Frosthagelriesen dort sind Elite der Stufe 59: Halte dich in der Mitte und bleib in Bewegung. Die seltsame Quelle ist am Eingang von {area:2256}, am Südende.",
	-- ["Ride north along the road, past {area:1763}, to {area:1997}."] = "Reite auf der Straße nach Norden an {area:1763} vorbei zum {area:1997}.",
	-- ["Ride north to {area:2255}."] = "Reite nach Norden nach {area:2255}.",
	-- ["Ride north up the {zone:1448} road to {area:1767}; the {quest:5086} ooze between the trees, and most of them drop a droplet.\nCareful: Ancient Irontree Walkers, level 59 elites, walk among the {quest:5086}, and {npc:14524} (63, elite) roams the woods: work the Horrors at the north tip of {area:1767}, one at a time."] = "Reite die Straße von {zone:1448} nach Norden zu {area:1767}; die {quest:5086} sickern zwischen den Bäumen umher, und die meisten lassen ein Tröpfchen fallen.\nVorsicht: Uralte Eisenbaumwandler, Elites der Stufe 59, laufen zwischen den {quest:5086} umher, und {npc:14524} (63, Elite) streift durch die Wälder: Kümmere dich einzeln um die Schrecken an der Nordspitze von {area:1767}.",
	-- ["Ride north up the {zone:1448} road to {area:1767}; the {quest:5086} ooze between the trees, and most of them drop a droplet. The Irontree Wanderers and Stompers (52-53) there carry {npc:9116}'s {item:11173}, the Angerclaw bears and Felpaw wolves his {item:11172}.\nCareful: Ancient Irontree Walkers, level 59 elites, walk among the {quest:5086}, and {npc:14524} (63, elite) roams the woods: work the Horrors at the north tip of {area:1767}, one at a time."] = "Reite die {zone:1448}-Straße nach Norden zu {area:1767} hoch; der {quest:5086} Schleim zwischen den Bäumen, und die meisten lassen einen Tropfen fallen. Die Wanderer der Eisenstämme und Stompers (52-53) dort tragen {npc:9116}'s {item:11173}, die Angerclaw-Bären und Felpaw-Wölfe sein {item:11172}.\nVorsicht: Ancient Irontree Walkers, Elites der Stufe 59, laufen zwischen den {quest:5086} umher, und {npc:14524} (63, Elite) streift durch den Wald: bearbeite die Horrors an der Nordspitze von {area:1767}, einen nach dem anderen.",
	-- ["Ride north-west to {area:1763}. The four braziers stand among the Shadow Council's buildings; use the Cleansed Water on each one."] = "Reite nach Nordwesten nach {area:1763}. Die vier Kohlenbecken stehen zwischen den Gebäuden des Schattenrats; benutze das gereinigte Wasser an jedem.",
	-- ["Ride north-west to {area:1763}. The four braziers stand among the Shadow Council's buildings; use the Cleansed Water on each one.\nCareful: Shadow Council mobs of level 53-55 fill the cave and often come in large linked groups, many with stuns. A group of 2-3 players is recommended."] = "Reite nach Nordwesten zu {area:1763}. Die vier Feuerschalen stehen zwischen den Gebäuden des Shadow Council; benutze das Cleansed Water an jeder einzelnen.\nVorsicht: Mobs des Shadow Council der Stufen 53-55 füllen die Höhle und kommen oft in großen verbundenen Gruppen, viele mit Betäubungen. Eine Gruppe aus 2-3 Spielern ist empfohlen.",
	-- ["Scare {npc:10978} with {npc:10980}"] = "Erschrecke {npc:10978} mit {npc:10980}",
	-- ["South along the road to the {area:2479}."] = "Südlich entlang der Straße zu {area:2479}.",
	-- ["South to the Sanctuary once more."] = "Noch einmal nach Süden zum Refugium.",
	-- ["The Deadwood totem from {area:1762}, if you are Neutral with the Timbermaw now (the {area:1769} reputation guide gets you there): {npc:11558} waits at the tunnel mouth of {area:1769}."] = "Das Deadwood-Totem von {area:1762}, falls du heute Neutral zu den Timbermaw bist (der {area:1769}-Ruf-Guide bringt dich dahin): {npc:11558} wartet am Tunnelmund von {area:1769}.",
	-- ["The Deadwood totem from {area:1762}, if {npc:11558} didn't take it then: she waits at the tunnel mouth of {area:1769} and speaks to you from Neutral with the Timbermaw, which the Deadwood furbolgs of {zone:1448} brought you to."] = "Das Totem der Deadwood aus {area:1762}, falls {npc:11558} es dir damals nicht abgenommen hat: Sie wartet am Tunneleingang von {area:1769} und spricht mit dir bei Neutral mit den Timbermaw, was dir die Deadwood-Furbolgs von {zone:1448} gebracht haben.",
	-- ["The furbolg village fills the valley north-east of {area:2255}. Kill Shamans first; they heal. {npc:10738} (59, elite) and Xandivious (62) are in the cave at the back: stay out."] = "Das Furbolgdorf füllt das Tal nordöstlich von {area:2255}. Töte zuerst die Schamanen; sie heilen. {npc:10738} (59, Elite) und Xandivious (62) sind in der Höhle hinten: Bleib draußen.",
	-- ["The quests run out here. Rabid Shardtooths prowl {area:2249} in southern {area:618}, south of the road from {area:2255}."] = "Hier gehen die Quests aus. Tollwütige Splitterzähne streifen durch die {area:2249} im südlichen {area:618}, südlich der Straße von {area:2255}.",
	-- ["The quests run out here. Rabid Shardtooths prowl {area:2249} in southern {zone:1452}, south of the road from {area:2255}."] = "Hier gehen die Quests aus. Tollwütige Splitterzähne streifen durch die {area:2249} im südlichen {zone:1452}, südlich der Straße von {area:2255}.",
	-- ["The zeppelin towers"] = "Die Zeppelintürme",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["Through the Timbermaw tunnel to {area:493}. {npc:11939} reads in a house in {area:2361}."] = "Durch den Tunnel der Holzschlundfeste nach {area:493}. {npc:11939} liest in einem Haus in {area:2361}.",
	-- ["Through the Timbermaw tunnel to {zone:1450}. {npc:11939} reads in a house in {area:2361}."] = "Durch den Tunnel der Holzschlundfeste nach {zone:1450}. {npc:11939} liest in einem Haus in {area:2361}.",
	-- ["Top up here to about level 59.7 before the last hand-ins: Umi, Vizzie, Mau'ari, {area:2244}, {npc:9298}, {npc:11556}, {npc:10306} and {npc:9116} take you the rest of the way to 60. The Rabid Shardtooths (59) of {area:2249}, just north of the strange source, give far more experience than the furbolgs by {area:1769}. Or, with a group, run the {area:2057} dungeon or the {area:2279} dungeon instead."] = "Trage dich hier auf etwa Level 59,7, bevor die letzten Überträge: Umi, Vizzie, Mau'ari, {area:2244}, {npc:9298}, {npc:11556}, {npc:10306} und {npc:9116} bringen dich noch bis 60. Die rabenvollen Scherbenschächte (59) von {area:2249}, direkt nordlich der seltsamen Quelle, geben deutlich mehr Erfahrung als die Fuchskolben bei {area:1769}. Oder, in einer Gruppe, mach statdessen das Dungeon {area:2057} oder {area:2279}.",
	-- ["Top up here to level 59.9 before the hand-ins at {zone:1452}: they take you to level 60. The Rabid Shardtooths (59) of {area:2249}, just north of the strange source, give far more experience than the furbolgs by {area:1769}. Or, with a group, run the {area:2057} dungeon or the {area:2279} dungeon instead."] = "Hol hier Stufe 59,9 auf, bevor du die Quests in {zone:1452} abgibst: Sie bringen dich auf Stufe 60. Die Rabid Shardtooths (59) von {area:2249}, direkt nördlich der seltsamen Quelle, geben weit mehr Erfahrung als die Furbolgs bei {area:1769}. Oder lauf stattdessen mit einer Gruppe den Dungeon {area:2057} oder den Dungeon {area:2279}.",
	-- ["Trey Lightforge's remains lie at the edge of the {area:1763} camp, west of the road: they go back to {npc:11019} at the end of this guide."] = "Trey Lightforge's Trümmer liegen am Rand des Camps {area:1763}, westlich der Straße: sie gehören am Ende dieses Guides zurück an {npc:11019}.",
	-- ["Zeppelin to {zone:1454}"] = "Zeppelin nach {zone:1454}",
	-- ["grind on {npc:7446}"] = "grinde {npc:7446}",
	-- ["grind on {npc:7446} at {area:2249}, {area:618}"] = "Töte {npc:7446} in der {area:2249}, {area:618}",
	-- ["grind on {npc:7446} at {area:2249}, {zone:1452}"] = "Töte {npc:7446} in der {area:2249}, {zone:1452}",
	-- ["only if still carried: the {zone:1423} guide hands it in on its way through"] = "nur, falls du sie noch hast: Der Guide für {zone:1423} gibt sie auf dem Weg ab",
	-- ["sixty {item:14047}"] = "sechzig {item:14047}",
	-- ["{npc:10306}'s next {quest:4741} would bring you back here from {area:618}. Skip it."] = "{npc:10306}s nächste Quest {quest:4741} würde dich aus {area:618} hierher zurückbringen. Überspringe sie.",
	-- ["{npc:10306}'s next {quest:4741} would bring you back here from {zone:1452}. Skip it."] = "{npc:10306}s nächste Quest {quest:4741} würde dich aus {zone:1452} hierher zurückbringen. Überspringe sie.",
	-- ["{npc:10978} is in {area:2255}, to the north."] = "{npc:10978} ist in {area:2255}, im Norden.",
	-- ["{npc:11016}, below ground"] = "{npc:11016}, unterirdisch",
	-- ["{npc:11556} takes the beads only once {quest:8464} is handed in: any Winterfall furbolg can carry them, and the camps just south of {npc:11556} are the closest."] = "{npc:11556} nimmt die Perlen erst an, wenn {quest:8464} abgegeben ist: Jeder Furbolg der Winterfelle kann sie tragen, und die Lager gleich südlich von {npc:11556} sind am nächsten.",
	-- ["{npc:11801}'s Shards of the Felvine needs {area:2577}. Skip it."] = "{npc:11801}s Die Splitter der Teufelsranke braucht {area:2577}. Überspringe sie.",
	-- ["{npc:11939} walks around {area:2361}: look inside the circle on the map"] = "{npc:11939} läuft um {area:2361} umher: Schau in den Kreis auf der Karte",
	-- ["{npc:9116}'s Aquementas leads on to {zone:1446} and Un'Goro: leave it."] = "{npc:9116}'s Aquementas führt weiter zu {zone:1446} und Un'Goro: lass sie.",
	-- ["{npc:9116}'s Silver Heart needs an {item:11173} from northern {area:361} and a ride back here. Skip it."] = "{npc:9116}s Quest Silberherz braucht ein {item:11173} aus dem nördlichen {area:361} und einen Ritt zurück hierher. Überspringe sie.",
	-- ["{npc:9116}'s Silver Heart needs an {item:11173} from northern {zone:1448} and a ride back here. Skip it."] = "{npc:9116}s Quest Silberherz braucht ein {item:11173} aus dem nördlichen {zone:1448} und einen Ritt zurück hierher. Überspringe sie.",
	-- ["{npc:9116}, inside"] = "{npc:9116}, drinnen",
	-- ["{npc:9298} next sends you after {npc:10738}, an elite in his cave. Skip it."] = "{npc:9298} schickt dich als Nächstes zu {npc:10738}, einem Elite in seiner Höhle. Überspringe es.",
	-- ["{npc:9529} stands on the west side of the Sanctuary, the way out to {area:1763}. With {quest:4102} done, her {quest:5887} asks for six Corrupted Soul Shards: the Shadow Council cultists in {area:1763} and {area:1770} drop them about one kill in three, and you fight dozens of them for {npc:10922}."] = "{npc:9529} steht auf der Westseite des Refugiums, am Weg hinaus nach {area:1763}. Wenn {quest:4102} erledigt ist, verlangt ihre Quest {quest:5887} sechs Verderbte Seelensplitter: Die Kultisten des Schattenrats in {area:1763} und der {area:1770} lassen sie etwa bei jedem dritten Kill fallen, und für {npc:10922} kämpfst du gegen Dutzende von ihnen.",
	-- ["{npc:9861}, {npc:9860} and {npc:9517} wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go."] = "{npc:9861}, {npc:9860} und {npc:9517} warten hinten in der {area:1770}, der Höhle im Norden von {area:1763}. Räum den Tunnel auf dem Weg frei.",
	-- ["{npc:9861}, {npc:9860} and {npc:9517} wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go.\nCareful: The three bosses fight as a group. Kill the nearby mobs first so you don't pull extra enemies."] = "{npc:9861}, {npc:9860} und {npc:9517} warten im hinteren Teil von {area:1770}, der Höhle im Norden von {area:1763}. Räume den Tunnel auf dem Weg.\nVorsicht: Die drei Bosse kämpfen als Gruppe. Töte zuerst die Mobs in der Nähe, damit du keine zusätzlichen Gegner ziehst.",
	-- ["{quest:4084}'s {item:11172} and {item:11173} come from {area:1767} on this guide's ride north; {npc:9116} takes them at the end of the guide, back here."] = "{quest:4084}'s {item:11172} und {item:11173} kommen von {area:1767} auf deiner nordwärts fahrenden Guide-Stopp; {npc:9116} nimmt sie am Ende des Guides hier zurück.",
	-- ["{zone:1454} flight master"] = "Flugmeister: {zone:1454}",
}
