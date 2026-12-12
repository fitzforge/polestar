-- German (deDE): the guide forever/alliance/nightelf/01-teldrassil (forever/alliance/nightelf/01-teldrassil.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Aldrassil
	-- {area:256} Aldrassil · {area:188} Shadowglen
	["You start at the foot of {area:256}, the great tree of {area:188}."] = "Du beginnst am Fuß von {area:256}, dem großen Baum von {area:188}.",
	-- {npc:2077} Melithar Staghelm
	["{npc:2077}, by the path"] = "{npc:2077}, am Pfad",
	-- {npc:1992} Tarindrella
	["{npc:1992}, south of the tree"] = "{npc:1992}, südlich des Baums",

	-- Step 2: Shadowglen: kill these as you meet them
	-- {area:188} Shadowglen
	["{area:188}: kill these as you meet them"] = "{area:188}: Töte diese, sobald du ihnen begegnest",
	-- {area:256} Aldrassil
	-- plural, as words: Young Nightsabers = {npc:2031} Young Nightsaber · Young Thistle Boars = {npc:1984} Young Thistle Boar · Grells = {npc:1988} Grell
	["Young Nightsabers and Young Thistle Boars (level 1-2) roam around {area:256}: kill them first before heading west into the Grells."] = "",

	-- Step 3: The grells west of the tree
	["The grells west of the tree"] = "Die Grells westlich des Baums",
	-- {item:3297} Fel Moss · {npc:1989} Grellkin
	-- plural, as words: Grells = {npc:1988} Grell · Gnarlpine Totems = {item:279082} Gnarlpine Totem
	-- was: ["Grells (level 2-3) carry {item:3297} in the woods west of the tree, by the totems. The {npc:1989} further north are level 3-4: the Grells by the totems are enough."] = "Grells (Stufe 2-3) tragen {item:3297} in den Wäldern westlich des Baums, bei den Totems. Die {npc:1989} weiter nördlich sind Stufe 3-4: Die Grells bei den Totems reichen."
	["Grells (level 2-3) carry {item:3297} in the woods west of the tree, by the Gnarlpine Totems. The {npc:1989} further north are level 3-4: the Grells by the totems are enough."] = "",

	-- Step 4: Back at Aldrassil
	-- {area:256} Aldrassil
	["Back at {area:256}"] = "Zurück bei {area:256}",
	-- {npc:3595} Shanda · {quest:97979} The Goddess Provides · {spell:1259799} Elune's Light · {spell:20580} Shadowmeld
	["{npc:3595}'s quest, {quest:97979}, asks for the two night elf racial spells, {spell:1259799} and {spell:20580}, once each; both are in the spellbook (P)."] = "Die Quest von {npc:3595}, {quest:97979}, verlangt die beiden Nachtelfen-Volkszauber {spell:1259799} und {spell:20580}, je einmal; beide stehen im Zauberbuch (P).",
	-- {npc:2079} Conservator Ilthalaine · {npc:3596} Ayanna Everstride
	["{npc:2079}: a sigil for {npc:3596}"] = "{npc:2079}: ein Siegel für {npc:3596}",
	-- {npc:2082} Gilshalan Windwalker
	["{npc:2082}, on the tree's ramp"] = "{npc:2082}, auf der Rampe des Baums",
	-- {npc:3595} Shanda
	["{npc:3595}: in at the tree's front entrance and up the ramp; upstairs"] = "{npc:3595}: Geh durch den Vordereingang in den Baum und die Rampe hinauf; oben",
	-- {quest:97979} The Goddess Provides · {spell:1259799} Elune's Light · {spell:20580} Shadowmeld · {npc:3595} Shanda
	["{quest:97979}: cast {spell:1259799} and {spell:20580}, then hand it back to {npc:3595}"] = "{quest:97979}: Wirke {spell:1259799} und {spell:20580}, dann gib sie bei {npc:3595} ab",
	-- {npc:8583} Dirania Silvershine
	["{npc:8583}, east of the tree"] = "{npc:8583}, östlich des Baums",

	-- Step 5: North to Shadowthread Cave
	-- {area:257} Shadowthread Cave
	["North to {area:257}"] = "Nach Norden zur {area:257}",
	-- {area:256} Aldrassil · {npc:1994} Githyiss the Vile · {npc:8584} Iverron
	-- plural, as words: Mangy Nightsabers = {npc:2032} Mangy Nightsaber · Thistle Boars = {npc:1985} Thistle Boar
	["Mangy Nightsabers and Thistle Boars roam north of {area:256}, on the way to the cave. {npc:1994} sits deep inside. {npc:8584} waits in the trees west of the cave mouth."] = "Räudige Nachtsäbler und Distelkeiler streifen nördlich von {area:256} auf dem Weg zur Höhle umher. {npc:1994} sitzt tief im Inneren. {npc:8584} wartet in den Bäumen westlich des Höhleneingangs.",
	-- plural, as words: Webwood Spiders = {npc:1986} Webwood Spider
	["Webwood Spiders; below ground"] = "Netzwaldspinnen; unter der Erde",

	-- Step 6: Aldrassil
	-- {area:256} Aldrassil · {npc:3593} Alyissia · {npc:3594} Frahun Shadewhisper · {npc:3595} Shanda · {npc:3596} Ayanna Everstride · {npc:3597} Mardant Strongoak
	["The trainers stand upstairs inside {area:256}, along the ramp that winds up the tree: {npc:3593} and {npc:3594} on the first level, {npc:3595} above them, {npc:3596} and {npc:3597} at the top. The arrow cannot tell the levels apart."] = "Die Lehrer stehen oben in {area:256}, entlang der Rampe, die sich den Baum hinaufwindet: {npc:3593} und {npc:3594} auf der ersten Ebene, {npc:3595} darüber, {npc:3596} und {npc:3597} ganz oben. Der Pfeil kann die Ebenen nicht unterscheiden.",
	-- {npc:3593} Alyissia
	["{npc:3593}, the warrior trainer; inside"] = "{npc:3593}, der Kriegerlehrer; drinnen",
	-- {npc:3596} Ayanna Everstride
	["{npc:3596}, the hunter trainer"] = "{npc:3596}, die Jägerlehrerin",
	-- {npc:3594} Frahun Shadewhisper
	["{npc:3594}, the rogue trainer"] = "{npc:3594}, der Schurkenlehrer",
	-- {npc:3595} Shanda
	["{npc:3595}, the priest trainer: in at the tree's front entrance and up the ramp"] = "{npc:3595}, die Priesterlehrerin: durch den Vordereingang des Baums hinein und die Rampe hinauf",
	-- {npc:3597} Mardant Strongoak · {area:256} Aldrassil
	["{npc:3597}, the druid trainer at {area:256}"] = "{npc:3597}, der Druidenlehrer bei {area:256}",

	-- Step 7: Webwood Egg and the antidote
	-- {quest:917} Webwood Egg
	["{quest:917} and the antidote"] = "{quest:917} und das Gegengift",
	-- {object:4406} Webwood Eggs · {area:257} Shadowthread Cave · {area:256} Aldrassil
	-- plural, as words: Hyacinth Mushrooms = {item:10639} Hyacinth Mushroom · Grells = {npc:1988} Grell
	["The {object:4406} lie at the back of {area:257}: take the central path, then left where it splits, up to the high ledge. Hyacinth Mushrooms drop from Grells, Moonpetal Lilies grow by the ponds north of {area:256}."] = "Die {object:4406} liegen hinten in der {area:257}: Nimm den mittleren Pfad, dann links an der Gabelung, hinauf zum hohen Felsvorsprung. Hyazinth-Pilze lassen Grells fallen, Mondblütenlilien wachsen an den Teichen nördlich von {area:256}.",
	-- plural, as words: Grells = {npc:1988} Grell
	["Grells"] = "Grells",

	-- Step 9: Shadowglen
	["Below ground"] = "Unter der Erde",
	-- {quest:97236} Fang of Githyiss
	["{quest:97236}; below ground"] = "{quest:97236}; unter der Erde",

	-- Step 10: Aldrassil
	-- {npc:3514} Tenaron Stormgrip
	["{npc:3514}, at the top of the tree"] = "{npc:3514}, oben im Baum",

	-- Step 11: The moonwell
	["The moonwell"] = "Der Mondbrunnen",
	-- {area:256} Aldrassil
	["The moonwell sits north of {area:256}."] = "Der Mondbrunnen liegt nördlich von {area:256}.",
	-- {item:5185} Crystal Phial
	["Use the {item:5185} at the moonwell"] = "Benutze die {item:5185} am Mondbrunnen",

	-- Step 12: Tenaron Stormgrip
	-- {area:256} Aldrassil · {object:654846} Lost Journal
	["Back to the top of {area:256}. The {object:654846} lies beside him."] = "Zurück nach oben auf {area:256}. Die {object:654846} liegt neben ihm.",
	["Upstairs"] = "Oben",
	-- {object:654846} Lost Journal
	["{object:654846}, upstairs"] = "{object:654846}, oben",
	-- {npc:3595} Shanda · {area:256} Aldrassil · {npc:3600} Laurna Morninglight · {area:186} Dolanaar
	["{npc:3595}, the priest trainer, on the second level of {area:256} on the way down: {npc:3600} in {area:186} takes it"] = "{npc:3595}, die Priesterlehrerin, auf der zweiten Ebene von {area:256} auf dem Weg nach unten: {npc:3600} in {area:186} nimmt sie an",

	-- Step 13: Iverron's Antidote
	-- {npc:8583} Dirania Silvershine · {area:256} Aldrassil · {npc:8584} Iverron
	["Take the antidote from {npc:8583} at the foot of {area:256} only now, on the way down: it lasts five minutes. {npc:8584} waits north-west, by the cave: go straight on to him."] = "Nimm das Gegengift von {npc:8583} am Fuß von {area:256} erst jetzt, auf dem Weg nach unten: Es wirkt fünf Minuten lang. {npc:8584} wartet im Nordwesten an der Höhle: Geh direkt zu ihm.",

	-- Step 14: Porthannius
	-- {area:188} Shadowglen · {area:256} Aldrassil · {npc:6780} Porthannius · {area:186} Dolanaar
	["Leave {area:188} by the path south-east of {area:256}: {npc:6780} stands beside it, where it goes down towards the road to {area:186}."] = "Verlass {area:188} über den Pfad südöstlich von {area:256}: {npc:6780} steht daneben, wo er hinab zur Straße nach {area:186} führt.",

	-- Step 15: Zenn Foulhoof
	-- {area:188} Shadowglen · {npc:2150} Zenn Foulhoof · {area:186} Dolanaar
	["Follow the road south-west out of {area:188}. {npc:2150} sits beside it just east of {area:186}."] = "Folge der Straße nach Südwesten aus {area:188} hinaus. {npc:2150} sitzt daneben gleich östlich von {area:186}.",

	-- Step 16: Dolanaar
	-- {npc:265811} Lyreena Duskblade
	["{npc:265811}, by the campfire"] = "{npc:265811}, am Lagerfeuer",

	-- Step 17: The Great Outdoors
	-- {npc:265811} Lyreena Duskblade · {npc:6286} Zarrin · {skill:129} First Aid · {npc:6094} Byancie · {zone:1457} Darnassus · {area:442} Auberdine
	["With a profession learned, {npc:265811} also offers its Camping 101, which its trainer takes: alchemy and herbalism beside {npc:6286}, {skill:129} with {npc:6094} in the inn, skinning and leatherworking at the Maneweavers' camp on the road west, fishing and tailoring in {zone:1457}, enchanting north of the city, blacksmithing, mining and engineering in {area:442}."] = "Mit einem erlernten Beruf bietet {npc:265811} auch dessen Camping 101 an, das sein Lehrer annimmt: Alchemie und Kräuterkunde neben {npc:6286}, {skill:129} bei {npc:6094} im Gasthaus, Kürschnerei und Lederverarbeitung im Lager der Mähnenweber an der Straße nach Westen, Angeln und Schneiderei in {zone:1457}, Verzauberkunst nördlich der Stadt, Schmiedekunst, Bergbau und Ingenieurskunst in {area:442}.",
	-- {npc:265811} Lyreena Duskblade · {spell:1229451} Boosted Rest
	["/sit by {npc:265811}'s campfire until you get {spell:1229451}"] = "/sit an {npc:265811}s Lagerfeuer, bis du {spell:1229451} erhältst",

	-- Step 18: Camping 101: Alchemy
	-- {npc:3603} Cyndra Kindwhisper · {skill:171} Alchemy
	["{npc:3603} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3603} nimmt sie entgegen, sobald deine Fertigkeit in {skill:171} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:3603} Cyndra Kindwhisper · {npc:6286} Zarrin
	["{npc:265811}: for {npc:3603}, beside {npc:6286}"] = "{npc:265811}: für {npc:3603}, neben {npc:6286}",

	-- Step 19: Camping 101: Herbalism
	-- {npc:3604} Malorne Bladeleaf · {skill:182} Herbalism
	["{npc:3604} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3604} nimmt sie entgegen, sobald deine Fertigkeit in {skill:182} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:3604} Malorne Bladeleaf · {npc:6286} Zarrin
	["{npc:265811}: for {npc:3604}, beside {npc:6286}"] = "{npc:265811}: für {npc:3604}, neben {npc:6286}",

	-- Step 20: Camping 101: First Aid
	-- {npc:6094} Byancie · {skill:129} First Aid
	["{npc:6094} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:6094} nimmt sie entgegen, sobald deine Fertigkeit in {skill:129} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:6094} Byancie
	["{npc:265811}: for {npc:6094} in the inn"] = "{npc:265811}: für {npc:6094} im Gasthaus",

	-- Step 21: Camping 101: Skinning
	-- {npc:6287} Radnaal Maneweaver · {skill:393} Skinning
	["{npc:6287} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:6287} nimmt sie entgegen, sobald deine Fertigkeit in {skill:393} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:6287} Radnaal Maneweaver
	["{npc:265811}: for {npc:6287}, by the road west"] = "{npc:265811}: für {npc:6287}, an der Straße nach Westen",

	-- Step 22: Camping 101: Leatherworking
	-- {npc:3605} Nadyia Maneweaver · {skill:165} Leatherworking
	["{npc:3605} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3605} nimmt sie entgegen, sobald deine Fertigkeit in {skill:165} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:3605} Nadyia Maneweaver
	["{npc:265811}: for {npc:3605}, by the road west"] = "{npc:265811}: für {npc:3605}, an der Straße nach Westen",

	-- Step 23: Camping 101: Fishing
	-- {npc:4156} Astaia · {skill:356} Fishing
	["{npc:4156} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:4156} nimmt sie an, sobald deine Fertigkeit in {skill:356} 20 erreicht: Sammle oder stelle bis dahin her, der Guide läuft so lange weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:4156} Astaia · {zone:1457} Darnassus
	["{npc:265811}: for {npc:4156} in {zone:1457}"] = "{npc:265811}: für {npc:4156} in {zone:1457}",

	-- Step 24: Camping 101: Tailoring
	-- {npc:11050} Trianna · {skill:197} Tailoring
	["{npc:11050} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11050} nimmt sie an, sobald deine Fertigkeit in {skill:197} 20 erreicht: Sammle oder stelle bis dahin her, der Guide läuft so lange weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:11050} Trianna · {zone:1457} Darnassus
	["{npc:265811}: for {npc:11050} in {zone:1457}"] = "{npc:265811}: für {npc:11050} in {zone:1457}",

	-- Step 25: Camping 101: Enchanting
	-- {npc:3606} Alanna Raveneye · {skill:333} Enchanting
	["{npc:3606} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3606} nimmt sie an, sobald deine Fertigkeit in {skill:333} 20 erreicht: Sammle oder stelle bis dahin her, der Guide läuft so lange weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:3606} Alanna Raveneye · {zone:1457} Darnassus
	["{npc:265811}: for {npc:3606} north of {zone:1457}"] = "{npc:265811}: für {npc:3606} nördlich von {zone:1457}",

	-- Step 26: Camping 101: Blacksmithing
	-- {npc:6300} Elisa Steelhand · {skill:164} Blacksmithing
	["{npc:6300} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:6300} nimmt sie an, sobald deine Fertigkeit in {skill:164} 20 erreicht: Sammle oder stelle bis dahin her, der Guide läuft so lange weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:6300} Elisa Steelhand · {area:442} Auberdine
	["{npc:265811}: for {npc:6300} in {area:442}"] = "{npc:265811}: für {npc:6300} in {area:442}",

	-- Step 27: Camping 101: Mining
	-- {npc:6297} Kurdram Stonehammer · {skill:186} Mining
	["{npc:6297} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:6297} nimmt sie an, sobald deine Fertigkeit in {skill:186} 20 erreicht: Sammle oder stelle bis dahin her, der Guide läuft so lange weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:6297} Kurdram Stonehammer · {area:442} Auberdine
	["{npc:265811}: for {npc:6297} in {area:442}"] = "{npc:265811}: für {npc:6297} in {area:442}",

	-- Step 28: Camping 101: Engineering
	-- {npc:11037} Jenna Lemkenilli · {skill:202} Engineering
	["{npc:11037} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11037} nimmt sie an, sobald deine Fertigkeit in {skill:202} 20 erreicht: Sammle oder stelle bis dahin her, der Guide läuft so lange weiter.",
	-- {npc:265811} Lyreena Duskblade · {npc:11037} Jenna Lemkenilli · {area:442} Auberdine
	["{npc:265811}: for {npc:11037} in {area:442}"] = "{npc:265811}: für {npc:11037} in {area:442}",

	-- Step 29: Zarrin
	-- {npc:6286} Zarrin
	["{npc:6286}, south of the inn: Camping 101 asks you to learn it"] = "{npc:6286}, südlich vom Gasthaus: Camping 101 verlangt, dass du es lernst",

	-- Step 30: Cyndra Kindwhisper
	["talk to the trainer"] = "sprich mit dem Lehrer",
	-- {npc:3603} Cyndra Kindwhisper · {npc:6286} Zarrin
	["{npc:3603}, beside {npc:6286}"] = "{npc:3603}, neben {npc:6286}",

	-- Step 31: Malorne Bladeleaf
	-- {npc:3604} Malorne Bladeleaf · {npc:6286} Zarrin
	["{npc:3604}, beside {npc:6286}"] = "{npc:3604}, neben {npc:6286}",

	-- Step 32: Byancie
	-- {npc:6094} Byancie
	["{npc:6094}, in the inn"] = "{npc:6094}, im Gasthaus",

	-- Step 33: Dolanaar
	-- {quest:5621} Garments of the Moon · {spell:613} Lesser Heal · {npc:3600} Laurna Morninglight
	["Priests: {quest:5621} counts only {spell:613} (Rank 2). {npc:3600} trains priests too: learn it from her now if you have not yet."] = "Priester: {quest:5621} zählt nur {spell:613} (Rang 2). {npc:3600} bildet Priesterinnen ebenfalls aus: Lerne es jetzt von ihr, falls noch nicht geschehen.",
	-- {npc:3515} Corithras Moonrage
	["{npc:3515}, south of the inn"] = "{npc:3515}, südlich des Gasthauses",
	-- {npc:3608} Aldia
	["{npc:3608}, upstairs"] = "{npc:3608}, oben",
	-- {npc:3567} Tallonkai Swiftroot
	["{npc:3567}, upstairs"] = "{npc:3567}, oben",
	-- {npc:3600} Laurna Morninglight
	["{npc:3600}, inside"] = "{npc:3600}, drinnen",
	-- {npc:3600} Laurna Morninglight · {npc:12429} Sentinel Shaya · {area:259} Lake Al'Ameth
	["{npc:3600}: heal {npc:12429} by {area:259}"] = "{npc:3600}: Heile {npc:12429} am {area:259}",

	-- Step 34: Dolanaar
	-- {npc:2151} Moon Priestess Amara
	["{npc:2151} patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her."] = "{npc:2151} patrouilliert auf der Straße westlich des Dorfs: Wenn sie nicht beim Pfeil ist, folge der Straße, bis du sie triffst.",
	-- {npc:2151} Moon Priestess Amara
	["{npc:2151}, on the road west of the village"] = "{npc:2151}, an der Straße westlich des Dorfs",

	-- Step 35: Teldrassil: kill these as you meet them
	-- {quest:940} Teldrassil
	["{quest:940}: kill these as you meet them"] = "{quest:940}: Töte diese, sobald du ihnen begegnest",
	-- {area:186} Dolanaar · {area:260} Starbreeze Village · {npc:3567} Tallonkai Swiftroot
	-- plural, as words: Strigid Owls = {npc:1995} Strigid Owl · Webwood Lurkers = {npc:1998} Webwood Lurker · Befouled Webwoods = {npc:272096} Befouled Webwood
	["Nightsabers, Strigid Owls and Webwood Lurkers roam all around {area:186} and along the road east; the lurkers also drop the recipe's spider legs. The moonwell is at the west edge of {area:260}.\nCareful: the Befouled Webwoods (10-11) in the woods north-west of {area:186}, around 47-52,34-56, are over you now: take the silk from the Webwood Lurkers and leave the webwoods for {npc:3567}'s quest later. Duskstalker (9, a rare nightsaber) and Oakenscowl (9, elite) roam the woods south of {area:186}, around 54-62,73-77: leave them be."] = "Nachtsäbler, Strigid-Eulen und Waldweberlauerer streifen überall um {area:186} und entlang der Straße nach Osten; die Lauerer lassen auch die Spinnenbeine für das Rezept fallen. Der Mondbrunnen liegt am westlichen Rand von {area:260}.\nVorsicht: Die Befleckten Waldweber (10-11) im Wald nordwestlich von {area:186}, etwa bei 47-52,34-56, sind jetzt zu stark für dich: Nimm die Seide von den Waldweberlauerern und hebe dir die Waldweber für {npc:3567}s Quest später auf. Duskstalker (9, ein seltener Nachtsäbler) und Oakenscowl (9, Elite) streifen durch die Wälder südlich von {area:186}, etwa bei 54-62,73-77: Lass sie in Ruhe.",
	["Nightsabers"] = "Nachtsäbler",
	-- plural, as words: Webwood Lurkers = {npc:1998} Webwood Lurker
	["Webwood Lurkers"] = "Waldweberlauerer",

	-- Step 36: Zenn Foulhoof
	-- {npc:2150} Zenn Foulhoof · {area:186} Dolanaar · {area:260} Starbreeze Village
	["{npc:2150} sits by the road just east of {area:186}, between {area:186} and {area:260}."] = "{npc:2150} sitzt an der Straße knapp östlich von {area:186}, zwischen {area:186} und {area:260}.",

	-- Step 37: Starbreeze Village
	-- {npc:2107} Gaerolas Talvethren · {object:126158} Tallonkai's Dresser
	["{npc:2107} stands upstairs in a house in the village, east of the moonwell: go up inside, the arrow cannot tell the floors apart. {object:126158} is in the house on the hill at the east end of the village."] = "{npc:2107} steht oben in einem Haus im Dorf, östlich des Mondbrunnens: Geh drinnen nach oben, der Pfeil kann die Stockwerke nicht unterscheiden. {object:126158} steht im Haus auf dem Hügel am Ostende des Dorfes.",
	-- {item:5619} Jade Phial
	["Use the {item:5619} at the moonwell"] = "Benutze die {item:5619} am Mondbrunnen",
	-- {object:126158} Tallonkai's Dresser
	["{object:126158}; inside"] = "{object:126158}; drinnen",

	-- Step 38: Lake Al'Ameth
	-- {npc:2150} Zenn Foulhoof · {npc:2080} Denalan · {quest:919} Timberling Sprouts
	-- plural, as words: Lasher Sproutlings = {npc:275703} Lasher Sproutling
	["South-west of Starbreeze, south of {npc:2150}. {npc:2080} tends his saplings on the shore; Lasher Sproutlings and Timberlings wander around him, and the {quest:919} grow among them."] = "Südwestlich von Starbreeze, südlich von {npc:2150}. {npc:2080} pflegt seine Setzlinge am Ufer; Wildschlagsetzlinge und Timberlings wandern um ihn herum, und die {quest:919} wachsen zwischen ihnen.",
	-- {npc:2080} Denalan · {quest:922} Rellian Greenspyre · {zone:1457} Darnassus
	["{npc:2080}: {quest:922} in {zone:1457} takes it"] = "{npc:2080}: {quest:922} in {zone:1457} nimmt sie an",

	-- Step 39: Sentinel Shaya
	-- {npc:12429} Sentinel Shaya · {area:259} Lake Al'Ameth · {area:186} Dolanaar · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12429} kneels wounded on the rocks at the north edge of {area:259}, on the walk back to {area:186}, with no quest mark over her. Cast {spell:613} (Rank 2) on her, then {spell:1243}: Rank 1 of {spell:613} does not count. She runs off once both land and is back in about 5 minutes."] = "{npc:12429} kniet verwundet auf den Felsen am Nordrand des {area:259}, auf dem Rückweg nach {area:186}, ohne Questmarkierung über ihr. Wirke {spell:613} (Rang 2) auf sie, dann {spell:1243}: Rang 1 von {spell:613} zählt nicht. Sie läuft davon, sobald beide gewirkt sind, und ist nach etwa 5 Minuten zurück.",
	-- {npc:12429} Sentinel Shaya
	["Heal and fortify {npc:12429}"] = "Heile und stärke {npc:12429}",

	-- Step 41: Seek Redemption!
	-- {area:186} Dolanaar · {npc:2150} Zenn Foulhoof · {npc:7234} Ferocitas the Dream Eater
	-- plural, as words: Fel Cones = {object:1673} Fel Cone
	["Fel Cones lie under the trees all around {area:186} and {npc:2150}: pick them up on the road east and hand them to {npc:2150} on the way to {npc:7234}."] = "Teufelszapfen liegen unter den Bäumen rund um {area:186} und {npc:2150}: Sammle sie auf der Straße nach Osten ein und gib sie auf dem Weg zu {npc:7234} bei {npc:2150} ab.",

	-- Step 42: Ferocitas the Dream Eater
	-- {npc:7234} Ferocitas the Dream Eater · {area:260} Starbreeze Village · {item:8049} Gnarlpine Necklace
	-- plural, as words: Gnarlpine Mystics = {npc:7235} Gnarlpine Mystic
	["Gnarlpine Mystics and {npc:7234} camp north-east of {area:260}. {npc:7234} drops the {item:8049}: open it for the jewel.\nCareful: {npc:7234} waits near the camp fire with mystics around him, so pulling him without adds is hard."] = "Mystiker der Knarzklauen und {npc:7234} lagern nordöstlich von {area:260}. {npc:7234} lässt {item:8049} fallen: Öffne es für den Edelstein.\nVorsicht: {npc:7234} wartet nahe dem Lagerfeuer, umgeben von Mystikern, also ist es schwer, ihn ohne Adds zu pullen.",
	-- {item:8049} Gnarlpine Necklace · {npc:7234} Ferocitas the Dream Eater
	["{item:8049}, from {npc:7234}"] = "{item:8049}, von {npc:7234}",

	-- Step 43: Dolanaar
	-- {area:186} Dolanaar · {area:262} Ban'ethil Barrow Den · {npc:3567} Tallonkai Swiftroot
	["Back west to {area:186} before heading into {area:262}: hand {npc:3567} the jewel on the way."] = "",

	-- Step 44: Fel Rock's mouth
	-- {area:258} Fel Rock
	["{area:258}'s mouth"] = "Eingang des {area:258}",

	-- Step 45: Fel Rock
	-- {npc:2038} Lord Melenas
	["{npc:2038} waits inside the cave, at the bottom or up on the ledge; keep to the right."] = "{npc:2038} wartet in der Höhle, unten oder oben auf dem Felsvorsprung; halte dich rechts.",
	-- {npc:2038} Lord Melenas
	["{npc:2038}; below ground"] = "{npc:2038}; unter der Erde",

	-- Step 46: The road to Darnassus
	-- {zone:1457} Darnassus
	["The road to {zone:1457}"] = "Die Straße nach {zone:1457}",
	-- {area:258} Fel Rock
	-- plural, as words: Gnarlpine Ambushers = {npc:2152} Gnarlpine Ambusher
	["Gnarlpine Ambushers hide along the road west of {area:258}."] = "Wegelagerer der Knarzklauen verstecken sich entlang der Straße westlich des {area:258}.",

	-- Step 47: Radnaal Maneweaver
	-- {npc:6287} Radnaal Maneweaver
	["{npc:6287}, camped beside the road before Shayla"] = "{npc:6287}, lagert an der Straße vor Shayla",

	-- Step 48: Nadyia Maneweaver
	-- {npc:3605} Nadyia Maneweaver · {npc:6287} Radnaal Maneweaver
	["{npc:3605}, beside {npc:6287}"] = "{npc:3605}, neben {npc:6287}",

	-- Step 49: Sentinel Shayla Nightbreeze
	-- {area:261} Gnarlpine Hold
	["West along the road toward the city. Shayla walks this stretch of road, from the arrow south-west to the bend at about 38,54 and back: if she isn't at the arrow, follow the road south-west. Every Gnarlpine furbolg drops fangs: the ambushers on this road, the barrow's and {area:261}'s all count."] = "Nach Westen die Straße entlang in Richtung Stadt. Shayla läuft diesen Straßenabschnitt ab, vom Pfeil nach Südwesten bis zur Biegung bei etwa 38,54 und zurück: Wenn sie nicht beim Pfeil ist, folge der Straße nach Südwesten. Jeder Furbolg der Knarzklauen lässt Fänge fallen: Die Wegelagerer an dieser Straße, die im Grabhügel und die in {area:261} zählen alle.",

	-- Step 50: Darnassus
	-- {quest:922} Rellian Greenspyre · {area:1658} Cenarion Enclave · {npc:7316} Sister Aquinne · {npc:7313} Priestess A'moora · {npc:8396} Sentinel Dalia Sunblade · {item:279378} Lunar Pendant
	["Into the city through the gate. {quest:922} is just south of the {area:1658} at the north end, {npc:7316} in the west, {npc:7313} and {npc:8396} in the Temple of the Moon at the south end. On the way back out, use Dalia's {item:279378} at the bank and at the city gate; the other two owls wait for your last visit."] = "Durch das Tor in die Stadt. {quest:922} steht gleich südlich von {area:1658} am Nordende, {npc:7316} im Westen, {npc:7313} und {npc:8396} im Tempel des Mondes am Südende. Benutze auf dem Rückweg Dalias {item:279378} an der Bank und am Stadttor; die anderen beiden Eulen warten auf deinen letzten Besuch.",
	-- {npc:7313} Priestess A'moora
	["{npc:7313}, in the Temple of the Moon"] = "{npc:7313}, im Tempel des Mondes",
	-- {npc:8396} Sentinel Dalia Sunblade
	["{npc:8396}, beside her"] = "{npc:8396}, neben ihr",
	-- {item:279378} Lunar Pendant
	["{item:279378}: the bank, on the way out"] = "{item:279378}: die Bank, auf dem Weg nach draußen",
	["the city gate"] = "das Stadttor",

	-- Step 51: Ban'ethil Barrow Den's entrance
	-- {area:262} Ban'ethil Barrow Den
	["{area:262}'s entrance"] = "Eingang von {area:262}",

	-- Step 52: Ban'ethil Barrow Den
	-- {npc:275744} Sentinel Lynessa Duskblossom · {npc:7317} Oben Rageclaw
	-- plural, as words: Gnarlpine Defenders = {npc:2010} Gnarlpine Defender
	["The barrow is south of the road. {npc:275744} is held inside, {npc:7317} sleeps in its depths, and the four relic chests sit in the lower rooms. Its furbolgs drop Shayla's fangs.\nCareful: the barrow's Gnarlpine Defenders, Augurs and Shamans (7-9) stand in threes in the narrow tunnels: pull each group back toward the entrance before you go deeper."] = "Der Hügel liegt südlich der Straße. {npc:275744} wird drinnen gefangen gehalten, {npc:7317} schläft in der Tiefe, und die vier Relikttruhen stehen in den unteren Räumen. Die Furbolgs dort lassen Shaylas Reißzähne fallen.\nVorsicht: Die Verteidiger, Auguren und Schamanen der Gnarlpine (7-9) im Hügel stehen zu dritt in den engen Tunneln: Zieh jede Gruppe zurück Richtung Eingang, bevor du tiefer gehst.",
	-- {item:5220} Gnarlpine Fang
	["{item:5220}: any Gnarlpine furbolg"] = "{item:5220}: jeder Gnarlpine-Furbolg",
	-- {npc:7317} Oben Rageclaw
	["{npc:7317}, below ground"] = "{npc:7317}, unter der Erde",
	-- plural, as words: Gnarlpine Shamans = {npc:2009} Gnarlpine Shaman
	["Gnarlpine Shamans"] = "Schamanen der Knarzklauen",

	-- Step 53: Rageclaw
	-- {npc:7318} Rageclaw · {npc:7317} Oben Rageclaw · {area:736} Ban'ethil Hollow · {item:8149} Voodoo Charm
	["{npc:7318} (level 10), {npc:7317}'s soulless body, walks around {area:736} in the den: kill him, then use {npc:7317}'s {item:8149}."] = "{npc:7318} (Stufe 10), der seelenlose Körper von {npc:7317}, läuft in der Höhle von {area:736} umher: Töte ihn und benutze dann den {item:8149} von {npc:7317}.",
	-- {npc:7318} Rageclaw · {area:736} Ban'ethil Hollow
	["{npc:7318}, in the den; walks around {area:736}: look inside the circle on the map"] = "{npc:7318}, in der Höhle; läuft in {area:736} umher: Such im Kreis auf der Karte",

	-- Step 54: Escaping Ban'ethil
	-- {npc:275744} Sentinel Lynessa Duskblossom · {npc:2081} Sentinel Kyra Starsong · {area:186} Dolanaar
	["Escort {npc:275744} out of the barrow; {npc:2081} in {area:186} takes the report."] = "Eskortiere {npc:275744} aus dem Grabhügel; {npc:2081} in {area:186} nimmt den Bericht an.",
	["Walk Lynessa out and keep her alive"] = "Führ Lynessa hinaus und halte sie am Leben",
	-- {area:736} Ban'ethil Hollow
	["{area:736}, outside the barrow"] = "{area:736}, außerhalb des Grabhügels",

	-- Step 55: The Pools of Arlithrien
	-- {area:478} Pools of Arlithrien
	["The {area:478}"] = "Die {area:478}",
	["South-west of the barrow. The moonwell sits by the pools."] = "Südwestlich des Grabhügels. Der Mondbrunnen liegt bei den Teichen.",
	-- {item:5621} Tourmaline Phial
	["Use the {item:5621} at the moonwell"] = "Benutze die {item:5621} am Mondbrunnen",

	-- Step 56: Gnarlpine Hold
	-- {object:6751} Strange Fruited Plant
	-- plural, as words: Gnarlpine Avengers = {npc:2013} Gnarlpine Avenger
	["South of the pools. The {object:6751} grows by the Hold; the furbolgs around it drop the rest of the fangs.\nCareful: the Gnarlpine Avengers (9-10) and Augurs here stand close together and many players died at the Hold: pull them one at a time."] = "Südlich der Teiche. {object:6751} wächst beim Hold; die Furbolgs drumherum lassen den Rest der Reißzähne fallen.\nVorsicht: Die Rächer der Knarzklauen (9-10) und Auguren hier stehen dicht beieinander, und viele Spieler sind am Hold gestorben: Zieh sie einzeln.",

	-- Step 57: Dolanaar
	-- {npc:2151} Moon Priestess Amara · {area:264} Oracle Glade
	["{npc:2151} patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her. Train your level 10 spells before heading north-west to the {area:264}."] = "",

	-- Step 58: Tallonkai Swiftroot
	-- {npc:3567} Tallonkai Swiftroot · {quest:932} Twisted Hatred · {npc:272116} Xethorr the Wicked · {area:264} Oracle Glade
	-- plural, as words: Befouled Webwoods = {npc:272096} Befouled Webwood
	["{npc:3567}: {quest:932}'s Befouled Webwoods and the elite {npc:272116}'s moss, on the walk to the {area:264}"] = "{npc:3567}: die Besudelten Waldweber für {quest:932} und das Moos des Elite-Gegners {npc:272116}, auf dem Weg zur {area:264}",

	-- Step 59: Befouled Webwoods
	-- plural, as words: Befouled Webwoods = {npc:272096} Befouled Webwood
	["Befouled Webwoods"] = "Besudelte Waldweber",
	-- {area:264} Oracle Glade · {npc:272116} Xethorr the Wicked · {item:281023} Mature Fel Moss
	-- plural, as words: Befouled Webwoods = {npc:272096} Befouled Webwood
	["North-west of Dolanaar, on the way to the {area:264}, Befouled Webwoods creep through the woods; {npc:272116} prowls at their east edge and carries the {item:281023}.\n{npc:272116} is elite (level 12): grouping up is advised. Clear the webwoods around him first and pull him on his own."] = "Nordwestlich von Dolanaar, auf dem Weg zur {area:264}, kriechen Besudelte Waldweber durch die Wälder; {npc:272116} streift an ihrem Ostrand umher und trägt das {item:281023}.\n{npc:272116} ist ein Elite-Gegner (Stufe 12): Eine Gruppe wird empfohlen. Räum zuerst die Waldweber um ihn herum weg und zieh ihn allein.",

	-- Step 60: The Wellspring River
	-- {area:265} Wellspring River
	["The {area:265}"] = "{area:265}",
	-- {area:265} Wellspring River · {npc:272116} Xethorr the Wicked · {area:186} Dolanaar
	-- plural, as words: Mossy Tumors = {item:5170} Mossy Tumor · Befouled Webwoods = {npc:272096} Befouled Webwood
	["West from the webwoods to the {area:265}, then north along it to the glade: the timberlings along its banks drop the Mossy Tumors.\nCareful: {npc:272116}, a level 12 elite, prowls the east edge of the Befouled Webwoods north-west of {area:186}: if you are alone, keep clear of the webwoods and go round him."] = "Von den Waldwebern nach Westen zu {area:265}, dann an ihm entlang nach Norden zur Lichtung: Die Holzlinge an seinen Ufern lassen die Moosartigen Tumore fallen.\nVorsicht: {npc:272116}, ein Elite der Stufe 12, streift am Ostrand der Besudelten Waldweber nordwestlich von {area:186} umher: Wenn du allein bist, halte dich von den Waldwebern fern und geh um ihn herum.",
	-- {item:5170} Mossy Tumor
	["{item:5170}: timberlings"] = "{item:5170}: Timberlings",

	-- Step 61: Oracle Glade
	-- {object:6752} Strange Fronded Plant
	["The moonwell is in the middle of the glade. The {object:6752} grows at its north end."] = "Der Mondbrunnen liegt mitten auf der Lichtung. Die {object:6752} wächst an ihrem Nordende.",
	-- {npc:3519} Sentinel Arynia Cloudsbreak
	["{npc:3519}, by the moonwell"] = "{npc:3519}, am Mondbrunnen",
	-- {item:18152} Amethyst Phial
	["Use the {item:18152} at the moonwell"] = "Benutze die {item:18152} am Mondbrunnen",

	-- Step 62: Bloodfeather harpies
	["Bloodfeather harpies"] = "Harpyien der Blutfedern",
	-- {quest:938} Mist
	["The Bloodfeather harpies nest on the slopes west and north of the glade. {quest:938}, an injured sabercat, lies by the glade's west wall among them: lead her back to Sentinel Arynia at the moonwell before her time runs out.\nCareful: The harpies stand packed together, so extra ones often join a fight. Casters are mixed in among them."] = "Die Bloodfeather-Harpyien nisten an den Hängen westlich und nördlich der Lichtung. {quest:938}, eine verletzte Säbelzahnkatze, liegt an der Westmauer der Lichtung mitten unter ihnen: Führ sie zurück zu Schildwache Arynia am Mondbrunnen, bevor ihre Zeit abläuft.\nVorsicht: Die Harpyien stehen dicht gedrängt, deshalb mischen sich oft weitere in einen Kampf ein. Zwischen ihnen stehen Zauberwirker.",
	-- {quest:938} Mist
	["{quest:938}, by the west wall"] = "{quest:938}, an der Westmauer",
	-- {quest:938} Mist
	["Lead {quest:938} to the moonwell"] = "Führ {quest:938} zum Mondbrunnen",

	-- Step 63: Sentinel Arynia Cloudsbreak
	["Back to the moonwell."] = "Zurück zum Mondbrunnen.",

	-- Step 64: Hatescreech and Windmistress Gaedress
	-- {npc:272034} Hatescreech · {npc:272044} Windmistress Gaedress
	["{npc:272034} and {npc:272044}"] = "{npc:272034} und {npc:272044}",
	-- {npc:272034} Hatescreech · {npc:272044} Windmistress Gaedress · {object:6752} Strange Fronded Plant · {npc:7319} Lady Sathrah · {npc:272046} Witchmother Arysa · {area:186} Dolanaar
	["{npc:272034} and {npc:272044} (level 10) fly just west of the moonwell, and the {object:6752} grows at the glade's north end. {npc:7319} and {npc:272046} (level 12) wait until you are level 11, after {area:186} and Ursal."] = "",

	-- Step 65: Sentinel Shayla Nightbreeze
	-- {area:186} Dolanaar
	["South from the glade to the road: Shayla walks the road west of {area:186}, from where the path down from the glade meets it south-west to the bend at about 38,54 and back."] = "Von der Lichtung nach Süden zur Straße: Shayla läuft die Straße westlich von {area:186} ab, von dort, wo der Pfad von der Lichtung herab auf sie trifft, nach Südwesten bis zur Biegung bei etwa 38,54 und zurück.",

	-- Step 66: Dolanaar
	-- {area:186} Dolanaar
	["South from the glade to the road, then east to {area:186}."] = "",
	-- {npc:6094} Byancie
	["{npc:6094}, inside"] = "{npc:6094}, drinnen",
	-- {item:3371} Empty Vial · {npc:3614} Narret Shadowgrove · {npc:6094} Byancie
	["{item:3371} from {npc:3614}, beside {npc:6094}"] = "{item:3371} von {npc:3614}, neben {npc:6094}",
	-- {npc:3600} Laurna Morninglight · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["{npc:3600}: {npc:11401} in {zone:1457} takes it"] = "{npc:3600}: {npc:11401} in {zone:1457} nimmt sie an",
	-- {item:159} Refreshing Spring Water · {npc:6736} Innkeeper Keldamyr · {npc:6094} Byancie
	["{item:159} from {npc:6736}, for {npc:6094}"] = "{item:159} von {npc:6736}, für {npc:6094}",
	-- {zone:1457} Darnassus
	["Fandral in {zone:1457} takes it"] = "Fandral in {zone:1457} nimmt sie an",
	-- {npc:3602} Kal · {npc:4217} Mathrengyl Bearwalker · {zone:1457} Darnassus
	["{npc:3602}: {npc:4217} in {zone:1457} takes it"] = "{npc:3602}: {npc:4217} in {zone:1457} nimmt sie an",
	-- {npc:3598} Kyra Windblade · {quest:1684} Elanaria · {zone:1457} Darnassus
	["{npc:3598}, the warrior trainer: {quest:1684} in {zone:1457} takes it"] = "{npc:3598}, der Kriegerlehrer: {quest:1684} in {zone:1457} nimmt sie an",

	-- Step 67: Tallonkai Swiftroot
	-- {npc:3567} Tallonkai Swiftroot · {npc:272116} Xethorr the Wicked
	["Back upstairs to {npc:3567} with the webwoods done and {npc:272116}'s moss."] = "Zurück nach oben zu {npc:3567}, mit erledigten Waldwebern und dem Moos von {npc:272116}.",

	-- Step 68: Lake Al'Ameth
	-- {npc:2080} Denalan
	-- plural, as words: Sprouted Fronds = {object:7510} Sprouted Frond · Lasher Sproutlings = {npc:275703} Lasher Sproutling
	["South-east of Dolanaar, to {npc:2080}: hand in both plants and take the Sprouted Fronds beside him. Lasher Sproutlings wander around him on the shore."] = "",

	-- Step 69: Dolanaar again
	-- {area:186} Dolanaar
	["{area:186} again"] = "Wieder {area:186}",
	-- {area:259} Lake Al'Ameth · {area:186} Dolanaar · {npc:6094} Byancie · {item:159} Refreshing Spring Water · {npc:6736} Innkeeper Keldamyr
	-- was: ["{npc:6094} takes a {item:159} with the fronds and the vial: if you drank yours, buy another from {npc:6736} in this inn before you hand in."] = "{npc:6094} nimmt {item:159} samt den Wedeln und der Phiole: Falls du deins getrunken hast, kauf vor der Abgabe ein neues bei {npc:6736} in diesem Gasthaus."
	["North-west from {area:259}, back to {area:186}. {npc:6094} takes a {item:159} with the fronds and the vial: if you drank yours, buy another from {npc:6736} in this inn before you hand in."] = "",

	-- Step 70: Taming the Beast
	-- {item:15921} Taming Rod · {area:186} Dolanaar
	-- plural, as words: Webwood Lurkers = {npc:1998} Webwood Lurker · Nightsaber Stalkers = {npc:2043} Nightsaber Stalker · Strigid Screechers = {npc:1996} Strigid Screecher
	["Each of Dazalar's quests comes with a {item:15921} for the beast he names, and the rod goes back to him in {area:186}. Webwood Lurkers creep around the village, Nightsaber Stalkers and Strigid Screechers roam the woods south of it."] = "Jede Quest von Dazalar gibt dir eine {item:15921}: Benutze sie an dem Wildtier, das er nennt, und bring den Stab dann zu ihm nach {area:186} zurück. Waldweberlauerer schleichen um das Dorf, Pirschende Nachtsäbler und Strigidkreischer streifen durch die Wälder südlich davon.",
	-- {npc:1998} Webwood Lurker · {item:15921} Taming Rod
	["{npc:1998}: tame it with the {item:15921}"] = "{npc:1998}: Zähme ihn mit der {item:15921}",
	-- {npc:2043} Nightsaber Stalker · {item:15921} Taming Rod
	["{npc:2043}: tame it with the {item:15921}"] = "{npc:2043}: Zähme ihn mit der {item:15921}",
	-- {npc:1996} Strigid Screecher · {item:15921} Taming Rod
	["{npc:1996}: tame it with the {item:15921}"] = "{npc:1996}: Zähme ihn mit der {item:15921}",
	-- {npc:4146} Jocaste · {zone:1457} Darnassus
	["{npc:4146} in {zone:1457} takes it"] = "{npc:4146} in {zone:1457} nimmt sie an",

	-- Step 71: Ursal the Mauler
	-- {area:186} Dolanaar · {area:478} Pools of Arlithrien
	-- was: ["South-west from {area:259}, past the {area:478}: Ursal prowls the far south of the island.\nCareful: Gnarlpine of roughly level 9-11 crowd the camp and sit close together, so it is easy to pull several at once. Take them on singly before you engage Ursal."] = "Von {area:259} nach Südwesten, an {area:478} vorbei: Ursal streift ganz im Süden der Insel umher.\nVorsicht: Knarzklauen etwa der Stufen 9-11 drängen sich im Lager und stehen dicht beieinander, daher ist es leicht, mehrere auf einmal zu pullen. Nimm sie einzeln vor, bevor du dich Ursal stellst."
	["South-west from {area:186}, past the {area:478}: Ursal prowls the far south of the island.\nCareful: Gnarlpine of roughly level 9-11 crowd the camp and sit close together, so it is easy to pull several at once. Take them on singly before you engage Ursal."] = "",

	-- Step 72: Dolanaar
	-- {area:186} Dolanaar · {zone:1457} Darnassus
	["North-east from Ursal's den back to {area:186}: hand in Ursal before heading west toward {zone:1457}."] = "",

	-- Step 73: Sentinel Eralya Leafshadow
	-- {area:186} Dolanaar · {area:264} Oracle Glade
	["Take the road north-west from {area:186}; she still lies beside it, where the path turns north to the {area:264}."] = "",

	-- Step 74: Lady Sathrah
	-- {area:264} Oracle Glade · {area:266} Wellspring Lake · {npc:7319} Lady Sathrah
	["North from Eralya back past the {area:264} along the island's northern edge by {area:266}, where {npc:7319}, a level 12 spider, lurks."] = "",

	-- Step 75: Witchmother Arysa
	-- {npc:272046} Witchmother Arysa
	-- plural, as words: Bloodfeather Matriarchs = {npc:2021} Bloodfeather Matriarch
	["On the way back south to the glade: {npc:272046} (level 12) flies on the slopes north-west of the moonwell, among Bloodfeather Matriarchs (11). Pull the harpies around her first."] = "Auf dem Rückweg nach Süden zur Lichtung: {npc:272046} (Stufe 12) fliegt an den Hängen nordwestlich des Mondbrunnens, zwischen Matriarchinnen der Blutfedern (11). Zieh zuerst die Harpyien um sie herum weg.",

	-- Step 76: Sentinel Arynia again
	["Sentinel Arynia again"] = "Wieder zu Schildwache Arynia",
	-- {object:673378} Oracle Tree Bark
	["{object:673378}, just west of the moonwell"] = "{object:673378}, gleich westlich des Mondbrunnens",
	-- {object:673378} Oracle Tree Bark · {zone:1457} Darnassus
	["the same {object:673378}: Fandral in {zone:1457} takes it"] = "dieselbe {object:673378}: Fandral in {zone:1457} nimmt sie an",

	-- Step 77: Into Darnassus
	-- {area:1657} Darnassus
	["Into {area:1657}"] = "Hinein in {area:1657}",
	-- {npc:4241} Mydrannul · {area:1659} Craftsmen's Terrace
	["{npc:4241}, on the {area:1659} just inside the city"] = "{npc:4241}, auf {area:1659} direkt hinter dem Stadteingang",

	-- Step 79: Elanaria
	-- {quest:1684} Elanaria · {area:1660} Warrior's Terrace
	["{quest:1684} stands on the {area:1660}, just inside the city."] = "{quest:1684} steht auf {area:1660}, direkt hinter dem Stadteingang.",

	-- Step 80: Vorlus Vilehoof
	-- {quest:1683} Vorlus Vilehoof · {area:736} Ban'ethil Hollow · {quest:1684} Elanaria
	["Back out of the city gate and east along the road: {quest:1683} stands south of it, by {area:736}. Bring his horn back to {quest:1684}."] = "Zurück durch das Stadttor und die Straße nach Osten: {quest:1683} steht südlich davon, bei {area:736}. Bring sein Horn zu {quest:1684} zurück.",
	-- {area:736} Ban'ethil Hollow
	["East from the city gate to {area:736}"] = "Vom Stadttor nach Osten zu {area:736}",

	-- Step 82: Darnassus
	-- {area:1657} Darnassus · {item:279378} Lunar Pendant · {area:1659} Craftsmen's Terrace · {area:3425} Cenarion Hold · {npc:4241} Mydrannul · {npc:3516} Arch Druid Fandral Staghelm · {area:1658} Cenarion Enclave · {quest:922} Rellian Greenspyre · {npc:4092} Lariia · {npc:7999} Tyrande Whisperwind · {npc:7313} Priestess A'moora · {npc:8396} Sentinel Dalia Sunblade
	["Follow the road west into {area:1657} and use the {item:279378} at the inn on the {area:1659} and at the tunnel mouth below {area:3425} for the last two owls. {npc:4241} stands on the {area:1659} just inside the city. {npc:3516} is in the {area:1658} at the north end of the city, {quest:922} just south of it; {npc:4092}, {npc:7999}, {npc:7313} and {npc:8396} are in the Temple of the Moon at the south end."] = "Folge der Straße nach Westen in {area:1657} und benutze den {item:279378} im Gasthaus am {area:1659} und am Tunnelmund unterhalb von {area:3425} für die letzten beiden Eulen. {npc:4241} steht am {area:1659} direkt in der Stadt. {npc:3516} ist im {area:1658} am Nordende der Stadt, {quest:922} direkt südlich davon; {npc:4092}, {npc:7999}, {npc:7313} und {npc:8396} sind im Tempel des Mondes am Südende.",
	-- {npc:4088} Elanaria · {area:1660} Warrior's Terrace · {spell:71} Defensive Stance
	["{npc:4088}, on the {area:1660}: {spell:71}"] = "{npc:4088}, auf {area:1660}: {spell:71}",
	-- {item:279378} Lunar Pendant · {area:1659} Craftsmen's Terrace
	["{item:279378}: the inn on the {area:1659}"] = "{item:279378}: das Gasthaus auf {area:1659}",

	-- Step 83: Warrior trainer
	["Warrior trainer"] = "Kriegerlehrer",
	-- {area:1660} Warrior's Terrace · {quest:1684} Elanaria
	["Level 12 spells while you're on the {area:1660}: the warrior trainers stand beside {quest:1684}."] = "Zauber der Stufe 12, wenn du schon auf {area:1660} bist: Die Kriegerlehrer stehen neben {quest:1684}.",

	-- Step 85: Darnassus
	-- {npc:3516} Arch Druid Fandral Staghelm · {area:1658} Cenarion Enclave
	["{npc:3516}, in the {area:1658}"] = "{npc:3516}, im {area:1658}",

	-- Step 86: Cenarion Enclave
	-- {npc:4146} Jocaste · {area:1658} Cenarion Enclave · {spell:5149} Beast Training
	["{npc:4146}, in the {area:1658}: {spell:5149}"] = "{npc:4146}, in {area:1658}: {spell:5149}",

	-- Step 87: Cenarion Enclave trainers
	-- {area:1658} Cenarion Enclave
	["{area:1658} trainers"] = "Lehrer in {area:1658}",
	-- {area:1658} Cenarion Enclave
	["Level 12 spells while you're in the {area:1658}: the hunter, rogue and druid trainers all stand in it."] = "Zauber der Stufe 12, wenn du schon in {area:1658} bist: Die Lehrer für Jäger, Schurken und Druiden stehen alle dort.",

	-- Step 89: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave
	["{npc:4217}, in the {area:1658}"] = "{npc:4217}, im {area:1658}",
	-- {area:3425} Cenarion Hold
	["the tunnel mouth below {area:3425}, on the way south"] = "der Tunneleingang unterhalb von {area:3425}, auf dem Weg nach Süden",
	-- {npc:4092} Lariia
	["{npc:4092}, in the Temple of the Moon"] = "{npc:4092}, im Tempel des Mondes",
	-- {npc:7999} Tyrande Whisperwind · {npc:4092} Lariia
	["{npc:7999}, above {npc:4092}"] = "{npc:7999}, über {npc:4092}",
	-- {quest:2520} Sathrah's Sacrifice
	["{quest:2520}, standing in the temple's central fountain"] = "{quest:2520}, steht im zentralen Brunnen des Tempels",
	-- {npc:11401} Priestess Alathea
	["{npc:11401}, in the Temple of the Moon: Starshards"] = "{npc:11401}, im Tempel des Mondes: Sternensplitter",

	-- Step 90: Priest trainer
	["Priest trainer"] = "Priesterlehrer",
	-- {npc:11401} Priestess Alathea
	["Level 12 spells while you're in the Temple of the Moon: the priest trainers stand beside {npc:11401}."] = "Zauber der Stufe 12, wenn du schon im Tempel des Mondes bist: Die Priesterlehrer stehen neben {npc:11401}.",

	-- Step 91: Ilyenia Moonfire
	-- {npc:11866} Ilyenia Moonfire · {area:1660} Warrior's Terrace
	["While you're here: learn Staves from {npc:11866} ({area:1660}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Wenn du schon hier bist: Lerne Stäbe bei {npc:11866} ({area:1660}, 10 Silber); die Nahkampfwaffe eines Jägers besteht vor allem aus ihren Werten, und Zweihänder bieten die meisten.",

	-- Step 92: Ilyenia Moonfire
	-- {npc:11866} Ilyenia Moonfire · {area:1660} Warrior's Terrace
	["While you're here: learn Staves from {npc:11866} ({area:1660}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Wenn du schon hier bist: Lerne Stäbe bei {npc:11866} ({area:1660}, 10 Silber); ein Stab bietet beim Leveln mehr Zauberwerte als eine Einhandwaffe.",

	-- Step 95: Alanna Raveneye
	-- {npc:3606} Alanna Raveneye · {quest:97940} Camping 101: Enchanting
	["{npc:3606}, north of the city: {quest:97940}"] = "{npc:3606}, nördlich der Stadt: {quest:97940}",

	-- Step 96: Portal to Teldrassil
	-- {quest:940} Teldrassil
	["Portal to {quest:940}"] = "Portal nach {quest:940}",

	-- Step 97: Rut'theran Village
	-- {area:702} Rut'theran Village · {npc:10118} Nessa Shadowsong · {npc:3838} Vesprystus · {quest:6342} Flight to Auberdine · {area:442} Auberdine · {npc:4200} Laird
	["Take the portal down to {area:702}. {npc:10118} stands on the dock, {npc:3838} by the hippogryphs. Once you have {quest:6342}, talk to {npc:3838} again and choose the flight to {area:442}: it is free and lands beside {npc:4200}. If the flight map opens instead, close it and talk to him again holding Shift."] = "Nimm das Portal hinunter nach {area:702}. {npc:10118} steht am Steg, {npc:3838} bei den Hippogryphen. Hast du {quest:6342}, sprich noch einmal mit {npc:3838} und wähle den Flug nach {area:442}: Er ist kostenlos und landet neben {npc:4200}. Öffnet sich stattdessen die Flugkarte, schließe sie und sprich noch einmal mit ihm, während du Umschalt gedrückt hältst.",
	-- {npc:3838} Vesprystus · {quest:6342} Flight to Auberdine
	["talk to {npc:3838} again: free with {quest:6342}"] = "sprich noch einmal mit {npc:3838}: kostenlos mit {quest:6342}",

	-- Step 98: Auberdine
	-- {npc:3841} Caylais Moonfeather · {npc:4200} Laird
	["Learn the flight path from {npc:3841} where you land. {npc:4200}'s fish stall is just north of her, by the docks.\nThe boat docks west of the village. The flight master stands on the hill south of the inn; the quest givers are spread along the main street."] = "Lerne die Flugroute bei {npc:3841}, wo du landest. {npc:4200}s Fischstand liegt direkt nördlich von ihr, bei den Docks.\nDas Boot legt westlich des Dorfes an. Der Flugmeister steht auf dem Hügel südlich des Gasthauses; die Questgeber verteilen sich entlang der Hauptstraße.",
	["The WANTED poster outside the inn"] = "Der Steckbrief vor dem Gasthaus",
	-- {npc:3666} Wizbang Cranktoggle
	["{npc:3666}, upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart"] = "{npc:3666}, oben im Gasthaus: Nimm drinnen die Treppe, der Pfeil kann die Stockwerke nicht unterscheiden",

	-- Step 99: Return to Nessa
	-- {area:702} Rut'theran Village · {npc:3841} Caylais Moonfeather · {item:16263} Laird's Response · {npc:10118} Nessa Shadowsong · {area:442} Auberdine
	["Fly back to {area:702} from {npc:3841}, hand {item:16263} to {npc:10118} on the dock, then fly back to {area:442}."] = "Flieg mit {npc:3841} zurück nach {area:702}, gib {item:16263} am Dock bei {npc:10118} ab und flieg dann zurück nach {area:442}.",

	-- Step 100: The Long Wash
	-- {quest:983} Buzzbox 827 · {object:175207} Beached Sea Creature
	-- plural, as words: Tide Crawlers = {npc:2232} Tide Crawler · Darkshore Threshers = {npc:2185} Darkshore Thresher
	["Tide Crawlers scuttle along the shore below the village; {quest:983} stands on the beach just south of the docks. Darkshore Threshers swim in the shallows. The {object:175207} lies on the shore just south of the village."] = "Gezeitenkriecher krabbeln unterhalb des Dorfes am Ufer entlang; {quest:983} steht am Strand gleich südlich der Anlegestelle. Dunkelküstendrescher schwimmen im seichten Wasser. {object:175207} liegt gleich südlich des Dorfes am Ufer.",
	-- plural, as words: Crawler Legs = {item:5385} Crawler Leg · Tide Crawlers = {npc:2232} Tide Crawler
	["Crawler Legs: the Tide Crawlers"] = "Kriecherbeine: die Gezeitenkriecher",
	-- {quest:983} Buzzbox 827 · {zone:1439} Darkshore
	-- plural, as words: Thresher Eyes = {item:5412} Thresher Eye
	["{quest:983}: Thresher Eyes, on the {zone:1439} guide's first beach stop"] = "{quest:983}: Thresher-Augen, am ersten Strandstopp des {zone:1439}-Guides",

	-- Step 101: Auberdine
	-- {npc:3649} Thundris Windweaver
	["{npc:3649}, north end of the village"] = "{npc:3649}, am Nordende des Dorfes",

	-- Step 102: Gubber Blump
	-- {npc:10216} Gubber Blump · {item:12238} Darkshore Grouper
	["Fishers only: {npc:10216} stands on the pier. His {item:12238} is fished from the pier itself."] = "Nur für Angler: {npc:10216} steht auf dem Pier. Sein {item:12238} wird direkt vom Pier aus geangelt.",
	-- {npc:10216} Gubber Blump
	["{npc:10216}, on the pier"] = "{npc:10216}, auf dem Pier",

	-- Step 103: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {quest:5929} Great Bear Spirit · {area:493} Moonglade · {npc:10897} Sindrayl · {npc:11800} Silva Fil'naveth · {area:702} Rut'theran Village
	["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5929} sits in the woods to the north-west. Learn {area:493}'s flight path from {npc:10897}, south of the lake, for later trips. Then {npc:11800} in {area:2361} flies Druids straight to {area:702} from her gossip: hers is no flight path to learn. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Wirke {spell:18960}. {npc:11802} ist in {area:2361}; {quest:5929} sitzt im Wald im Nordwesten. Lerne die Flugroute von {area:493} bei {npc:10897} südlich des Sees, für spätere Reisen. Dann fliegt {npc:11800} in {area:2361} Druiden über ihr Gesprächsmenü direkt nach {area:702}: Bei ihr gibt es keine Flugroute zu lernen. {npc:11802} steht oben in seinem Gebäude: Geh drinnen hoch, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- {spell:18960} Teleport: Moonglade
	["Cast {spell:18960}"] = "Wirke {spell:18960}",
	-- {quest:5929} Great Bear Spirit
	["Speak with the {quest:5929}"] = "Sprich mit dem {quest:5929}",

	-- Step 104: Back to Darnassus
	-- {npc:10118} Nessa Shadowsong · {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave
	["{npc:10118} stands on the Rut'theran dock where you land. Then take the portal up to {npc:4217} in the {area:1658}."] = "{npc:10118} steht am Steg von Rut'theran, wo du landest. Nimm dann das Portal hinauf zu {npc:4217} in der {area:1658}.",

	-- Step 107: Rut'theran Village flight master
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "Flugmeister von {area:702}",
	-- {zone:1457} Darnassus
	["Take the portal down from {zone:1457} to the hippogryphs."] = "Nimm das Portal von {zone:1457} hinab zu den Hippogryphen.",

	-- Step 108: The Moonkin Stone
	-- {object:177525} Moonkin Stone
	["The {object:177525}"] = "Der {object:177525}",
	-- {object:177525} Moonkin Stone · {area:442} Auberdine · {item:15208} Cenarion Moondust
	["The {object:177525} stands in the hills just east of {area:442}. The {item:15208} calls Lunaclaw there, and her spirit appears once she is defeated."] = "Der {object:177525} steht in den Hügeln direkt östlich von {area:442}. Mit {item:15208} rufst du Mondklaue dort herbei, und ihr Geist erscheint, sobald sie besiegt ist.",

	-- Step 109: Auberdine flight master
	-- {area:442} Auberdine
	["{area:442} flight master"] = "Flugmeister von {area:442}",

	-- Step 110: Body and Heart
	-- {area:702} Rut'theran Village · {npc:4217} Mathrengyl Bearwalker · {area:442} Auberdine
	["Fly to {area:702} once more and take the portal up to {npc:4217}, then fly back to {area:442}."] = "Flieg noch einmal nach {area:702} und nimm das Portal hinauf zu {npc:4217}, dann flieg zurück nach {area:442}.",

	-- Step 111: Back to Auberdine
	-- {area:442} Auberdine
	["Back to {area:442}"] = "Zurück zu {area:442}",
	-- {area:702} Rut'theran Village
	["Take the portal down to the hippogryphs at {area:702}."] = "Nimm das Portal hinunter zu den Hippogryphen bei {area:702}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["/sit by {npc:265811}'s campfire until you get Boosted Rest"] = "Mit /sit am Lagerfeuer von {npc:265811} sitzen, bis du Verbesserter Ruhebonus bekommst",
	-- ["Boat to {zone:1453}"] = "Boot nach {zone:1453}",
	-- ["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5929} sits in the woods to the north-west. Learn the {area:493} flight path in {area:2361} and fly to {area:702} (by way of {area:442})."] = "Wirke {spell:18960}. {npc:11802} ist in {area:2361}; {quest:5929} steht in den Wäldern im Nordwesten. Lerne den Flugpunkt {area:493} in {area:2361} und flieg nach {area:702} (über {area:442}).",
	-- ["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5929} sits in the woods to the north-west. Then {npc:11800} in {area:2361} flies Druids straight to {area:702}, no flight path needed. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Wirke {spell:18960}. {npc:11802} ist in {area:2361}; {quest:5929} sitzt in den Wäldern im Nordwesten. Danach fliegt {npc:11800} in {area:2361} Druiden direkt nach {area:702}, keine Flugroute nötig. {npc:11802} steht oben in seinem Gebäude: Geh drinnen nach oben, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- ["Each of Dazalar's quests hands you a {item:15908}: use it on the beast he names, then bring the rod back to him in {area:186}. Webwood Lurkers creep around the village, Nightsaber Stalkers and Strigid Screechers roam the woods south of it."] = "Jede Quest von Dazalar gibt dir eine {item:15908}: Benutze sie an dem Wildtier, das er nennt, und bring den Stab dann zu ihm nach {area:186} zurück. Waldweberlauerer schleichen um das Dorf, Pirschende Nachtsäbler und Strigidkreischer streifen durch die Wälder südlich davon.",
	-- ["Each of {npc:3601}'s quests hands you a {item:15908}: use it on the beast he names, then bring the rod back to him in {area:186}. Webwood Lurkers creep around the village, Nightsaber Stalkers and Strigid Screechers roam the woods south of it."] = "Jede Quest von {npc:3601} gibt dir eine {item:15908}: Benutze sie an dem Wildtier, das er nennt, und bring den Stab dann zu ihm nach {area:186} zurück. Waldweberlauerer schleichen um das Dorf, Pirschende Nachtsäbler und Strigidkreischer streifen durch die Wälder südlich davon.",
	-- ["East along the road to {area:186}."] = "Nach Osten die Straße entlang nach {area:186}.",
	-- ["East to {area:260}"] = "Nach Osten nach {area:260}",
	-- ["Fel Cones lie under the trees all around {area:186} and {npc:2150}. Nightsabers and Webwood Lurkers keep roaming the road east. {object:126158} is in the house on the hill at the east end of the village."] = "Teufelszapfen liegen unter den Bäumen rund um {area:186} und {npc:2150}. Nachtsäbler und Waldweberlauerer streifen weiter entlang der Straße nach Osten. {object:126158} ist im Haus auf dem Hügel am Ostende des Dorfs.",
	-- ["Fly back to {area:702} from {npc:3841}, hand {item:16263} to {npc:10118} on the dock, then fly back to {area:442} for the boat."] = "Flieg von {npc:3841} zurück nach {area:702}, gib {item:16263} bei {npc:10118} am Steg ab und flieg dann zurück nach {area:442} zum Schiff.",
	-- ["Fly to {area:702} once more and take the portal up to {npc:4217}, then fly back to {area:442} for the boat."] = "Flieg noch einmal nach {area:702} und nimm das Portal hinauf zu {npc:4217}, dann flieg zurück nach {area:442} zum Boot.",
	-- ["Follow the road south-west out of {area:188} to {area:186}."] = "Folge der Straße nach Südwesten aus {area:188} hinaus nach {area:186}.",
	-- ["Follow the road west into {zone:1457} and use the {item:279378} at the inn on the {area:1659} and at the tunnel mouth below {area:3425} for the last two owls. {npc:4241} stands on the {area:1659} just inside the city. {npc:3516} is in the {area:1658} at the north end of the city, {quest:922} just south of it; {npc:4092}, {npc:7999}, {npc:7313} and {npc:8396} are in the Temple of the Moon at the south end."] = "Folge der Straße nach Westen nach {zone:1457} und benutze {item:279378} im Gasthaus auf {area:1659} und am Tunneleingang unterhalb von {area:3425} für die letzten beiden Eulen. {npc:4241} steht auf {area:1659} direkt hinter dem Stadteingang. {npc:3516} ist in {area:1658} am Nordende der Stadt, {quest:922} gleich südlich davon; {npc:4092}, {npc:7999}, {npc:7313} und {npc:8396} sind im Tempel des Mondes am Südende.",
	-- ["Follow the road west into {zone:1457}. {npc:4241} stands on the {area:1659} just inside the city. {npc:3516} is in the {area:1658} at the north end of the city, {quest:922} just south of it; {npc:4092} and {npc:7999} are in the Temple of the Moon at the south end. {npc:7316} is in the west of the city, on the way to the pink portal down to Rut'theran."] = "Folge der Straße nach Westen nach {zone:1457}. {npc:4241} steht auf der {area:1659} gleich hinter dem Stadteingang. {npc:3516} ist im {area:1658} am Nordende der Stadt, {quest:922} gleich südlich davon; {npc:4092} und {npc:7999} sind im Tempel des Mondes am Südende. {npc:7316} ist im Westen der Stadt, auf dem Weg zum rosa Portal hinab nach Rut'theran.",
	-- ["From the harbour walk into {object:2100}. {npc:5480} trains warriors there; {npc:6089} and {npc:6090} stand together by the {object:2152}. {npc:6090} fights you for his mug."] = "Geh vom Hafen in {object:2100}. {npc:5480} bildet dort Krieger aus; {npc:6089} und {npc:6090} stehen zusammen beim {object:2152}. {npc:6090} kämpft mit dir um seinen Krug.",
	-- ["From {area:17203}, head through the city gates into {zone:1429} and follow the road west to {zone:1436}."] = "Geh von {area:17203} durch die Stadttore nach {zone:1429} und folge der Straße nach Westen nach {zone:1436}.",
	-- ["From {area:17203}, ride through the city gates into {zone:1429} and follow the road west to {zone:1436}."] = "Reite vom {area:17203} durch die Stadttore in den {zone:1429} und folge der Straße nach Westen nach {zone:1436}.",
	-- ["Gnarlpine Mystics and Ferocitas camp north-east of {area:260}. Ferocitas drops the {item:8049}: open it for the jewel."] = "Mystiker der Knarzklauen und Ferocitas der Traumfresser lagern nordöstlich von {area:260}. Ferocitas lässt den {item:8049} fallen: Öffne ihn für das Juwel.",
	-- ["Gnarlpine Mystics and {npc:7234} camp north-east of {area:260}. {npc:7234} drops the {item:8049}: open it for the jewel."] = "Mystiker der Knarzklauen und {npc:7234} lagern nordöstlich von {area:260}. {npc:7234} lässt {item:8049} fallen: Öffne sie für das Juwel.",
	-- ["Go back down to {area:702} and fly to {area:442}. The {object:177525} stands in the hills just east of the village: use the {item:15208} there, defeat Lunaclaw and speak to the {npc:12144}."] = "Geh zurück hinab nach {area:702} und flieg nach {area:442}. Der {object:177525} steht in den Hügeln gleich östlich des Dorfs: Benutze dort den {item:15208}, besiege Mondklaue und sprich mit dem {npc:12144}.",
	-- ["Grells (level 2-3) carry {item:3297} in the woods west of the tree, by the totems. The {npc:1989} further north are level 3-4: the Grells by the totems are enough."] = "Grells (Stufe 2-3) tragen {item:3297} in den Wäldern westlich des Baums, bei den Totems. Die {npc:1989} weiter nördlich sind Stufe 3-4: Die Grells bei den Totems reichen.",
	-- ["Hearth to {area:186}"] = "Ruhestein nach {area:186}",
	-- ["Into {zone:1457}"] = "Hinein nach {zone:1457}",
	-- ["Learn the flight path from {npc:3841} where you land. {npc:4200}'s fish stall is just north of her, by the docks."] = "Lerne den Flugpunkt bei {npc:3841}, wo du landest. Der Fischstand von {npc:4200} ist direkt nördlich von ihr, bei den Docks.",
	-- ["Learn the {area:442} flight path on the hill south of the inn, then cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5929} sits in the woods to the north-west. Learn the {area:493} flight path in {area:2361} and fly to {area:702} (by way of {area:442})."] = "Hol dir die Flugroute von {area:442} auf dem Hügel südlich des Gasthauses, dann wirke {spell:18960}. {npc:11802} ist in {area:2361}; {quest:5929} sitzt im Wald im Nordwesten. Hol dir die Flugroute von {area:493} in {area:2361} und flieg nach {area:702} (über {area:442}).",
	-- ["Mangy Nightsabers and Thistle Boars roam north of {area:256}, on the way to the cave. {npc:8584} waits in the trees west of the cave mouth; {npc:1994} sits deep inside."] = "Räudige Nachtsäbler und Disteleber streifen nördlich von {area:256} umher, auf dem Weg zur Höhle. {npc:8584} wartet zwischen den Bäumen westlich des Höhleneingangs; {npc:1994} sitzt tief drinnen.",
	-- ["Nightsabers, Strigid Owls and Webwood Lurkers live along the road east. The moonwell is at the west edge of {area:260}."] = "Nachtsäbler, Strigideulen und Waldweberlauerer leben entlang der Straße nach Osten. Der Mondbrunnen liegt am Westrand von {area:260}.",
	-- ["Nightsabers, Strigid Owls and Webwood Lurkers roam all around {area:186} and along the road east. The moonwell is at the west edge of {area:260}."] = "Nachtsäbler, Strigideulen und Waldweberlauerer streifen rund um {area:186} und entlang der Straße nach Osten umher. Der Mondbrunnen liegt am Westrand von {area:260}.",
	-- ["Nightsabers, Strigid Owls and Webwood Lurkers roam all around {area:186} and along the road east; the lurkers also drop the recipe's spider legs. The moonwell is at the west edge of {area:260}."] = "Nachtsäbler, Strigid Owls und Netzwaldlauerer streifen rund um {area:186} und entlang der Straße nach Osten umher; die Lauerer lassen auch die Spinnenbeine für das Rezept fallen. Der Mondbrunnen liegt am Westrand von {area:260}.",
	-- ["North-east from Ursal's den, back to {area:186}."] = "Von Ursals Bau nach Nordosten, zurück nach {area:186}.",
	-- ["North-east from Ursal's den, back to {area:186}. {npc:6094} takes a {item:159} with the fronds and the vial: if you drank yours, buy another from {npc:6736} in this inn before you hand in."] = "Von Ursals Höhle nach Nordosten zurück nach {area:186}. {npc:6094} nimmt {item:159} samt den Wedeln und der Phiole: Falls du deins getrunken hast, kauf vor der Abgabe ein neues bei {npc:6736} in diesem Gasthaus.",
	-- ["South from the glade toward Ursal: Shayla walks the road west of {area:186}, from where the path down from the glade meets it south-west to the bend at about 38,54 and back."] = "Von der Lichtung nach Süden in Richtung Ursal: Shayla läuft die Straße westlich von {area:186} ab, von dort, wo der Pfad von der Lichtung herab auf sie trifft, nach Südwesten bis zur Biegung bei etwa 38,54 und zurück.",
	-- ["South of Zenn. {npc:2080} tends his saplings on the shore; Lasher Sproutlings and Timberlings wander around him, and the {quest:919} grow among them."] = "Südlich von Zenn. {npc:2080} pflegt seine Setzlinge am Ufer; Wildschlagsetzlinge und Bäumlinge wandern um ihn herum, und die {quest:919} wachsen zwischen ihnen.",
	-- ["South of the pools. The {object:6751} grows by the Hold."] = "Südlich der Teiche. Die {object:6751} wächst bei der Höhle der Knarzklauen.",
	-- ["South of the pools. The {object:6751} grows by the Hold; the furbolgs around it drop the rest of the fangs."] = "Südlich der Teiche. {object:6751} wächst beim Hold; die Furbolgs drumherum lassen den Rest der Reißzähne fallen.",
	-- ["South-east of Dolanaar, to {npc:2080}. Lasher Sproutlings wander around him on the shore."] = "Südöstlich von Dolanaar, zu {npc:2080}. Wildschlagsetzlinge wandern am Ufer um ihn herum.",
	-- ["South-west from {area:259}, past the {area:478}: Ursal prowls the far south of the island.\nCareful: Gnarlpine of roughly level 9-11 crowd the camp and sit close together, so it is easy to pull several at once. Take them on singly before you engage Ursal."] = "Von {area:259} nach Südwesten, an {area:478} vorbei: Ursal streift ganz im Süden der Insel umher.\nVorsicht: Knarzklauen etwa der Stufen 9-11 drängen sich im Lager und stehen dicht beieinander, daher ist es leicht, mehrere auf einmal zu pullen. Nimm sie einzeln vor, bevor du dich Ursal stellst.",
	-- ["Speak with {npc:6286}, south of the inn"] = "Sprich mit {npc:6286}, südlich des Gasthauses",
	-- ["Take the boat to {zone:1453} from {area:442}'s docks."] = "Nimm das Schiff nach {zone:1453} von den Docks von {area:442}.",
	-- ["Take the portal down to {area:702}. {npc:10118} stands on the dock, {npc:3838} by the hippogryphs."] = "Nimm das Portal hinab nach {area:702}. {npc:10118} steht am Steg, {npc:3838} bei den Hippogryphen.",
	-- ["Take the portal up from {area:702} to {npc:4217} in the {area:1658}."] = "Nimm das Portal von {area:702} hinauf zu {npc:4217} im {area:1658}.",
	-- ["Take the road north-west from {area:186} again; she still lies beside it, on the way to {zone:1457}."] = "Nimm wieder die Straße von {area:186} nach Nordwesten; sie liegt noch daneben, auf dem Weg nach {zone:1457}.",
	-- ["Take the road north-west from {area:186} towards the {area:264}; she lies hurt beside it."] = "Nimm die Straße von {area:186} nach Nordwesten in Richtung {area:264}; sie liegt verletzt daneben.",
	-- ["Talk to {npc:6286}"] = "Sprich mit {npc:6286}",
	-- ["Tame Beast"] = "Wildtier zähmen",
	-- ["Tame {npc:1996}"] = "Zähme {npc:1996}",
	-- ["Tame {npc:1998}"] = "Zähme {npc:1998}",
	-- ["Tame {npc:2043}"] = "Zähme {npc:2043}",
	-- ["The Bloodfeather harpies nest on the slopes west and north of the glade."] = "Die Harpyien der Blutfedern nisten an den Hängen westlich und nördlich der Lichtung.",
	-- ["The barrow is south of the road. {npc:275744} is held inside, {npc:7317} sleeps in its depths, and the four relic chests sit in the lower rooms."] = "Der Grabhügel liegt südlich der Straße. {npc:275744} wird darin festgehalten, {npc:7317} schläft in seinen Tiefen, und die vier Reliquientruhen stehen in den unteren Räumen.",
	-- ["The moonwell and {npc:8584}"] = "Der Mondbrunnen und {npc:8584}",
	-- ["The moonwell sits north of {area:256}; {npc:8584} is a little further north-west. {quest:3522} lasts five minutes: fill the phial and go straight on to him."] = "Der Mondbrunnen liegt nördlich von {area:256}; {npc:8584} ist etwas weiter nordwestlich. {quest:3522} dauert fünf Minuten: Füll die Phiole und geh direkt weiter zu ihm.",
	-- ["The named harpies"] = "Die benannten Harpyien",
	-- ["The road west to the {area:264} runs through {area:186}: hand {npc:3567} the jewel on the way."] = "Die Straße nach Westen zu {area:264} führt durch {area:186}: Gib {npc:3567} auf dem Weg den Edelstein.",
	-- ["The {area:264}"] = "{area:264}",
	-- ["The {object:6752} grows at the glade's north end, on the way: then north along the island's northern edge by {area:266}, {npc:7319}, a level 12 spider, lurks."] = "{object:6752} wächst am Nordende der Lichtung, auf dem Weg: Dann nach Norden, am Nordrand der Insel bei {area:266}, lauert {npc:7319}, eine Spinne der Stufe 12.",
	-- ["The {object:6752} grows at the glade's north end, on the way: then north of {npc:272046}, along the island's northern edge by {area:266}, {npc:7319}, a level 12 spider, lurks."] = "{object:6752} wächst am Nordende der Lichtung, auf dem Weg: Dann nördlich von {npc:272046}, am Nordrand der Insel bei {area:266}, lauert {npc:7319}, eine Spinne der Stufe 12.",
	-- ["Walk south along the west side of the island. Ursal prowls the far south, below the {area:478}."] = "Geh an der Westseite der Insel entlang nach Süden. Ursal der Raufer streift durch den äußersten Süden, unterhalb der {area:478}.",
	-- ["Walk south along the west side of the island. Ursal prowls the far south, below the {area:478}.\nCareful: Gnarlpine of roughly level 9-12 crowd the camp and sit close together, so it is easy to pull several at once. Take them on singly before you engage Ursal."] = "Geh an der Westseite der Insel entlang nach Süden. Ursal streift ganz im Süden unterhalb von {area:478} umher.\nVorsicht: Gnarlpine etwa der Stufen 9-12 drängen sich im Lager und stehen dicht beieinander, daher ist es leicht, mehrere auf einmal zu pullen. Nimm sie einzeln vor, bevor du dich Ursal stellst.",
	-- ["Webwood Spiders"] = "Waldweberspinnen",
	-- ["West along the road from {area:186}, before the turn north to the glade: Shayla walks the road from the arrow south-west to the bend at about 38,54 and back."] = "Von {area:186} nach Westen die Straße entlang, vor der Abzweigung nach Norden zur Lichtung: Shayla läuft die Straße vom Pfeil nach Südwesten bis zur Biegung bei etwa 38,54 und zurück ab.",
	-- ["West from the webwoods to the {area:265}, then north along it to the glade: the timberlings along its banks drop the Mossy Tumors."] = "Von den Waldwebern nach Westen zum {area:265}, dann an ihm entlang nach Norden zur Lichtung: Die Bäumlinge an seinen Ufern lassen die Moosigen Tumore fallen.",
	-- ["With a profession learned, {npc:265811} also offers its Camping 101, which its trainer takes: alchemy and herbalism beside {npc:6286}, {skill:129} with {npc:6094} in the inn, skinning and leatherworking at the Maneweavers' camp on the road west."] = "Hast du einen Beruf erlernt, bietet {npc:265811} auch dessen Camping 101 an, das sein Lehrer annimmt: Alchemie und Kräuterkunde neben {npc:6286}, {skill:129} bei {npc:6094} im Gasthaus, Kürschnerei und Lederverarbeitung im Lager der Mähnenweber an der Straße nach Westen.",
	-- ["Young Nightsabers and Young Thistle Boars (level 1-2) roam around {area:256}: start with them. The Gnarlpine Totems stand in the woods west of the tree, where the Grells (2-3) roam: take them once the beasts are done."] = "Junge Nachtsäbler und Junge Disteleber (Stufe 1-2) streifen um {area:256} herum: Fang mit ihnen an. Die Totems der Knarzklauen stehen in den Wäldern westlich des Baums, wo die Grells (2-3) umherstreifen: Hol sie dir, sobald die Wildtiere erledigt sind.",
	-- ["Young Nightsabers and Young Thistle Boars roam around {area:256}. Grells carry {item:3297} in the woods west of the tree, where the Gnarlpine Totems stand."] = "Junge Nachtsäbler und Junge Disteleber streifen um {area:256} herum. Grells tragen {item:3297} in den Wäldern westlich des Baums, wo die Totems der Knarzklauen stehen.",
	-- ["{area:186} quests"] = "Quests in {area:186}",
	-- ["{npc:11401}, in the Temple of the Moon: {spell:10797}"] = "{npc:11401}, im Tempel des Mondes: {spell:10797}",
	-- ["{npc:12429} kneels wounded on the rocks at the north edge of {area:259}, on the walk back to {area:186}, with no quest mark over her. Cast Lesser Heal (Rank 2) on her, then Power Word: Fortitude: Rank 1 of Lesser Heal does not count. She runs off once both land and is back in about 5 minutes."] = "{npc:12429} kniet verwundet auf den Felsen am Nordrand von {area:259}, auf dem Rückweg nach {area:186}, ohne Questzeichen über ihr. Wirke Geringes Heilen (Rang 2) auf sie, dann Machtwort: Seelenstärke: Rang 1 von Geringes Heilen zählt nicht. Sie rennt davon, sobald beide wirken, und ist nach etwa 5 Minuten zurück.",
	-- ["{npc:1996}: tame it with the {item:15908}"] = "{npc:1996}: Zähme ihn mit der {item:15908}",
	-- ["{npc:1998}: tame it with the {item:15908}"] = "{npc:1998}: Zähme ihn mit der {item:15908}",
	-- ["{npc:2043}: tame it with the {item:15908}"] = "{npc:2043}: Zähme ihn mit der {item:15908}",
	-- ["{npc:2150} sits by the road just east of {area:186}, on the way to {area:260}."] = "{npc:2150} sitzt an der Straße gleich östlich von {area:186}, auf dem Weg nach {area:260}.",
	-- ["{npc:2150}, on the way back"] = "{npc:2150}, auf dem Rückweg",
	-- ["{npc:265811}, alchemists: for {npc:3603}"] = "{npc:265811}, Alchemisten: für {npc:3603}",
	-- ["{npc:265811}, herbalists: for {npc:3604}"] = "{npc:265811}, Kräuterkundige: für {npc:3604}",
	-- ["{npc:265811}, leatherworkers: for {npc:3605}"] = "{npc:265811}, Lederverarbeiter: für {npc:3605}",
	-- ["{npc:265811}, skinners: for {npc:6287}"] = "{npc:265811}, Kürschner: für {npc:6287}",
	-- ["{npc:265811}, {skill:129}: for {npc:6094}"] = "{npc:265811}, {skill:129}: für {npc:6094}",
	-- ["{npc:272034} and {npc:272044} (level 10) fly just west of the moonwell. {npc:272046} (12) waits further north for the walk back from {npc:7319}."] = "{npc:272034} und {npc:272044} (Stufe 10) fliegen gleich westlich des Mondbrunnens. {npc:272046} (12) heben wir uns weiter nördlich für den Rückweg von {npc:7319} auf.",
	-- ["{npc:272034} and {npc:272044} fly just west of the moonwell, {npc:272046} further north."] = "{npc:272034} und {npc:272044} fliegen gleich westlich des Mondbrunnens, {npc:272046} weiter nördlich.",
	-- ["{npc:3567}, back in {area:186}"] = "{npc:3567}, zurück in {area:186}",
	-- ["{npc:3593}, the warrior trainer"] = "{npc:3593}, die Kriegerlehrerin",
	-- ["{npc:3595}'s quest, {quest:97979}, asks for your two night elf racial spells: open your spellbook (P), cast {spell:1259799} and Shadowmeld once each, then hand it back to her."] = "Die Quest von {npc:3595}, {quest:97979}, verlangt deine zwei Volkszauber der Nachtelfen: Öffne dein Zauberbuch (P), wirke {spell:1259799} und Schattenhaftigkeit je einmal und gib sie dann bei ihr ab.",
	-- ["{npc:3595}, inside the tree"] = "{npc:3595}, im Baum",
	-- ["{npc:3595}, the priest trainer, inside the tree"] = "{npc:3595}, die Priesterlehrerin, im Baum",
	-- ["{npc:3595}, the priest trainer, on the ramp on the way down: {npc:3600} in {area:186} takes it"] = "{npc:3595}, die Priesterlehrerin, auf der Rampe auf dem Weg nach unten: {npc:3600} in {area:186} nimmt sie an",
	-- ["{npc:3595}: in at the tree's front entrance and up the ramp"] = "{npc:3595}: durch den Vordereingang des Baums hinein und die Rampe hinauf",
	-- ["{npc:3603}, beside {npc:6286}: Camping 101, alchemists"] = "{npc:3603}, neben {npc:6286}: Camping 101, Alchemisten",
	-- ["{npc:3604}, beside {npc:6286}: Camping 101, herbalists"] = "{npc:3604}, neben {npc:6286}: Camping 101, Kräuterkundige",
	-- ["{npc:3605}, beside him: Camping 101, leatherworkers"] = "{npc:3605}, neben ihm: Camping 101, Lederverarbeiter",
	-- ["{npc:4146}, in the {area:1658}: Beast Training"] = "{npc:4146}, in {area:1658}: Wildtierausbildung",
	-- ["{npc:4200}'s fish stall is by the docks. Then take the boat to {zone:1453}."] = "Der Fischstand von {npc:4200} ist bei den Docks. Nimm dann das Boot nach {zone:1453}.",
	-- ["{npc:4217}: Bear Form"] = "{npc:4217}: Bärengestalt",
	-- ["{npc:6094} takes a {item:159} with the fronds and the vial: if you drank yours, buy another from {npc:6736} in this inn before you hand in."] = "{npc:6094} nimmt {item:159} samt den Wedeln und der Phiole: Falls du deins getrunken hast, kauf vor der Abgabe ein neues bei {npc:6736} in diesem Gasthaus.",
	-- ["{npc:6094}, in the inn: Camping 101, {skill:129}"] = "{npc:6094}, im Gasthaus: Camping 101, {skill:129}",
	-- ["{npc:6287}, camped beside the road before Shayla: Camping 101, skinners"] = "{npc:6287}, lagert an der Straße vor Shayla: Camping 101, Kürschner",
	-- ["{npc:7318}, in the den"] = "{npc:7318}, im Bau",
	-- ["{object:7510}, beside him"] = "{object:7510}, neben ihm",
	-- ["{quest:488} and the Starbreeze moonwell"] = "{quest:488} und der Mondbrunnen von Starbreeze",
	-- ["{quest:97979}: cast Elune's Light and Shadowmeld, then hand it back to {npc:3595}"] = "{quest:97979}: Wirke Elunes Licht (Elune's Light) und Schattenhaftigkeit, gib die Quest dann wieder bei {npc:3595} ab",
	-- ["{quest:97979}: cast {spell:1259799} and Shadowmeld, then hand it back to {npc:3595}"] = "{quest:97979}: Wirke {spell:1259799} und Schattenmimik, dann gib sie bei {npc:3595} ab",
	-- ["{quest:97979}: cast {spell:1259799} and {spell:20580}, then hand it back to {npc:3595}"] = "{quest:97979}: Wirke {spell:1259799} und {spell:20580}, dann gib sie bei {npc:3595} ab",
}
