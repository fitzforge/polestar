-- German (deDE): the guide forever/horde/07-ashenvale (forever/horde/07-ashenvale.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Zoram'gar Outpost
	-- {area:2897} Zoram'gar Outpost
	["Fly to {area:2897}"] = "Flieg nach {area:2897}",
	-- {area:392} Ratchet · {area:378} Camp Taurajo · {area:2897} Zoram'gar Outpost
	["From {area:392}'s flight master (or from the Crossroads / {area:378}), fly to {area:2897}."] = "",

	-- Step 2: Zoram'gar Outpost
	-- {npc:12736} Je'neu Sancrea · {npc:12757} Karang Amakkar · {npc:12721} Mitsuwa
	["{npc:12736}, {npc:12757} and {npc:12721} stand in the outpost."] = "{npc:12736}, {npc:12757} und {npc:12721} stehen im Außenposten.",
	-- {npc:12721} Mitsuwa
	["{npc:12721}: the troll charms are in Thistlefur Hold, east of the outpost"] = "{npc:12721}: Die Trollamulette sind in der Feste Thistlefur, östlich des Außenpostens",

	-- Step 3: Je'neu Sancrea
	-- {area:2797} Blackfathom Deeps · {npc:12736} Je'neu Sancrea
	["For your {area:2797} run, in the same tunnels as the Sapphires: {npc:12736}'s ruins errand. Look for a group now if you have none yet."] = "Für deinen Run durch {area:2797}, in denselben Tunneln wie die Saphire: der Auftrag von {npc:12736} in den Ruinen. Such dir jetzt eine Gruppe, falls du noch keine hast.",

	-- Step 4: Blackfathom Deeps ruins
	-- {area:2797} Blackfathom Deeps
	["{area:2797} ruins"] = "Ruinen: {area:2797}",
	["The way to the Sapphires is through the sunken ruins at the north end of the strand: go down the stairs into the pit."] = "Der Weg zu den Saphiren führt durch die versunkenen Ruinen am Nordende des Strands: Geh die Treppe hinunter in die Grube.",

	-- Step 5: Sapphires of Aku'Mai
	["Sapphires of Aku'Mai"] = "Saphire von Aku'Mai",
	-- {area:2797} Blackfathom Deeps
	["The Sapphires are blue crystals on the walls of the tunnels leading to the {area:2797} portal, underground and outside the instance: swim down from the pit, under the wall, into the cave. The satyrs and naga in the tunnels are elite: grouping up is advised. The crystals respawn quickly, so there is no need to go deep."] = "Die Saphire sind blaue Kristalle an den Wänden der Tunnel zum Portal der {area:2797}, unterirdisch und außerhalb der Instanz: Schwimm aus der Grube hinab, unter der Mauer hindurch, in die Höhle. Die Satyrn und Naga in den Tunneln sind Elite: Eine Gruppe wird empfohlen. Die Kristalle erscheinen schnell wieder, du musst also nicht tief hinein.",

	-- Step 6: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {object:177964} Fathom Stone · {item:16762} Fathom Core · {quest:6922} Baron Aquanis · {item:16782} Strange Water Globe · {item:16790} Damp Note · {npc:12736} Je'neu Sancrea · {npc:4787} Argent Guard Thaelrid · {npc:4832} Twilight Lord Kelris · {npc:9087} Bashana Runetotem · {zone:1456} Thunder Bluff · {area:1639} Elder Rise
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. Its portal is a little further along the tunnels you are in, past the Sapphires.\nInside, the {object:177964} lies under the water of the Moonshrine Ruins' pool, beneath the walkway, among crabs, and opening it for the {item:16762} brings {quest:6922}. His {item:16782} and the {item:16790} the Tide Priestesses sometimes drop each start a quest for {npc:12736}. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, offers Blackfathom Villainy ({npc:4832}' head, for {npc:9087} on {zone:1456}'s {area:1639})."] = "{area:2797} ist ein Dungeon für fünf Spieler, etwa Stufe 22 bis 30, und ein voller Durchlauf dauert etwa eine Stunde. Sein Portal ist ein Stück weiter in den Tunneln, in denen du bist, an den Saphiren vorbei.\nDrinnen liegt der {object:177964} unter dem Wasser des Pools der Moonshrine Ruins, unter dem Gang, zwischen Krabben, und das Öffnen für das {item:16762} bringt {quest:6922}. Sein {item:16782} und das {item:16790}, die die Tide-Priesterinnen manchmal fallen lassen, starten jeweils eine Quest für {npc:12736}. {npc:4787}, an einem Lagerfeuer in einem Nebenraum unter Wasser neben dem Raum von Ghamoo-ra, bietet Blackfathom Villainy an ({npc:4832}s Kopf, für {npc:9087} in {zone:1456}s {area:1639}).",
	-- {quest:6921} Amongst the Ruins · {item:16762} Fathom Core · {object:177964} Fathom Stone
	["{quest:6921}: the {item:16762}, from the {object:177964}"] = "{quest:6921}: {item:16762}, aus {object:177964}",

	-- Step 7: Thistlefur Village
	["East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold.\nCareful: A Shaman at 15% health or lower runs off to find help, which can pull extra furbolgs."] = "Östlich von Zoram'gar füllen die Furbolgs von Thistlefur das Dorf und die Hügel um ihre Feste.\nVorsicht: Ein Schamane mit 15% Gesundheit oder weniger rennt los, um Hilfe zu holen, was zusätzliche Furbolgs heranziehen kann.",

	-- Step 8: Thistlefur Hold
	["Thistlefur Hold"] = "Höhle der Distelfelle",
	-- plural, as words: Troll Chests = {object:178144} Troll Chest
	["Inside the hold, Troll Chests lie along the tunnels."] = "Im Inneren der Festung liegen Troll-Kisten entlang der Tunnel.",
	["Below ground"] = "Unter der Erde",

	-- Step 9: Ruul Snowhoof
	-- {npc:12818} Ruul Snowhoof · {area:428} Night Run · {npc:3987} Dal Bloodclaw
	["{npc:12818} is held deep inside Thistlefur Hold: free him and protect him all the way out, then he runs home to {area:428}.\nCareful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where {npc:3987} roams."] = "{npc:12818} wird tief in der Höhle der Distelfelle festgehalten: Befreie ihn und beschütze ihn den ganzen Weg hinaus, dann läuft er heim nach {area:428}.\nVorsicht: Es gibt zwei geskriptete Hinterhalte aus je drei Distelfellen (ein Schamane, ein Pfadfinder und ein Rächer, Ursa oder Höhlenwächter): der erste, wenn du zur Tunnelgabelung in der Höhle zurückkommst, der zweite direkt hinter dem Tor, wo {npc:3987} umherstreift.",
	-- {npc:12818} Ruul Snowhoof
	["{npc:12818}, below ground"] = "{npc:12818}, unter Tage",

	-- Step 10: Zoram'gar Outpost
	["Back west to Zoram'gar from Thistlefur before heading east for good."] = "Von Distelfell zurück nach Westen nach Zoram'gar, bevor es endgültig nach Osten geht.",
	-- {npc:12736} Je'neu Sancrea · {area:2797} Blackfathom Deeps
	["{npc:12736} offers a {area:2797} quest next; leave it unless you have a group."] = "{npc:12736} bietet als Nächstes eine Quest für die {area:2797} an; lass sie aus, außer du hast eine Gruppe.",
	-- {npc:12757} Karang Amakkar · {area:421} Mystral Lake · {npc:12918} Chief Murgut
	["{npc:12757}: a banner defence in the Foulweald, east of {area:421}: furbolg waves, then {npc:12918}"] = "{npc:12757}: eine Bannerverteidigung im Foulweald, östlich von {area:421}: Wellen von Furbolgs, dann {npc:12918}",

	-- Step 13: Je'neu Sancrea
	-- {npc:12736} Je'neu Sancrea · {quest:6564} Allegiance to the Old Gods
	["{npc:12736} then offers the next part, {quest:6564}: it is for a second run, so leave it."] = "{npc:12736} bietet dann den nächsten Teil an, {quest:6564}: Er ist für einen zweiten Run gedacht, also lass ihn aus.",

	-- Step 14: Ruins of Stardust fountain
	-- {area:418} Ruins of Stardust
	["{area:418} fountain"] = "Brunnen: {area:418}",
	-- {npc:12678} Ursangous · {area:418} Ruins of Stardust
	["{npc:12678} roams the {area:418}."] = "{npc:12678} streift durch {area:418}.",

	-- Step 15: Ursangous
	-- {area:415} Astranaar · {npc:12678} Ursangous · {area:418} Ruins of Stardust · {area:421} Mystral Lake
	["Follow the main road east past {area:415} (Alliance: keep to the road). {npc:12678}, a big grizzly, roams the {area:418} south of the road, west of {area:421}. His paw starts the next hunt quest."] = "Folge der Hauptstraße nach Osten an {area:415} vorbei (Allianz: bleib auf der Straße). {npc:12678}, ein großer Grizzly, streift durch die Ruinen ({area:418}) südlich der Straße, westlich von {area:421}. Seine Pranke startet die nächste Jagdquest.",

	-- Step 16: King of the Foulweald
	-- {area:421} Mystral Lake · {item:16972} Karang's Banner · {object:178206} Foulweald Totem Mound (no name in this language: may be words) · {npc:12918} Chief Murgut
	["The Foulweald furbolgs hold the woods east of {area:421}, south of the road. Place {item:16972} on the {object:178206} and guard it: the furbolgs come to tear it down. {npc:12918} comes last; his totem drops in the basket."] = "Die Furbolgs der Fäulnisklauen halten die Wälder östlich von {area:421}, südlich der Straße. Stell {item:16972} auf den {object:178206} und bewache es: Die Furbolgs kommen, um es niederzureißen. {npc:12918} kommt zuletzt; sein Totem fällt in den Korb.",

	-- Step 17: Torek's Assault
	-- {npc:12858} Torek · {area:2360} Silverwing Outpost · {npc:12860} Duriel Moonfire
	["Keep east on the road. {npc:12858} waits south-west of the Warsong lumber camp. He and his grunts storm the {area:2360}: let them take aggro and stay with {npc:12858} until {npc:12860} is dead."] = "Bleib auf der Straße nach Osten. {npc:12858} wartet südwestlich vom Holzfällerlager der Warsong. Er und seine Grunzer stürmen den {area:2360}: Lass sie die Aggro ziehen und bleib bei {npc:12858}, bis {npc:12860} tot ist.",

	-- Step 18: Warsong lumber camp
	["Warsong lumber camp"] = "Holzfällerlager der Warsong",
	-- {area:2360} Silverwing Outpost · {npc:12867} Kuray'bin
	["From the {area:2360} head north-east to the Warsong lumber camp on the road: {npc:12867} stands there."] = "Geh von {area:2360} nach Nordosten zum Holzfällerlager der Warsong an der Straße: {npc:12867} steht dort.",

	-- Step 19: Ashenvale Outrunners
	-- {quest:6503} Ashenvale Outrunners · {npc:12676} Sharptalon
	-- plural, as words: Severed Sleepers = {npc:3801} Severed Sleeper
	["The night elf {quest:6503} (23-24) stalk the woods south-west of the lumber camp; stay west of {npc:12676}'s patrol and the Severed Sleepers further south-east, and watch for stealthed scouts."] = "",

	-- Step 20: Warsong lumber camp
	-- {npc:12867} Kuray'bin
	["Back to {npc:12867} at the lumber camp, on the road north to Splintertree."] = "Zurück zu {npc:12867} im Holzfällerlager, an der Straße nach Norden zum Splintertreeposten.",

	-- Step 22: Senani Thunderheart
	-- {npc:12696} Senani Thunderheart · {area:428} Night Run · {quest:6383} The Ashenvale Hunt · {npc:12678} Ursangous · {npc:12676} Sharptalon · {npc:12677} Shadumbra
	["{npc:12696} keeps the hunt board at {area:428}, by the flight master: take {quest:6383} and hand it straight back. {npc:12678}, {npc:12676} and {npc:12677} drop their trophies only after it."] = "{npc:12696} betreut das Jagdbrett in {area:428}, beim Flugmeister: Nimm {quest:6383} an und gib sie sofort wieder ab. {npc:12678}, {npc:12676} und {npc:12677} lassen ihre Trophäen erst danach fallen.",

	-- Step 24: Splintertree Post
	-- {npc:12837} Yama Snowhoof
	["{npc:12837}, inside the inn"] = "{npc:12837}, im Gasthaus",
	-- {npc:12718} Gurda Ragescar
	["{npc:12718}: only if you carry the manual pages"] = "{npc:12718}: nur, wenn du die Handbuchseiten dabeihast",

	-- Step 25: Felmusk satyrs
	["Felmusk satyrs"] = "Satyrn der Teufelshufe",
	-- plural, as words: Felmusk Rogues = {npc:3759} Felmusk Rogue
	-- was: ["North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "Nordwestlich vom Splintertreeposten lagern die Satyrn der Teufelshufe im Wald. Jeder Satyr kann Hörner fallen lassen. Vorsicht: Schurken und Schattenpirscher der Teufelshufe bewegen sich verstohlen und greifen ohne Vorwarnung in Kämpfe ein."
	["North-west of Splintertree, the Felmusk satyrs (25-27) camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "",

	-- Step 26: Shadumbra
	-- {npc:12677} Shadumbra · {area:426} Raynewood Retreat
	["{npc:12677}, a shadow panther, stalks the woods around {area:426}, west of the Felmusk camp. Her head starts the next hunt quest."] = "{npc:12677}, ein Schattenpanther, pirscht durch die Wälder um {area:426}, westlich vom Lager der Teufelshufe. Ihr Kopf startet die nächste Jagdquest.",

	-- Step 27: Laughing Sisters
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["Laughing Sisters"] = "Lachende Schwestern",
	-- {area:426} Raynewood Retreat · {npc:12677} Shadumbra · {npc:4721} Zangen Stonehoof · {item:5867} Etched Phial
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["The Laughing Sisters, dryads, wander {area:426} around {npc:12677}'s woods; one of them drops {npc:4721}'s {item:5867}, which can take several kills."] = "Die Kichernden Schwestern, Dryaden, wandern durch {area:426} um die Wälder von {npc:12677}; eine von ihnen lässt die {item:5867} von {npc:4721} fallen, was mehrere Kills dauern kann.",
	-- {item:5867} Etched Phial · {npc:4054} Laughing Sister
	["{item:5867}, from a {npc:4054}"] = "{item:5867}, von einer {npc:4054}",

	-- Step 28: Ashenvale Moonwell
	-- {area:421} Mystral Lake · {item:5867} Etched Phial
	["South from Raynewood, the moonwell sits in a hollow west of the river, hard to see from the road; {area:421} is west of it. Use the {item:5867} at the moonwell to fill it."] = "Südlich von Raynewood liegt der Mondbrunnen in einer Senke westlich des Flusses, von der Straße aus schwer zu sehen; {area:421} liegt westlich davon. Benutze die {item:5867} am Mondbrunnen, um sie zu füllen.",
	-- {item:5867} Etched Phial · {object:20806} Ashenvale Moonwell
	["{item:5867}, at the {object:20806}"] = "{item:5867}, am {object:20806}",

	-- Step 29: Tideress
	-- {area:421} Mystral Lake · {npc:12759} Tideress · {item:16408} Befouled Water Globe · {quest:25} Stonetalon Standstill · {npc:12737} Mastok Wrilehiss
	["Back south-west to {area:421}. {npc:12759}, a corrupted water elemental, drifts around the lake's island and under the water. She drops the {item:16408} only once you have {quest:25} from {npc:12737}; it starts a quest for Splintertree."] = "Zurück nach Südwesten zum {area:421}. {npc:12759}, ein verderbtes Wasserelementar, treibt um die Insel des Sees und unter Wasser. Sie lässt die {item:16408} nur fallen, wenn du {quest:25} von {npc:12737} hast; sie startet eine Quest für Splintertree.",

	-- Step 30: Mystral Lake
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["Befouled Water Elementals drift around the lake's shores; the gazebo stands on the island, overlooking the Alliance outpost."] = "Besudelte Wasserelementare treiben um die Ufer des Sees; der Pavillon steht auf der Insel, mit Blick auf den Außenposten der Allianz.",
	["Underwater"] = "Unter Wasser",
	["Gazebo"] = "Pavillon",

	-- Step 31: Ursangous
	-- {npc:12678} Ursangous · {area:418} Ruins of Stardust
	["West of Mystral Lake, {npc:12678}, a big grizzly, roams the {area:418}: his paw now drops for you."] = "Westlich vom Mystralsee streift {npc:12678}, ein großer Grizzly, durch die Ruinen ({area:418}): Seine Pranke fällt jetzt für dich.",

	-- Step 32: Ordanus
	-- {area:426} Raynewood Retreat · {npc:4273} Keeper Ordanus · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["With your group: on the way back north-east to Splintertree, stop at the tower in {area:426} for {npc:4273} (29) and his guards. Braelyn takes his head at {area:460} on the way into {zone:1443}."] = "",
	-- {item:5686} Ordanus' Head · {area:426} Raynewood Retreat
	["{item:5686}, in the tower at {area:426}"] = "",

	-- Step 33: Sharptalon
	-- {npc:12676} Sharptalon
	["On the way back north-east to Splintertree: {npc:12676} prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest. Careful: {npc:12676} is a level 31 nightsaber and hits hard: pull her alone, away from the Outrunners."] = "Auf dem Rückweg nach Nordosten zum Splintertreeposten: {npc:12676} streift durch die Wälder südöstlich des Holzfällerlagers der Kriegshymnen. Ihre Klaue startet die nächste Jagdquest. Vorsicht: {npc:12676} ist ein Nachtsäbler der Stufe 31 und schlägt hart zu: Zieh sie allein, weg von den Läufern.",

	-- Step 36: Splintertree Post
	-- {npc:12696} Senani Thunderheart · {quest:247} The Hunt Completed · {quest:2} Sharptalon's Claw
	["{npc:12696}: {quest:247}, once {quest:2} is in"] = "{npc:12696}: {quest:247}, sobald {quest:2} abgegeben ist",

	-- Step 42: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Flieg nach {area:1638}",
	-- {area:1638} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore
	["Fly to {area:1638} from Zoram'gar. If you don't know its flight path, fly to {area:378} and walk north through {zone:1412} instead."] = "Flieg von Zoram'gar nach {area:1638}. Wenn du die Flugroute nicht kennst, flieg stattdessen nach {area:378} und geh nach Norden durch {zone:1412}.",
	-- {area:2897} Zoram'gar Outpost
	["{area:2897} flight master"] = "Flugmeister von {area:2897}",

	-- Step 43: Skywatcher Plateau
	-- {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore
	["The Earthen Ring camp and its three quests stand up on {area:17045}, north of {zone:1456}. Fly to {zone:1456} if you know its flight path and take a lift down, else fly to {area:378} and walk north through {zone:1412}; the arrow then leads round to the plateau's north end and up onto it."] = "Das Lager des Irdenen Rings und seine drei Quests stehen oben auf {area:17045}, nördlich von {zone:1456}. Flieg nach {zone:1456}, wenn du die Flugroute kennst, und nimm einen Aufzug hinunter, sonst flieg nach {area:378} und geh nach Norden durch {zone:1412}; der Pfeil führt dich dann zum Nordende der Hochebene und hinauf.",
	["North of Thunder Bluff"] = "Nördlich von Donnerfels",

	-- Step 45: The Earthen Ring
	["The Earthen Ring"] = "Der Irdene Ring",
	-- {npc:264074} Mazu'kon · {npc:264072} Yorn Grimtotem · {npc:259118} Muln Earthfury · {zone:1456} Thunder Bluff · {area:378} Camp Taurajo
	["The Earthen Ring camp stands north of the bluffs: {npc:264074}, {npc:264072} and {npc:259118}. From {zone:1456}, take a lift down; coming on foot from {area:378}, keep north past the bluffs."] = "Das Lager des Irdenen Rings steht nördlich der Felsen: {npc:264074}, {npc:264072} und {npc:259118}. Von {zone:1456} nimm einen Aufzug hinunter; wenn du zu Fuß von {area:378} kommst, halte dich nördlich an den Felsen vorbei.",
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother
	["{npc:259118}: {quest:96261} comes once this is handed in"] = "{npc:259118}: {quest:96261} kommt, sobald dies abgegeben ist",

	-- Step 46: Gloomrise: kill these as you meet them
	-- {area:17044} Gloomrise
	["{area:17044}: kill these as you meet them"] = "{area:17044}: Töte diese, wenn sie dir begegnen",
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise · {quest:96261} The Broodmother · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{npc:264082} (30, elite) at the north end of {area:17044} is for a group doing {quest:96261}, and her {item:273658} starts {quest:96294}."] = "{npc:264082} (30, Elite) am Nordende von {area:17044} ist für eine Gruppe, die {quest:96261} macht, und ihr {item:273658} startet {quest:96294}.",
	-- {item:273181} Crystalline Silk
	-- plural, as words: Gloomrise Spinners = {npc:264081} Gloomrise Spinner
	["{item:273181}, from Gloomrise Spinners"] = "{item:273181}, von Spinnern der Düsteranhöhe",
	-- plural, as words: Gloomrise Toxin Samples = {item:273001} Gloomrise Toxin Sample · Gnawed Corpses = {npc:264096} Gnawed Corpse
	["Gloomrise Toxin Samples, from the Gnawed Corpses"] = "Toxinproben der Düsteranhöhe, von den Angenagten Leichnamen",

	-- Step 47: The Earthen Ring
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother · {quest:96259} Defending the Dead
	["{npc:259118} offers {quest:96261} only once {quest:96259} is handed in."] = "{npc:259118} bietet {quest:96261} erst an, wenn {quest:96259} abgegeben ist.",

	-- Step 49: Broodmother Valraxx
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{npc:264082} sits at the north end of {area:17044}; her {item:273658} starts {quest:96294}. {npc:264082} is elite: grouping up is advised."] = "{npc:264082} sitzt am Nordende von {area:17044}; ihr {item:273658} startet {quest:96294}. {npc:264082} ist Elite: Eine Gruppe wird empfohlen.",
	-- {item:273658} Bloody Parchment · {npc:264082} Broodmother Valraxx
	["{item:273658}, from {npc:264082}: it does not drop for everyone"] = "{item:273658}, von {npc:264082}: Es fällt nicht für jeden",

	-- Step 50: The Earthen Ring
	-- {zone:1456} Thunder Bluff · {area:378} Camp Taurajo
	["Back south to the camp, then up into {zone:1456} for the flight to {area:378}."] = "Zurück nach Süden zum Lager, dann hinauf nach {zone:1456} für den Flug nach {area:378}.",

	-- Step 51: Class trainer
	["Class trainer"] = "Klassenlehrer",

	-- Step 52: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:2995} Tal
	["{npc:3419} stands in the {area:2197}, the caves under {area:1640}, west of {npc:2995}."] = "{npc:3419} steht in {area:2197}, den Höhlen unter {area:1640}, westlich von {npc:2995}.",

	-- Step 53: Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["{zone:1456}'s central rise"] = "Mittlere Anhöhe von {zone:1456}",

	-- Step 54: Thunder Bluff
	-- {area:1638} Thunder Bluff · {npc:2995} Tal
	["Into {area:1638} by a lift: {npc:2995}, the wind rider master, stands on the central rise. Take his flight path if you don't know it yet."] = "Mit einem Aufzug nach {area:1638}: {npc:2995}, der Windreitermeister, steht auf der mittleren Anhöhe. Nimm seine Flugroute mit, wenn du sie noch nicht kennst.",
	-- {npc:3057} Cairne Bloodhoof · {area:1638} Thunder Bluff · {quest:93739} Exploring the Horde
	["Speak with {npc:3057}, in {area:1638}: {quest:93739}"] = "Sprich mit {npc:3057} in {area:1638}: {quest:93739}",
	-- {npc:3057} Cairne Bloodhoof
	["Talk to {npc:3057}"] = "Sprich mit {npc:3057}",

	-- Step 55: Zangen Stonehoof
	-- {npc:4721} Zangen Stonehoof · {npc:2995} Tal
	["{npc:4721} stands a short walk east of {npc:2995}."] = "{npc:4721} steht ein kurzes Stück östlich von {npc:2995}.",
	-- {npc:4721} Zangen Stonehoof · {npc:4722} Rau Cliffrunner · {area:484} Freewind Post
	["{npc:4721}: {npc:4722} at {area:484}, later in this guide"] = "{npc:4721}: {npc:4722} am {area:484}, später in diesem Guide",

	-- Step 56: Zangen Stonehoof
	-- {npc:4721} Zangen Stonehoof · {quest:1195} The Sacred Flame · {npc:2995} Tal
	["The phial is already with {npc:4721}: take {quest:1195} from him, a short walk east of {npc:2995}."] = "Das Amphorak ist bereits bei {npc:4721}: nimm {quest:1195} von ihm, einen kurzen Spaziergang östlich von {npc:2995}.",

	-- Step 57: Tah Winterhoof
	-- {npc:3024} Tah Winterhoof · {npc:4721} Zangen Stonehoof · {npc:2995} Tal
	["{npc:3024} stands beside {npc:4721}, east of {npc:2995}."] = "{npc:3024} steht neben {npc:4721}, östlich von {npc:2995}.",

	-- Step 58: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "Wenn du schon hier bist: Lerne {spell:199} bei {npc:11869} (10 Silber); Zweihandwaffen lassen einen Krieger am schnellsten leveln.",

	-- Step 59: Melor Stonehoof
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1131} Steelsnap · {zone:1441} Thousand Needles · {area:2237} Whitereach Post
	["{npc:3441} stands on {area:1641}, the southern rise, beside the hunter trainers: {quest:1131} prowls the far north-west of {zone:1441}, beyond {area:2237}, later in this guide."] = "{npc:3441} steht auf {area:1641}, der südlichen Anhöhe, neben den Jägerlehrern: {quest:1131} streift durch den äußersten Nordwesten von {zone:1441}, jenseits von {area:2237}, später in diesem Guide.",

	-- Step 60: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "Flieg nach {area:378}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Flugmeister von {zone:1456}",

	-- Step 61: Tatternack Steelforge
	-- {npc:3433} Tatternack Steelforge · {area:2237} Whitereach Post
	["{npc:3433} works at his forge a few steps from the flight master: his ore sample comes from the Gravelsnout kobolds west of {area:2237}, later in this guide."] = "{npc:3433} arbeitet an seiner Schmiede ein paar Schritte vom Flugmeister entfernt: seine Erzprobe stammt von den Gravelsnout-Kobolden westlich von {area:2237}, später in diesem Guide.",

	-- Step 62: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo · {area:485} Great Lift
	["{npc:5899}'s hut stands on the ridge above the quilboar watering hole south of {area:378}, on the road to the {area:485}."] = "Die Hütte von {npc:5899} steht auf dem Kamm über der Tränke der Stacheleber südlich von {area:378}, an der Straße zum {area:485}.",
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["for {npc:5901}, south of {area:392}: next guide"] = "für {npc:5901}, südlich von {area:392}: nächster Guide",

	-- Step 63: Feegly the Exiled
	-- {area:485} Great Lift · {npc:3421} Feegly the Exiled · {area:359} Bael Modan · {item:5038} Tear of the Moons · {object:3646} General Twinbraid's Strongbox · {area:2157} Bael'dun Keep
	["Just east of the road to the {area:485}, {npc:3421} camps south of {area:359}: his {item:5038} sits in {object:3646} inside {area:2157}."] = "",

	-- Step 64: The Tear of the Moons
	-- {area:2157} Bael'dun Keep · {npc:3414} General Twinbraid
	["Inside {area:2157}'s central hall, {npc:3414} (30) stands beside his Strongbox. Clear the nearby Officers (26) and Riflemen (24-25) first, then fight Twinbraid alone and loot the Strongbox."] = "",
	-- {item:5038} Tear of the Moons · {object:3646} General Twinbraid's Strongbox
	["{item:5038}, from {object:3646}"] = "",

	-- Step 65: Feegly the Exiled
	-- {npc:3421} Feegly the Exiled · {area:485} Great Lift
	["Back south to {npc:3421}, then head west to the {area:485}."] = "",

	-- Step 66: Great Lift
	-- {npc:12576} Grish Longrunner · {npc:10079} Brave Moonhorn · {area:485} Great Lift · {area:484} Freewind Post
	["{npc:12576} and {npc:10079} wait at the top of the {area:485}: Maggran's letter is for {npc:12576}, and Moonhorn's message goes down to {area:484} with you."] = "{npc:12576} und {npc:10079} warten oben am {area:485}: Maggrans Brief ist für {npc:12576}, und Moonhorns Nachricht nimmst du mit hinunter zum {area:484}.",
	-- {npc:10079} Brave Moonhorn · {npc:10537} Cliffwatcher Longhorn · {area:484} Freewind Post
	["{npc:10079}, at the top of the lift: {npc:10537} at {area:484}"] = "{npc:10079}, oben am Aufzug: {npc:10537} am {area:484}",

	-- Step 67: Freewind Post's lift
	-- {area:484} Freewind Post
	["{area:484}'s lift"] = "Der Aufzug von {area:484}",

	-- Step 68: Freewind Post
	-- {area:484} Freewind Post
	["Ride the lift down, then follow the road east through the canyons to {area:484}, a Tauren village on top of the mesas. Its lift is on the north side."] = "Fahr mit dem Aufzug hinunter und folge dann der Straße nach Osten durch die Schluchten zum {area:484}, einem Taurendorf oben auf den Tafelbergen. Sein Aufzug ist auf der Nordseite.",
	-- {npc:10377} Elu
	["{npc:10377}, by the wind rider master"] = "{npc:10377}, beim Windreitermeister",
	-- {npc:10537} Cliffwatcher Longhorn
	["The Wanted poster beside {npc:10537}"] = "Der Steckbrief neben {npc:10537}",
	-- {npc:4877} Jandia · {area:2237} Whitereach Post
	["{npc:4877}'s two harpy quests come on the next Freewind stop; their den is on the way back from {area:2237}."] = "{npc:4877}s zwei Harpyien-Quests kommen beim nächsten Freewind-Stopp; ihre Höhle liegt auf dem Rückweg von {area:2237}.",

	-- Step 69: Rau Cliffrunner
	-- {npc:4722} Rau Cliffrunner · {area:484} Freewind Post · {npc:4721} Zangen Stonehoof
	["{npc:4722} stands in {area:484}: {npc:4721}'s filled phial is for him."] = "{npc:4722} steht am {area:484}: Die gefüllte Phiole von {npc:4721} ist für ihn.",
	-- {npc:4722} Rau Cliffrunner · {object:20807} Ancient Brazier · {area:1557} Splithoof Hold
	["{npc:4722}: the {object:20807} in {area:1557}, among the Galak camps"] = "{npc:4722}: die {object:20807} in {area:1557}, zwischen den Lagern der Galak",

	-- Step 70: Alien Egg
	["Take the lift down. The egg lies in a nest on the canyon floor in one of three spots: south-east of the mesas (52.3,55.2), east (56.4,50.4) or south-west (37.6,56.1)."] = "Fahr mit dem Aufzug hinunter. Das Ei liegt in einem Nest am Schluchtboden an einer von drei Stellen: südöstlich der Tafelberge (52.3,55.2), östlich (56.4,50.4) oder südwestlich (37.6,56.1).",

	-- Step 71: Galak centaurs
	["Galak centaurs"] = "Zentauren der Galak",
	-- {npc:10617} Galak Messenger · {area:2237} Whitereach Post · {npc:216463} Ailgrha Splittusk
	-- plural, as words: Ravaging Tempests = {npc:216474} Ravaging Tempest
	["The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone {npc:10617} walks a long path between the camps: if you meet him, kill him, his note starts a quest for {area:2237}. Don't wait for him. Careful: storm elementals roam the canyon floor around the camps: Stormheart (30), the Ravaging Tempests (40) and {npc:216463} (38), all elite. Keep clear of them."] = "Die Lager der Galak füllen die Schlucht nördlich vom Freiwindposten; Späher, Zänker und Windhetzerinnen der Galak teilen sich jedes Lager. Ein einzelner {npc:10617} läuft einen langen Weg zwischen den Lagern: Triffst du ihn, töte ihn, seine Notiz startet eine Quest für den {area:2237}. Warte nicht auf ihn. Vorsicht: Sturmelementare streifen über den Schluchtboden um die Lager: Stormheart (30), die Ravaging Tempests (40) und {npc:216463} (38), alle Elite. Halte dich von ihnen fern.",
	-- {npc:10617} Galak Messenger · {quest:4881} Assassination Plot
	["{npc:10617}'s {quest:4881}, if you meet him"] = "{quest:4881} von {npc:10617}, falls du ihm begegnest",

	-- Step 72: Splithoof Hold
	-- {area:1557} Splithoof Hold · {object:20807} Ancient Brazier · {item:5868} Filled Etched Phial · {item:5869} Cloven Hoof · {npc:2986} Dorn Plainstalker
	-- plural, as words: Galak Flame Guards = {npc:7404} Galak Flame Guard
	["A short walk north of the Galak camps, the cave of {area:1557} leads down to its deepest chamber, where the {object:20807} burns. Use the {item:5868} on it, then loot the {item:5869} at once: the flame only stays out briefly, and if it relights the phial is gone. Then east to {npc:2986}'s mesa.\nCareful: Two Galak Flame Guards (30) stand by the brazier and a centaur guard walks the cave: pull them away one at a time before you douse the flame."] = "Ein kurzes Stück nördlich der Lager der Galak führt die Höhle von {area:1557} hinab in ihre tiefste Kammer, wo die {object:20807} brennt. Benutze die {item:5868} daran und plündere dann sofort den {item:5869}: Die Flamme bleibt nur kurz aus, und wenn sie wieder auflodert, ist die Phiole verloren. Dann nach Osten zum Tafelberg von {npc:2986}.\nVorsicht: Zwei Flammenwachen der Galak (30) stehen bei der Kohlenpfanne und eine Zentaurenwache läuft durch die Höhle: Zieh sie einzeln weg, bevor du die Flamme löschst.",
	-- {item:5868} Filled Etched Phial · {object:20807} Ancient Brazier
	["{item:5868}, at the {object:20807}"] = "{item:5868}, an der {object:20807}",
	-- {item:5869} Cloven Hoof · {object:20807} Ancient Brazier
	["{item:5869}, from the {object:20807}"] = "{item:5869}, von der {object:20807}",

	-- Step 73: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {quest:1149} Test of Faith
	["{npc:2986} stands on a mesa top east of the Galak camps. Taking his {quest:1149} puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death."] = "{npc:2986} steht auf einem Mesatop östlich der Galak-Lager. {quest:1149} zu nehmen bringt dich auf eine hohe Klippe weit im Westen: Folge dem Steinpfad bis zum Ende der Holzplanken und spring dort ab, und du landest sicher. Springst du von irgendwoanders, stürzt du in den Tod.",
	-- {npc:2986} Dorn Plainstalker
	["{npc:2986}, below ground"] = "{npc:2986}, unter Tage",
	["the end of the planks"] = "Das Ende der Planken",
	-- {npc:2986} Dorn Plainstalker · {npc:4490} Grenka Bloodscreech
	["{npc:2986}: {npc:4490}, in the harpy den west of the post"] = "{npc:2986}: {npc:4490}, im Harpyienbau westlich des Postens",
	-- {quest:1150} Test of Endurance · {npc:4490} Grenka Bloodscreech
	["{quest:1150} ({npc:4490}, 31) waits for the next Freewind visit, at about 30: keep it."] = "{quest:1150} ({npc:4490}, 31) wartet auf den nächsten Besuch in Freiwindposten, etwa auf Stufe 30: Behalte sie.",

	-- Step 74: Freewind Post
	-- {npc:11116} Innkeeper Abeqwa · {npc:4877} Jandia
	["{npc:11116}, beside {npc:4877}"] = "{npc:11116}, neben {npc:4877}",
	-- {npc:4877} Jandia · {area:487} Roguefeather Den
	["{npc:4877}, inside the inn: {area:487}, south-west of the post, on the way back from Whitereach"] = "{npc:4877}, im Gasthaus: {area:487}, südwestlich des Postens, auf dem Weg zurück von Whitereach",

	-- Step 76: Darkcloud Pinnacle
	-- {area:2097} Darkcloud Pinnacle
	-- plural, as words: Document Chests = {object:176344} Document Chest
	["West of Freewind, the Grimtotem camps below {area:2097}. The Secret Notes are in Document Chests at the south-east, south-west and north-west camps."] = "Westlich vom Freiwindposten liegen die Lager der Grimmtotem unterhalb vom {area:2097}. Die Geheimnotizen liegen in Dokumententruhen im südöstlichen, südwestlichen und nordwestlichen Lager.",
	-- {object:176344} Document Chest
	["{object:176344}, south-east camp"] = "{object:176344}, südöstliches Lager",
	-- {object:176344} Document Chest
	["{object:176344}, south-west camp"] = "{object:176344}, südwestliches Lager",
	-- {object:176344} Document Chest
	["{object:176344}, north-west camp"] = "{object:176344}, nordwestliches Lager",

	-- Step 77: Level 28
	["Level 28"] = "Stufe 28",
	-- {npc:10646} Lakota Windsong · {area:2797} Blackfathom Deeps
	["Short of 28? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to {npc:10646}. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "Noch nicht Stufe 28? Die Grimmtotem um diese Lager (25-28) haben die richtige Stufe: Töte noch ein paar, bevor du zu {npc:10646} hinaufsteigst. Danach überspringt sich dieser Schritt. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:2797}.",
	-- {area:2097} Darkcloud Pinnacle
	["Grimtotem camps below {area:2097}"] = "Lager der Grimmtotem unterhalb von {area:2097}",
	-- {npc:10759} Grimtotem Stomper
	["grind on {npc:10759}"] = "grinde an {npc:10759}",

	-- Step 78: Lakota Windsong
	-- {area:485} Great Lift · {area:2097} Darkcloud Pinnacle · {npc:10896} Arnak Grimtotem
	["{area:485} detour warning: the arrow may miss the path up {area:2097}. If you are on the canyon floor, follow the path and rope bridges up {area:2097}. {npc:10896} (29) stands among his guards there: clear the guards, then {npc:10896}."] = "{area:485} Umgehungswarnung: Der Pfeil hat die Wegstiege nach {area:2097} übersehen. Wenn du auf der Canyon-Böden stehst, folge dem Pfad und nutze die Seilbrücken nach {area:2097}. {npc:10896} (29) steht unter seinen Wächtern: kläre die Wächter, dann {npc:10896}.",

	-- Step 79: Escort Lakota Windsong
	-- {npc:10646} Lakota Windsong
	["Escort {npc:10646}"] = "Begleite {npc:10646}",
	-- {npc:10646} Lakota Windsong · {npc:10896} Arnak Grimtotem
	["{npc:10646} is held captive beside where {npc:10896} stood: free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "{npc:10646} ist gefangen gehalten neben dem Platz, wo {npc:10896} stand: Befreie sie und bewache sie auf dem Abstieg nach unten; Grimtotem-Häscher greifen dich auf dem Weg an.",

	-- Step 80: Highperch
	-- {area:482} Highperch
	-- plural, as words: Highperch Patriarchs = {npc:4110} Highperch Patriarch
	["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them."] = "Westlich des Weißgipfelpostens nisten die Wyvern an den Klippen von {area:482}; die Eier liegen in den Nestern.\nVorsicht: Wyvern der Stufe 28-29 fliegen über dich hinweg und können ohne Vorwarnung gezogen werden. Eine Gruppe von drei Wyvern kann dich überfallen, sobald du den ersten Pfeiler unten passierst. Patriarchen (30-31) und der seltene Herzreißer (32) nisten hier auch: Geh um sie herum.",

	-- Step 81: Escort Pao'ka Swiftmountain
	-- {npc:10427} Pao'ka Swiftmountain
	["Escort {npc:10427}"] = "Begleite {npc:10427}",
	-- {npc:10427} Pao'ka Swiftmountain · {area:2237} Whitereach Post
	["{npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}."] = "{npc:10427} wartet auf der östlichen Seite der Nestgelände: Befreie ihn und bewache ihn auf dem Rückweg nach {area:2237}.",

	-- Step 82: Whitereach Post
	-- {npc:10428} Motega Firemane · {item:12732} Incendia Agave · {area:2097} Darkcloud Pinnacle
	["{npc:10428}: the {item:12732} grows among the Grimtotem camps below {area:2097}, on the way back east"] = "{npc:10428}: {item:12732} wächst zwischen den Grimmtotem-Lagern unterhalb von {area:2097}, auf dem Weg zurück nach Osten",

	-- Step 83: Kanati Greycloud
	-- {npc:10617} Galak Messenger · {npc:10638} Kanati Greycloud · {area:2237} Whitereach Post
	["Only if the {npc:10617} dropped his plot for you: {npc:10638} stands at {area:2237}."] = "Nur wenn {npc:10617} dir seinen Plan hinterlassen hat: {npc:10638} steht bei {area:2237}.",

	-- Step 85: Hypercapacitor Gizmo
	-- {npc:10992} Enraged Panther
	["The {npc:10992} is a level 30 elite. Most classes can solo it at level 32, but some may need a group."] = "Der {npc:10992} ist eine Elite der Stufe 30. Die meisten Klassen können ihn auf Stufe 32 solo besiegen, manche brauchen vielleicht eine Gruppe.",

	-- Step 86: Whitereach Post
	-- {npc:10720} Galak Assassin · {npc:10638} Kanati Greycloud
	["Kill the {npc:10720} that comes for {npc:10638}"] = "Töte den {npc:10720}, der für {npc:10638} kommt",

	-- Step 89: Gravelsnout kobolds and Steelsnap
	-- {quest:1131} Steelsnap
	["Gravelsnout kobolds and {quest:1131}"] = "Gravelsnout-Kobolde und {quest:1131}",
	-- {quest:1131} Steelsnap · {npc:3441} Melor Stonehoof
	-- plural, as words: Gravelsnout Diggers = {npc:4113} Gravelsnout Digger · Pesterhide Snarlers = {npc:4249} Pesterhide Snarler
	["North-west of Whitereach Post the Gravelsnout Diggers and Surveyors dig in the far western hills; one of them drops the ore sample. {quest:1131}, a lone hyena, prowls the same hills with the Pesterhide Snarlers: his rib is {npc:3441}'s.\nCareful: {quest:1131} is level 30 and the kobolds 28-29: pull them one at a time."] = "Nordwestlich von Whitereach Post graben die Buddler der Bruchschnauzen und Surveyors in den ganz westlichen Hügeln; einer von ihnen lässt die Erzprobe fallen. {quest:1131}, eine einsame Hyäne, streift mit den Pestfleckenkläffern durch dieselben Hügel: seine Rippe gehört {npc:3441}.\nVorsicht: {quest:1131} ist Stufe 30 und die Kobolde 28-29: ziehe sie einzeln.",
	-- plural, as words: Gravelsnout Diggers = {npc:4113} Gravelsnout Digger
	["Ore Sample, from the Gravelsnout Diggers and Surveyors"] = "Erzprobe, von den Buddlern der Bruchschnauzen und Surveyors",

	-- Step 90: Incendia Agave
	-- {area:2237} Whitereach Post · {item:12732} Incendia Agave · {area:2097} Darkcloud Pinnacle · {npc:216463} Ailgrha Splittusk
	["Back east past {area:2237}: the {item:12732} grows on the ground along the north-western edge of the Grimtotem camps below {area:2097}. Stay along these four north-western plants and let them respawn rather than pushing east.\nCareful: the Ravaging elementals (38-40) and {npc:216463} (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them."] = "",

	-- Step 91: Roguefeather Den
	-- {area:487} Roguefeather Den · {npc:4877} Jandia · {npc:4490} Grenka Bloodscreech · {npc:2986} Dorn Plainstalker · {quest:1150} Test of Endurance
	["South of Darkcloud Pinnacle the Screeching harpies hold {area:487}; {npc:4877}'s stolen supplies lie on the ground around it.\nCareful: the harpies (28-29) stand in packs and the Windcallers cast from range: pull at the edge. {npc:4490} (31) waits deeper in the den: leave her for {npc:2986}'s {quest:1150} at about 30, in the next guide."] = "Südlich von Darkcloud Pinnacle halten die Schreienden Harpyien {area:487}; {npc:4877}s gestohlene Vorräte liegen auf dem Boden ringsum.\nVorsicht: Die Harpyien (28-29) stehen in Rudeln und die Windruferinnen wirken aus der Ferne: Ziehe am Rand. {npc:4490} (31) wartet tiefer in der Höhle: Heb sie dir für {npc:2986}s {quest:1150} mit etwa 30 im nächsten Guide auf.",
	-- {quest:98069} Stolen Freewind Supplies
	["{quest:98069}, on the ground around the den"] = "{quest:98069}, auf dem Boden um die Höhle",

	-- Step 92: Freewind Post
	-- {area:484} Freewind Post
	["Back east to {area:484}."] = "Zurück nach Osten zum {area:484}.",
	-- {npc:10645} Thalia Amberhide
	["{npc:10645}, inside"] = "{npc:10645}, drinnen",
	-- {npc:4877} Jandia
	["{npc:4877}, inside the inn"] = "{npc:4877}, im Gasthaus",
	-- {npc:2986} Dorn Plainstalker · {quest:1150} Test of Endurance
	["Keep {npc:2986}'s {quest:1150}: Grenka comes with the next Freewind visit, at about 30."] = "Behalte {npc:2986}s {quest:1150}: Grenka kommt mit dem nächsten Freewind-Besuch, bei etwa Stufe 30.",

	-- Step 93: Fly to Thunder Bluff
	-- {area:484} Freewind Post
	["{area:484} flight master"] = "Flugmeister von {area:484}",

	-- Step 94: Melor Stonehoof
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1131} Steelsnap · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441} on {area:1641} takes {quest:1131}'s rib and offers {quest:1136} (killed in {zone:1416} on 30-40/05)."] = "",
	-- {npc:3441} Melor Stonehoof · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441}: {quest:1136}, in {zone:1416}"] = "",

	-- Step 95: Magatha Grimtotem
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {area:2097} Darkcloud Pinnacle
	["{npc:4046} stands on the {area:1639}, east across the bridges. Her next quest, Arikara, goes back to {area:2097} and Whitereach: leave it, the route does not go back there."] = "{npc:4046} steht auf dem {area:1639}, östlich hinter den Brücken. Ihre nächste Quest, Arikara, geht zurück nach {area:2097} und Whitereach: Lass sie, die Route geht nicht dorthin zurück.",

	-- Step 96: Fly to Splintertree Post
	-- {area:431} Splintertree Post
	["Fly to {area:431}"] = "Flieg nach {area:431}",
	-- {area:431} Splintertree Post · {quest:6383} The Ashenvale Hunt · {quest:2} Sharptalon's Claw · {quest:247} The Hunt Completed · {area:378} Camp Taurajo
	["Now at level 30, fly to {area:431} to finish {quest:6383} ({quest:2} and {quest:247}, 5,500 XP together) before heading to {area:378}."] = "",

	-- Step 97: Sharptalon
	-- {npc:12676} Sharptalon · {area:431} Splintertree Post · {quest:2} Sharptalon's Claw
	["{npc:12676} (level 31) prowls the woods south-east of the Warsong lumber camp, a short walk south of {area:431}. Pull her alone away from the Outrunners, loot her claw and accept {quest:2}."] = "",

	-- Step 98: Fly to Splintertree Post: Sharptalon's Claw
	-- {area:431} Splintertree Post · {quest:2} Sharptalon's Claw
	["Fly to {area:431}: {quest:2}"] = "",
	-- {quest:2} Sharptalon's Claw · {area:431} Splintertree Post · {npc:12696} Senani Thunderheart
	["You already carry {quest:2}: fly to {area:431} to turn it in to {npc:12696}."] = "",

	-- Step 99: Splintertree Post
	-- {npc:12696} Senani Thunderheart
	["Back north to {npc:12696} beside the Splintertree flight master for both final hunt hand-ins."] = "",

	-- Step 100: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo · {quest:1153} A New Ore Sample
	["Fly to {area:378} to hand in {quest:1153} beside the flight master."] = "",

	-- Step 101: Tatternack Steelforge
	-- {npc:3433} Tatternack Steelforge
	["{npc:3433} takes the ore sample beside the flight master. The next guide flies on from here."] = "{npc:3433} nimmt die Erzprobe beim Flugmeister entgegen. Der nächste Guide fliegt von hier weiter.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east past {area:2237} to {area:484}."] = "Zurück nach Osten an {area:2237} vorbei zum {area:484}.",
	-- ["Back east past {area:2237}: the {item:12732} grows on the ground among the Grimtotem camps below {area:2097}. Start with the three plants close together at the camps' north-western edge, where the arrow points, and stay on that side; the agave comes back while you work.\nCareful: the Ravaging elementals (38-40) and {npc:216463} (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them."] = "Zurück nach Osten an {area:2237} vorbei: der {item:12732} wächst auf dem Boden zwischen den Grimmtotem-Lagern unterhalb von {area:2097}. Fang mit den drei dicht beieinander stehenden Pflanzen am nordwestlichen Rand der Lager an, wo der Pfeil hinzeigt, und bleib auf dieser Seite; die Agave wächst während der Arbeit nach.\nVorsicht: Die Verwüstenden Elementare (38-40) und {npc:216463} (38, Elite) halten das Gelände südlich und östlich der Lager, ab etwa 36,35: folge der Agave nicht über sie hinaus.",
	-- ["Back east to {area:484}: it lies on the way from {area:487} to {npc:2986}'s mesa."] = "Zurück nach Osten nach {area:484}: Es liegt auf dem Weg von {area:487} zur Mesa von {npc:2986}.",
	-- ["Back south-west to {area:421}. Befouled Water Elementals drift around its shores; the gazebo stands on the island, overlooking the Alliance outpost."] = "Zurück nach Südwesten zum {area:421}. Beschmutzte Wasserelementare treiben an seinen Ufern; der Pavillon steht auf der Insel mit Blick auf den Außenposten der Allianz.",
	-- ["Back to Zoram'gar from the ruins before heading east for good."] = "Zurück nach Zoram'gar von den Ruinen, bevor du endgültig nach Osten gehst.",
	-- ["Back to {area:484}. The {area:2240}'s quests come with the next visit to the {area:439}, at 33."] = "Zurück nach {area:484}. Die Quests von {area:2240} kommen mit dem nächsten Besuch in den {area:439}, bei 33.",
	-- ["Back west to Zoram'gar before heading east for good."] = "Zurück nach Westen nach Zoram'gar, bevor es endgültig nach Osten geht.",
	-- ["Climb the path to the top of {area:2097}. {npc:10646} is held captive beside {npc:10896} (29): clear the guards and {npc:10896} first, then free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "Steig den Pfad hinauf auf den {area:2097}. {npc:10646} wird neben {npc:10896} (29) gefangen gehalten: Besiege zuerst die Wachen und {npc:10896}, befreie sie dann und beschütze sie auf dem Weg hinunter; unterwegs greifen dich Grimmtotem aus dem Hinterhalt an.",
	-- ["Crossroads flight master"] = "Flugmeister im Wegekreuz",
	-- ["East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to {area:2897}. If your hearthstone is ready, hearth to {area:378} and fly from there instead."] = "Nach Osten die Straße entlang von Seereths Lager zum Windreitermeister im Wegekreuz, und flieg nach {area:2897}. Ist dein Ruhestein bereit, kehr stattdessen nach {area:378} zurück und flieg von dort.",
	-- ["East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to {area:2897}. Keep your hearthstone: {area:431}'s bind later in this guide saves more."] = "Nach Osten die Straße entlang von Seereths Lager zum Windreitermeister im Wegekreuz, und flieg nach {area:2897}. Spar dir deinen Ruhestein: Das Binden in {area:431} später in diesem Guide spart mehr.",
	-- ["East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold."] = "Östlich von Zoram'gar bevölkern die Furbolgs der Distelfelle das Dorf und die Hügel um ihre Höhle.",
	-- ["Fly from {area:392} to {area:2897} on the {zone:1440} coast."] = "Flieg von {area:392} zum {area:2897} an der Küste von {zone:1440}.",
	-- ["Fly from {zone:1456} to {area:378} and take the road south to the {area:1718} at the bottom of the {zone:1413}."] = "Flieg von {zone:1456} nach {area:378} und nimm die Straße nach Süden zum Aufzug ({area:1718}) ganz im Süden des {zone:1413}s.",
	-- ["Fly from {zone:1456} to {area:378}. {npc:5899}'s hut stands on the ridge above the quilboar watering hole south of the camp, on the road to the {area:1718}."] = "Flieg von {zone:1456} nach {area:378}. Die Hütte von {npc:5899} steht auf dem Kamm über dem Wasserloch der Stacheleber südlich des Lagers, an der Straße zum Aufzug ({area:1718}).",
	-- ["Fly to {area:1638} if you know the flight path. If not, fly to {area:378}, head west into {area:215} past {area:222} to {area:1638} and take its flight path from {npc:2995} on the central rise."] = "Flieg nach {area:1638}, wenn du den Flugpunkt kennst. Sonst flieg nach {area:378}, geh nach Westen in {area:215} an {area:222} vorbei nach {area:1638} und nimm seinen Flugpunkt bei {npc:2995} auf der mittleren Anhöhe.",
	-- ["Fly to {area:1638} if you know the flight path. If not, fly to {area:378}, head west into {zone:1412} past {area:222} to {area:1638} and take its flight path from {npc:2995} on the central rise."] = "Flieg nach {area:1638}, wenn du den Flugpunkt kennst. Sonst flieg nach {area:378}, geh nach Westen in {zone:1412} an {area:222} vorbei nach {area:1638} und nimm seinen Flugpunkt bei {npc:2995} auf der mittleren Anhöhe.",
	-- ["Fly to {area:1638} if you know the flight path. If not, fly to {area:378}, ride west into {zone:1412} past {area:222} to {area:1638} and take its flight path from {npc:2995} on the central rise."] = "Flieg nach {area:1638}, wenn du die Flugroute kennst. Wenn nicht, flieg nach {area:378}, reite nach Westen nach {zone:1412} an {area:222} vorbei bis {area:1638} und hol dir die Flugroute bei {npc:2995} auf der mittleren Anhöhe.",
	-- ["Follow the canyon east out of the mesas onto the salt flats. The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "Folge der Schlucht nach Osten aus den Tafelbergen hinaus auf die Salzebenen. Die Goblins und Gnome der {area:2240} sind neutral und geben beiden Fraktionen Quests.",
	-- ["Follow the canyon west to {area:2237}."] = "Folge der Schlucht nach Westen zum {area:2237}.",
	-- ["Gazebo"] = "Pavillon",
	-- ["Grimtotem camps"] = "Lager der Grimmtotem",
	-- ["His crate is for Stranglethorn, later on the route"] = "Seine Kiste ist fürs Schlingendorntal, später auf der Route",
	-- ["If you skipped {quest:5151} and are still short of 29.49, kill harpies here first: {area:487} is your next stop anyway. The Screeching Harpies (28-29) at its edge are at your level; the Roguefeathers and Windcallers (29-30) inside hit harder. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "Wenn du {quest:5151} übersprungen hast und noch nicht bei 29,49 bist, töte hier zuerst Harpyien: {area:487} ist ohnehin dein nächster Halt. Die Kreischenden Harpyien (28-29) an seinem Rand haben deine Stufe; die Wildfedern und Windruferinnen (29-30) drinnen schlagen härter zu. Danach überspringt sich dieser Schritt. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:2797}.",
	-- ["Inside the hold, Troll Chests lie along the tunnels. {npc:12818} is held deep inside: free him and protect him all the way out, then he runs home to {area:428}."] = "In der Höhle stehen Trolltruhen entlang der Tunnel. {npc:12818} wird tief drinnen festgehalten: Befreie ihn und beschütze ihn den ganzen Weg hinaus, dann läuft er heim nach {area:428}.",
	-- ["Inside the hold, Troll Chests lie along the tunnels. {npc:12818} is held deep inside: free him and protect him all the way out, then he runs home to {area:428}.\nCareful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where {npc:3987} roams."] = "In der Feste liegen Trollkisten entlang der Tunnel. {npc:12818} wird tief im Inneren festgehalten: Befreie ihn und beschütze ihn den ganzen Weg hinaus, dann rennt er heim nach {area:428}.\nVorsicht: Es gibt zwei geskriptete Hinterhalte, jeder aus drei Thistlefur (einem Schamanen, einem Pfadfinder und einem Rächer, Ursa oder Höhlenwächter): der erste, wenn du zur Gabelung des Tunnels in der Höhle zurückkommst, der zweite direkt hinter dem Tor, wo {npc:3987} umherzieht.",
	-- ["Keep {npc:4877}'s two harpy quests and {npc:2986}'s {quest:1150}: {area:487} comes with the next Freewind visit, at about 30, with the {area:2240}'s quests."] = "Behalte die zwei Harpyienquests von {npc:4877} und {quest:1150} von {npc:2986}: {area:487} kommt beim nächsten Besuch im Freiwindposten, etwa auf Stufe 30, zusammen mit den Quests der {area:2240}.",
	-- ["Level 28.9"] = "Stufe 28,9",
	-- ["Level 29"] = "Stufe 29",
	-- ["Level 29.49"] = "Stufe 29,49",
	-- ["Naga brazier"] = "Nagakohlenpfanne",
	-- ["North of the camp, spiders overrun the burial ground at {area:17044}. Use {npc:264074}'s {item:273015} on the Gnawed Corpses; the Spinners drop the {item:273181}. {npc:264082} (30, elite) sits at the north end: leave her unless you do {quest:96261} with a group; her {item:273658} starts {quest:96294}."] = "Nördlich des Lagers überrennen Spinnen die Grabstätte {area:17044}. Benutze den {item:273015} von {npc:264074} an den Angenagten Leichnamen; die Spinner lassen {item:273181} fallen. {npc:264082} (30, Elite) sitzt am Nordende: Lass sie in Ruhe, außer du machst {quest:96261} mit einer Gruppe; ihr {item:273658} startet {quest:96294}.",
	-- ["North up the road to {area:431} and {area:428} beside it."] = "Die Straße hinauf nach Norden zum {area:431} und nach {area:428} daneben.",
	-- ["North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "Nordwestlich vom Splintertreeposten lagern die Satyrn der Teufelshufe im Wald. Jeder Satyr kann Hörner fallen lassen. Vorsicht: Schurken und Schattenpirscher der Teufelshufe bewegen sich verstohlen und greifen ohne Vorwarnung in Kämpfe ein.",
	-- ["On the road south to the {area:485}, turn east into the {area:359} dig. {npc:3421} hides at its south edge. {object:3646} stands on the bottom floor of the dwarves' fortress, beside {npc:3414} (30) and his Officers (26): pull them to you one at a time."] = "Auf der Straße nach Süden zum {area:485} biege nach Osten in die Grabung {area:359} ab. {npc:3421} versteckt sich an ihrem Südrand. {object:3646} steht auf dem untersten Stockwerk der Festung der Zwerge, neben {npc:3414} (30) und seinen Offizieren (26): Zieh sie einzeln zu dir.",
	-- ["On the way back north-east to Splintertree: {npc:12676} prowls the woods south-east of the Warsong lumber camp."] = "Auf dem Rückweg nach Nordosten zum Splintertreeposten: {npc:12676} streift durch die Wälder südöstlich vom Holzfällerlager der Warsong.",
	-- ["Pesterhide Snarlers"] = "Pestfleckenkläffer",
	-- ["Shadumbra"] = "Schattumbra",
	-- ["Sharptalon"] = "Scharfkralle",
	-- ["Short of 28.9? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to {npc:10646}. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "Noch nicht bei 28,9? Die Grimmtotem um diese Lager (25-28) haben die richtige Stufe: Töte noch ein paar, bevor du zu {npc:10646} hinaufsteigst. Danach überspringt sich dieser Schritt. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:2797}.",
	-- ["South of Darkcloud, the harpies of {area:487}. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her. The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s."] = "Südlich vom Düsterwolkengipfel: die Harpyien im {area:487}. {npc:4490} (31) läuft zwischen ihnen umher: Dünn die Harpyien um sie aus, bevor du sie pullst. Die Kreischenden Harpyien, Wildfedern und Windruferinnen dort sind für {npc:4877}.",
	-- ["South of Darkcloud, the harpies of {area:487}. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her. The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s; her {quest:98069} lie on the ground along the foot of the cliff and in the cave up on top."] = "Südlich von Darkcloud die Harpyien von {area:487}. {npc:4490} (31) läuft unter ihnen umher: Dünne die Harpyien um sie aus, bevor du sie ziehst. Die Kreischenden Harpyien, Roguefeathers und Windruferinnen dort gehören zu {npc:4877}; ihre {quest:98069} liegen am Fuß der Klippe auf dem Boden und in der Höhle oben.",
	-- ["Take a lift down from {zone:1456}. The Earthen Ring camp stands north of the bluffs: {npc:264074}, {npc:264072} and {npc:259118}."] = "Fahr mit einem Aufzug von {zone:1456} hinunter. Das Lager des Irdenen Rings steht nördlich der Klippen: {npc:264074}, {npc:264072} und {npc:259118}.",
	-- ["The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone {npc:10617} walks between the camps: kill him when you meet him, his note starts a quest for {area:2237}."] = "Die Lager der Galak füllen die Schlucht nördlich vom Freiwindposten; Späher, Zänker und Windhetzerinnen der Galak teilen sich jedes Lager. Ein einzelner {npc:10617} läuft zwischen den Lagern: Töte ihn, wenn du ihn triffst, seine Notiz startet eine Quest für den {area:2237}.",
	-- ["The fountain stands in the middle of the {area:418}, where {npc:12678} roams: use the {item:7767} there."] = "Der Brunnen steht in der Mitte der {area:418}, wo {npc:12678} umherzieht: Benutze dort den {item:7767}.",
	-- ["The fountain stands in the middle of the {area:418}: use the {item:7767} there."] = "Der Brunnen steht mitten in den Ruinen ({area:418}): Benutze dort den {item:7767}.",
	-- ["The next guide flies on from here to the Crossroads and {zone:1454}."] = "Der nächste Guide fliegt von hier weiter zum Wegekreuz und nach {zone:1454}.",
	-- ["The next guide flies on from here to {zone:1454}."] = "Der nächste Guide fliegt von hier weiter nach {zone:1454}.",
	-- ["The next guide opens with Korran's The Swarm Grows at the Crossroads, offered from level 29. Short of 29? The Pesterhide Snarlers (28-29) prowl the canyon floor just north-west of {area:484}: kill them until level 29. Or, with a group, run the {area:2797} dungeon instead."] = "Der nächste Guide beginnt mit Korrans „Der Schwarm wächst“ am Wegekreuz, verfügbar ab Stufe 29. Noch keine 29? Die Pestfleckenkläffer (28-29) streifen über den Canyonboden direkt nordwestlich vom {area:484}: Töte sie bis Stufe 29. Oder geh mit einer Gruppe stattdessen in den Dungeon {area:2797}.",
	-- ["The night elf {quest:6503} (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them."] = "{quest:6503} (23-24), Nachtelfen, pirschen durch die Wälder südlich und südöstlich des Holzfällerlagers; sie sind getarnt, also halte nach ihnen Ausschau.",
	-- ["The salt flats"] = "Die Salzebenen",
	-- ["The {area:1718}"] = "{area:1718}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:10992} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone."] = "Dies sind Elite-Mobs: Eine Gruppe wird empfohlen, such dir Leute dafür. {npc:10992} ist ein Elite der Stufe 30: Die meisten Klassen schaffen ihn solo auf Stufe 32, aber vielleicht brauchst du Hilfe. Überspringe ihn, wenn du allein bist.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:10992} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Dies sind Elite-Mobs: Eine Gruppe wird empfohlen, such dir Leute dafür. {npc:10992} ist ein Elite der Stufe 30: Die meisten Klassen schaffen ihn solo auf Stufe 32, aber vielleicht brauchst du Hilfe. Überspringe ihn, wenn du allein bist: Die Route lässt dich die EP wieder grinden.",
	-- ["Thistlefur Hold"] = "Höhle der Distelfelle",
	-- ["Tideress"] = "Tideress",
	-- ["Ursangous"] = "Ursangus",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}."] = "Westlich vom Weißgipfelposten nisten die Flügeldrachen auf den Klippen ({area:482}); die Eier liegen in den Nestern. {npc:10427} wartet auf der Ostseite der Nistplätze: Befreie ihn und halte ihn auf dem Rückweg zum {area:2237} am Leben.",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom."] = "Westlich von Whitereach nisten die Wyvern an den Klippen von {area:482}; die Eier liegen in den Nestern. {npc:10427} wartet auf der Ostseite der Nistgründe: Befreie ihn und halte ihn auf dem Rückweg nach {area:2237} am Leben.\nVorsicht: Wyvern der Stufe 28-29 fliegen über dir und können ohne Vorwarnung gezogen werden. Eine Gruppe aus drei Wyvern kann dich überfallen, sobald du die erste Säule unten passierst.",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them."] = "Westlich vom Weißgipfelposten nisten die Flügeldrachen auf den Klippen ({area:482}); die Eier liegen in den Nestern. {npc:10427} wartet auf der Ostseite der Nistplätze: Befreie ihn und halte ihn auf dem Rückweg zum {area:2237} am Leben.\nVorsicht: Flügeldrachen der Stufe 28-29 fliegen über dir und können ohne Vorwarnung gezogen werden. Eine Gruppe aus drei Flügeldrachen kann dich überfallen, sobald du die erste Säule unten passierst. Steilhangpatriarchen (30-31) und der Rare Herzschlitzer (32) nisten hier ebenfalls: Zieh um sie herum.",
	-- ["grind on {npc:4100}"] = "grinde an {npc:4100}",
	-- ["grind on {npc:4249}"] = "grinde an {npc:4249}",
	-- ["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. Its portal is a little further along the tunnels you are in, past the Sapphires.\nInside: the {object:177964} lies under the water of the Moonshrine Ruins' pool, beneath the walkway (clear the crabs first): open it for the {item:16762}, and {quest:6922} comes; open the {item:16782} he drops for a quest for {npc:12736}. The Tide Priestesses sometimes drop a {item:16790}: open it for another quest for {npc:12736}. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, offers Blackfathom Villainy ({npc:4832}' head, for {npc:9087} on {zone:1456}'s {area:1639})."] = "{area:2797} ist ein Dungeon für eine Gruppe aus fünf Spielern, etwa Stufe 22 bis 30; ein kompletter Run dauert etwa eine Stunde. Das Portal liegt ein Stück weiter in den Tunneln, in denen du bist, hinter den Saphiren.\nDrinnen: {object:177964} liegt unter dem Wasser des Beckens der Moonshrine Ruins, unter dem Steg (räum zuerst die Krabben weg): Öffne ihn für {item:16762}, und {quest:6922} erscheint; öffne {item:16782}, die er fallen lässt, für eine Quest für {npc:12736}. Die Tide Priestesses lassen manchmal {item:16790} fallen: Öffne sie für eine weitere Quest für {npc:12736}. {npc:4787} bietet an einem Lagerfeuer in einem Unterwasser-Nebenraum von Ghamoo-ras Raum Blackfathom Villainy an (den Kopf von {npc:4832}, für {npc:9087} auf der {area:1639} in {zone:1456}).",
	-- ["{area:483}: kill these as you meet them"] = "{area:483}: Töte diese, wenn sie dir begegnen",
	-- ["{area:485} detour warning: the arrow may miss the path up {area:2097}. If you are on the canyon floor, follow the path and rope bridges up {area:2097}. {npc:10646} is held captive beside {npc:10896} (29): clear the guards and {npc:10896} first, then free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "Warnung zum Umweg über {area:485}: Der Pfeil verfehlt eventuell den Pfad hinauf zum {area:2097}. Bist du unten in der Schlucht, folge dem Pfad und den Seilbrücken hinauf zum {area:2097}. {npc:10646} wird neben {npc:10896} (29) gefangen gehalten: Besiege zuerst die Wachen und {npc:10896}, befreie sie dann und beschütze sie auf dem Weg hinunter; unterwegs greifen dich Grimmtotem aus dem Hinterhalt an.",
	-- ["{area:485}, down into {zone:1441}"] = "{area:485}, hinunter nach {zone:1441}",
	-- ["{item:273658}, from {npc:264082}"] = "{item:273658}, von {npc:264082}",
	-- ["{npc:10079}, at the top of the lift"] = "{npc:10079}, oben am Aufzug",
	-- ["{npc:10428}'s next quest, Sacred Fire, ends in {zone:1456}, off this route. Skip it."] = "{npc:10428}s nächste Quest, Hochheiliges Feuer, endet in {zone:1456}, abseits dieser Route. Überspring sie.",
	-- ["{npc:12196}, beside her"] = "{npc:12196}, neben ihr",
	-- ["{npc:12676}, a big nightsaber, prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest."] = "{npc:12676}, ein großer Nachtsäbler, streift durch die Wälder südöstlich vom Holzfällerlager der Warsong. Ihre Klaue startet die nächste Jagdquest.",
	-- ["{npc:12696}, once all three hunts are in"] = "{npc:12696}, sobald alle drei Jagden abgegeben sind",
	-- ["{npc:12717} walks north up the strand to a naga brazier. Put the brazier out, then guard him through the naga waves until Vorsha is dead."] = "{npc:12717} geht den Strand hinauf nach Norden zu einer Nagakohlenpfanne. Lösch die Kohlenpfanne und beschütze ihn dann durch die Wellen der Naga, bis Vorsha die Peitscherin tot ist.",
	-- ["{npc:12717}: starts his escort at once"] = "{npc:12717}: Seine Eskorte beginnt sofort",
	-- ["{npc:12736} stands in the outpost."] = "{npc:12736} steht im Außenposten.",
	-- ["{npc:12759}, a corrupted water elemental, drifts in {area:421}. Her {item:16408} starts a quest for Splintertree."] = "{npc:12759}, ein verderbter Wasserelementar, treibt im {area:421}. Ihr {item:16408} startet eine Quest für den Splintertreeposten.",
	-- ["{npc:12867} stands at the lumber camp. The night elf Outrunners stalk the woods south-east of it; they stealth, so watch for them."] = "{npc:12867} steht im Holzfällerlager. Die Kundschafter von Ashenvale pirschen durch die Wälder südöstlich davon; sie sind getarnt, also halte nach ihnen Ausschau.",
	-- ["{npc:210995} may not offer these to every class; if he doesn't, carry on."] = "{npc:210995} bietet diese vielleicht nicht jeder Klasse an; wenn nicht, mach weiter.",
	-- ["{npc:210995} walks around the {area:1276}: the map marks where to look"] = "{npc:210995} läuft um den {area:1276} herum: Die Karte markiert, wo du suchen musst",
	-- ["{npc:210995}, a Forever addition, stands on the west shore of {area:421} with three quick Dragonslayer quests."] = "{npc:210995}, eine Ergänzung von Forever, steht am Westufer von {area:421} mit drei schnellen Drachentöter-Quests.",
	-- ["{npc:2986} offers {quest:1151} once {quest:1150} is in"] = "{npc:2986} bietet {quest:1151} an, sobald {quest:1150} abgegeben ist",
	-- ["{npc:2986} stands on a mesa top east of the Galak camps. For the {quest:1149}, walk off the end of the planks beside him: you land safely."] = "{npc:2986} steht oben auf einem Tafelberg östlich der Lager der Galak. Für {quest:1149} geh über das Ende der Planken neben ihm hinaus: Du landest sicher.",
	-- ["{npc:2986}'s mesa is north-east of Freewind."] = "Die Mesa von {npc:2986} liegt nordöstlich von Freewind.",
	-- ["{npc:3441} on {area:1641} takes {quest:1131}'s rib."] = "{npc:3441} bei {area:1641} nimmt die Rippe von {quest:1131}",
	-- ["{npc:4454}: his letter goes to Martek in the {zone:1418}, around level 38"] = "{npc:4454}: Sein Brief geht an Martek im {zone:1418}, etwa auf Stufe 38",
	-- ["{npc:4499}, a hard-hitting rock elemental, walks the cliffs of {area:482}, back west past {area:2237}. {npc:4499} is elite: grouping up is advised."] = "{npc:4499}, ein hart zuschlagendes Felselementar, läuft über die Klippen von {area:482}, zurück nach Westen an {area:2237} vorbei. {npc:4499} ist Elite: Eine Gruppe wird empfohlen.",
	-- ["{npc:4499}, a hard-hitting rock elemental, walks the cliffs of {area:482}. {npc:4499} is elite: grouping up is advised."] = "{npc:4499}, ein hart zuschlagender Felselementar, wandert über die Klippen ({area:482}). {npc:4499} ist Elite: Eine Gruppe wird empfohlen.",
	-- ["{npc:4877}'s two harpy quests are taken when you leave Freewind; their den comes with the next Freewind visit, at about 30."] = "Die beiden Harpyienquests von {npc:4877} nimmst du an, wenn du Freiwindposten verlässt; ihr Bau folgt beim nächsten Besuch in Freiwindposten, etwa auf Stufe 30.",
	-- ["{npc:4877}, inside"] = "{npc:4877}, drinnen",
	-- ["{npc:4877}, the trade supplies vendor: the Screeching harpies of {area:487}"] = "{npc:4877}, die Handwerkswarenhändlerin: die kreischenden Harpyien im {area:487}",
	-- ["{npc:4877}, the trade supplies vendor: the Screeching harpies of {area:487}; inside the inn"] = "{npc:4877}, die Händlerin für Handelsware: die Kreischenden Harpyien von {area:487}; drinnen im Gasthaus",
	-- ["{npc:4877}: her stolen supplies lie in the same harpy den"] = "{npc:4877}: Ihre gestohlenen Vorräte liegen in derselben Harpyienhöhle",
	-- ["{object:19868} lies all over the flats north of the raceway. Scorpid Reavers and Sparkleshell Tortoises roam the north half, Salt Flats Scavengers circle overhead, and Saltstone Basilisks graze west of the track. The Crystalhides roam the middle of the flats and the Gazers (34-35, five levels above you: one at a time) the far south."] = "{object:19868} liegen überall auf den Ebenen nördlich der Rennbahn. Skorpidhäscher und Spiegelpanzerschildkröten streifen durch die Nordhälfte, Salzwüstenaasfresser kreisen am Himmel, und Salzsteinbasilisken grasen westlich der Strecke. Die Salzsteinkristallhäute streifen durch die Mitte der Ebenen und die Salzsteinstarrer (34-35, fünf Stufen über dir: einzeln) durch den äußersten Süden.",
	-- ["{object:3646}; below ground"] = "{object:3646}; unter Tage",
}
