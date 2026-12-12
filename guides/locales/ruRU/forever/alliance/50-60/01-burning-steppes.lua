-- Russian (ruRU): the guide forever/alliance/50-60/01-burning-steppes (forever/alliance/50-60/01-burning-steppes.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["{zone:1455}, the {zone:1419}, and the {zone:1428} in one Eastern Kingdoms sweep before the Plaguelands."] = "",

	-- Step 1: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "В таверну: {zone:1455}",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {zone:1457} Darnassus
	-- was: ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn."] = "Ваш камень возвращения привязан к городу {zone:1455} (его привязывает там гайд по зоне {zone:1425}): вернитесь в таверну."
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from {zone:1457}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "Таверна: {zone:1455}",

	-- Step 2: Tymor
	-- {npc:8507} Tymor · {object:32362} Mystic Ward
	["Hand Arcane Runes' follow-up to {npc:8507} in the {object:32362}."] = "",

	-- Step 3: Laris Geardawdle
	-- {zone:1448} Felwood · {npc:9616} Laris Geardawdle · {object:32356} Hall of Explorers
	["Hand the filled {zone:1448} ooze jars to {npc:9616} in the {object:32356}."] = "",
	-- {npc:9616} Laris Geardawdle
	["{npc:9616}' next task fills his jars in Un'Goro: skip it."] = "",

	-- Step 5: Royal Historian Archesonus
	-- {object:171709} High Seat · {quest:3701} The Smoldering Ruins of Thaurissan · {area:251} Flame Crest
	["Archesonus stands beside King Magni in the {object:171709}: take {quest:3701} for the southern ruins below {area:251} (now at level 54-55)."] = "",
	-- {zone:1428} Burning Steppes
	["The relics are in the {zone:1428}: keep it"] = "Реликвии – в зоне {zone:1428}: сохраните",

	-- Step 6: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Летите сюда: {area:144}",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "Распорядитель полетов ({zone:1455})",

	-- Step 9: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Лететь в {area:1537}",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "Распорядитель полетов: {area:144}",

	-- Step 11: Fly to Aerie Peak
	-- {area:348} Aerie Peak
	["Fly to {area:348}"] = "Летите сюда: {area:348}",

	-- Step 12: The Super Snapper FX
	-- {item:9328} Super Snapper FX · {zone:1425} Hinterlands · {area:307} Overlook Cliffs
	["Gammerita need not die: target her and use the {item:9328}. She is a level 48 elite, so keep your distance.\nGammerita walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "",
	-- {item:9328} Super Snapper FX
	["the {item:9328} on Gammerita: no kill"] = "",

	-- Step 13: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "Летите в {area:1438}",
	-- {area:348} Aerie Peak
	["{area:348} flight master"] = "Распорядитель полетов: {area:348}",

	-- Step 17: Ambassador Ardalan
	-- {area:1438} Nethergarde Keep
	["Ardalan is inside {area:1438}."] = "Ардалан находится внутри крепости ({area:1438}).",
	-- {quest:2990} Thadius Grimshade
	["{quest:2990}, at the top of the keep"] = "{quest:2990}, на вершине крепости",
	-- {npc:8022} Thadius Grimshade · {item:9471} Nekrum's Medallion · {area:978} Zul'Farrak
	["{npc:8022}' next task, {item:9471}, is a {area:978} quest: skip it."] = "Следующее поручение {npc:8022}, {item:9471}, — задание для подземелья {area:978}: пропустите.",
	-- {npc:3546} Bernie Heisten · {quest:87295} Deflective Surface
	["{npc:3546}: {quest:87295}, the scales come from the basilisks ahead"] = "{npc:3546}: «{quest:87295}», чешуя – с василисков впереди",

	-- Step 18: Lieutenant Connar: Into the Darkness
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {area:1440} Serpent's Coil
	["{npc:266524} stands inside {area:1438}: his follow-up sends you into {area:1440} just south of the keep."] = "",

	-- Step 19: Swamp of Sorrows
	-- {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows · {npc:10996} Fallen Hero · {area:75} Stonard
	["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east."] = "Езжайте на север из зоны {zone:1419} в зону {zone:1435}: {npc:10996} стоит у дороги, ведущей из зоны {zone:1419}. Держитесь подальше от места {area:75} – это город Орды на северо-востоке.",

	-- Step 20: Fallen Hero of the Horde
	-- was: ["Listen to his tale, then ride back south to Kum'isha."] = "Выслушайте его рассказ, затем езжайте назад на юг к Кум'ише."
	["Listen to his tale, then ride back south to the bloodmages."] = "",

	-- Step 21: Back to the Blasted Lands
	-- {zone:1419} Blasted Lands
	["Back to the {zone:1419}"] = "Назад в зону {zone:1419}",

	-- Step 22: Bloodmage Lynnore: The Burning Beast
	-- {quest:81917} Chains That Bind
	["{quest:81917}: Shadowsworn cultists at the eastern camp"] = "",

	-- Step 24: Blasted Lands: kill these as you meet them
	-- {zone:1419} Blasted Lands
	["{zone:1419}: kill these as you meet them"] = "{zone:1419}: убивайте их по пути",
	-- {zone:1419} Blasted Lands · {npc:5982} Black Slayer · {npc:221740} Calefactus the Unleashed · {npc:247015} Vek'zol · {npc:8301} Clack the Reaver · {npc:8298} Akubar the Seer · {area:1440} Serpent's Coil · {item:8244} Flawless Draenethyst Sphere
	-- plural, as words: Starving Snickerfangs = {npc:5984} Starving Snickerfang · Scorpok Stingers = {npc:5988} Scorpok Stinger · Ashmane Boars = {npc:5992} Ashmane Boar · Redstone Basilisks = {npc:5990} Redstone Basilisk · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else.\nCareful: {npc:8301} (53, a rare scorpid) walks the north around 47,36, {npc:8298} (54, rare) the middle around 45,48, and Snickerfang Matriarchs (60) roam the ground east of here, between Kum'isha's hill and the {area:1440} (about 54-62, 31-47): give them room.\nAny mob here may drop a {item:8244}: keep it for Kum'isha."] = "",
	-- {item:8244} Flawless Draenethyst Sphere
	["{item:8244}, a rare drop"] = "",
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
	["{npc:7363} walks around here: look inside the circle on the map"] = "",

	-- Step 28: The bloodmages
	["The bloodmages"] = "Маги крови",
	-- {zone:1419} Blasted Lands
	-- was: ["Ride north to the bloodmages' camp beside the road into the {zone:1419}."] = "Езжайте на север к лагерю магов крови у дороги в зону {zone:1419}."
	["Ride north-west to the bloodmages' camp beside the road into the {zone:1419}."] = "",
	["The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it."] = "Вторая ступень заданий магов крови платит за те же части предметом-усилением без опыта: пропустите.",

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
	["Fly to {area:2418}"] = "Летите сюда: {area:2418}",
	-- {area:1438} Nethergarde Keep
	["{area:1438} flight master"] = "Распорядитель полетов: {area:1438}",

	-- Step 33: Fly to Lakeshire
	-- {area:69} Lakeshire
	["Fly to {area:69}"] = "Летите сюда: {area:69}",

	-- Step 34: Morgan's Vigil flight master
	-- {area:2418} Morgan's Vigil
	["{area:2418} flight master"] = "Распорядитель полетов: {area:2418}",
	-- {area:69} Lakeshire · {zone:1428} Burning Steppes · {area:2418} Morgan's Vigil
	["Ride east out of {area:69} and up the pass into the {zone:1428}: {area:2418} stands at the top."] = "Езжайте на восток из места {area:69} и вверх по перевалу в зону {zone:1428}: {area:2418} – наверху.",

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
	["{npc:7034}, below ground"] = "{npc:7034}, под землей",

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
	["{area:250}: kill these as you meet them"] = "{area:250}: убивайте их по пути",
	-- {item:12284} Draco-Incarcinatrix 900 · {npc:7047} Black Broodling · {area:251} Flame Crest · {npc:8981} Malfunctioning Reaver · {npc:7040} Black Dragonspawn
	-- was: ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "Используйте {item:12284} на существе {npc:7047} на склонах к востоку от места {area:251} прямо перед его смертью, затем заберите оставшуюся эссенцию.\nОсторожно: {npc:8981} (56-й уровень, редкий) ходит по склонам у детенышей, а {npc:7040} и драконы вокруг них – элитные: используйте инкарцинатор на детеныше с краю и осматривайтесь перед каждым нападением."
	["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, Volchan (60, a rare fire elemental) roams the hills east of {area:251}, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "",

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
	["Approach {npc:9459}'s cave from the north-west slope and slip straight inside without pulling the Frenzied Black Drakes (54, elite) outside. Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "",
	["Below ground"] = "Под землей",
	-- {item:10575} Black Dragonflight Molt
	["{item:10575}, from the hoard"] = "{item:10575}, из клада",

	-- Step 47: A Taste of Flame
	-- {npc:9461} Frenzied Black Drake
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:9461} is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone."] = "",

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
	["Archesonus stands beside King Magni in the {object:171709}: the relics you read in the Steppes are his."] = "Аркессон стоит рядом с королем Магни ({object:171709}): реликвии, которые вы прочли в Пылающих степях, – для него.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Archesonus stands beside King Magni in the {object:171709}."] = "Аркессон стоит рядом с королем Магни ({object:171709}).",
	-- ["Back south-west to {area:3137}."] = "Обратно на юго-запад: {area:3137}.",
	-- ["Back to Truesong at {area:3137} before you hearth."] = "Вернитесь к Верной Песне ({area:3137}), прежде чем использовать камень возвращения.",
	-- ["Back to {npc:3546} in {area:1438} before you hearth."] = "Вернитесь к NPC {npc:3546} ({area:1438}), прежде чем использовать камень возвращения.",
	-- ["Bloodmages' camp"] = "Лагерь магов крови",
	-- ["Class trainer"] = "Учитель класса",
	-- ["Climb back to {npc:8405} at the {area:1224}, above the ruins."] = "Поднимитесь назад к NPC {npc:8405} ({area:1224}) над руинами.",
	-- ["Climb to the top of {area:249} and plant the head in the soft dirt mound."] = "Поднимитесь на вершину скалы ({area:249}) и посадите голову в кучу мягкой земли.",
	-- ["Druid training"] = "Обучение друида",
	-- ["East along the road to {area:1235}"] = "На восток по дороге: {area:1235}",
	-- ["Ends with {quest:4808} in {area:2255}, {zone:1452}: keep it"] = "Завершается заданием «{quest:4808}» ({area:2255}, {zone:1452}): сохраните",
	-- ["Fly from {zone:1455} to {area:150} and take the boat to {area:442}."] = "Летите из города {zone:1455} в {area:150} и сядьте на корабль до места {area:442}.",
	-- ["Fly from {zone:1455} to {area:69}."] = "Летите из города {zone:1455} в {area:69}.",
	-- ["Fly to {area:150}"] = "Летите сюда: {area:150}",
	-- ["Fly to {area:150} and take the boat to {area:442}, then the boat on to {area:702}."] = "Летите в {area:150} и сядьте на корабль до места {area:442}, затем на корабль дальше: {area:702}.",
	-- ["Fly to {area:271}"] = "Летите сюда: {area:271}",
	-- ["Fly to {area:415}"] = "Летите сюда: {area:415}",
	-- ["Fly to {area:702}"] = "Летите сюда: {area:702}",
	-- ["Follow the road west, then climb north to the goblin camp on {area:251}."] = "Идите по дороге на запад, затем поднимитесь на север к лагерю гоблинов: {area:251}.",
	-- ["For {npc:5594} in {area:976}, on the {zone:1422} guide: keep it"] = "Для NPC {npc:5594} ({area:976}) из гайда по зоне {zone:1422}: сохраните задание",
	-- ["For {zone:1453}: keep it"] = "Для города {zone:1453}: сохраните задание",
	-- ["From the {area:442} dock, fly to {area:415}."] = "От причала ({area:442}) летите в {area:415}.",
	-- ["From {area:415}, ride east along the road past {area:2358} into {zone:1447}: {area:1235} lies just over the border, in {zone:1447}'s south-west corner."] = "Из города {area:415} езжайте на восток по дороге мимо места {area:2358} в зону {zone:1447}: {area:1235} – сразу за границей, в юго-западном углу зоны {zone:1447}.",
	-- ["Hearth back to {zone:1455}'s inn."] = "Вернитесь камнем возвращения в таверну ({zone:1455}).",
	-- ["Help her escape the camp"] = "Помогите ей сбежать из лагеря",
	-- ["Into {zone:1447}"] = "В зону {zone:1447}",
	-- ["Just north-east of the shrine: {npc:239822} and {npc:240482} keep the Alliance camp at {area:3137}."] = "Сразу к северо-востоку от святилища: {npc:239822} и {npc:240482} держат лагерь Альянса ({area:3137}).",
	-- ["Kum'isha waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have. Come at her hill straight from the keep, along the road, and leave by the same way.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites. Razelikh casts {spell:2691}, {spell:8255} and Decimate, and as its health drops it adds {object:141891}, {spell:10854} and then Enrage at 15%.\nCareful: {npc:247015}, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32), and the Dreadmaul and Shadowsworn camps around it are 53-55: take the fragments from the mobs on the way from the keep, not beside him."] = "Кум'иша ждет на холме ({area:2517}) к юго-западу от крепости. Противники зоны {zone:1419} по пути роняют несовершенные фрагменты дренетиста; принесите ей, сколько есть. Подходите к ее холму прямо от крепости, по дороге, и уходите тем же путем.\nОсторожно: Фелкулар, {npc:7664} и Илифар – элитные противники 60-го уровня. Разелих применяет {spell:2691}, {spell:8255} и Истребление, а по мере потери здоровья добавляет {object:141891}, {spell:10854}, а затем Исступление на 15%.\nОсторожно: {npc:247015}, элитный противник 55-го уровня, стоит у холма Кум'иши (около 50,35) и западнее (около 39,32), а лагеря Жуткой Тучи и Клятвы Тени вокруг – 53-55 уровня: добывайте фрагменты с противников по пути от крепости, а не рядом с ним.",
	-- ["Level 51.3 on the way north"] = "Уровень 51.3 по пути на север",
	-- ["Level 52 at {area:249}"] = "Уровень 52 у места {area:249}",
	-- ["Listen to his tale, then ride back south to Kum'isha."] = "Выслушайте его рассказ, затем езжайте назад на юг к Кум'ише.",
	-- ["Mosshoof Coursers"] = "Мохоногие олени",
	-- ["Mosshoof Runners"] = "Мохокопытные бегуны",
	-- ["On the road back south, {npc:235903} takes the satyrs."] = "На обратном пути на юг сдайте сатиров NPC {npc:235903}.",
	-- ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight."] = "Откройте {item:10569} из зоны {zone:1427}, чтобы достать {item:10575}, затем скажите NPC {npc:9459}, что принесли доказательство своих подвигов: сражаться с драконом не придется.",
	-- ["Optional: {npc:8395} wants two Undamaged Hippogryph Feathers from the hippogryphs around his camp. The data lists no experience for it."] = "Необязательно: {npc:8395} хочет два неповрежденных пера гиппогрифа с гиппогрифов вокруг его лагеря. По данным, опыта за это не дают.",
	-- ["Optional: {npc:8888}'s ghost stands on his tomb on the great chain inside {area:254}, and only the dead can see him. If you die near the mountain anyway, run your spirit to him before resurrecting."] = "Необязательно: призрак {npc:8888} стоит на своей гробнице на огромной цепи внутри горы ({area:254}), и видят его только мертвые. Если вы все равно погибнете у горы, доберитесь до него духом, прежде чем воскреснуть.",
	-- ["Portal to {zone:1438}"] = "Портал: {zone:1438}",
	-- ["Priests and Mages trained here at the end of the Un'Goro guide"] = "Жрецы и маги уже обучились здесь в конце гайда по Ун'Горо",
	-- ["Read the tablet in the {object:147516} camp among the ruins, south-west of {area:251}, to copy the transcript."] = "Прочитайте табличку в лагере ({object:147516}) среди руин к юго-западу от места {area:251}, чтобы скопировать текст.",
	-- ["Ride back east along the road to the Vigil."] = "Езжайте по дороге назад на восток к Дозору.",
	-- ["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else."] = "Езжайте назад на юг в зону {zone:1419} за зверями для магов крови: голодные хохотуны бродят по сухим холмам к югу от лагеря магов крови, скорпоки-острожалы снуют посередине северной части, а черные душегубы ({npc:5982}) кружат над всем этим. Пеплогривые кабаны и краснокаменные василиски обитают на склонах к юго-западу от крепости.\nОсторожно: здесь бродят два элитных противника: {npc:221740} (50) посреди зоны около 44,34 и {npc:247015} (55) на гребне около 39,32. Увидев одного из них, охотьтесь в другом месте.",
	-- ["Ride back south to the camp."] = "Езжайте назад на юг к лагерю.",
	-- ["Ride back to {area:1438} and fly to {area:348}. The Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam; the mobs here are well below you now."] = "Езжайте назад в {area:1438} и летите в {area:348}. Перья диких совухов лежат на земле по всей зоне {zone:1425}, к югу и востоку от места {area:348}, где бродят совухи; здешние существа теперь намного ниже вас уровнем.",
	-- ["Ride east along the road out of {zone:1440} into {zone:1447} to the Sentinels' camp at {area:3137}."] = "Езжайте по дороге на восток из зоны {zone:1440} в зону {zone:1447} к лагерю часовых: {area:3137}.",
	-- ["Ride north from {area:271} into Alterac and west to the walls of {area:279}: {npc:34365} stands outside them. Her quest goes to {npc:266524} in {area:1438}, where this guide flies later."] = "Езжайте на север из места {area:271} в Альтерак и на запад к стенам города {area:279}: {npc:34365} стоит за ними. Ее задание ведет к NPC {npc:266524} ({area:1438}), куда этот гайд полетит позже.",
	-- ["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east. Listen to his tale, then ride back south to Kum'isha."] = "Езжайте на север из зоны {zone:1419} в зону {zone:1435}: {npc:10996} стоит у дороги, ведущей из зоны {zone:1419}. Держитесь подальше от места {area:75} – это город Орды на северо-востоке. Выслушайте его рассказ, затем езжайте назад на юг к Кум'ише.",
	-- ["Ride north out of {area:69} through the pass into the {zone:1428}; {area:2418} sits at the top, in the south-east of the Steppes."] = "Езжайте на север из поселка {area:69} через перевал в зону {zone:1428}; {area:2418} – наверху, на юго-востоке степей.",
	-- ["Ride north to the bloodmages' camp beside the road into the {zone:1419}."] = "Езжайте на север к лагерю магов крови у дороги в зону {zone:1419}.",
	-- ["Ride north-east from the shrine: {npc:8405} camps at the {area:1224}, in the hills above the road."] = "Езжайте от святилища на северо-восток: {npc:8405} стоит лагерем здесь – {area:1224}, в холмах над дорогой.",
	-- ["Swim to the small island off the southern tip of {area:16}: {npc:8392} waits by the monument."] = "Доплывите до островка у южной оконечности зоны {area:16}: {npc:8392} ждет у памятника.",
	-- ["Swim to the small island off the southern tip of {zone:1447}. If {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land."] = "Доплывите до островка у южной оконечности зоны {zone:1447}. Если NPC {npc:8392} там нет, подайте ему сигнал из предмета {item:10444} и дождитесь, пока он приземлится.",
	-- ["Swim to the small island off the southern tip of {zone:1447}: {npc:8392} waits by the monument."] = "Доплывите до островка у южной оконечности зоны {zone:1447}: {npc:8392} ждет у памятника.",
	-- ["Thaurissan Relics"] = "Мощи Тауриссана",
	-- ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull."] = "Огры из клана Огненного Чрева занимают большую скалу к северу от Дозора, громилы – на ее восточной стороне.\nОсторожно: по Степям бродят сбежавшие гончие Недр (60-й уровень), несколько – на склонах к западу и югу от места {area:249}: выманивайте огров на самой скале и осматривайтесь перед каждым нападением.",
	-- ["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it."] = "Призраки высокорожденных бродят по руинам вокруг святилища; сатиры из племени Халдарр занимают лагерь сразу к северу от него.",
	-- ["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it. {npc:222478} is held in the satyrs' camp: free her and walk her out."] = "Призраки высокорожденных бродят по руинам вокруг святилища; сатиры из племени Халдарр занимают лагерь сразу к северу от него. {npc:222478} в плену в лагере сатиров: освободите ее и выведите оттуда.",
	-- ["The Mosshoof Runners (45-47) graze the hills north of {area:3137}, on the way to the satyrs."] = "Мохокопытные бегуны (45-47) пасутся на холмах к северу от места {area:3137}, по пути к сатирам.",
	-- ["The Spitelash Warriors (46-47) and Screamers (47-48) hold the western shore north-east of the satyrs."] = "Воины (46-47) и крикуны (47-48) из клана Бича Злобы занимают западный берег к северо-востоку от сатиров.",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. {npc:8507}'s four runes stand among the ruins: use his {item:10445} on each."] = "Наги из клана Бича Злобы ({area:1221}) носят предмет {item:13815}. Четыре руны, которые нужны NPC {npc:8507}, стоят среди руин: используйте на каждой его {item:10445}.",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. {npc:8507}'s runes stand among the ruins: use his {item:10445} on each. The naga here are the ones the top-up below asks for, so these kills count towards it."] = "Наги из клана Бича Злобы ({area:1221}) носят предмет {item:13815}. Руны, которые нужны NPC {npc:8507}, стоят среди руин: используйте на каждой его {item:10445}. Здешние наги – те самые, которых требует добор опыта ниже, так что эти убийства засчитываются.",
	-- ["The Spitelash naga of these ruins drop Truesong's Eldarath Relics, top-up or not. {npc:239939} (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone."] = "Наги из клана Бича Злобы в этих руинах роняют эльдаратские реликвии для Верной Песни, добираете вы опыт или нет. {npc:239939} (52) стоит в руинах Эльдарата, к юго-западу от мирмидонов: выманивайте его в одиночку.",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south."] = "Ближайшие мохоногие олени пасутся в холмах к северо-востоку от места {area:1224}, в сторону места {area:1219}; стадо побольше бродит по открытой местности на юге.",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south.\nCareful: the Mosshoof Coursers are 52-53, a level or two over you here: pull them one at a time from the herd's edge."] = "Ближайшие мохоногие олени пасутся в холмах к северо-востоку от места {area:1224}, в сторону места {area:1219}; стадо побольше бродит по открытой местности на юге.\nОсторожно: мохоногие олени – 52-53 уровня, на уровень-два выше вас: выманивайте их по одному с края стада.",
	-- ["The portal in {area:702} leads up to {zone:1457}: {npc:9047} waits in the {area:1658}, in the north of the city."] = "Портал в деревне {area:702} ведет наверх, в город {zone:1457}: {npc:9047} ждет в анклаве ({area:1658}) на севере города.",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered."] = "Мощи – это резные камни, разбросанные по руинам ({area:250}) вокруг места {area:251}: щелкайте по ним, пока не восстановите сведения.",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered. Take the ones on the ruins' southern edge, nearest {area:251}.\nCareful: the ruins' War Reavers and Thaurissan Firewalkers are 53-55, and {npc:8978} (57) holds the {object:147516} camp south-west of {area:251}: take the relics at the edge of the ruins, pull one at a time, and keep away from the camp."] = "Реликвии – резные камни, разбросанные по месту {area:250} вокруг места {area:251}: нажимайте на них, пока сведения не будут восстановлены. Берите те, что на южном краю руин, ближе к месту {area:251}.\nОсторожно: боевые разорители и огнеходы Тауриссана – 53-55 уровня, а {npc:8978} (57) занимает лагерь ({object:147516}) к юго-западу от места {area:251}: берите реликвии с края руин, выманивайте по одному и держитесь подальше от лагеря.",
	-- ["The shrine lies in the south-west corner of {area:16}, south of {area:3137}."] = "Святилище лежит в юго-западном углу зоны {area:16}, к югу от заставы ({area:3137}).",
	-- ["The shrine lies in the south-west corner of {zone:1447}, south of {area:3137}."] = "Святилище лежит в юго-западном углу зоны {zone:1447}, к югу от заставы ({area:3137}).",
	-- ["The western shore"] = "Западный берег",
	-- ["The wildkin are in {zone:1452}: keep it"] = "Дикие совухи – в зоне {zone:1452}: сохраните",
	-- ["The {area:1221}"] = "{area:1221}",
	-- ["The {area:1223}"] = "{area:1223}",
	-- ["The {quest:4296}"] = "{quest:4296}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} (level 48 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Это элитные противники: лучше собрать группу, поищите, с кем пойти. {npc:7977} (элитный, 48-й уровень) требует группы из 2 человек. Если вы один, пропустите это: маршрут возместит опыт за счет охоты на монстров.\n{npc:7977} ходит по берегу зоны {zone:1425} под утесами ({area:307}), от стрелки на юг примерно до 75,66 и на север примерно до 82,52: если ее нет у стрелки, идите вдоль берега.",
	-- ["Top up first to level 52 on the Firegut Ogres (50-51) on the near side of {area:249}, north of the Vigil: the Brutes on its east side are 52-53. Or, with a group, run the {area:1417} dungeon instead."] = "Сначала доберите опыт до уровня 52 на ограх из клана Огненного Чрева (50-51) на ближней стороне места {area:249}, к северу от Дозора: громилы на восточной стороне – 52-53 уровня. Или, с группой, пройдите вместо этого подземелье {area:1417}.",
	-- ["Top up to level 51.3 on the Spitelash Myrmidons (50-51) of the ruins between {npc:8395}'s camp and the north: the blood elves at {npc:8420}'s camp are 51-53. Or, with a group, run the {area:1417} dungeon instead."] = "Доберите опыт до уровня 51.3 на мирмидонах из клана Бича Злобы (50-51) в руинах между лагерем NPC {npc:8395} и севером: эльфы крови в лагере NPC {npc:8420} – 51-53 уровня. Или, с группой, пройдите вместо этого подземелье {area:1417}.",
	-- ["Upstairs"] = "Наверху",
	-- ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves."] = "Используйте {item:12284} на противнике {npc:7047} на склонах к востоку от места {area:251} незадолго до его смерти, затем заберите оставшуюся эссенцию.",
	-- ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "Используйте {item:12284} на существе {npc:7047} на склонах к востоку от места {area:251} прямо перед его смертью, затем заберите оставшуюся эссенцию.\nОсторожно: {npc:8981} (56-й уровень, редкий) ходит по склонам у детенышей, а {npc:7040} и драконы вокруг них – элитные: используйте инкарцинатор на детеныше с краю и осматривайтесь перед каждым нападением.",
	-- ["Wildkin feathers"] = "Перья диких совухов",
	-- ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn."] = "Ваш камень возвращения привязан к городу {zone:1455} (его привязывает там гайд по зоне {zone:1425}): вернитесь в таверну.",
	-- ["grind on {npc:6196}"] = "убивайте: {npc:6196}",
	-- ["grind on {npc:7033}"] = "охота: {npc:7033}",
	-- ["grind on {npc:9690}"] = "убивайте: {npc:9690}",
	-- ["keep it: the {area:199} cauldron waits for the {zone:1452} guide's Chillwind stop, at about 55"] = "сохраните: котел ({area:199}) ждет остановки в лагере Промозглого Ветра в гайде по зоне {zone:1452}, примерно на 55",
	-- ["{area:197}: kill these as you meet them"] = "{area:197}: убивайте их по пути",
	-- ["{area:199} cauldron"] = "Котел: {area:199}",
	-- ["{area:3197} first, then the {zone:1428} and the {zone:1419}, then {zone:1447}."] = "Сначала {area:3197}, затем {zone:1428} и {zone:1419}, потом {zone:1447}.",
	-- ["{area:3197} flight master"] = "Распорядитель полетов: {area:3197}",
	-- ["{area:442} flight master"] = "Распорядитель полетов: {area:442}",
	-- ["{item:7972}: the {npc:7864}, about 10%"] = "{item:7972}: {npc:7864}, около 10%",
	-- ["{npc:10778}'s ghost wanders by the farmhouse of {area:199}, west of {area:200}; her parcel lies inside."] = "Призрак {npc:10778} бродит у дома ({area:199}) к западу от места {area:200}; ее посылка лежит внутри.",
	-- ["{npc:11075} guards the cauldron in {area:199}, west of Andorhal."] = "{npc:11075} охраняет котел ({area:199}) к западу от Андорала.",
	-- ["{npc:222478}, in the camp"] = "{npc:222478} – в лагере",
	-- ["{npc:235903} camps by the road north to {npc:8420}: his satyrs are in {npc:8420}'s camp."] = "{npc:235903} стоит лагерем у дороги на север к NPC {npc:8420}: его сатиры – в лагере NPC {npc:8420}.",
	-- ["{npc:239822}: {quest:88809}, the relics drop from the naga of the top-up ahead"] = "{npc:239822}: {quest:88809} – реликвии падают с наг при доборе опыта далее",
	-- ["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457}, keep it"] = "{npc:239822}: «{quest:92345}» для NPC {npc:4217} ({zone:1457}), сохраните",
	-- ["{npc:4217} is upstairs in the druids' building of the {area:1658}: go in by its south door."] = "{npc:4217} – наверху в здании друидов в анклаве ({area:1658}): входите через южную дверь.",
	-- ["{npc:4217}, upstairs"] = "{npc:4217}, наверху",
	-- ["{npc:5111}: the last guide binds here, so this usually ticks at once"] = "{npc:5111}: предыдущий гайд привязывает вас здесь, так что это обычно отмечается сразу",
	-- ["{npc:7363} waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have."] = "{npc:7363} ждет на холме к юго-западу от крепости ({area:2517}). С существ зоны {zone:1419} по пути падают несовершенные фрагменты дренетиста; принесите ей, сколько есть.",
	-- ["{npc:7740} stands beside Tyrande in the Temple of the Moon, in the south of the city."] = "{npc:7740} стоит рядом с Тирандой в Храме Луны, на юге города.",
	-- ["{npc:7740}: {quest:162}, from {area:976}"] = "{npc:7740}: {quest:162}, из места {area:976}",
	-- ["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907} стоит наверху, над NPC {npc:7916}: поднимитесь внутри здания, стрелка не различает этажи.",
	-- ["{npc:8395} wants two Undamaged Hippogryph Feathers from the Thunderhead hippogryphs around his camp, the ones you top up on here: about one in three carries one."] = "{npc:8395} хочет два неповрежденных пера гиппогрифа с громоглавых гиппогрифов вокруг его лагеря – тех, на которых вы здесь добираете опыт: перо есть примерно у каждого третьего.",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him."] = "{npc:8420} стоит лагерем на севере ({area:1219}); его снаряжение разбросано по всему месту {area:1220} сразу к юго-востоку от него.",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: take the equipment from the camp's edge and pull the elves one at a time.\n{npc:235903}'s satyrs, rogues and hellcallers (51-53) are the Legashi around {npc:8420}'s camp; the Legashi Soulstealers, Hellraisers and Blackguards (53) further east are not part of it: stay west of them."] = "{npc:8420} стоит лагерем здесь – {area:1219}, на севере; его снаряжение разбросано по всей территории ({area:1220}) чуть к юго-востоку от него.\nОсторожно: эльфы крови-геодезисты – 51-52 уровня, а мелиораторы – 52-53, среди них {npc:6647} (53): собирайте снаряжение с края лагеря и выманивайте эльфов по одному.\nСатиры, разбойники и призыватели (51-53), нужные NPC {npc:235903}, – это легаши вокруг лагеря NPC {npc:8420}; похитители душ, адские зачинщики и черные стражи Легаши (53) дальше на восток не нужны: держитесь западнее.",
	-- ["{npc:9047}, in the {area:1658}"] = "{npc:9047}, в анклаве ({area:1658})",
	-- ["{npc:9176} and the Blackrock orcs hold the camps and the stronghold at the foot of {area:254}, west of {area:251}. Pull them one at a time; every orc and worg may drop a medallion, so kill them until you have fifty.\nCareful: {npc:9176} has a guard linked to him that joins the fight, and a second soldier patrols close by; clear the patrol before pulling.\nCareful: Firesworn, level 60 fire elementals, wander the Steppes, some between the Blackrock camps: look before each pull and let them pass."] = "{npc:9176} и орки из клана Черной Горы занимают лагеря и крепость у подножия горы ({area:254}), к западу от места {area:251}. Выманивайте их по одному; медальон может выпасть с любого орка и ворга, так что убивайте, пока не наберете пятьдесят.\nОсторожно: с NPC {npc:9176} связан страж, который вступит в бой, а рядом патрулирует второй солдат; перебейте патруль, прежде чем нападать.\nОсторожно: по Пылающим степям бродят Огнеклятые, элементали огня 60-го уровня, иногда между лагерями Черной Горы: осматривайтесь перед каждым нападением и пропускайте их.",
	-- ["{npc:9177}' next tasks ({npc:9176}, and fifty Blackrock Medallions) send you among the Blackrock orcs of 55-58 at the foot of {area:254}: skip them."] = "Следующие задания NPC {npc:9177} ({npc:9176} и пятьдесят медальонов Черной горы) отправят вас к оркам Черной горы 55-58 уровня у подножия места {area:254}: пропустите их.",
	-- ["{npc:9177}: the Blackrock orcs drop the medallions, keep it open all through the Steppes"] = "{npc:9177}: медальоны падают с орков из клана Черной Горы, держите задание открытым всё время в Пылающих степях",
	-- ["{object:175894}, inside"] = "{object:175894}, внутри",
	-- ["{quest:3701} is a group quest at this level: its relics stand among War Reavers and Firewalkers of 53-55, with {npc:8978} (57) close by, two to five over you, and the route has no later {zone:1428} visit. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "«{quest:3701}» на этом уровне – групповое задание: реликвии стоят среди боевых разорителей и огнеходов 53-55 уровня, рядом {npc:8978} (57), на два-пять уровней выше вас, а в зону {zone:1428} маршрут больше не вернется. Лучше собрать группу, поищите, с кем пойти. Если вы один, пропустите.",
	-- ["{zone:1447}: kill these as you meet them"] = "{zone:1447}: убивайте их по пути",
	-- ["{zone:1455} has no druid trainer"] = "В городе {zone:1455} нет учителя друидов",
	-- ["{zone:1455} has no druid trainer: take the portal up to {zone:1457} and train in the {area:1658}, then come back down to {area:702}."] = "В городе {zone:1455} нет учителя друидов: поднимитесь порталом в город {zone:1457}, обучитесь в анклаве ({area:1658}) и спуститесь назад: {area:702}.",
}
