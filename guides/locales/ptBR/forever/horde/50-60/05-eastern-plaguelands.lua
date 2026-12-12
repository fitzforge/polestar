-- Portuguese (Brazil) (ptBR): the guide forever/horde/50-60/05-eastern-plaguelands (forever/horde/50-60/05-eastern-plaguelands.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1423} Eastern Plaguelands · {zone:1448} Felwood
	["Western & {zone:1423} & {zone:1448}"] = "Terras Pestilentas Ocidentais, {zone:1423} & {zone:1448}",
	-- {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood · {zone:1452} Winterspring
	-- was: ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152} e as duas Terras Pestilentas, depois {zone:1448} e {zone:1452}."
	["{area:152} and both Plaguelands, then {area:1237}, {zone:1448} and {zone:1452}."] = "",

	-- Step 1: The Bulwark
	-- {area:199} Felstone Field · {area:152} The Bulwark · {npc:11055} Shadow Priestess Vandis
	["Back west along the road from {area:199} to the {area:152}: {npc:11055} takes the cauldron's report."] = "",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: his termites are in {area:2627}, later in this guide"] = "",

	-- Step 2: Dalson's Tears
	-- {area:199} Felstone Field · {npc:11077} Cauldron Lord Malvinious · {area:200} Dalson's Tears
	["East along the road past {area:199}, {npc:11077} carries the key to the cauldron at {area:200}."] = "",

	-- Step 4: Dalson's Tears farmhouse
	-- {area:200} Dalson's Tears
	["{area:200} farmhouse"] = "Casa da fazenda de {area:200}",
	-- {area:200} Dalson's Tears · {npc:10816} Wandering Skeleton · {npc:10836} Farmer Dalson
	["While at {area:200}, the diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A {npc:10816} (55) carries the outhouse key; {npc:10836} (56) comes out when you open the outhouse and carries the cabinet key."] = "",

	-- Step 6: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152}."] = "Volte para oeste até a {area:152}.",

	-- Step 7: Mulgris Deepriver
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Você perdeu isto na visita anterior da rota a esta região: vem primeiro agora. É rápido e abre as missões seguintes.",
	["Inside"] = "Lá dentro",

	-- Step 10: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} The Writhing Haunt · {npc:10739} Mulgris Deepriver · {npc:11076} Cauldron Lord Razarch
	["Ride east past {area:200} to the {area:202} farmhouse: {npc:10739} waits inside, and his bears roam the hills north and east of it. Leave {npc:11076} (56) until after Andorhal."] = "",

	-- Step 11: Diseased Grizzlies
	["Diseased Grizzlies"] = "Ursos-cinzentos Doentes",
	["Careful: the grizzlies are 55-56: pull them one at a time."] = "",

	-- Step 12: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {zone:1456} Thunder Bluff
	["{npc:10739}: {quest:4987}, for {npc:5770} in {zone:1456} later in this guide"] = "",

	-- Step 13: Sorrow Hill
	-- {area:202} The Writhing Haunt · {area:197} Sorrow Hill · {npc:10927} Marlene Redpath · {npc:10926} Pamela Redpath · {area:2262} Darrowshire
	["Ride south from the {area:202} to {area:197}: {npc:10927} stands upstairs in the house by the road and sends you across the bridge to {npc:10926} in {area:2262}."] = "",
	-- {npc:10927} Marlene Redpath
	["{npc:10927}, upstairs"] = "{npc:10927}, no andar de cima",

	-- Step 14: Pamela Redpath
	-- {zone:1423} Eastern Plaguelands · {area:2262} Darrowshire · {npc:10926} Pamela Redpath
	["Cross the Thondroril bridge east into the {zone:1423} and follow the southern edge to {area:2262}: {npc:10926}'s ghost stands in the ruins."] = "",

	-- Step 15: Pamela's Doll
	-- {npc:10926} Pamela Redpath
	["The doll's head and its two sides are in the houses around {npc:10926}."] = "",

	-- Step 16: Pamela Redpath
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["a message for {npc:11063} at {area:2268}"] = "uma mensagem para {npc:11063} na {area:2268}",

	-- Step 17: Sorrow Hill
	-- {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {npc:10936} Joseph Redpath
	["Ride back west across the bridge to {npc:10927} at {area:197}; {npc:10936}'s monument is in the graveyard behind her house."] = "",

	-- Step 18: Andorhal watchtowers and silos
	["Andorhal watchtowers and silos"] = "Torres de vigia e silos de Andorhal",
	-- {npc:10667} Chromie · {quest:4971} A Matter of Time · {quest:5154} The Annals of Darrowshire · {item:12815} Beacon Torch · {npc:10996} Fallen Hero
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord
	["Ride north-west into Andorhal: {npc:10667} waits upstairs in the ruined inn on the west side of town. Turn in Joseph's monument and take both {quest:4971} and {quest:5154}, then mark the four towers with the {item:12815} and summon Temporal Parasites (55-57) by the northern silos.\nCareful: a {npc:10996} (58-59 elite) can stand north of the town hall; keep to the south-west doorway for the Annals. Skeletal Warlords (56-57 elites) stand by the first and second towers: mark from the far side once they turn away."] = "",
	-- {npc:10667} Chromie
	["{npc:10667}, upstairs"] = "{npc:10667}, no andar de cima",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "Marque a {npc:10903} com a {item:12815}",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "Marque a {npc:10904} com a {item:12815}",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "Marque a {npc:10905} com a {item:12815}",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "Marque a {npc:10902} com a {item:12815}",

	-- Step 19: The Annals of Darrowshire
	-- {npc:10996} Fallen Hero
	-- plural, as words: Musty Tomes = {object:176150} Musty Tome
	["Enter Andorhal's town hall from the south-west side, clear of the {npc:10996} north of the hall, and open Musty Tomes until you find the Annals."] = "",

	-- Step 20: Chromie
	["Upstairs"] = "No andar de cima",

	-- Step 21: Counting Out Time
	-- {npc:10667} Chromie · {npc:1805} Flesh Golem
	["The lockboxes sit in Andorhal's ruined houses around {npc:10667}'s inn. Careful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth. A {npc:1805}, a level 56-57 elite, stands among the houses just east of the inn: take the boxes on the west side first and keep clear of it."] = "",

	-- Step 23: Target: Writhing Haunt
	-- {area:202} The Writhing Haunt · {npc:11076} Cauldron Lord Razarch
	["Ride just east from Andorhal to the {area:202} cauldron: {npc:11076} (56) guards it."] = "",
	-- {npc:11055} Shadow Priestess Vandis · {area:152} The Bulwark
	["from the cauldron, for {npc:11055} at the {area:152}"] = "do caldeirão, para {npc:11055} em {area:152}",

	-- Step 24: The Bulwark
	-- {area:152} The Bulwark · {zone:1423} Eastern Plaguelands · {area:201} Gahrron's Withering
	["Ride west to the {area:152} to turn in the towers and cauldron before heading east into the {zone:1423}. {area:201} (level 58 Cauldron Lord) is optional if you are under 57."] = "",
	-- {area:201} Gahrron's Withering
	["{area:201} (optional if under 57)"] = "",

	-- Step 25: Apothecary Dithers
	-- {quest:838} Scholomance · {area:152} The Bulwark
	["Derrington's {quest:838} is offered from level 55: still under 55 here, the next {area:152} stop offers it again."] = "",

	-- Step 26: Skeletal Fragments
	-- {area:152} The Bulwark
	["The skeletons on the fields east of the {area:152} drop the fragments: take them on the ride east."] = "",

	-- Step 27: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "Rumo a {zone:1423}",

	-- Step 28: Tirion Fordring
	-- {zone:1423} Eastern Plaguelands · {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride east along the road into the {zone:1423}. {npc:1855} lives in a small house by the {area:2619}, just north of the road at the border; his three hunts are on this guide's ground."] = "Siga a cavalo para leste pela estrada até as {zone:1423}. {npc:1855} mora numa casinha junto ao {area:2619}, logo ao norte da estrada na fronteira; suas três caçadas ficam na área deste guia.",

	-- Step 30: Light's Hope Chapel
	-- {zone:1423} Eastern Plaguelands · {object:92525} Argent Dawn (no name in this language: may be words)
	["Follow the road east across the {zone:1423} to the {object:92525}'s chapel in the far east."] = "",
	-- {quest:5211} Defenders of Darrowshire · {area:2264} Corin's Crossing · {npc:11063} Carlin Redpath · {area:190} Hearthglen
	["{quest:5211}'s spirits come with {area:2264} later in this guide; {npc:11063}'s Heroes of Darrowshire needs a group in {area:190}, leave it."] = "",

	-- Step 31: Caretaker Alen
	-- {npc:11038} Caretaker Alen · {quest:5281} The Restless Souls
	["{npc:11038} offers {quest:5281} from level 55."] = "",
	-- {npc:11038} Caretaker Alen · {npc:11140} Egan · {area:2627} Terrordale
	["{npc:11038}: for {npc:11140} in {area:2627} later in this guide"] = "",

	-- Step 32: Zaeldarr the Outcast
	-- {area:2262} Darrowshire
	["Ride south-west past {area:2262}: Zaeldarr lurks in the crypt just west of town."] = "",
	["Below ground"] = "Debaixo da terra",

	-- Step 33: Eastern Plaguelands: kill these as you meet them
	-- {zone:1423} Eastern Plaguelands
	["{zone:1423}: kill these as you meet them"] = "{zone:1423}: vá matando estes pelo caminho",
	-- {item:12957} Shattered Sword of Marduk · {area:2264} Corin's Crossing
	-- plural, as words: Plaguehounds = {npc:8597} Plaguehound · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. The {item:12957} lies at the bottom of the gorge west of {area:2264}. Careful: the biggest Plaguehounds are 56, pull them one at a time."] = "",
	-- {area:2264} Corin's Crossing
	["At the bottom of the gorge west of {area:2264}"] = "",

	-- Step 34: Pestilent Scar
	-- {area:2622} Pestilent Scar · {npc:10411} Eye of Naxxramas
	-- plural, as words: Blighted Horrors = {npc:8521} Blighted Horror · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	-- was: ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "Cuidado: {npc:10411} fica invisível fora de combate e chama Gárgulas Asa-de-pedra assim que a luta começa. Só existem 3, e eles reaparecem a cada 15 min."
	["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "",
	["Underwater"] = "Debaixo d'água",
	["Scourgestones drop only while you wear it"] = "",

	-- Step 35: Nathanos Blightcaller
	-- {npc:15193} The Banshee Queen · {area:2260} Marris Stead · {area:2261} Undercroft
	["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His Ranger hunt (Rangers 59-60, in the north) is above you on this trip: leave it."] = "",

	-- Step 36: Corin's Crossing
	-- {item:15447} Living Rot
	-- plural, as words: Unseen Servants = {npc:8538} Unseen Servant
	["{item:15447} spoils within ten minutes. Unseen Servants call for help within 25 yd at 40% health and turn invisible out of combat, so a call inside the town can pull many mobs."] = "",
	-- {npc:8530} Cannibal Ghoul · {npc:8531} Gibbering Ghoul · {npc:8532} Diseased Flayer
	["each spirit rises where a {npc:8530}, {npc:8531} or {npc:8532} dies: talk to it before it fades"] = "",
	-- plural, as words: Darrowshire Spirits = {npc:11064} Darrowshire Spirit
	["Free Darrowshire Spirits: talk to them"] = "Liberte os Espíritos de Darrowshire: fale com eles",
	-- {npc:8530} Cannibal Ghoul · {npc:11064} Darrowshire Spirit
	["{npc:8530}: a {npc:11064} rises where one dies"] = "{npc:8530}: um {npc:11064} se ergue onde um morre",
	-- {npc:8531} Gibbering Ghoul
	["{npc:8531}: leaves a spirit too"] = "{npc:8531}: também deixa um espírito",
	-- {npc:8532} Diseased Flayer
	["{npc:8532}: leaves a spirit too"] = "{npc:8532}: também deixa um espírito",

	-- Step 37: Carlin Redpath
	-- {area:2268} Light's Hope Chapel
	["Ride east along the road to {area:2268}."] = "",

	-- Step 38: Nathanos Blightcaller
	-- {area:2260} Marris Stead · {quest:6022} To Kill With Purpose · {area:2627} Terrordale
	["Ride back west along the road to the {area:2260} to turn in {quest:6022} before heading north to {area:2627}."] = "",

	-- Step 39: Eastern Plaguelands: kill these as you meet them
	-- {area:2260} Marris Stead · {area:2627} Terrordale
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehound Runts and Plaguebats roam the hills north of the {area:2260}, Carrion Grubs crawl among them; work north toward {area:2627}."] = "Cães Pestilentos Miúdos e Quirópragos vagam pelas colinas ao norte de {area:2260}, e Vermes Carniceiros rastejam entre eles; avance para o norte rumo a {area:2627}.",

	-- Step 40: Egan
	-- {npc:11140} Egan · {area:2627} Terrordale · {npc:16184} Nerubian Overseer · {area:2626} Terrorweb Tunnel
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit · Crypt Horrors = {npc:8557} Crypt Horror · Crypt Walkers = {npc:8556} Crypt Walker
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
	["Ride west from {area:2627} into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "",
	-- {npc:11615} Mickey Levine · {area:152} The Bulwark
	["Her Scarlets wait until {npc:11615} has given you the termite barrel at the {area:152}: the barrel goes down in the same lumber mill."] = "",

	-- Step 44: The Bulwark
	-- {area:152} The Bulwark
	["On west to the {area:152}."] = "",

	-- Step 48: High Executor Derrington
	-- {area:152} The Bulwark · {quest:838} Scholomance · {quest:964} Skeletal Fragments · {area:201} Gahrron's Withering
	["Under 55 on the first {area:152} stop? Derrington's {quest:838} is offered now: Dithers' {quest:964} come from the skeletons on the ride back west from {area:201}."] = "",

	-- Step 50: Scarlet Crusade
	["Scarlet Crusade"] = "Cruzada Escarlate",
	-- {area:192} Northridge Lumber Camp · {npc:11615} Mickey Levine · {object:177491} Termite Barrel · {quest:5902} A Plague Upon Thee · {npc:10996} Fallen Hero · {zone:1422} Western Plaguelands
	["Back north-east at the {area:192}, knights and magi work the camp, and the medics and hunters camp south of it. {npc:11615}'s barrel of termites goes on the crate in the middle of the lumber mill, and the {object:177491} that appears finishes {quest:5902} and gives the next part for {npc:11615}. Careful: a {npc:10996}, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the {zone:1422}."] = "",

	-- Step 52: Radley and Durgen
	["Radley and Durgen"] = "Eiras e Durgen",
	-- {npc:11613} Huntsman Radley · {npc:11611} Cavalier Durgen · {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11613} stands east of the lumber camp; {npc:11611} guards the road north-east of {npc:11610}, toward {area:190}.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613} fica a leste do acampamento madeireiro; {npc:11611} guarda a estrada a nordeste de {npc:11610}, rumo a {area:190}.\nCuidado: há guardas na base da torre e mais um patrulhando em volta dela. Limpe-os antes de encarar o Durgen, para eles não entrarem na briga.",

	-- Step 53: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11610}'s last errand looks over {area:190}, among Scarlets of 58-60: leave it."] = "",

	-- Step 54: Plaguewood: kill these as you meet them
	-- {area:2277} Plaguewood
	["{area:2277}: kill these as you meet them"] = "{area:2277}: vá matando estes pelo caminho",
	-- {area:2277} Plaguewood · {area:2272} Northdale · {area:2271} Eastwall Tower · {area:2273} Zul'Mashar
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound · Noxious Plaguebats = {npc:8601} Noxious Plaguebat · Monstrous Plaguebats = {npc:8602} Monstrous Plaguebat
	["Ride back east across the river into {area:2277} now that you are 56+. Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "",

	-- Step 55: Nathanos Blightcaller
	-- {area:2260} Marris Stead
	["Ride south-west back to the {area:2260}."] = "",

	-- Step 56: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride north-west to {npc:1855}'s hut by the {area:2619} and hear him out."] = "",

	-- Step 57: Undercroft
	-- {npc:11886} Mercutio Filthgorger · {area:2261} Undercroft · {area:2260} Marris Stead
	["{npc:11886} lurks in the {area:2261}, the crypt just south of the {area:2260}.\nCareful: about four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "",

	-- Step 58: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Back north-west to {npc:1855}'s hut."] = "",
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
	["{npc:12384}, inside"] = "{npc:12384}, lá dentro",

	-- Step 63: Target: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {area:2298} Caer Darrow · {npc:11078} Cauldron Lord Soulwrath · {area:152} The Bulwark
	["Optional if under 57: {area:201} is the farm under the eastern hills to the north of {area:2298}, and {npc:11078} (58) carries the key to its cauldron. Clear the ghouls around the cauldron before pulling him, or skip it and continue to the {area:152}."] = "",

	-- Step 64: Skeletal Fragments
	-- {area:200} Dalson's Tears · {area:199} Felstone Field
	["On the ride back west, the skeletons on the fields around {area:200} and {area:199} (50-53) drop the fragments."] = "",

	-- Step 66: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152} one last time."] = "A oeste, até {area:152}, uma última vez.",

	-- Step 68: Class trainer
	["Class trainer"] = "Instrutor de classe",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Train before the flight."] = "",

	-- Step 69: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Voe para {area:1638}",
	-- {area:1638} Thunder Bluff · {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {quest:1000} The New Frontier
	["Fly briefly to {area:1638} to hand {npc:10739}'s {quest:4987} to {npc:5770} on {area:1639} (and take {quest:1000} if still open)."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Mestre de voo de {zone:1454}",

	-- Step 70: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff · {quest:1000} The New Frontier · {area:1237} Valormok
	["Only if {area:1638}'s {quest:1000} is still open for you: fly there before {area:1237}."] = "",

	-- Step 71: Fly to Valormok
	-- {area:1237} Valormok
	["Fly to {area:1237}"] = "Voe para {area:1237}",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Then fly to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",

	-- Step 72: Fly to Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop. Then the flight master."] = "",

	-- Step 73: Thunder Bluff
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} (Druids) trains on {area:1639}, {npc:246344} (Paladins) in the city too."] = "{npc:3033} (Druidas) treina em {area:1639}, {npc:246344} (Paladinos) também na cidade.",
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} on {area:1639}; {npc:246344}"] = "{npc:3033} no {area:1639}; {npc:246344}",

	-- Step 74: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {npc:5769} Arch Druid Hamuul Runetotem
	["{npc:5770} stands on {area:1639}, beside {npc:5769}."] = "{npc:5770} fica em {area:1639}, ao lado de {npc:5769}.",

	-- Step 75: Bluff Runner Windstrider
	-- {npc:10881} Bluff Runner Windstrider · {area:1641} Hunter Rise
	["{npc:10881} stands on {area:1641}."] = "",

	-- Step 76: Arch Druid Hamuul Runetotem
	-- {area:1639} Elder Rise
	["Hamuul is on {area:1639}."] = "",
	-- {quest:1123} Rabine Saturna · {zone:1450} Moonglade
	["{quest:1123} is in {zone:1450}, later in this guide."] = "",

	-- Step 77: Fly to Valormok
	-- {zone:1456} Thunder Bluff · {area:1237} Valormok · {zone:1448} Felwood
	["Fly from {zone:1456} to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Mestre de voo de {zone:1456}",

	-- Step 78: Jediga: Andron's Payment
	-- {npc:8587} Jediga
	["{npc:8587}: Andron's Payment"] = "",
	-- {npc:8587} Jediga · {area:1237} Valormok · {zone:1448} Felwood
	["Hand Andron's payment back to {npc:8587} in {area:1237}, then ride west straight into {zone:1448}."] = "",

	-- Step 79: A Final Blow
	-- {zone:1447} Azshara · {zone:1448} Felwood · {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {item:11511} Cenarion Beacon · {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["Ride west out of {zone:1447} into {zone:1448} and north to {area:1763}'s {area:1770}. {npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The {area:1770} cultists also drop the {item:13140} for {npc:11018}'s rescue on the way out. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "",
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["Corrupted Soul Shards from the cultists, for {npc:9529}' Salve via Hunting"] = "",

	-- Step 80: A Strange Red Key
	-- {item:13140} Blood Red Key · {area:1770} Shadow Hold · {npc:11018} Arko'narin
	["Use the {item:13140} from {area:1770}'s cultists to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "",

	-- Step 81: Captured Arko'narin
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, below ground"] = "{npc:11016}, no subterrâneo",
	-- {npc:11016} Captured Arko'narin · {area:1770} Shadow Hold
	["{npc:11016}: lead her out of {area:1770}"] = "",

	-- Step 82: Rescue From Jaedenar
	-- {npc:11018} Arko'narin · {npc:11019} Jessir Moonbow · {area:2479} Emerald Sanctuary
	["Escort {npc:11018}: she first goes to where Lightforge and her gear are held, then out through the cave. Keep her alive: she fights beside you, and the cultists you didn't clear on the way in come at you both. {npc:11019} takes her report at the {area:2479}, next."] = "",
	-- {area:1770} Shadow Hold
	["out of {area:1770}, at its mouth"] = "",

	-- Step 83: Maybess Riverbreeze
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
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
	["Fly to {area:2255}"] = "Voe para {area:2255}",
	-- {area:1997} Bloodvenom Post · {area:2255} Everlook · {npc:10468} Felnok Steelspring · {npc:11751} Rilan Howard · {quest:4842} Strange Sources
	["Ride north to {area:1997} and fly east to {area:2255} for {npc:10468}, {npc:11751}, Umi's horns and {quest:4842}."] = "",
	-- {area:1997} Bloodvenom Post
	["{area:1997} flight master"] = "",

	-- Step 89: Felnok Steelspring
	-- {area:2255} Everlook · {quest:4808} Felnok Steelspring · {quest:4809} Chillwind Horns · {area:2251} Lake Kel'Theril
	["In {area:2255}, {quest:4808} takes Tinkee's letter and sends you for {quest:4809} beside {area:2251}."] = "",

	-- Step 90: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["Ride west to {npc:9298} at {area:2246} to pick up {quest:4842} ({area:2256}) on the way to the chimaeras."] = "",
	-- {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["{quest:4842}: {area:2256} to the south"] = "",

	-- Step 91: Chillwind chimaeras
	["Chillwind chimaeras"] = "Quimeras Ventogelante",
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
	["Pristine Yeti Horns"] = "Chifres Impolutos de Yeti",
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
	-- ["A torn scroll lies at the entrance of the {area:2261}, the crypt south of the {area:2260}."] = "Um pergaminho rasgado está na entrada da {area:2261}, a cripta ao sul da {area:2260}.",
	-- ["A {item:13140} dropped: the Jaedenar Enforcers, Darkweavers, Warlocks and Legionnaires of Shadow Hold carry one now and then. Use it to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "Caiu uma {item:13140}: os Impositores, Tecelões Sombrios, Bruxos e Legionários Jaedenar da Fortaleza Sombria às vezes carregam uma. Use-a para iniciar a missão e depois liberte {npc:11018} da jaula no extremo sul da caverna, na saída.",
	-- ["Back south to the Sanctuary, a short ride."] = "Volte para o sul até o Santuário, perto daqui.",
	-- ["Back through the tunnel and take the {area:618} exit, then ride south to {area:2246}."] = "Volte pelo túnel, pegue a saída para {area:618} e siga para o sul até {area:2246}.",
	-- ["Back through the tunnel and take the {zone:1452} exit: {npc:11556} stands right where it comes out."] = "Volte pelo túnel e pegue a saída para {zone:1452}: {npc:11556} fica bem onde ela termina.",
	-- ["Back to {area:1638}"] = "De volta a {area:1638}",
	-- ["Back to {area:2268}"] = "De volta à {area:2268}",
	-- ["Both quests lead to {zone:1451}: keep them."] = "As duas missões levam a {zone:1451}: guarde-as.",
	-- ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "Cuidado: {npc:10411} fica invisível fora de combate e chama Gárgulas Asa-de-pedra assim que a luta começa. Só existem 3, e eles reaparecem a cada 15 min.",
	-- ["Drink the {item:11243} at the graveyard just east of {area:976}: it kills you, and only as a ghost can you see {npc:9299}, in a rocky crevice in the hills due north of it. Talk to him there, then run back to your body and resurrect: the Conspicuous Gravestone he sends you to stands in that graveyard."] = "Beba o {item:11243} no cemitério logo a leste de {area:976}: ele mata você, e só como fantasma você consegue ver {npc:9299}, em uma fenda rochosa nas colinas bem ao norte dele. Fale com ele lá, depois corra de volta ao seu corpo e ressuscite: a Lápide Conspícua para onde ele manda você fica naquele cemitério.",
	-- ["Fly to the {zone:1458}, take the zeppelin to {zone:1454} and fly on to {area:1638}."] = "Voe para {zone:1458}, pegue o zepelim para {zone:1454} e siga voando para {area:1638}.",
	-- ["Fly to {area:1099}"] = "Voe para {area:1099}",
	-- ["Fly to {area:1099}. The hippogryph nests are in the south of {zone:1444}; each holds an egg for the {object:142071}."] = "Voe para o {area:1099}. Os ninhos de hipogrifo ficam no sul de {zone:1444}; cada um guarda um ovo para o {object:142071}.",
	-- ["Fly to {area:1497}"] = "Voe para {area:1497}",
	-- ["Fly to {area:1997}"] = "Voe para {area:1997}",
	-- ["Fly to {area:2268}"] = "Voe para a {area:2268}",
	-- ["Fly to {area:272}"] = "Voe para {area:272}",
	-- ["Fly to {area:431}"] = "Voe para {area:431}",
	-- ["Fly to {area:541}"] = "Voe para {area:541}",
	-- ["Fly to {area:541}, then ride south-west through Un'Goro to the pass into {zone:1451}. The next guide opens at {area:3077}, where the pass comes out."] = "Voe para o {area:541}, depois siga para sudoeste pela Cratera Un'Goro até o desfiladeiro que leva a {zone:1451}. O próximo guia começa em {area:3077}, onde o desfiladeiro termina.",
	-- ["Fly to {area:976}"] = "Voar para {area:976}",
	-- ["Follow the road east from the {zone:1422}, over the river and across the whole {zone:1423}, to the {object:92525}'s chapel in the far east."] = "Siga a estrada para leste a partir de {zone:1422}, atravesse o rio e cruze todo o {zone:1423} até a capela da Aurora Argêntea, no extremo leste. ({object:92525})",
	-- ["Frenzied Plaguehounds and Monstrous Plaguebats share the fields around {area:2272} and {area:2271}, south of {area:2273}."] = "Cães Pestilentos Frenéticos e Quirópragos Monstruosos dividem os campos em volta do {area:2272} e da {area:2271}, ao sul de {area:2273}.",
	-- ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the biggest Monstrous Plaguebats 58: pull them one at a time."] = "Cães Pestilentos Frenéticos dividem os campos em volta de {area:2272} e {area:2271}, ao sul de {area:2273}; Quirópragos Nóxios voam sobre os campos do norte, e Quirópragos Monstruosos em volta de {area:2272} e {area:2271}. Cuidado: os cães são de nível 57-58 e os maiores Quirópragos Monstruosos, 58: puxe um de cada vez.",
	-- ["From the tunnel's {zone:1452} exit, ride south to {area:2246}."] = "Da saída do túnel para {zone:1452}, cavalgue para o sul até {area:2246}.",
	-- ["Go through {area:1769} and take the {area:493} branch of the tunnel. {npc:11801} is in {area:2361}."] = "Atravesse {area:1769} e pegue o ramo do túnel para {area:493}. {npc:11801} está em {area:2361}.",
	-- ["Go through {area:1769} and take the {zone:1450} branch of the tunnel. {npc:11801} is in {area:2361}."] = "Atravesse {area:1769} e pegue o ramo do túnel para {zone:1450}. {npc:11801} está em {area:2361}.",
	-- ["Hameya hides among the Mossflayer trolls of {area:2273}, in the north-east corner."] = "Hameya se esconde entre os trolls Esfolamusgo de {area:2273}, no canto nordeste.",
	-- ["Hameya's mound"] = "O monte de Hameya",
	-- ["Hameya's scroll"] = "O pergaminho de Hameya",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide (Mages teleport). Then the flight master."] = "Pedra de Regresso para {zone:1454}: ela ainda está vinculada lá desde o guia de {zone:1447} (Magos se teleportam). Depois, o mestre de voo.",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide (Mages teleport). Train before the flight."] = "Pedra de Regresso para {zone:1454}: ela ainda está vinculada lá desde o guia de {zone:1447} (Magos se teleportam). Treine antes do voo.",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide. Then the flight master."] = "Pedra de Regresso para {zone:1454}: ela ainda está vinculada lá desde o guia de {zone:1447}. Depois, o mestre de voo.",
	-- ["Hippogryph eggs"] = "Ovos de hipogrifo",
	-- ["His next task is for the {area:2577} dungeon: leave it."] = "A próxima tarefa dele é da masmorra {area:2577}: deixe para lá.",
	-- ["Inside: {quest:4493}, if you took it in {zone:1454} on the {zone:1447} guide"] = "Lá dentro: {quest:4493}, se você a pegou em {zone:1454} no guia de {zone:1447}",
	-- ["Keep the termites: {npc:11615} at the {area:813} takes them on the next guide's ride into the {zone:1422}."] = "Guarde os cupins: {npc:11615}, no {area:813}, fica com eles na ida do próximo guia às {zone:1422}.",
	-- ["Keep {quest:5152}: {npc:10927} lives at {area:197} in the {zone:1422}."] = "Guarde {quest:5152}: {npc:10927} mora em {area:197}, em {zone:1422}.",
	-- ["Level 56"] = "Nível 56",
	-- ["Moontouched Owlbeasts"] = "Ferujas Lunamarcas",
	-- ["On to {zone:1451}"] = "Rumo a {zone:1451}",
	-- ["On {area:1641}. Have the Wool, Silk and Mageweave in your bags."] = "No {area:1641}. Tenha Lã, Seda e Magitrama na bolsa.",
	-- ["Only if a {quest:8471} dropped for you: {npc:11558} waits at the {zone:1448} entrance of {area:1769}, and speaks to you only at Neutral with the Timbermaw."] = "Só se {quest:8471} caiu para você: {npc:11558} espera na entrada de {area:1769} pelo lado de {zone:1448}, e só fala com você com reputação Neutra com os Presamatos.",
	-- ["Only if you still carry {quest:2741}: ride south from {area:1099}; the hippogryph nests are in the south of {zone:1444}, each holds an egg for the Egg-O-Matic."] = "Só se você ainda tiver {quest:2741}: cavalgue para o sul a partir de {area:1099}; os ninhos de hipogrifo ficam no sul de {zone:1444}, e cada um guarda um ovo para o Ovo-O-Mático.",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel."] = "Cães Pestilentos e seus filhotes vagam pelas margens do lago a sudoeste da capela.",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground.\nThe shattered sword lies on the ground north-west of the lake."] = "Os Cães Pestilentos e seus filhotes miúdos andam pelas margens do lago a sudoeste da capela; Quirópragos e Vermes Carniceiros dividem o terreno.\nA espada estilhaçada está no chão, a noroeste do lago.",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. Careful: the biggest Plaguehounds are 56, pull them one at a time.\nThe shattered sword lies on the ground north-west of the lake."] = "Os Cães Pestilentos e seus filhotes miúdos andam pelas margens do lago a sudoeste da capela; Quirópragos e Vermes Carniceiros dividem o terreno. Cuidado: os maiores Cães Pestilentos são de nível 56, puxe um de cada vez.\nA espada estilhaçada está no chão, a noroeste do lago.",
	-- ["Ride back south to {area:272} and fly to {area:2268}."] = "Volte para o sul até {area:272} e voe para a {area:2268}.",
	-- ["Ride east out of the {area:1497} along the road; the {area:152} guards the way into the {area:28}."] = "Siga a cavalo para leste, saindo da {area:1497}, pela estrada; {area:152} guarda o caminho para {area:28}.",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Careful: they are 57-58: pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "Siga para leste até {area:2255} e saia dela para o norte; as Ferujas Lunamarcas vagam pelas colinas das encostas sul de {area:2241}. Cuidado: são de nível 57-58: puxe uma de cada vez.\nCuidado: os Hailspite, elites de nível 60, se juntam nos campos de neve a sudeste de {area:2255}, onde também vagam algumas Ferujas Lunamarcas: fique nas encostas ao norte da cidade.",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "Siga para leste até {area:2255} e saia dela para o norte; as Ferujas Lunamarcas vagam pelas colinas das encostas sul de {area:2241}. Puxe uma de cada vez.\nCuidado: os Hailspite, elites de nível 60, se juntam nos campos de neve a sudeste de {area:2255}, onde também vagam algumas Ferujas Lunamarcas: fique nas encostas ao norte da cidade.",
	-- ["Ride north up the road from {area:272}. {npc:10927}'s house stands by the road at {area:197}, and {npc:10936}'s monument is in the graveyard behind it."] = "Siga a estrada para o norte a partir de {area:272}. A casa de {npc:10927} fica junto à estrada em {area:197}, e o monumento de {npc:10936} está no cemitério atrás dela.",
	-- ["Ride north up the road. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "Suba a estrada para o norte. O caldeirão fica em {area:1762}, logo a sudoeste de {area:1769}; os furbolgs Lenha Morta de lá são hostis.",
	-- ["Ride north-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town; the skeletons inside are 54-57, so keep to the edges."] = "Cavalgue para noroeste até Andorhal. {npc:10667} espera na estalagem em ruínas no lado oeste da cidade; os esqueletos lá dentro são de nível 54-57, então fique pelas bordas.",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk."] = "Cavalgue para o sul, saindo do pavilhão, até {area:2264}, na estrada. {item:15447} estraga em dez minutos: mate rápido o Flagelo da vila e reúna as sete peças com {item:15454} de uma vez.\nCuidado: Serviçais Evanescentes chamam ajuda num raio de 25 metros quando caem a 40% de vida. Fora de combate, eles também ficam invisíveis com {spell:10228}. Se o pedido de ajuda acontecer dentro da vila, muitos monstros podem entrar na briga. Lutar perto da periferia reduz esse risco.",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the end of the Un'Goro guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "Cavalgue para o sul, saindo do pavilhão, até {area:2264}, na estrada. {item:15447} estraga em dez minutos: mate rápido o Flagelo da vila e moa as sete peças com {item:15454} de uma vez.\nCuidado: Serviçais Evanescentes chamam ajuda num raio de 25 metros quando caem a 40% de vida. Fora de combate, eles também ficam invisíveis com {spell:10228}. Se o pedido de ajuda acontecer dentro da vila, muitos monstros podem entrar na briga. Lutar perto da periferia reduz esse risco.\nCom {quest:5211} no seu registro (de {npc:11063}, no fim do guia de Un'Goro), o Flagelo em volta da vila deixa Espíritos de Darrowshire: fale com cada um para libertá-lo. Liberte-os antes de começar o {item:15447}.",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "Cavalgue para o sul, saindo do pavilhão, até {area:2264}, na estrada. {item:15447} estraga em dez minutos: mate rápido o Flagelo da vila e moa as sete peças com {item:15454} de uma vez.\nCuidado: Serviçais Evanescentes chamam ajuda num raio de 25 metros quando caem a 40% de vida. Fora de combate, eles também ficam invisíveis com {spell:10228}. Se o pedido de ajuda acontecer dentro da vila, muitos monstros podem entrar na briga. Lutar perto da periferia reduz esse risco.\nCom {quest:5211} no seu registro (de {npc:11063}, no início deste guia), o Flagelo em volta da vila deixa Espíritos de Darrowshire: fale com cada um para libertá-lo. Liberte-os antes de começar o {item:15447}.",
	-- ["Ride south from {area:1099}: the hippogryph nests are in the south of {zone:1444}; each holds an egg for the {object:142071}."] = "Cavalgue para o sul a partir de {area:1099}: os ninhos de hipogrifo ficam no sul de {zone:1444}; cada um guarda um ovo para o {object:142071}.",
	-- ["Ride south to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "Cavalgue para o sul até {area:2264}, na estrada. {item:15447} estraga em dez minutos: mate rápido o Flagelo da vila e moa as sete peças com {item:15454} de uma vez.\nCuidado: Serviçais Evanescentes chamam ajuda num raio de 25 metros quando caem a 40% de vida. Fora de combate, eles também ficam invisíveis com {spell:10228}. Se o pedido de ajuda acontecer dentro da vila, muitos monstros podem entrar na briga. Lutar perto da periferia reduz esse risco.\nCom {quest:5211} no seu registro (de {npc:11063}, no início deste guia), o Flagelo em volta da vila deixa Espíritos da Vila das Flechas: fale com cada um para libertá-lo. Liberte-os antes de começar o {item:15447}.",
	-- ["Ride south-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town. Stand in the doorway of each of the four towers with the {item:12815} to mark it; keep to the edges of town. Use the {item:12627} by each grain silo on the north side of town, one silo after another, to bring out Temporal Parasites (55-57): fight them one at a time and let the biggest go.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room.\nCareful: Skeletal Warlords, level 56-57 elites, stand by the first and second towers (the south-western and the western one): mark those towers from the far side of the doorway once the Warlord has turned away, and never pull one. Putridius (58, rare) walks among the silos."] = "Cavalgue para sudoeste até Andorhal. {npc:10667} espera na estalagem em ruínas no lado oeste da cidade. Fique na porta de cada uma das quatro torres com {item:12815} para marcá-la; mantenha-se nas bordas da cidade. Use {item:12627} junto a cada silo de grãos no lado norte da cidade, um depois do outro, para atrair Parasitas Temporais ({npc:10717}, 55-57): lute com eles um de cada vez e deixe os maiores irem.\nCuidado: um {npc:10996}, um elite de nível 58-59, pode estar em Andorhal, como em muitos outros pontos de {zone:1422}: dê espaço a ele.\nCuidado: Senhores da Guerra Esqueletos ({npc:1788}), elites de nível 56-57, ficam junto à primeira e à segunda torre (a do sudoeste e a do oeste): marque essas torres do lado de lá da porta quando o Senhor da Guerra tiver se virado, e nunca puxe um. Putridius (58, raro) anda entre os silos.",
	-- ["Ride south-west to the ruins of {area:2738}. The {object:179565} for {quest:1123} sits inside one of the ruined houses."] = "Cavalgue para sudoeste até as ruínas da {area:2738}. O {object:179565} para {quest:1123} fica dentro de uma das casas em ruínas.",
	-- ["Ride west to the {area:2260}."] = "Volte para oeste até a {area:2260}.",
	-- ["Scare {npc:7583} with {item:12928}"] = "Assuste {npc:7583} com {item:12928}",
	-- ["Sword of Marduk"] = "Espada de Marduk",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one."] = "Os Anais estão entre os Tomos Bolorentos na prefeitura de Andorhal; abra-os até encontrar o certo.",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room."] = "Os Anais estão entre os Tomos Mofados na prefeitura de Andorhal; abra-os até encontrar o certo.\nCuidado: um {npc:10996}, Elite de nível 58-59, pode estar em Andorhal, como em vários outros pontos das {zone:1422}: mantenha distância.",
	-- ["The book lies in the ruined inn of {area:2627}; the undead in the town are 54-56, so pull them one at a time.\nThe Large Termite Mounds stand all over the hills east of {area:2627}. Use the {item:15042} on each mound you pass.\nCareful: Ziggurat Protectors (58, elite) stand by the ziggurats east and north-east of the town: take the mounds nearer the town and stay clear of them."] = "O livro está na estalagem em ruínas da {area:2627}; os mortos-vivos da cidade são de nível 54-56, então puxe um de cada vez.\nOs Cupinzeiros Grandes estão por todas as colinas a leste da {area:2627}. Use a {item:15042} em cada cupinzeiro por onde passar.\nCuidado: Protetores do Zigurate (58, elite) ficam junto aos zigurates a leste e nordeste da cidade: pegue os cupinzeiros mais perto da cidade e fique longe deles.",
	-- ["The doll's head and its two sides lie in the houses around {npc:10926}; join them from your bags."] = "A cabeça da boneca e suas duas metades estão nas casas em volta de {npc:10926}; junte-as pela bolsa.",
	-- ["The flight lands at {area:541}: {npc:9997} stands beside the flight master, and {npc:8737} by the cave a few steps away. {npc:9997}'s work is in Un'Goro on the next guide's way back north."] = "O voo pousa em {area:541}: {npc:9997} fica ao lado do mestre de voo, e {npc:8737}, junto à caverna a poucos passos. O trabalho de {npc:9997} fica em Un'Goro, na volta para o norte do próximo guia.",
	-- ["The high elf Rangers, Pathstriders and Woodsmen guard the lodge by {area:2275}; the Registry lies inside. Rangers reach 60: pull one at a time. Noxious Plaguebats fly over the fields on the way."] = "Os Patrulheiros, Trilheiros e Mateiros altos elfos guardam o pavilhão perto da {area:2275}; os Arquivos estão lá dentro. Os Patrulheiros chegam ao nível 60: puxe um de cada vez. Quirópragos Nóxios sobrevoam os campos no caminho.",
	-- ["The high elf Rangers, Pathstriders and Woodsmen guard the lodge by {area:2275}; the Registry lies inside. Rangers reach 60: pull one at a time. Noxious Plaguebats fly over the fields on the way.\nThe skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "Os Patrulheiros, Trilheiros e Mateiros alto-élficos guardam o pavilhão perto de {area:2275}; o Registro está lá dentro. Os Patrulheiros chegam ao nível 60: puxe um de cada vez. Quirópragos Nóxios voam sobre os campos no caminho.\nO crânio fica em {area:2622}, entre Horrores Empesteados e Monstruosidades da Peste.",
	-- ["The pass from Un'Goro comes out at {area:3077}, the graveyard in north-east {zone:1451}. {npc:13220} stands among the graves."] = "O desfiladeiro vindo de Un'Goro sai no {area:3077}, o cemitério no nordeste de {zone:1451}. {npc:13220} fica entre os túmulos.",
	-- ["The shattered sword lies on the ground north-west of the lake."] = "A espada estilhaçada está no chão a noroeste do lago.",
	-- ["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "O crânio está na {area:2622}, entre Horrores Empesteados e Monstruosidades da Peste.",
	-- ["The western hills"] = "As colinas do oeste",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["The {area:2622}"] = "A {area:2622}",
	-- ["The {object:142071} machine"] = "A máquina {object:142071}",
	-- ["The {object:177675} is just behind the {area:2261}."] = "O {object:177675} fica logo atrás da {area:2261}.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:11897} is a level 60 elite: most classes solo it at level 62, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {npc:11897} é elite de nível 60: a maioria das classes encara sozinha no nível 62, mas talvez você precise de ajuda. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.",
	-- ["To {area:197}"] = "Para {area:197}",
	-- ["Top up here to level 56 before the Frenzied Plaguehounds of Northdale (57-58): the Noxious Plaguebats (54-56) over the fields on the way east are at your level, and {npc:11878} wants twenty of them. Or, with a group, run the {area:1583} dungeon (Lower) instead."] = "Chegue ao nível 56 aqui antes dos Cães Pestilentos Frenéticos de Vila Norte (57-58): os Quirópragos Nóxios (54-56) sobre os campos no caminho para leste são do seu nível, e {npc:11878} quer vinte deles. Ou, com um grupo, faça a masmorra {area:1583} (Inferior).",
	-- ["Umi's horns, carried from your last {area:2255} stop: the yeti hills start just south-east of {area:2255}. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time."] = "Os chifres de Umi, trazidos da sua última parada em {area:2255}: as colinas dos yetis começam logo a sudeste de {area:2255}. Só Matriarcas e Patriarcas deixam cair chifres, e os Patriarcas chegam ao nível 58: puxe um de cada vez.",
	-- ["Umi's third prank targets goblins in {area:976}, Un'Goro and {area:2255}: keep it for later."] = "A terceira travessura de Umi mira goblins em {area:976}, Un'Goro e {area:2255}: guarde-a para depois.",
	-- ["Upstairs"] = "No andar de cima",
	-- ["Use {item:12928} on {npc:7583}, the goblin girl in {area:976}. {npc:10977} and {npc:10978} are scared later in the route."] = "Use {item:12928} em {npc:7583}, a menina goblin em {area:976}. {npc:10977} e {npc:10978} levam o susto mais adiante na rota.",
	-- ["Zaeldarr lurks just west of {area:2262}."] = "Zaeldarr espreita logo a oeste de {area:2262}.",
	-- ["Zeppelin to {zone:1454}"] = "Zepelim para {zone:1454}",
	-- ["grind on {npc:8601}"] = "mate {npc:8601}",
	-- ["keep it: the Rangers (59-60) wait for the next guide's second ride into the north"] = "guarde-a: os Patrulheiros (59-60) ficam para a segunda ida ao norte do próximo guia",
	-- ["{area:1099} flight master"] = "Mestre de voo de {area:1099}",
	-- ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152} e as duas Terras Pestilentas, depois {zone:1448} e {zone:1452}.",
	-- ["{area:2255} flight master"] = "Mestre de voo de {area:2255}",
	-- ["{area:2268} flight master"] = "Mestre de voo de {area:2268}",
	-- ["{area:2627}: kill these as you meet them"] = "{area:2627}: mate-os conforme os encontrar",
	-- ["{area:272} flight master"] = "Mestre de voo de {area:272}",
	-- ["{area:976} flight master"] = "Mestre de voo de {area:976}",
	-- ["{item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once."] = "{item:15447} estraga em dez minutos: mate rápido o Flagelo da cidade e moa as sete partes com o {item:15454} na hora.",
	-- ["{npc:10778}'s farm is the first one east of the {area:152}. Jabbering Ghouls on the farm carry the other half of her charm; {npc:11075} guards the cauldron in the field.\nCareful: One or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron."] = "A fazenda de {npc:10778} é a primeira a leste de {area:152}. Os Carniçais Grasnantes da fazenda carregam a outra metade do pingente dela; {npc:11075} guarda o caldeirão no campo.\nCuidado: um ou dois mortos-vivos costumam lutar ao lado dele, e mais mestres da caldeira podem atacar depois que você usar o caldeirão.",
	-- ["{npc:10880} walks the {object:172982} and the streets off it: look for him on the way to the flight master's tower; the circle on the map is his walk."] = "{npc:10880} anda pelo {object:172982} e pelas ruas que saem dele: procure-o no caminho para a torre do mestre de voo; o círculo no mapa é o trajeto dele.",
	-- ["{npc:10880}, outside the front gate on the way in: for {npc:7776} at {quest:7492}, at the end of this guide"] = "{npc:10880}, do lado de fora do portão da frente, na entrada: para {npc:7776} em {quest:7492}, no fim deste guia",
	-- ["{npc:10880}: for {npc:7776} at {quest:7492}, at the end of this guide"] = "{npc:10880}: para {npc:7776} em {quest:7492}, no fim deste guia",
	-- ["{npc:10926}'s ghost stands in the ruins of {area:2262}, in the south-west."] = "O fantasma de {npc:10926} fica nas ruínas de {area:2262}, no sudoeste.",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner."] = "O fantasma {npc:11140} fica junto a uma cabana na {area:2627}, no canto noroeste.",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut."] = "O fantasma {npc:11140} fica junto a uma cabana na {area:2627}, no canto noroeste; {npc:12384} fica dentro da cabana.",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time."] = "{npc:11140}, o fantasma, fica junto a uma cabana em {area:2627}, no canto noroeste; {npc:12384} está sentado dentro da cabana.\nCuidado: Espíritos da Várzea do Medo ({npc:14564}, 59-60) flutuam pelo canto noroeste logo ao norte da cabana de {npc:11140}, e Horrores da Cripta ({npc:8557}, 57-58) e Andarilhos da Cripta ({npc:8556}, 55-56) ficam ao redor; alguns enraízam você. Entre devagar e puxe um de cada vez.",
	-- ["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} anda por aqui: procure dentro do círculo no mapa",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}."] = "O campeão da {npc:15193} ocupa a casa da {area:2260}, ao norte da {area:2261}.",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His {npc:8564} hunt, in the north of the zone, waits for the next guide's Plaguelands trip."] = "O campeão da {npc:15193} ocupa a casa da {area:2260}, ao norte da {area:2261}. A caçada aos {npc:8564}, no norte da zona, fica para a viagem às Terras Pestilentas do próximo guia.",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse."] = "O campeão de {npc:15193} ocupa a casa da {area:2260}.",
	-- ["{npc:7771} camps by the {area:1336} road, south of {area:976}."] = "{npc:7771} acampa junto à estrada da {area:1336}, ao sul de {area:976}.",
	-- ["{npc:7776}, a few steps from the flight master"] = "{npc:7776}, a poucos passos do mestre de voo",
	-- ["{npc:8565} walks around {area:2276}: look inside the circle on the map"] = "{npc:8565} anda por {area:2276}: procure dentro do círculo no mapa",
	-- ["{npc:9299} is a ghost at the graveyard just north of {area:976}; the Conspicuous Gravestone is south of it, outside the town wall."] = "{npc:9299} é um fantasma no cemitério logo ao norte de {area:976}; a Lápide Suspeita fica ao sul dele, fora da muralha da cidade.",
	-- ["{object:1661}'s flight master is in the {object:36078}'s west tower, outside the walls."] = "O mestre de voo de {object:1661} fica na torre oeste do {object:36078}, fora das muralhas.",
	-- ["{quest:3914} goes back to {npc:8737} in Un'Goro: keep it."] = "{quest:3914} volta para {npc:8737} na Cratera Un'Goro: guarde-a.",
	-- ["{quest:3941} goes to {npc:9117} in the cave here, on the next guide's return to {area:541}: keep it."] = "{quest:3941} vai para {npc:9117} na caverna daqui, na volta do próximo guia a {area:541}: guarde-a.",
	-- ["{quest:5086} are in {zone:1448}, on a later trip: keep it."] = "{quest:5086} fica em {zone:1448}, numa viagem futura: guarde-a.",
	-- ["{quest:5168}'s items lie in the later Plaguelands zones: keep it."] = "Os itens de {quest:5168} estão nas próximas zonas das Terras Pestilentas: guarde-a.",
	-- ["{quest:5211}'s spirits come with the {area:2264} stop later in this guide: keep it."] = "Os espíritos de {quest:5211} vêm com a parada em {area:2264} mais adiante neste guia: guarde-a.",
	-- ["{quest:5510}: the {area:2627} undead drop them while you wear the {item:12846}"] = "{quest:5510}: os mortos-vivos da {area:2627} as deixam cair enquanto você usa a {item:12846}",
}
