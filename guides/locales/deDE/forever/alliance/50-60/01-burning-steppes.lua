-- German (deDE): the guide forever/alliance/50-60/01-burning-steppes (forever/alliance/50-60/01-burning-steppes.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["{zone:1455}, the {zone:1419}, and the {zone:1428} in one Eastern Kingdoms sweep before the Plaguelands."] = "",

	-- Step 1: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "Zum {zone:1455}",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {zone:1457} Darnassus
	-- was: ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from Un'Goro."] = "Dein Ruhestein ist auf {zone:1455} eingestellt (der {zone:1425}-Führer bindet ihn dort): Reise von Un'Goro zum Gasthaus zurück."
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from {zone:1457}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "Gasthaus von {zone:1455}",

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
	["The relics are in the {zone:1428}: keep it"] = "Die Relikte sind in der {zone:1428}: Behalte es",

	-- Step 6: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Flieg nach {area:144}",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "Flugmeister von {zone:1455}",

	-- Step 9: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Flieg nach {area:1537}",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "Flugmeister in {area:144}",

	-- Step 11: Fly to Aerie Peak
	-- {area:348} Aerie Peak
	["Fly to {area:348}"] = "Flieg nach {area:348}",

	-- Step 12: The Super Snapper FX
	-- {item:9328} Super Snapper FX · {zone:1425} Hinterlands · {area:307} Overlook Cliffs
	["Gammerita need not die: target her and use the {item:9328}. She is a level 48 elite, so keep your distance.\nGammerita walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Gammerita muss nicht sterben: Ziel sie an und benutze den {item:9328}. Sie ist eine Elite der Stufe 48, also halte Abstand.\nGammerita läuft die Küste von {zone:1425} unterhalb des {area:307} ab, vom Pfeil nach Süden bis etwa 75,66 und nach Norden bis etwa 82,52: Wenn sie nicht am Pfeil ist, folge der Küste.",
	-- {item:9328} Super Snapper FX
	["the {item:9328} on Gammerita: no kill"] = "den {item:9328} bei Gammerita: kein Kill",

	-- Step 13: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "Flieg nach {area:1438}",
	-- {area:348} Aerie Peak
	["{area:348} flight master"] = "Flugmeister von {area:348}",

	-- Step 17: Ambassador Ardalan
	-- {area:1438} Nethergarde Keep
	["Ardalan is inside {area:1438}."] = "Ardalan ist in {area:1438}.",
	-- {quest:2990} Thadius Grimshade
	["{quest:2990}, at the top of the keep"] = "{quest:2990}, oben in der Burg",
	-- {npc:8022} Thadius Grimshade · {item:9471} Nekrum's Medallion · {area:978} Zul'Farrak
	["{npc:8022}' next task, {item:9471}, is a {area:978} quest: skip it."] = "Die nächste Aufgabe von {npc:8022}, {item:9471}, ist eine Quest für {area:978}: Überspring sie.",
	-- {npc:3546} Bernie Heisten · {quest:87295} Deflective Surface
	["{npc:3546}: {quest:87295}, the scales come from the basilisks ahead"] = "{npc:3546}: {quest:87295}, die Schuppen stammen von den Basilisken vor dir",

	-- Step 18: Lieutenant Connar: Into the Darkness
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {area:1440} Serpent's Coil
	["{npc:266524} stands inside {area:1438}: his follow-up sends you into {area:1440} just south of the keep."] = "",

	-- Step 19: Swamp of Sorrows
	-- {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows · {npc:10996} Fallen Hero · {area:75} Stonard
	["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east."] = "Reite nach Norden aus den {zone:1419} hinaus in die {zone:1435}: Der {npc:10996} steht an der Straße, die aus den {zone:1419} kommt. Halte dich von {area:75} fern, der Stadt der Horde im Nordosten.",

	-- Step 20: Fallen Hero of the Horde
	-- was: ["Listen to his tale, then ride back south to Kum'isha."] = "Hör dir seine Geschichte an und reite dann zurück nach Süden zu Kum'isha."
	["Listen to his tale, then ride back south to the bloodmages."] = "",

	-- Step 21: Back to the Blasted Lands
	-- {zone:1419} Blasted Lands
	["Back to the {zone:1419}"] = "Zurück in die {zone:1419}",

	-- Step 22: Bloodmage Lynnore: The Burning Beast
	-- {quest:81917} Chains That Bind
	["{quest:81917}: Shadowsworn cultists at the eastern camp"] = "",

	-- Step 24: Blasted Lands: kill these as you meet them
	-- {zone:1419} Blasted Lands
	["{zone:1419}: kill these as you meet them"] = "{zone:1419}: Töte diese, sobald sie dir begegnen",
	-- {zone:1419} Blasted Lands · {npc:5982} Black Slayer · {npc:221740} Calefactus the Unleashed · {npc:247015} Vek'zol · {npc:8301} Clack the Reaver · {npc:8298} Akubar the Seer · {area:1440} Serpent's Coil · {item:8244} Flawless Draenethyst Sphere
	-- plural, as words: Starving Snickerfangs = {npc:5984} Starving Snickerfang · Scorpok Stingers = {npc:5988} Scorpok Stinger · Ashmane Boars = {npc:5992} Ashmane Boar · Redstone Basilisks = {npc:5990} Redstone Basilisk · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else.\nCareful: {npc:8301} (53, a rare scorpid) walks the north around 47,36, {npc:8298} (54, rare) the middle around 45,48, and Snickerfang Matriarchs (60) roam the ground east of here, between Kum'isha's hill and the {area:1440} (about 54-62, 31-47): give them room.\nAny mob here may drop a {item:8244}: keep it for Kum'isha."] = "Reite nach Süden zurück in die {zone:1419}, wegen der Bestien der Bloodmages: Verhungernde Kicherfänge streifen durch die trockenen Hügel südlich des Lagers der Bloodmages, Skorpokstecher huschen durch die Mitte im Norden und {npc:5982}-Geier kreisen über allem. Aschmähneneber und Rotsteinbasilisken teilen sich die Hänge südwestlich der Burg.\nVorsicht: hier streifen zwei Elites umher: {npc:221740} (50) in der Mitte der Zone um 44,34 und {npc:247015} (55) auf dem Grat um 39,32. Wenn du einen siehst, jage woanders.\nVorsicht: {npc:8301} (53, ein seltener Scorpid) wandert im Norden um 47,36, {npc:8298} (54, selten) in der Mitte um 45,48, und Snickerfang-Matriarchinnen (60) streifen östlich von hier umher, zwischen Kum'ishas Hügel und dem {area:1440} (etwa 54-62, 31-47): gib ihnen Raum.\nJeder Mob hier kann ein {item:8244} fallen lassen: behalte es für Kum'isha.",
	-- {item:8244} Flawless Draenethyst Sphere
	["{item:8244}, a rare drop"] = "{item:8244}, eine seltene Beute",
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
	["{npc:7363} walks around here: look inside the circle on the map"] = "{npc:7363} läuft hier umher: Schau in den Kreis auf der Karte",

	-- Step 28: The bloodmages
	["The bloodmages"] = "Die Blutmagier",
	-- {zone:1419} Blasted Lands
	-- was: ["Ride north to the bloodmages' camp beside the road into the {zone:1419}."] = "Reite nach Norden zum Lager der Blutmagier neben der Straße in die {zone:1419}."
	["Ride north-west to the bloodmages' camp beside the road into the {zone:1419}."] = "",
	["The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it."] = "Die zweite Stufe der Blutmagier bezahlt dieselben Teile mit einem Buff-Gegenstand und ohne Erfahrung: Überspring sie.",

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
	["Fly to {area:2418}"] = "Flieg nach {area:2418}",
	-- {area:1438} Nethergarde Keep
	["{area:1438} flight master"] = "Flugmeister von {area:1438}",

	-- Step 33: Fly to Lakeshire
	-- {area:69} Lakeshire
	["Fly to {area:69}"] = "Flieg nach {area:69}",

	-- Step 34: Morgan's Vigil flight master
	-- {area:2418} Morgan's Vigil
	["{area:2418} flight master"] = "Flugmeister von {area:2418}",
	-- {area:69} Lakeshire · {zone:1428} Burning Steppes · {area:2418} Morgan's Vigil
	["Ride east out of {area:69} and up the pass into the {zone:1428}: {area:2418} stands at the top."] = "Reite nach Osten aus {area:69} hinaus und den Pass hinauf in die {zone:1428}: {area:2418} liegt oben.",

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
	["{npc:7034}, below ground"] = "{npc:7034}, unterirdisch",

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
	["{area:250}: kill these as you meet them"] = "{area:250}: Töte sie, wenn du ihnen begegnest",
	-- {item:12284} Draco-Incarcinatrix 900 · {npc:7047} Black Broodling · {area:251} Flame Crest · {npc:8981} Malfunctioning Reaver · {npc:7040} Black Dragonspawn
	["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, Volchan (60, a rare fire elemental) roams the hills east of {area:251}, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "Benutze den {item:12284} auf einem {npc:7047} an den Hängen östlich von {area:251}, kurz bevor er stirbt, dann plündere die Essenz, die er hinterlässt.\nVorsicht: Ein {npc:8981} (Stufe 56, selten) läuft an den Hängen bei den Broodlings, Volchan (60, ein seltenes Feuerelementar) streift durch die Hügel östlich von {area:251}, und die {npc:7040} und Wyrmkin um sie herum sind Eliten: Benutze den Incarcinatrix bei einem Broodling am Rand und sieh dich vor jedem Pull um.",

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
	-- was: ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "Öffne den {item:10569} aus {zone:1427} wegen seines {item:10575}, dann sag {npc:9459}, dass du Beweise für deine Taten bringst: kein Drache zu bekämpfen.\nVorsicht: Volchan (60, ein seltenes Feuerelementar) streift durch die Hügel um {npc:9459}s Höhle: wenn er da ist, warte, bis er vorbeizieht."
	["Approach {npc:9459}'s cave from the north-west slope and slip straight inside without pulling the Frenzied Black Drakes (54, elite) outside. Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "",
	["Below ground"] = "Unter der Erde",
	-- {item:10575} Black Dragonflight Molt
	["{item:10575}, from the hoard"] = "{item:10575}, aus dem Hort",

	-- Step 47: A Taste of Flame
	-- {npc:9461} Frenzied Black Drake
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:9461} is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone."] = "Das sind Elite-Mobs: Eine Gruppe zu finden ist empfehlenswert, such Leute, mit denen du es machst. {npc:9461} ist ein Elite der Stufe 54: Die meisten Klassen können ihn mit Stufe 56 allein besiegen, aber du brauchst vielleicht Hilfe. Überspringe ihn, wenn du allein bist.",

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
	["Archesonus stands beside King Magni in the {object:171709}: the relics you read in the Steppes are his."] = "Archesonus steht neben König Magni im {object:171709}: Die Relikte, die du in der Steppe gelesen hast, gehören ihm.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {zone:1419} mob dropped a {item:8244}: Kum'isha pays for it too."] = "Ein Mob aus {zone:1419} hat einen {item:8244} fallen lassen: Kum'isha zahlt dafür ebenfalls.",
	-- ["Archesonus stands beside King Magni in the {object:171709}."] = "Archesonus steht neben König Magni im {object:171709}.",
	-- ["Back north into {area:1438}: Connar, then Danneth again once he is home. {npc:3546} takes his scales here too."] = "Zurück nach Norden in {area:1438}: Connar, dann noch einmal Danneth, sobald er zu Hause ist. {npc:3546} nimmt hier ebenfalls seine Schuppen entgegen.",
	-- ["Back north to {npc:8395}'s camp at the foot of the cliff and get off your mount: he teleports you up to Xylem again."] = "Zurück nach Norden zum Lager von {npc:8395} am Fuß der Klippe und steig vom Reittier: Er teleportiert dich wieder zu Xylem hinauf.",
	-- ["Back south-west to {area:3137}."] = "Zurück nach Südwesten zur {area:3137}.",
	-- ["Back to Truesong at {area:3137} before you hearth."] = "Zurück zu Truesong in {area:3137}, bevor du den Ruhestein benutzt.",
	-- ["Back to Truesong at {area:3137}: {zone:1448}, the next guide, is a short ride west."] = "Zurück zu Truesong bei {area:3137}: {zone:1448}, der nächste Guide, ist ein kurzer Ritt nach Westen.",
	-- ["Back to {npc:3546} in {area:1438} before you hearth."] = "Zurück zu {npc:3546} in {area:1438}, bevor du den Ruhestein benutzt.",
	-- ["Back up through {npc:8395}'s teleport."] = "Wieder hinauf durch den Teleport von {npc:8395}.",
	-- ["Bloodmages' camp"] = "Lager der Blutmagier",
	-- ["Class trainer"] = "Klassenlehrer",
	-- ["Climb back to {npc:8405} at the {area:1224}, above the ruins."] = "Klettere zurück zu {npc:8405} beim {area:1224}, oberhalb der Ruinen.",
	-- ["Climb to the top of {area:249} and plant the head in the soft dirt mound."] = "Klettere auf den {area:249} und pflanze den Kopf in den Haufen weicher Erde.",
	-- ["Druid training"] = "Druidentraining",
	-- ["East along the road to {area:1235}"] = "Nach Osten die Straße entlang zu {area:1235}",
	-- ["Ends with {quest:4808} in {area:2255}, {zone:1452}: keep it"] = "Endet bei {quest:4808} in {area:2255}, {zone:1452}: Behalte es",
	-- ["Fly from {zone:1455} to {area:150} and take the boat to {area:442}."] = "Flieg von {zone:1455} nach {area:150} und nimm das Boot nach {area:442}.",
	-- ["Fly from {zone:1455} to {area:69}."] = "Flieg von {zone:1455} nach {area:69}.",
	-- ["Fly to {area:1438}."] = "Flieg nach {area:1438}.",
	-- ["Fly to {area:150}"] = "Flieg nach {area:150}",
	-- ["Fly to {area:150} and take the boat to {area:442}, then the boat on to {area:702}."] = "Flieg nach {area:150} und nimm das Boot nach {area:442}, dann das Boot weiter nach {area:702}.",
	-- ["Fly to {area:271}"] = "Flieg nach {area:271}",
	-- ["Fly to {area:415}"] = "Flieg nach {area:415}",
	-- ["Fly to {area:702}"] = "Flieg nach {area:702}",
	-- ["Follow the road west, then climb north to the goblin camp on {area:251}."] = "Folge der Straße nach Westen und klettere dann nach Norden zum Goblinlager am {area:251}.",
	-- ["For {npc:10838} at {area:3197}, the next stop"] = "Für {npc:10838} bei {area:3197}, dem nächsten Stop",
	-- ["For {npc:34365} in Alterac, on the Western & {zone:1423} guide's ride to {area:3197}: keep it"] = "Für {npc:34365} in Alterac, auf dem Western- & {zone:1423}-Guide-Ritt nach {area:3197}: behalte es",
	-- ["For {npc:5594} in {area:976}, on the {zone:1422} guide: keep it"] = "Für {npc:5594} in {area:976}, im Guide für {zone:1422}: Behalte es",
	-- ["For {zone:1453}: keep it"] = "Für {zone:1453}: Behalte es",
	-- ["From the {area:442} dock, fly to {area:415}."] = "Flieg vom Steg in {area:442} nach {area:415}.",
	-- ["From {area:415}, ride east along the road past {area:2358} into {zone:1447}: {area:1235} lies just over the border, in {zone:1447}'s south-west corner."] = "Reite von {area:415} nach Osten die Straße entlang, an {area:2358} vorbei, nach {zone:1447}: {area:1235} liegt gleich hinter der Grenze, in der Südwestecke von {zone:1447}.",
	-- ["Get off your mount before you talk to {npc:8395}: he teleports you up to {npc:8379}'s tower on the cliff above his camp."] = "Steig von deinem Reittier ab, bevor du mit {npc:8395} sprichst: Er teleportiert dich hinauf zum Turm von {npc:8379} auf der Klippe über seinem Lager.",
	-- ["Hearth back to {zone:1455}'s inn."] = "Ruhestein zurück zum Gasthaus von {zone:1455}.",
	-- ["Help her escape the camp"] = "Hilf ihr, aus dem Lager zu fliehen",
	-- ["If you skipped {quest:4022}, grind here to level 52.08 to stay on the route's plan. Or, with a group, run the {area:1417} dungeon instead."] = "Wenn du {quest:4022} übersprungen hast, grinde hier bis Stufe 52,08, um im Plan der Route zu bleiben. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:1417}.",
	-- ["Into {zone:1447}"] = "Nach {zone:1447}",
	-- ["Just north-east of the shrine: {npc:239822} and {npc:240482} keep the Alliance camp at {area:3137}."] = "Gleich nordöstlich des Schreins: {npc:239822} und {npc:240482} halten das Lager der Allianz an der {area:3137}.",
	-- ["Kum'isha waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites. Razelikh casts {spell:2691}, {spell:8255} and Decimate, and as its health drops it adds {object:141891}, {spell:10854} and then Enrage at 15%.\nCareful: {npc:247015}, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32): take the fragments from the mobs on the way from the keep, not beside him."] = "Kum'isha wartet am {area:2517}, dem Hügel südwestlich der Festung. Die Mobs in {zone:1419} auf dem Weg lassen die Imperfect Draenethyst Fragments fallen; bring ihr, was du hast.\nVorsicht: Felcular, {npc:7664} und Ilifar sind alle Elites der Stufe 60. Razelikh wirkt {spell:2691}, {spell:8255} und Decimate, und wenn seine Gesundheit sinkt, kommen {object:141891}, {spell:10854} und bei 15 % Wutanfall hinzu.\nVorsicht: {npc:247015}, ein Elite der Stufe 55, steht bei Kum'ishas Hügel (etwa 50,35) und im Westen (etwa 39,32): Hol dir die Fragmente von den Mobs auf dem Weg von der Festung, nicht neben ihm.",
	-- ["Kum'isha waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have. Come at her hill straight from the keep, along the road, and leave by the same way.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites. Razelikh casts {spell:2691}, {spell:8255} and Decimate, and as its health drops it adds {object:141891}, {spell:10854} and then Enrage at 15%.\nCareful: {npc:247015}, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32), and the Dreadmaul and Shadowsworn camps around it are 53-55: take the fragments from the mobs on the way from the keep, not beside him."] = "Kum'isha wartet am {area:2517}, dem Hügel südwestlich der Festung. Die Mobs in den {zone:1419} auf dem Weg lassen die Unvollständigen Draenethystfragmente fallen; bring ihr, was du hast. Komm direkt von der Festung über die Straße zu ihrem Hügel und geh auf demselben Weg wieder.\nVorsicht: Felcular, {npc:7664} und Ilifar sind alle Elites der Stufe 60. Razelikh wirkt {spell:2691}, {spell:8255} und Dezimieren, und wenn seine Gesundheit sinkt, kommen {object:141891}, {spell:10854} und bei 15 % Wutanfall hinzu.\nVorsicht: {npc:247015}, ein Elite der Stufe 55, steht bei Kum'ishas Hügel (etwa 50,35) und im Westen (etwa 39,32), und die Lager der Dreadmaul und Shadowsworn ringsum sind 53-55: Hol dir die Fragmente von den Mobs auf dem Weg von der Festung, nicht neben ihm.",
	-- ["Level 51.3 on the way north"] = "Stufe 51.3 auf dem Weg nach Norden",
	-- ["Level 52"] = "Stufe 52",
	-- ["Level 52 at {area:249}"] = "Stufe 52 am {area:249}",
	-- ["Level 52.08"] = "Stufe 52,08",
	-- ["Listen to his tale, then ride back south to Kum'isha."] = "Hör dir seine Geschichte an und reite dann zurück nach Süden zu Kum'isha.",
	-- ["Mosshoof Coursers"] = "Mooshufrenner",
	-- ["Mosshoof Runners"] = "Mooshufläufer",
	-- ["On the road back south, {npc:235903} takes the satyrs."] = "Auf der Straße zurück nach Süden nimmt {npc:235903} die Satyrn an.",
	-- ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight."] = "Öffne den {item:10569} aus der {zone:1427}, um an seine {item:10575} zu kommen, und sag dann {npc:9459}, dass du einen Beweis deiner Taten bringst: Du musst keinen Drachen bekämpfen.",
	-- ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "Öffne den {item:10569} aus {zone:1427} wegen seines {item:10575}, dann sag {npc:9459}, dass du Beweise für deine Taten bringst: kein Drache zu bekämpfen.\nVorsicht: Volchan (60, ein seltenes Feuerelementar) streift durch die Hügel um {npc:9459}s Höhle: wenn er da ist, warte, bis er vorbeizieht.",
	-- ["Optional: {npc:8395} wants two Undamaged Hippogryph Feathers from the hippogryphs around his camp. The data lists no experience for it."] = "Optional: {npc:8395} will zwei Unbeschädigte Hippogryphenfedern von den Hippogryphen um sein Lager. Die Daten nennen dafür keine Erfahrung.",
	-- ["Optional: {npc:8888}'s ghost stands on his tomb on the great chain inside {area:254}, and only the dead can see him. If you die near the mountain anyway, run your spirit to him before resurrecting."] = "Optional: {npc:8888}s Geist steht auf seinem Grab an der großen Kette im {area:254}, und nur Tote können ihn sehen. Stirbst du ohnehin nahe dem Berg, lauf als Geist zu ihm, bevor du wiederbelebt wirst.",
	-- ["Portal to {zone:1438}"] = "Portal nach {zone:1438}",
	-- ["Priests and Mages trained here at the end of the Un'Goro guide"] = "Priester und Magier haben hier schon am Ende des Un'Goro-Guides trainiert",
	-- ["Read the tablet in the {object:147516} camp among the ruins, south-west of {area:251}, to copy the transcript."] = "Lies die Tafel im Lager von {object:147516} zwischen den Ruinen südwestlich des {area:251}, um die Abschrift anzufertigen.",
	-- ["Ride back east along the road to the Vigil."] = "Reite die Straße zurück nach Osten zur Wacht.",
	-- ["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else."] = "Reite zurück nach Süden in die {zone:1419} für die Bestien der Blutmagier: Verhungernde Kicherfänge streifen durch die trockenen Hügel südlich des Lagers der Blutmagier, Skorpokstecher krabbeln durch die Mitte des Nordens, und {npc:5982}-Geier kreisen über allem. Aschmähneneber und Rotsteinbasilisken teilen sich die Hänge südwestlich der Festung.\nVorsicht: Zwei Elites streifen hier umher: {npc:221740} (50) in der Mitte des Gebiets um 44,34 und {npc:247015} (55) auf dem Grat um 39,32. Siehst du einen, jage woanders.",
	-- ["Ride back south to the camp."] = "Reite zurück nach Süden zum Lager.",
	-- ["Ride back to {area:1438} and fly to {area:348}. The Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam; the mobs here are well below you now."] = "Reite zurück nach {area:1438} und flieg nach {area:348}. Die Wildekinfedern liegen überall im {zone:1425} auf dem Boden, südlich und östlich von {area:348}, wo die Eulenbestien umherstreifen; die Gegner hier sind jetzt weit unter dir.",
	-- ["Ride back west to {npc:8395}'s camp and get off your mount: he teleports you up to Xylem again."] = "Reite zurück nach Westen zum Lager von {npc:8395} und steig von deinem Reittier ab: Er teleportiert dich wieder zu Xylem hinauf.",
	-- ["Ride east along the road out of {zone:1440} into {zone:1447} to the Sentinels' camp at {area:3137}."] = "Reite die Straße nach Osten aus {zone:1440} hinaus nach {zone:1447} zum Lager der Schildwachen bei {area:3137}.",
	-- ["Ride east from Kum'isha's hill to the mouth of the {area:1440} caverns, due south of {area:1438}: Danneth hides just inside.\nCareful: Snickerfang Matriarchs (60) roam the ground between Kum'isha's hill and the caverns: watch for them on the ride and go round them, there and back.\nCareful: Shadowsworn Cultists, Thugs and Adepts (51-52) guard the caves, and the deeper chambers hold {npc:7728} (55, elite) and {npc:7666} (58, elite): stay near the mouth, pull one at a time, and lead Danneth straight out.\nWalk him out of the caves and north to {area:1438}: Connar takes him there."] = "Reite von Kum'ishas Hügel nach Osten zum Eingang der Höhlen von {area:1440}, direkt südlich von {area:1438}: Danneth versteckt sich gleich drinnen.\nVorsicht: Snickerfang-Matriarchinnen (60) streifen zwischen Kum'ishas Hügel und den Höhlen umher: Achte auf dem Ritt auf sie und reite ihnen aus dem Weg, hin und zurück.\nVorsicht: Kultisten der Schattenanbeter, Thugs und Adepts (51-52) bewachen die Höhlen, und in den tieferen Kammern halten sich {npc:7728} (55, Elite) und {npc:7666} (58, Elite) auf: Bleibe in der Nähe des Eingangs, ziehe einen nach dem anderen und führe Danneth direkt hinaus.\nGeh mit ihm aus den Höhlen und nach Norden nach {area:1438}: Dort nimmt Connar ihn entgegen.",
	-- ["Ride north from {area:271} into Alterac and west to the walls of {area:279}: {npc:34365} stands outside them. Her quest goes to {npc:266524} in {area:1438}, where this guide flies later."] = "Reite von {area:271} nach Norden ins Alteracgebirge und nach Westen zu den Mauern von {area:279}: {npc:34365} steht davor. Ihre Quest geht an {npc:266524} in {area:1438}, wohin dieser Guide später fliegt.",
	-- ["Ride north from {area:271} up the road through Alterac to {area:3197}."] = "Reite von {area:271} nach Norden die Straße durch Alterac entlang bis {area:3197}.",
	-- ["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east. Listen to his tale, then ride back south to Kum'isha."] = "Reite nach Norden aus den {zone:1419} hinaus in die {zone:1435}: Der {npc:10996} steht an der Straße, die aus den {zone:1419} kommt. Halte dich von {area:75} fern, der Stadt der Horde im Nordosten. Hör dir seine Geschichte an und reite dann zurück nach Süden zu Kum'isha.",
	-- ["Ride north out of {area:69} through the pass into the {zone:1428}; {area:2418} sits at the top, in the south-east of the Steppes."] = "Reite nach Norden aus {area:69} durch den Pass in die {zone:1428}; {area:2418} liegt oben, im Südosten der Steppe.",
	-- ["Ride north to the bloodmages' camp beside the road into the {zone:1419}."] = "Reite nach Norden zum Lager der Blutmagier neben der Straße in die {zone:1419}.",
	-- ["Ride north-east from the shrine: {npc:8405} camps at the {area:1224}, in the hills above the road."] = "Reite vom Schrein nach Nordosten: {npc:8405} lagert beim {area:1224}, in den Hügeln über der Straße.",
	-- ["Ride west out of the keep to the bloodmages' camp beside the road into the {zone:1419}."] = "Reite nach Westen aus der Festung zum Lager der Blutmagier an der Straße in den {zone:1419}.",
	-- ["Skeletal Flayers and Slavering Ghouls (50) roam the fields north of the camp; all the Scourge here drop Scourgestones.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Skelettschinder und Sabbernde Ghule (50) streifen durch die Felder nördlich des Lagers; alle Scourge hier lassen Seuchensteine fallen.\nVorsicht: Diese Untoten bemerken dich aus weiter Ferne, und andere Untote in der Nähe greifen mit ein, sobald einer gezogen wird.\nVorsicht: Der {npc:10411} (3 Spawns, 15 Min. Respawn) wird unsichtbar, wenn er nicht im Kampf ist, und ruft Steinschwingengargoyles, sobald ein Kampf beginnt.",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Skeletal Flayers und Slavering Ghouls streifen über die Felder nördlich des Lagers; alle Geißel-Mobs hier lassen Geißelsteine (Scourgestones) fallen.\nVorsicht: Diese Untoten bemerken dich schon von weitem, und weitere Untote in der Nähe schließen sich dem Kampf an, wenn einer gepullt wird.\nVorsicht: Das {npc:10411} (3 Spawns, 15 Min. Respawn) wird unsichtbar, wenn es nicht im Kampf ist, und ruft Rockwing Gargoyles, sobald ein Kampf beginnt.",
	-- ["Spitelash naga guard the {area:1221}."] = "Spitelash-Naga bewachen den {area:1221}.",
	-- ["Swim to the small island off the southern tip of {area:16}: {npc:8392} waits by the monument."] = "Schwimm zur kleinen Insel vor der Südspitze von {area:16}: {npc:8392} wartet beim Denkmal.",
	-- ["Swim to the small island off the southern tip of {zone:1447}. If {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land."] = "Schwimm zur kleinen Insel vor der Südspitze von {zone:1447}. Ist {npc:8392} nicht da, feuere deine {item:10444} ab, um ihm ein Signal zu geben, und warte, bis er landet.",
	-- ["Swim to the small island off the southern tip of {zone:1447}: {npc:8392} waits by the monument."] = "Schwimm zur kleinen Insel vor der Südspitze von {zone:1447}: {npc:8392} wartet beim Denkmal.",
	-- ["Thaurissan Relics"] = "Thauris-Relikte",
	-- ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull."] = "Die Oger der Feuermägen halten den großen Felsen nördlich der Wacht, mit den Schlägern auf seiner Ostseite.\nVorsicht: Entkommene Kernhunde (Stufe 60) streifen durch die Steppe, ein paar an den Hängen westlich und südlich von {area:249}: Zieh die Oger auf dem Felsen selbst und sieh dich vor jedem Pull um.",
	-- ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: the Firegut Ogres are 50 and the Ogre Mages 51, but the Brutes on the rock's east side are 52: take the ogres on the near side first and pull the Brutes one at a time.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull.\nCareful: the Firegut chiefs {npc:9602} and {npc:9604} (54) stand on the rock's east side among the Brutes: leave them be."] = "Die Feuerdarm-Ogren halten den großen Felsen nördlich der Wache, mit den Schlägern auf seiner Ostseite.\nVorsicht: die Feuerdarm-Ogren sind 50 und die Ogre-Magier 51, aber die Schläger auf der Ostseite des Felsens sind 52: nimm zuerst die Ogren auf der nahen Seite und ziehe die Schläger einzeln.\nVorsicht: Entkommene Kernhunde (Stufe 60) streifen durch die Steppen, einige auf den Hängen westlich und südlich von {area:249}: ziehe die Ogren auf dem Felsen selbst und schau vor jedem Zug umher.\nVorsicht: die Feuerdarm-Häuptlinge {npc:9602} und {npc:9604} (54) stehen auf der Ostseite des Felsens zwischen den Schlägern: lass sie in Ruhe.",
	-- ["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it."] = "Die Geister der Hochgeborenen spuken in den Ruinen um den Schrein; die Satyrn der Haldarr halten das Lager gleich nördlich davon.",
	-- ["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it. {npc:222478} is held in the satyrs' camp: free her and walk her out."] = "Die Geister der Hochgeborenen spuken in den Ruinen um den Schrein; die Satyrn der Haldarr halten das Lager gleich nördlich davon. {npc:222478} wird im Lager der Satyrn gefangen gehalten: Befreie sie und geleite sie hinaus.",
	-- ["The Mosshoof Runners (45-47) graze the hills north of {area:3137}, on the way to the satyrs."] = "Die Mooshufläufer (45-47) grasen in den Hügeln nördlich der {area:3137}, auf dem Weg zu den Satyrn.",
	-- ["The Spitelash Sirens wander the ruins and the beach around the {area:1223}, just south of {npc:8395}. Only the Sirens carry the coral, not the Screamers."] = "Die Spitelash Sirens streifen durch die Ruinen und über den Strand um {area:1223}, gleich südlich von {npc:8395}. Nur die Sirens tragen die Koralle, nicht die Screamers.",
	-- ["The Spitelash Warriors (46-47) and Screamers (47-48) hold the western shore north-east of the satyrs."] = "Die Krieger der Grollflossen (46-47) und Kreischer (47-48) halten die Westküste nordöstlich der Satyrn.",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. Tymor's runes stand among the ruins: use his {item:10445} on each."] = "Die Spitelash-Naga von {area:1221} tragen {item:13815}. Tymors Runen stehen zwischen den Ruinen: benutze sein {item:10445} auf jede.",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. {npc:8507}'s four runes stand among the ruins: use his {item:10445} on each."] = "Die Naga der Grollflossen in {area:1221} tragen {item:13815}. Die vier Runen von {npc:8507} stehen zwischen den Ruinen: Benutze sein {item:10445} an jeder.",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. {npc:8507}'s runes stand among the ruins: use his {item:10445} on each. The naga here are the ones the top-up below asks for, so these kills count towards it."] = "Die Naga der Grollflossen in {area:1221} tragen {item:13815}. Die Runen von {npc:8507} stehen zwischen den Ruinen: Benutze sein {item:10445} an jeder. Die Naga hier sind genau die, die das Grinden unten verlangt, diese Kills zählen also dafür mit.",
	-- ["The Spitelash naga of these ruins drop Truesong's Eldarath Relics, top-up or not. {npc:239939} (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone."] = "Die Naga der Grollflossen in diesen Ruinen lassen Relikte von Eldarath fallen, ob du grindest oder nicht. {npc:239939} (52) steht in den Ruinen von Eldarath, südwestlich der Myrmidonen: Zieh ihn allein.",
	-- ["The Spitelash naga of these ruins drop Truesong's Eldarath Relics. {npc:239939} (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone."] = "Die Spitelash-Naga dieser Ruinen lassen Truesong's Relikte von Eldarath fallen. {npc:239939} (52) steht in den Ruinen von Eldarath, südwestlich der Myrmidons: Ziehe ihn allein.",
	-- ["The Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam; the mobs here are well below you now."] = "Die Wildkin Feathers liegen im {zone:1425} auf dem Boden, südlich und östlich von {area:348}, wo die Eulenbestien umherziehen; die Mobs hier sind jetzt weit unter deiner Stufe.",
	-- ["The apprentice at the top of the tower sends you back down."] = "Der Lehrling oben im Turm schickt dich wieder nach unten.",
	-- ["The blood elves are at the {area:1220}, on the way to {npc:8420}"] = "Die Blutelfen sind im {area:1220}, auf dem Weg zu {npc:8420}",
	-- ["The boat lands in {area:442}: fly straight on to {area:415}. Erelas, Jenal and Gracina take their deliveries on the {zone:1448} guide's {zone:1457} stop, which goes there anyway."] = "Das Boot legt in {area:442} an: flieg direkt weiter nach {area:415}. Erelas, Jenal und Gracina nehmen ihre Lieferungen auf dem Stopp des {zone:1448}-Guides in {zone:1457} entgegen, der sowieso dorthin führt.",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south."] = "Die nächsten Mooshufrenner grasen in den Hügeln nordöstlich des {area:1224}, Richtung {area:1219}; eine größere Herde streift durch das offene Gelände im Süden.",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south.\nCareful: the Mosshoof Coursers are 52-53, a level or two over you here: pull them one at a time from the herd's edge."] = "Die nächsten Mooshufrenner grasen in den Hügeln nordöstlich des {area:1224}, Richtung {area:1219}; eine größere Herde streift durch das offene Gelände im Süden.\nVorsicht: Die Mooshufrenner sind 52-53, hier ein oder zwei Stufen über dir: Zieh sie einzeln vom Rand der Herde.",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south.\nCareful: the Mosshoof Coursers are 52-53: pull them one at a time from the herd's edge."] = "Die nächsten Mooshufrenner grasen an den Hügeln nordöstlich des {area:1224}, Richtung {area:1219}; eine größere Herde zieht im offenen Gelände im Süden umher.\nVorsicht: Die Mooshufrenner sind 52-53: zieh sie einzeln vom Rand der Herde.",
	-- ["The portal in {area:702} leads up to {zone:1457}: {npc:9047} waits in the {area:1658}, in the north of the city."] = "Das Portal in {area:702} führt hinauf nach {zone:1457}: {npc:9047} wartet im {area:1658}, im Norden der Stadt.",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered."] = "Die Relikte sind die behauenen Steine, verstreut in den {area:250} um den {area:251}: Klick sie an, bis die Informationen geborgen sind.",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered.\nRead the tablet in the {object:147516} camp among the ruins, south-west of {area:251}, to copy the transcript.\nUse the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "Die Relikte sind die geschnitzten Steine, die über {area:250} um {area:251} verstreut liegen: Klicke sie an, bis die Informationen wiederhergestellt sind.\nLies die Tafel im Lager {object:147516} inmitten der Ruinen, südwestlich von {area:251}, um das Protokoll zu kopieren.\nBenutze {item:12284} an einem {npc:7047} an den Hängen östlich von {area:251}, kurz bevor er stirbt, und plündere dann die Essenz, die er hinterlässt.\nVorsicht: An den Hängen bei den Brutlingen läuft {npc:8981} (Stufe 56, Rare) umher, und {npc:7040} und die Wyrmkin um sie herum sind Elite: Benutze die Incarcinatrix an einem Brutling am Rand und sieh dich vor jedem Pull um.",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered. Take the ones on the ruins' southern edge, nearest {area:251}.\nCareful: the ruins' War Reavers and Thaurissan Firewalkers are 53-55, and {npc:8978} (57) holds the {object:147516} camp south-west of {area:251}: take the relics at the edge of the ruins, pull one at a time, and keep away from the camp."] = "Die Relikte sind die geschnitzten Steine, die über {area:250} um {area:251} verstreut liegen: Klicke sie an, bis die Informationen wiederhergestellt sind. Nimm die am Südrand der Ruinen, am nächsten zu {area:251}.\nVorsicht: Die Kriegshäscher und Thaurissanischen Feuerwandler der Ruinen sind 53-55, und {npc:8978} (57) hält das Lager {object:147516} südwestlich von {area:251}: Nimm die Relikte am Rand der Ruinen, zieh die Gegner einzeln und halte dich vom Lager fern.",
	-- ["The shrine lies in the south-west corner of {area:16}, south of {area:3137}."] = "Der Schrein liegt in der Südwestecke von {area:16}, südlich von {area:3137}.",
	-- ["The shrine lies in the south-west corner of {zone:1447}, south of {area:3137}."] = "Der Schrein liegt in der Südwestecke von {zone:1447}, südlich von {area:3137}.",
	-- ["The western shore"] = "Die Westküste",
	-- ["The wildkin are in {zone:1452}: keep it"] = "Die Wildekin sind in {zone:1452}: Behalte es",
	-- ["The {area:1221}"] = "{area:1221}",
	-- ["The {area:1223}"] = "{area:1223}",
	-- ["The {quest:4296}"] = "{quest:4296}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} (level 48 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Das sind Elitegegner: Gruppenspiel wird empfohlen, such dir Leute dafür. {npc:7977} (Stufe 48, Elite) braucht eine Gruppe von 2. Überspring es, wenn du allein bist: Die Route lässt dich die EP wieder ergrinden.\n{npc:7977} wandert am Ufer des {zone:1425} unterhalb der {area:307} entlang, vom Pfeil nach Süden bis etwa 75,66 und nach Norden bis etwa 82,52: Ist sie nicht beim Pfeil, folge dem Ufer.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:9461} is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Das sind Elite-Mobs: Sich zusammenzutun wird empfohlen, such dir Leute dafür. {npc:9461} ist ein Elite der Stufe 54: Die meisten Klassen schaffen ihn auf Stufe 56 allein, aber vielleicht brauchst du Hilfe. Überspring ihn, wenn du allein bist: Die Route lässt dich die EP wieder hereingrinden.",
	-- ["Top up first to level 52 on the Firegut Ogres (50-51) on the near side of {area:249}, north of the Vigil: the Brutes on its east side are 52-53. Or, with a group, run the {area:1417} dungeon instead."] = "Grinde zuerst auf Stufe 52 an den Ogern der Feuermägen (50-51) auf der nahen Seite von {area:249}, nördlich der Wacht: Die Schläger auf der Ostseite sind 52-53. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:1417}.",
	-- ["Top up here to level 52 on the ogres of {area:249}, on the way to {area:251}: the hand-ins there take you to level 53. Or, with a group, run the {area:1417} dungeon instead."] = "Grinde hier auf Stufe 52 an den Ogern von {area:249}, auf dem Weg nach {area:251}: Die Abgaben dort bringen dich auf Stufe 53. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:1417}.",
	-- ["Top up to level 51.3 on the Spitelash Myrmidons (50-51) of the ruins between {npc:8395}'s camp and the north: the blood elves at {npc:8420}'s camp are 51-53. Or, with a group, run the {area:1417} dungeon instead."] = "Grinde auf Stufe 51.3 an den Myrmidonen der Grollflossen (50-51) in den Ruinen zwischen dem Lager von {npc:8395} und dem Norden: Die Blutelfen im Lager von {npc:8420} sind 51-53. Oder lauf mit einer Gruppe stattdessen den Dungeon {area:1417}.",
	-- ["Tymor in {zone:1455}, on the {zone:1422} guide's {zone:1455} stop: keep it"] = "Tymor in {zone:1455}, im {zone:1422}-Guide an dessen {zone:1455}-Stopp: Behalte es",
	-- ["Upstairs"] = "Oben",
	-- ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves."] = "Benutze die {item:12284} an einem {npc:7047} an den Hängen östlich des {area:251} kurz vor seinem Tod und plündere dann die Essenz, die er hinterlässt.",
	-- ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "Benutze {item:12284} an einem {npc:7047} an den Hängen östlich von {area:251}, kurz bevor er stirbt, und plündere dann die Essenz, die er hinterlässt.\nVorsicht: An den Hängen bei den Brutlingen läuft {npc:8981} (Stufe 56, Rare) umher, und {npc:7040} und die Wyrmkin um sie herum sind Elite: Benutze die Incarcinatrix an einem Brutling am Rand und sieh dich vor jedem Pull um.",
	-- ["Wildkin feathers"] = "Wildekinfedern",
	-- ["Xylem's last task, Destroy Morphaz, is in the {area:1417}: skip it."] = "Xylems letzte Aufgabe, Destroy Morphaz, liegt im {area:1417}: Überspring sie.",
	-- ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from Un'Goro."] = "Dein Ruhestein ist auf {zone:1455} eingestellt (der {zone:1425}-Führer bindet ihn dort): Reise von Un'Goro zum Gasthaus zurück.",
	-- ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn."] = "Dein Ruhestein ist auf {zone:1455} gesetzt (der Guide für {zone:1425} bindet ihn dort): Kehr mit ihm zum Gasthaus zurück.",
	-- ["grind on {npc:6196}"] = "Grinde an {npc:6196}",
	-- ["grind on {npc:6375}"] = "Grinde an {npc:6375}",
	-- ["grind on {npc:7033}"] = "Grinde an {npc:7033}",
	-- ["grind on {npc:7033}: {npc:9177} gives {quest:4283} from level 51"] = "Grinde an {npc:7033}: {npc:9177} gibt dir {quest:4283} ab Stufe 51",
	-- ["grind on {npc:7034}"] = "Grinde an {npc:7034}",
	-- ["grind on {npc:9690}"] = "Grinde an {npc:9690}",
	-- ["keep it: the {area:199} cauldron waits for the {zone:1422} guide"] = "Behalte es: Der Kessel von {area:199} wartet auf den Guide für {zone:1422}",
	-- ["keep it: the {area:199} cauldron waits for the {zone:1452} guide's Chillwind stop, at about 55"] = "Behalte sie: Der Kessel von {area:199} wartet auf den Halt im Lager Kühlwind im Guide für {zone:1452}, etwa auf Stufe 55",
	-- ["{area:197}: kill these as you meet them"] = "{area:197}: Töte sie, wenn du ihnen begegnest",
	-- ["{area:199} cauldron"] = "Kessel im {area:199}",
	-- ["{area:2418} sits in the south-east of the Steppes, at the top of the pass up from Redridge."] = "{area:2418} liegt im Südosten der Steppe, oben am Pass von Rotkammgebirge herauf.",
	-- ["{area:3197} first, then the {zone:1428} and the {zone:1419}, then {zone:1447}."] = "Zuerst {area:3197}, dann {zone:1428} und {zone:1419}, danach {zone:1447}.",
	-- ["{area:3197} flight master"] = "Flugmeister in {area:3197}",
	-- ["{area:442} flight master"] = "Flugmeister von {area:442}",
	-- ["{item:11467}; inside"] = "{item:11467}; drinnen",
	-- ["{item:20028}, from the blood elf surveyors and reclaimers"] = "{item:20028}, von den Blutelfen-Vermessern und -Rückgewinnern",
	-- ["{item:7972}: the {npc:7864}, about 10%"] = "{item:7972}: der {npc:7864}, etwa 10%",
	-- ["{npc:10778}'s ghost wanders by the farmhouse of {area:199}, west of {area:200}; her parcel lies inside."] = "{npc:10778}s Geist wandert beim Bauernhaus im {area:199} umher, westlich von {area:200}; ihr Paket liegt drinnen.",
	-- ["{npc:10838} stands in the middle of the camp."] = "{npc:10838} steht mitten im Lager.",
	-- ["{npc:10877} rides around the city's ring on his ram: catch him as he passes."] = "{npc:10877} reitet auf seinem Widder um den Stadtring: Fange ihn, wenn er vorbeikommt.",
	-- ["{npc:11075} guards the cauldron in {area:199}, west of Andorhal."] = "{npc:11075} bewacht den Kessel im {area:199}, westlich von Andorhal.",
	-- ["{npc:11406}: for {npc:8405} in {zone:1447}, at the end of this guide: keep it"] = "{npc:11406}: für {npc:8405} in {zone:1447}, am Ende dieses Guides: behalte es",
	-- ["{npc:222478}, in the camp"] = "{npc:222478}, im Lager",
	-- ["{npc:235903} camps by the road north to {npc:8420}: his satyrs are in {npc:8420}'s camp."] = "{npc:235903} lagert an der Straße nach Norden zu {npc:8420}: Seine Satyrn sind im Lager von {npc:8420}.",
	-- ["{npc:239822}: {quest:88809}, the relics drop from the naga of the top-up ahead"] = "{npc:239822}: {quest:88809}, die Relikte lassen die Naga fallen, an denen du gleich auflevelst",
	-- ["{npc:239822}: {quest:88809}, the relics drop from the naga of the {area:1221} ahead"] = "{npc:239822}: {quest:88809}, die Relikte fallen von den Naga im voraus liegenden {area:1221}",
	-- ["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457}, keep it"] = "{npc:239822}: {quest:92345}, für {npc:4217} in {zone:1457}, behalte sie",
	-- ["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457}, on the {zone:1448} guide: keep it"] = "{npc:239822}: {quest:92345}, für {npc:4217} in {zone:1457}, im Guide für {zone:1448}: Behalte es",
	-- ["{npc:266524}: {npc:266508} is in the {area:1440} caverns, on this loop"] = "{npc:266524}: {npc:266508} ist in den Höhlen von {area:1440}, auf dieser Schleife",
	-- ["{npc:4217} is upstairs in the druids' building of the {area:1658}: go in by its south door."] = "{npc:4217} ist oben im Gebäude der Druiden in der {area:1658}: Geh durch die Südtür hinein.",
	-- ["{npc:4217}, upstairs"] = "{npc:4217}, oben",
	-- ["{npc:5111}: the last guide binds here, so this usually ticks at once"] = "{npc:5111}: Der letzte Guide bindet dich hier, daher ist das meist sofort abgehakt",
	-- ["{npc:7312}, the mage trainer: for {npc:8395} in {zone:1447}, at the end of this guide: keep it"] = "{npc:7312}, der Magierlehrer: für {npc:8395} in {zone:1447}, am Ende dieses Guides: Behalte es",
	-- ["{npc:7363} waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have."] = "{npc:7363} wartet beim {area:2517}, dem Hügel südwestlich der Burg. Die Gegner der {zone:1419} unterwegs lassen die Unvollständigen Draenethystfragmente fallen; bring ihr, was du hast.",
	-- ["{npc:7740} stands beside Tyrande in the Temple of the Moon, in the south of the city."] = "{npc:7740} steht neben Tyrande im Tempel des Mondes, im Süden der Stadt.",
	-- ["{npc:7740}: {quest:162}, from {area:976}"] = "{npc:7740}: {quest:162}, aus {area:976}",
	-- ["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907} steht oben, über {npc:7916}: Geh drinnen nach oben, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- ["{npc:8395} wants two Undamaged Hippogryph Feathers from the Thunderhead hippogryphs around his camp, the ones you top up on here: about one in three carries one."] = "{npc:8395} will zwei Unbeschädigte Hippogryphenfedern von den Donnerkopfhippogryphen um sein Lager, an denen du hier auch Erfahrung sammelst: Etwa jeder dritte trägt eine.",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him."] = "{npc:8420} lagert bei {area:1219} im Norden; seine Ausrüstung liegt überall in {area:1220} gleich südöstlich von ihm verstreut.",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: take the equipment from the camp's edge and pull the elves one at a time.\n{npc:235903}'s satyrs, rogues and hellcallers (51-53) are the Legashi around {npc:8420}'s camp; the Legashi Soulstealers, Hellraisers and Blackguards (53) further east are not part of it: stay west of them."] = "{npc:8420} lagert am {area:1219} im Norden; seine Ausrüstung liegt überall im {area:1220} gleich südöstlich von ihm.\nVorsicht: Die Blutelfenfeldmesser sind 51-52 und die Rückeroberer 52-53, mit {npc:6647} (53) unter ihnen: Nimm die Ausrüstung vom Rand des Lagers und zieh die Elfen einzeln.\nDie Satyrn, Schurken und Höllenrufer (51-53) für {npc:235903} sind die Legashi um das Lager von {npc:8420}; die Seelenräuber, Höllenschürer und Schwarzgardisten der Legashi (53) weiter östlich gehören nicht dazu: Bleib westlich von ihnen.",
	-- ["{npc:9047}, in the {area:1658}"] = "{npc:9047}, im {area:1658}",
	-- ["{npc:9176} and the Blackrock orcs hold the camps and the stronghold at the foot of {area:254}, west of {area:251}. Pull them one at a time; every orc and worg may drop a medallion, so kill them until you have fifty."] = "{npc:9176} und die Orcs der Blackrock halten die Lager und die Festung am Fuß des {area:254}, westlich des {area:251}. Zieh sie einzeln; jeder Orc und Worg kann ein Medaillon fallen lassen, töte sie also, bis du fünfzig hast.",
	-- ["{npc:9176} and the Blackrock orcs hold the camps and the stronghold at the foot of {area:254}, west of {area:251}. Pull them one at a time; every orc and worg may drop a medallion, so kill them until you have fifty.\nCareful: {npc:9176} has a guard linked to him that joins the fight, and a second soldier patrols close by; clear the patrol before pulling.\nCareful: Firesworn, level 60 fire elementals, wander the Steppes, some between the Blackrock camps: look before each pull and let them pass."] = "{npc:9176} und die Orcs des Schwarzfels halten die Lager und die Festung am Fuß von {area:254}, westlich von {area:251}. Zieh sie einzeln heran; jeder Orc und Worg kann ein Medaillon fallen lassen, also töte sie, bis du fünfzig hast.\nVorsicht: {npc:9176} hat eine Wache bei sich, die sich dem Kampf anschließt, und ein zweiter Soldat patrouilliert in der Nähe; räume die Patrouille, bevor du pullst.\nVorsicht: Feuergeschworene, Feuerelementare der Stufe 60, wandern durch die Steppe, manche zwischen den Lagern des Schwarzfels: Sieh dich vor jedem Pull um und lass sie vorbeiziehen.",
	-- ["{npc:9177}' next tasks ({npc:9176}, and fifty Blackrock Medallions) send you among the Blackrock orcs of 55-58 at the foot of {area:254}: skip them."] = "Die nächsten Aufgaben von {npc:9177} ({npc:9176} und fünfzig Medaillons der Blackrock) schicken dich zu den Orcs der Blackrock (55-58) am Fuß des {area:254}: Überspring sie.",
	-- ["{npc:9177}: the Blackrock orcs drop the medallions, keep it open all through the Steppes"] = "{npc:9177}: Die Orcs der Blackrock lassen die Medaillons fallen, lass sie die ganze Steppe über offen",
	-- ["{object:175894}, inside"] = "{object:175894}, drinnen",
	-- ["{quest:3701} is a group quest at this level: its relics stand among War Reavers and Firewalkers of 53-55, with {npc:8978} (57) close by, two to five over you, and the route has no later {zone:1428} visit. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:3701} ist auf dieser Stufe eine Gruppenquest: Ihre Relikte stehen zwischen Kriegshäschern und Feuerwandlern der Stufe 53-55, mit {npc:8978} (57) in der Nähe, zwei bis fünf Stufen über dir, und die Route kehrt nicht mehr in die {zone:1428} zurück. Gruppenspiel wird empfohlen, such dir Leute dafür. Überspring sie, wenn du allein bist.",
	-- ["{zone:1447}: kill these as you meet them"] = "{zone:1447}: Töte sie, wenn du ihnen begegnest",
	-- ["{zone:1455} has no druid trainer"] = "{zone:1455} hat keinen Druidenlehrer",
	-- ["{zone:1455} has no druid trainer: take the portal up to {zone:1457} and train in the {area:1658}, then come back down to {area:702}."] = "{zone:1455} hat keinen Druidenlehrer: Nimm das Portal hinauf nach {zone:1457} und trainiere im {area:1658}, dann komm zurück hinab nach {area:702}.",
}
