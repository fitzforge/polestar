-- German (deDE): the guide forever/horde/40-50/01b-riverglades (forever/horde/40-50/01b-riverglades.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16743} Rog'mar
	["About 70 quests in Forever's new zone, from the fort of {area:16743}."] = "Etwa 70 Quests im neuen Gebiet von Forever, von der Festung {area:16743} aus.",

	-- Step 1: Fly to Kargath
	-- {area:340} Kargath
	["Fly to {area:340}"] = "Flieg nach {area:340}",
	-- {zone:2548} Riverglades · {area:3} Badlands · {area:75} Stonard · {area:340} Kargath
	["The {zone:2548} lie south of the {area:3}. Fly from {area:75} to {area:340}: the way down into the zone starts there."] = "Die {zone:2548} liegen südlich von {area:3}. Fliege von {area:75} zu {area:340}: der Weg hinfällt in die Zone, beginnt dort.",
	-- {area:75} Stonard
	["{area:75} flight master"] = "Flugmeister in {area:75}",

	-- Step 2: Into the Riverglades
	-- {area:16591} Riverglades
	["Into the {area:16591}"] = "Hinein nach {area:16591}",
	-- {area:16591} Riverglades · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {area:16743} Rog'mar
	["New in Forever: this guide follows what players did in the {area:16591}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nFrom {area:340}, ride south-east across the {area:3} to the zone's southern edge: the pass of {area:16685} leads down into the {area:16591}. {area:16743}, the Horde's fort, stands in the middle of the zone, east along the valley."] = "Neu in Forever: Dieser Guide folgt dem, was Spieler in {area:16591} gemacht haben. Wenn ein Schritt falsch ist, sag es uns auf Polestars Discord oder GitHub und nenne den Schritt.\nReite von {area:340} nach Südosten durch {area:3} zum Südrand des Gebiets: Der Pass von {area:16685} führt hinab nach {area:16591}. {area:16743}, die Festung der Horde, liegt in der Mitte des Gebiets, östlich das Tal entlang.",

	-- Step 3: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Flieg zum {area:484}",
	-- {zone:2548} Riverglades · {zone:1446} Tanaris · {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port · {area:484} Freewind Post · {zone:1441} Thousand Needles · {area:439} Shimmering Flats · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud
	["New in Forever: this guide follows what players did in the {zone:2548}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nThe {zone:2548} lie across the sea from {zone:1446}: a goblin boat sails from {area:977}, north-east of {area:976}, to {area:16727}. Fly to {area:484} in {zone:1441} and head south-east through the {area:439} to {area:976}. (If you already know {area:340} in the {area:3}, the way in through {area:16685} works too.)"] = "Neu in Forever: Dieser Guide folgt dem, was Spieler in {zone:2548} gemacht haben. Wenn ein Schritt falsch ist, sag es uns auf Polestars Discord oder GitHub und nenne den Schritt.\n{zone:2548} liegt jenseits des Meeres von {zone:1446}: Ein Goblinboot fährt von {area:977}, nordöstlich von {area:976}, nach {area:16727}. Flieg nach {area:484} in {zone:1441} und reise nach Südosten durch {area:439} nach {area:976}. (Wenn du {area:340} in {area:3} schon kennst, geht auch der Weg über {area:16685}.)",

	-- Step 4: Gadgetzan
	-- {area:976} Gadgetzan
	["Learn {area:976}'s flight path: it saves the ride next time."] = "Lerne die Flugroute von {area:976}: Das spart beim nächsten Mal den Ritt.",

	-- Step 5: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "Boot nach {area:16727}",
	-- {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port
	["{area:977} is on the coast north-east of {area:976}: wait on the pier for the goblin boat to {area:16727}."] = "{area:977} liegt an der Küste nordöstlich von {area:976}: Warte auf dem Pier auf das Goblinboot nach {area:16727}.",

	-- Step 6: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark
	["New in Forever: if a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{npc:255897} keeps a stall at the west end of the docks. The port's other jobs are for later in this guide: this crate goes to the Horde's fort."] = "Neu in Forever: Wenn ein Schritt falsch ist, sag es uns auf Polestars Discord oder GitHub und nenne den Schritt.\n{npc:255897} hat einen Stand am Westende der Docks. Die übrigen Aufträge des Hafens kommen später in diesem Guide: Diese Kiste geht an die Festung der Horde.",
	-- {quest:95062} Frazzlespark's Crate · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95062}: for {npc:256418} in {area:16743}"] = "{quest:95062}: für {npc:256418} in {area:16743}",

	-- Step 7: Sleebo Fizzlespout's workshop
	-- {npc:263367} Sleebo Fizzlespout
	["{npc:263367}'s workshop"] = "Werkstatt von {npc:263367}",
	-- {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["West up the road from the port: {npc:263367} has his workshop on the hill. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "Vom Hafen die Straße nach Westen hinauf: {npc:263367} hat seine Werkstatt auf dem Hügel. Die Gasschlote sind im Marschland südwestlich davon, bei deiner ersten Jagd für {npc:258031}.",

	-- Step 8: Rog'mar
	-- {area:16743} Rog'mar · {npc:258031} Neza Bloodsnout · {npc:256657} Kreza Darkthorn · {npc:256418} Krom'rosh · {npc:255993} Grakna · {npc:256675} Innkeeper Toka · {npc:263190} Tan'jani
	["West to {area:16743}, the Horde's fort in the middle of the zone. {npc:258031} stands on its east side, {npc:256657} and {npc:256418} in the middle with {npc:255993}, the wind rider master; {npc:256675} and {npc:263190} on the west side."] = "Nach Westen nach {area:16743}, der Festung der Horde in der Mitte des Gebiets. {npc:258031} steht auf der Ostseite, {npc:256657} und {npc:256418} in der Mitte bei {npc:255993}, der Windreitermeisterin; {npc:256675} und {npc:263190} auf der Westseite.",
	-- {npc:256418} Krom'rosh · {object:3202} Grom'gol (no name in this language: may be words)
	["{npc:256418}: Aggro'gosh's report from {object:3202}, if you carry it"] = "{npc:256418}: Aggro'goshs Bericht aus {object:3202}, falls du ihn dabeihast",
	-- {npc:255993} Grakna
	["{npc:255993}, in the middle of the fort"] = "{npc:255993}, in der Mitte der Festung",

	-- Step 9: Krom'rosh
	-- {npc:256418} Krom'rosh
	["Frazzlespark's crate from the port goes to {npc:256418}, in the middle of the fort."] = "Frazzlesparks Kiste vom Hafen geht an {npc:256418} in der Mitte der Festung.",

	-- Step 10: Sleebo Fizzlespout's workshop
	-- {area:16727} Powderfuse Port · {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["East of Rog'mar, on the hill above the road to {area:16727}: {npc:263367} has his workshop there. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "Östlich von Rog'mar, auf dem Hügel über der Straße nach {area:16727}: Dort hat {npc:263367} seine Werkstatt. Die Gasschlote sind im Marschland südwestlich davon, bei deiner ersten Jagd für {npc:258031}.",

	-- Step 11: The plains and the marsh
	["The plains and the marsh"] = "Die Ebenen und das Marschland",
	-- {area:16729} Terral's Watch · {quest:96103} A Feast for Buzzards
	-- plural, as words: Low Plains Buzzards = {npc:263343} Low Plains Buzzard
	["South-east of Rog'mar the plains run down to {area:16729}. The Low Plains Buzzards circle everywhere; a picked carcass lies in the grass (its skull starts {quest:96103}), and the marsh vents are just past it."] = "Südöstlich von Rog'mar fallen die Ebenen bis zu {area:16729} ab. Überall kreisen Tiefebenenbussarde; im Gras liegt ein abgenagter Kadaver (sein Schädel startet {quest:96103}), und die Schlote im Marschland liegen gleich dahinter.",

	-- Step 12: Sleebo Fizzlespout
	-- {npc:263367} Sleebo Fizzlespout
	["North-east to the workshop. {npc:263367}'s stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten."] = "Nach Nordosten zur Werkstatt. Der Belastungstest von {npc:263367} ist ein Kampf gegen seinen G45-B4G neben der Werkstatt: Gib die Quest ab, sobald er besiegt ist.",
	["the stress test: beat G45-B4G beside the workshop"] = "der Belastungstest: Besiege G45-B4G neben der Werkstatt",

	-- Step 13: Neza Bloodsnout
	-- {area:16743} Rog'mar
	["West back to {area:16743}'s east side."] = "Nach Westen zurück zur Ostseite von {area:16743}.",

	-- Step 14: The vipers and the tallstriders
	["The vipers and the tallstriders"] = "Die Vipern und die Weitschreiter",
	-- {npc:257079} Cavalry Scout Alturin · {area:16729} Terral's Watch · {area:16725} Wheeler's Grange
	-- plural, as words: Glade Vipers = {npc:263307} Glade Viper · Roving Tallstriders = {npc:263348} Roving Tallstrider
	["The Glade Vipers hide in the long grass south-east of town; the Roving Tallstriders graze beside them. {npc:257079}, an Alliance elite (level 45), rides the road from {area:16729} to {area:16725} along the grass's south-west edge: keep clear of him."] = "Die Lichtungsvipern verstecken sich im hohen Gras südöstlich der Stadt; die Umherstreifenden Weitschreiter grasen daneben. {npc:257079}, ein Elite der Allianz (Stufe 45), reitet die Straße von {area:16729} nach {area:16725} entlang des Südwestrands der Wiese: Halte dich von ihm fern.",

	-- Step 16: King of the Wild Plains
	-- {npc:263315} Ombassa · {area:16743} Rog'mar
	["{npc:263315}, an elite lion (level 41), prowls the plains south of {area:16743}, where the lions are: grouping up is advised."] = "{npc:263315}, ein Elite-Löwe (Stufe 41), streift durch die Ebenen südlich von {area:16743}, wo die Löwen sind: Eine Gruppe wird empfohlen.",

	-- Step 17: The lions
	["The lions"] = "Die Löwen",
	-- {area:16743} Rog'mar · {npc:263315} Ombassa · {npc:263380} Ghostmaw · {npc:257079} Cavalry Scout Alturin
	["The Wildplains lions roam the plains south-east of {area:16743}. Stay along this eastern loop away from {npc:263315} (41, elite) around 59.6,53.2, {npc:263380} along the river, and {npc:257079} to the north-west."] = "",

	-- Step 20: Neza Bloodsnout's elites
	-- {npc:258031} Neza Bloodsnout
	["{npc:258031}'s elites"] = "Die Elites von {npc:258031}",

	-- Step 21: Snargl's Snout
	-- {npc:255906} Snargl · {area:16737} Bristle Hills
	["{npc:255906} is an elite gnoll (level 40) who roams the south-western camps of the {area:16737}: grouping up is advised."] = "{npc:255906} ist ein Elite-Gnoll (Stufe 40), der durch die südwestlichen Lager von {area:16737} streift: Eine Gruppe wird empfohlen.",

	-- Step 23: Turner's Logging Camp
	-- {npc:263380} Ghostmaw
	-- plural, as words: Wood Bundles = {item:271629} Wood Bundle · Peasant Woodpiles = {object:645516} Peasant Woodpile · Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["South-west across the river to the Alliance lumber camp. The lumberjacks carry the axes. Loot Wood Bundles from the Peasant Woodpiles around the camp and use them to fletch Makeshift Stickin' Spears. {npc:263380}, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass."] = "Nach Südwesten über den Fluss zum Holzfällerlager der Allianz. Die Holzfäller tragen die Äxte. Plündere Holzbündel aus den Holzstapeln der Bauern rund um das Lager und fertige daraus Behelfsmäßige Stechspeere. {npc:263380}, ein Elite (Stufe 42), streift am Fluss beim Lager umher: Wenn er in deine Richtung kommt, zieh dich zurück und lass ihn vorbei.",
	-- {item:271629} Wood Bundle
	-- plural, as words: Peasant Woodpiles = {object:645516} Peasant Woodpile
	["{item:271629}, from the Peasant Woodpiles"] = "{item:271629}, aus den Holzstapeln der Bauern",
	-- {item:271629} Wood Bundle
	-- plural, as words: Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["{item:271629}: fletch it into Makeshift Stickin' Spears"] = "{item:271629}: fertige daraus Behelfsmäßige Stechspeere",

	-- Step 24: The Bristle Hills
	-- {area:16737} Bristle Hills
	["The {area:16737}"] = "{area:16737}",
	-- {area:16737} Bristle Hills · {npc:255906} Snargl
	["West into the {area:16737}: the Redridge gnolls camp along the slopes and carry the stolen ore. Work south-west through their camps.\nCareful: {npc:255906}, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him."] = "Nach Westen in {area:16737}: Die Gnolle des Rotkammgebirges lagern an den Hängen und tragen das gestohlene Erz. Arbeite dich nach Südwesten durch ihre Lager.\nVorsicht: {npc:255906}, ein Elite-Gnoll (Stufe 40), streift durch die südwestlichen Lager: Zieh die Gnolle von ihm weg.",

	-- Step 26: Meadowsbrook
	-- {area:16735} Meadowsbrook · {area:16744} Southern Watch · {npc:263380} Ghostmaw
	["East to {area:16735}, the Alliance farm by the river: the farmhands work the fields and the feed satchels lie by the barns. {area:16744}, the Alliance outpost on the road, has guards: pass south of it.\nCareful: {npc:263380}, an elite (level 42), hunts along the river by the farm: keep an eye on the riverbank."] = "Nach Osten nach {area:16735}, dem Allianzhof am Fluss: Die Feldarbeiter arbeiten auf den Feldern und die Futtersäcke liegen bei den Scheunen. {area:16744}, der Allianzaußenposten an der Straße, hat Wachen: Geh südlich daran vorbei.\nVorsicht: {npc:263380}, ein Elite (Stufe 42), jagt am Fluss beim Hof: Behalte das Flussufer im Auge.",

	-- Step 27: Rog'mar
	-- {area:16743} Rog'mar · {npc:263190} Tan'jani · {npc:256418} Krom'rosh · {npc:256655} Gorg · {npc:256657} Kreza Darkthorn · {npc:258031} Neza Bloodsnout
	["Back to {area:16743}, where your Hearthstone is set: {npc:263190} on the fort's west side first, then {npc:256418}, {npc:256655} by the cook fire, {npc:256657} and {npc:258031} on your way east through the fort."] = "Zurück nach {area:16743}, wo dein Ruhestein gesetzt ist: zuerst {npc:263190} auf der Westseite der Festung, dann {npc:256418}, {npc:256655} am Kochfeuer, {npc:256657} und {npc:258031} auf deinem Weg nach Osten durch die Festung.",
	-- {npc:263190} Tan'jani · {quest:95033} On the Other Side · {npc:8115} Witch Doctor Uzer'i · {area:1099} Camp Mojache · {zone:1444} Feralas
	-- was: ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190}: {quest:95033}, für {npc:8115} in {area:1099} im Guide für {zone:1444}"
	["{npc:263190}: {quest:95033} (min level 40), for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "",
	-- {npc:256655} Gorg
	["{npc:256655}, by the cook fire"] = "{npc:256655}, am Kochfeuer",
	-- {quest:93976} The Goblin Trader · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{quest:93976}: for {npc:255897} in {area:16727}, keep it"] = "{quest:93976}: für {npc:255897} in {area:16727}, behalte sie",

	-- Step 29: WANTED: Ghostmaw
	-- {npc:263380} Ghostmaw · {area:16743} Rog'mar
	["{npc:263380} is an elite (level 42) who hunts along the river south-west of {area:16743}, by the Farholde camp you go to next: grouping up is advised. The poster hangs in the middle of the fort."] = "{npc:263380} ist ein Elite (Stufe 42), der am Fluss südwestlich von {area:16743} jagt, beim Lager von Farholde, zu dem du als Nächstes gehst: Eine Gruppe wird empfohlen. Das Plakat hängt in der Mitte der Festung.",
	-- {object:645164} WANTED! (no name in this language: may be words)
	["the {object:645164} poster"] = "das Plakat {object:645164}",

	-- Step 30: The training grounds
	["The training grounds"] = "Der Übungsplatz",
	-- {npc:256655} Gorg · {item:265066} Hearty Stew · {npc:263380} Ghostmaw
	-- plural, as words: Rog'mar Trainees = {npc:256749} Rog'mar Trainee
	["North of the fort the Rog'mar Trainees drill: use {npc:256655}'s {item:265066} on them.\nCareful: {npc:263380}, an elite (level 42), can come up from the river south of the fort: let him pass."] = "Nördlich der Festung exerzieren die Lehrlinge von Rog'mar: Benutze {npc:256655}s {item:265066} an ihnen.\nVorsicht: {npc:263380}, ein Elite (Stufe 42), kann vom Fluss südlich der Festung heraufkommen: Lass ihn vorbeiziehen.",

	-- Step 32: The river and the Farholde camp
	["The river and the Farholde camp"] = "Der Fluss und das Lager von Farholde",
	-- {npc:263190} Tan'jani · {npc:257079} Cavalry Scout Alturin · {npc:263380} Ghostmaw
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["South-west of Rog'mar the river runs between the farms: impale the Freshwater Crocolisks with {npc:263190}'s spears. The Alliance trains its scouts and priests at a camp on the far bank. {npc:257079}, the Alliance elite, rides the road just east of the camp: pull the scouts and priests away from it.\nCareful: {npc:263380}, an elite (level 42), hunts along this river: if he comes your way, back off and let him pass."] = "Südwestlich von Rog'mar fließt der Fluss zwischen den Höfen: Spieße die Süßwasserkrokilisken mit {npc:263190}s Speeren auf. Die Allianz bildet in einem Lager am anderen Ufer ihre Späher und Priester aus. {npc:257079}, der Allianz-Elite, reitet die Straße direkt östlich des Lagers ab: Zieh die Späher und Priester von ihr weg.\nVorsicht: {npc:263380}, ein Elite (Stufe 42), jagt entlang dieses Flusses: Wenn er in deine Richtung kommt, zieh dich zurück und lass ihn vorbeiziehen.",
	-- {npc:263190} Tan'jani
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["{npc:263190}'s spears, on the Freshwater Crocolisks in the river"] = "die Speere von {npc:263190}, auf den Süßwasserkrokilisken im Fluss",

	-- Step 36: Tran'gul
	-- {npc:256710} Tran'gul · {npc:256418} Krom'rosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["{npc:256710} stands beside {npc:256418} in the middle of {area:16743}: now that the Farholde camp has had its lesson, he has work in {area:16723}."] = "{npc:256710} steht neben {npc:256418} mitten in {area:16743}: Jetzt, da das Lager von Farholde seine Lektion bekommen hat, hat er Arbeit in {area:16723}.",

	-- Step 37: Fuzzle
	-- {area:16723} Sunnyglade · {npc:259158} Fuzzle
	["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, waits in a cage at the arrow."] = "Westlich von Rog'mar hält der Twilight-Kult die Farmgemeinde {area:16723}. {npc:259158}, ein Dabyrie, der auswilligert, wartet in einem Käfig am Pfeil.",
	-- {quest:94961} Biting the Hand · {npc:259158} Fuzzle
	["{quest:94961}, {npc:259158} in his cage"] = "{quest:94961}, {npc:259158} in seinem Käfig",

	-- Step 38: Sunnyglade
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade
	["The cultists fill the streets and fields; the Shadowmancers on the town's northern side carry the missives. The finger bones drop from all of them.\nCareful: {npc:256899}, an elite ogre (level 41), walks the western streets of {area:16723}, around 44-47,47-52. Pull the cultists out towards you and let him pass."] = "Die Kultisten füllen Straßen und Felder; die Schattenbeschwörer auf der Nordseite des Dorfs tragen die Schreiben. Die Fingerknochen lassen alle fallen.\nVorsicht: {npc:256899}, ein Elite-Oger (Stufe 41), läuft durch die westlichen Straßen von {area:16723}, um 44-47,47-52. Zieh die Kultisten zu dir heraus und lass ihn vorbeiziehen.",

	-- Step 39: Fuzzle
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["{npc:259158} wants out of {area:16723}: lead him west to his treasure at the edge of town and keep the cultists off him."] = "{npc:259158} will raus aus {area:16723}: Führ ihn nach Westen zu seinem Schatz am Stadtrand und halte die Kultisten von ihm fern.",
	-- {npc:259158} Fuzzle
	["{npc:259158} in his cage"] = "{npc:259158} in seinem Käfig",
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["lead {npc:259158} out of {area:16723} to his treasure, west of the town"] = "Führ {npc:259158} aus {area:16723} hinaus zu seinem Schatz westlich der Stadt",

	-- Step 40: Tran'gul
	-- {area:16743} Rog'mar
	["East back to {area:16743}."] = "Zurück nach Osten nach {area:16743}.",
	-- {quest:94727} Digging for Answers · {npc:260931} Clubtoe · {area:16723} Sunnyglade
	["{quest:94727}: for {npc:260931} in {area:16723}"] = "{quest:94727}: für {npc:260931} in {area:16723}",

	-- Step 41: Clubtoe
	-- {area:16723} Sunnyglade · {npc:260931} Clubtoe · {npc:256710} Tran'gul
	["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits inside the cave under the town's eastern edge, a floor below the street. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "Wieder westlich zu {area:16723}: {npc:260931}, ein Twilight-Göhler, der auswilligert, wartet innen in der Höhle am östlichen Rand der Stadt, eine Etage unter der Straße. Rede ihn um, dann überlasse {npc:256710}'s Quest; einer der verschwundenen Ogres steht einige Schritte westlich.",
	-- {npc:260931} Clubtoe
	["talk {npc:260931} round"] = "{npc:260931} überreden",
	-- {npc:261208} Twilight Brute
	["{npc:261208}, a few steps west"] = "{npc:261208}, ein paar Schritte westlich",

	-- Step 42: The ritual grounds
	["The ritual grounds"] = "Die Ritualstätte",
	-- {area:16723} Sunnyglade · {npc:256899} Chogg'Zac
	["The ritualists and their empowered brutes gather at the ritual circles in the middle of {area:16723}: wreck five of the circles.\nCareful: {npc:256899}, the elite ogre (level 41), walks through here from the western streets: watch for him before each pull."] = "Die Ritualisten und ihre verstärkten Schläger versammeln sich an den Ritualkreisen mitten in {area:16723}: Zerstöre fünf der Kreise.\nVorsicht: {npc:256899}, der Elite-Oger (Stufe 41), kommt von den westlichen Straßen hier durch: Achte vor jedem Pull auf ihn.",
	-- plural, as words: Twilight Ritual Circles = {npc:262006} Twilight Ritual Circle
	["destroy 5 Twilight Ritual Circles"] = "5 Ritualkreise des Schattenhammers zerstören",

	-- Step 43: Armory of Sunnyglade
	-- {area:16723} Sunnyglade · {item:278868} Tremayne Family Blacksmithing Techniques · {npc:5819} Mirelle Tremayne · {zone:1458} Undercity
	["Just west of the ritual circles in {area:16723}'s forge: recover the {item:278868} for {npc:5819} in {zone:1458}."] = "",

	-- Step 45: Twilight No More!
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade · {npc:260931} Clubtoe · {quest:95420} Land of Giants · {npc:255829} Clugfist · {quest:94668} Bloodmaster's Ring · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised. {npc:260931} wants both his heads, and the rest of the zone's ogre story waits on them: {quest:95420}, {npc:255829}'s quests and the {quest:94668} in {area:16726}, then {npc:258570}'s camp in the west (about 21,000 XP in all). Skip him and the guide leaves those out."] = "{npc:256899}, der zweiköpfige Oger am westlichen Rand von {area:16723}, ist ein Elite (Level 41): gruppieren wird empfohlen. {npc:260931} will beide Köpfe, und die gesamte Ogen-Geschichte der Zone wartet auf sie: {quest:95420}, {npc:255829}'s Quests und die {quest:94668} in {area:16726}, dann das Lager von {npc:258570} im Westen (etwa 21.000 XP insgesamt). Lass ihn fallen und der Guide lässt diese aus.",

	-- Step 46: Chogg'Zac
	["Clear the cultists around him first and come in with full health and mana."] = "Kläre die Kultisten um ihn zuerst und komme mit voller Gesundheit und Mana.",

	-- Step 47: Clubtoe
	-- {quest:95418} Spread the Word · {npc:256710} Tran'gul · {area:16743} Rog'mar
	["{quest:95418}: for {npc:256710} in {area:16743}"] = "{quest:95418}: für {npc:256710} in {area:16743}",

	-- Step 48: Gelinda Coppergleam
	-- {area:16723} Sunnyglade · {npc:262399} Gelinda Coppergleam
	["South-west from {area:16723} into the Cinderscale dragonkin's hollow: {npc:262399}, a prospector who deals with both sides, camps by its mouth."] = "",

	-- Step 49: The Cinderscale hollow
	["The Cinderscale hollow"] = "Die Senke der Glutschuppen",
	-- {item:271611} Cubic Draconia
	["The whelps nest all over the hollow; the warriors guard its back, by the {item:271611}. The warriors are level 41-42: pull them one at a time. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group."] = "Die Welpen nisten überall in der Senke; die Krieger bewachen ihren hinteren Teil bei {item:271611}. Die Krieger sind Stufe 41-42: Zieh sie einzeln. Scaldaron, ein Rare-Elite-Drache, kann auch hier oben sein: Lass ihn in Ruhe, außer du hast eine Gruppe.",

	-- Step 51: Tran'gul
	-- {area:16743} Rog'mar · {npc:260931} Clubtoe · {npc:256710} Tran'gul · {npc:255829} Clugfist
	["East back to {area:16743}: {npc:260931}'s word goes to {npc:256710}, and {npc:256710}'s to {npc:255829}, the ogres' chieftain."] = "Zurück nach Osten nach {area:16743}: {npc:260931}s Nachricht geht an {npc:256710} und {npc:256710}s an {npc:255829}, den Häuptling der Oger.",
	-- {quest:95420} Land of Giants · {npc:255829} Clugfist · {area:16726} Bolder'ok
	["{quest:95420}: for {npc:255829} in {area:16726}"] = "{quest:95420}: für {npc:255829} in {area:16726}",

	-- Step 52: WANTED: Scoutmaster Vargas
	-- {npc:260211} Scoutmaster Vargas · {npc:256728} Na'zok · {npc:258031} Neza Bloodsnout
	["{npc:260211} is an elite (level 42) at the Alliance scouts' camp in the hills south-east of {npc:256728}, where you go next: grouping up is advised. The poster hangs in the middle of the fort; {npc:258031} takes the eye, later in this guide."] = "{npc:260211} ist ein Elite (Stufe 42) im Lager der Allianz-Späher in den Hügeln südöstlich von {npc:256728}, wo du als Nächstes hingehst: Eine Gruppe wird empfohlen. Der Steckbrief hängt mitten in der Festung; {npc:258031} nimmt das Auge später in diesem Guide entgegen.",
	["the Wanted poster"] = "das Schilder mit der Forderung",

	-- Step 53: Na'zok's camp
	-- {npc:256728} Na'zok
	["{npc:256728}'s camp"] = "{npc:256728}s Lager",
	-- {area:16743} Rog'mar · {npc:256728} Na'zok
	["North-east from {area:16743} up into the hills: {npc:256728} watches the Paletusk boars from his camp."] = "Von {area:16743} nach Nordosten hinauf in die Hügel: {npc:256728} beobachtet von seinem Lager aus die Bleichhauer-Eber.",

	-- Step 54: Bolder'ok
	-- {area:16726} Bolder'ok · {npc:255829} Clugfist
	["North-west to {area:16726}, the ogres' town. {npc:255829}, its chieftain, sits on the hill. The ogres are friendly while you leave them alone."] = "Nach Nordwesten nach {area:16726}, der Stadt der Oger. {npc:255829}, ihr Häuptling, sitzt auf dem Hügel. Die Oger sind freundlich, solange du sie in Ruhe lässt.",

	-- Step 55: The Twilight ogres' camp
	["The Twilight ogres' camp"] = "Das Lager der Schattenhammeroger",
	-- {npc:256728} Na'zok · {npc:260973} Klunk · {item:269257} Skullbasher · {npc:260211} Scoutmaster Vargas
	-- plural, as words: Twilight Maulers = {npc:260968} Twilight Mauler · Farholde Ambushers = {npc:260023} Farholde Ambusher
	["The Twilight Maulers and Firecallers camp on the ridge east of {npc:256728}. {npc:260973}, who carries the {item:269257}, stands among them. Just south of the ogres, {npc:260211} (an Alliance elite, level 42) and his Farholde Ambushers hold the scouts' camp: keep north of it unless you came with a group for him."] = "Die Schattenhammerzerfleischer und Feuerrufer lagern auf dem Grat östlich von {npc:256728}. {npc:260973}, der {item:269257} trägt, steht zwischen ihnen. Direkt südlich der Oger halten {npc:260211} (ein Allianz-Elite, Stufe 42) und seine Hinterhältigen von Farholde das Lager der Späher: Bleib nördlich davon, außer du bist mit einer Gruppe für ihn gekommen.",
	-- {item:269257} Skullbasher · {npc:260973} Klunk
	["{item:269257}, from {npc:260973}"] = "{item:269257}, von {npc:260973}",

	-- Step 57: The paletusks
	["The paletusks"] = "Die Bleichhauer",
	-- {npc:256728} Na'zok
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Mature Paletusks = {npc:255851} Mature Paletusk
	["South down the hills, round the west side of the Alliance scouts' camp: tap the Young Paletusks with {npc:256728}'s staff to send them home; the Mature Paletusks around the hills drop the boar meat."] = "Nach Süden die Hügel hinab, an der Westseite des Späherlagers der Allianz vorbei: Tippe die Jungen Bleichhauer mit {npc:256728}s Stab an, um sie nach Hause zu schicken; die Ausgewachsenen Bleichhauer in den Hügeln droppen das Eberfleisch.",
	-- {item:268521} Swineherd's Staff
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk
	["{item:268521}, on the Young Paletusks"] = "{item:268521}, an den Jungen Bleichhauern",
	-- {item:769} Chunk of Boar Meat
	-- plural, as words: Mature Paletusks = {npc:255851} Mature Paletusk
	["{item:769}, from the Mature Paletusks"] = "{item:769}, von den Ausgewachsenen Bleichhauern",

	-- Step 59: Jom-jom's Escape
	-- {npc:258048} Jom-jom · {npc:256728} Na'zok · {area:16726} Bolder'ok
	["{npc:258048} waits at the back of the cave by the Twilight ogres' camp north-east of {npc:256728}: go all the way in to find him, then take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "{npc:258048} wartet im Hintergrund der Höhle bei den Twilight-Ogern am Lager nordöstlich von {npc:256728}: geh bis zum Ende der Höhle, um ihn zu finden, dann bring ihn nach {area:16726} nach Hause und halte die Kultisten von ihm fern. Wenn er fällt, nimm die Quest von ihm wieder.",
	-- {npc:258048} Jom-jom
	["{npc:258048}, in the cave"] = "{npc:258048}, in der Höhle",
	-- {npc:258048} Jom-jom · {area:16726} Bolder'ok
	["help {npc:258048} reach {area:16726}"] = "hilf {npc:258048}, {area:16726} zu erreichen",

	-- Step 60: Bolder'ok
	-- {npc:255829} Clugfist · {npc:257062} Jezap Jinglesprocket · {quest:94668} Bloodmaster's Ring
	["Back to {npc:255829} on his hill. {npc:257062} runs the {quest:94668} just below it."] = "Zurück zu {npc:255829} auf seinem Hügel. {npc:257062} leitet direkt darunter {quest:94668}.",

	-- Step 61: Clugfist
	-- {quest:95428} Clugfist's Decree · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95428}: for {npc:256418} in {area:16743}, later in this guide"] = "{quest:95428}: für {npc:256418} in {area:16743}, später in diesem Guide",
	-- {quest:94669} Pay to Play
	["{quest:94669}: the Ring's bouts, one-on-one fights with elites (41-45); a deposit first"] = "{quest:94669}: die Kämpfe des Rings, Einzelkämpfe gegen Elites (41-45); zuerst eine Anzahlung",

	-- Step 62: The Bloodmaster's Ring: Buzzbeak
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Buzzbeak"] = "{quest:94670}: Buzzbeak",
	-- {npc:255829} Clugfist · {npc:258626} Mog'thar · {npc:257059} Chub'chob · {npc:257062} Jezap Jinglesprocket
	["Each bout is a fight in the ring below {npc:255829}'s hill against an elite: Buzzbeak (41), Kronk and Bonegnaw (42), {npc:258626} (43), Snufflesnout (44) and {npc:257059} (45). Come in rested, with full health and mana; if a bout goes wrong, {npc:257062} offers it again."] = "Jeder Kampf findet im Ring unterhalb von {npc:255829}s Hügel gegen einen Elite statt: Buzzbeak (41), Kronk und Bonegnaw (42), {npc:258626} (43), Snufflesnout (44) und {npc:257059} (45). Komm ausgeruht, mit voller Gesundheit und Mana; geht ein Kampf schief, bietet {npc:257062} ihn erneut an.",
	-- {quest:94670} Bloodmaster's Ring
	["{quest:94670}: Buzzbeak"] = "{quest:94670}: Buzzbeak",
	["beat Buzzbeak"] = "besiege Buzzbeak",

	-- Step 63: The Bloodmaster's Ring: Kronk and Bonegnaw
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Kronk and Bonegnaw"] = "{quest:94670}: Kronk und Bonegnaw",
	["Kronk"] = "Kronk",
	["Bonegnaw"] = "Bonegnaw",

	-- Step 64: The Bloodmaster's Ring: Mog'thar
	-- {quest:94962} Bloodmaster's Ring · {npc:258626} Mog'thar
	["The {quest:94962}: {npc:258626}"] = "{quest:94962}: {npc:258626}",
	-- {npc:258626} Mog'thar · {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:258626} is a level 43 elite, at or above your level here: a hard one-on-one fight in the ring, where nobody can help you. Take it only rested, with full health and mana; {npc:257058}'s and {npc:263440}'s errands and the last two bouts come after him."] = "{npc:258626} ist ein Level-43-Elite, auf deiner Stufe oder darüber: ein harter Eins-zu-eins-Kampf in der Arena, wo niemand dir helfen kann. Nimm es nur ausgeruht, mit voller Gesundheit und Mana; {npc:257058}'s und {npc:263440}'s Aufgaben und die letzten zwei Show folgen ihm.",

	-- Step 65: Gobam and Hamur
	-- {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:257058} and {npc:263440}"] = "{npc:257058} und {npc:263440}",
	-- {npc:258626} Mog'thar · {npc:257062} Jezap Jinglesprocket · {npc:257058} Gobam · {npc:263440} Hamur · {area:16727} Powderfuse Port · {item:265806} Riverweed · {area:16743} Rog'mar · {area:16726} Bolder'ok
	["With {npc:258626} beaten, {npc:257062} sends you to {npc:257058}, who keeps the Ring's beasts a few steps north-east of the ring; {npc:263440}, just south of the ring, wants good rock. {npc:257058}'s boar treat needs Sweetberries from the pirates' slopes north of {area:16727} and {item:265806} from the river between {area:16743} and {area:16726}: this guide gathers both and brings you back here after the port, for the Ring's last two bouts."] = "Nach {npc:258626} besiegt, schickt {npc:257062} dich zu {npc:257058}, der die Ringtiere einige Schritte nordöstlich des Ringes hält; {npc:263440}, direkt südlich des Ringes, will guten Stein. Die Rauschbaums-Futter für {npc:257058} muss Süßbeeren von den Piratenhängen nördlich von {area:16727} und {item:265806} vom Fluss zwischen {area:16743} und {area:16726}: dieser Guide sammelt beides und bringt dich nach dem Hafen zurück hier, für die Ring's letzten beiden Shows.",

	-- Step 66: The rock piles
	["The rock piles"] = "die Steinhaufen",
	-- {area:16726} Bolder'ok · {npc:263440} Hamur
	["South-east from {area:16726} on the way down to the port: {npc:263440}'s rock piles lie in the hills just south of the town and on the slopes west of the Twilight ogres' camp."] = "Südöstlich von {area:16726} auf dem Weg hinab zum Hafen: {npc:263440}'s Steinhaufen liegen in den Hügeln direkt südlich der Stadt und auf den Hängen westlich des Twilight-Oger-Lagers.",

	-- Step 67: Powderfuse Port
	-- {area:16727} Powderfuse Port · {npc:255897} Friz Frazzlespark · {npc:259962} Fimbo Greasemitz
	["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks. {npc:259962} cooks by the inn."] = "Von den Hügeln nach Südosten hinunter zu {area:16727}, dem Hafen der Goblins an der Küste. {npc:255897} hat einen Stand am Westende der Docks. {npc:259962} kocht beim Gasthaus.",
	-- {object:628948} WANTED! (no name in this language: may be words) · {npc:260235} Trapclaw
	["The {object:628948} poster by the inn: {npc:260235}"] = "Das Plakat {object:628948} beim Gasthaus: {npc:260235}",

	-- Step 68: WANTED: Old Rot-Chum
	-- {npc:257001} Old Rot-Chum
	["{npc:257001} is an elite (level 42) on the south shore: grouping up is advised."] = "{npc:257001} ist ein Elite (Stufe 42) am Südufer: Eine Gruppe ist ratsam.",
	-- {object:628948} WANTED! (no name in this language: may be words)
	["The {object:628948} poster by the inn"] = "Das Plakat {object:628948} beim Gasthaus",

	-- Step 69: The north pier
	["The north pier"] = "Der nördliche Pier",
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Find {npc:259961} on the north pier."] = "Finde {npc:259961} am nördlichen Pier.",

	-- Step 70: Wharfmaster Whizzbuzz
	-- {npc:259961} Wharfmaster Whizzbuzz · {item:277974} Twice Reordered Package
	["{npc:259961} on the north pier takes Lozgil's {item:277974}."] = "{npc:259961} am Nordpier nimmt Lozgils {item:277974} entgegen.",

	-- Step 71: The murlocs, south-west
	["The murlocs, south-west"] = "Die Murlocs im Südwesten",
	-- {npc:257001} Old Rot-Chum · {quest:95260} Terrors From the Deep · {npc:260231} Argo Brinewhistle
	["South-west along the shore from the port: the saltwater murlocs camp along this northern stretch of the beach — stay along this loop clear of {npc:257001} (42, elite) patrolling south-east around 77,73. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "",

	-- Step 72: The sand crawlers, south-west
	["The sand crawlers, south-west"] = "",
	-- {npc:257001} Old Rot-Chum · {npc:257861} Admiral Lamora
	["Work the sand crawlers along this stretch of the south-west beach before heading back to port — clear of {npc:257001} to the south and {npc:257861} north of the docks."] = "",

	-- Step 74: Back through the port
	["Back through the port"] = "Zurück durch den Hafen",
	-- {npc:259962} Fimbo Greasemitz
	["Back north along the shore: hand in the murlocs, the hide, and {npc:259962}'s Taste of the Sea on the docks on your way north."] = "",
	-- {quest:95261} It Takes Guts
	["{quest:95261}: the beasts' entrails come as you go; the mushrooms grow on the ridge west of the pirates"] = "{quest:95261}: Die Innereien der Bestien kommen nebenbei; die Pilze wachsen auf dem Kamm westlich der Piraten",

	-- Step 75: Beast Entrails as you go
	-- {item:268632} Beast Entrails
	["{item:268632} as you go"] = "{item:268632} nebenbei",
	-- {zone:2548} Riverglades · {item:268632} Beast Entrails · {npc:260231} Argo Brinewhistle · {npc:257001} Old Rot-Chum · {npc:263380} Ghostmaw
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: work the Young Paletusks and Plains Prowlers along the ridge west of the pirates (72.4,39.9 to 73.0,41.0).\nCareful: {npc:257001} (elite, 42) wanders the south shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "",

	-- Step 76: Trapclaw
	-- {npc:260235} Trapclaw · {npc:259758} Gul'gash
	["East of the docks among the shore rocks: {npc:260235}, a big crab, scuttles along the outer rocks away from the town guards. {npc:259758}, a rare elite of level 49, roams the coast from the docks north to the pirates' camp: if you see him, keep well away."] = "",

	-- Step 77: The Eastsea pirates
	["The Eastsea pirates"] = "Die Ostmeerpiraten",
	-- {npc:259758} Gul'gash
	["North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. {npc:259758} walks the camp too: keep an eye out for him."] = "Nach Nordosten die Küste entlang zum Lager der Piraten auf den Klippen. Die Freibeuter und Musketiere tragen die Schmuggelware. Auch {npc:259758} streift durch das Lager: Halte nach ihm Ausschau.",

	-- Step 78: Powderfuse Port
	-- {npc:259961} Wharfmaster Whizzbuzz · {zone:1446} Tanaris · {area:16727} Powderfuse Port
	["Back to the port, from the north pier west through the docks. Leave {npc:259961}'s level 44-45 pirate follow-ups for when the {zone:1446} boat brings you back to {area:16727} later."] = "",
	-- {quest:95293} Smuggler's Special · {npc:260390} Captain Bentcoin
	["{quest:95293}: for {npc:260390} at the pirates' camp"] = "{quest:95293}: für {npc:260390} im Lager der Piraten",

	-- Step 80: Sweetberries
	["Sweetberries"] = "Süßbeeren",
	-- {npc:257058} Gobam · {item:265808} Sweetberry
	["North along the coast toward the pirates' camp: {npc:257058}'s {item:265808} bushes grow on the slopes west of the camp."] = "",

	-- Step 81: Captain Bentcoin
	-- {npc:260390} Captain Bentcoin · {npc:260391} Captain Haynes · {npc:259758} Gul'gash
	-- was: ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Nach Osten die Klippen entlang zum hinteren Ende des Piratenlagers: {npc:260390} wartet am Wasser, {npc:260391} neben ihm."
	["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 82: Rotflesh Mushrooms
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom
	["Rotflesh Mushrooms"] = "Faulfleischpilze",
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom · Mature Paletusks = {npc:255851} Mature Paletusk
	-- was: ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "Westlich vom nördlichen Schiff den Grat hinauf: Die Faulfleischpilze wachsen zwischen den Felsen, nahe dem Lager der Oger des Schattenhammers. Die Ausgewachsenen Bleichhauer auf dem Grat geben ebenfalls Innereien."
	["West from the pirates' camp, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "",

	-- Step 83: Finish the Beast Entrails
	-- {item:268632} Beast Entrails
	["Finish the {item:268632}"] = "Sammle die restlichen {item:268632}",
	-- {item:268632} Beast Entrails · {npc:259758} Gul'gash
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Work the Young Paletusks and Plains Prowlers on this ridge south-east of the mushroom camp to finish {item:268632} safely away from the port bruisers and {npc:259758}."] = "",

	-- Step 84: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark · {area:35} Booty Bay · {area:977} Steamwheedle Port · {npc:260231} Argo Brinewhistle
	["Down to the port: {npc:255897} has two errands for {area:35} and {area:977}, and {npc:260231} wants the sea monster off the southern shallows."] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95295} I Know a Guy · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95295}, for {npc:3945} in {area:35} in the next guide"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95296} Shipping and Handling · {npc:260405} Wharfmaster Steamfizzle · {area:977} Steamwheedle Port
	-- was: ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897}: {quest:95296}, für {npc:260405} in {area:977} im Guide {zone:1444} & {zone:1446}"
	["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the next guide"] = "",
	-- {quest:95267} The Monster Surfaces · {npc:260244} Monstrous Threshadon
	["{quest:95267}: summon the {npc:260244} (level 42) in the western shallows south-west of the port"] = "",

	-- Step 85: The Monster Surfaces
	-- {npc:260244} Monstrous Threshadon · {npc:257001} Old Rot-Chum
	["The {npc:260244} (level 42) surfaces in the western shallows south-west of the port, well clear of {npc:257001} along the eastern shore."] = "",
	-- {item:268633} Sea Monster's Head
	["{item:268633}, where the Threshadon surfaces when you call him"] = "{item:268633}, wo der Threshadon auftaucht, wenn du ihn rufst",

	-- Step 87: The river: Riverweed
	-- {item:265806} Riverweed
	["The river: {item:265806}"] = "Der Fluss: {item:265806}",
	-- {area:16726} Bolder'ok · {npc:257058} Gobam · {item:265806} Riverweed · {area:16743} Rog'mar
	["From the port, ride north-west to the river and follow it upstream towards {area:16726}: {npc:257058}'s {item:265806} grows along its banks between {area:16743} and {area:16726}."] = "Vom Hafen nordwestlich zur Fluss und folge ihm hinauf Richtung {area:16726}: {npc:257058}'s {item:265806} wächst entlang seines Uferzwischen {area:16743} und {area:16726}.",

	-- Step 89: Gobam
	-- {area:16726} Bolder'ok · {npc:263440} Hamur · {npc:257058} Gobam · {npc:257062} Jezap Jinglesprocket
	["North up the river to {area:16726}: {npc:263440} just south of the ring, {npc:257058} north-east of it, then {npc:257062}."] = "Nordlich den Fluss zu {area:16726}: {npc:263440} direkt südlich des Ringes, {npc:257058} nordöstlich davon, dann {npc:257062}.",

	-- Step 90: The Bloodmaster's Ring: Snufflesnout
	-- {quest:94965} Bloodmaster's Ring
	["The {quest:94965}: Snufflesnout"] = "Der {quest:94965}: Snufflesnout",
	["Snufflesnout (44) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "Snufflesnout (44) ist Elite: ein harter Eins-zu-eins-Kampf in der Arena, wo niemand dir helfen kann. Komme ausgeruht, mit voller Gesundheit und Mana.",
	["Snufflesnout (44)"] = "Schnüffelschnauze (44)",

	-- Step 91: The Bloodmaster's Ring: Chub'chob
	-- {quest:94965} Bloodmaster's Ring · {npc:257059} Chub'chob
	["The {quest:94965}: {npc:257059}"] = "Der {quest:94965}: {npc:257059}",
	-- {npc:257059} Chub'chob
	["{npc:257059} (45) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "{npc:257059} (45) ist Elite: ein harter Eins-zu-eins-Kampf in der Arena, wo niemand dir helfen kann. Komme ausgeruht, mit voller Gesundheit und Mana.",
	-- {npc:255829} Clugfist
	["{npc:255829}, on the hill"] = "{npc:255829}, auf dem Hügel",

	-- Step 92: Rog'mar
	-- {area:16743} Rog'mar · {area:16726} Bolder'ok · {npc:256418} Krom'rosh · {npc:255829} Clugfist · {npc:258570} Da'grosh
	["Back to {area:16743}: from {area:16726} south-west down the river, or from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "Zurück zu {area:16743}: von {area:16726} südwestlich den Fluss hinab, oder vom Hafen, wo dein Ruhestein gesetzt ist. {npc:256418} in der Mitte der Festung: {npc:255829}'s Wort sendet ihn nach dem Suchen nach {npc:258570}, seinem Krieger im Westen.",
	-- {quest:94744} The Wayward Warrior · {npc:258570} Da'grosh · {area:16723} Sunnyglade
	["{quest:94744}: for {npc:258570}, west of {area:16723}"] = "{quest:94744}: für {npc:258570}, westlich von {area:16723}",

	-- Step 94: Fly to Kargath
	-- {npc:258570} Da'grosh · {npc:256899} Chogg'Zac · {zone:2548} Riverglades · {area:16743} Rog'mar · {npc:255993} Grakna · {area:340} Kargath · {area:3} Badlands
	["The rest of this guide is {npc:258570}'s camp in the west, which waits on {npc:256899}: without him the {zone:2548} end here. Back to {area:16743} from the port, where your Hearthstone is set: {npc:255993}, the wind rider master in the middle of the fort, flies to {area:340} in the {area:3}, where the next guide starts."] = "Der Rest dieses Guides wartet {npc:258570}'s Lager im Westen, das auf {npc:256899} wartet: ohne ihn wartet das {zone:2548} Ende hier. Zurück zu {area:16743} vom Hafen, wo dein Ruhestein gesetzt ist: {npc:255993}, der Windreiter-Meister in der Mitte der Festung, fliegt zu {area:340} in {area:3}, wo der nächste Guide beginnt.",

	-- Step 95: Da'grosh
	-- {area:16743} Rog'mar · {area:16723} Sunnyglade · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {npc:256418} Krom'rosh
	["West from {area:16743} through {area:16723} and on up the valley towards {area:16685}: {npc:258570}, {npc:256418}'s wayward warrior, keeps a camp in the hills below the Twilight cult's fortress."] = "Von {area:16743} nach Westen durch {area:16723} und weiter das Tal hinauf Richtung {area:16685}: {npc:258570}, {npc:256418}s abtrünniger Krieger, hat ein Lager in den Hügeln unterhalb der Festung des Schattenhammerkults.",

	-- Step 96: Crag'rog
	-- {npc:260993} Crag'rog · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:260993}, a {area:16726} ogre, hides in the cave west of {npc:258570}'s camp."] = "{npc:260993}, ein Oger der {area:16726}, versteckt sich in der Höhle westlich des Lagers von {npc:258570}.",

	-- Step 97: The Twilight camps
	["The Twilight camps"] = "Die Lager des Schattenhammers",
	-- {npc:256881} Overlord Kilgar · {npc:256891} Executioner Morg · {npc:258032} Twilight Forgemaster · {item:265821} Twilight Key · {npc:257450} Rog'mar Scout
	-- plural, as words: Twilight Champions = {npc:256799} Twilight Champion · Twilight Enforcers = {npc:256800} Twilight Enforcer
	["Work the northern Twilight camp below the mine, well north of {npc:256881} and {npc:256891} (elites, 46) in the fortress and the {npc:258032} (46, rare) to the south. Twilight Champions drop the {item:265821} that frees a captive {npc:257450}. Watch for patrolling Twilight Enforcers (elites, 45)."] = "",
	-- plural, as words: Rog'mar Scouts = {npc:257450} Rog'mar Scout
	["free five captive Rog'mar Scouts"] = "Befreie fünf gefangene Späher der Rog'mar",

	-- Step 98: The ogre mine
	["The ogre mine"] = "Die Ogermine",
	-- plural, as words: Twilight Enforcers = {npc:256800} Twilight Enforcer
	["North of the camps the cult works ogre miners in a mine, and five of them can be talked into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "Nördlich der Lager lässt der Kult Ogerbergarbeiter in einer Mine schuften, und fünf von ihnen lassen sich überreden, sich gegen ihre Herren zu erheben.\nVorsicht: Vollstrecker des Schattenhammers (Elite, Stufe 45) laufen auf ihrem Weg durch die Lager am Mineneingang vorbei. Warte, bis einer vorbei ist, bevor du hineingehst.",
	-- plural, as words: Ogre Miners = {npc:260995} Ogre Miner
	["recruit five Ogre Miners"] = "Rekrutiere fünf Ogerminenarbeiter",

	-- Step 101: Bring Me His Head
	-- {npc:256881} Overlord Kilgar
	["{npc:256881} is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised."] = "{npc:256881} ist ein Elite (Stufe 46) in der Festung am Ende des Tals, umgeben von den Vollstreckern: Eine Gruppe wird empfohlen.",

	-- Step 102: Twilight's Shroud
	-- {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["The next guide flies from {area:340} in the {area:3}: up through {area:16685}, the pass at the valley's north-west end, just north of {npc:258570}'s camp. Coming from {area:16743}, ride west through {area:16723} and keep north of the Twilight camps below the pass."] = "Für den nächsten Guide fliegt {area:340} in {area:3}: hoch durch {area:16685}, den Pass am nordwestlichen Ende des Tals, direkt nordlich von {npc:258570}'s Lager. Kommend von {area:16743}, fahre westlich durch {area:16723} und halte nordlich der Twilight-Lager unterhalb des Passes.",

	-- Step 103: Kargath
	-- {area:3} Badlands · {area:340} Kargath · {npc:1068} Gorn · {npc:2944} Boss Tho'grun
	-- was: ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "Durch das {area:3} nach {area:340}, der in die Klippen gebauten Festung der Horde am Westrand des Gebiets: Der Flugmeister steht am Fuß der Festung."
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
	["Greater Rock Elementals"] = "Große Felselementare",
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
	-- ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "Durch das {area:3} nach {area:340}, der in die Klippen gebauten Festung der Horde am Westrand des Gebiets: Der Flugmeister steht am Fuß der Festung.",
	-- ["Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers."] = "Zurück nach Norden am Ufer entlang: Gib die Murlocs und die Haut auf dem Weg zu den Krabblern an den Docks ab.",
	-- ["Back to the port, from the north pier west through the docks."] = "Zurück zum Hafen, vom Nordpier nach Westen durch die Docks.",
	-- ["Back to the port."] = "Zurück zum Hafen.",
	-- ["Back to {area:16743} from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "Vom Hafen zurück nach {area:16743}, wo dein Ruhestein gesetzt ist. {npc:256418} in der Mitte der Festung: {npc:255829}s Wort schickt ihn auf die Suche nach {npc:258570}, seinem Krieger im Westen.",
	-- ["Careful: {npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised under 43. Clear the cultists around him first and come in with full health and mana: recorded players of 42-43 killed him alone. {npc:255829}'s quests in {area:16726} wait on this one: skip him and {quest:95420}, the {area:16726} quests and {npc:258570}'s camp in the west go with him (about 21,000 XP); the guide then leaves them out."] = "Vorsicht: {npc:256899}, der zweiköpfige Oger am Westrand von {area:16723}, ist ein Elite (Stufe 41): Unter 43 wird eine Gruppe empfohlen. Räum zuerst die Kultisten um ihn herum weg und geh mit voller Gesundheit und vollem Mana rein: Erfasste Spieler der Stufe 42-43 haben ihn allein getötet. {npc:255829}s Quests in {area:16726} hängen davon ab: Überspringst du ihn, fallen auch {quest:95420}, die Quests in {area:16726} und {npc:258570}s Lager im Westen weg (etwa 21.000 EP); der Guide lässt sie dann aus.",
	-- ["Down to the port."] = "Hinunter zum Hafen.",
	-- ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Nach Osten die Klippen entlang zum hinteren Ende des Piratenlagers: {npc:260390} wartet am Wasser, {npc:260391} neben ihm.",
	-- ["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: the shore crawlers on this coast and the boars on the ridge west of the pirates.\nCareful: {npc:257001} (elite, 42) wanders the shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "Die meisten Bestien im {zone:2548} droppen {item:268632} für {npc:260231}: die Uferkriecher an dieser Küste und die Eber auf dem Kamm westlich der Piraten.\nVorsicht: {npc:257001} (Elite, 42) streift am Ufer umher und {npc:263380} (Elite, 42) am Fluss: Zieh deine Bestien von ihnen weg.",
	-- ["North along the beach from the docks: the crawlers drop the meat for {npc:259962}, and their entrails count for {npc:260231}. {npc:260235}, a big crab, scuttles along the rocks east of the docks. {npc:259758}, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away."] = "Von den Docks nach Norden den Strand entlang: Die Kriecher droppen das Fleisch für {npc:259962}, und ihre Innereien zählen für {npc:260231}. {npc:260235}, eine große Krabbe, krabbelt über die Felsen östlich der Docks. {npc:259758}, ein Rare-Elite der Stufe 49, streift von den Docks bis zum Piratenlager an dieser Küste umher: Wenn du ihn siehst, halte großen Abstand.",
	-- ["North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs.\nCareful: the Eastsea Raiders are level 44-45, a level or two over you here: pull them one at a time from the edge of the slopes and keep clear of the camp behind them."] = "Vom Hafen nach Norden die Küste entlang: Die Plünderer und Bombardiere der Ostsee haben sich an den Hängen westlich des Freibeuterlagers zwischen ihren Pulverfässern verschanzt. Achte auf diesen Klippen auf {npc:259758}.\nVorsicht: Die Plünderer der Ostsee sind Stufe 44-45, hier ein oder zwei Stufen über dir: Zieh sie einzeln vom Rand der Hänge und halte dich vom Lager dahinter fern.",
	-- ["North of the camps the cult works ogre miners in a mine: talk five of them into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "Nördlich der Lager lässt der Kult Ogerminenarbeiter in einer Mine schuften: Überrede fünf von ihnen, sich gegen ihre Herren zu erheben.\nVorsicht: Twilight-Vollstrecker (Elite, Stufe 45) laufen auf ihrem Weg durch die Lager am Mineneingang vorbei. Warte, bis einer vorbei ist, bevor du hineingehst.",
	-- ["Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north. {quest:95124} walks the middle ship's top deck; her loot chest is below deck. Keep an eye out for {npc:259758} on the way.\nCareful: {quest:95124} is level 45, a level or two over you here: clear the deck around her first and come in with full health."] = "Noch einmal hinaus zu den Klippen der Piraten. Platziere Whizzbuzz' Ladungen auf den drei Schiffen unterhalb des Lagers, von Süden nach Norden. {quest:95124} läuft auf dem Oberdeck des mittleren Schiffs; ihre Beutekiste liegt unter Deck. Halt auf dem Weg nach {npc:259758} Ausschau.\nVorsicht: {quest:95124} ist Stufe 45, hier ein oder zwei Stufen über dir: räume zuerst das Deck um sie herum und komm mit voller Gesundheit heran.",
	-- ["Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north; {quest:95124} stands by the middle one, with her loot chest beside her. Keep an eye out for {npc:259758} on the way.\nCareful: {quest:95124} is level 45, a level or two over you here: clear the deck around her first and come in with full health."] = "Noch einmal hinaus zu den Klippen der Piraten. Platziere Whizzbuzz' Sprengladungen auf den drei Schiffen, die unterhalb des Lagers vor Anker liegen, von Süden nach Norden; {quest:95124} steht beim mittleren, ihre Beutetruhe neben ihr. Halte unterwegs Ausschau nach {npc:259758}.\nVorsicht: {quest:95124} ist Stufe 45, hier ein oder zwei Stufen über dir: Räum zuerst das Deck um sie herum und geh mit voller Gesundheit rein.",
	-- ["Plant a {item:268505} on the middle ship"] = "Lege ein {item:268505} aufs mittlere Schiffe",
	-- ["Plant a {item:268505} on the northern ship"] = "Lege ein {item:268505} aufs nördlich Schiffe",
	-- ["Plant a {item:268505} on the southern ship"] = "Lege ein {item:268505} aufs südlich Schiffe",
	-- ["South-east back towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. {npc:259758} wanders down to this beach too."] = "Nach Südosten zurück zum Hafen: Die Uferkriecher am Strand nördlich der Docks liefern die Innereien am schnellsten. {npc:259758} kommt auch an diesen Strand herunter.",
	-- ["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks, {npc:259962} cooks by the inn, and {npc:259961} works the north pier."] = "Nach Südosten aus den Hügeln hinab nach {area:16727}, dem Hafen der Goblins an der Küste. {npc:255897} hat einen Stand am Westende der Docks, {npc:259962} kocht beim Gasthaus und {npc:259961} arbeitet am Nordpier.",
	-- ["South-east out of the hills: {npc:262399}, a prospector who deals with both sides, has camped by the Cinderscale dragonkin's hollow."] = "Nach Südosten aus den Hügeln: {npc:262399}, eine Prospektorin, die mit beiden Seiten handelt, lagert bei der Senke der Aschenschuppen-Drachkin.",
	-- ["South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "Vom Hafen nach Südwesten am Ufer entlang: Die Salzwassermurlocs lagern an den Stränden. Unterwegs ist neben dem Pfad eine bemalte Haut aufgespannt: Sie startet {quest:95260} für {npc:260231} an den Docks.",
	-- ["The Wildplains lions roam the plains just south of {area:16743}.\nCareful: {npc:263315}, an elite lion (level 41), prowls the same plains around 59.6,53.2: keep an eye out for him and pull the lions away from where he walks."] = "Die Löwen der Wildebenen streifen durch die Ebenen gleich südlich von {area:16743}.\nVorsicht: {npc:263315}, ein Elite-Löwe (Stufe 41), streift durch dieselben Ebenen um 59.6,53.2: Halte nach ihm Ausschau und zieh die Löwen von seinem Weg weg.",
	-- ["The crawlers and {npc:260235}"] = "Die Krabbler und {npc:260235}",
	-- ["The cult's camps fill the valley south and west of {npc:258570}. Free the captive Rog'mar Scouts as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. {npc:258023}'s Alliance camp sits at the valley's south end, and its Farholde Lookouts (level 46) attack the Horde: stay north of it."] = "Die Lager des Kults füllen das Tal südlich und westlich von {npc:258570}. Befreie die gefangenen Späher der Rog'mar, sobald du sie findest. Twilight-Vollstrecker (Elite, Stufe 45) patrouillieren durch die Lager: Achte vor jedem Pull darauf, wo sie langlaufen. {npc:256881} und {npc:256891} (Elite, 46) halten die Festung am Kopf des Tals: Zieh die Kultisten von ihnen weg. Das Lager der Allianz von {npc:258023} liegt am Südende des Tals, und seine Aufklärer von Farholde (Stufe 46) greifen die Horde an: Bleib nördlich davon.",
	-- ["The cult's camps fill the valley south and west of {npc:258570}. Twilight Champions drop the {item:265821} that frees a captive {npc:257450}: free them as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. {npc:258023}'s Alliance camp sits at the valley's south end, and its Farholde Lookouts (level 46) attack the Horde: stay north of it."] = "Die Kult-Lager füllen das Tal südlich und westlich von {npc:258570}. Twilight-Champions lassen das {item:265821} fallen, das einen Gefangenen von {npc:257450} befreit: freilassen, wie du sie findest. Twilight-Enforcers (Elite, Level 45) patrouillieren durch die Lager: schau, wo sie gehen, bevor du sie jagst. {npc:256881} und {npc:256891} (Elite, 46) halten die Festung am Talende: jage die Kultisten von ihnen weg. {npc:258023}'s Allianz-Lager liegt am Talende, und seine Farholde-Wächter (Level 46) greifen die Horden an: bleibe nördlich von ihm.",
	-- ["The next guide flies from {area:340} in the {area:3}: north out of {npc:258570}'s valley and up through {area:16685}, the way through to the {area:3}."] = "Der nächste Guide fliegt ab {area:340} im {area:3}: nach Norden aus dem Tal von {npc:258570} und hinauf durch {area:16685}, den Weg ins {area:3}.",
	-- ["The pirates' second wave"] = "Die zweite Welle der Piraten",
	-- ["The pirates' ships"] = "Die Schiffe der Piraten",
	-- ["The {npc:260244} comes up when you call him: right-click the thing floating in the water at the arrow, in the shallows south-west of the port, and he surfaces there. {npc:257001}, an elite, walks the shore close by: give him room."] = "{npc:260244} kommt auf, wenn du ihn rufst: Rechtsklick auf das Ding, das in der Wasser fließt am Pfeil, in den flachen Gewässern südwestlich des Hafens, und er taucht dort auf. {npc:257001}, ein Elite, patrouilliert die direkt benachbarte Uferseite: gib ihr Raum.",
	-- ["The {npc:260244} only surfaces when called with the bait, in the shallows south-west of the port. {npc:257001}, an elite, walks the shore close by."] = "{npc:260244} taucht nur auf, wenn du ihn mit dem Köder rufst, im flachen Wasser südwestlich des Hafens. {npc:257001}, ein Elite, läuft dicht dabei am Ufer entlang.",
	-- ["The {npc:260244} prowls the shallows south-west of the port, below the murlocs' beaches. {npc:257001}, an elite, walks the shore close by: give him room."] = "{npc:260244} streift durch das seichte Wasser südwestlich des Hafens, unterhalb der Strände der Murlocs. {npc:257001}, ein Elite, läuft ganz in der Nähe am Ufer entlang: Halte Abstand zu ihm.",
	-- ["The {quest:94964}: Snufflesnout and {npc:257059}"] = "{quest:94964}: Schnüffelschnauze und {npc:257059}",
	-- ["The {zone:2548} lie south of the {area:3}. Ride east from the {area:657} to {area:75} and fly to {area:340}: the way down into the zone starts there."] = "{zone:2548} liegt südlich von {area:3}. Reite von {area:657} nach Osten nach {area:75} und flieg nach {area:340}: Dort beginnt der Weg hinab ins Gebiet.",
	-- ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "Westlich vom nördlichen Schiff den Grat hinauf: Die Faulfleischpilze wachsen zwischen den Felsen, nahe dem Lager der Oger des Schattenhammers. Die Ausgewachsenen Bleichhauer auf dem Grat geben ebenfalls Innereien.",
	-- ["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, hides in the middle of the town."] = "Westlich von Rog'mar hält der Schattenhammerkult das Bauerndorf {area:16723}. {npc:259158}, ein Kobold, der aussteigen will, versteckt sich mitten im Dorf.",
	-- ["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits at the town's eastern edge. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "Wieder nach Westen nach {area:16723}: {npc:260931}, ein Schattenhammer-Bergarbeiter, der aussteigen will, wartet am Ostrand des Dorfs. Überrede ihn, dann gib {npc:256710}s Quest ab; einer der vermissten Oger steht ein paar Schritte westlich.",
	-- ["on board, at the arrow"] = "an Bord, am Pfeil",
	-- ["the middle ship"] = "das mittlere Schiff",
	-- ["the northern ship"] = "das nördliche Schiff",
	-- ["the {object:707249} poster"] = "der Steckbrief {object:707249}",
	-- ["{item:268505}, the southern ship"] = "{item:268505}, das südliche Schiff",
	-- ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897}: {quest:95296}, für {npc:260405} in {area:977} im Guide {zone:1444} & {zone:1446}",
	-- ["{npc:257058}'s {item:265808} bushes grow on these slopes among the raiders' powder kegs, the last one a little to the north."] = "{npc:257058}'s {item:265808}-Strauch wächst auf diesen Hängen unter den Räuberpulverkisten, der letzte etwas nördlicher.",
	-- ["{npc:257062} offers the last two once Gobam's errands are done (players' recordings), which this guide leaves out. They are level 44 and 45: leave them for later if {npc:258626} was a close fight."] = "{npc:257062} bietet die letzten beiden an, sobald Gobams Aufträge erledigt sind (laut Spieleraufzeichnungen); dieser Guide lässt sie aus. Sie sind Stufe 44 und 45: Heb sie dir für später auf, wenn {npc:258626} knapp war.",
	-- ["{npc:258048} waits by the Twilight ogres' camp north-east of {npc:256728}: take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "{npc:258048} wartet beim Lager der Schattenhammeroger nordöstlich von {npc:256728}: Bring ihn nach Hause nach {area:16726} und halte die Kultisten von ihm fern. Stirbt er, nimm die Quest erneut bei ihm an.",
	-- ["{npc:263190}'s spears, on the Freshwater Crocolisks"] = "{npc:263190}s Speere, an den Süßwasserkrokilisken",
	-- ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190}: {quest:95033}, für {npc:8115} in {area:1099} im Guide für {zone:1444}",
	-- ["{quest:95267}: a big beast in the shallows south-west of the port, near {npc:257001}, the elite"] = "{quest:95267}: ein großes Ungeheuer im seichten Wasser südwestlich des Hafens, nahe {npc:257001}, dem Elite",
}
