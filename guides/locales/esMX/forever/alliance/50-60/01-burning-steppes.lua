-- Spanish (Latin America) (esMX): the guide forever/alliance/50-60/01-burning-steppes (forever/alliance/50-60/01-burning-steppes.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["{zone:1455}, the {zone:1419}, and the {zone:1428} in one Eastern Kingdoms sweep before the Plaguelands."] = "",

	-- Step 1: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "A {zone:1455}",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {zone:1457} Darnassus
	-- was: ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from Un'Goro."] = "Tu piedra de hogar está vinculada a {zone:1455} (la guía de {zone:1425} la vincula ahí): úsala desde Un'Goro para volver a la posada."
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from {zone:1457}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "Posada de {zone:1455}",

	-- Step 2: Tymor
	-- {npc:8507} Tymor · {object:32362} Mystic Ward (no name in this language: may be words)
	["Hand Arcane Runes' follow-up to {npc:8507} in the {object:32362}."] = "",

	-- Step 3: Laris Geardawdle
	-- {zone:1448} Felwood · {npc:9616} Laris Geardawdle · {object:32356} Hall of Explorers (no name in this language: may be words)
	["Hand the filled {zone:1448} ooze jars to {npc:9616} in the {object:32356}."] = "",
	-- {npc:9616} Laris Geardawdle
	["{npc:9616}' next task fills his jars in Un'Goro: skip it."] = "",

	-- Step 5: Royal Historian Archesonus
	-- {object:171709} High Seat · {quest:3701} The Smoldering Ruins of Thaurissan · {area:251} Flame Crest
	["Archesonus stands beside King Magni in the {object:171709}: take {quest:3701} for the southern ruins below {area:251} (now at level 54-55)."] = "",
	-- {zone:1428} Burning Steppes
	["The relics are in the {zone:1428}: keep it"] = "Las reliquias están en {zone:1428}: guárdala",

	-- Step 6: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Vuela a {area:144}",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "Maestro de vuelo de {zone:1455}",

	-- Step 9: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Vuela a {area:1537}",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "Maestro de vuelo de {area:144}",

	-- Step 11: Fly to Aerie Peak
	-- {area:348} Aerie Peak
	["Fly to {area:348}"] = "Vuela a {area:348}",

	-- Step 12: The Super Snapper FX
	-- {item:9328} Super Snapper FX · {zone:1425} Hinterlands · {area:307} Overlook Cliffs
	["Gammerita need not die: target her and use the {item:9328}. She is a level 48 elite, so keep your distance.\nGammerita walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Gammerita no tiene que morir: selecciónala y usa la {item:9328}. Es una élite de nivel 48, así que mantén la distancia.\nGammerita recorre la orilla de {zone:1425} bajo {area:307}, desde la flecha al sur hasta cerca de 75,66 y al norte hasta cerca de 82,52: si no está en la flecha, sigue la orilla.",
	-- {item:9328} Super Snapper FX
	["the {item:9328} on Gammerita: no kill"] = "la {item:9328} sobre Gammerita: sin matarla",

	-- Step 13: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "Vuela a {area:1438}",
	-- {area:348} Aerie Peak
	["{area:348} flight master"] = "Maestro de vuelo de {area:348}",

	-- Step 17: Ambassador Ardalan
	-- {area:1438} Nethergarde Keep
	["Ardalan is inside {area:1438}."] = "Ardalan está dentro de {area:1438}.",
	-- {quest:2990} Thadius Grimshade
	["{quest:2990}, at the top of the keep"] = "{quest:2990}, en lo alto del castillo",
	-- {npc:8022} Thadius Grimshade · {item:9471} Nekrum's Medallion · {area:978} Zul'Farrak
	["{npc:8022}' next task, {item:9471}, is a {area:978} quest: skip it."] = "La siguiente tarea de {npc:8022}, {item:9471}, es una misión de {area:978}: omítela.",
	-- {npc:3546} Bernie Heisten · {quest:87295} Deflective Surface
	["{npc:3546}: {quest:87295}, the scales come from the basilisks ahead"] = "{npc:3546}: {quest:87295}, las escamas vienen de los basiliscos más adelante",

	-- Step 18: Lieutenant Connar: Into the Darkness
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {area:1440} Serpent's Coil
	["{npc:266524} stands inside {area:1438}: his follow-up sends you into {area:1440} just south of the keep."] = "",

	-- Step 19: Swamp of Sorrows
	-- {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows · {npc:10996} Fallen Hero · {area:75} Stonard
	["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east."] = "Cabalga al norte desde {zone:1419} hacia {zone:1435}: {npc:10996} está junto al camino que viene de {zone:1419}. Mantente lejos de {area:75}, el pueblo de la Horda al noreste.",

	-- Step 20: Fallen Hero of the Horde
	-- was: ["Listen to his tale, then ride back south to Kum'isha."] = "Escucha su historia y luego cabalga de vuelta al sur con Kum'isha."
	["Listen to his tale, then ride back south to the bloodmages."] = "",

	-- Step 21: Back to the Blasted Lands
	-- {zone:1419} Blasted Lands
	["Back to the {zone:1419}"] = "De vuelta a {zone:1419}",

	-- Step 22: Bloodmage Lynnore: The Burning Beast
	-- {quest:81917} Chains That Bind
	["{quest:81917}: Shadowsworn cultists at the eastern camp"] = "",

	-- Step 24: Blasted Lands: kill these as you meet them
	-- {zone:1419} Blasted Lands
	["{zone:1419}: kill these as you meet them"] = "{zone:1419}: mata a estos según te los encuentres",
	-- {zone:1419} Blasted Lands · {npc:5982} Black Slayer · {npc:221740} Calefactus the Unleashed · {npc:247015} Vek'zol · {npc:8301} Clack the Reaver · {npc:8298} Akubar the Seer · {area:1440} Serpent's Coil · {item:8244} Flawless Draenethyst Sphere
	-- plural, as words: Starving Snickerfangs = {npc:5984} Starving Snickerfang · Scorpok Stingers = {npc:5988} Scorpok Stinger · Ashmane Boars = {npc:5992} Ashmane Boar · Redstone Basilisks = {npc:5990} Redstone Basilisk · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else.\nCareful: {npc:8301} (53, a rare scorpid) walks the north around 47,36, {npc:8298} (54, rare) the middle around 45,48, and Snickerfang Matriarchs (60) roam the ground east of here, between Kum'isha's hill and the {area:1440} (about 54-62, 31-47): give them room.\nAny mob here may drop a {item:8244}: keep it for Kum'isha."] = "Regresa al sur hacia {zone:1419} por las bestias de los magos de sangre: las hienas risitas famélicas rondan las colinas secas al sur del campamento de los magos de sangre, los aguijoneros Scorpok corretean por el centro del norte y los buitres {npc:5982} sobrevuelan toda la zona. Los jabalíes Cenicrín y los basiliscos Rocarroja comparten las laderas al suroeste del bastión.\nCuidado: dos élites rondan aquí: {npc:221740} (50) en el centro de la zona, alrededor de 44,34, y {npc:247015} (55) en la cresta, alrededor de 39,32. Si ves uno, caza en otro lugar.\nCuidado: {npc:8301} (53, un escórpido raro) recorre el norte alrededor de 47,36, {npc:8298} (54, raro) el centro alrededor de 45,48, y las Snickerfang Matriarchs (60) recorren el terreno al este de aquí, entre la colina de Kum'isha y {area:1440} (más o menos 54-62, 31-47): dales espacio.\nCualquier enemigo de aquí puede soltar una {item:8244}: guárdala para Kum'isha.",
	-- {item:8244} Flawless Draenethyst Sphere
	["{item:8244}, a rare drop"] = "{item:8244}, un botín raro",
	-- {item:280181} Redstone Basilisk Scale
	-- plural, as words: Redstone Basilisks = {npc:5990} Redstone Basilisk
	["{item:280181}, from the Redstone Basilisks south-west of the keep"] = "",

	-- Step 25: Shadowsworn Cultists: Chains That Bind
	-- {quest:81917} Chains That Bind
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist
	["Shadowsworn Cultists: {quest:81917}"] = "",
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist
	["The Shadowsworn Cultists, Thugs and Adepts (51-53) camp in the eastern hills south-east of the basilisks."] = "",

	-- Step 26: Serpent's Coil: Sergeant Danneth
	-- {area:1440} Serpent's Coil · {area:1438} Nethergarde Keep · {npc:266508} Sergeant Danneth · {npc:7666} Archmage Allistarj
	["Ride into the {area:1440} caverns just south-east of {area:1438} to find {npc:266508} and escort him safely back out.\nCareful: {npc:7666} (58, elite) guards the deeper western cavern away from Danneth's ledge — stay along the entry passage to Danneth."] = "",
	-- {npc:266508} Sergeant Danneth · {area:1440} Serpent's Coil
	["{npc:266508}, inside {area:1440}"] = "",
	-- {quest:96811} Escaping the Shadows · {area:1438} Nethergarde Keep
	["{quest:96811}: escort Danneth out back to {area:1438}"] = "",
	-- {npc:266508} Sergeant Danneth · {area:1440} Serpent's Coil
	["Escort {npc:266508} out of {area:1440}"] = "",

	-- Step 27: Kum'isha the Collector
	-- {item:10593} Imperfect Draenethyst Fragment · {area:2517} Rise of the Defiler · {npc:7664} Razelikh the Defiler · {npc:247015} Vek'zol
	["Optional: if an {item:10593} dropped from the beasts you hunted, Kum'isha waits at the {area:2517} south-west of the keep. Approach straight from the keep along the road and leave the same way.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites, and {npc:247015} (55, elite) patrols near Kum'isha's hill (about 50,35): slip in from the keep road and leave without pulling the Dreadmaul or Shadowsworn camps around it."] = "",
	-- {npc:7363} Kum'isha the Collector
	["{npc:7363} walks around here: look inside the circle on the map"] = "{npc:7363} recorre esta zona: busca dentro del círculo del mapa",

	-- Step 28: The bloodmages
	["The bloodmages"] = "Los magos de sangre",
	-- {zone:1419} Blasted Lands
	-- was: ["Ride north to the bloodmages' camp beside the road into the {zone:1419}."] = "Cabalga al norte hasta el campamento de los magos de sangre junto al camino hacia {zone:1419}."
	["Ride north-west to the bloodmages' camp beside the road into the {zone:1419}."] = "",
	["The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it."] = "El segundo nivel de los magos de sangre paga las mismas partes con un objeto de beneficio y sin experiencia: omítelo.",

	-- Step 29: Bloodmage Lynnore: Chains That Bind hand-in
	-- {npc:7506} Bloodmage Lynnore · {quest:81917} Chains That Bind
	["{npc:7506}: {quest:81917} hand-in"] = "",

	-- Step 30: Nethergarde Keep
	-- {area:1438} Nethergarde Keep · {npc:3546} Bernie Heisten · {npc:266524} Lieutenant Connar · {area:2418} Morgan's Vigil
	["Back to {area:1438} to hand {npc:3546} his basilisk scales and finish {npc:266524}'s chain before flying north to {area:2418}."] = "",

	-- Step 31: Lieutenant Connar: A Heavy Responsibility
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {npc:266593} Sergeant Danneth · {quest:96812} Thicker Than Water · {npc:34365} Orphan Matron Aria · {area:3197} Chillwind Camp
	["Report back to {npc:266524} inside {area:1438}, then speak with {npc:266593} nearby to take {quest:96812} for {npc:34365} on the way to {area:3197}."] = "",
	-- {quest:96812} Thicker Than Water · {npc:34365} Orphan Matron Aria
	["{quest:96812}: handed in to {npc:34365} on 04-western-plaguelands"] = "",

	-- Step 32: Fly to Morgan's Vigil
	-- {area:2418} Morgan's Vigil
	["Fly to {area:2418}"] = "Vuela a {area:2418}",
	-- {area:1438} Nethergarde Keep
	["{area:1438} flight master"] = "Maestro de vuelo de {area:1438}",

	-- Step 33: Fly to Lakeshire
	-- {area:69} Lakeshire
	["Fly to {area:69}"] = "Vuela a {area:69}",

	-- Step 34: Morgan's Vigil flight master
	-- {area:2418} Morgan's Vigil
	["{area:2418} flight master"] = "Maestro de vuelo de {area:2418}",
	-- {area:69} Lakeshire · {zone:1428} Burning Steppes · {area:2418} Morgan's Vigil
	["Ride east out of {area:69} and up the pass into the {zone:1428}: {area:2418} stands at the top."] = "Cabalga al este saliendo de {area:69} y sube por el paso hasta {zone:1428}: {area:2418} está en lo alto.",

	-- Step 35: Morgan's Vigil
	-- {area:2418} Morgan's Vigil · {area:249} Dreadmaul Rock · {quest:4283} FIFTY! YEP! · {npc:9177} Oralius
	-- plural, as words: Ember Worgs = {npc:9690} Ember Worg · Blackrock Medallions = {item:11467} Blackrock Medallion
	["{area:2418} sits in the south-east of the Steppes, at the top of the pass up from Redridge. Take {area:249} and {quest:4283} from {npc:9177}: the Ember Worgs and Blackrock orcs you fight across the Steppes drop Blackrock Medallions as you go."] = "",
	-- {npc:9177} Oralius · {quest:4283} FIFTY! YEP!
	-- plural, as words: Blackrock Medallions = {item:11467} Blackrock Medallion · Ember Worgs = {npc:9690} Ember Worg
	["{npc:9177}: {quest:4283}, Blackrock Medallions from Ember Worgs and Blackrock orcs across the Steppes"] = "",

	-- Step 36: Dreadmaul Rock
	-- {area:2418} Morgan's Vigil · {area:249} Dreadmaul Rock · {npc:9602} Hahk'Zor · {npc:9604} Gorgon'och
	-- plural, as words: Firegut Ogres = {npc:7033} Firegut Ogre · Firegut Brutes = {npc:7035} Firegut Brute · Escaped Core Hounds = {npc:227746} Escaped Core Hound
	["Ride north from {area:2418} to {area:249}: the Firegut Ogres (50) and Ogre Mages (51) hold the near side and cave, with the Firegut Brutes (52-53) on the east side.\nCareful: Firegut Brutes (52-53) and the Firegut chiefs {npc:9602} and {npc:9604} (54) hold the east side of {area:249}, and Escaped Core Hounds (level 60) and Volchan (60, rare) roam the Steppes around the rock: pull the ogres on the rock itself."] = "",
	-- {npc:7034} Firegut Ogre Mage
	["{npc:7034}, below ground"] = "{npc:7034}, bajo tierra",

	-- Step 37: Morgan's Vigil: Gor'tesh
	-- {npc:9177} Oralius · {area:2418} Morgan's Vigil · {quest:3824} Gor'tesh the Brute Lord
	["Return south to {npc:9177} at {area:2418} to unlock {quest:3824} before riding west."] = "",

	-- Step 38: Gor'tesh the Brute Lord
	-- {zone:1428} Burning Steppes · {npc:9176} Gor'tesh · {quest:4283} FIFTY! YEP!
	-- plural, as words: Blackrock Worgs = {npc:7055} Blackrock Worg · Blackrock Medallions = {item:11467} Blackrock Medallion
	["Ride west across the {zone:1428} to the ruins south of the Blackrock camp: {npc:9176} (54) stands among the Blackrock Worgs, Soldiers and Sorcerers (54-55) — all of them drop Blackrock Medallions for {quest:4283} as you clear around him. Pull nearby Slayers first and watch for Gruklash (59, rare) patrolling the hills nearby."] = "",

	-- Step 39: Burning Steppes: FIFTY! YEP!
	-- {area:2418} Morgan's Vigil · {area:251} Flame Crest
	-- plural, as words: Blackrock Medallions = {item:11467} Blackrock Medallion · Slavering Ember Worgs = {npc:9694} Slavering Ember Worg · Ember Worgs = {npc:9690} Ember Worg
	["Optional: Blackrock Medallions drop across the Steppes as you quest. If you want to finish all fifty now rather than keeping the quest for later, work the level 51-54 worgs along this loop — Slavering Ember Worgs (53-54) across the central plains (63.1,54.3 to 72.4,46.9) and Ember Worgs (51-52) east of {area:2418} (84.1,60.6 to 89.3,50.7), clear of the Blackrock camps to the north and Black Dragonflight drakes to the south-west and far east. You can move straight on to {area:251} at any time."] = "",
	-- {item:11467} Blackrock Medallion
	-- plural, as words: Ember Worgs = {npc:9690} Ember Worg · Slavering Ember Worgs = {npc:9694} Slavering Ember Worg
	["{item:11467}, from Ember Worgs and Slavering Ember Worgs across the southern and eastern Steppes"] = "",

	-- Step 40: Flame Crest
	-- {npc:9176} Gor'tesh · {area:251} Flame Crest
	["Ride north-east from {npc:9176} to the goblin camp on {area:251}."] = "",
	-- {npc:9536} Maxwort Uberglint · {quest:4296} Tablet of the Seven · {area:250} Ruins of Thaurissan
	["{npc:9536}: {quest:4296}, south-west in the {area:250}"] = "",

	-- Step 41: Tablet of the Seven
	-- {area:250} Ruins of Thaurissan · {quest:4296} Tablet of the Seven · {npc:8978} Thauris Balgarr
	["Ride south-west into the {area:250} to the giant dwarf statue and copy the {quest:4296} at its foot. Watch for {npc:8978} (57, rare) nearby."] = "",

	-- Step 42: Ruins of Thaurissan: kill these as you meet them
	-- {area:250} Ruins of Thaurissan
	["{area:250}: kill these as you meet them"] = "{area:250}: mata a estos según te los encuentres",
	-- {item:12284} Draco-Incarcinatrix 900 · {npc:7047} Black Broodling · {area:251} Flame Crest · {npc:8981} Malfunctioning Reaver · {npc:7040} Black Dragonspawn
	["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, Volchan (60, a rare fire elemental) roams the hills east of {area:251}, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "Usa el {item:12284} sobre una {npc:7047} en las laderas al este de {area:251} justo antes de que muera, y luego saquea la esencia que deja.\nCuidado: un {npc:8981} (nivel 56, raro) recorre las laderas junto a las estirpes, Volchan (60, un elemental de fuego raro) recorre las colinas al este de {area:251}, y los {npc:7040} y vermintes de alrededor son élite: usa el Incarcinatrix sobre una estirpe del borde y mira alrededor antes de atraer a cada una.",

	-- Step 43: Ruins of Thaurissan: Thaurissan Relics
	-- {area:250} Ruins of Thaurissan
	-- plural, as words: Thaurissan Relics = {object:153556} Thaurissan Relic
	["{area:250}: Thaurissan Relics"] = "",
	-- {area:251} Flame Crest · {npc:8978} Thauris Balgarr
	-- plural, as words: Thaurissan Relics = {object:153556} Thaurissan Relic
	["Gather twelve Thaurissan Relics along the southern edge of the ruins below {area:251}, well clear of {npc:8978} (57, rare) to the west."] = "",

	-- Step 44: Flame Crest
	-- {quest:4808} Felnok Steelspring · {area:2255} Everlook · {zone:1452} Winterspring · {zone:2482} Mount Hyjal
	["Ends with {quest:4808} in {area:2255}, {zone:1452} (after {zone:2482}): keep it"] = "",

	-- Step 45: Cyrus Therepentous
	-- {npc:9459} Cyrus Therepentous · {item:10569} Hoard of the Black Dragonflight · {zone:1427} Searing Gorge · {item:10575} Black Dragonflight Molt
	-- plural, as words: Frenzied Black Drakes = {npc:9461} Frenzied Black Drake
	-- was: ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "Abre el {item:10569} de {zone:1427} por su {item:10575} y luego dile a {npc:9459} que traes pruebas de tus hazañas: no hay draco con el que pelear.\nCuidado: Volchan (60, un elemental de fuego raro) recorre las colinas alrededor de la cueva de {npc:9459}: si anda cerca, espera a que pase."
	["Approach {npc:9459}'s cave from the north-west slope and slip straight inside without pulling the Frenzied Black Drakes (54, elite) outside. Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "",
	["Below ground"] = "Bajo tierra",
	-- {item:10575} Black Dragonflight Molt
	["{item:10575}, from the hoard"] = "{item:10575}, del tesoro",

	-- Step 47: A Taste of Flame
	-- {npc:9461} Frenzied Black Drake
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:9461} is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone."] = "Son enemigos élite: se recomienda ir en grupo; busca gente con quien hacerla. {npc:9461} es un élite de nivel 54: la mayoría de las clases lo hacen solas a nivel 56, pero puede que necesites ayuda. Omítela si vas solo.",

	-- Step 49: Morgan's Vigil: Ogre Head On A Stick
	-- {area:2418} Morgan's Vigil
	["{area:2418}: Ogre Head On A Stick"] = "",
	-- {area:2418} Morgan's Vigil · {npc:9176} Gor'tesh · {area:249} Dreadmaul Rock
	["Ride south to {area:2418} to turn in {npc:9176}'s head and take the quick follow-up back atop {area:249}."] = "",

	-- Step 50: Dreadmaul Rock summit
	-- {area:249} Dreadmaul Rock
	["{area:249} summit"] = "",
	-- {object:160840} Soft Dirt Mound · {area:249} Dreadmaul Rock · {area:2418} Morgan's Vigil
	["The {object:160840} waits at the top of {area:249}, north of {area:2418}."] = "",

	-- Step 51: Morgan's Vigil
	-- {npc:9177} Oralius · {area:2418} Morgan's Vigil · {zone:1455} Ironforge
	["Ride back south to {npc:9177} at {area:2418}, then fly straight north to {zone:1455} for the Plaguelands."] = "",

	-- Step 52: Morgan's Vigil: FIFTY! YEP!
	-- {npc:9177} Oralius
	-- plural, as words: Blackrock Medallions = {item:11467} Blackrock Medallion
	["Hand your fifty Blackrock Medallions to {npc:9177} before flying north."] = "",

	-- Step 53: Fly to Ironforge
	-- {area:1537} Ironforge · {zone:1423} Eastern Plaguelands
	["Fly north to {area:1537} for the Western and {zone:1423}."] = "",

	-- Step 54: Royal Historian Archesonus
	-- {object:171709} High Seat
	["Archesonus stands beside King Magni in the {object:171709}: the relics you read in the Steppes are his."] = "Archesonus está junto al rey Magni en {object:171709}: las reliquias que leíste en las Estepas son suyas.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {zone:1419} mob dropped a {item:8244}: Kum'isha pays for it too."] = "Un enemigo de {zone:1419} te soltó una {item:8244}: Kum'isha también paga por ella.",
	-- ["Archesonus stands beside King Magni in the {object:171709}."] = "Archesonus está junto al rey Magni en {object:171709}.",
	-- ["Back north into {area:1438}: Connar, then Danneth again once he is home. {npc:3546} takes his scales here too."] = "De vuelta al norte hacia {area:1438}: Connar, y luego otra vez Danneth cuando esté en casa. {npc:3546} también recibe sus escamas aquí.",
	-- ["Back north to {npc:8395}'s camp at the foot of the cliff and get off your mount: he teleports you up to Xylem again."] = "Vuelve al norte hasta el campamento de {npc:8395}, al pie del acantilado, y bájate de la montura: te teletransporta otra vez hasta Xylem.",
	-- ["Back south-west to {area:3137}."] = "Regresa al suroeste a {area:3137}.",
	-- ["Back to Truesong at {area:3137} before you hearth."] = "Vuelve con Truesong en {area:3137} antes de usar la piedra de hogar.",
	-- ["Back to Truesong at {area:3137}: {zone:1448}, the next guide, is a short ride west."] = "De vuelta con Truesong en {area:3137}: {zone:1448}, la siguiente guía, está a poca distancia al oeste.",
	-- ["Back to {npc:3546} in {area:1438} before you hearth."] = "Vuelve con {npc:3546} en {area:1438} antes de usar la Piedra de hogar.",
	-- ["Back up through {npc:8395}'s teleport."] = "De vuelta arriba por el teletransporte de {npc:8395}.",
	-- ["Bloodmages' camp"] = "Campamento de los magos de sangre",
	-- ["Class trainer"] = "Instructor de clase",
	-- ["Climb back to {npc:8405} at the {area:1224}, above the ruins."] = "Sube de vuelta con {npc:8405} en {area:1224}, sobre las ruinas.",
	-- ["Climb to the top of {area:249} and plant the head in the soft dirt mound."] = "Sube a lo alto de {area:249} y planta la cabeza en el montón de tierra blanda.",
	-- ["Druid training"] = "Entrenamiento de druida",
	-- ["East along the road to {area:1235}"] = "Al este por el camino hasta {area:1235}",
	-- ["Ends with {quest:4808} in {area:2255}, {zone:1452}: keep it"] = "Termina con {quest:4808} en {area:2255}, {zone:1452}: guárdala",
	-- ["Fly from {zone:1455} to {area:150} and take the boat to {area:442}."] = "Vuela de {zone:1455} a {area:150} y toma el barco a {area:442}.",
	-- ["Fly from {zone:1455} to {area:69}."] = "Vuela de {zone:1455} a {area:69}.",
	-- ["Fly to {area:1438}."] = "Vuela a {area:1438}.",
	-- ["Fly to {area:150}"] = "Vuela a {area:150}",
	-- ["Fly to {area:150} and take the boat to {area:442}, then the boat on to {area:702}."] = "Vuela a {area:150} y toma el barco a {area:442}, y luego el barco a {area:702}.",
	-- ["Fly to {area:271}"] = "Vuela a {area:271}",
	-- ["Fly to {area:415}"] = "Vuela a {area:415}",
	-- ["Fly to {area:702}"] = "Vuela a {area:702}",
	-- ["Follow the road west, then climb north to the goblin camp on {area:251}."] = "Sigue el camino al oeste y luego sube al norte hasta el campamento goblin en {area:251}.",
	-- ["For {npc:10838} at {area:3197}, the next stop"] = "Para {npc:10838} en {area:3197}, la siguiente parada",
	-- ["For {npc:34365} in Alterac, on the Western & {zone:1423} guide's ride to {area:3197}: keep it"] = "Para {npc:34365} en Alterac, en la cabalgata a {area:3197} de la guía de las Tierras de la Peste Occidentales y {zone:1423}: guárdalo",
	-- ["For {npc:5594} in {area:976}, on the {zone:1422} guide: keep it"] = "Para {npc:5594} en {area:976}, en la guía de {zone:1422}: guárdalo",
	-- ["For {zone:1453}: keep it"] = "Para {zone:1453}: guárdala",
	-- ["From the {area:442} dock, fly to {area:415}."] = "Desde el muelle de {area:442}, vuela a {area:415}.",
	-- ["From {area:415}, ride east along the road past {area:2358} into {zone:1447}: {area:1235} lies just over the border, in {zone:1447}'s south-west corner."] = "Desde {area:415}, cabalga al este por el camino más allá de {area:2358} hasta {zone:1447}: {area:1235} está justo pasando la frontera, en la esquina suroeste de {zone:1447}.",
	-- ["Get off your mount before you talk to {npc:8395}: he teleports you up to {npc:8379}'s tower on the cliff above his camp."] = "Bájate de la montura antes de hablar con {npc:8395}: te teletransporta arriba, a la torre de {npc:8379} en el acantilado sobre su campamento.",
	-- ["Hearth back to {zone:1455}'s inn."] = "Usa la piedra de hogar para volver a la posada de {zone:1455}.",
	-- ["Help her escape the camp"] = "Ayúdala a escapar del campamento",
	-- ["If you skipped {quest:4022}, grind here to level 52.08 to stay on the route's plan. Or, with a group, run the {area:1417} dungeon instead."] = "Si te saltaste {quest:4022}, mata enemigos aquí hasta el nivel 52.08 para seguir el plan de la ruta. O, con un grupo, haz en su lugar la mazmorra {area:1417}.",
	-- ["Into {zone:1447}"] = "Hacia {zone:1447}",
	-- ["Just north-east of the shrine: {npc:239822} and {npc:240482} keep the Alliance camp at {area:3137}."] = "Justo al noreste del santuario: {npc:239822} y {npc:240482} están en el campamento de la Alianza en {area:3137}.",
	-- ["Kum'isha waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites. Razelikh casts {spell:2691}, {spell:8255} and Decimate, and as its health drops it adds {object:141891}, {spell:10854} and then Enrage at 15%.\nCareful: {npc:247015}, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32): take the fragments from the mobs on the way from the keep, not beside him."] = "Kum'isha espera en {area:2517}, la colina al suroeste del bastión. Los enemigos de {zone:1419} del camino sueltan los fragmentos de draenetista imperfectos; llévale los que tengas.\nCuidado: Felcular, {npc:7664} e Ilifar son todos élites de nivel 60. Razelikh lanza {spell:2691}, {spell:8255} y Diezmar, y a medida que baja su salud suma {object:141891}, {spell:10854} y luego Enfurecer al 15%.\nCuidado: {npc:247015}, un élite de nivel 55, está junto a la colina de Kum'isha (alrededor de 50,35) y al oeste (alrededor de 39,32): consigue los fragmentos de los enemigos del camino desde el bastión, no a su lado.",
	-- ["Kum'isha waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have. Come at her hill straight from the keep, along the road, and leave by the same way.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites. Razelikh casts {spell:2691}, {spell:8255} and Decimate, and as its health drops it adds {object:141891}, {spell:10854} and then Enrage at 15%.\nCareful: {npc:247015}, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32), and the Dreadmaul and Shadowsworn camps around it are 53-55: take the fragments from the mobs on the way from the keep, not beside him."] = "Kum'isha espera en {area:2517}, la colina al suroeste del bastión. Los enemigos de {zone:1419} del camino sueltan los trozos draenetistas imperfectos; llévale los que tengas. Llega a su colina directo desde el bastión, por el camino, y vete por el mismo lado.\nCuidado: Felcular, {npc:7664} e Ilifar son todos élites de nivel 60. Razelikh lanza {spell:2691}, {spell:8255} y Diezmar, y a medida que baja su salud suma {object:141891}, {spell:10854} y luego Enfurecer al 15%.\nCuidado: {npc:247015}, un élite de nivel 55, está junto a la colina de Kum'isha (alrededor de 50,35) y al oeste (alrededor de 39,32), y los campamentos Machacamiedo y Juramorte a su alrededor son de nivel 53-55: consigue los trozos de los enemigos del camino desde el bastión, no a su lado.",
	-- ["Level 51.3 on the way north"] = "Nivel 51.3 de camino al norte",
	-- ["Level 52"] = "Nivel 52",
	-- ["Level 52 at {area:249}"] = "Nivel 52 en {area:249}",
	-- ["Level 52.08"] = "Nivel 52.08",
	-- ["Listen to his tale, then ride back south to Kum'isha."] = "Escucha su historia y luego cabalga de vuelta al sur con Kum'isha.",
	-- ["Mosshoof Coursers"] = "Trotadores Pezuñamusgo",
	-- ["Mosshoof Runners"] = "Corredores Pezuñamusgo",
	-- ["On the road back south, {npc:235903} takes the satyrs."] = "En el camino de vuelta al sur, {npc:235903} se encarga de los sátiros.",
	-- ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight."] = "Abre el {item:10569} de {zone:1427} para obtener su {item:10575} y luego dile a {npc:9459} que traes pruebas de tus hazañas: no hay que pelear con ningún dragón.",
	-- ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "Abre el {item:10569} de {zone:1427} por su {item:10575} y luego dile a {npc:9459} que traes pruebas de tus hazañas: no hay draco con el que pelear.\nCuidado: Volchan (60, un elemental de fuego raro) recorre las colinas alrededor de la cueva de {npc:9459}: si anda cerca, espera a que pase.",
	-- ["Optional: {npc:8395} wants two Undamaged Hippogryph Feathers from the hippogryphs around his camp. The data lists no experience for it."] = "Opcional: {npc:8395} quiere dos plumas de hipogrifo sin estropear de los hipogrifos alrededor de su campamento. Los datos no indican experiencia para ella.",
	-- ["Optional: {npc:8888}'s ghost stands on his tomb on the great chain inside {area:254}, and only the dead can see him. If you die near the mountain anyway, run your spirit to him before resurrecting."] = "Opcional: el fantasma de {npc:8888} está sobre su tumba en la gran cadena dentro de {area:254}, y solo los muertos pueden verlo. Si de todos modos mueres cerca de la montaña, lleva tu espíritu hasta él antes de resucitar.",
	-- ["Portal to {zone:1438}"] = "Portal a {zone:1438}",
	-- ["Priests and Mages trained here at the end of the Un'Goro guide"] = "Los sacerdotes y magos ya entrenaron aquí al final de la guía de Un'Goro",
	-- ["Read the tablet in the {object:147516} camp among the ruins, south-west of {area:251}, to copy the transcript."] = "Lee la tablilla en el campamento {object:147516} entre las ruinas, al suroeste de {area:251}, para copiar la transcripción.",
	-- ["Ride back east along the road to the Vigil."] = "Cabalga de vuelta al este por el camino hasta la Vigilia.",
	-- ["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else."] = "Regresa al sur hacia {zone:1419} por las bestias de los magos de sangre: las hienas risitas famélicas rondan las colinas secas al sur del campamento de los magos de sangre, los aguijoneros Scorpok corretean por el centro del norte y los {npc:5982} sobrevuelan toda la zona. Los jabalíes Cenicrín y los basiliscos Rocarroja comparten las laderas al suroeste del bastión.\nCuidado: dos élites rondan aquí: {npc:221740} (50) en el centro de la zona, alrededor de 44,34, y {npc:247015} (55) en la cresta, alrededor de 39,32. Si ves uno, caza en otro lugar.",
	-- ["Ride back south to the camp."] = "Regresa al sur, al campamento.",
	-- ["Ride back to {area:1438} and fly to {area:348}. The Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam; the mobs here are well below you now."] = "Cabalga de vuelta a {area:1438} y vuela a {area:348}. Las plumas de lechúcico salvaje están en el suelo por {zone:1425}, al sur y al este de {area:348}, donde deambulan las lechubestias; los enemigos de aquí ya están muy por debajo de tu nivel.",
	-- ["Ride back west to {npc:8395}'s camp and get off your mount: he teleports you up to Xylem again."] = "Cabalga de vuelta al oeste hasta el campamento de {npc:8395} y bájate de la montura: te teletransporta otra vez hasta Xylem.",
	-- ["Ride east along the road out of {zone:1440} into {zone:1447} to the Sentinels' camp at {area:3137}."] = "Cabalga al este por el camino desde {zone:1440} hacia {zone:1447} hasta el campamento de las centinelas en {area:3137}.",
	-- ["Ride east from Kum'isha's hill to the mouth of the {area:1440} caverns, due south of {area:1438}: Danneth hides just inside.\nCareful: Snickerfang Matriarchs (60) roam the ground between Kum'isha's hill and the caverns: watch for them on the ride and go round them, there and back.\nCareful: Shadowsworn Cultists, Thugs and Adepts (51-52) guard the caves, and the deeper chambers hold {npc:7728} (55, elite) and {npc:7666} (58, elite): stay near the mouth, pull one at a time, and lead Danneth straight out.\nWalk him out of the caves and north to {area:1438}: Connar takes him there."] = "Cabalga al este desde la colina de Kum'isha hasta la entrada de las cavernas de {area:1440}, justo al sur de {area:1438}: Danneth se esconde justo adentro.\nCuidado: las Snickerfang Matriarchs (60) recorren el terreno entre la colina de Kum'isha y las cavernas: búscalas en la cabalgata y rodéalas, a la ida y a la vuelta.\nCuidado: los cultores, matones y adeptos Sombra Jurada (51-52) custodian las cuevas, y en las cámaras más profundas están {npc:7728} (55, élite) y {npc:7666} (58, élite): quédate cerca de la entrada, atráelos de uno en uno y saca a Danneth directo.\nSácalo caminando de las cuevas y al norte hasta {area:1438}: Connar lo recibe ahí.",
	-- ["Ride north from {area:271} into Alterac and west to the walls of {area:279}: {npc:34365} stands outside them. Her quest goes to {npc:266524} in {area:1438}, where this guide flies later."] = "Cabalga al norte desde {area:271} hacia Alterac y al oeste hasta las murallas de {area:279}: {npc:34365} está fuera de ellas. Su misión va a {npc:266524} en {area:1438}, adonde esta guía vuela más adelante.",
	-- ["Ride north from {area:271} up the road through Alterac to {area:3197}."] = "Cabalga al norte desde {area:271} por el camino a través de Alterac hasta {area:3197}.",
	-- ["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east. Listen to his tale, then ride back south to Kum'isha."] = "Cabalga al norte desde {zone:1419} hacia {zone:1435}: {npc:10996} está junto al camino que viene de {zone:1419}. Mantente lejos de {area:75}, el pueblo de la Horda al noreste. Escucha su historia y luego cabalga de vuelta al sur con Kum'isha.",
	-- ["Ride north out of {area:69} through the pass into the {zone:1428}; {area:2418} sits at the top, in the south-east of the Steppes."] = "Cabalga al norte desde {area:69} por el paso hacia {zone:1428}; {area:2418} está en lo alto, en el sureste de las Estepas.",
	-- ["Ride north to the bloodmages' camp beside the road into the {zone:1419}."] = "Cabalga al norte hasta el campamento de los magos de sangre junto al camino hacia {zone:1419}.",
	-- ["Ride north-east from the shrine: {npc:8405} camps at the {area:1224}, in the hills above the road."] = "Cabalga al noreste desde el santuario: {npc:8405} acampa en {area:1224}, en las colinas sobre el camino.",
	-- ["Ride west out of the keep to the bloodmages' camp beside the road into the {zone:1419}."] = "Cabalga al oeste fuera del bastión hasta el campamento de los magos de sangre junto al camino hacia {zone:1419}.",
	-- ["Skeletal Flayers and Slavering Ghouls (50) roam the fields north of the camp; all the Scourge here drop Scourgestones.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Los despellejadores esqueléticos y los necrófagos esclavizantes (50) rondan los campos al norte del campamento; toda la Plaga de aquí suelta piedras de la Plaga.\nCuidado: estos no-muertos te detectan desde lejos, y otros no-muertos cercanos se suman a la pelea cuando atraes a uno.\nCuidado: el {npc:10411} (3 apariciones, reaparece en 15 min) se vuelve invisible fuera de combate y llama a gárgolas Ventorroca en cuanto empieza una pelea.",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Los despellejadores esqueléticos y necrófagos esclavizantes rondan los campos al norte del campamento; toda la Plaga de aquí suelta piedras de la Plaga.\nCuidado: Estos no-muertos te detectan desde lejos, y otros no-muertos cercanos se suman a la pelea cuando atraes a uno.\nCuidado: {npc:10411} (3 apariciones, reaparece en 15 min) se vuelve invisible fuera de combate y llama a gárgolas Alarroca en cuanto empieza una pelea.",
	-- ["Spitelash naga guard the {area:1221}."] = "Los naga Látigo de Rencor custodian {area:1221}.",
	-- ["Swim to the small island off the southern tip of {area:16}: {npc:8392} waits by the monument."] = "Nada hasta la islita frente a la punta sur de {area:16}: {npc:8392} espera junto al monumento.",
	-- ["Swim to the small island off the southern tip of {zone:1447}. If {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land."] = "Nada hasta la islita frente a la punta sur de {zone:1447}. Si {npc:8392} no está ahí, dispara tu {item:10444} para avisarle y espera a que aterrice.",
	-- ["Swim to the small island off the southern tip of {zone:1447}: {npc:8392} waits by the monument."] = "Nada hasta la islita frente a la punta sur de {zone:1447}: {npc:8392} espera junto al monumento.",
	-- ["Thaurissan Relics"] = "Reliquias Thaurissan",
	-- ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull."] = "Los ogros Pirontraña ocupan la gran roca al norte de la Vigilia, con los toscos en su lado este.\nCuidado: los Canes del Núcleo fugados (nivel 60) deambulan por las Estepas, algunos en las laderas al oeste y al sur de {area:249}: atrae a los ogros sobre la propia roca y mira alrededor antes de atraer a cada uno.",
	-- ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: the Firegut Ogres are 50 and the Ogre Mages 51, but the Brutes on the rock's east side are 52: take the ogres on the near side first and pull the Brutes one at a time.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull.\nCareful: the Firegut chiefs {npc:9602} and {npc:9604} (54) stand on the rock's east side among the Brutes: leave them be."] = "Los ogros Pirontraña ocupan la gran roca al norte de la Vigilia, con los toscos en su lado este.\nCuidado: los ogros Pirontraña son de nivel 50 y los ogros magos de 51, pero los toscos del lado este de la roca son de 52: ve primero por los ogros del lado cercano y atrae a los toscos de uno en uno.\nCuidado: los canes del Núcleo fugados (nivel 60) deambulan por las Estepas, algunos en las laderas al oeste y al sur de {area:249}: atrae a los ogros sobre la propia roca y mira alrededor antes de atraer a cada uno.\nCuidado: los jefes Pirontraña {npc:9602} y {npc:9604} (54) están en el lado este de la roca entre los toscos: déjalos en paz.",
	-- ["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it."] = "Los fantasmas altonato rondan las ruinas alrededor del santuario; los sátiros Haldarr ocupan el campamento justo al norte.",
	-- ["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it. {npc:222478} is held in the satyrs' camp: free her and walk her out."] = "Los fantasmas altonato rondan las ruinas alrededor del santuario; los sátiros Haldarr ocupan el campamento justo al norte. {npc:222478} está prisionera en el campamento de los sátiros: libérala y escóltala hasta afuera.",
	-- ["The Mosshoof Runners (45-47) graze the hills north of {area:3137}, on the way to the satyrs."] = "Los Corredores Pezuñamusgo (45-47) pastan en las colinas al norte de {area:3137}, de camino a los sátiros.",
	-- ["The Spitelash Sirens wander the ruins and the beach around the {area:1223}, just south of {npc:8395}. Only the Sirens carry the coral, not the Screamers."] = "Las sirenas Látigo de Ira deambulan por las ruinas y la playa alrededor de {area:1223}, justo al sur de {npc:8395}. Solo las sirenas llevan el coral, no las chillonas.",
	-- ["The Spitelash Warriors (46-47) and Screamers (47-48) hold the western shore north-east of the satyrs."] = "Los Guerreros Látigo de Ira (46-47) y los Chilladores Látigo de Ira (47-48) ocupan la costa oeste al noreste de los sátiros.",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. Tymor's runes stand among the ruins: use his {item:10445} on each."] = "Los nagas Látigo de Ira de {area:1221} llevan {item:13815}. Las runas de Tymor están entre las ruinas: usa su {item:10445} en cada una.",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. {npc:8507}'s four runes stand among the ruins: use his {item:10445} on each."] = "Los nagas Látigo de Ira de {area:1221} llevan {item:13815}. Las cuatro runas de {npc:8507} están entre las ruinas: usa su {item:10445} en cada una.",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. {npc:8507}'s runes stand among the ruins: use his {item:10445} on each. The naga here are the ones the top-up below asks for, so these kills count towards it."] = "Los nagas Látigo de Ira de {area:1221} llevan {item:13815}. Las runas de {npc:8507} están entre las ruinas: usa su {item:10445} en cada una. Estos nagas son los que pide la subida de nivel de abajo, así que estas muertes cuentan para ella.",
	-- ["The Spitelash naga of these ruins drop Truesong's Eldarath Relics, top-up or not. {npc:239939} (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone."] = "Los nagas Látigo de Ira de estas ruinas sueltan reliquias de Eldarath para Truesong, subas de nivel o no. {npc:239939} (52) está en las ruinas de Eldarath, al suroeste de los mirmidones: atráelo solo.",
	-- ["The Spitelash naga of these ruins drop Truesong's Eldarath Relics. {npc:239939} (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone."] = "Los nagas Látigo de Ira de estas ruinas sueltan las reliquias de Eldarath para Truesong. {npc:239939} (52) está en las ruinas de Eldarath, al suroeste de los mirmidones: atráelo solo.",
	-- ["The Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam; the mobs here are well below you now."] = "Las plumas de salvaje están en el suelo por todo {zone:1425}, al sur y al este de {area:348}, donde recorren las lechubestias; los enemigos de aquí ya están muy por debajo de tu nivel.",
	-- ["The apprentice at the top of the tower sends you back down."] = "El aprendiz de lo alto de la torre te manda de vuelta abajo.",
	-- ["The blood elves are at the {area:1220}, on the way to {npc:8420}"] = "Los elfos de sangre están en {area:1220}, de camino a {npc:8420}",
	-- ["The boat lands in {area:442}: fly straight on to {area:415}. Erelas, Jenal and Gracina take their deliveries on the {zone:1448} guide's {zone:1457} stop, which goes there anyway."] = "El barco llega a {area:442}: vuela directo a {area:415}. Erelas, Jenal y Gracina reciben sus entregas en la parada de {zone:1457} de la guía de {zone:1448}, que pasa por ahí de todos modos.",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south."] = "Los trotadores Pezuñamusgo más cercanos pastan en las colinas al noreste de {area:1224}, hacia {area:1219}; una manada mayor deambula por el terreno abierto del sur.",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south.\nCareful: the Mosshoof Coursers are 52-53, a level or two over you here: pull them one at a time from the herd's edge."] = "Los trotadores Pezuñamusgo más cercanos pastan en las colinas al noreste de {area:1224}, hacia {area:1219}; una manada mayor deambula por el terreno abierto del sur.\nCuidado: los trotadores Pezuñamusgo son de nivel 52-53, uno o dos por encima de ti aquí: atráelos de uno en uno desde el borde de la manada.",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south.\nCareful: the Mosshoof Coursers are 52-53: pull them one at a time from the herd's edge."] = "Los trotadores Pezuñamusgo más cercanos pastan en las colinas al noreste de {area:1224}, hacia {area:1219}; una manada mayor deambula por el terreno abierto del sur.\nCuidado: los trotadores Pezuñamusgo son de nivel 52-53: atráelos de uno en uno desde el borde de la manada.",
	-- ["The portal in {area:702} leads up to {zone:1457}: {npc:9047} waits in the {area:1658}, in the north of the city."] = "El portal de {area:702} sube a {zone:1457}: {npc:9047} espera en {area:1658}, en el norte de la ciudad.",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered."] = "Las reliquias son las piedras talladas dispersas por {area:250} alrededor de {area:251}: haz clic en ellas hasta recuperar la información.",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered.\nRead the tablet in the {object:147516} camp among the ruins, south-west of {area:251}, to copy the transcript.\nUse the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "Las reliquias son las piedras talladas repartidas por {area:250}, alrededor de {area:251}: haz clic en ellas hasta recuperar la información.\nLee la tablilla del campamento de {object:147516} entre las ruinas, al suroeste de {area:251}, para copiar la transcripción.\nUsa {item:12284} sobre un {npc:7047} en las laderas al este de {area:251} justo antes de que muera, luego saquea la esencia que deja.\nCuidado: un {npc:8981} (nivel 56, raro) recorre las laderas junto a las crías, y los {npc:7040} y dracónidos a su alrededor son élite: usa el Incarcinatrix sobre una cría del borde y mira alrededor antes de atraer a cada uno.",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered. Take the ones on the ruins' southern edge, nearest {area:251}.\nCareful: the ruins' War Reavers and Thaurissan Firewalkers are 53-55, and {npc:8978} (57) holds the {object:147516} camp south-west of {area:251}: take the relics at the edge of the ruins, pull one at a time, and keep away from the camp."] = "Las reliquias son las piedras talladas repartidas por {area:250}, alrededor de {area:251}: haz clic en ellas hasta recuperar la información. Toma las del borde sur de las ruinas, las más cercanas a {area:251}.\nCuidado: los atracadores de guerra y caminafuegos Thaurissan de las ruinas son de nivel 53-55, y {npc:8978} (57) ocupa el campamento Hierro Negro al suroeste de {area:251}: toma las reliquias del borde de las ruinas, atrae de uno en uno y mantente lejos del campamento.",
	-- ["The shrine lies in the south-west corner of {area:16}, south of {area:3137}."] = "El santuario está en la esquina suroeste de {area:16}, al sur de {area:3137}.",
	-- ["The shrine lies in the south-west corner of {zone:1447}, south of {area:3137}."] = "El santuario está en la esquina suroeste de {zone:1447}, al sur de {area:3137}.",
	-- ["The western shore"] = "La costa oeste",
	-- ["The wildkin are in {zone:1452}: keep it"] = "Los lechúcicos salvajes están en {zone:1452}: guárdala",
	-- ["The {area:1221}"] = "{area:1221}",
	-- ["The {area:1223}"] = "{area:1223}",
	-- ["The {quest:4296}"] = "{quest:4296}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} (level 48 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Son enemigos élite: se recomienda agruparse, busca gente con quien hacerlo. {npc:7977} (élite de nivel 48) requiere un grupo de 2. Sáltala si vas solo: la ruta te hace recuperar la experiencia matando enemigos.\n{npc:7977} recorre la orilla de {zone:1425} bajo {area:307}, desde la flecha al sur hasta cerca de 75,66 y al norte hasta cerca de 82,52: si no está en la flecha, sigue la orilla.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:9461} is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Son enemigos élite: se recomienda agruparse, busca gente con quien hacerlo. {npc:9461} es un élite de nivel 54: la mayoría de las clases lo hacen solas a nivel 56, pero puede que necesites ayuda. Sáltalo si vas solo: la ruta te hace recuperar la experiencia matando enemigos.",
	-- ["Top up first to level 52 on the Firegut Ogres (50-51) on the near side of {area:249}, north of the Vigil: the Brutes on its east side are 52-53. Or, with a group, run the {area:1417} dungeon instead."] = "Primero sube hasta el nivel 52 con los ogros Pirontraña (50-51) del lado cercano de {area:249}, al norte de la Vigilia: los toscos de su lado este son de nivel 52-53. O, con un grupo, haz en su lugar el calabozo {area:1417}.",
	-- ["Top up here to level 52 on the ogres of {area:249}, on the way to {area:251}: the hand-ins there take you to level 53. Or, with a group, run the {area:1417} dungeon instead."] = "Completa aquí hasta el nivel 52 con los ogros de {area:249}, de camino a {area:251}: las entregas de allí te llevan al nivel 53. O, con un grupo, haz en su lugar la mazmorra {area:1417}.",
	-- ["Top up to level 51.3 on the Spitelash Myrmidons (50-51) of the ruins between {npc:8395}'s camp and the north: the blood elves at {npc:8420}'s camp are 51-53. Or, with a group, run the {area:1417} dungeon instead."] = "Sube hasta el nivel 51.3 con los mirmidones Látigo de Ira (50-51) de las ruinas entre el campamento de {npc:8395} y el norte: los elfos de sangre del campamento de {npc:8420} son de nivel 51-53. O, con un grupo, haz en su lugar el calabozo {area:1417}.",
	-- ["Tymor in {zone:1455}, on the {zone:1422} guide's {zone:1455} stop: keep it"] = "Tymor en {zone:1455}, en la parada de {zone:1455} de la guía de {zone:1422}: guárdala",
	-- ["Upstairs"] = "Arriba",
	-- ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves."] = "Usa {item:12284} en una {npc:7047} en las laderas al este de {area:251} justo antes de que muera, y luego saquea la esencia que deja.",
	-- ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "Usa {item:12284} sobre un {npc:7047} en las laderas al este de {area:251} justo antes de que muera, luego saquea la esencia que deja.\nCuidado: un {npc:8981} (nivel 56, raro) recorre las laderas junto a las crías, y los {npc:7040} y dracónidos a su alrededor son élite: usa el Incarcinatrix sobre una cría del borde y mira alrededor antes de atraer a cada uno.",
	-- ["Wildkin feathers"] = "Plumas de lechúcico salvaje",
	-- ["Xylem's last task, Destroy Morphaz, is in the {area:1417}: skip it."] = "La última tarea de Xylem, Destruir a Morphaz, está en {area:1417}: sáltala.",
	-- ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from Un'Goro."] = "Tu piedra de hogar está vinculada a {zone:1455} (la guía de {zone:1425} la vincula ahí): úsala desde Un'Goro para volver a la posada.",
	-- ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn."] = "Tu piedra de hogar está vinculada a {zone:1455} (la guía de {zone:1425} la vincula ahí): úsala para volver a la posada.",
	-- ["grind on {npc:6196}"] = "farmea {npc:6196}",
	-- ["grind on {npc:6375}"] = "farmea {npc:6375}",
	-- ["grind on {npc:7033}"] = "farmea {npc:7033}",
	-- ["grind on {npc:7033}: {npc:9177} gives {quest:4283} from level 51"] = "farmea {npc:7033}: {npc:9177} da {quest:4283} desde el nivel 51",
	-- ["grind on {npc:7034}"] = "farmea {npc:7034}",
	-- ["grind on {npc:9690}"] = "farmea {npc:9690}",
	-- ["keep it: the {area:199} cauldron waits for the {zone:1422} guide"] = "guárdala: el caldero de {area:199} espera a la guía de {zone:1422}",
	-- ["keep it: the {area:199} cauldron waits for the {zone:1452} guide's Chillwind stop, at about 55"] = "guárdala: el caldero de {area:199} espera a la parada en Vientofrío de la guía de {zone:1452}, hacia el nivel 55",
	-- ["{area:197}: kill these as you meet them"] = "{area:197}: mata a estos según te los encuentres",
	-- ["{area:199} cauldron"] = "Caldero de {area:199}",
	-- ["{area:2418} sits in the south-east of the Steppes, at the top of the pass up from Redridge."] = "{area:2418} está en el sureste de las Estepas, en lo alto del paso que sube desde Crestagrana.",
	-- ["{area:3197} first, then the {zone:1428} and the {zone:1419}, then {zone:1447}."] = "Primero {area:3197}, luego {zone:1428} y {zone:1419}, y después {zone:1447}.",
	-- ["{area:3197} flight master"] = "Maestro de vuelo de {area:3197}",
	-- ["{area:442} flight master"] = "Maestro de vuelo de {area:442}",
	-- ["{item:11467}; inside"] = "{item:11467}; adentro",
	-- ["{item:20028}, from the blood elf surveyors and reclaimers"] = "{item:20028}, de los agrimensores y reclamadores elfos de sangre",
	-- ["{item:7972}: the {npc:7864}, about 10%"] = "{item:7972}: {npc:7864}, cerca del 10%",
	-- ["{npc:10778}'s ghost wanders by the farmhouse of {area:199}, west of {area:200}; her parcel lies inside."] = "El fantasma de {npc:10778} vaga junto a la granja de {area:199}, al oeste de {area:200}; su paquete está adentro.",
	-- ["{npc:10838} stands in the middle of the camp."] = "{npc:10838} está en el centro del campamento.",
	-- ["{npc:10877} rides around the city's ring on his ram: catch him as he passes."] = "{npc:10877} recorre el anillo de la ciudad montado en su carnero: atrápalo cuando pase.",
	-- ["{npc:11075} guards the cauldron in {area:199}, west of Andorhal."] = "{npc:11075} vigila el caldero de {area:199}, al oeste de Andorhal.",
	-- ["{npc:11406}: for {npc:8405} in {zone:1447}, at the end of this guide: keep it"] = "{npc:11406}: para {npc:8405} en {zone:1447}, al final de esta guía: guárdala",
	-- ["{npc:222478}, in the camp"] = "{npc:222478}, en el campamento",
	-- ["{npc:235903} camps by the road north to {npc:8420}: his satyrs are in {npc:8420}'s camp."] = "{npc:235903} acampa junto al camino al norte hacia {npc:8420}: sus sátiros están en el campamento de {npc:8420}.",
	-- ["{npc:239822}: {quest:88809}, the relics drop from the naga of the top-up ahead"] = "{npc:239822}: {quest:88809}, las reliquias las sueltan los nagas de la subida de nivel que sigue",
	-- ["{npc:239822}: {quest:88809}, the relics drop from the naga of the {area:1221} ahead"] = "{npc:239822}: {quest:88809}, las reliquias las sueltan los nagas de {area:1221}, más adelante",
	-- ["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457}, keep it"] = "{npc:239822}: {quest:92345}, para {npc:4217} en {zone:1457}, guárdala",
	-- ["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457}, on the {zone:1448} guide: keep it"] = "{npc:239822}: {quest:92345}, para {npc:4217} en {zone:1457}, en la guía de {zone:1448}: guárdala",
	-- ["{npc:266524}: {npc:266508} is in the {area:1440} caverns, on this loop"] = "{npc:266524}: {npc:266508} está en las cavernas de {area:1440}, en este recorrido",
	-- ["{npc:4217} is upstairs in the druids' building of the {area:1658}: go in by its south door."] = "{npc:4217} está arriba en el edificio de los druidas de {area:1658}: entra por su puerta sur.",
	-- ["{npc:4217}, upstairs"] = "{npc:4217}, arriba",
	-- ["{npc:5111}: the last guide binds here, so this usually ticks at once"] = "{npc:5111}: la guía anterior te vincula aquí, así que esto suele marcarse de inmediato",
	-- ["{npc:7312}, the mage trainer: for {npc:8395} in {zone:1447}, at the end of this guide: keep it"] = "{npc:7312}, el instructor de magos: para {npc:8395} en {zone:1447}, al final de esta guía: guárdala",
	-- ["{npc:7363} waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have."] = "{npc:7363} espera en {area:2517}, la colina al suroeste de la fortaleza. Los enemigos de {zone:1419} del camino sueltan los trozos draenetistas imperfectos; llévale los que tengas.",
	-- ["{npc:7740} stands beside Tyrande in the Temple of the Moon, in the south of the city."] = "{npc:7740} está junto a Tyrande en el Templo de la Luna, al sur de la ciudad.",
	-- ["{npc:7740}: {quest:162}, from {area:976}"] = "{npc:7740}: {quest:162}, desde {area:976}",
	-- ["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907} está arriba, encima de {npc:7916}: sube por adentro, la flecha no distingue los pisos.",
	-- ["{npc:8395} wants two Undamaged Hippogryph Feathers from the Thunderhead hippogryphs around his camp, the ones you top up on here: about one in three carries one."] = "{npc:8395} quiere dos plumas de hipogrifo sin estropear de los hipogrifos Cabeza de Trueno alrededor de su campamento, los mismos con los que subes de nivel aquí: más o menos uno de cada tres lleva una.",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him."] = "{npc:8420} acampa en {area:1219}, en el norte; su equipo está por todo {area:1220}, justo al sureste de él.",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: take the equipment from the camp's edge and pull the elves one at a time.\n{npc:235903}'s satyrs, rogues and hellcallers (51-53) are the Legashi around {npc:8420}'s camp; the Legashi Soulstealers, Hellraisers and Blackguards (53) further east are not part of it: stay west of them."] = "{npc:8420} acampa en {area:1219}, en el norte; su equipo está por todo {area:1220}, justo al sureste de él.\nCuidado: los peritos elfos de sangre son de nivel 51-52 y los reclamadores 52-53, con {npc:6647} (53) entre ellos: toma el equipo desde el borde del campamento y atrae a los elfos de uno en uno.\nLos sátiros, pícaros e invocainfiernos (51-53) de {npc:235903} son los Legashi alrededor del campamento de {npc:8420}; los robaalmas, alzainfiernos y canallas Legashi (53) más al este no cuentan: mantente al oeste de ellos.",
	-- ["{npc:9047}, in the {area:1658}"] = "{npc:9047}, en {area:1658}",
	-- ["{npc:9176} and the Blackrock orcs hold the camps and the stronghold at the foot of {area:254}, west of {area:251}. Pull them one at a time; every orc and worg may drop a medallion, so kill them until you have fifty."] = "{npc:9176} y los orcos Roca Negra ocupan los campamentos y el bastión al pie de {area:254}, al oeste de {area:251}. Atráelos de uno en uno; cualquier orco o huargo puede soltar un medallón, así que mátalos hasta tener cincuenta.",
	-- ["{npc:9176} and the Blackrock orcs hold the camps and the stronghold at the foot of {area:254}, west of {area:251}. Pull them one at a time; every orc and worg may drop a medallion, so kill them until you have fifty.\nCareful: {npc:9176} has a guard linked to him that joins the fight, and a second soldier patrols close by; clear the patrol before pulling.\nCareful: Firesworn, level 60 fire elementals, wander the Steppes, some between the Blackrock camps: look before each pull and let them pass."] = "{npc:9176} y los orcos Roca Negra ocupan los campamentos y la fortaleza al pie de {area:254}, al oeste de {area:251}. Atráelos de a uno; cualquier orco o huargo puede soltar un medallón, así que mátalos hasta tener cincuenta.\nCuidado: {npc:9176} tiene un guardia vinculado que se suma a la pelea, y un segundo soldado patrulla cerca; despeja la patrulla antes de atraerlo.\nCuidado: los Juramentados del Fuego, elementales de fuego de nivel 60, deambulan por las Estepas, algunos entre los campamentos Roca Negra: mira antes de atraer a cada uno y déjalos pasar.",
	-- ["{npc:9177}' next tasks ({npc:9176}, and fifty Blackrock Medallions) send you among the Blackrock orcs of 55-58 at the foot of {area:254}: skip them."] = "Las siguientes tareas de {npc:9177} ({npc:9176} y cincuenta medallones Roca Negra) te mandan entre los orcos Roca Negra de nivel 55-58 al pie de {area:254}: omítelas.",
	-- ["{npc:9177}: the Blackrock orcs drop the medallions, keep it open all through the Steppes"] = "{npc:9177}: los orcos Roca Negra sueltan los medallones; tenla abierta por todas las Estepas",
	-- ["{object:175894}, inside"] = "{object:175894}, adentro",
	-- ["{quest:3701} is a group quest at this level: its relics stand among War Reavers and Firewalkers of 53-55, with {npc:8978} (57) close by, two to five over you, and the route has no later {zone:1428} visit. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:3701} es una misión de grupo a este nivel: sus reliquias están entre atracadores de guerra y caminafuegos de nivel 53-55, con {npc:8978} (57) cerca, de dos a cinco niveles por encima de ti, y la ruta no vuelve a {zone:1428} más adelante. Se recomienda agruparse, busca gente con quien hacerla. Omítela si vas solo.",
	-- ["{zone:1447}: kill these as you meet them"] = "{zone:1447}: mata a estos según te los encuentres",
	-- ["{zone:1455} has no druid trainer"] = "{zone:1455} no tiene instructor de druidas",
	-- ["{zone:1455} has no druid trainer: take the portal up to {zone:1457} and train in the {area:1658}, then come back down to {area:702}."] = "{zone:1455} no tiene instructor de druidas: toma el portal para subir a {zone:1457} y entrena en {area:1658}; luego baja de vuelta a {area:702}.",
}
