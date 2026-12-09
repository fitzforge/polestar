-- German (deDE): the guide forever/reputation/thunder-bluff (forever/reputation/thunder-bluff.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Thunder Bluff Reputation"] = "Ruf: Thunder Bluff",
	-- {zone:1412} Mulgore · {zone:1452} Winterspring · {item:11040} Morrowgrain · {item:14047} Runecloth
	["{zone:1412} quests while you level, {zone:1452} quests and {item:11040} from 55, then {item:14047} to Exalted."] = "Quests in {zone:1412} beim Leveln, Quests in {zone:1452} und {item:11040} ab 55, dann {item:14047} bis Ehrfürchtig.",
	-- {faction:81} Thunder Bluff
	["Exalted with {faction:81}"] = "Ehrfürchtig bei {faction:81}",

	-- Step 1: Thunder Bluff: how it works
	-- {faction:81} Thunder Bluff
	["{faction:81}: how it works"] = "{faction:81}: So funktioniert es",
	-- {faction:81} Thunder Bluff · {item:11040} Morrowgrain · {npc:14728} Rumstag Proudstrider · {quest:7825} Additional Runecloth · {item:14047} Runecloth · {zone:1454} Orgrimmar · {zone:1458} Undercity · {zone:1412} Mulgore · {area:378} Camp Taurajo · {zone:1441} Thousand Needles
	["{faction:81} reputation comes from quests, {item:11040} and cloth. {npc:14728}, the cloth quartermaster, stands on the central rise among the leatherworkers' and tailors' tents. He takes four one-time donations of 60 cloth (150 each) and then {quest:7825}, 20 {item:14047} for 50, as often as you like. Every point you earn with {faction:81} also gives a quarter as much to {zone:1454}, the {zone:1458} and the Darkspear Trolls. While you level, do {faction:81}'s quests within 5 levels of them: {zone:1412} at 1 to 12, {area:378} and the Crossroads at 13 to 22, {zone:1441} at 25 to 30. The Legacy perk Diplomat adds up to 10%. Rewards: at Honored Thunder Bluff's merchants sell to you for 10% less (the Classic rule), the kodo vendor included; at Exalted other races can buy the kodos: 20 gold for a level 40 kodo, 200 gold for a great kodo at level 60, once you have mount training. {faction:81} has no tabard or other reward."] = "Der Ruf bei {faction:81} kommt aus Quests, {item:11040} und Stoff. {npc:14728}, der Stoff-Rüstmeister, steht auf der zentralen Anhöhe zwischen den Zelten der Lederer und Schneider. Er nimmt vier einmalige Spenden von je 60 Stoff (je 150) und danach {quest:7825}, 20 {item:14047} für 50, so oft du willst. Jeder Punkt, den du bei {faction:81} verdienst, gibt außerdem ein Viertel davon an {zone:1454}, die {zone:1458} und die Darkspear-Trolle. Mach beim Leveln die Quests von {faction:81}, die höchstens 5 Stufen unter dir liegen: {zone:1412} auf Stufe 1 bis 12, {area:378} und die Crossroads auf 13 bis 22, {zone:1441} auf 25 bis 30. Der Vermächtnis-Vorteil „Diplomat“ bringt bis zu 10% extra. Belohnungen: Bei Wohlwollend verkaufen dir die Händler von Donnerfels 10% günstiger (die Classic-Regel), den Kodo-Händler eingeschlossen; bei Ehrfürchtig können andere Völker die Kodos kaufen: 20 Gold für einen Kodo der Stufe 40, 200 Gold für einen Großen Kodo auf Stufe 60, sobald du die Reitausbildung hast. {faction:81} hat keinen Wappenrock und keine andere Belohnung.",
	["his donations are handed in from his window and never enter the log"] = "seine Spenden werden über sein Fenster abgegeben und landen nie im Questlog",

	-- Step 2: Camp Narache (optional hub)
	-- {area:221} Camp Narache
	["{area:221} (optional hub)"] = "{area:221} (optionaler Hub)",
	-- {area:221} Camp Narache · {zone:1412} Mulgore · {faction:81} Thunder Bluff · {npc:2980} Grull Hawkwind · {npc:2981} Chief Hawkwind · {npc:3209} Brave Windfeather
	["Forever pays these old quests in full at any level. {area:221}, at the south end of {zone:1412}: about 1,100 {faction:81} reputation in 25 minutes. Starting-zone quests give the other cities no share. {npc:2980} and {npc:2981} stand in the camp, {npc:3209} at its edge."] = "Forever zahlt diese alten Quests auf jeder Stufe in voller Höhe aus. {area:221}, am Südende von {zone:1412}: etwa 1.100 Ruf bei {faction:81} in 25 Minuten. Quests in Startgebieten geben den anderen Städten keinen Anteil. {npc:2980} und {npc:2981} stehen im Lager, {npc:3209} an dessen Rand.",

	-- Step 3: Greatmother Hawkwind and the plains
	-- {npc:2991} Greatmother Hawkwind
	["{npc:2991} and the plains"] = "{npc:2991} und die Ebenen",
	-- {npc:2991} Greatmother Hawkwind
	["{npc:2991}'s tent is south-east of the camp; the water pitcher stands at the well beside it. Plainstriders graze all around."] = "Das Zelt von {npc:2991} liegt südöstlich des Lagers; der Wasserkrug steht am Brunnen daneben. Plainstriders grasen überall rundherum.",

	-- Step 4: Camp Narache: hand in
	-- {area:221} Camp Narache
	["{area:221}: hand in"] = "{area:221}: abgeben",

	-- Step 5: Seer Graytongue and the cougars
	-- {npc:2982} Seer Graytongue
	["{npc:2982} and the cougars"] = "{npc:2982} und die Pumas",
	-- {npc:2982} Seer Graytongue
	-- plural, as words: Mountain Cougars = {npc:2961} Mountain Cougar
	["{npc:2982} sits on the hill south of the camp; the Mountain Cougars live in those hills."] = "{npc:2982} sitzt auf dem Hügel südlich des Lagers; die Mountain Cougars leben in diesen Hügeln.",

	-- Step 6: Camp Narache: the Battleboars
	-- {area:221} Camp Narache
	-- plural, as words: Battleboars = {npc:2966} Battleboar
	["{area:221}: the Battleboars"] = "{area:221}: die Battleboars",

	-- Step 7: Brambleblade Ravine
	-- {quest:780} The Battleboars · {npc:8554} Chief Sharptusk Thornmantle · {area:358} Brambleblade Ravine · {item:4851} Dirt-stained Map · {quest:781} Attack on Camp Narache
	["{quest:780} graze east of the camp; the Bristleback quilboar and {npc:8554} hold {area:358} beyond them. A {item:4851} lies in the ravine: reading it starts {quest:781}."] = "{quest:780} grasen östlich des Lagers; die Stachelborstler-Quilboar und {npc:8554} halten {area:358} dahinter. Eine {item:4851} liegt in der Schlucht: Sie zu lesen startet {quest:781}.",

	-- Step 8: Camp Narache: last hand-in
	-- {area:221} Camp Narache
	["{area:221}: last hand-in"] = "{area:221}: letzte Abgabe",
	-- {quest:763} Rites of the Earthmother · {npc:2993} Baine Bloodhoof
	["{quest:763}, +75: to {npc:2993}"] = "{quest:763}, +75: zu {npc:2993}",

	-- Step 10: Bloodhoof Village (optional hub)
	-- {area:222} Bloodhoof Village
	["{area:222} (optional hub)"] = "{area:222} (optionaler Hub)",
	-- {area:222} Bloodhoof Village · {zone:1412} Mulgore · {faction:81} Thunder Bluff · {npc:2993} Baine Bloodhoof · {npc:2947} Harken Windtotem · {npc:2985} Ruul Eagletalon · {npc:3222} Brave Wildrunner · {npc:2988} Morin Cloudstalker
	["Forever pays these old quests in full at any level. {area:222} and eastern {zone:1412}: about 1,000 {faction:81} reputation in 45 minutes. {npc:2993} stands in the middle of the village; {npc:2947}, {npc:2985} and {npc:3222} close by; {npc:2988} waits east of the village by the road."] = "Forever zahlt diese alten Quests auf jeder Stufe in voller Höhe aus. {area:222} und das östliche {zone:1412}: etwa 1.000 Ruf bei {faction:81} in 45 Minuten. {npc:2993} steht in der Mitte des Dorfes; {npc:2947}, {npc:2985} und {npc:3222} ganz in der Nähe; {npc:2988} wartet östlich des Dorfes an der Straße.",

	-- Step 11: Eastern Mulgore
	-- {zone:1412} Mulgore
	["Eastern {zone:1412}"] = "Östliches {zone:1412}",
	-- {quest:99079} Longwalker Malah · {object:2908} Sealed Supply Crate
	["{quest:99079} waits by the eastern border. The {object:2908} of the ravaged caravan lies north-east of the village: open it to start the next quest."] = "{quest:99079} wartet an der Ostgrenze. Die {object:2908} der zerstörten Karawane liegt nordöstlich des Dorfes: Öffne sie, um die nächste Quest zu starten.",
	-- {object:2908} Sealed Supply Crate
	["the {object:2908}"] = "die {object:2908}",

	-- Step 12: Bloodhoof Village: hand in
	-- {area:222} Bloodhoof Village
	["{area:222}: hand in"] = "{area:222}: abgeben",

	-- Step 13: The mine, the centaurs and the plains
	["The mine, the centaurs and the plains"] = "Die Mine, die Zentauren und die Ebenen",
	-- {quest:765} Supervisor Fizsprocket · {item:281031} Mulgore Expansion Plans · {quest:98424} Fizsprocket's Notes · {zone:1412} Mulgore
	["Back to the mine for the workers, supervisors and {quest:765} in the back: his {item:281031} start {quest:98424}, and its other pages lie inside the mine. The Galak centaurs and Herak camp east of the village. Swoops fly all over {zone:1412}; the Windfury harpies roost south-east of the village; the Palemane gnolls camp west of it."] = "Zurück zur Mine für die Arbeiter, Aufseher und {quest:765} hinten: Seine {item:281031} starten {quest:98424}, und ihre anderen Seiten liegen in der Mine. Die Galak-Zentauren und Herak lagern östlich des Dorfes. Swoops fliegen überall über {zone:1412}; die Windfury-Harpyien nisten südöstlich des Dorfes; die Palemane-Gnolle lagern westlich davon.",
	-- {item:281031} Mulgore Expansion Plans · {quest:765} Supervisor Fizsprocket
	["{item:281031}, from {quest:765}"] = "{item:281031}, von {quest:765}",
	-- {item:281035} Shredder Operation Instructions
	["{item:281035}, inside the mine"] = "{item:281035}, in der Mine",

	-- Step 14: Morin Cloudstalker
	-- {quest:98427} Ceasing Operations · {quest:98424} Fizsprocket's Notes
	["{quest:98427}, +150: needs {quest:98424}"] = "{quest:98427}, +150: braucht {quest:98424}",

	-- Step 15: The Venture Co. Mine: the Clearcutter
	-- {area:360} The Venture Co. Mine
	["{area:360}: the Clearcutter"] = "{area:360}: der Clearcutter",
	-- {npc:272173} Venture Co. Clearclutter · {quest:98427} Ceasing Operations
	["The elite shredder {npc:272173} works deep inside the mine, beyond where Fizsprocket stood: its key is for {quest:98427}."] = "Der Elite-Schredder {npc:272173} arbeitet tief in der Mine, hinter der Stelle, an der Fizsprocket stand: Sein Schlüssel ist für {quest:98427}.",

	-- Step 16: Bloodhoof Village: last hand-in
	-- {area:222} Bloodhoof Village
	["{area:222}: last hand-in"] = "{area:222}: letzte Abgabe",
	-- {quest:99082} The High Chieftain · {npc:3057} Cairne Bloodhoof · {faction:81} Thunder Bluff
	["{quest:99082}, +10: to {npc:3057} in {faction:81}"] = "{quest:99082}, +10: zu {npc:3057} in {faction:81}",

	-- Step 18: Gloomrise (optional hub)
	-- {area:17044} Gloomrise
	["{area:17044} (optional hub)"] = "{area:17044} (optionaler Hub)",
	-- {area:17045} Skywatcher Plateau · {faction:81} Thunder Bluff · {zone:1454} Orgrimmar · {npc:259118} Muln Earthfury · {npc:264074} Mazu'kon · {npc:264072} Yorn Grimtotem
	["Forever pays these old quests in full at any level. The Earthen Ring camp on the {area:17045}, north-west of {faction:81}: 300 {faction:81} reputation in 20 minutes, plus 100 each for {zone:1454} and the Darkspear Trolls and 450 Earthen Ring. {npc:259118}, {npc:264074} and {npc:264072} stand in the camp."] = "Forever zahlt diese alten Quests auf jeder Stufe in voller Höhe aus. Das Lager des Irdenen Rings auf dem {area:17045}, nordwestlich von {faction:81}: 300 Ruf bei {faction:81} in 20 Minuten, dazu je 100 für {zone:1454} und die Darkspear-Trolle und 450 für den Irdenen Ring. {npc:259118}, {npc:264074} und {npc:264072} stehen im Lager.",
	-- {npc:259118} Muln Earthfury · {quest:96259} Defending the Dead · {quest:96261} The Broodmother
	["{npc:259118}: {quest:96259}, +100 ({quest:96261} comes once it is handed in)"] = "{npc:259118}: {quest:96259}, +100 ({quest:96261} kommt, sobald sie abgegeben ist)",
	-- {npc:264074} Mazu'kon · {quest:96241} Talkin' bout Toxins, Mon
	["{npc:264074}: {quest:96241} (Darkspear +100)"] = "{npc:264074}: {quest:96241} (+100 bei den Darkspear)",

	-- Step 19: Gloomrise
	-- {area:17044} Gloomrise · {faction:81} Thunder Bluff · {npc:264082} Broodmother Valraxx · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{area:17044} is the tauren burial ground north of {faction:81}. {npc:264082} is at its heart, and her body carries a {item:273658} that starts {quest:96294}."] = "{area:17044} ist die Begräbnisstätte der Tauren nördlich von {faction:81}. {npc:264082} ist in ihrer Mitte, und ihr Körper trägt {item:273658}, das {quest:96294} startet.",
	-- {item:273181} Crystalline Silk
	-- plural, as words: Gloomrise Spinners = {npc:264081} Gloomrise Spinner
	["{item:273181}, from Gloomrise Spinners"] = "{item:273181}, von Spinnern der Düsteranhöhe",

	-- Step 20: The Skywatcher camp: hand in
	["The Skywatcher camp: hand in"] = "Das Skywatcher-Lager: abgeben",
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother · {quest:96259} Defending the Dead
	["{npc:259118} offers {quest:96261} only once {quest:96259} is handed in."] = "{npc:259118} bietet {quest:96261} erst an, wenn {quest:96259} abgegeben ist.",

	-- Step 21: Broodmother Valraxx
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise
	["{npc:264082}, at the heart of {area:17044}"] = "{npc:264082}, im Herzen von {area:17044}",

	-- Step 23: Rumstag Proudstrider: A Donation of Wool
	-- {npc:14728} Rumstag Proudstrider · {item:14047} Runecloth · {quest:7825} Additional Runecloth
	["From here it is cloth. Wool, Silk and Mageweave must all be handed in before {npc:14728} offers the {item:14047} donation, and {quest:7825} needs the {item:14047} donation. Buy cloth at the Auction House, or farm it: humanoids drop it, Wool from level 15 to 25, Silk 25 to 40, Mageweave 40 to 50, {item:14047} 50 and up. At 60 farm mobs of level 52 or more: lower ones are grey."] = "Ab hier geht es um Stoff. Wollstoff, Seide und Magiestoff müssen alle abgegeben sein, bevor {npc:14728} die Spende von {item:14047} anbietet, und {quest:7825} braucht die Spende von {item:14047}. Kauf Stoff im Auktionshaus oder farme ihn: Humanoide droppen ihn, Wollstoff von Stufe 15 bis 25, Seide 25 bis 40, Magiestoff 40 bis 50, {item:14047} ab 50. Auf Stufe 60 farmst du Mobs ab Stufe 52: niedrigere sind grau.",
	-- {item:2592} Wool Cloth
	["{item:2592}: the Thistlefur furbolgs drop it about one kill in four"] = "{item:2592}: die Thistlefur-Furbolgs lassen ihn bei etwa jedem vierten Kill fallen",

	-- Step 24: A Donation of Silk
	-- {area:287} Hillsbrad
	["Silk: the Syndicate in {area:287} and Alterac drop it about one kill in three, or buy it."] = "Seide: die Syndicate in {area:287} und Alterac lassen sie bei etwa jedem dritten Kill fallen, oder kauf sie.",
	-- {item:4306} Silk Cloth
	["{item:4306}: the Syndicate"] = "{item:4306}: die Syndicate",

	-- Step 25: A Donation of Mageweave
	-- {zone:1448} Felwood · {zone:1446} Tanaris
	["Mageweave: the Jadefire satyrs in southern {zone:1448} and the Dunemaul ogres in {zone:1446} drop it about one kill in three, or buy it."] = "Magiestoff: die Jadefire-Satyrn im Süden von {zone:1448} und die Dunemaul-Oger in {zone:1446} lassen ihn bei etwa jedem dritten Kill fallen, oder kauf ihn.",
	-- {item:4338} Mageweave Cloth
	["{item:4338}: the Jadefire satyrs"] = "{item:4338}: die Jadefire-Satyrn",

	-- Step 26: A Donation of Runecloth
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand · {zone:1423} Eastern Plaguelands · {area:2577} Dire Maul · {zone:1444} Feralas · {zone:1451} Silithus
	["{item:14047}: the Scarlet at {area:2266} in the {zone:1423}, the Gordok ogres outside {area:2577} in {zone:1444} and the Twilight camps of {zone:1451} drop it about one kill in three. The Auction House is faster if you have gold."] = "{item:14047}: die Scharlachroten bei {area:2266} im {zone:1423}, die Gordok-Oger vor {area:2577} in {zone:1444} und die Lager der Twilight in {zone:1451} lassen ihn bei etwa jedem dritten Kill fallen. Das Auktionshaus geht schneller, wenn du Gold hast.",
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand
	["{item:14047}: the Scarlet outside {area:2266}"] = "{item:14047}: die Scharlachroten vor {area:2266}",

	-- Step 27: Everlook: Storm Shadowhoof
	-- {npc:10303} Storm Shadowhoof · {faction:81} Thunder Bluff · {npc:10806} Ursius · {area:2255} Everlook
	["{npc:10303}'s four quests are level 56 to 60, so they pay in full: 400 {faction:81} reputation. {npc:10806}, an elite bear, walks a loop over the four hills north of {area:2255}: wait on a hilltop for him."] = "Die vier Quests von {npc:10303} sind Stufe 56 bis 60, zahlen also voll: 400 Ruf bei {faction:81}. {npc:10806}, ein Elite-Bär, läuft eine Runde über die vier Hügel nördlich von {area:2255}: Warte auf einem Hügelgipfel auf ihn.",
	-- {npc:10806} Ursius
	["{npc:10806}, elite"] = "{npc:10806}, Elite",

	-- Step 28: Brumeran and Shy-Rotam
	-- {npc:10807} Brumeran · {quest:5056} Shy-Rotam
	["{npc:10807} and {quest:5056}"] = "{npc:10807} und {quest:5056}",
	-- {npc:10807} Brumeran · {area:2255} Everlook · {quest:5056} Shy-Rotam · {item:12733} Sacred Frostsaber Meat · {object:103819} Stone of Shy-Rotam (no name in this language: may be words) · {npc:10306} Trull Failbane · {zone:1454} Orgrimmar · {item:12558} Blue-feathered Necklace · {quest:4882} Guarding Secrets · {faction:81} Thunder Bluff
	["{npc:10807}, an elite chimera, spawns south of {area:2255}. For {quest:5056}, kill frostsabers north of {area:2255} until one drops {item:12733} (about one in ten), then use the meat at the {object:103819}, far to the north, and kill the great cat that comes. If you have done {npc:10306}'s Wild Guardians quests (the {zone:1454} guide), the Crazed, Moontouched and Berserk owlbeasts around {area:2255} sometimes drop a {item:12558}: it starts {quest:4882}, 50 {zone:1454} and then 100 {faction:81} reputation in full."] = "{npc:10807}, eine Elite-Chimäre, spawnt südlich von {area:2255}. Für {quest:5056} töte Frostsäbler nördlich von {area:2255}, bis einer {item:12733} droppt (etwa bei einem von zehn), dann benutze das Fleisch am {object:103819}, weit im Norden, und töte die große Katze, die kommt. Falls du die Wild-Guardians-Quests von {npc:10306} gemacht hast (der Guide für {zone:1454}), droppen die Crazed, Moontouched und Berserk Owlbeasts rund um {area:2255} manchmal ein {item:12558}: Es startet {quest:4882}, 50 bei {zone:1454} und dann 100 Ruf bei {faction:81} in voller Höhe.",
	-- {npc:10807} Brumeran
	["{npc:10807}, elite"] = "{npc:10807}, Elite",
	-- {item:12733} Sacred Frostsaber Meat
	["{item:12733}, from the frostsabers"] = "{item:12733}, von den Frostsäblern",
	-- {object:103819} Stone of Shy-Rotam (no name in this language: may be words) · {quest:5056} Shy-Rotam
	["At the {object:103819}: summons {quest:5056}"] = "Am {object:103819}: ruft {quest:5056} herbei",

	-- Step 29: Bloodvenom Post: Trull Failbane
	-- {npc:10306} Trull Failbane · {area:1997} Bloodvenom Post · {zone:1452} Winterspring
	["{npc:10306} stands at {area:1997}, through the Timbermaw tunnel south of {zone:1452}."] = "{npc:10306} steht bei {area:1997}, durch den Timbermaw-Tunnel südlich von {zone:1452}.",
	-- {quest:4882} Guarding Secrets · {npc:5770} Nara Wildmane · {faction:81} Thunder Bluff
	["{quest:4882}, +100: to {npc:5770} in {faction:81}"] = "{quest:4882}, +100: zu {npc:5770} in {faction:81}",

	-- Step 31: Thunder Bluff: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {npc:5769} Arch Druid Hamuul Runetotem
	["{npc:5770} stands on {area:1639}, beside {npc:5769}."] = "{npc:5770} steht auf {area:1639}, neben {npc:5769}.",

	-- Step 32: Morrowgrain (optional)
	-- {item:11040} Morrowgrain
	["{item:11040} (optional)"] = "{item:11040} (optional)",
	-- {quest:3804} Morrowgrain to Thunder Bluff · {item:11040} Morrowgrain · {item:11020} Evergreen Pouch · {quest:3761} Un'Goro Soil · {npc:6746} Innkeeper Pala · {npc:5769} Arch Druid Hamuul Runetotem · {area:1639} Elder Rise
	["{quest:3804} takes 10 {item:11040} for 50, as often as you like, and pays in full at 60, but it is slow: the {item:11020} grows one casing every 10 minutes and a casing holds about one {item:11040} on average, so each hand-in takes about 90 minutes of waiting, 18 {quest:3761} and 9 seed packets (90 silver). It runs beside whatever else you do: a little over 30 reputation an hour. The chain before it is level 50. {npc:6746} sends you to {npc:5769} on {area:1639}; he wants 20 {quest:3761}."] = "{quest:3804} nimmt 10 {item:11040} für 50, so oft du willst, und zahlt auf Stufe 60 voll, ist aber langsam: Der {item:11020} lässt alle 10 Minuten eine Hülle wachsen, und eine Hülle enthält im Schnitt etwa ein {item:11040}, also dauert jede Abgabe etwa 90 Minuten Wartezeit, 18 {quest:3761} und 9 Samentütchen (90 Silber). Es läuft neben allem anderen, was du tust: etwas über 30 Ruf pro Stunde. Die Questreihe davor ist Stufe 50. {npc:6746} schickt dich zu {npc:5769} auf {area:1639}; er will 20 {quest:3761}.",

	-- Step 33: Un'Goro Crater: Un'Goro Soil
	-- {quest:3761} Un'Goro Soil · {item:11040} Morrowgrain
	["Nearly every beast, plant and silithid in the crater drops {quest:3761}, about one kill in three (the Bloodpetals and the Gorishi wasps about one in two), and the dirt mounds give it too. Take far more than 20: every casing uses 2, about 18 for each {item:11040} hand-in."] = "Fast jedes Tier, jede Pflanze und jeder Silithide im Krater droppt {quest:3761}, bei etwa jedem dritten Kill (die Bloodpetals und die Gorishi-Wespen bei etwa jedem zweiten), und die Erdhügel geben es auch. Nimm weit mehr als 20: Jede Hülle verbraucht 2, etwa 18 für jede Abgabe von {item:11040}.",

	-- Step 34: Thunder Bluff: Morrowgrain Research
	-- {npc:9076} Ghede · {item:11020} Evergreen Pouch · {item:11024} Evergreen Herb Casing · {quest:3761} Un'Goro Soil · {item:11040} Morrowgrain
	["{npc:9076} takes the soil. The {item:11020} grows an {item:11024} from a seed packet and 2 {quest:3761} once every 10 minutes, and about one casing in three holds 1 to 5 {item:11040}, the rest common herbs."] = "{npc:9076} nimmt die Erde. {item:11020} lässt alle 10 Minuten aus einem Samenpäckchen und 2 {quest:3761} ein {item:11024} wachsen; etwa jede dritte Hülle enthält 1 bis 5 {item:11040}, der Rest gewöhnliche Kräuter.",
	-- {item:11020} Evergreen Pouch
	["{item:11020}, 1 gold"] = "{item:11020}, 1 Gold",
	-- {item:11022} Packet of Tharlendris Seeds
	["{item:11022}, 10 silver each"] = "{item:11022}, je 10 Silber",

	-- Step 35: Morrowgrain as you go
	-- {item:11040} Morrowgrain
	["{item:11040} as you go"] = "{item:11040} nebenbei",
	-- {item:11040} Morrowgrain · {npc:9087} Bashana Runetotem
	["{item:11040}: use the pouch every 10 minutes and open the casings; {npc:9087} takes it"] = "{item:11040}: Benutze den Beutel alle 10 Minuten und öffne die Hüllen; {npc:9087} nimmt es",

	-- Step 36: Bashana Runetotem: Morrowgrain Research
	-- {npc:9087} Bashana Runetotem · {area:1639} Elder Rise · {item:11040} Morrowgrain
	["{npc:9087} stands on {area:1639}. If your 10 {item:11040} are not ready yet, skip this step and go on with the cloth: the cloth steps below list the {item:11040} hand-in too."] = "{npc:9087} steht auf {area:1639}. Wenn deine 10 {item:11040} noch nicht fertig sind, überspringe diesen Schritt und mach mit dem Stoff weiter: Die Stoff-Schritte unten führen die Abgabe von {item:11040} ebenfalls auf.",

	-- Step 37: Additional Runecloth to Honored
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Honored"] = "{quest:7825} bis Wohlwollend",
	-- {quest:7825} Additional Runecloth · {item:14047} Runecloth
	["{quest:7825}: 20 {item:14047} for 50 reputation, as often as you like. Friendly to Honored is 6,000: 120 hand-ins, 2,400 {item:14047}, less what the quests gave you (a tauren starts at Friendly 1,000: 100 hand-ins; an Undead at Neutral 500 first needs 50 more to reach Friendly). Hand in every 20 you carry, one after another."] = "{quest:7825}: 20 {item:14047} für 50 Ruf, so oft du willst. Von Freundlich bis Wohlwollend sind es 6.000: 120 Abgaben, 2.400 {item:14047}, abzüglich dessen, was dir die Quests gegeben haben (ein Tauren startet bei Freundlich 1.000: 100 Abgaben; ein Untoter bei Neutral 500 braucht zuerst 50 weitere bis Freundlich). Gib alle 20, die du trägst, ab, eine Abgabe nach der anderen.",
	-- {item:11040} Morrowgrain · {npc:9087} Bashana Runetotem
	["{item:11040}, if you grow it: {npc:9087} takes it"] = "{item:11040}, falls du es anbaust: {npc:9087} nimmt es",

	-- Step 38: Additional Runecloth to Revered
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Revered"] = "{quest:7825} bis Respektvoll",
	-- {item:14047} Runecloth · {item:11040} Morrowgrain · {area:1584} Blackrock Depths · {area:340} Kargath · {npc:9017} Lord Incendius
	["Honored to Revered is 12,000: 240 hand-ins, 4,800 {item:14047}, fewer if you also hand in {item:11040}. {area:1584} pays too: Disharmony of Flame and Disharmony of Fire from Thunderheart at {area:340} ({npc:9017}, 150 in full)."] = "Von Wohlwollend bis Respektvoll sind es 12.000: 240 Abgaben, 4.800 {item:14047}, weniger, wenn du auch {item:11040} abgibst. Die {area:1584} zahlt ebenfalls: Disharmony of Flame und Disharmony of Fire von Thunderheart bei {area:340} ({npc:9017}, 150 in voller Höhe).",
	-- {item:11040} Morrowgrain
	["{item:11040}, if you grow it"] = "{item:11040}, falls du es anbaust",

	-- Step 39: Additional Runecloth to Exalted
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Exalted"] = "{quest:7825} bis Ehrfürchtig",
	-- {item:14047} Runecloth · {npc:3685} Harb Clawhoof · {area:222} Bloodhoof Village
	["Revered to Exalted is 21,000: 420 hand-ins, 8,400 {item:14047}. For The Horde! (Rend's head) and The Lord of Blackrock (Nefarian's head) pay 200 to every Horde city. At Exalted, {npc:3685} in {area:222} sells the kodos to every Horde race: 20 gold for a level 40 kodo, 200 gold for a great kodo at level 60 (Forever's prices); in Classic other races needed Exalted to buy them."] = "Von Respektvoll bis Ehrfürchtig sind es 21.000: 420 Abgaben, 8.400 {item:14047}. For The Horde! (Rends Kopf) und The Lord of Blackrock (Nefarians Kopf) geben 200 für jede Horde-Stadt. Bei Ehrfürchtig verkauft {npc:3685} in {area:222} die Kodos an jedes Horde-Volk: 20 Gold für einen Kodo der Stufe 40, 200 Gold für einen Großen Kodo auf Stufe 60 (Forevers Preise); in Classic brauchten andere Völker Ehrfürchtig, um sie zu kaufen.",
	-- {npc:3685} Harb Clawhoof
	["{npc:3685}: the kodos"] = "{npc:3685}: die Kodos",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Dark Adepts and Shadowmages (level 58-60) drop it here; every Scourge kill here also counts toward the {object:92525} (see that guide). The Auction House works too."] = "Dunkle Adepten und Schattenmagier (Stufe 58-60) lassen ihn hier fallen; jeder getötete Gegner der Geißel hier zählt auch für {object:92525} (siehe den Guide dazu). Das Auktionshaus geht auch.",
	-- ["Dunemaul ogres (level 45-48) drop it here. The Auction House works too."] = "Oger der Dünenbrecher (Stufe 45-48) lassen ihn hier fallen. Das Auktionshaus geht auch.",
	-- ["Keep handing in {quest:7825} until {faction:81} is Exalted. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Gib weiter {quest:7825} ab, bis du bei {faction:81} ehrfürchtig bist. {item:14047}: Dunkle Adepten und Schattenmagier (Stufe 58-60) in den {zone:1423} oder das Auktionshaus.",
	-- ["Keep handing in {quest:7825}, 20 {item:14047} at a time. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Gib weiter {quest:7825} ab, jeweils 20 {item:14047}. {item:14047}: Dunkle Adepten und Schattenmagier (Stufe 58-60) in den {zone:1423} oder das Auktionshaus.",
	-- ["Kolkar centaur (level 30-33) drop it here. The Auction House works too."] = "Zentauren der Kolkar (Stufe 30-33) lassen ihn hier fallen. Das Auktionshaus geht auch.",
	-- ["Venture Co. Enforcers at the {area:381} (level 16-17) drop it here. The Auction House works too."] = "Vollstrecker der Venture Co. bei der {area:381} (Stufe 16-17) lassen ihn hier fallen. Das Auktionshaus geht auch.",
	-- ["{area:17044} is the tauren burial ground north of {faction:81}. Use the {item:273015} on the Gnawed Corpses. {npc:264082} waits at the heart of it; her body carries a {item:273658}: read it to start {quest:96294}."] = "{area:17044} ist der Tauren-Friedhof nördlich von {faction:81}. Benutze den {item:273015} an den Gnawed Corpses. {npc:264082} wartet in seinem Herzen; ihr Körper trägt ein {item:273658}: Lies es, um {quest:96294} zu starten.",
	-- ["{npc:14728} takes cloth for {faction:81} in {faction:81}. The first donations of Wool, Silk, Mageweave and {item:14047} (60 cloth each) are done once and give the most reputation per cloth; after them, {quest:7825} repeats until Exalted. Exalted with another race's city lets you buy that race's mounts. Forever's Legacy Diplomat perk increases reputation gains."] = "{npc:14728} nimmt in {faction:81} Stoff für {faction:81} an. Die ersten Spenden von Wollstoff, Seidenstoff, Magiestoff und {item:14047} (je 60 Stoff) gibt es nur einmal, und sie bringen den meisten Ruf pro Stoff; danach wiederholt sich {quest:7825} bis Ehrfürchtig. Bist du bei der Hauptstadt eines anderen Volkes ehrfürchtig, kannst du dessen Reittiere kaufen. Der Vermächtnis-Vorteil „Diplomat“ von Forever erhöht den Rufgewinn.",
	-- ["{npc:14728}: {item:14047} delivered"] = "{npc:14728}: {item:14047} abgeliefert",
	-- ["{npc:9076} takes the soil. {npc:9087} sells the {item:11020} (1 gold) and Packets of Tharlendris Seeds (10 silver each). With a seed packet and 2 {quest:3761} in your bags, use the pouch: it grows an {item:11024}, once every 10 minutes. Open each casing: about one in three holds 1 to 5 {item:11040}, the rest common herbs. Use the pouch whenever it is ready while you follow the rest of this guide."] = "{npc:9076} nimmt die Erde. {npc:9087} verkauft den {item:11020} (1 Gold) und Packets of Tharlendris Seeds (je 10 Silber). Mit einem Samentütchen und 2 {quest:3761} in deinen Taschen benutze den Beutel: Er lässt alle 10 Minuten eine {item:11024} wachsen. Öffne jede Hülle: Etwa jede dritte enthält 1 bis 5 {item:11040}, der Rest gewöhnliche Kräuter. Benutze den Beutel, sobald er bereit ist, während du dem Rest dieses Guides folgst.",
	-- ["{quest:7825} takes 20 {item:14047} per turn-in and repeats as often as you like. Bring {item:14047} in multiples of 20 and hand them all in at once, one turn-in after another. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "{quest:7825} nimmt 20 {item:14047} pro Abgabe und lässt sich beliebig oft wiederholen. Bring {item:14047} in Vielfachen von 20 mit und gib alles auf einmal ab, eine Abgabe nach der anderen. {item:14047}: Dunkle Adepten und Schattenmagier (Stufe 58-60) in den {zone:1423} oder das Auktionshaus.",
}
