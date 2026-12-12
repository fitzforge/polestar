-- German (deDE): the guide forever/alliance/06-ashenvale (forever/alliance/06-ashenvale.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Kerlonian Evershade
	-- {npc:11218} Kerlonian Evershade · {area:448} Grove of the Ancients · {area:442} Auberdine · {item:13536} Horn of Awakening · {zone:1439} Darkshore
	["{npc:11218} sleeps beside Arbal at the {area:448}, back north from the glaive (Druids: south along the road from {area:442}). His quest gives the {item:13536}, which wakes him, and he falls asleep again on the way south to his bag at the southern edge of {zone:1439}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "{npc:11218} schläft neben Arbal am {area:448}, zurück nördlich der Gleve (Druiden: südlich entlang der Straße von {area:442}). Seine Quest gibt das {item:13536}, das ihn weckt, und er schläft auf dem Weg nach Süden zu seinem Beutel wieder ein, am südlichen Rand von {zone:1439}.\nAchtung: Entlang der Straße greifen geskriptete Hinterhalte aus je drei Gegnern an.",
	-- {npc:11218} Kerlonian Evershade · {zone:1439} Darkshore · {npc:11219} Liladris Moonriver · {area:413} Maestra's Post
	["Escort {npc:11218} south along the road to his bag at the southern edge of {zone:1439}, then go on to {npc:11219} at {area:413}."] = "Eskortiere {npc:11218} auf der Straße nach Süden bis zu seiner Tasche am Südrand von {zone:1439}, geh dann weiter zu {npc:11219} bei {area:413}.",

	-- Step 4: Bathran's Haunt: kill these as you meet them
	-- {area:411} Bathran's Haunt
	["{area:411}: kill these as you meet them"] = "{area:411}: Töte diese, wenn sie dir begegnen",
	-- {area:411} Bathran's Haunt · {item:5366} Glowing Soul Gem
	["North of Maestra's Post, plant bundles lie around the ruins of {area:411}. Dark Strand cultists hold the ruins just south of them: any of them can drop the {item:5366}."] = "Nördlich von Maestras Posten liegen Pflanzenbündel um die Ruinen von {area:411}. Kultisten des dunklen Strangs halten die Ruinen gleich südlich davon: Jeder von ihnen kann {item:5366} fallen lassen.",
	-- {quest:1010} Bathran's Hair
	["{quest:1010}, from the plant bundles"] = "{quest:1010}, von den Pflanzenbündeln",

	-- Step 6: Astranaar
	-- {area:413} Maestra's Post · {npc:3845} Shindrell Swiftfire · {npc:4079} Sentinel Thenysil · {npc:3996} Faldreas Goeth'Shael · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["The road from {area:413} comes in by the flight master: {npc:3845} and {npc:4079} stand there, {npc:3996} just east of them, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Die Straße aus {area:413} kommt beim Flugmeister an: {npc:3845} und {npc:4079} stehen dort, {npc:3996} direkt östlich von ihnen, {npc:3691} im Gasthaus, {npc:3894} im Gebäude dahinter.",
	-- {npc:3996} Faldreas Goeth'Shael · {npc:3994} Keeper Albagorm · {area:467} Stonetalon Peak
	["{npc:3996}: for {npc:3994} at {area:467}, at the end of the Stonetalon trip"] = "{npc:3996}: für {npc:3994} in {area:467}, am Ende des Stonetalon-Ausflugs",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}, in the inn"] = "{npc:3691}, im Gasthaus",
	-- {npc:3691} Raene Wolfrunner · {quest:990} Trek to Ashenvale · {area:442} Auberdine
	["{npc:3691}: {quest:990}, from {area:442}"] = "{npc:3691}: {quest:990}, aus {area:442}",
	-- {npc:3691} Raene Wolfrunner · {npc:3987} Dal Bloodclaw
	["{npc:3691}: {npc:3987}, north of town, at the end of this visit"] = "{npc:3691}: {npc:3987}, nördlich der Stadt, am Ende dieses Besuchs",
	-- {npc:3894} Pelturas Whitemoon
	["{npc:3894}, inside"] = "{npc:3894}, drinnen",

	-- Step 7: Elune's Tear
	-- {area:415} Astranaar
	["The tears glow on the small isle east of {area:415}."] = "Die Tränen leuchten auf der kleinen Insel östlich von {area:415}.",

	-- Step 8: Astranaar
	-- {area:415} Astranaar · {npc:3894} Pelturas Whitemoon
	["Back to {area:415} on the way to the west: {npc:3894} is inside the building beyond the inn."] = "Zurück nach {area:415} auf dem Weg nach Westen: {npc:3894} ist im Gebäude hinter dem Gasthaus.",

	-- Step 9: The Ruins of Stardust
	-- {area:415} Astranaar · {area:421} Mystral Lake
	-- plural, as words: Shadethicket Raincallers = {npc:3783} Shadethicket Raincaller
	["South-west from {area:415}: west of {area:421}, the stardust bushes grow among the ruins.\nCareful: Shadethicket Raincallers and Wood Shapers (22–24) stand among the bushes. Clear one bush at a time; don’t run through the camp."] = "Südwestlich von {area:415}: westlich von {area:421}, wachsen die Stardust-Büsche zwischen den Ruinen.\nVorsicht: Schattendickichtregenrufer und Wood Shapers (22–24) stehen zwischen den Büschen. Räume einen Busch nach dem anderen ab; lauf nicht durch das Lager.",

	-- Step 10: Ilkrud Magthrull
	-- {area:418} The Ruins of Stardust · {area:417} Fire Scar Shrine · {npc:3664} Ilkrud Magthrull
	["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Careful: two Felslayers (22-23) stand right beside {npc:3664} (24), a caster who summons voidwalkers once he is below half health. Pull the Felslayers away one at a time first, then interrupt {npc:3664} or kill him fast. If your class struggles at this level, bring a friend."] = "Von {area:418} geht es nach Nordwesten zu {area:417}, und du gehst von der Ostseite hinein: {npc:3664} und seine Wachen halten dort drinnen einen Hügel. Vorsicht: Zwei Felslayers (22-23) stehen direkt neben {npc:3664} (24), einem Zauberer, der Leerwandler beschwört, sobald er unter der Hälfte seiner Gesundheit ist. Zieh zuerst die Felslayers einzeln weg, unterbrich dann {npc:3664} oder töte ihn schnell. Wenn deine Klasse auf dieser Stufe Mühe hat, nimm einen Freund mit.",

	-- Step 11: Shrine of Aessina
	-- {area:417} Fire Scar Shrine · {npc:3585} Therysil · {area:416} Shrine of Aessina
	["North of the {area:417}, {npc:3585} waits at the {area:416}."] = "Nördlich des {area:417} wartet {npc:3585} am {area:416}.",

	-- Step 12: Teronis' Corpse
	-- {area:441} Lake Falathim · {item:5463} Glowing Gem
	["North again to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Wieder nach Norden zum Ufer von {area:441}. Teronis liegt unter den Saltspittle-Murlocs; jeder Murloc kann {item:5463} fallen lassen.",

	-- Step 13: Maestra's Post
	-- {area:413} Maestra's Post
	["North-east from the lake to {area:413}."] = "Nordöstlich vom See zu {area:413}.",
	-- {npc:3663} Delgren the Purifier · {zone:1440} Ashenvale
	["{npc:3663}: its circles are for your next {zone:1440} visit, at about 30"] = "{npc:3663}: seine Kreise sind für deinen nächsten {zone:1440}-Besuch, bei etwa Stufe 30",

	-- Step 14: The Zoram Strand
	-- {area:413} Maestra's Post · {area:414} Zoram Strand · {npc:3846} Talen
	["West from {area:413} to the coast, then north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "Westlich von {area:413} bis zur Küste, dann nach Norden zum {area:414}. {npc:3846} lagert am Strand; Wrathtail-Naga bevölkern die Küste.",
	-- {item:5424} Ancient Statuette
	["{item:5424}, in the ruins on the shore"] = "{item:5424}, in den Ruinen am Ufer",
	-- {item:5490} Wrathtail Head
	["{item:5490}: any Wrathtail naga on the strand"] = "{item:5490}: jeder Wrathtail-Naga am Strand",

	-- Step 16: Ruuzel
	-- {quest:1009} Ruuzel · {area:414} Zoram Strand
	["{quest:1009} and his Wrathtail guards stand on the small islet just off the northern tip of the {area:414}: swim across to it."] = "{quest:1009} und seine Zornschwanzwachen stehen auf der kleinen Insel direkt vor der Nordspitze von {area:414}: Schwimm hinüber.",

	-- Step 17: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {npc:4787} Argent Guard Thaelrid · {zone:1457} Darnassus
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. The way in is the sunken ruins at the north end of the strand: go down the stairs into the pit, swim through the tunnels under the wall, past the blue crystals, to the portal.\nInside: the naga and the satyrs drop the Corrupted Brain Stems for Gershala. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, has a quest for {zone:1457}, which this route leaves to the Dungeons page."] = "{area:2797} ist ein Dungeon für eine Gruppe aus fünf Spielern, etwa Stufe 22 bis 30; ein kompletter Run dauert etwa eine Stunde. Der Weg hinein führt durch die versunkenen Ruinen am Nordende des Strands: Steig die Treppe in die Grube hinab und schwimm durch die Tunnel unter der Mauer, an den blauen Kristallen vorbei, zum Portal.\nDrinnen: Die Naga und Satyrn lassen die verderbten Hirnstämme für Gershala fallen. {npc:4787} hat an einem Lagerfeuer in einem Unterwasser-Nebenraum von Ghamoo-ras Raum eine Quest für {zone:1457}, die diese Route der Seite „Dungeons“ überlässt.",
	-- {quest:1275} Researching the Corruption
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{quest:1275}: Corrupted Brain Stems"] = "{quest:1275}: Verderbte Hirnstämme",

	-- Step 19: Astranaar
	-- {area:415} Astranaar · {area:414} Zoram Strand · {npc:3845} Shindrell Swiftfire · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["Hearth to {area:415}, where your hearthstone is bound, or follow the road east from the {area:414}: {npc:3845} stands by the flight master, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Reise per Ruhestein nach {area:415}, wo dein Ruhestein gebunden ist, oder folge der Straße nach Osten vom {area:414}: {npc:3845} steht beim Flugmeister, {npc:3691} im Gasthaus, {npc:3894} in dem Gebäude dahinter.",
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845}: the Pridewings, on the way north through Stonetalon"] = "{npc:3845}: die Pridewings, auf dem Weg nach Norden durch Stonetalon",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}: the Foulweald, after Stonetalon"] = "{npc:3691}: der Foulweald, nach Stonetalon",

	-- Step 20: Stonetalon Mountains
	-- {area:421} Mystral Lake · {area:1276} Talondeep Path · {area:461} Windshear Crag · {area:2160} Windshear Mine
	["Head south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}, north of the {area:2160}."] = "Geh nach Süden an {area:421} vorbei in den Tunnel {area:1276}; er kommt im {area:461} im Steinkrallengebirge heraus, nördlich der {area:2160}.",

	-- Step 21: Piznik
	-- {npc:4276} Piznik · {area:2160} Windshear Mine
	["{npc:4276}'s defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone.\n{npc:4276} mines at the bottom of the {area:2160} at the east end of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails."] = "Die Verteidigung für {npc:4276} ist auf dieser Stufe allein schwer: Eine Gruppe wird empfohlen, such dir Leute dafür. Überspring sie, wenn du allein bist.\n{npc:4276} baut am Grund der {area:2160} am Ostende des Felsens ab, hinter ihren Kobolden (Stufe 19-23). Sprich mit ihm und halte ihn dann fünf Minuten am Leben, während er abbaut: Ein Dutzend oder mehr Kobolde greifen ihn in Wellen an, zuerst Nahkämpfer, dann Zauberwirker, und die Kobolde der Mine erscheinen mitten im Kampf neu. Wenn er stirbt, schlägt die Quest fehl.",
	["Below ground"] = "Unter der Erde",
	-- {npc:4276} Piznik
	["Keep {npc:4276} alive while he mines, below ground"] = "Halte {npc:4276} am Leben, während er abbaut, unter der Erde",

	-- Step 22: Windshear Crag
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle · {area:1076} Webwinder Path
	["{npc:4080} and {npc:4077} camp on the {area:1076}, south-west of the mine."] = "{npc:4080} und {npc:4077} lagern am {area:1076}, südwestlich der Mine.",

	-- Step 23: Ziz Fizziks: Gerenzo's Orders
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle
	["His hut stands just north of {npc:4080} and {npc:4077}."] = "Seine Hütte steht direkt nördlich von {npc:4080} und {npc:4077}.",
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, drinnen",

	-- Step 24: Ziz Fizziks
	-- {quest:1483} Ziz Fizziks
	["{quest:1483}, inside"] = "{quest:1483}, drinnen",

	-- Step 25: Windshear Crag: kill these as you meet them
	-- {area:461} Windshear Crag
	["{area:461}: kill these as you meet them"] = "{area:461}: Töte diese, wenn sie dir begegnen",
	-- {area:461} Windshear Crag
	["The Venture Co. clear the forest of {area:461}. Loggers and Deforesters work all over it; the Operators run the shredders and one carries the blueprints."] = "Die Venture Co. rodet den Wald von {area:461}. Holzarbeiter und Roder arbeiten überall; die Maschinenführer steuern die Schredder, und einer trägt die Baupläne.",

	-- Step 26: Webwinder Path
	["Inside"] = "Drinnen",

	-- Step 27: Night Elf Courier
	-- {area:1076} Webwinder Path · {npc:16458} Innkeeper Faralia · {area:467} Stonetalon Peak
	["West from the {area:1076} along the road, past the Pridewing slopes: the courier waits by the road on their west side. His supplies drop from the Pridewings, and {npc:16458} at {area:467}, at the end of the road north, takes them."] = "Westlich vom {area:1076} entlang der Straße, vorbei an den Pridewing-Hängen: der Kurier wartet am Straßenrand auf ihrer Westseite. Seine Vorräte fallen von den Pridewings, und {npc:16458} in {area:467}, am Ende der Straße nach Norden, nimmt sie an.",

	-- Step 28: The Pridewings
	["The Pridewings"] = "Die Pridewings",
	-- {npc:5928} Sorrow Wing
	-- plural, as words: Pridewing Wyverns = {npc:4012} Pridewing Wyvern
	["Pridewing Wyverns (21-22) and Consorts (22-23) nest on the slopes either side of the road, Skyhunters (23-24) a little further north-east. Any of them drops the venom sacs and the courier's supplies: start with the Consorts right beside the courier and work back along the road.\nCareful: {npc:5928}, a rare elite wyvern (27), flies over the Pridewing slopes and the road north: leave it alone."] = "Stolzschwingen-Wyverne (21-22) und Gefährten (22-23) nisten an den Hängen zu beiden Seiten der Straße, Himmelsjäger (23-24) ein wenig weiter nordöstlich. Alle von ihnen lassen die Giftdrüsen und die Vorräte des Kuriers fallen: fang mit den Gefährten direkt beim Kurier an und arbeite dich von dort aus die Straße entlang vor.\nVorsicht: {npc:5928}, eine seltene Elite-Wyverne (27), fliegt über die Stolzschwingen-Hänge und die Straße nach Norden: lass sie in Ruhe.",

	-- Step 29: Stonetalon Peak
	-- {area:467} Stonetalon Peak · {npc:3994} Keeper Albagorm · {npc:16458} Innkeeper Faralia
	["North along the road to {area:467}: {npc:3994} stands by the flight master, {npc:16458} in the inn just west of them."] = "Nach Norden entlang der Straße nach {area:467}: {npc:3994} steht beim Flugmeister, {npc:16458} im Gasthaus direkt westlich von ihnen.",
	-- {quest:1057} Reclaiming the Charred Vale · {zone:1443} Desolace
	["{quest:1057}: cleared on the {zone:1443} guide's pass through the vale"] = "",
	-- {npc:16458} Innkeeper Faralia
	["{npc:16458}, in the inn"] = "{npc:16458}, im Gasthaus",

	-- Step 30: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "Flieg nach {area:415}",
	-- {area:467} Stonetalon Peak
	["{area:467} flight master"] = "{area:467} Flugmeister",

	-- Step 31: Shindrell Swiftfire
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845} stands by the flight master where you land."] = "{npc:3845} steht beim Flugmeister, wo du landest.",

	-- Step 32: The Foulweald
	["The Foulweald"] = "Die Fäulnisklauen",
	-- {area:415} Astranaar
	["South-east from {area:415}, south of the road: the Foulweald furbolgs live in the woods. The Den Watcher and the Ursas guard the den at its north-west corner.\nCareful: The Den Watcher and the Ursas (24-25) stand together at the den: pull them one at a time."] = "Südöstlich von {area:415}, südlich der Straße: die Foulweald-Furbolgs leben in den Wäldern. Der Höhlenwächter und die Ursas bewachen die Höhle an ihrer nordwestlichen Ecke.\nVorsicht: Der Höhlenwächter und die Ursas (24-25) stehen zusammen an der Höhle: zieh sie einzeln.",

	-- Step 33: Gleaming Crescent Pendant
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	-- plural, as words: Shadethicket Bark Rippers = {npc:3784} Shadethicket Bark Ripper
	["South-east of the Foulweald, the {object:669176} lies in the grass: {npc:3961}, in {area:415}'s inn, takes it.\nCareful: two Shadethicket Bark Rippers (26-27) stand within a few steps of it: pull them one at a time before you pick it up."] = "Südöstlich des Foulweald liegt {object:669176} im Gras: {npc:3961} in {area:415}s Gasthaus nimmt es.\nVorsicht: Zwei Schattendickichtborkenreißer (26-27) stehen nur wenige Schritte davon entfernt: Ziehe sie einzeln, bevor du es aufnimmst.",
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	["{object:669176}: for {npc:3961} in {area:415}"] = "{object:669176}: für {npc:3961} in {area:415}",

	-- Step 34: Mystral Lake
	-- {npc:3885} Sentinel Velene Starstrike · {area:420} Silverwind Refuge · {area:421} Mystral Lake · {npc:12759} Tideress
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["{npc:3885} is at the {area:420} on the east shore of {area:421}, where Befouled Water Elementals (23-25) wade. {npc:12759}, a level 27 water elemental, walks the west shore among them."] = "{npc:3885} ist am {area:420} am Ostufer von {area:421}, wo Verschmutzte Wasserelementare (23-25) waten. {npc:12759}, ein Wasserelementar der Stufe 27, läuft zwischen ihnen am Westufer entlang.",
	["Underwater"] = "Unter Wasser",
	-- {item:5456} Divining Scroll
	-- plural, as words: Intact Elemental Bracers = {item:12220} Intact Elemental Bracer
	["Kill the elementals for 5 Intact Elemental Bracers, then use the {item:5456}"] = "Töte die Elementare für 5 intakte Elementararmschienen und benutze dann {item:5456}",

	-- Step 35: Dal Bloodclaw
	-- {area:421} Mystral Lake · {area:415} Astranaar · {npc:3987} Dal Bloodclaw
	["North from {area:421}, past {area:415}'s east side, to the Thistlefur camp: {npc:3987} leads the furbolgs there. Then south to {area:415}.\nCareful: Dal is level 25, and the furbolgs near him usually join in when he is pulled. Kill the ones along his path first so you fight him alone."] = "Nordlich von {area:421}, vorbei an {area:415}'s Ostseite, zum Thistlefur-Lager: {npc:3987} führt dort die Furbolgs an. Dann nach Süden zu {area:415}.\nVorsicht: Dal ist Stufe 25, und die Furbolgs in seiner Nähe mischen sich normalerweise ein, wenn du ihn ziehst. Töte zuerst diejenigen entlang seines Weges, damit du ihn allein bekämpfst.",

	-- Step 36: Astranaar
	-- {npc:3987} Dal Bloodclaw · {area:415} Astranaar · {npc:3691} Raene Wolfrunner · {npc:3961} Maliynn
	["South from {npc:3987}'s camp to {area:415}: {npc:3691} and {npc:3961} are in the inn, the flight master at the west end."] = "Südlich von {npc:3987}s Lager nach {area:415}: {npc:3691} und {npc:3961} sind im Gasthaus, der Flugmeister am westlichen Ende.",
	-- {npc:3961} Maliynn
	["{npc:3961}, in the inn"] = "{npc:3961}, im Gasthaus",

	-- Step 37: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "Flieg nach {area:442}",
	-- {area:415} Astranaar
	["{area:415} flight master"] = "Flugmeister von {area:415}",

	-- Step 38: Terenthis
	-- {npc:3693} Terenthis · {quest:990} Trek to Ashenvale · {npc:3694} Sentinel Selarin
	["{npc:3693} stands by the flight master, at the east end of the main street. No {quest:990} yet? Give it a minute after the hand-in: {npc:3694} comes to {npc:3693}'s side shortly after Volcor's escort is handed in. Changing layer can also find her. Then back west to the dock."] = "{npc:3693} steht beim Flugmeister am Ostende der Hauptstraße. Noch kein {quest:990}? Warte nach der Abgabe eine Minute: {npc:3694} kommt kurz nach der Abgabe von Volcors Eskorte an die Seite von {npc:3693}. Ein Layerwechsel kann sie auch finden. Dann zurück nach Westen zum Steg.",
	-- {npc:3693} Terenthis · {zone:1439} Darkshore
	["{npc:3693}: Volcor's escort from the end of {zone:1439}"] = "{npc:3693}: Volcors Eskorte vom Ende von {zone:1439}",
	-- {npc:3694} Sentinel Selarin · {quest:990} Trek to Ashenvale · {npc:3691} Raene Wolfrunner · {area:415} Astranaar · {zone:1440} Ashenvale
	["{npc:3694}, once she comes: {quest:990}, for {npc:3691} in {area:415} on your next {zone:1440} visit"] = "{npc:3694}, sobald sie kommt: {quest:990}, für {npc:3691} in {area:415} bei deinem nächsten Besuch in {zone:1440}",

	-- Step 39: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "Schiff nach {area:150}",

	-- Step 40: To Menethil Harbor
	-- {area:150} Menethil Harbor
	["To {area:150}"] = "Nach {area:150}",

	-- Step 41: Menethil Harbor
	-- {npc:1242} Karl Boran · {npc:2094} James Halloran · {npc:2086} Valstag Ironjaw · {npc:1239} First Mate Fitzsimmons · {npc:1480} Caitlin Grassman · {npc:2111} Sida · {npc:2096} Tarrel Rockweaver
	["Off the boat, walk up the pier: {npc:1242} on the pier, {npc:2094} by the docks to the north, {npc:2086} in the keep, the inn ({npc:1239}) east of it with {npc:1480} and {npc:2111} beside it, {npc:2096} by the north gate on the way out east."] = "Geh nach dem Boot den Pier hinauf: {npc:1242} auf dem Pier, {npc:2094} bei den Docks im Norden, {npc:2086} in der Festung, das Gasthaus ({npc:1239}) östlich davon mit {npc:1480} und {npc:2111} daneben, {npc:2096} am Nordtor auf dem Weg hinaus nach Osten.",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier north of the inn"] = "{npc:1242}, auf dem Pier nördlich des Gasthauses",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, by the keep; inside"] = "{npc:2086}, bei der Festung; drinnen",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}, in the inn"] = "{npc:1239}, im Gasthaus",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}: a flagon of the inn's mead"] = "{npc:1239}: ein Krug Met aus dem Gasthaus",
	-- {item:2594} Flagon of Dwarven Honeymead · {npc:1464} Innkeeper Helbrek
	["{item:2594}, from {npc:1464}"] = "{item:2594}, von {npc:1464}",
	-- {npc:1239} First Mate Fitzsimmons · {zone:1437} Wetlands
	["{npc:1239}: the Cursed Crew is for your next {zone:1437} visit, at about 29"] = "{npc:1239}: die Cursed Crew ist für deinen nächsten Besuch in {zone:1437}, mit etwa 29",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}: he won't offer 305 while you carry it"] = "{npc:2096}: Er bietet 305 nicht an, solange du es bei dir trägst",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}, by the north gate"] = "{npc:2096}, beim Nordtor",

	-- Step 42: Spoils of War
	-- {npc:270589} Nightveiled Rotheap · {zone:1437} Wetlands
	["Timber and iron piles lie around the keep and along the harbor's walls. Careful: {npc:270589}, a level 31 elite, roams the {zone:1437}' shores and roads: if it comes by, give it room."] = "Holz- und Eisenstapel liegen um die Burg und entlang der Hafenmauern. Vorsicht: {npc:270589}, ein Elite der Stufe 31, streift über die Ufer und Straßen von {zone:1437}: Wenn er vorbeikommt, weich ihm aus.",

	-- Step 43: Bluegill Marsh
	-- {npc:1259} Gobbler
	-- plural, as words: Bluegill Murlocs = {npc:1024} Bluegill Murloc
	["Follow the coast north out of Menethil. Bluegill Murlocs fill the marsh; {npc:1259} walks with a pack in the middle of it."] = "Folge der Küste von Menethil aus nach Norden. Murlocs der Blaukiemen füllen den Sumpf; {npc:1259} zieht mit einer Gruppe mitten hindurch.",

	-- Step 44: Young crocolisks
	["Young crocolisks"] = "Junge Krokilisken",
	-- {zone:1437} Wetlands
	-- plural, as words: Young Wetlands Crocolisks = {npc:1417} Young Wetlands Crocolisk
	["From the marsh head east across the {zone:1437}. Young Wetlands Crocolisks lurk in the pools north of the excavation site."] = "Geh vom Sumpf nach Osten durch das {zone:1437}. Junge Sumpflandkrokiliske lauern in den Tümpeln nördlich der Ausgrabungsstätte.",

	-- Step 45: Whelgar's Excavation Site
	["The excavation site sits on the hill south of the road."] = "Die Ausgrabungsstätte liegt auf dem Hügel südlich der Straße.",
	-- {npc:1076} Merrin Rockweaver
	["{npc:1076}, below ground"] = "{npc:1076}, unter der Erde",

	-- Step 46: The raptor hills
	["The raptor hills"] = "Die Raptorenhügel",
	-- {npc:1021} Mottled Screecher
	-- plural, as words: Mottled Raptors = {npc:1020} Mottled Raptor · Mottled Screechers = {npc:1021} Mottled Screecher
	["Mottled Raptors and Screechers roam the hills west of the excavation site.\nCareful: Once a {npc:1021} drops to 30% health, it calls for help from creatures within 20 yd. Mottled Screechers frequently come in packs of three, and raptors summoned by their calls for help may also join the fight."] = "Scheckige Raptoren und Kreischer streifen durch die Hügel westlich der Ausgrabungsstätte.\nVorsicht: Sobald ein {npc:1021} auf 30% Gesundheit fällt, ruft er Kreaturen im Umkreis von 20 Metern zu Hilfe. Scheckige Kreischer kommen oft in Dreiergruppen, und Raptoren, die durch ihre Hilferufe herbeigerufen werden, können ebenfalls in den Kampf eingreifen.",
	-- {npc:1021} Mottled Screecher · {npc:270589} Nightveiled Rotheap
	["{npc:1021}; careful: {npc:270589}, a level 31 elite, roams these hills"] = "{npc:1021}; Vorsicht: {npc:270589}, ein Elite der Stufe 31, streift durch diese Hügel",

	-- Step 47: Ormer Ironbraid
	-- {npc:1078} Ormer Ironbraid · {zone:1437} Wetlands
	["{npc:1078}: the bigger raptors in the valley west of the dig are for your next {zone:1437} visit, at about 29"] = "{npc:1078}: Die größeren Raptoren im Tal westlich der Ausgrabung sind für deinen nächsten Besuch im {zone:1437}, bei etwa Stufe 29",

	-- Step 48: The Green Belt
	-- {npc:2093} Einar Stonegrip · {npc:1244} Rethiel the Greenwarden
	["{npc:2093} camps by the road; {npc:1244} stands farther east, by the river."] = "{npc:2093} lagert an der Straße; {npc:1244} steht weiter östlich am Fluss.",

	-- Step 49: Thelgen Rock
	-- {area:1021} Thelgen Rock
	-- plural, as words: Cave Stalkers = {npc:4040} Cave Stalker · Leech Stalkers = {npc:1111} Leech Stalker · Highland Lurkers = {npc:260804} Highland Lurker
	["Cave Stalkers and Leech Stalkers fill {area:1021}, the cave south-east of the excavation site. Careful: Highland Lurkers and Horrors, level 28 elites, walk the same cave among them: pull the stalkers one at a time and keep clear of the elites."] = "Höhlenpirscher und Egelpirscher füllen {area:1021}, die Höhle südöstlich der Ausgrabungsstätte. Vorsicht: Hochland-Lauerer und -Schrecken, Elites der Stufe 28, laufen zwischen ihnen durch dieselbe Höhle: Zieh die Pirscher einzeln und halte dich von den Elites fern.",

	-- Step 50: The Mosshide gnolls
	["The Mosshide gnolls"] = "Die Gnolle der Moosfelle",
	-- {area:1025} The Green Belt
	-- plural, as words: Mosshide Gnolls = {npc:1007} Mosshide Gnoll
	["Mosshide Gnolls and Mongrels hold the hills south-east of the {area:1025}."] = "Gnolle der Moosfelle und Bastarde der Moosfelle halten die Hügel südöstlich von {area:1025}.",

	-- Step 51: Rethiel the Greenwarden
	-- {area:309} Ironbeard's Tomb · {npc:1244} Rethiel the Greenwarden · {zone:1437} Wetlands
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["Its flint comes from the Mosshide Fenrunners on the way to {area:309}; {npc:1244} takes it on your next {zone:1437} visit"] = "Sein Feuerstein kommt von den Moorläufern der Moosfelle auf dem Weg nach {area:309}; {npc:1244} nimmt ihn bei deinem nächsten Besuch im {zone:1437} an",

	-- Step 52: Ironbeard's Tomb
	-- {npc:1244} Rethiel the Greenwarden · {area:309} Ironbeard's Tomb · {area:205} Dun Modr · {item:3349} Sida's Bag · {area:1025} The Green Belt
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner · Monstrous Oozes = {npc:1033} Monstrous Ooze · Crimson Oozes = {npc:1031} Crimson Ooze · Maddened Rotclaws = {npc:271334} Maddened Rotclaw · Mosshide Brutes = {npc:1012} Mosshide Brute
	["North-west from {npc:1244}: the Mosshide Fenrunners and Trappers (22-24) along the river south-west of {area:309} drop flint, almost every one. Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of Einar's camp. Careful: Black and Crimson Oozes also drop {item:3349}. Pull those instead of fighting the larger Monstrous Oozes (25–26).\nCareful: Maddened Rotclaws (25-26) roam the {area:1025} around {npc:1244} and north of him: cross it to the river and don't hunt the flint there. Mosshide Brutes, Mystics and Alphas (24-27) hold the hills north-west of the Fenrunners' camp."] = "Nordwestlich von {npc:1244}: die Moorläufer und Fallensteller der Moosfelle (22-24) entlang des Flusses südwestlich von {area:309} lassen Feuerstein fallen, fast jeder. Schwarze, Purpurrote und Monströse Brühschlammer füllen {area:309}, direkt westlich der Straße nach {area:205} und nördlich von Einars Lager. Vorsicht: Schwarze und Purpurrote Brühschlammer lassen auch {item:3349} fallen. Ziehe diese statt der größeren Monströsen Brühschlammer (25–26).\nVorsicht: Wahnsinnige Moderklaue (25-26) streifen durch die {area:1025} um {npc:1244} und nördlich von ihm: durchquere sie bis zum Fluss und jage dort nicht nach Feuerstein. Schläger, Mystiker und Alphas der Moosfelle (24-27) halten die Hügel nordwestlich des Lagers der Moorläufer.",
	-- {item:2611} Crude Flint
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["{item:2611}: the Mosshide Fenrunners and Trappers by the river"] = "{item:2611}: die Moorläufer und Fallensteller der Moosfelle am Fluss",

	-- Step 53: Menethil
	["Menethil"] = "Menethil",
	-- {area:150} Menethil Harbor · {area:2104} Deepwater Tavern · {npc:2096} Tarrel Rockweaver · {npc:2111} Sida · {npc:1480} Caitlin Grassman · {npc:2086} Valstag Ironjaw · {npc:2094} James Halloran · {npc:1242} Karl Boran
	["Hearth back to {area:150} if you bound at the {area:2104}, or walk west along the road into Menethil: {npc:2096} by the road in at the north gate, {npc:2111} and {npc:1480} at the inn, {npc:2086} in the keep, {npc:2094} on the west side by the docks, {npc:1242} on the pier north of the inn."] = "Kehr per Ruhestein nach {area:150} zurück, wenn du in der {area:2104} gebunden hast, oder geh die Straße nach Westen nach Menethil: {npc:2096} an der Straße am Nordtor, {npc:2111} und {npc:1480} im Gasthaus, {npc:2086} in der Festung, {npc:2094} auf der Westseite bei den Docks, {npc:1242} auf dem Pier nördlich des Gasthauses.",
	-- {npc:1480} Caitlin Grassman
	["{npc:1480}, inside"] = "{npc:1480}, drinnen",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, in the keep"] = "{npc:2086}, in der Festung",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier"] = "{npc:1242}, auf dem Pier",

	-- Step 54: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Flieg nach {area:1537}",
	-- {npc:1571} Shellei Brondir
	["{npc:1571} is the flight master by Menethil's inn: you have both flight paths since your first trip east."] = "{npc:1571} ist der Flugmeister beim Gasthaus von Menethil: Du hast beide Flugrouten seit deiner ersten Reise nach Osten.",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "Flugmeister von {area:150}",

	-- Step 55: Ironforge
	-- {object:32372} Great Forge (no name in this language: may be words) · {npc:4081} Lomac Gearstrip · {object:171524} Tinker Town · {area:2257} Deeprun Tram
	["The gryphons land in the {object:32372}. {npc:4081} stands in {object:171524}, east of it, by the {area:2257}."] = "Die Greifen landen in der {object:32372}. {npc:4081} steht in {object:171524}, östlich davon, bei der {area:2257}.",
	-- {item:4371} Bronze Tube · {area:42} Darkshire · {npc:5175} Gearcutter Cogspinner · {npc:4081} Lomac Gearstrip
	["{item:4371}, for Look to the Stars in {area:42}: {npc:5175}, beside {npc:4081}, sometimes has one"] = "{item:4371}, für „Der Blick zu den Sternen“ in {area:42}: {npc:5175}, neben {npc:4081}, hat manchmal eine",
	-- {item:5352} Book: The Powers Below · {zone:1439} Darkshore · {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["Only with {item:5352} from {zone:1439}: {npc:2786}, the {object:32383}"] = "Nur mit {item:5352} aus {zone:1439}: {npc:2786}, {object:32383}",

	-- Step 56: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward (no name in this language: may be words)
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Wenn du schon hier bist: Lerne {spell:197} bei {npc:11865} ({object:32359}, 10 Silber); Zweihandwaffen leveln einen Krieger am schnellsten.",

	-- Step 57: Buliwyf Stonehand
	-- {spell:199} Two-Handed Maces · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward (no name in this language: may be words)
	["While you're here: learn {spell:199} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Wenn du schon hier bist: Lerne {spell:199} bei {npc:11865} ({object:32359}, 10 Silber); Zweihandwaffen leveln einen Krieger am schnellsten.",

	-- Step 58: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward (no name in this language: may be words)
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Paladin fastest."] = "Wenn du schon hier bist: Lerne {spell:197} bei {npc:11865} ({object:32359}, 10 Silber); Zweihandwaffen leveln einen Paladin am schnellsten.",

	-- Step 59: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "Tiefenbahn nach {zone:1453}",

	-- Step 60: Sprite Jumpsprocket
	-- {quest:92748} Explosive Consultation · {zone:1432} Loch Modan · {object:28027} Dwarven District · {npc:11026} Sprite Jumpsprocket
	["Still carrying {quest:92748} (you used your Hearthstone at the end of {zone:1432})? The tram comes in at the {object:28027}, where {npc:11026} stands."] = "Hast du noch {quest:92748} (du hast am Ende von {zone:1432} deinen Ruhestein benutzt)? Die Tiefenbahn kommt im {object:28027} an, wo {npc:11026} steht.",

	-- Step 61: Baros Alexston
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:1646} Baros Alexston · {zone:1432} Loch Modan
	["The tram comes in at the {object:28027}; walk west to the {object:2098}: {npc:1646} stands at its east side. (The route hands his letter in at the end of the {zone:1432} guide; this is for a character still carrying it.)"] = "Die Bahn kommt am {object:28027} an; geh nach Westen zum {object:2098}: {npc:1646} steht an seiner Ostseite. (Die Route gibt seinen Brief am Ende des {zone:1432}-Guides ab; das ist für einen Charakter, der ihn noch bei sich trägt.)",
	-- {npc:1646} Baros Alexston · {area:442} Auberdine
	["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: Thundris' Brief aus {area:442}",
	-- {npc:3649} Thundris Windweaver · {area:442} Auberdine · {zone:1437} Wetlands
	["For {npc:3649}, back in {area:442} (the {zone:1437} guide)"] = "Für {npc:3649}, zurück in {area:442} (den {zone:1437}-Guide)",

	-- Step 62: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square
	["Thundris' letter is already with {npc:1646}: his reply waits at the east side of {object:2098}."] = "Thundris' Brief ist schon bei {npc:1646}: Seine Antwort wartet auf der Ostseite von {object:2098}.",

	-- Step 63: Cathedral Square
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:376} High Priestess Laurena
	["The tram comes in at the {object:28027}; walk west to the {object:2098}. {npc:376} is in the Cathedral of Light."] = "Die Tiefenbahn kommt im {object:28027} an; geh nach Westen zum {object:2098}. {npc:376} ist in der Kathedrale des Lichts.",
	-- {npc:376} High Priestess Laurena · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["{npc:376}: {npc:11406} in {zone:1455} takes it, later"] = "{npc:376}: {npc:11406} in {zone:1455} nimmt sie an, später",
	-- {npc:376} High Priestess Laurena · {npc:258785} High Priestess Mims · {zone:1455} Ironforge
	["{npc:376}: {npc:258785} in {zone:1455} takes it, later"] = "{npc:376}: {npc:258785} in {zone:1455} nimmt sie an, später",
	-- {npc:376} High Priestess Laurena · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["{npc:376}: {npc:11401} in {zone:1457} takes it, later"] = "{npc:376}: {npc:11401} in {zone:1457} nimmt sie an, später",

	-- Step 64: Master Mathias Shaw
	-- {object:2100} Old Town
	["Mathias Shaw is at SI:7 in {object:2100}, south of the Keep."] = "Mathias Shaw ist bei SI:7 in {object:2100}, südlich der Burg.",
	-- {npc:332} Master Mathias Shaw · {npc:7024} Agent Kearnen · {zone:1436} Westfall · {zone:1431} Duskwood
	["{npc:332}: {npc:7024} in {zone:1436} takes it, at the end of {zone:1431}'s second loop"] = "{npc:332}: {npc:7024} in {zone:1436} nimmt sie an, am Ende der zweiten Runde durch den {zone:1431}",

	-- Step 65: Collin Mauren
	-- {object:2164} The Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6122} Gakin the Darkbinder
	["{object:2164} is in the {object:2101}. Warlocks: {npc:6122} is in its cellar."] = "{object:2164} ist im {object:2101}. Hexenmeister: {npc:6122} ist in dessen Keller.",
	-- {npc:6122} Gakin the Darkbinder · {npc:6244} Takar the Seer · {zone:1413} Barrens
	["{npc:6122}: {npc:6244} in the {zone:1413} takes it, later"] = "{npc:6122}: {npc:6244} in {zone:1413} nimmt sie an, später",

	-- Step 66: Trade District
	-- {zone:1453} Stormwind · {zone:1431} Duskwood
	["Next: training in {zone:1453}, then the road east through Elwynn and south to {zone:1431}."] = "Als Nächstes: Training in {zone:1453}, dann die Straße nach Osten durch den Wald von Elwynn und nach Süden in den {zone:1431}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north from the glaive (Druids: south along the road from {area:442}) to the {area:448}, where {npc:11218} sleeps beside Arbal. Take his quest: it gives you the {item:13536}. Use the horn to wake him and lead him south along the road to his bag at the southern edge of {zone:1439}; blow it again whenever he falls asleep. Then go on to {npc:11219} at {area:413}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "Zurück nach Norden von der Gleve (Druiden: nach Süden entlang der Straße von {area:442}) zu {area:448}, wo {npc:11218} neben Arbal schläft. Nimm seine Quest an: Sie gibt dir {item:13536}. Benutze das Horn, um ihn zu wecken, und führe ihn auf der Straße nach Süden zu seinem Beutel am Südrand von {zone:1439}; blas erneut ins Horn, wann immer er einschläft. Geh dann weiter zu {npc:11219} bei {area:413}.\nVorsicht: Entlang der Straße greifen geskriptete Hinterhalte aus jeweils drei Gegnern an.",
	-- ["Back north through the {area:1276}: west of {area:421}, the stardust bushes grow among the ruins."] = "Zurück nach Norden durch den {area:1276}: Westlich von {area:421} wachsen die Sternenstaub-Büsche zwischen den Ruinen.",
	-- ["Back to the Cathedral of Light: {npc:928} stands inside."] = "Zurück zur Kathedrale des Lichts: {npc:928} steht drinnen.",
	-- ["Back west along the road from {npc:3916}, {area:415} is on the way to {npc:3664}: {npc:3894} is inside the building beyond the inn."] = "Auf der Straße von {npc:3916} zurück nach Westen liegt {area:415} auf dem Weg zu {npc:3664}: {npc:3894} ist im Gebäude hinter dem Gasthaus.",
	-- ["Black Oozes"] = "Schwarze Brühschlammer",
	-- ["Black Oozes creep through the marsh north of the {area:1025} road, west of {npc:2093}'s camp. Any ooze may hold {npc:2111}'s bag."] = "Schwarze Brühschlammer kriechen durch den Sumpf nördlich der Straße durch {area:1025}, westlich von {npc:2093}s Lager. Jeder Schlammer kann den Beutel von {npc:2111} haben.",
	-- ["Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of {npc:2093}'s camp. Any ooze there may hold {npc:2111}'s bag."] = "Schwarze, Karmesinrote und Monströse Brühschlammer füllen {area:309}, direkt westlich der Straße nach {area:205} und nördlich vom Lager von {npc:2093}. Jeder Schlammer dort kann den Beutel von {npc:2111} tragen.",
	-- ["Cathedral of Light"] = "Kathedrale des Lichts",
	-- ["Dragonmaw camp"] = "Lager der Dragonmaw",
	-- ["Escort Kerlonian to {area:413} in {zone:1440}."] = "Eskortiere Kerlonian zu {area:413} in {zone:1440}.",
	-- ["Fen Creepers"] = "Moorkrabbler",
	-- ["Fen Creepers hide in the marsh pools north-west of the {area:1025}."] = "Moorkrabbler verstecken sich in den Sumpftümpeln nordwestlich von {area:1025}.",
	-- ["Follow the coast north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "Folge der Küste nach Norden zum {area:414}. {npc:3846} lagert am Strand; Naga der Rächerflossen bevölkern das Ufer.",
	-- ["Follow the road east to the {area:419}; {npc:3916} stands by the moonwell."] = "Folge der Straße nach Osten zu {area:419}; {npc:3916} steht am Mondbrunnen.",
	-- ["Follow the road east. Young Wetlands Crocolisks lurk in the pools north of the excavation site."] = "Folge der Straße nach Osten. Junge Sumpflandkrokilisken lauern in den Tümpeln nördlich der Ausgrabungsstätte.",
	-- ["Follow the road north to {area:205}, at the foot of the {area:881}. {npc:1071} stands in the dwarves' camp."] = "Folge der Straße nach Norden nach {area:205}, am Fuß von {area:881}. {npc:1071} steht im Lager der Zwerge.",
	-- ["Follow the road south-east from {area:413} back to {area:415}: {npc:3845} stands by the flight master."] = "Folge der Straße südöstlich von {area:413} zurück nach {area:415}: {npc:3845} steht beim Flugmeister.",
	-- ["Follow the road south-east to {area:415}, on the island in the lake."] = "Folge der Straße nach Südosten nach {area:415}, auf der Insel im See.",
	-- ["For Bolvar Fordragon in {object:2117}: keep it"] = "Für Bolvar Fordragon in {object:2117}: behalte sie",
	-- ["For the giant crocolisks of the north coast, on your next visit"] = "Für die Riesigen Sumpflandkrokilisken der Nordküste, bei deinem nächsten Besuch",
	-- ["For {npc:2228} in {area:271}: keep it"] = "Für {npc:2228} in {area:271}: behalte es",
	-- ["For {npc:3649}, back in {area:442} (06-wetlands)"] = "Für {npc:3649}, zurück in {area:442} (06-wetlands)",
	-- ["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Pull his guards first."] = "Vom {area:418} geh nach Nordwesten zum {area:417} und geh von der Ostseite hinein: {npc:3664} und seine Wachen halten einen Hügel darin. Ziehe zuerst seine Wachen.",
	-- ["From {area:17203} take the boat to {area:442}; {npc:3649} stands at the north end of the village. Then head south along the road through {zone:1439}."] = "Nimm von {area:17203} das Schiff nach {area:442}; {npc:3649} steht am Nordende des Dorfes. Geh dann südlich der Straße durch {zone:1439}.",
	-- ["From {area:17203} take the boat to {area:442}; {npc:3649} stands at the north end of the village. Then ride south along the road through {zone:1439}."] = "Nimm vom {area:17203} das Schiff nach {area:442}; {npc:3649} steht am Nordende des Dorfes. Reite dann auf der Straße nach Süden durch {zone:1439}.",
	-- ["From {area:415} head south-west to the {area:412} south of the shrine: {npc:3664} and his voidwalkers hold them. Pull his guards first."] = "Geh von {area:415} nach Südwesten zu den {area:412} südlich des Schreins: {npc:3664} und seine Leerwandler halten sie. Zieh zuerst seine Wachen.",
	-- ["Head east along the {zone:1437} road, south through {area:836} into {zone:1432} and west through the tunnel into {zone:1426} to {area:1537}."] = "Geh entlang der Straße von {zone:1437} nach Osten, südlich durch {area:836} nach {zone:1432} und westlich durch den Tunnel nach {zone:1426} zu {area:1537}.",
	-- ["Head south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}. {npc:4080} and {npc:4077} camp on the {area:1076} south-west of the crag."] = "Geh nach Süden am {area:421} vorbei in den Tunnel {area:1276}; er kommt in Steinkrallengebirges {area:461} heraus. {npc:4080} und {npc:4077} lagern auf dem {area:1076} südwestlich des Felsens.",
	-- ["Head west to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Geh nach Westen zum Ufer des {area:441}. Teronis liegt zwischen den Salzspuckmurlocs; jeder Murloc kann {item:5463} fallen lassen.",
	-- ["Hearth to Menethil"] = "Ruhestein nach Menethil",
	-- ["Hearthstone on cooldown? Head back north through the {area:1276}."] = "Ruhestein auf Abklingzeit? Geh zurück nach Norden durch den {area:1276}.",
	-- ["Hearthstone on cooldown? Ride back north through the {area:1276}."] = "Ruhestein noch nicht bereit? Reite nach Norden zurück durch {area:1276}.",
	-- ["Kerlonian sleeps at the {area:448} in southern {zone:1439}. Use the {item:13536} to wake him and lead him south along the road into {zone:1440} to {npc:11219} at {area:413}; blow the horn again whenever he falls asleep."] = "Kerlonian schläft bei {area:448} im Süden von {zone:1439}. Benutze {item:13536}, um ihn zu wecken, und führe ihn auf der Straße nach Süden nach {zone:1440} zu {npc:11219} bei {area:413}; blas erneut ins Horn, wann immer er einschläft.",
	-- ["Mosshide Fenrunners and Mistweavers roam the riverbanks just west and south of {npc:1244}; almost every one drops flint."] = "Moorläufer der Moosfelle und Nebelwirker der Moosfelle streifen an den Flussufern gleich westlich und südlich von {npc:1244} umher; fast jeder lässt Feuerstein fallen.",
	-- ["Mottled Raptors and Screechers roam the hills west of the excavation site."] = "Scheckige Raptoren und Scheckige Kreischer streifen durch die Hügel westlich der Ausgrabungsstätte.",
	-- ["Next: fly to {area:42}."] = "Als Nächstes: Flieg nach {area:42}.",
	-- ["North-west from {npc:1244}: Mosshide Fenrunners and Mistweavers roam the riverbanks on the way, and almost every one drops flint. Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of Einar's camp. Any ooze there may hold {npc:2111}'s bag."] = "Nordwestlich von {npc:1244}: Mosshide Fenrunners und Mistweavers streifen unterwegs durch die Flussufer, und fast jeder lässt Feuerstein fallen. Black, Crimson und Monstrous Oozes füllen {area:309}, direkt westlich der Straße nach {area:205} und nördlich von Einars Lager. Jeder Ooze dort kann die Tasche von {npc:2111} enthalten.",
	-- ["Only if you looted {quest:337} in {zone:1431}"] = "Nur wenn du {quest:337} in {zone:1431} erbeutet hast",
	-- ["Raptor valley"] = "Raptorental",
	-- ["Ride east along the {zone:1437} road, south through {area:836} into {zone:1432} and west through the tunnel into {zone:1426} to {area:1537}."] = "Reite auf der Straße durch {zone:1437} nach Osten, nach Süden durch {area:836} nach {zone:1432} und nach Westen durch den Tunnel nach {zone:1426} bis {area:1537}.",
	-- ["Ride south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}. {npc:4080} and {npc:4077} camp on the {area:1076} south-west of the crag."] = "Reite nach Süden an {area:421} vorbei in den Tunnel {area:1276}; er führt im Steinkrallengebirge bei {area:461} heraus. {npc:4080} und {npc:4077} lagern am {area:1076} südwestlich der Klippe.",
	-- ["Ride west to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Reite nach Westen ans Ufer von {area:441}. Teronis liegt zwischen den Murlocs der Salzflossen; jeder Murloc kann {item:5463} fallen lassen.",
	-- ["South from {npc:3987}'s camp, {area:415} is on the way west: {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Südlich vom Lager von {npc:3987} liegt {area:415} auf dem Weg nach Westen: {npc:3691} im Gasthaus, {npc:3894} im Gebäude dahinter.",
	-- ["South of the murlocs, {npc:3585} waits at the {area:416}."] = "Südlich der Murlocs wartet {npc:3585} bei {area:416}.",
	-- ["Take the boat from {area:17203} to {area:442} and fly to {area:702}; {npc:11401} is in the Temple of the Moon. Then fly back to {area:442}."] = "Nimm das Schiff vom {area:17203} nach {area:442} und flieg nach {area:702}; {npc:11401} ist im Tempel des Mondes. Flieg dann zurück nach {area:442}.",
	-- ["Take the boat from {area:17203} to {area:442}. Join the two half pendants into the {item:15885} and cast {spell:18960}: {npc:11802} is in {area:2361}. Then fly to {area:702} (by way of {area:442})."] = "Nimm das Schiff vom {area:17203} nach {area:442}. Füge die beiden Anhängerhälften zu {item:15885} zusammen und wirke {spell:18960}: {npc:11802} ist in {area:2361}. Flieg dann nach {area:702} (über {area:442}).",
	-- ["Take the portal up to the {area:1658}, then fly back to {area:442}."] = "Nimm das Portal hinauf nach {area:1658} und flieg dann zurück nach {area:442}.",
	-- ["Take the {area:2257} from {object:171524} to {zone:1453}'s {object:28027}, then walk to the {object:2098}."] = "Nimm {area:2257} von {object:171524} zu {object:28027} in {zone:1453} und geh dann zu {object:2098}.",
	-- ["The Bluegill hovels"] = "Die Hütten der Blaukiemen",
	-- ["The Dragonmaw camp lies south of the road, just west of the {area:1025}: Raiders, Swamprunners and Bonewarders. {npc:2092}'s quest in {zone:1426} needs level 28."] = "Das Lager der Dragonmaw liegt südlich der Straße, gleich westlich von {area:1025}: Räuber, Sumpfläufer und Knochenwärter der Dragonmaw. Die Quest von {npc:2092} in {zone:1426} erfordert Stufe 28.",
	-- ["The Foulweald furbolgs live in the woods south of the road, south-east of {area:415}. The Den Watcher and the Ursas guard the den."] = "Die Furbolgs der Fäulnisklauen leben in den Wäldern südlich der Straße, südöstlich von {area:415}. Der Höhlenbehüter und die Ursas bewachen die Höhle.",
	-- ["The bigger raptors hunt in the valley just west of the dig."] = "Die größeren Raptoren jagen im Tal gleich westlich der Ausgrabung.",
	-- ["The excavation site sits on the hill south of the road."] = "Die Ausgrabungsstätte liegt auf dem Hügel südlich der Straße.",
	-- ["The raptor hills"] = "Die Raptorenhügel",
	-- ["The road from {area:413} comes in by the flight master: {npc:3845} and {npc:4079} stand there, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Die Straße von {area:413} kommt beim Flugmeister an: {npc:3845} und {npc:4079} stehen dort, {npc:3691} im Gasthaus, {npc:3894} im Gebäude dahinter.",
	-- ["The tram comes in at the {object:28027}; walk west to the {object:2098}: {npc:1646} stands at its east side. (The route hands his letter in at the end of 03-loch-modan; this is for a character still carrying it.)"] = "Die Tiefenbahn kommt im {object:28027} an; geh nach Westen zum {object:2098}: {npc:1646} steht an dessen Ostseite. (Die Route gibt seinen Brief am Ende von 03-loch-modan ab; dies ist für einen Charakter, der ihn noch bei sich hat.)",
	-- ["The {area:1025}"] = "{area:1025}",
	-- ["Three containers in the murloc hovels, south to north: the {object:261}, then the {object:142151}, then the {object:259} at the north end."] = "Drei Behälter in den Murlochütten, von Süden nach Norden: {object:261}, dann {object:142151}, dann {object:259} am Nordende.",
	-- ["Venture Co. loggers"] = "Holzarbeiter der Venture Co.",
	-- ["West of Mystral Lake, the stardust bushes grow among the ruins."] = "Westlich vom Mystralsee wachsen die Sternenstaubbüsche zwischen den Ruinen.",
	-- ["grind on Dragonmaw Raiders and Swamprunners at the Dragonmaw camp, {zone:1437}"] = "grinde Räuber und Sumpfläufer der Dragonmaw im Lager der Dragonmaw, {zone:1437}",
	-- ["{item:15885}: join the two halves"] = "{item:15885}: Füge die beiden Hälften zusammen",
	-- ["{item:2611}: Mosshide Fenrunners and Mistweavers"] = "{item:2611}: Mosshide Fenrunners und Mistweavers",
	-- ["{npc:1078}: the bigger raptors in the valley west of the dig are for your next {zone:1437} visit, at about 27"] = "{npc:1078}: Die größeren Raptoren im Tal westlich der Ausgrabung sind für deinen nächsten Besuch im {zone:1437}, bei etwa Stufe 27",
	-- ["{npc:11406} and {npc:258785} are in the {object:32386}, in the {object:32362}."] = "{npc:11406} und {npc:258785} sind in {object:32386}, in {object:32362}.",
	-- ["{npc:1242}: for {npc:2104} in the keep"] = "{npc:1242}: für {npc:2104} in der Burg",
	-- ["{npc:1440}, in the Royal Library"] = "{npc:1440}, in der Königlichen Bibliothek",
	-- ["{npc:1444}, in the {object:2098}"] = "{npc:1444}, auf {object:2098}",
	-- ["{npc:1573}, in the {object:32372}"] = "{npc:1573}, bei {object:32372}",
	-- ["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: Thundris' Brief aus {area:442}",
	-- ["{npc:2086}, by the keep"] = "{npc:2086}, bei der Burg",
	-- ["{npc:2094}, by the north gate"] = "{npc:2094}, beim Nordtor",
	-- ["{npc:2097}, by the north gate"] = "{npc:2097}, beim Nordtor",
	-- ["{npc:2104} stands in {area:2103}, a short walk from {npc:1242}."] = "{npc:2104} steht in {area:2103}, ein kurzes Stück von {npc:1242} entfernt.",
	-- ["{npc:210995} may not offer these to every class; if he doesn't, carry on."] = "{npc:210995} bietet diese vielleicht nicht jeder Klasse an; wenn nicht, mach weiter.",
	-- ["{npc:210995} may not offer these to every class; if he doesn't, carry on.; walks around {area:1276}: the map marks where to look"] = "{npc:210995} bietet diese vielleicht nicht jeder Klasse an; wenn nicht, mach einfach weiter.; läuft um {area:1276} herum: Die Karte markiert, wo du suchen musst",
	-- ["{npc:3649}: Alexston's reply"] = "{npc:3649}: Alexstons Antwort",
	-- ["{npc:3649}: Alexston's reply, if you took it in {zone:1453}"] = "{npc:3649}: Alexstons Antwort, falls du sie in {zone:1453} angenommen hast",
	-- ["{npc:3663}: its circles are for your next {zone:1440} visit, at about 28"] = "{npc:3663}: Seine Kreise sind für deinen nächsten Besuch im {zone:1440}, bei etwa Stufe 28",
	-- ["{npc:3664} and his voidwalkers hold the {area:412} south of the shrine. Pull his guards first."] = "{npc:3664} und seine Leerwandler halten {area:412} südlich des Schreins. Lock zuerst seine Wachen.",
	-- ["{npc:3693} stands by the flight master, at the east end of the main street; then back west to the dock."] = "{npc:3693} steht beim Flugmeister am Ostende der Hauptstraße; dann zurück nach Westen zum Steg.",
	-- ["{npc:3885} stands at the {area:420} on the east shore of {area:421}. Befouled Water Elementals (23-25) wade in the lake.\nCareful: {npc:12759}, a level 27 water elemental, walks the lake's west shore among them: leave it be."] = "{npc:3885} steht bei {area:420} am Ostufer von {area:421}. Beschmutzte Wasserelementare (23-25) waten im See.\nVorsicht: {npc:12759}, ein Wasserelementar der Stufe 27, läuft am Westufer des Sees zwischen ihnen: Lass es in Ruhe.",
	-- ["{npc:3885} stands at the {area:420} on the east shore of {area:421}. Befouled Water Elementals wade in the lake. Careful: {npc:12759}, a level 27 water elemental, walks the lake among them; she drops the bracers too, but the small elementals are the safer kills at this level."] = "{npc:3885} steht bei {area:420} am Ostufer von {area:421}. Beschmutzte Wasserelementare waten im See. Vorsicht: {npc:12759}, ein Wasserelementar der Stufe 27, läuft zwischen ihnen durch den See; sie lässt ebenfalls die Armschienen fallen, aber die kleinen Elementare sind auf dieser Stufe die sichereren Kills.",
	-- ["{npc:3987} (25) leads the Thistlefur furbolgs at the camp north of {area:415}. Clear his guards first, one at a time.\nCareful: The furbolgs near him usually join in when he is pulled. Killing the ones along his path first lets you fight him alone."] = "{npc:3987} (25) führt die Thistlefur-Furbolgs im Lager nördlich von {area:415} an. Räum zuerst seine Wachen, eine nach der anderen.\nVorsicht: Die Furbolgs in seiner Nähe greifen meist ein, wenn er gezogen wird. Wenn du zuerst die entlang seines Wegs tötest, kannst du ihn allein bekämpfen.",
	-- ["{npc:3987} (25) leads the Thistlefur gnolls at the camp north of {area:415}. Clear his guards first, one at a time."] = "{npc:3987} (25) führt die Gnolle der Distelfelle im Lager nördlich von {area:415} an. Räum zuerst seine Wachen weg, eine nach der anderen.",
	-- ["{npc:4201}, in the hut north of them"] = "{npc:4201}, in der Hütte nördlich von ihnen",
	-- ["{npc:4276} mines in the {area:2160} at the east end of the crag. Talk to him and fend off the Venture Co. raiders while he mines."] = "{npc:4276} schürft in der {area:2160} am Ostende der Klippe. Sprich mit ihm und wehre die Angreifer der Venture Co. ab, während er schürft.",
	-- ["{npc:482}, the cheese shop in the {object:2096}"] = "{npc:482}, der Käseladen in {object:2096}",
	-- ["{npc:4959} and {npc:482}"] = "{npc:4959} und {npc:482}",
	-- ["{npc:4982}, in the Cathedral of Light"] = "{npc:4982}, in der Kathedrale des Lichts",
	-- ["{object:2164} is in the {object:2101}."] = "{object:2164} ist in {object:2101}.",
	-- ["{quest:1009} walks the northern tip of the {area:414} with Wrathtail guards."] = "{quest:1009} streift mit Wachen der Rächerflossen über die Nordspitze des {area:414}s.",
	-- ["{zone:1455} priests"] = "Priester in {zone:1455}",
}
