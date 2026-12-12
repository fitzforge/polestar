-- German (deDE): the guide forever/alliance/30-40/02-desolace (forever/alliance/30-40/02-desolace.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Forest Song
	-- {zone:1413} Barrens · {area:2358} Forest Song · {zone:1440} Ashenvale · {npc:3848} Kayneth Stillwind · {npc:221269} Maseara Autumnmoon
	["Head north from the {zone:1413} border to {area:2358}, in eastern {zone:1440}: {npc:3848} stands at the western edge of the camp and {npc:221269} beside him."] = "",
	-- {npc:3848} Kayneth Stillwind · {quest:1012} Insane Druids · {area:432} Dor'Danil Barrow Den
	["{npc:3848}: {quest:1012}, at {area:432} just south"] = "",

	-- Step 2: Maseara Autumnmoon
	-- {npc:221269} Maseara Autumnmoon · {quest:98418} Shared Fury · {area:429} Xavian
	["{npc:221269}: {quest:98418}, at {area:429} just west"] = "",

	-- Step 3: Xavian: Branch of Cenarius & Shared Fury
	-- {area:429} Xavian · {npc:3920} Anilia · {npc:4619} Geltharis · {item:5461} Branch of Cenarius
	["West into the satyr camp of {area:429}: {npc:3920} stands at its centre. {npc:4619} (32) holds the {item:5461} in the north of the camp, right among the {area:429} satyrs (28-30)."] = "",
	-- {item:5461} Branch of Cenarius · {npc:4619} Geltharis
	["{item:5461}, from {npc:4619}"] = "",

	-- Step 4: Xavian satyrs
	-- {area:429} Xavian
	["{area:429} satyrs"] = "Satyrn von {area:429}",

	-- Step 5: Dor'Danil Barrow Den
	-- {area:429} Xavian · {area:432} Dor'Danil Barrow Den
	["South from {area:429} to {area:432}: the three corrupted druids (32) hold the caverns inside."] = "",

	-- Step 6: Forest Song: turn-ins
	-- {area:2358} Forest Song
	["{area:2358}: turn-ins"] = "",

	-- Step 7: Maseara Autumnmoon: turn-in
	-- {npc:221269} Maseara Autumnmoon
	["{npc:221269}: turn-in"] = "",

	-- Step 8: Illiyana
	-- {area:415} Astranaar · {npc:3901} Illiyana · {area:420} Silverwind Refuge · {item:5461} Branch of Cenarius · {quest:1032} Satyr Slaying!
	["Follow the road west past {area:415} to {npc:3901}'s camp west of {area:420} to hand in the {item:5461} and take {quest:1032}."] = "",
	-- {quest:1032} Satyr Slaying! · {area:428} Night Run
	["{quest:1032}: Felmusk satyrs at {area:428} along the road east"] = "",

	-- Step 9: Night Run: Satyr Slaying!
	-- {area:428} Night Run · {item:5481} Satyr Horns · {npc:3901} Illiyana
	["Head back east to {area:428} south of the road for sixteen {item:5481} from the Felmusk satyrs (25-27), then return to {npc:3901}."] = "",

	-- Step 10: Delgren the Purifier: The Tower of Althalaxx
	-- {area:413} Maestra's Post · {quest:981} The Tower of Althalaxx · {npc:3663} Delgren the Purifier
	["Quick stop north-west at {area:413} to hand {quest:981} back to {npc:3663}."] = "",

	-- Step 11: Heartswood
	-- {quest:1738} Heartswood · {area:413} Maestra's Post · {area:415} Astranaar · {quest:65602} What Is Love? · {item:190309} Wooden Figurine · {item:190307} Unlit Torch
	["The {quest:1738} is a glowing tree north of the road to {area:413}, in the hills north-west of {area:415}. For {quest:65602}, the {item:190309} lies in a house among the trees north of {area:413} (26.6,22.0): the {item:190307} on the table outside lights at a campfire, and on the archaeologist's cart it draws the figure in the house away from the figurine upstairs. The road west leads on to Stonetalon."] = "{quest:1738} ist ein leuchtender Baum nördlich der Straße nach {area:413}, in den Hügeln nordwestlich von {area:415}. Für {quest:65602} liegt {item:190309} in einem Haus zwischen den Bäumen nördlich von {area:413} (26.6,22.0): {item:190307} vom Tisch draußen entzündest du an einem Lagerfeuer, und am Karren des Archäologen lockt sie die Gestalt im Haus von der Figur oben weg. Die Straße nach Westen führt weiter nach Stonetalon.",
	-- {item:190309} Wooden Figurine · {area:413} Maestra's Post
	["{item:190309}, north of {area:413}"] = "{item:190309}, nördlich von {area:413}",

	-- Step 12: Reclaiming the Charred Vale
	-- {area:460} Sun Rock Retreat · {area:465} Charred Vale · {area:467} Stonetalon Peak · {zone:1443} Desolace
	["Follow the road west past {area:460} (Horde) into the {area:465}: clear six each of the Bloodfury Harpies, Ambushers, Slayers and Roguefeathers (23-26), then head north to {area:467} to hand in before heading south into {zone:1443}."] = "",

	-- Step 13: Nijel's Point
	-- {area:460} Sun Rock Retreat · {area:465} Charred Vale · {zone:1443} Desolace · {area:608} Nijel's Point
	["Follow the road west past {area:460} (Horde) and south-west through the {area:465} into {zone:1443}; {area:608} stands at the top of the pass."] = "Folge der Straße nach Westen an {area:460} (Horde) vorbei und nach Südwesten durch {area:465} nach {zone:1443}; {area:608} liegt oben am Pass.",
	-- {npc:5638} Kreldig Ungor · {npc:11863} Azore Aldamort · {area:599} Thunder Axe Fortress
	["{npc:5638}: the wreck's chest lies below {npc:11863}'s tower, on the way to {area:599}"] = "{npc:5638}: Die Truhe des Wracks liegt unterhalb von {npc:11863}s Turm, auf dem Weg nach {area:599}",

	-- Step 14: Malem chest
	["Malem chest"] = "Truhe der Malems",
	-- {area:608} Nijel's Point
	["The chest lies in the ruins south-west of {area:608}."] = "Die Truhe liegt in den Ruinen südwestlich von {area:608}.",

	-- Step 15: Sargeron
	-- {area:603} Sargeron · {area:608} Nijel's Point
	-- plural, as words: Hatefury Rogues = {npc:4670} Hatefury Rogue · Hatefury Tricksters = {npc:4671} Hatefury Trickster
	["The Hatefury satyrs hold the ruins of {area:603}, east of {area:608}.\nCareful: Hatefury Rogues spawn stealthed, and Hatefury Tricksters have a poison proc on their attacks."] = "Die Satyrn der Zornsäer halten die Ruinen von {area:603}, östlich von {area:608}.\nVorsicht: Schurken der Zornsäer spawnen getarnt, und Schwindler der Zornsäer haben bei ihren Angriffen einen Gift-Proc.",

	-- Step 17: Nijel's Point
	-- {npc:5642} Vahlarriel Demonslayer · {area:599} Thunder Axe Fortress
	["{npc:5642}: the Burning Blade in {area:599}, where her search leads"] = "{npc:5642}: die Brennende Klinge in {area:599}, wohin ihre Suche führt",
	-- {npc:5752} Corporal Melkins
	["{npc:5752}: the Kolkar are at the end of this guide"] = "{npc:5752}: Die Kolkar kommen am Ende dieses Guides",
	-- {npc:5396} Captain Pentigast · {npc:5752} Corporal Melkins
	["{npc:5396}, beside {npc:5752}"] = "{npc:5396}, neben {npc:5752}",
	-- {npc:5396} Captain Pentigast · {quest:1382} Strange Alliance
	["{npc:5396}: {quest:1382}, kill Magram centaurs to reach Friendly with Gelkis"] = "",

	-- Step 18: Azore Aldamort
	-- {npc:11863} Azore Aldamort · {area:599} Thunder Axe Fortress
	["{npc:11863}'s tower stands on the hill west of {area:599}: take his quest first, the sceptre he wants is in the fortress."] = "{npc:11863}s Turm steht auf dem Hügel westlich von {area:599}: Nimm zuerst seine Quest an, das Zepter, das er will, ist in der Festung.",

	-- Step 19: Karnitol's Chest
	-- {npc:11863} Azore Aldamort · {object:177787} Rackmore's Log
	["The wrecked ship lies just south-west of {npc:11863}'s tower; its chest sits beside {object:177787}."] = "Das Schiffswrack liegt direkt südwestlich von {npc:11863}s Turm; seine Truhe steht neben {object:177787}.",
	-- {npc:5638} Kreldig Ungor
	["For {npc:5638}, at the end of this guide"] = "Für {npc:5638}, am Ende dieses Guides",
	-- {object:177787} Rackmore's Log
	["{object:177787}, beside the chest: its two keys drop only while you have the quest"] = "{object:177787}, neben dem Kistchen: dessen zwei Schlüssel fallen nur, solange du den Quest noch trägst",

	-- Step 20: Rackmore's Silver Key
	-- {item:15878} Rackmore's Silver Key
	-- plural, as words: Drysnap Crawlers = {npc:11562} Drysnap Crawler
	["West to the shore: the Drysnap Crawlers and Pincers (33-35) on the beach and the clam beds around the wreck carry {item:15878}, about one in seven."] = "Westlich zur Küste: die Trocken-Schnakes und Kleber (33-35) am Strand sowie die Muschelbetten um das Wrack fallen {item:15878}, etwa eines von sieben.",
	-- {item:15878} Rackmore's Silver Key
	["{item:15878}, from the Drysnap crabs"] = "{item:15878}, von den Trockenschnappkrabben",

	-- Step 21: Sar'theris Strand
	-- {area:598} Sar'theris Strand · {item:15881} Rackmore's Golden Key
	["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it. Work the Naga, Sorceresses and Warriors (32-34) of the strand's southern half until it drops.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), and Tidehunters (36-37) swim off the northern tip: on the way to the chest, keep to the beach and swim straight across."] = "Geh weiter nach Norden bis {area:598}, um {item:15881} zu bekommen: Jede Slitherblade kann ihn fallen lassen. Bearbeite die Naga, Sorceresses und Warriors (32-34) der südlichen Hälfte des Ufers, bis er fällt.\nVorsicht: Die Myrmidons (34-35) halten die Nordhälfte des Strands mit den Sea Witches und Oracles (34-36, Zauberwirker), und Tidehunters (36-37) schwimmen vor der Nordspitze: Auf dem Weg zur Truhe bleib am Strand und schwimm direkt hindurch.",
	-- {item:15881} Rackmore's Golden Key
	["{item:15881}, from the Slitherblade naga"] = "{item:15881}, von den Schlangenschuppen-Naga",

	-- Step 22: Rackmore's Chest
	-- {area:2406} Ranazjar Isle · {object:177786} Rackmore's Chest · {object:177673} Serpent Statue
	["Swim out to {area:2406} off the far northern tip: {object:177786} stands on the shore beside the {object:177673}. Open it with both keys; leave the statue alone."] = "Schwimm hinaus nach {area:2406} vor der äußersten Nordspitze: {object:177786} steht am Ufer neben der {object:177673}. Öffne sie mit beiden Schlüsseln; lass die Statue in Ruhe.",

	-- Step 23: Dalinda Malem
	-- {npc:11863} Azore Aldamort · {npc:5644} Dalinda Malem
	["Back south-east past {npc:11863}'s tower to the Burning Blade's fortress: {npc:5644} hides inside it."] = "Rückwärts südöstlich vom Turm von {npc:11863} zum Festungsbau von Burning Blade: {npc:5644} versteckt sich drin.",
	["Inside"] = "Drinnen",

	-- Step 24: Tyranis Malem and the Seer
	-- {npc:5643} Tyranis Malem
	["{npc:5643} and the Seer"] = "{npc:5643} und der Seher",
	-- {npc:5643} Tyranis Malem · {npc:13019} Burning Blade Seer · {npc:5642} Vahlarriel Demonslayer
	["Her brother {npc:5643} (36) walks the fortress with the Burning Blade cultists (30-33): pull him alone. The {npc:13019} keeps the sceptre in the fortress's main building. {npc:5642} wants four of each kind of cultist on the way."] = "Ihr Bruder {npc:5643} (36) läuft mit den Kultisten der Brennenden Klinge (30-33) durch die Festung: Zieh ihn allein. Der {npc:13019} hält das Zepter im Hauptgebäude der Festung. {npc:5642} will vier von jeder Art Kultist auf dem Weg.",
	-- {item:6767} Tyranis' Pendant
	["{item:6767}; inside"] = "{item:6767}; drinnen",
	-- {quest:5741} Sceptre of Light
	["{quest:5741}; on the top floor"] = "{quest:5741}; im obersten Stockwerk",

	-- Step 25: Escort Dalinda Malem
	-- {npc:5644} Dalinda Malem
	["Escort {npc:5644}"] = "{npc:5644} eskortieren",
	-- {npc:5644} Dalinda Malem
	["{npc:5644}, inside"] = "{npc:5644}, drinnen",
	["Out of Thunder Axe Fortress"] = "Raus aus der Festung Thunder Axe",
	-- {npc:5644} Dalinda Malem · {npc:5642} Vahlarriel Demonslayer · {area:608} Nijel's Point
	["Lead {npc:5644} out of the fortress; she walks off once you are clear of it. {npc:5642} takes the turn-in at {area:608} at the end of the guide."] = "Führ {npc:5644} aus der Festung; sie geht ihrer Wege, sobald ihr draußen seid. {npc:5642} nimmt die Abgabe am Ende des Guides in {area:608} entgegen.",

	-- Step 26: Azore Aldamort
	-- {npc:11863} Azore Aldamort · {area:2407} Kormek's Hut
	["Back west up the hill to {npc:11863}'s tower with the sceptre, then south along the road to {area:2407}."] = "Rückwärts westlich auf den Hügel zum Tränkenstab von {npc:11863}, dann südlich der Straße zu {area:2407}.",
	-- {npc:11863} Azore Aldamort · {npc:12369} Lord Kragaru · {object:177673} Serpent Statue
	["{npc:11863}: {npc:12369} (38) rises at the {object:177673}, for the south loop at the end of 30-40 (06b): keep it"] = "{npc:11863}: {npc:12369} (38) erscheint am {object:177673}, für die Südschleife am Ende von 30-40 (06b): behalte es",

	-- Step 27: Bibbly F'utzbuckle
	-- {area:2407} Kormek's Hut · {npc:11596} Smeed Scrabblescrew · {npc:11438} Bibbly F'utzbuckle · {object:176751} Kodo Bones · {area:596} Kodo Graveyard
	["{area:2407} stands by the road south of the fortress, on the way to {npc:11596}'s camp. {npc:11438} collects {object:176751}; they lie among the skeletons of the {area:596}, where {npc:11596}'s kodos are."] = "{area:2407} steht an der Straße südlich des Festungsbaus, auf dem Weg zu {npc:11596}'s Lager. {npc:11438} sammelt {object:176751}; sie liegen unter den Knochen von {area:596}, wo die Kodos von {npc:11596} sind.",

	-- Step 28: Smeed Scrabblescrew
	-- {npc:11596} Smeed Scrabblescrew · {area:609} Kolkar Village · {area:596} Kodo Graveyard
	["{npc:11596}'s camp is on the road south of {area:609}, by the {area:596}."] = "{npc:11596}s Lager liegt an der Straße südlich von {area:609}, beim {area:596}.",

	-- Step 29: Cork Gizelton: Bodyguard for Hire
	-- {npc:11625} Cork Gizelton · {zone:1443} Desolace · {quest:5821} Bodyguard for Hire · {area:609} Kolkar Village · {npc:11596} Smeed Scrabblescrew
	["{npc:11625}'s caravan makes a roughly hour-long loop through {zone:1443} and offers {quest:5821} only while paused at its northern camp (north of {area:609}, around 60,38 to 66,37) before heading south to {npc:11596}'s camp. Join the escort if the caravan is waiting there; otherwise skip this escort rather than waiting for the next loop."] = "",
	["Escort Gizelton Caravan past Kolkar Centaur Village"] = "",

	-- Step 30: Kodo Bones
	-- {area:596} Kodo Graveyard · {npc:11438} Bibbly F'utzbuckle · {object:176751} Kodo Bones · {object:417353} Extinguished Campfire (no name in this language: may be words) · {quest:79229} Highway Robbery
	["West into the {area:596} first: {npc:11438}'s {object:176751} lie among the skeletons on its western side. Just north of them an {object:417353} starts {quest:79229}, also for {npc:11438}."] = "Zuerst Westen in {area:596}: {npc:11438}'s {object:176751} liegen unter den Knochen auf der Westseite. Just north of them an {object:417353} starts {quest:79229}, also for {npc:11438}.",
	-- {item:13703} Kodo Bone
	["{item:13703}, among the skeletons"] = "{item:13703}, unter den Knochen",
	-- {quest:79229} Highway Robbery · {object:417353} Extinguished Campfire (no name in this language: may be words)
	["{quest:79229}: the {object:417353}"] = "{quest:79229}: das {object:417353}",

	-- Step 31: Kodo Graveyard
	-- {npc:11596} Smeed Scrabblescrew · {item:13892} Kodo Kombobulator · {npc:4702} Ancient Kodo
	-- plural, as words: Ancient Kodos = {npc:4702} Ancient Kodo
	["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702}: it becomes a tamed kodo that follows you. Walk it back to {npc:11596}'s camp; there, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: the Ancient Kodos (36-37) hit hard: tame them, don't fight them."] = "Benutze {item:13892} von {npc:11596} an einem alten, sterbenden oder {npc:4702}: Er wird zu einem gezähmten Kodo, der dir folgt. Bring ihn zurück zum Lager von {npc:11596}; sprich dort mit dem Kodo: Das zählt ihn, und du kannst den nächsten zähmen. Fünf Kodos, einer nach dem anderen. Vorsicht: Die uralten Kodos (36-37) schlagen hart zu: Zähme sie, kämpf nicht mit ihnen.",
	-- {npc:4702} Ancient Kodo
	["on an Aged, Dying or {npc:4702} in the graveyard; don't kill it"] = "an einem gealterten Kodo, einem sterbenden Kodo oder {npc:4702} auf dem Friedhof; töte es nicht",
	-- {npc:11596} Smeed Scrabblescrew
	["the tamed kodo, at {npc:11596}'s camp: talk to it, five times"] = "das gezähmte Kodo, im Lager von {npc:11596}: sprich fünfmal mit ihm",

	-- Step 32: Kodo Graveyard: hides and venom
	-- {area:596} Kodo Graveyard
	["{area:596}: hides and venom"] = "{area:596}: Häute und Gelb",
	-- plural, as words: Aged Kodos = {npc:4700} Aged Kodo · Scorpashi Lashers = {npc:4697} Scorpashi Lasher · Ancient Kodos = {npc:4702} Ancient Kodo
	["The Aged Kodos in the graveyard drop the hides, and the Scorpashi Lashers that hunt around it carry the venom. Careful: the Ancient Kodos (36-37) hit hard: fight only the Aged Kodos."] = "Die Aged-Kodos in der Bestattungsstätte fallen die Häute, und die Scorpashi-Räuber, die es umher jagen, tragen das Gift. Vorsicht: die Aged-Kodos (36-37) schlagen hart: jagde nur die Aged-Kodos.",

	-- Step 34: Magram Village north-west edge
	-- {area:604} Magram Village
	["{area:604} north-west edge"] = "",
	-- {npc:11596} Smeed Scrabblescrew · {area:604} Magram Village
	-- plural, as words: Magram Scouts = {npc:4638} Magram Scout · Magram Guardians = {npc:255560} Magram Guardian
	["South-east from {npc:11596}'s camp to the north-western edge of {area:604}: kill Magram Scouts, Outrunners and Wranglers (32-34) until you reach Friendly with the Gelkis centaurs. Careful: Magram Guardians (39-41) and Necromancers (42-43) hold the deeper village to the south-east: stay on the north-west edge."] = "",
	-- {quest:1382} Strange Alliance
	["{quest:1382}: Friendly with Gelkis"] = "",

	-- Step 35: Gelkis Village
	-- {zone:1443} Desolace · {area:606} Gelkis Village · {npc:5397} Uthek the Wise · {quest:1384} Raid on the Kolkar · {area:609} Kolkar Village
	["West across southern {zone:1443} to {area:606}: {npc:5397} stands at its centre. Take {quest:1384} for the {area:609} stop next; {npc:5397} takes it back on the south loop (30-40/06b)."] = "",
	-- {npc:5397} Uthek the Wise
	-- plural, as words: Crude Charms = {item:6079} Crude Charm
	["{npc:5397}: Crude Charms from the Kolkar next, turnin on 30-40/06b"] = "",

	-- Step 36: Kolkar Village
	-- {area:609} Kolkar Village · {area:608} Nijel's Point · {npc:5752} Corporal Melkins · {quest:93224} Carved Centaur Totems · {npc:5396} Captain Pentigast · {npc:5397} Uthek the Wise · {npc:11596} Smeed Scrabblescrew
	-- plural, as words: Centaur Ears = {item:6067} Centaur Ear · Crude Charms = {item:6079} Crude Charm
	-- was: ["North-east from {npc:11596}'s camp to {area:609}, on the way back to {area:608}: every Kolkar drops Centaur Ears for {npc:5752} and {quest:93224} for {npc:5396}. The Magram south-east of {npc:11596}'s camp drop them too, but their village holds Necromancers (42-43) and Guardians (39-41): stay with the Kolkar (30-35)."] = "Nach Nordosten von {npc:11596}s Lager nach {area:609}, auf dem Weg zurück nach {area:608}: Jeder Kolkar lässt Zentaurenohren für {npc:5752} und {quest:93224} für {npc:5396} fallen. Auch die Magram südöstlich von {npc:11596}s Lager lassen sie fallen, aber ihr Dorf beherbergt Nekromanten (42-43) und Wächter (39-41): Bleibe bei den Kolkar (30-35)."
	["North-east to {area:609} on the way back to {area:608}: every Kolkar drops Centaur Ears for {npc:5752}, {quest:93224} for {npc:5396} and Crude Charms for {npc:5397}. The Magram south-east of {npc:11596}'s camp drop ears and totems too, but their village holds Necromancers (42-43) and Guardians (39-41): stay with the Kolkar (30-35)."] = "",

	-- Step 37: Kormek's Hut
	-- {area:609} Kolkar Village · {area:608} Nijel's Point · {npc:11438} Bibbly F'utzbuckle · {area:2407} Kormek's Hut · {area:35} Booty Bay
	["North-west from {area:609} back along the road to {area:608}: {npc:11438} waits at {area:2407}. He sends you after the robber to {area:35}, where the next guide ends: keep it."] = "Nordwestlich von {area:609} entlang der Straße zurück zu {area:608}: {npc:11438} wartet in {area:2407}. Er schickt dich auf den Räuber zu {area:35}, wo der nächste Guide endet: behalte es.",
	-- {npc:11438} Bibbly F'utzbuckle · {area:35} Booty Bay
	["{npc:11438}: Tokal waits in {area:35}, at the end of the next guide"] = "{npc:11438}: Tokal wartet in {area:35}, am Ende des nächsten Guides",

	-- Step 38: Nijel's Point
	-- {npc:5638} Kreldig Ungor · {zone:1443} Desolace
	["{npc:5638}: the satchel lies off the north-west coast, on {zone:1443}'s south loop at the end of 30-40: keep it"] = "{npc:5638}: Die Tasche liegt vor der Nordwestküste, auf der Südschleife von {zone:1443} am Ende von 30-40: Behalte sie",

	-- Step 39: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "Flieg nach {area:442}",
	-- {area:608} Nijel's Point
	["{area:608} flight master"] = "Flugmeister von {area:608}",

	-- Step 40: Boat to Stormwind Harbor
	-- {area:17203} Stormwind Harbor
	["Boat to {area:17203}"] = "Boot nach {area:17203}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Escort the caravan"] = "Die Karawane eskortieren",
	-- ["From {area:415} head north-west into the hills: the {quest:1738} is a glowing tree north of the road to {area:413}. If you took {quest:65602}, the {item:190309} lies in a house among the trees north of {area:413} (26.6,22.0). Then back past {area:415} to the {area:1276}."] = "Geh von {area:415} nach Nordwesten in die Hügel: {quest:1738} ist ein leuchtender Baum nördlich der Straße nach {area:413}. Hast du {quest:65602} angenommen, liegt {item:190309} in einem Haus zwischen den Bäumen nördlich von {area:413} (26,6, 22,0). Geh dann zurück an {area:415} vorbei zum {area:1276}.",
	-- ["From {area:415} head south-west to the {area:1276}, a tunnel through the mountains into Stonetalon."] = "Reite von {area:415} nach Südwesten zum {area:1276}, einem Tunnel durch die Berge ins Steinkrallengebirge.",
	-- ["From {area:415} ride north-west into the hills: the {quest:1738} is a glowing tree north of the road to {area:413}. If you took {quest:65602}, the {item:190309} lies in a house among the trees north of {area:413} (26.6,22.0). Then back past {area:415} to the {area:1276}."] = "Reite von {area:415} nach Nordwesten in die Hügel: {quest:1738} ist ein leuchtender Baum nördlich der Straße nach {area:413}. Falls du {quest:65602} angenommen hast, liegt {item:190309} in einem Haus zwischen den Bäumen nördlich von {area:413} (26.6,22.0). Dann zurück an {area:415} vorbei zum {area:1276}.",
	-- ["From {zone:1455}'s {npc:1573}"] = "Von {npc:1573} in {zone:1455}",
	-- ["Her brother {npc:5643} (36) walks the fortress with the Burning Blade cultists (30-33): pull him alone. The {npc:13019} keeps the sceptre in the fortress's main building."] = "Ihr Bruder {npc:5643} (36) läuft mit den Kultisten der Burning Blade (30-33) durch die Festung: Zieh ihn allein. {npc:13019} hat das Zepter im Hauptgebäude der Festung.",
	-- ["North-east from {npc:11596}'s camp to {area:609}, on the way back to {area:608}: every Kolkar drops Centaur Ears for {npc:5752} and {quest:93224} for {npc:5396}. The Magram south-east of {npc:11596}'s camp drop them too, but their village holds Necromancers (42-43) and Guardians (39-41): stay with the Kolkar (30-35)."] = "Nach Nordosten von {npc:11596}s Lager nach {area:609}, auf dem Weg zurück nach {area:608}: Jeder Kolkar lässt Zentaurenohren für {npc:5752} und {quest:93224} für {npc:5396} fallen. Auch die Magram südöstlich von {npc:11596}s Lager lassen sie fallen, aber ihr Dorf beherbergt Nekromanten (42-43) und Wächter (39-41): Bleibe bei den Kolkar (30-35).",
	-- ["Scorpashi venom"] = "Skorpashigift",
	-- ["Take the boat to {area:442} from Menethil's docks."] = "Nimm das Schiff von Menethils Anlegestelle nach {area:442}.",
	-- ["Take the boat to {area:442} from Menethil's docks. {npc:3649} stands in {area:442}, north of the flight master."] = "Nimm das Schiff von Menethils Anlegestelle nach {area:442}. {npc:3649} steht in {area:442}, nördlich des Flugmeisters.",
	-- ["The Gizelton Caravan waits at {area:2407}."] = "Gizeltons Karawane wartet bei {area:2407}.",
	-- ["The Hatefury satyrs hold the ruins of {area:603}, east of {area:608}."] = "Die Satyrn der Zornsäer halten die Ruinen von {area:603}, östlich von {area:608}.",
	-- ["The Kolkar roam the plains around {area:609}; their ears are for {npc:5752}."] = "Die Kolkar streifen über die Ebenen um {area:609}; ihre Ohren sind für {npc:5752}.",
	-- ["The Scorpashi scorpids hunt the hills around {area:2407} on the road south."] = "Die Skorpashi-Skorpide jagen in den Hügeln um {area:2407} an der Straße nach Süden.",
	-- ["The {area:1276}"] = "{area:1276}",
	-- ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702}: it becomes a tamed kodo that follows you. Walk it back to {npc:11596}'s camp; there, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time; Aged Kodos also drop the hides, and the Scorpashi Lashers that hunt around the graveyard carry the venom."] = "Benutze den {item:13892} von {npc:11596} an einem Aged Kodo, Dying Kodo oder {npc:4702}: Es wird zu einem gezähmten Kodo, das dir folgt. Führ es zurück zum Lager von {npc:11596}; sprich dort mit dem Kodo: Das zählt es und lässt dich das nächste zähmen. Fünf Kodos, eines nach dem anderen; Aged Kodos lassen auch die Felle fallen, und die Scorpashi Lashers, die rund um den Friedhof jagen, tragen das Gift.",
	-- ["Use {npc:11596}'s {item:13892} on an {npc:4700} and walk the tamed kodo back to his camp, five times; Aged Kodos also drop the hides."] = "Benutze {npc:11596}s {item:13892} an einem {npc:4700} und führ den gezähmten Kodo zu seinem Lager zurück, fünfmal; Gealterte Kodos lassen auch die Bälge fallen.",
	-- ["Walk with the caravan south past {area:609}; Kolkar ambushers jump it on the way. Stay close until it stops at {area:2617}. The ambushers are 34-35 and come in waves: skip it if you are below 33."] = "Geh mit der Karawane nach Süden an {area:609} vorbei; unterwegs überfallen sie Wegelagerer der Kolkar. Bleib dicht dran, bis sie bei {area:2617} anhält. Die Wegelagerer sind Stufe 34-35 und kommen in Wellen: Überspring sie, wenn du unter 33 bist.",
	-- ["{item:190309}, north of {area:413}"] = "{item:190309}, nördlich von {area:413}",
	-- ["{npc:3649}: {item:279915}, from Sylessa in Menethil"] = "{npc:3649}: {item:279915}, von Sylessa in Menethil",
	-- ["{npc:5638}: the satchel lies off the north-west coast, on the south loop at the end of 30-40 (06-badlands): keep it"] = "{npc:5638}: Die Tasche liegt vor der Nordwestküste, auf der Südschleife am Ende von 30-40 (06-badlands): Behalte sie",
	-- ["{npc:5644} hides inside the Burning Blade's fortress south-west of {area:608}."] = "{npc:5644} versteckt sich in der Festung der Burning Blade südwestlich von {area:608}.",
	-- ["{object:177787}, beside the chest: keep it, its keys and chest come on {zone:1443}'s south loop at the end of 30-40"] = "{object:177787}, neben der Truhe: Behalte es, die Schlüssel und die Truhe kommen auf der Südrunde durch {zone:1443} am Ende von 30-40",
}
