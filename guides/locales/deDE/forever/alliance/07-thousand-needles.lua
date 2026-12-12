-- German (deDE): the guide forever/alliance/07-thousand-needles (forever/alliance/07-thousand-needles.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 2: Darkshire
	-- {npc:6790} Innkeeper Trelayne
	["{npc:6790}, Scarlet Raven Tavern"] = "{npc:6790}, Taverne Zum Scharlachroten Raben",
	-- {npc:840} Watcher Backus · {area:42} Darkshire
	["{npc:840}, at the north entrance of town; walks around {area:42}: look inside the circle on the map"] = "{npc:840}, am Nordeingang der Stadt; läuft um {area:42} herum: Schau in den Kreis auf der Karte",

	-- Step 3: Commander Althea Ebonlocke
	-- {quest:57} The Night Watch · {zone:1431} Duskwood
	["{quest:57}'s skeletons, from your last {zone:1431} visit: Commander Althea is in the town hall."] = "Die Skelette für {quest:57}, von deinem letzten Besuch in {zone:1431}: Kommandantin Althea ist im Rathaus.",

	-- Step 4: Commander Althea Ebonlocke
	-- {quest:57} The Night Watch
	["once {quest:57}'s skeletons are handed in"] = "sobald die Skelette für {quest:57} abgegeben sind",

	-- Step 5: Commander Althea Ebonlocke
	-- {quest:58} The Night Watch · {zone:1431} Duskwood
	-- plural, as words: Plague Spreaders = {npc:604} Plague Spreader
	["{quest:58}'s Plague Spreaders, from your last {zone:1431} visit: Commander Althea is in the town hall."] = "{quest:58}s Pest-Verteiler von deinem letzten Besuch in {zone:1431}: Kommandant Althea ist im Rathaus.",

	-- Step 6: Councilman Millstipe
	-- {quest:377} Crime and Punishment · {area:717} Stockade · {npc:270} Councilman Millstipe
	["{quest:377}, from your {area:717} run: {npc:270} is in the town hall, beside Commander Althea."] = "{quest:377} aus deinem Run durch {area:717}: {npc:270} ist im Rathaus, neben Commander Althea.",

	-- Step 7: Calor
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Das hast du beim früheren Besuch der Route hier verpasst: Es kommt jetzt zuerst. Es geht schnell und öffnet die Quests danach.",
	-- {npc:663} Calor
	["{npc:663}, by the town hall"] = "{npc:663}, beim Rathaus",

	-- Step 8: Nightbane Shadow Weavers
	-- plural, as words: Nightbane Shadow Weavers = {npc:533} Nightbane Shadow Weaver
	["Nightbane Shadow Weavers"] = "Schattenwirker der Nachtheuler",
	-- {area:42} Darkshire
	["The worgen hold the woods of Brightwood, west of {area:42} and north of the road. Pull them one at a time."] = "Die Worgen halten die Wälder des Schattenhains, westlich von {area:42} und nördlich der Straße. Zieh sie einzeln.",

	-- Step 10: Nightbane Dark Runners
	-- plural, as words: Nightbane Dark Runners = {npc:205} Nightbane Dark Runner
	["Nightbane Dark Runners"] = "Dunkelläufer der Nachtheuler",
	-- {area:42} Darkshire
	["The Dark Runners prowl the woods south of the road, west of {area:42}."] = "Die Dunkelläufer streifen durch die Wälder südlich der Straße, westlich von {area:42}.",

	-- Step 12: The Insane Ghoul
	-- {npc:511} Insane Ghoul
	["The {npc:511}"] = "{npc:511}",
	-- {npc:511} Insane Ghoul · {area:121} Tranquil Gardens Cemetery · {area:42} Darkshire · {npc:663} Calor
	-- plural, as words: Nightbane Vile Fangs = {npc:206} Nightbane Vile Fang
	["The {npc:511} hides in the small crypt by the {area:121}, south of {area:42}. {npc:663}'s Nightbane Vile Fangs and Tainted Ones (level 29-31) roam the woods around it: they come at the end of this guide, a level later."] = "{npc:511} versteckt sich in der kleinen Gruft am {area:121}, südlich von {area:42}. {npc:663}s Faulreißer der Nachtheuler und Verderbte (Stufe 29-31) streifen durch die Wälder darum herum: Sie kommen am Ende dieses Guides, eine Stufe später.",
	-- {item:1946} Mary's Looking Glass
	["{item:1946}; inside"] = "{item:1946}; drinnen",

	-- Step 13: Darkshire
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}, inside"] = "{npc:276}, drinnen",

	-- Step 14: Vul'Gol Ogre Mound: kill these as you meet them
	-- {area:93} Vul'Gol Ogre Mound
	["{area:93}: kill these as you meet them"] = "{area:93}: Töte diese, sobald sie dir begegnen",
	-- {area:42} Darkshire · {object:119} Abercrombie's Crate · {npc:300} Zzarc' Vul
	["Head south-west from {area:42} to the ogre mound. {object:119} sits in the camp at its entrance; Splinter Fist ogres guard it. {npc:300} is inside the ogre mound's cave: go in by the cave mouth on the mound's west side."] = "Geh von {area:42} nach Südwesten zum Ogerhügel. {object:119} steht im Lager an dessen Eingang; Splitterfaust-Oger bewachen es. {npc:300} ist in der Höhle des Ogerhügels: Geh durch den Höhleneingang an der Westseite des Hügels hinein.",
	-- {npc:272273} Lost Watcher · {quest:96138} Merrick's Bow
	["Only if a {npc:272273} dropped {quest:96138}: right-click it"] = "Nur falls ein {npc:272273} {quest:96138} fallen ließ: Rechtsklick darauf",
	["Below ground"] = "Unter der Erde",

	-- Step 15: Defias Strongbox
	-- {zone:1431} Duskwood · {area:94} Raven Hill · {zone:1436} Westfall
	["The Defias camp lies in the south-west of {zone:1431}, south of {area:94} near the {zone:1436} border. The strongbox stands among the tents."] = "Das Lager der Defias liegt im Südwesten des {zone:1431}, südlich von {area:94} nahe der Grenze zu {zone:1436}. Die Geldkassette steht zwischen den Zelten.",
	-- {item:5947} Defias Docket
	["{item:5947}; inside"] = "{item:5947}; drinnen",
	-- {npc:272284} Lost Defender · {quest:79363} Silvia's Sword
	["Only if a {npc:272284} dropped {quest:79363}: right-click it"] = "Nur wenn ein {npc:272284} {quest:79363} fallen gelassen hat: Rechtsklick darauf",

	-- Step 17: Raven Hill Cemetery: kill these as you meet them
	-- {area:492} Raven Hill Cemetery
	["{area:492}: kill these as you meet them"] = "{area:492}: Töte diese, wenn sie dir begegnen",
	-- {area:492} Raven Hill Cemetery · {npc:522} Mor'Ladim · {npc:771} Commander Felstrom
	-- plural, as words: Plague Spreaders = {npc:604} Plague Spreader · Skeletal Warders = {npc:785} Skeletal Warder
	["The Plague Spreaders walk the northern half of the {area:492}. Work the Skeletal Warders, Raiders and Healers on the northern graves and crypt edge, well north of {npc:522}'s (35, elite) southern patrol loop and away from {npc:771} (32, rare).\nCareful: The skeletons in the catacombs are packed close together, so pull them one at a time on the northern edge."] = "",
	-- {npc:785} Skeletal Warder · {npc:522} Mor'Ladim
	["{npc:785} (northern graves, away from {npc:522})"] = "",
	-- {npc:1110} Skeletal Raider
	["{npc:1110} (northern graves)"] = "",
	-- {npc:787} Skeletal Healer
	["{npc:787} (northern graves)"] = "",
	-- {npc:272291} Lost Knight · {quest:79362} Grant's Shield
	["Only if a {npc:272291} dropped {quest:79362}: right-click it"] = "Nur wenn ein {npc:272291} {quest:79362} fallen gelassen hat: Rechtsklick darauf",
	-- {item:281146} Grant's Mace
	["{item:281146}, from the skeletons"] = "{item:281146}, von den Skeletten",

	-- Step 18: The Weathered Grave
	-- {npc:311} Sven Yorgen · {npc:268} Sirra Von'Indi · {area:42} Darkshire
	["The grave stands among the skeletons at the cemetery's north-west corner, on the way to {npc:311}. Its quest and the next are talk-only, to {npc:268} and Commander Althea in {area:42}: level 35 quests, but no fight."] = "Das Grab steht zwischen den Skeletten an der Nordwestecke des Friedhofs, auf dem Weg zu {npc:311}. Diese Quest und die nächste sind reine Gespräche mit {npc:268} und Commander Althea in {area:42}: Quests der Stufe 35, aber ohne Kampf.",

	-- Step 19: Sven Yorgen's Camp
	-- {npc:311} Sven Yorgen
	["{npc:311}'s Camp"] = "{npc:311}s Lager",
	-- {npc:1212} Bishop Farthing · {zone:1453} Stormwind
	["For {npc:1212} in {zone:1453}, in the next guide"] = "Für {npc:1212} in {zone:1453}, im nächsten Guide",

	-- Step 20: Back to Darkshire
	-- {area:42} Darkshire
	["Back to {area:42}"] = "Zurück nach {area:42}",
	-- {area:42} Darkshire · {npc:311} Sven Yorgen · {zone:1431} Duskwood
	["Hearth back to {area:42} (bound at the start of this guide): {npc:311}'s camp is at the far west of {zone:1431}."] = "Mit dem Ruhestein zurück nach {area:42} (am Anfang dieses Guides gesetzt): {npc:311}s Lager liegt ganz im Westen von {zone:1431}.",
	-- {npc:263} Lord Ello Ebonlocke
	["{npc:263}, in the town hall"] = "{npc:263}, im Rathaus",
	-- {npc:268} Sirra Von'Indi
	["{npc:268}, in the house behind the town hall"] = "{npc:268}, im Haus hinter dem Rathaus",
	["Wait a moment, then speak with her again"] = "Warte einen Moment und sprich sie dann erneut an",
	-- {npc:840} Watcher Backus · {area:42} Darkshire
	["{npc:840} walks around {area:42}: look inside the circle on the map"] = "{npc:840} läuft um {area:42} herum: Schau in den Kreis auf der Karte",
	-- {npc:482} Elling Trias · {zone:1453} Stormwind
	["For {npc:482} in {zone:1453}, in the next guide"] = "Für {npc:482} in {zone:1453}, im nächsten Guide",

	-- Step 21: Nightbane Vile Fangs and Tainted Ones
	-- plural, as words: Nightbane Vile Fangs = {npc:206} Nightbane Vile Fang
	["Nightbane Vile Fangs and Tainted Ones"] = "Faulreißer der Nachtheuler und Verderbte",
	-- {area:42} Darkshire · {area:121} Tranquil Gardens Cemetery · {spell:8282} Curse of Blood
	["The strongest worgen roam the woods south of {area:42}, west and south of the {area:121}.\nCareful: {spell:8282} lasts 10 minutes and adds 13 to each hit of physical damage you take.\nCareful: Some worgen outside the cave stand in groups, including one camp of four. To avoid adds, pull them one at a time from the raised ground next to the cave entrance.\nCareful: Gutspill, a level 32 abomination, walks these woods: let it pass."] = "Die stärksten Worgen streifen durch die Wälder südlich von {area:42}, westlich und südlich des {area:121}.\nVorsicht: {spell:8282} hält 10 Minuten an und erhöht jeden physischen Schaden, den du erleidest, um 13.\nVorsicht: Einige Worgen vor der Höhle stehen in Gruppen, darunter ein Lager mit vier. Um zusätzliche Mobs zu vermeiden, zieh sie einzeln von der erhöhten Stelle neben dem Höhleneingang.\nVorsicht: Gutspill, eine Monstrosität der Stufe 32, läuft durch diese Wälder: Lass sie vorbeiziehen.",

	-- Step 22: Calor and Jonathan Carevin
	-- {npc:663} Calor · {npc:661} Jonathan Carevin
	["{npc:663} and {npc:661}"] = "{npc:663} und {npc:661}",
	-- {npc:661} Jonathan Carevin · {npc:633} Elaine Carevin
	["{npc:661}, by {npc:633}'s house; inside"] = "{npc:661}, beim Haus von {npc:633}; drinnen",

	-- Step 23: Viktori Prism'Antras
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}'s house stands at the east end of town, on the way to the flight master."] = "Das Haus von {npc:276} steht am Ostende der Stadt, auf dem Weg zum Flugmeister.",
	["Inside"] = "Drinnen",

	-- Step 24: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "Flieg nach {area:150}",
	-- {area:42} Darkshire
	["{area:42} flight master"] = "Flugmeister von {area:42}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to Menethil"] = "Zurück nach Menethil",
	-- ["Bluegill Raiders"] = "Räuber der Blaukiemen",
	-- ["Dragonmaw camp"] = "Lager der Dragonmaw",
	-- ["Dragonmaw catapult"] = "Katapult der Dragonmaw",
	-- ["Follow the canyons east to the salt flats. The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "Folge den Schluchten nach Osten zur Salzebene. Die Goblins und Gnome der {area:2240} sind neutral und geben beiden Fraktionen Quests.",
	-- ["Follow the coast north to the wrecked ship. Cursed Sailors walk the beach, Cursed Marines the deck; {npc:1159} stands on the beach by the bow. Giant Wetlands Crocolisks lurk on the coast just north of it."] = "Folge der Küste nach Norden zum Schiffswrack. Verfluchte Seemänner wandeln am Strand, Verfluchte Marinesoldaten an Deck; {npc:1159} steht am Strand beim Bug. Riesige Sumpflandkrokilisken lauern an der Küste gleich nördlich davon.",
	-- ["Follow the coast north-east past the wreck: the Bluegill Raiders hold the marsh beyond the Giant Crocolisks."] = "Folge der Küste nach Nordosten am Wrack vorbei: Die Räuber der Blaukiemen halten den Sumpf hinter den Riesigen Krokilisken.",
	-- ["Follow the road east to the excavation site."] = "Folge der Straße nach Osten zu Whelgars Ausgrabungsstätte.",
	-- ["For the Dragonmaw catapult, on the {zone:1437} loop of the next guide"] = "Für das Katapult der Dragonmaw, auf der Runde durch das {zone:1437} im nächsten Guide",
	-- ["For {npc:1284} in {zone:1453}, in the next guide"] = "Für {npc:1284} in {zone:1453}, im nächsten Guide",
	-- ["For {npc:4048} in {zone:1444}, much later"] = "Für {npc:4048} in {zone:1444}, viel später",
	-- ["For {quest:5762} in Stranglethorn, later"] = "Für {quest:5762} im Schlingendorntal, später",
	-- ["From Theramore follow the road west out of Dustwallow into the {zone:1413} and south along it; give {area:378} a wide berth. {area:485} at the {zone:1413}' south end takes you down into {zone:1441}. The journal lies at the foot of the lift."] = "Folge von Theramore der Straße nach Westen aus den Marschen von Dustwallow ins {zone:1413} und dann nach Süden; mach einen großen Bogen um {area:378}. {area:485} am Südende des {zone:1413} bringt dich hinab nach {zone:1441}. Das Tagebuch liegt am Fuß des Aufzugs.",
	-- ["From {npc:352} in {zone:1453}"] = "Von {npc:352} in {zone:1453}",
	-- ["Head back west along the road to {area:150}."] = "Geh zurück nach Westen entlang der Straße nach {area:150}.",
	-- ["Head east again to the Dragonmaw camp. The four sets of Attack Plans lie in the {area:1036}; {npc:2091}, an elite, stands in the camp too."] = "Geh wieder nach Osten zum Lager der Drachenmaul. Die vier Sätze Angriffspläne liegen im {area:1036}; {npc:2091}, ein Elite, steht ebenfalls im Lager.",
	-- ["Head east to the ogre mound. {object:119} sits in the camp at its entrance; Splinter Fist ogres guard it."] = "Geh nach Osten zum Ogerhügel. {object:119} steht im Lager an seinem Eingang; Ogern der Splitterfaust bewachen es.",
	-- ["Head south-west from {area:42} to the ogre mound. {object:119} sits in the camp at its entrance; Splinter Fist ogres guard it."] = "Geh von {area:42} nach Südwesten zum Ogerhügel. {object:119} steht im Lager an dessen Eingang; Splinter-Fist-Oger bewachen es.",
	-- ["Head west along the road; the hermit's shack stands north-east of the {area:492}."] = "Geh entlang der Straße nach Westen; die Hütte des Einsiedlers steht nordöstlich des {area:492}.",
	-- ["Her house stands on the hill south-east of {area:42}."] = "Ihr Haus steht auf dem Hügel südöstlich von {area:42}.",
	-- ["Nightbane Shadow Weavers"] = "Schattenwirker der Nachtheuler",
	-- ["Nightbane Vile Fangs and the {npc:511}"] = "Faulreißer der Nachtheuler und der {npc:511}",
	-- ["No {item:4371} for {quest:174}? {npc:3133} sells it in the house beside {npc:276}, in limited stock; {npc:1448} in {area:150} sells it too."] = "Kein {item:4371} für {quest:174}? {npc:3133} verkauft sie im Haus neben {npc:276}, in begrenzter Menge; {npc:1448} in {area:150} verkauft sie auch.",
	-- ["On the road south through the {zone:1413}, {npc:6244} camps east of the road, north-east of {area:378}; come in from the east and keep clear of the Horde guards."] = "Auf der Straße nach Süden durch das {zone:1413} lagert {npc:6244} östlich der Straße, nordöstlich von {area:378}; komm von Osten und halte dich von den Wachen der Horde fern.",
	-- ["Plague Spreaders"] = "Seuchenverbreiter",
	-- ["Ride back west along the road to {area:150}."] = "Reite die Straße zurück nach Westen nach {area:150}.",
	-- ["Ride east again to the Dragonmaw camp. The four sets of Attack Plans lie in the {area:1036}; {npc:2091}, an elite, stands in the camp too."] = "Reite wieder nach Osten zum Lager der Dragonmaw. Die vier Sätze Angriffspläne liegen im {area:1036}; {npc:2091}, ein Elite, steht ebenfalls im Lager.",
	-- ["Ride east again; the catapult stands at the Dragonmaw camp south of the road."] = "Reite wieder nach Osten; das Katapult steht im Lager der Dragonmaw südlich der Straße.",
	-- ["Ride east to the ogre mound. {item:1349} sits in the camp at its entrance; Splinter Fist ogres guard it."] = "Reite nach Osten zum Ogerhort Vul'Gol. {item:1349} liegt im Lager am Eingang; Oger der Splitterfäuste bewachen es.",
	-- ["Ride east to the ogre mound. {object:119} sits in the camp at its entrance; Splinter Fist ogres guard it."] = "Reite nach Osten zum Ogerhügel. {object:119} steht im Lager an seinem Eingang; Oger der Splitterfäuste bewachen sie.",
	-- ["Ride west along the road; the hermit's shack stands north-east of the {area:492}."] = "Reite die Straße nach Westen; die Hütte des Einsiedlers steht nordöstlich des {area:492}.",
	-- ["Skeletal Raiders, Healers and Warders hold the west part of the cemetery, just east of {npc:311}'s camp."] = "Skeletträuber, Skelettheiler und Skelettwärter halten den Westteil des Friedhofs, gleich östlich von {npc:311}s Lager.",
	-- ["Take the boat from Menethil's pier to {area:513} in {zone:1445}."] = "Nimm das Boot vom Pier von Menethil nach {area:513} in den {zone:1445}.",
	-- ["The Defias camp lies in the south-west of {area:10}, south of {area:94} near the {zone:1436} border. The strongbox stands among the tents."] = "Das Lager der Defias liegt im Südwesten des {area:10}, südlich von {area:94} nahe der Grenze zu {zone:1436}. Die Geldkassette steht zwischen den Zelten.",
	-- ["The Dragonmaw orcs camp east of the excavation site. Raiders and Swamprunners carry the war banners."] = "Die Orcs der Dragonmaw lagern östlich der Ausgrabungsstätte. Räuber und Sumpfläufer tragen die Kriegsbanner.",
	-- ["The Plague Spreaders walk the northern half of the {area:492}. {npc:522}, an elite, wanders the graves: keep away from him."] = "Die Seuchenverbreiter wandeln in der nördlichen Hälfte des {area:492}. {npc:522}, ein Elite, wandert zwischen den Gräbern: Halte dich von ihm fern.",
	-- ["The Plague Spreaders walk the northern half of the {area:492}. {npc:522}, an elite, wanders the graves: keep away from him.\nSkeletal Raiders, Healers and Warders hold the west part of the cemetery, just east of {npc:311}'s camp.\nCareful: The skeletons in the catacombs are packed close together, so you can easily pull extra mobs."] = "Die Plague Spreaders laufen in der nördlichen Hälfte des {area:492} umher. {npc:522}, ein Elite, wandert zwischen den Gräbern: Halte Abstand zu ihm.\nSkeletal Raiders, Healers und Warders halten den westlichen Teil des Friedhofs, direkt östlich des Lagers von {npc:311}.\nVorsicht: Die Skelette in den Katakomben stehen dicht beieinander, sodass du leicht zusätzliche Mobs ziehst.",
	-- ["The captain walks the deck of the wrecked ship; his strongbox sits in the hold."] = "Der Kapitän wandelt auf dem Deck des Schiffswracks; seine Geldkassette steht im Laderaum.",
	-- ["The dig and {npc:1353}"] = "Die Ausgrabung und {npc:1353}",
	-- ["The grave stands among the skeletons at the cemetery's north-west corner, on the way to {npc:311}. Its quest and the next are talk-only, to {npc:268} and Commander Althea in {area:42}: level 35 from level 28, but no fight."] = "Das Grab steht zwischen den Skeletten an der Nordwestecke des Friedhofs, auf dem Weg zu {npc:311}. Diese Quest und die nächste sind reine Gespräche mit {npc:268} und Commander Althea in {area:42}: Stufe 35 ab Stufe 28, aber ohne Kampf.",
	-- ["The next step, Defeat Nek'rosh, pits you against an elite chieftain: skip it."] = "Der nächste Schritt, Sieg über Nek'rosh, stellt dich gegen einen Elite-Häuptling: Überspring ihn.",
	-- ["The relics lie in the dig itself. {npc:1353}, a big Razormaw, prowls the raptor valley just west of it."] = "Die Relikte liegen in der Ausgrabung selbst. {npc:1353}, ein großer Scharfzahn, streift durch das Raptorental gleich westlich davon.",
	-- ["The salt flats"] = "Die Salzebene",
	-- ["The strongest worgen roam the woods south of {area:42}, west and south of the {area:121}. The {npc:511} hides in the small crypt by the cemetery."] = "Die stärksten Worgen streifen durch die Wälder südlich von {area:42}, westlich und südlich des {area:121}. Der {npc:511} versteckt sich in der kleinen Gruft beim Friedhof.",
	-- ["The strongest worgen roam the woods south of {area:42}, west and south of the {area:121}. The {npc:511} hides in the small crypt by the cemetery.\nCareful: {spell:8282} lasts 10 minutes and adds 13 to each hit of physical damage you take.\nCareful: Some worgen outside the cave stand in groups, including one camp of four. To avoid adds, pull them one at a time from the raised ground next to the cave entrance."] = "Die stärksten Worgen streifen durch die Wälder südlich von {area:42}, westlich und südlich des {area:121}. Der {npc:511} versteckt sich in der kleinen Gruft am Friedhof.\nVorsicht: {spell:8282} hält 10 Minuten an und erhöht jeden physischen Schaden, den du erleidest, um 13.\nVorsicht: Einige Worgen vor der Höhle stehen in Gruppen, darunter ein Lager mit vier. Um zusätzliche Mobs zu vermeiden, zieh sie einzeln von der erhöhten Stelle neben dem Höhleneingang.",
	-- ["The wreck of the Third Fleet"] = "Das Wrack der Dritten Flotte",
	-- ["To Theramore"] = "Nach Theramore",
	-- ["{area:492}, west"] = "{area:492}, Westen",
	-- ["{item:2594}, from {npc:1464}"] = "{item:2594}, von {npc:1464}",
	-- ["{item:2661}: the {object:331}"] = "{item:2661}: die {object:331}",
	-- ["{item:4371}, from {npc:3133}, if you have none"] = "{item:4371}, von {npc:3133}, falls du keine hast",
	-- ["{npc:1078} and Whelgar"] = "{npc:1078} und Whelgar",
	-- ["{npc:1217}, upstairs in the inn"] = "{npc:1217}, oben im Gasthaus",
	-- ["{npc:1239}, in the inn"] = "{npc:1239}, im Gasthaus",
	-- ["{npc:2104}, by the keep"] = "{npc:2104}, bei der Burg",
	-- ["{npc:2104}, in {area:2103}"] = "{npc:2104}, in {area:2103}",
	-- ["{npc:267}, in the town hall"] = "{npc:267}, im Rathaus",
	-- ["{npc:276}, at the east end of town"] = "{npc:276}, am Ostende des Orts",
	-- ["{npc:4454}: for Martek in the {zone:1418}, later"] = "{npc:4454}: für Martek im {zone:1418}, später",
	-- ["{npc:661}, by {npc:633}'s house"] = "{npc:661}, beim Haus von {npc:633}",
	-- ["{npc:663}, by the town hall"] = "{npc:663}, beim Rathaus",
	-- ["{npc:840}, at the north entrance of town"] = "{npc:840}, am Nordeingang des Orts",
	-- ["{object:19868} lies all over the flats. Scorpid Reavers, Sparkleshell Tortoises and Saltstone Basilisks roam the north half, Crystalhides, Scorpid Terrors and Snappers the middle, and the Gazers (34-35, five levels above you: one at a time) the far south. Vultures circle over all of it."] = "{object:19868} liegt überall in der Ebene. Skorpidhäscher, Spiegelpanzerschildkröten und Salzsteinbasilisken streifen durch die Nordhälfte, Salzsteinkristallhäute, Skorpidschrecker und Spiegelpanzerschnapper durch die Mitte und die Salzsteinstarrer (34-35, fünf Stufen über dir: einzeln) durch den äußersten Süden. Salzwüstengeier kreisen über allem.",
	-- ["{quest:1738}: in {zone:1440}, on the way to {zone:1443}"] = "{quest:1738}: in {zone:1440}, auf dem Weg nach {zone:1443}",
	-- ["{quest:65602}: the incubus, beside the succubus; the {item:190309} is near the {quest:1738}"] = "{quest:65602}: der Inkubus, neben dem Sukkubus; das {item:190309} liegt nahe {quest:1738}",
	-- ["{quest:98221}: {quest:465} comes after it on Forever"] = "{quest:98221}: {quest:465} folgt darauf in Forever",
}
