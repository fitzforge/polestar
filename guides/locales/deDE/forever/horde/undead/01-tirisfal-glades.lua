-- German (deDE): the guide forever/horde/undead/01-tirisfal-glades (forever/horde/undead/01-tirisfal-glades.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Undertaker Mordo
	-- {area:154} Deathknell · {npc:1568} Undertaker Mordo
	["You rise in the crypt at the south end of {area:154}. {npc:1568} waits just outside."] = "Du erwachst in der Gruft am Südende von {area:154}. {npc:1568} wartet direkt draußen.",

	-- Step 2: Shadow Priest Sarvis
	-- {area:154} Deathknell
	["Follow the path north into {area:154}; Sarvis stands in front of the church."] = "Folge dem Pfad nach Norden nach {area:154}; Sarvis steht vor der Kirche.",
	["Inside"] = "Drinnen",

	-- Step 3: Mindless Zombies
	-- plural, as words: Mindless Zombies = {npc:1501} Mindless Zombie
	["Mindless Zombies"] = "Hirnlose Zombies",
	["The zombies shamble around the graveyard and the houses just east of the church."] = "Die Zombies schlurfen über den Friedhof und um die Häuser direkt östlich der Kirche.",

	-- Step 4: Shadow Priest Sarvis
	-- {npc:1569} Shadow Priest Sarvis · {npc:244808} Aramis Hammerhand
	["{npc:1569}: the scroll for {npc:244808}"] = "{npc:1569}: die Schriftrolle für {npc:244808}",
	-- {npc:1661} Novice Elreth
	["{npc:1661}, beside the church; inside"] = "{npc:1661}, neben der Kirche; drinnen",
	-- {npc:2119} Dannal Stern
	["{npc:2119}, the warrior trainer; inside"] = "{npc:2119}, der Kriegerlehrer; drinnen",
	-- {npc:2122} David Trias
	["{npc:2122}, the rogue trainer"] = "{npc:2122}, der Schurkenlehrer",
	-- {npc:2123} Dark Cleric Duesten
	["{npc:2123}, the priest trainer in the church"] = "{npc:2123}, der Priesterlehrer in der Kirche",
	-- {npc:2124} Isabella
	["{npc:2124}, the mage trainer, in the church"] = "{npc:2124}, die Magierlehrerin, in der Kirche",
	-- {npc:2126} Maximillion
	["{npc:2126}, the warlock trainer"] = "{npc:2126}, der Hexenmeisterlehrer",
	-- {area:154} Deathknell
	["The {area:154} trainers stand around the church"] = "Die Lehrer von {area:154} stehen rund um die Kirche",

	-- Step 5: Injured Deathguard
	-- {quest:90902} Rediscovering the Light · {npc:259377} Injured Deathguard · {spell:635} Holy Light
	["{quest:90902}: the {npc:259377} lie around the church. Heal five of them with {spell:635}."] = "{quest:90902}: Die {npc:259377} liegen rund um die Kirche. Heile fünf von ihnen mit {spell:635}.",

	-- Step 6: Deathknell: kill these as you meet them
	-- {area:154} Deathknell
	["{area:154}: kill these as you meet them"] = "{area:154}: Töte sie, wenn sie dir begegnen",
	-- {area:154} Deathknell · {npc:1661} Novice Elreth
	-- plural, as words: Rattlecage Skeletons = {npc:1890} Rattlecage Skeleton · Young Scavengers = {npc:1508} Young Scavenger · Duskbats = {npc:1512} Duskbat · Ragged Scavengers = {npc:1509} Ragged Scavenger · Mangy Duskbats = {npc:1513} Mangy Duskbat
	["Rattlecage Skeletons wander the ruined houses in the north half of {area:154}. Young Scavengers and Duskbats roam all around the village; the Ragged Scavengers and Mangy Duskbats are on its east side. {npc:1661} wants their paws and wings: kill them as you meet them while you clear the skeletons."] = "Rattlecage Skeletons wandern durch die zerstörten Häuser in der nördlichen Hälfte von {area:154}. Young Scavengers und Duskbats streifen überall ums Dorf; die Ragged Scavengers und Mangy Duskbats sind an seiner Ostseite. {npc:1661} will ihre Pfoten und Flügel: Töte sie, wenn sie dir begegnen, während du die Skelette ausdünnst.",

	-- Step 7: Back to the church
	["Back to the church"] = "Zurück zur Kirche",
	-- {npc:1661} Novice Elreth
	["{npc:1661}, inside"] = "{npc:1661}, drinnen",
	-- {npc:244808} Aramis Hammerhand · {spell:635} Holy Light · {npc:259377} Injured Deathguard
	["{npc:244808}: {spell:635}, once five {npc:259377} are healed"] = "{npc:244808}: {spell:635}, sobald fünf {npc:259377} geheilt sind",
	-- {npc:1569} Shadow Priest Sarvis
	["{npc:1569}, inside"] = "{npc:1569}, drinnen",
	-- {npc:244808} Aramis Hammerhand
	["{npc:244808}, inside"] = "{npc:244808}, drinnen",
	-- {npc:1570} Executor Arren
	["{npc:1570}, in the church"] = "{npc:1570}, in der Kirche",

	-- Step 8: Scavenging Deathknell
	-- {object:164662} Equipment Boxes · {area:154} Deathknell
	["The {object:164662} lie beside the ruined houses in the north of {area:154}."] = "Die {object:164662} liegen neben den zerstörten Häusern im Norden von {area:154}.",

	-- Step 9: Back to Deathknell
	-- {area:154} Deathknell
	["Back to {area:154}"] = "Zurück nach {area:154}",

	-- Step 10: The Frightened Paladin
	-- {npc:246143} Frightened Paladin
	["The {npc:246143}"] = "Der {npc:246143}",
	-- {quest:91208} Coming to Terms · {npc:246143} Frightened Paladin · {area:155} Night Web's Hollow
	["{quest:91208}: the {npc:246143} fled into the hills west of the church, on the way to {area:155}."] = "{quest:91208}: Der {npc:246143} ist in die Hügel westlich der Kirche geflohen, auf dem Weg nach {area:155}.",
	-- {npc:246143} Frightened Paladin
	["Offer aid to the {npc:246143}"] = "Biete dem {npc:246143} Hilfe an",

	-- Step 11: Night Web's Hollow
	-- {npc:271961} Webbed Forsaken
	-- plural, as words: Young Night Web Spiders = {npc:1504} Young Night Web Spider · Night Web Spiders = {npc:1505} Night Web Spider
	["Head west to the cave. The Young Night Web Spiders sit outside; the Night Web Spiders and the cocooned {npc:271961} are inside.\nCareful: A low-level character can die quickly if it pulls several Night Web Spiders in the cave at the same time."] = "Geh nach Westen zur Höhle. Die Young Night Web Spiders sitzen draußen; die Night Web Spiders und die eingesponnenen {npc:271961} sind drinnen.\nVorsicht: Ein Charakter mit niedriger Stufe kann schnell sterben, wenn er in der Höhle mehrere Night Web Spiders gleichzeitig pullt.",
	["Below ground"] = "Unter der Erde",
	["attack the cocoons inside the cave to free them; below ground"] = "Greife die Kokons in der Höhle an, um sie zu befreien; unter der Erde",
	-- {npc:271961} Webbed Forsaken
	["Free the {npc:271961}"] = "Befreie die {npc:271961}",

	-- Step 13: The Scarlet farm
	["The Scarlet farm"] = "Der scharlachrote Bauernhof",
	-- {area:154} Deathknell · {npc:1919} Samuel Fipps · {quest:6395} Marla's Last Wish
	-- plural, as words: Scarlet Converts = {npc:1506} Scarlet Convert
	["The Scarlet Converts and Initiates hold the farm east of {area:154}. {npc:1919} wanders between the farmhouses: his remains are for {quest:6395}."] = "Die Scharlachroten Konvertiten und Initianden halten den Bauernhof östlich von {area:154}. {npc:1919} wandert zwischen den Bauernhäusern umher: Seine Überreste sind für {quest:6395}.",
	-- {item:16333} Samuel's Remains · {npc:1919} Samuel Fipps
	["{item:16333}, from {npc:1919}"] = "{item:16333}, von {npc:1919}",

	-- Step 14: Marla's Grave
	-- {object:178090} Marla's Grave · {area:154} Deathknell
	["{object:178090} is in the {area:154} graveyard, beside the church."] = "{object:178090} liegt auf dem Friedhof von {area:154}, neben der Kirche.",

	-- Step 16: Meven Korgal
	-- {npc:1667} Meven Korgal
	["{npc:1667} stands at the south end of the Scarlet farm.\nCareful: He is flanked by two Scarlet guards, one a convert and the other an initiate, who may join the fight."] = "{npc:1667} steht am Südende der Scharlachroten Farm.\nVorsicht: Zwei scharlachrote Wachen flankieren ihn, ein Konvertit und ein Initiand, die in den Kampf eingreifen können.",

	-- Step 18: Dark Cleric Duesten
	-- {npc:2123} Dark Cleric Duesten · {npc:2129} Dark Cleric Beryl · {area:159} Brill · {spell:613} Lesser Heal
	["{npc:2123}, the priest trainer in the church, sends you to {npc:2129} in {area:159}. Train {spell:613} (Rank 2) from him now: the wounded guard Beryl sends you to needs it."] = "{npc:2123}, der Priesterlehrer in der Kirche, schickt dich zu {npc:2129} in {area:159}. Erlerne jetzt {spell:613} (Rang 2) bei ihm: Die verwundete Wache, zu der Beryl dich schickt, braucht es.",
	-- {npc:2123} Dark Cleric Duesten · {npc:2129} Dark Cleric Beryl · {area:159} Brill
	["{npc:2123}: for {npc:2129} in {area:159}"] = "{npc:2123}: für {npc:2129} in {area:159}",

	-- Step 19: Solliden Farmstead
	-- {area:154} Deathknell · {npc:6784} Calvin Montague · {area:156} Solliden Farmstead · {npc:1519} Deathguard Simmer
	["Leave {area:154} by the road north-east. {npc:6784} stands by the farmhouse at the {area:156}; {npc:1519} stands by the road just past it."] = "Verlasse {area:154} über die Straße nach Nordosten. {npc:6784} steht beim Bauernhaus auf dem {area:156}; {npc:1519} steht direkt dahinter an der Straße.",

	-- Step 20: Level 6
	["Level 6"] = "Stufe 6",
	-- plural, as words: Tirisfal Farmers = {npc:1934} Tirisfal Farmer · Scarlet Warriors = {npc:1535} Scarlet Warrior · Decrepit Darkhounds = {npc:1547} Decrepit Darkhound
	["Top up here to level 6 before the pumpkins: the Tirisfal Farmers and Scarlet Warriors in the fields are 6-7. The Decrepit Darkhounds (5-6) roam the hills just east of the farm."] = "Level hier auf Stufe 6, bevor du zu den Kürbissen gehst: Die Bauern von Tirisfal und Scharlachroten Krieger auf den Feldern sind 6-7. Die Altersschwachen Schattenhunde (5-6) streifen über die Hügel direkt östlich des Hofs.",
	-- {npc:1547} Decrepit Darkhound
	["grind on {npc:1547}"] = "Grinde an {npc:1547}",

	-- Step 21: Tirisfal Pumpkins
	-- plural, as words: Tirisfal Pumpkins = {object:375} Tirisfal Pumpkin
	["Tirisfal Pumpkins"] = "Tirisfalkürbisse",
	-- {npc:1936} Farmer Solliden
	["The pumpkins grow in the Scarlet-held fields just north-west of the farmhouse.\nCareful: Farmers stand close to the pumpkins, so you can pull more than one at once. Scarlet mobs are found around the edges of the farm and a bit to the northwest. {npc:1936} (8, rare) walks the field."] = "Die Kürbisse wachsen auf den scharlachroten Feldern direkt nordwestlich des Bauernhauses.\nVorsicht: Bauern stehen nah bei den Kürbissen, du kannst also mehr als einen auf einmal pullen. Scharlachrote Mobs findest du an den Rändern der Farm und ein Stück weiter nordwestlich. {npc:1936} (8, Rare) läuft über das Feld.",

	-- Step 22: Gordo
	-- {npc:10666} Gordo · {area:166} Cold Hearth Manor · {area:159} Brill · {item:12737} Gloom Weed
	["{npc:10666}, the big abomination, walks the road from here east past {area:166} almost to {area:159}, and back: if he isn't at the arrow, follow the road east until you meet him. The {item:12737} grows along the road around him."] = "{npc:10666}, die große Abscheulichkeit, läuft die Straße von hier nach Osten an {area:166} vorbei fast bis {area:159} und wieder zurück: Ist er nicht am Pfeil, folge der Straße nach Osten, bis du ihn triffst. Das {item:12737} wächst entlang der Straße um ihn herum.",

	-- Step 23: Deathguard Dillinger
	-- {npc:1496} Deathguard Dillinger · {npc:1742} Deathguard Bartholomew · {area:159} Brill
	["{npc:1496} and {npc:1742} stand at the west end of {area:159}, where the road from Solliden comes in."] = "{npc:1496} und {npc:1742} stehen am Westende von {area:159}, wo die Straße von Solliden einmündet.",
	-- {npc:1742} Deathguard Bartholomew
	["{npc:1742}, beside Dillinger"] = "{npc:1742}, neben Dillinger",

	-- Step 24: Junior Apothecary Holland
	-- {area:159} Brill
	["Holland walks around the north side of {area:159}, a few steps from Dillinger."] = "Holland läuft auf der Nordseite von {area:159} herum, ein paar Schritte von Dillinger entfernt.",
	-- {npc:10665} Junior Apothecary Holland · {area:159} Brill
	["{npc:10665} walks around {area:159}: look inside the circle on the map"] = "{npc:10665} läuft um {area:159} herum: Schau im Kreis auf der Karte nach",

	-- Step 25: Dry Branches
	["Dry Branches"] = "Trockene Äste",
	-- {area:159} Brill
	["The Dry Branches lie on the ground around the south-west edge of {area:159}."] = "Die Trockenen Äste liegen am Boden rund um den Südwestrand von {area:159}.",

	-- Step 26: Eleanor Shackleton
	-- {area:159} Brill · {zone:1458} Undercity
	-- was: ["Eleanor camps just south-west of town. With a profession learned, she also offers its Camping 101, which its trainer takes: in {area:159}, at Linnea's camp, or in the {zone:1458} in the next guide."] = "Eleanor lagert direkt südwestlich des Ortes. Wenn du einen Beruf erlernt hast, bietet sie auch das passende Camping 101 an, das sein Lehrer annimmt: in {area:159}, in Linneas Lager oder in {zone:1458} im nächsten Guide."
	[Eleanor camps just south-west of town. With a profession learned, she also offers its Camping 101, which its trainer takes: in {area:159}, east of {area:159} for fishing, at Linnea's camp, or in the {zone:1458} in the next guide.] = "Eleanor lagert südlich von der Stadt. Mit einem erlernten Beruf bietet sie auch dessen Camping 101 an, das ihr Trainer übernimmt: In {area:159}, östlich von {area:159} für das Angeln, am Lager von Linnea, oder in {zone:1458} im nächsten Guide.",
	-- {spell:1229451} Boosted Rest
	["/sit by her campfire until you get {spell:1229451}"] = "/sit an ihrem Lagerfeuer, bis du {spell:1229451} bekommst",

	-- Step 27: Camping 101: First Aid
	-- {npc:5759} Nurse Neela · {skill:129} First Aid
	["{npc:5759} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:5759} nimmt sie entgegen, sobald deine Fertigkeit in {skill:129} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:5759} Nurse Neela
	["Eleanor: for {npc:5759}"] = "Eleanor: für {npc:5759}",

	-- Step 28: Camping 101: Enchanting
	-- {npc:5695} Vance Undergloom · {skill:333} Enchanting
	["{npc:5695} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:5695} nimmt sie entgegen, sobald deine Fertigkeit in {skill:333} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:5695} Vance Undergloom
	["Eleanor: for {npc:5695}"] = "Eleanor: für {npc:5695}",

	-- Step 29: Camping 101: Herbalism
	-- {npc:2114} Faruza · {skill:182} Herbalism
	["{npc:2114} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:2114} nimmt sie entgegen, sobald deine Fertigkeit in {skill:182} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:2114} Faruza
	["Eleanor: for {npc:2114}"] = "Eleanor: für {npc:2114}",

	-- Step 30: Camping 101: Alchemy
	-- {npc:2132} Carolai Anise · {skill:171} Alchemy
	["{npc:2132} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:2132} nimmt sie entgegen, sobald deine Fertigkeit in {skill:171} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:2132} Carolai Anise
	["Eleanor: for {npc:2132}"] = "Eleanor: für {npc:2132}",

	-- Step 31: Camping 101: Skinning
	-- {npc:6289} Rand Rhobart · {skill:393} Skinning
	["{npc:6289} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:6289} nimmt sie entgegen, sobald deine Fertigkeit in {skill:393} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:6289} Rand Rhobart
	["Eleanor: for {npc:6289}"] = "Eleanor: für {npc:6289}",

	-- Step 32: Camping 101: Leatherworking
	-- {npc:3549} Shelene Rhobart · {skill:165} Leatherworking
	["{npc:3549} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3549} nimmt sie entgegen, sobald deine Fertigkeit in {skill:165} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:3549} Shelene Rhobart
	["Eleanor: for {npc:3549}"] = "Eleanor: für {npc:3549}",

	-- Step 33: Camping 101: Tailoring
	-- {npc:3523} Bowen Brisboise · {skill:197} Tailoring
	["{npc:3523} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3523} nimmt sie entgegen, sobald deine Fertigkeit in {skill:197} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:3523} Bowen Brisboise
	["Eleanor: for {npc:3523}"] = "Eleanor: für {npc:3523}",

	-- Step 34: Camping 101: Mining
	-- {npc:4598} Brom Killian
	["Eleanor: for {npc:4598}"] = "Eleanor: für {npc:4598}",

	-- Step 35: Camping 101: Blacksmithing
	-- {npc:4605} Basil Frye
	["Eleanor: for {npc:4605}"] = "Eleanor: für {npc:4605}",

	-- Step 36: Camping 101: Engineering
	-- {npc:4586} Graham Van Talen
	["Eleanor: for {npc:4586}"] = "Eleanor: für {npc:4586}",

	-- Step 37: Camping 101: Fishing
	-- {npc:5690} Clyde Kellen · {skill:356} Fishing
	[{npc:5690} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile.] = "{npc:5690} nimmt sie entgegen, sobald deine Fertigkeit in {skill:356} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:5690} Clyde Kellen
	[Eleanor: for {npc:5690}] = "Eleanor: für {npc:5690}",

	-- Step 38: Brill
	-- {npc:1518} Apothecary Johaan · {npc:1515} Executor Zygand · {npc:1499} Magistrate Sevren
	["{npc:1518} is in the apothecary's house on the west side of the square, {npc:1515} in front of the inn with the Wanted poster beside him, {npc:1499} in the town hall on the square's north side. The inn comes last, in one go."] = "{npc:1518} ist im Haus des Apothekers auf der Westseite des Platzes, {npc:1515} vor dem Gasthaus mit dem Steckbrief neben sich, {npc:1499} im Rathaus auf der Nordseite des Platzes. Das Gasthaus kommt zuletzt, in einem Rutsch.",
	-- {npc:1518} Apothecary Johaan
	["{npc:1518}, inside"] = "{npc:1518}, drinnen",
	-- {npc:246152} Shari Stilwell
	["{npc:246152}, the Paladin trainer"] = "{npc:246152}, die Paladinlehrerin",
	-- {npc:1515} Executor Zygand
	["{npc:1515}, in front of the inn"] = "{npc:1515}, vor dem Gasthaus",
	-- {npc:1499} Magistrate Sevren
	["{npc:1499}, in the town hall"] = "{npc:1499}, im Rathaus",

	-- Step 39: Faruza
	-- {npc:2114} Faruza · {quest:97957} Camping 101: Herbalism
	["{npc:2114}, beside Johaan: {quest:97957}"] = "{npc:2114}, neben Johaan: {quest:97957}",

	-- Step 40: Carolai Anise
	-- {npc:2132} Carolai Anise · {quest:97951} Camping 101: Alchemy
	["{npc:2132}, beside Johaan: {quest:97951}"] = "{npc:2132}, neben Johaan: {quest:97951}",

	-- Step 41: Carolai Anise
	-- {npc:2132} Carolai Anise · {area:159} Brill
	["From level 7 {npc:2132}, beside Johaan in the apothecary's house, offers her elixir quest; below 7 it waits for the next {area:159} visit."] = "Ab Stufe 7 bietet {npc:2132}, neben Johaan im Haus des Apothekers, ihre Elixier-Quest an; unter Stufe 7 wartet sie auf den nächsten Besuch in {area:159}.",
	-- {npc:2132} Carolai Anise
	["{npc:2132}, beside Johaan; inside"] = "{npc:2132}, neben Johaan; drinnen",

	-- Step 42: Discipline
	-- {item:286176} Executor's Motivator
	["Use the {item:286176} on five idle Deathguards around town"] = "Benutze den {item:286176} an fünf untätigen Todeswachen im Ort",

	-- Step 44: Gallows' End Tavern
	-- {npc:5688} Innkeeper Renee · {npc:265944} William Pickman · {npc:1931} Captured Scarlet Zealot · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Everything here is inside the inn, through its door on the south side: {npc:5688} at the bar, {npc:265944} at the north end of the ground floor, the {npc:1931} in the cellar under that end, and {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) upstairs: take the stairs inside, the arrow cannot tell the floors apart."] = "Alles hier ist im Gasthaus, durch die Tür auf der Südseite: {npc:5688} an der Theke, {npc:265944} am Nordende des Erdgeschosses, der {npc:1931} im Keller unter diesem Ende, und {npc:2128} (Magier), {npc:2129} (Priester), {npc:2127} (Hexenmeister) und {npc:2130} (Schurken) oben: Nimm drinnen die Treppe, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- {npc:265944} William Pickman
	["{npc:265944}, at the inn's north end: Camping 101 asks you to learn it"] = "{npc:265944}, am Nordende des Gasthauses: Camping 101 verlangt, dass du es lernst",

	-- Step 45: The cellar stairs
	["The cellar stairs"] = "Die Kellertreppe",
	-- {npc:1931} Captured Scarlet Zealot
	["The {npc:1931} is in the cellar under the inn's north end. The stairs down start at the west side of that end: go down them, then turn east to him."] = "{npc:1931} ist im Keller unter dem Nordende der Gaststätte. Die Treppe nach unten beginnt an der Westseite dieses Endes: geh hinunter und wende dich dann nach Osten zu ihm.",

	-- Step 46: Gallows' End Tavern
	-- {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call · {npc:2131} Austil de Mon
	["Back up from the cellar: {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) are upstairs, {npc:2131} (warriors) on the ground floor; take the stairs inside, the arrow cannot tell the floors apart."] = "Zurück aus dem Keller: {npc:2128} (Magier), {npc:2129} (Priester), {npc:2127} (Hexenmeister) und {npc:2130} (Schurken) sind oben, {npc:2131} (Krieger) im Erdgeschoss; nimm die Treppe im Inneren, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- {npc:1931} Captured Scarlet Zealot
	["The {npc:1931}, in the inn's cellar"] = "Der {npc:1931}, im Keller des Gasthauses",
	-- {area:159} Brill · {npc:2131} Austil de Mon · {npc:246152} Shari Stilwell
	["The {area:159} trainers are in the inn ({npc:2131} downstairs, the rest upstairs); {npc:246152}, the Paladin trainer, by the square"] = "Die Lehrer von {area:159} sind im Gasthaus ({npc:2131} unten, die übrigen oben); {npc:246152}, der Paladinlehrer, beim Platz",
	-- {npc:2129} Dark Cleric Beryl
	["{npc:2129}, upstairs"] = "{npc:2129}, im Obergeschoss",

	-- Step 47: Nurse Neela
	-- {npc:5759} Nurse Neela · {quest:97955} Camping 101: First Aid
	["{npc:5759}, by the bar: {quest:97955}"] = "{npc:5759}, an der Theke: {quest:97955}",

	-- Step 49: Coleman Farthing and Gretchen Dedmar
	-- {npc:1500} Coleman Farthing · {npc:1521} Gretchen Dedmar
	["{npc:1500} and {npc:1521}"] = "{npc:1500} und {npc:1521}",
	-- {npc:1500} Coleman Farthing · {npc:1521} Gretchen Dedmar · {area:159} Brill
	["Still in the inn: from level 7 {npc:1500} on the ground floor and {npc:1521} upstairs offer their quests; below 7 they wait for the next {area:159} visit."] = "Weiter im Gasthaus: Ab Stufe 7 bieten {npc:1500} im Erdgeschoss und {npc:1521} oben ihre Quests an; unter Stufe 7 warten sie auf den nächsten Besuch in {area:159}.",
	-- {npc:1500} Coleman Farthing
	["{npc:1500}, in the inn"] = "{npc:1500}, im Gasthaus",
	-- {npc:1521} Gretchen Dedmar
	["{npc:1521}, upstairs"] = "{npc:1521}, oben",

	-- Step 50: Deathguard Linnea's camp
	-- {npc:1495} Deathguard Linnea
	["{npc:1495}'s camp"] = "Lager von {npc:1495}",
	-- {area:159} Brill · {npc:3549} Shelene Rhobart
	["Follow the road south-east from {area:159} past the zeppelin towers. Linnea, Kristof and {npc:3549} camp by the road."] = "Folge der Straße von {area:159} nach Südosten an den Zeppelintürmen vorbei. Linnea, Kristof und {npc:3549} lagern an der Straße.",
	-- {npc:251001} Deathguard Kristof
	["Ask {npc:251001} for his report"] = "Bitte {npc:251001} um seinen Bericht",

	-- Step 51: Rand Rhobart
	-- {npc:6289} Rand Rhobart · {npc:3549} Shelene Rhobart · {quest:97960} Camping 101: Skinning
	["{npc:6289}, beside {npc:3549}: {quest:97960}"] = "{npc:6289}, neben {npc:3549}: {quest:97960}",

	-- Step 53: Deathguard Dillinger
	-- {area:159} Brill
	["Back up the road and through {area:159} to its west end."] = "Zurück die Straße hinauf und durch {area:159} bis zu seinem Westende.",
	-- {npc:1496} Deathguard Dillinger
	["Ask {npc:1496} for his report"] = "Bitte {npc:1496} um seinen Bericht",

	-- Step 54: Cold Hearth Manor: kill these as you meet them
	-- {area:166} Cold Hearth Manor
	["{area:166}: kill these as you meet them"] = "{area:166}: Töte sie, wenn sie dir begegnen",
	-- {npc:1525} Rotting Dead · {area:159} Brill · {npc:10666} Gordo · {npc:3549} Shelene Rhobart
	-- plural, as words: Ravaged Corpses = {npc:1526} Ravaged Corpse · Decrepit Darkhounds = {npc:1547} Decrepit Darkhound
	["{npc:1525} and Ravaged Corpses shamble through the fields just west of {area:159}; Decrepit Darkhounds roam there and on west along the road toward {npc:10666}. Johaan wants their blood, {npc:3549} their hides."] = "{npc:1525} und Ravaged Corpses schlurfen über die Felder direkt westlich von {area:159}; Decrepit Darkhounds streifen dort und weiter westlich an der Straße entlang Richtung {npc:10666}. Johaan will ihr Blut, {npc:3549} ihre Häute.",

	-- Step 55: Bowen Brisboise
	-- {npc:3523} Bowen Brisboise · {area:159} Brill · {quest:97961} Camping 101: Tailoring
	["{npc:3523}, by the road west of {area:159}: {quest:97961}"] = "{npc:3523}, an der Straße westlich von {area:159}: {quest:97961}",

	-- Step 56: Gordo
	-- {npc:10666} Gordo · {area:159} Brill · {area:166} Cold Hearth Manor
	["{npc:10666} walks the long road west of {area:159}, past {area:166}, and back: the arrow follows his road west until you meet him."] = "{npc:10666} läuft die lange Straße westlich von {area:159} an {area:166} vorbei und wieder zurück: Der Pfeil folgt seiner Straße nach Westen, bis du ihn triffst.",
	-- {npc:10666} Gordo
	["Ask {npc:10666} for his report"] = "Bitte {npc:10666} um seinen Bericht",

	-- Step 57: Calvin Montague
	-- {npc:6784} Calvin Montague · {area:156} Solliden Farmstead
	["{npc:6784} stands by the farmhouse at the {area:156}, on the way to the Crusader's Outpost."] = "{npc:6784} steht beim Bauernhaus auf dem {area:156}, auf dem Weg zum Außenposten der Kreuzfahrer.",
	-- {npc:6784} Calvin Montague · {npc:5688} Innkeeper Renee
	["{npc:6784}, by the farmhouse: talk to him for the duel; he offers it once {npc:5688} has his letter"] = "{npc:6784}, beim Bauernhaus: Sprich ihn für das Duell an; er bietet es an, sobald {npc:5688} seinen Brief hat",
	-- {npc:6784} Calvin Montague
	["Beat {npc:6784} in the duel"] = "Besiege {npc:6784} im Duell",

	-- Step 58: Crusader's Outpost
	["Crusader's Outpost"] = "Außenposten der Kreuzzügler",
	-- {npc:275954} Bareth Dawnstone
	-- plural, as words: Scarlet Warriors = {npc:1535} Scarlet Warrior
	["Scarlet Warriors guard the outpost north-west of the pumpkin fields. {npc:275954} is held inside: talk to him and stay with him until he is out.\nCareful: Scarlet Warriors are level 6-7 and not elite. Once their health falls to 15% they run off to bring help, so more of them may join the fight."] = "Scharlachrote Krieger bewachen den Außenposten nordwestlich der Kürbisfelder. {npc:275954} wird dort drinnen festgehalten: Sprich ihn an und bleib bei ihm, bis er draußen ist.\nVorsicht: Scharlachrote Krieger sind Stufe 6-7 und keine Elites. Sobald ihre Gesundheit auf 15% fällt, laufen sie weg, um Hilfe zu holen, sodass weitere von ihnen in den Kampf eingreifen können.",
	-- {npc:275954} Bareth Dawnstone
	["{npc:275954}, on the top floor"] = "{npc:275954}, im obersten Stockwerk",
	-- {npc:275954} Bareth Dawnstone
	["Escort {npc:275954} out of the outpost"] = "Eskortiere {npc:275954} aus dem Außenposten",

	-- Step 59: Brill
	-- {area:159} Brill · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Back east along the road to {area:159}. {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "Zurück die Straße nach Osten nach {area:159}. {npc:2128} (Magier), {npc:2129} (Priester), {npc:2127} (Hexenmeister) und {npc:2130} (Schurken) stehen oben im Gasthaus: Nimm drinnen die Treppe, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- {item:2320} Coarse Thread · {npc:2118} Abigail Shiel
	["{item:2320} from {npc:2118}, for Gretchen"] = "{item:2320} von {npc:2118}, für Gretchen",

	-- Step 60: Deathguard Kel
	-- {npc:12428} Deathguard Kel · {area:159} Brill · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12428} kneels by the north gate of {area:159}'s graveyard, on your way north. Cast {spell:613} (Rank 2) on him, then {spell:1243}: Fortitude first does not count."] = "{npc:12428} kniet am Nordtor des Friedhofs von {area:159}, auf deinem Weg nach Norden. Wirke {spell:613} (Rang 2) auf ihn, dann {spell:1243}: Seelenstärke zuerst zählt nicht.",
	-- {npc:12428} Deathguard Kel
	["Heal and fortify {npc:12428}"] = "Heile und stärke {npc:12428}",

	-- Step 61: Tirisfal Glades: kill these as you meet them
	-- {zone:1420} Tirisfal Glades
	["{zone:1420}: kill these as you meet them"] = "{zone:1420}: Töte sie, wenn sie dir begegnen",
	-- {area:159} Brill · {npc:3549} Shelene Rhobart · {quest:5482} Doom Weed · {area:164} Garren's Haunt · {npc:1753} Maggot Eye · {area:157} Agamand Mills
	-- plural, as words: Greater Duskbats = {npc:1553} Greater Duskbat · Vampiric Duskbats = {npc:1554} Vampiric Duskbat · Rot Hide Graverobbers = {npc:1941} Rot Hide Graverobber · Rot Hide Mongrels = {npc:1675} Rot Hide Mongrel
	-- alt: ["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him at the end.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "Große Nachtsauger (6-7) fliegen über die Felder um {area:159} und entlang der Straße nach Norden: Gretchen will ihre Felle, {npc:3549} ihre Flügel. Die Vampirnachtsauger (8-9) weiter draußen lassen sie auch fallen, schlagen aber härter zu.\nDas {quest:5482} wächst auf den Friedhofsfeldern direkt nördlich von {area:159}, wo die Grabräuber der Moderfelle graben; alle Moderfelle lassen den Eiter fallen.\nDie Bastarde der Moderfelle halten die Hügel weiter nördlich, um {area:164}. Lass {npc:1753} (Stufe 11) vorerst in seiner Hütte: Der Guide kommt am Ende für ihn zurück.\nDie Vile-Fin-Murlocs säumen die Nordküste: Sie lassen alle die Schuppen fallen, und die Minor Oracles und Muckdwellers die Häute für {npc:3549}. Direkt nördlich von {area:159} gibt es an der Küste Puddlejumpers und Minor Oracles (7-9) ohne Muckdwellers (9-10) in der Nähe."
	["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him after {area:157}.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "Größere Duskbataren (6-7) fliegen über die Felder um {area:159} und die Straße Richtung Norden: Gretchen will ihre Pelze, {npc:3549} ihre Flügel. Die blutsaugenden Duskbataren (8-9) weiter außen fallen sie ebenfalls, sind aber schwerer.
Der Quest {quest:5482} beginnt in den Friedhofsfeldern direkt nördlich von {area:159}, wo die Rot-Hull-Grave robber graben; alle Rot-Hüllen fallen Eiter.
Die Rot-Hull-Wolpertinger halten die Hügel weiter nördlich, um {area:164}. Lass {npc:1753} (Level 11) vorerst in seiner Hütte: der Guide kehrt danach um, nach {area:157}.
Die schmutzigen Fin-Murlocks lineren die nördliche Küste: alle fallen Schuppen, und die Minor-Orakel und Muckwimmer die Haut für {npc:3549}. Direkt nördlich von {area:159} hält die Küste Puddlejumpers und Minor-Orakel (7-9), ohne nah am Rand sitzende Muckwimmer (9-10).",
	-- {npc:1675} Rot Hide Mongrel · {area:164} Garren's Haunt
	["{npc:1675} walks around {area:164}: look inside the circle on the map"] = "{npc:1675} läuft um {area:164} herum: Schau im Kreis auf der Karte nach",

	-- Step 62: Brill
	-- {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["{npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:2128} (Magier), {npc:2129} (Priester), {npc:2127} (Hexenmeister) und {npc:2130} (Schurken) stehen oben im Gasthaus: Nimm drinnen die Treppe, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- {npc:246152} Shari Stilwell · {quest:91282} A Second Home · {quest:96899} Bandarion Keep
	["{npc:246152}, the Paladin trainer: {quest:91282}, to {quest:96899}"] = "{npc:246152}, der Paladinlehrer: {quest:91282}, nach {quest:96899}",
	-- {npc:1499} Magistrate Sevren
	["{npc:1499}, inside"] = "{npc:1499}, drinnen",
	-- {npc:2129} Dark Cleric Beryl · {item:16607} Acolyte's Sacrificial Robes
	["{npc:2129}, upstairs: the {item:16607}"] = "{npc:2129}, im Obergeschoss: die {item:16607}",

	-- Step 63: Deathguard Terrence
	-- {npc:1738} Deathguard Terrence · {quest:96895} The Argent Emissary · {npc:267009} Hadric Harlson · {area:159} Brill · {area:157} Agamand Mills
	["From level 10 {npc:1738} offers {quest:96895}: {npc:267009} waits at Linnea's camp, the next stop. Below 10 it waits for the {area:159} visit after {area:157}."] = "Ab Stufe 10 bietet {npc:1738} {quest:96895} an: {npc:267009} wartet in Linneas Lager, dem nächsten Halt. Unter Stufe 10 wartet sie auf den Besuch in {area:159} nach {area:157}.",

	-- Step 64: Deathguard Linnea's camp
	-- {area:159} Brill
	["Follow the road south-east from {area:159} past the zeppelin towers."] = "Folge der Straße von {area:159} nach Südosten an den Zeppelintürmen vorbei.",

	-- Step 65: Hadric Harlson
	-- {npc:267009} Hadric Harlson
	["{npc:267009} stands at the camp beside Linnea."] = "{npc:267009} steht im Lager neben Linnea.",

	-- Step 66: Magistrate Sevren
	-- {area:159} Brill · {area:157} Agamand Mills · {npc:1753} Maggot Eye · {npc:1515} Executor Zygand
	["Back up the road to {area:159}, on the way north-west to {area:157}. The Wanted poster for {npc:1753} stands beside {npc:1515}, in front of the inn."] = "Läuft die Straße zurück nach {area:159}, auf dem Weg nach Nordwesten zu {area:157}. Das Gesuch auf {npc:1753} steht neben {npc:1515}, vor dem Gasthaus.",
	["The Wanted poster beside Zygand"] = "Der Steckbrief neben Zygand",

	-- Step 67: Agamand Mills
	-- {area:157} Agamand Mills · {npc:1657} Devlin Agamand · {npc:1656} Thurman Agamand · {item:2839} A Letter to Yvette
	-- plural, as words: Cracked Skull Soldiers = {npc:1523} Cracked Skull Soldier · Darkeye Bonecasters = {npc:1522} Darkeye Bonecaster
	["Follow the road north-west to {area:157}. {npc:1657} walks the graveyard south of the mills; Nissa, Gregor and {npc:1656} haunt the mills themselves. Rattlecage and Cracked Skull Soldiers drop the ribs, Darkeye Bonecasters the skulls, and any of them may drop {item:2839}.\nCareful: Rotting undead and Darkeye Bonecasters near the Agamands can join a fight as adds."] = "Folge der Straße nach Nordwesten zu {area:157}. {npc:1657} läuft über den Friedhof südlich der Mühlen; Nissa, Gregor und {npc:1656} spuken in den Mühlen selbst. Rattlecage und Cracked Skull Soldiers lassen die Rippen fallen, Darkeye Bonecasters die Schädel, und jeder von ihnen kann {item:2839} fallen lassen.\nVorsicht: Verrottende Untote und Darkeye Bonecasters bei den Agamands können als Adds in einen Kampf eingreifen.",
	-- {npc:1655} Nissa Agamand
	["{npc:1655}; upstairs"] = "{npc:1655}; oben",
	-- {item:2839} A Letter to Yvette
	["{item:2839}, a rare drop"] = "{item:2839}, ein seltener Drop",
	["Only if the letter dropped"] = "Nur wenn der Brief gedroppt ist",

	-- Step 68: Maggot Eye
	-- {area:159} Brill · {area:164} Garren's Haunt · {npc:1753} Maggot Eye
	["On the way back to {area:159}, {area:164} is the Rot Hide camp on the hill east of the mills, south of the shore. {npc:1753} stands in the hut.\nCareful: {npc:1753} is level 11 and gnoll guards stand outside the hut and can join the fight: clear them one at a time first. If you slip past them and fight him inside, he fights alone."] = "Auf dem Rückweg nach {area:159} ist {area:164} das Rot-Hull-Lager auf dem Hügel östlich der Mühlen, südlich der Küste. {npc:1753} steht in der Hütte.
Vorsicht: {npc:1753} ist Level 11 und Gnoll-Wachguarden-Guard stehen vor der Hut und können der Schlacht beitreten: kläre sie zuerst einzeln. Falls du sie umgehst und kämpfst ihn in der Hut, kämpft er allein.",
	-- {item:3635} Maggot Eye's Paw
	["{item:3635}; inside"] = "{item:3635}; drinnen",

	-- Step 69: Brill
	-- {npc:1560} Yvette Farthing
	["{npc:1560}, in the inn"] = "{npc:1560}, im Gasthaus",
	-- {npc:2128} Cain Firesong · {npc:4568} Anastasia Hartwell · {zone:1458} Undercity
	["{npc:2128}: {npc:4568} in the {zone:1458} takes it"] = "{npc:2128}: {npc:4568} in {zone:1458} nimmt es an",
	-- {npc:5724} Ageron Kargal · {npc:5675} Carendin Halgar · {zone:1458} Undercity
	["{npc:5724}: {npc:5675} in the {zone:1458} takes it"] = "{npc:5724}: {npc:5675} in {zone:1458} nimmt es an",
	-- {npc:1738} Deathguard Terrence · {area:159} Brill
	["{npc:1738}, if you were below 10 on the last {area:159} visit"] = "{npc:1738}, falls du beim letzten Besuch in {area:159} unter Stufe 10 warst",

	-- Step 70: Ulag the Cleaver
	-- {npc:6390} Ulag the Cleaver
	["{npc:6390} waits in the mausoleum on the hill just north of town: open the gate and fight him."] = "{npc:6390} wartet im Mausoleum auf dem Hügel direkt nördlich der Stadt: Öffne das Tor und kämpfe gegen ihn.",

	-- Step 71: Carendin Halgar
	-- {area:159} Brill · {area:153} Ruins of Lordaeron · {area:1497} Undercity · {npc:5675} Carendin Halgar · {object:36082} Magic Quarter
	["Walk south from {area:159} to the {area:153} and down into the {area:1497}. {npc:5675} stands in the {object:36082}. The Scarlet camp is just west of the ruins."] = "Geh von {area:159} nach Süden zu {area:153} und hinab nach {area:1497}. {npc:5675} steht im {object:36082}. Das scharlachrote Lager liegt direkt westlich der Ruinen.",
	-- {npc:4551} Michael Garrett
	["{npc:4551}, the bat handler, on the way down from the Ruins"] = "{npc:4551}, der Fledermausführer, auf dem Weg hinunter von den Ruinen",
	-- {npc:5675} Carendin Halgar · {quest:1473} Creature of the Void
	["{npc:5675}: he offers {quest:1473} only once this is handed in"] = "{npc:5675}: Er bietet {quest:1473} erst an, wenn dies abgegeben ist",

	-- Step 72: Anastasia Hartwell
	-- {area:159} Brill · {area:153} Ruins of Lordaeron · {area:1497} Undercity · {npc:4568} Anastasia Hartwell · {object:36082} Magic Quarter
	["Walk south from {area:159} to the {area:153} and down into the {area:1497}. {npc:4568} stands in the {object:36082}. The Scarlet camp is just west of the ruins."] = "Geh von {area:159} nach Süden zu {area:153} und hinab nach {area:1497}. {npc:4568} steht im {object:36082}. Das scharlachrote Lager liegt direkt westlich der Ruinen.",

	-- Step 73: Back to Tirisfal Glades
	-- {zone:1420} Tirisfal Glades
	["Back to {zone:1420}"] = "Zurück nach {zone:1420}",
	["The Scarlet camp"] = "Das scharlachrote Lager",

	-- Step 74: Tirisfal Glades: kill these as you meet them
	-- {area:159} Brill · {npc:1662} Captain Perrine
	["Follow the road south-west from {area:159} to the Scarlet Crusade camp. {npc:1662} stands at its south end; every Scarlet there can drop a ring."] = "Folge der Straße von {area:159} nach Südwesten zum Lager des Scharlachroten Kreuzzugs. {npc:1662} steht an seinem Südende; jeder Scharlachrote dort kann einen Ring fallen lassen.",
	-- {npc:1537} Scarlet Zealot
	["{npc:1537} walks around here: look inside the circle on the map"] = "{npc:1537} läuft hier herum: Schau im Kreis auf der Karte nach",

	-- Step 75: Perrine's Chest
	-- {object:37098} Perrine's Chest · {npc:1662} Captain Perrine
	["{object:37098} stands beside {npc:1662} at the camp's south end."] = "{object:37098} steht neben {npc:1662} am Südende des Lagers.",

	-- Step 77: Hadric Harlson
	-- {npc:267009} Hadric Harlson · {npc:1495} Deathguard Linnea
	["{npc:267009} stands at {npc:1495}'s camp, on the road to the cult's farm."] = "{npc:267009} steht in {npc:1495}s Lager, an der Straße zur Farm des Kults.",

	-- Step 78: Balnir Farmstead: kill these as you meet them
	-- {area:165} Balnir Farmstead
	["{area:165}: kill these as you meet them"] = "{area:165}: Töte sie, wenn sie dir begegnen",
	-- {quest:99142} Tomb Weed · {npc:1664} Captain Vachon
	-- plural, as words: Bleeding Horrors = {npc:1529} Bleeding Horror · Wandering Spirits = {npc:1532} Wandering Spirit · Scarlet Friars = {npc:1538} Scarlet Friar
	["Follow the road east past the cult's farm. Bleeding Horrors and Wandering Spirits haunt the graves on the east side of the farmstead, where the {quest:99142} grows: Linnea wants eight of each.\nThe Scarlet Friars camp just north-east of the graves; {npc:1664} stands among them.\nThe spiders lurk in the woods at the far east end of the glades.\nCareful: Riptear (13) is elite and prowls west and north of the Scarlet Friars' camp: watch for him before you pull."] = "Folge der Straße nach Osten am Hof des Kults vorbei. Blutende Schrecken und Wandernde Geister spuken bei den Gräbern auf der Ostseite des Gehöfts, wo das {quest:99142} wächst: Linnea will von jedem acht.\nDie Scharlachroten Ordensmitglieder lagern direkt nordöstlich der Gräber; {npc:1664} steht unter ihnen.\nDie Spinnen lauern in den Wäldern am äußersten Ostende der Auen.\nVorsicht: Riptear (13) ist ein Elite und streift westlich und nördlich des Lagers der Scharlachroten Ordensmitglieder umher: Halte nach ihm Ausschau, bevor du pullst.",
	-- {item:7227} Balnir Snapdragons
	["{item:7227}, in the farmstead's garden"] = "{item:7227}, im Garten des Hofs",

	-- Step 79: Tirisfal Glades: kill these as you meet them
	-- {npc:1495} Deathguard Linnea
	-- plural, as words: Necrotic Crystal Fragments = {item:275851} Necrotic Crystal Fragment
	["On the way back west, the Cult of the Damned holds the farm just south-east of {npc:1495}'s camp. The Necrotic Crystal Fragments lie on the ground among the cultists, and the cultists carry some too.\nCareful: the cultists (22-22) stand close together and the Neophytes cast: pull one at a time from the edge of the farm."] = "Auf dem Rückweg nach Westen hält der Kult der Verdammten den Hof direkt südöstlich vom Lager von {npc:1495}. Die Nekrotischen Kristallfragmente liegen zwischen den Kultisten am Boden, und die Kultisten tragen auch einige bei sich.\nVorsicht: Die Kultisten (22-22) stehen dicht beieinander und die Neophyten zaubern: Pull einen nach dem anderen vom Rand des Hofs.",

	-- Step 81: Brill
	-- {area:159} Brill · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Back up the road to {area:159}. {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "Zurück die Straße hinauf nach {area:159}. {npc:2128} (Magier), {npc:2129} (Priester), {npc:2127} (Hexenmeister) und {npc:2130} (Schurken) stehen oben im Gasthaus: Nimm drinnen die Treppe, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- {npc:1518} Apothecary Johaan · {area:228} Sepulcher
	["{npc:1518}: for Renferrel at the {area:228}"] = "{npc:1518}: für Renferrel am {area:228}",
	-- {npc:2211} Captured Mountaineer
	["The {npc:2211}, in the inn's cellar"] = "Der {npc:2211}, im Keller des Gasthauses",

	-- Step 82: Clyde Kellen
	-- {npc:5690} Clyde Kellen · {area:159} Brill · {quest:97956} Camping 101: Fishing
	[{npc:5690}, east of {area:159}: {quest:97956}] = "{npc:5690}, östlich von {area:159}: {quest:97956}",

	-- Step 83: Leonid Barthalomew the Revered
	-- {area:159} Brill · {area:157} Agamand Mills · {area:16616} Whispering Forest · {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro · {quest:96896} A Righteous Cause · {area:16881} Shadowvale
	-- alt: ["West from {area:164} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "Von {area:164} nach Westen an {area:157} vorbei zum {area:16616}. Leonid steht direkt nördlich vom Lager von {npc:246389}.\n{npc:246389} und {npc:259190} lagern am Waldrand direkt südlich von Leonid. Jede Klasse kann beide Quests annehmen, sobald {quest:96896} abgegeben ist (Stufe 10). Sie schicken dich in den Keller unter {area:16881}, den nächsten Halt."
	["North-west from {area:159} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "Nordwestlich von {area:159} vorbei an {area:157} zum {area:16616}. Leonid steht direkt nördlich des Lagers von {npc:246389}.
{npc:246389} und {npc:259190} lagern am Waldrand direkt südlich von Leonid. Alle Klassen können beide Quests annehmen, sobald {quest:96896} übergeben ist (Level 10). Sie schicken dich in die Kellerrunde unter {area:16881}, den nächsten Stopp.",
	-- {npc:246378} Danitha Morr
	["Listen to Leonid and {npc:246378}, then talk to him again"] = "Hör Leonid und {npc:246378} zu, dann sprich erneut mit ihm",

	-- Step 84: Paladin: Bandarion Keep
	-- {quest:96899} Bandarion Keep
	["Paladin: {quest:96899}"] = "Paladin: {quest:96899}",
	-- {npc:246349} Breton Samuels
	["{npc:246349} waits at the keep's gate beside Leonid."] = "{npc:246349} wartet am Tor der Festung neben Leonid.",

	-- Step 85: Paladin: Murlocs at the Gates
	-- {quest:91285} Murlocs at the Gates
	["Paladin: {quest:91285}"] = "Paladin: {quest:91285}",
	-- {area:16881} Shadowvale
	["The Vile Fin murlocs lurk on the bluffs just east of the keep and in the camps around the lake to the south-west, on the way down to {area:16881}."] = "Die Vile-Fin-Murlocs lauern auf den Klippen direkt östlich der Festung und in den Lagern rund um den See im Südwesten, auf dem Weg hinunter nach {area:16881}.",
	-- plural, as words: Vile Fin Attackers = {npc:250283} Vile Fin Attacker
	["Vile Fin Attackers"] = "Angreifer der Finsterflossen",
	-- plural, as words: Vile Fin Seers = {npc:250282} Vile Fin Seer
	["Vile Fin Seers"] = "Seher der Finsterflossen",

	-- Step 86: Shadowvale
	-- {area:16881} Shadowvale · {area:16616} Whispering Forest
	-- plural, as words: Shadowvale Lurchers = {npc:260428} Shadowvale Lurcher
	["{area:16881} is the hollow at the west edge of the glades, south-west of the {area:16616}. Go down into the big basement under the ruined house (only a floor and a few pillars left, not the two-storey house): the bottles lie on its floor among the Shadowvale Lurchers and Mystics."] = "{area:16881} ist die Senke am Westrand der Auen, südwestlich des {area:16616}. Geh hinunter in den großen Keller unter dem zerstörten Haus (nur noch ein Boden und ein paar Säulen, nicht das zweistöckige Haus): Die Flaschen liegen auf seinem Boden zwischen den Shadowvale Lurchers und Mystics.",
	["the basement under the ruined house"] = "der Keller unter dem zerstörten Haus",
	-- {item:286269} Glowing Crystal Fragment
	["the {item:286269}, at the basement's south end"] = "der {item:286269}, am Südende des Kellers",
	-- plural, as words: Shadowvale Lurchers = {npc:260428} Shadowvale Lurcher
	["the Shadowvale Lurchers and Mystics drop the bones; below ground"] = "die Shadowvale Lurchers und Mystics lassen die Knochen fallen; unter der Erde",

	-- Step 87: Hilda the Breaker and Ephram Barbaro
	-- {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro
	["{npc:246389} and {npc:259190}"] = "{npc:246389} und {npc:259190}",
	-- {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro
	["Back up to the forest's edge south of the keep's gate: {npc:246389} and {npc:259190} take the bones and the crystal."] = "Zurück nach oben zum Waldrand südlich des Festungstors: {npc:246389} und {npc:259190} nehmen die Knochen und den Kristall.",

	-- Step 88: Paladin: Bandarion Keep
	-- {npc:259190} Ephram Barbaro · {npc:246389} Hilda the Breaker · {npc:246349} Breton Samuels · {npc:246393} Jorin Croge · {npc:246394} Ander Solliden · {npc:246378} Danitha Morr
	["{npc:259190} and {npc:246389} at the forest's edge, {npc:246349} at the gate, {npc:246393} and {npc:246394} nearby, {npc:246378} inside."] = "{npc:259190} und {npc:246389} am Waldrand, {npc:246349} am Tor, {npc:246393} und {npc:246394} in der Nähe, {npc:246378} drinnen.",
	-- {npc:246378} Danitha Morr
	["{npc:246378}, inside the keep"] = "{npc:246378}, in der Festung",

	-- Step 89: The Undercity
	-- {object:1661} The Undercity · {area:153} Ruins of Lordaeron · {npc:5675} Carendin Halgar · {object:36082} Magic Quarter · {item:6284} Runes of Summoning · {npc:4606} Aelthalyste · {object:36070} War Quarter · {npc:4568} Anastasia Hartwell
	["{object:1661} is under the {area:153}, beside the zeppelin towers. {npc:5675} is in the {object:36082}: use the {item:6284} on the summoning circle beside him and defeat the voidwalker. {npc:4606} is in the {object:36070}. {npc:4568} is in the {object:36082} too."] = "{object:1661} liegt unter {area:153}, neben den Zeppelintürmen. {npc:5675} ist im {object:36082}: Benutze die {item:6284} am Beschwörungskreis neben ihm und besiege den Leerwandler. {npc:4606} ist im {object:36070}. {npc:4568} ist ebenfalls im {object:36082}.",

	-- Step 91: Brill
	-- {npc:2132} Carolai Anise
	["{npc:2132}, inside"] = "{npc:2132}, drinnen",
	-- {area:159} Brill · {zone:1421} Silverpine Forest
	["The next guide walks south from {area:159} into {zone:1421}."] = "Der nächste Guide führt von {area:159} nach Süden in {zone:1421}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["/sit by her campfire until you get Boosted Rest"] = "/sit an ihrem Lagerfeuer, bis du Verbesserter Ruhebonus bekommst",
	-- ["Back to {area:159}."] = "Zurück nach {area:159}.",
	-- ["Back to {area:16881} and down into the basement under the ruined house: the Shadowvale Lurchers and Mystics there drop the bones, and the {item:286269} is at the basement's south end."] = "Zurück nach {area:16881} und hinunter in den Keller unter dem zerstörten Haus: Die Schattentalschlinger und Mystiker dort lassen die Knochen fallen, und {item:286269} liegt am Südende des Kellers.",
	-- ["Back up the road to {area:159}, on the way north-west to {area:157}."] = "Zurück die Straße hinauf nach {area:159}, auf dem Weg nach Nordwesten zu {area:157}.",
	-- ["Back up the road to {area:159}."] = "Die Straße hinauf zurück nach {area:159}.",
	-- ["Balnir graves"] = "Gräber von Balnirs Bauernhof",
	-- ["Duskbats and Darkhounds roam all along the road back west; finish the wings and hides on the way."] = "Nachtsauger und Schattenhunde streifen überall entlang der Straße zurück nach Westen umher; sammle unterwegs die restlichen Flügel und Felle.",
	-- ["Eleanor camps just south-west of town."] = "Eleanor lagert direkt südwestlich des Ortes.",
	-- ["Eleanor camps just south-west of town. With a profession learned, she also offers its Camping 101, which its trainer takes: in {area:159}, at Linnea's camp, or in the {zone:1458} in the next guide."] = "Eleanor lagert direkt südwestlich des Ortes. Wenn du einen Beruf erlernt hast, bietet sie auch das passende Camping 101 an, das sein Lehrer annimmt: in {area:159}, in Linneas Lager oder in {zone:1458} im nächsten Guide.",
	-- ["Fields west of {area:159}"] = "Felder westlich von {area:159}",
	-- ["Follow the road east to {area:159}. {npc:10665} stands at the north-west edge of town; the {area:2119} is the big inn in the middle, with {npc:1515} in front of it."] = "Folge der Straße nach Osten nach {area:159}. {npc:10665} steht am Nordwestrand des Ortes; {area:2119} ist das große Gasthaus in der Mitte, mit {npc:1515} davor.",
	-- ["Follow the road east. Bleeding Horrors and Wandering Spirits haunt the graves on the east side of the farmstead, where the {quest:99142} grows."] = "Folge der Straße nach Osten. Blutende Schrecken und Wandernde Geister spuken bei den Gräbern auf der Ostseite des Hofs, wo {quest:99142} wächst.",
	-- ["Follow the road east. Bleeding Horrors and Wandering Spirits haunt the graves on the east side of the farmstead, where the {quest:99142} grows: Linnea wants eight of each.\nThe Scarlet Friars camp just north-east of the graves; {npc:1664} stands among them.\nThe spiders lurk in the woods at the far east end of the glades.\nCareful: Riptear (13) is elite and prowls west and north of the Scarlet Friars' camp: watch for him before you pull."] = "Folge der Straße nach Osten. Bleeding Horrors und Wandering Spirits spuken bei den Gräbern auf der Ostseite des Gehöfts, wo das {quest:99142} wächst: Linnea will von jedem acht.\nDie Scarlet Friars lagern direkt nordöstlich der Gräber; {npc:1664} steht unter ihnen.\nDie Spinnen lauern in den Wäldern am äußersten Ostende der Auen.\nVorsicht: Riptear (13) ist ein Elite und streift westlich und nördlich des Lagers der Scarlet Friars umher: Halte nach ihm Ausschau, bevor du ziehst.",
	-- ["Follow the road north-east from {area:159} past {area:162}. {npc:1665} and his two Scarlet Bodyguards hold the Scarlet watchtower on the north-east coast, north of the {area:459}: pull the bodyguards first."] = "Folge der Straße von {area:159} nach Nordosten an {area:162} vorbei. {npc:1665} und seine zwei Scharlachroten Leibwachen halten den scharlachroten Wachturm an der Nordostküste, nördlich von {area:459}: Zieh zuerst die Leibwachen.",
	-- ["Follow the road north-west to {area:157}. {npc:1657} walks the graveyard south of the mills; Nissa, Gregor and {npc:1656} haunt the mills themselves. Rattlecage and Cracked Skull Soldiers drop the ribs, Darkeye Bonecasters the skulls, and any of them may drop {item:2839}. From here on, kill the Duskbats and Darkhounds you pass: {npc:3549} wants their wings and hides."] = "Folge der Straße nach Nordwesten zu {area:157}. {npc:1657} geht über den Friedhof südlich der Mühlen; Nissa, Gregor und {npc:1656} spuken in den Mühlen selbst. Klappernde Skelettsoldaten und Trümmerschädelsoldaten lassen die Rippen fallen, Dunkle Skelettmagier die Schädel, und jeder von ihnen kann {item:2839} fallen lassen. Töte ab hier die Nachtsauger und Schattenhunde, an denen du vorbeikommst: {npc:3549} will ihre Flügel und Felle.",
	-- ["Follow the road south back to {area:159}."] = "Folge der Straße nach Süden zurück nach {area:159}.",
	-- ["Follow the road south-east past {npc:1495}'s camp: the Cult of the Damned holds the farm just south-east of it. The Necrotic Crystal Fragments lie on the ground among the cultists, and the cultists carry some too."] = "Folge der Straße nach Südosten an {npc:1495}s Lager vorbei: Der Kult der Verdammten hält die Farm direkt südöstlich davon. Die Necrotic Crystal Fragments liegen zwischen den Kultisten auf dem Boden, und die Kultisten tragen auch welche bei sich.",
	-- ["Follow the road west past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp."] = "Folge der Straße nach Westen an {area:157} vorbei zu {area:16616}. Leonid steht direkt nördlich von {npc:246389}s Lager.",
	-- ["Follow the road west past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "Folge der Straße nach Westen an {area:157} vorbei zum {area:16616}. Leonid steht direkt nördlich von {npc:246389}s Lager.\n{npc:246389} und {npc:259190} lagern am Waldrand direkt südlich von Leonid. Jede Klasse kann beide Quests annehmen, sobald {quest:96896} abgegeben ist (Stufe 10). Sie schicken dich in den Keller unter {area:16881}, den nächsten Halt.",
	-- ["Free six Webbed Victims inside the cave for {npc:244808}"] = "Befreie sechs eingesponnene Opfer in der Höhle für {npc:244808}",
	-- ["Greater Duskbats"] = "Große Nachtsauger",
	-- ["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him at the end.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "Große Nachtsauger (6-7) fliegen über die Felder um {area:159} und entlang der Straße nach Norden: Gretchen will ihre Felle, {npc:3549} ihre Flügel. Die Vampirnachtsauger (8-9) weiter draußen lassen sie auch fallen, schlagen aber härter zu.\nDas {quest:5482} wächst auf den Friedhofsfeldern direkt nördlich von {area:159}, wo die Grabräuber der Moderfelle graben; alle Moderfelle lassen den Eiter fallen.\nDie Bastarde der Moderfelle halten die Hügel weiter nördlich, um {area:164}. Lass {npc:1753} (Stufe 11) vorerst in seiner Hütte: Der Guide kommt am Ende für ihn zurück.\nDie Vile-Fin-Murlocs säumen die Nordküste: Sie lassen alle die Schuppen fallen, und die Minor Oracles und Muckdwellers die Häute für {npc:3549}. Direkt nördlich von {area:159} gibt es an der Küste Puddlejumpers und Minor Oracles (7-9) ohne Muckdwellers (9-10) in der Nähe.",
	-- ["Greater Duskbats fly over the fields around {area:159} and along the road north."] = "Große Nachtsauger fliegen über die Felder um {area:159} und entlang der Straße nach Norden.",
	-- ["Greater Duskbats fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north. {npc:1753} (level 11) stands in their camp on the hill south of the shore: clear the gnolls around him first.\nCareful: Gnoll guards stand outside the hut and can join the fight. If you slip past them and fight him inside, he fights alone.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}."] = "Greater Duskbats fliegen über die Felder um {area:159} und entlang der Straße nach Norden: Gretchen will ihre Felle, {npc:3549} ihre Flügel.\nDas {quest:5482} wächst auf den Friedhofsfeldern direkt nördlich von {area:159}, wo die Rot Hide Graverobbers graben; alle Rot Hides lassen das Eiter fallen.\nDie Rot Hide Mongrels halten die Hügel weiter nördlich. {npc:1753} (Stufe 11) steht in ihrem Lager auf dem Hügel südlich der Küste: Räume zuerst die Gnolle um ihn herum.\nVorsicht: Gnollwachen stehen vor der Hütte und können in den Kampf eingreifen. Schleichst du an ihnen vorbei und kämpfst drinnen gegen ihn, kämpft er allein.\nDie Vile-Fin-Murlocs säumen die Nordküste: Sie lassen alle die Schuppen fallen, und die Minor Oracles und Muckdwellers die Häute für {npc:3549}.",
	-- ["Head west into the {area:16616}; {npc:246389} and {npc:259190} camp at its edge."] = "Geh nach Westen in {area:16616}; {npc:246389} und {npc:259190} lagern an seinem Rand.",
	-- ["Head west to the cave. The Young Night Web Spiders sit outside; the Night Web Spiders and the Webbed Victims are inside."] = "Geh nach Westen zur Höhle. Die Jungen Nachtweber sitzen draußen; die Nachtweber und die eingesponnenen Opfer sind drinnen.",
	-- ["Hearth to {area:159}"] = "Ruhestein nach {area:159}",
	-- ["Leave {area:154} by the road north-east. {npc:6784} stands by the farmhouse at the {area:156}."] = "Verlass {area:154} über die Straße nach Nordosten. {npc:6784} steht beim Bauernhaus auf {area:156}.",
	-- ["More Vile Fin murlocs walk the shore just north of the outpost."] = "Weitere Murlocs der Finsterflossen laufen am Ufer direkt nördlich des Außenpostens.",
	-- ["North to {area:164}, the Rot Hide camp on the hill south of the shore. {npc:1753} (level 11) stands in the hut: clear the gnolls around him first.\nCareful: Gnoll guards stand outside the hut and can join the fight. If you slip past them and fight him inside, he fights alone."] = "Nach Norden zu {area:164}, dem Lager der Moderfelle auf dem Hügel südlich der Küste. {npc:1753} (Stufe 11) steht in der Hütte: Räume zuerst die Gnolle um ihn herum.\nVorsicht: Gnollwachen stehen vor der Hütte und können in den Kampf eingreifen. Schleichst du an ihnen vorbei und kämpfst drinnen gegen ihn, kämpft er allein.",
	-- ["Paladin: {area:16616}"] = "Paladin: {area:16616}",
	-- ["Paladin: {area:16881}"] = "Paladin: {area:16881}",
	-- ["Paladins: {quest:90902} is done once you have healed five {npc:259377} around the church with {spell:635}."] = "Paladine: {quest:90902} ist erledigt, sobald du fünf {npc:259377} rund um die Kirche mit {spell:635} geheilt hast.",
	-- ["Rattlecage Skeletons wander the ruined houses in the north half of {area:154}. Young Scavengers and Duskbats roam all around the village; the Ragged Scavengers and Mangy Duskbats are on its east side."] = "Klappernde Skelette streifen durch die zerstörten Häuser in der Nordhälfte von {area:154}. Junge Aasfresser und Nachtsauger streifen überall im Dorf umher; die Struppigen Aasfresser und Räudigen Nachtsauger sind auf seiner Ostseite.",
	-- ["Rattlecage skulls"] = "Schädel klappernder Skelette",
	-- ["Rattlecages, scavengers and duskbats"] = "Klappernde Skelette, Aasfresser und Nachtsauger",
	-- ["Rot Hide graveyards"] = "Friedhöfe der Moderfelle",
	-- ["Scarlet Warriors guard the outpost just west of the pumpkin fields. {npc:275954} is held inside: talk to him and stay with him until he is out."] = "Scharlachrote Krieger bewachen den Außenposten direkt westlich der Kürbisfelder. {npc:275954} wird drinnen festgehalten: Sprich mit ihm und bleib bei ihm, bis er draußen ist.",
	-- ["Take the road south-east out of {area:159}; Terrence stands on it short of the zeppelin towers."] = "Nimm die Straße von {area:159} nach Südosten; Terrence steht darauf, kurz vor den Zeppelintürmen.",
	-- ["Talk to {npc:265944}"] = "Sprich mit {npc:265944}",
	-- ["The Rattlecage Skeletons in the ruined houses drop the skulls."] = "Die Klappernden Skelette in den zerstörten Häusern lassen die Schädel fallen.",
	-- ["The Rot Hide Graverobbers dig through the graveyards north of {area:159}; all the Rot Hides drop the ichor."] = "Die Grabräuber der Moderfelle graben auf den Friedhöfen nördlich von {area:159}; alle Moderfelle lassen das Sekret fallen.",
	-- ["The Rot Hide Mongrels hold the hills further north. {npc:1753} (level 11) stands in their camp on the hill south of the shore: clear the gnolls around him first."] = "Die Bastarde der Moderfelle halten die Hügel weiter nördlich. {npc:1753} (Stufe 11) steht in ihrem Lager auf dem Hügel südlich des Ufers: Räum zuerst die Gnolle um ihn herum weg.",
	-- ["The Scarlet Friars camp just north-east of the graves; {npc:1664} stands among them."] = "Die Scharlachroten Ordensmitglieder lagern direkt nordöstlich der Gräber; {npc:1664} steht zwischen ihnen.",
	-- ["The Vile Fin murlocs line the north shore."] = "Die Murlocs der Finsterflossen säumen das Nordufer.",
	-- ["The Wanted poster by the inn"] = "Der Steckbrief beim Gasthaus",
	-- ["The pumpkins grow in the Scarlet-held fields just north-west of the farmhouse.\nCareful: Farmers stand close to the pumpkins, so you can pull more than one at once. Scarlet mobs are found around the edges of the farm and a bit to the northwest."] = "Die Kürbisse wachsen auf den scharlachroten Feldern direkt nordwestlich des Bauernhauses.\nVorsicht: Bauern stehen nah bei den Kürbissen, du kannst also mehr als einen auf einmal pullen. Scharlachrote Mobs findest du an den Rändern der Farm und ein Stück weiter nordwestlich.",
	-- ["The pumpkins grow in the Scarlet-held fields north-west of Solliden."] = "Die Kürbisse wachsen auf den von den Scharlachroten gehaltenen Feldern nordwestlich von Sollidens Bauernhof.",
	-- ["The spiders lurk in the woods at the far east end of the glades."] = "Die Spinnen lauern in den Wäldern am äußersten Ostende von Tirisfal.",
	-- ["The spiders lurk in the woods at the far east end of the glades. {npc:276020}, a rogue abomination, wanders just north-west of them. {npc:276020} is elite: grouping up is advised."] = "Die Spinnen lauern in den Wäldern am äußersten Ostende von Tirisfal. {npc:276020}, eine abtrünnige Monstrosität, streift direkt nordwestlich von ihnen umher. {npc:276020} ist Elite: Eine Gruppe wird empfohlen.",
	-- ["The zeppelin lands at the tower just north-east of {zone:1454}'s main gate. Follow the road south into {zone:1411}, cross the {area:815} bridge below {area:379} and follow the road west to the {area:380}."] = "Der Zeppelin landet am Turm direkt nordöstlich des Haupttors von {zone:1454}. Folge der Straße nach Süden nach {zone:1411}, überquere die Brücke über {area:815} unterhalb von {area:379} und folge der Straße nach Westen nach {area:380}.",
	-- ["The {area:159} trainers are in and around the inn"] = "Die Lehrer von {area:159} sind im Gasthaus und drumherum",
	-- ["The {npc:1931}, in the town hall basement"] = "Der {npc:1931}, im Keller des Rathauses",
	-- ["The {npc:2211}, in the town hall basement"] = "Der {npc:2211}, im Keller des Rathauses",
	-- ["The {quest:5482} grows in the graveyard fields just north of {area:159}."] = "{quest:5482} wächst auf den Friedhofsfeldern direkt nördlich von {area:159}.",
	-- ["Vicious Night Web Spiders"] = "Heimtückische Nachtweber",
	-- ["Vile Fin murlocs"] = "Murlocs der Finsterflossen",
	-- ["Vile Fin shore"] = "Ufer der Finsterflossen",
	-- ["Walk on west to the {area:156}. {npc:1519} stands at the farm; {npc:6784}, by the farmhouse, wants a duel: talk to him."] = "Geh weiter nach Westen zu {area:156}. {npc:1519} steht beim Hof; {npc:6784}, beim Bauernhaus, will ein Duell: Sprich mit ihm.",
	-- ["Walk on west to {npc:6784} and talk to him: he wants a duel."] = "Geh weiter nach Westen zu {npc:6784} und sprich mit ihm: Er will ein Duell.",
	-- ["Walk south-east from {area:159} to the zeppelin towers outside the {area:153} and board the zeppelin to {zone:1454} (the other one goes to {object:3202})."] = "Geh von {area:159} nach Südosten zu den Zeppelintürmen vor {area:153} und steig in den Zeppelin nach {zone:1454} (der andere fliegt nach {object:3202}).",
	-- ["Walk south-west from the mills: the pumpkins grow in the Scarlet-held fields north-west of Solliden."] = "Geh von den Mühlen nach Südwesten: Die Kürbisse wachsen auf den von den Scharlachroten gehaltenen Feldern nordwestlich von Sollidens Bauernhof.",
	-- ["Walk south-west to the {area:156}; Simmer stands at the farm."] = "Geh nach Südwesten zu {area:156}; Simmer steht beim Hof.",
	-- ["Webbed Victims"] = "Eingesponnene Opfer",
	-- ["West from {area:164} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "Von {area:164} nach Westen an {area:157} vorbei zum {area:16616}. Leonid steht direkt nördlich vom Lager von {npc:246389}.\n{npc:246389} und {npc:259190} lagern am Waldrand direkt südlich von Leonid. Jede Klasse kann beide Quests annehmen, sobald {quest:96896} abgegeben ist (Stufe 10). Sie schicken dich in den Keller unter {area:16881}, den nächsten Halt.",
	-- ["With {skill:129} learned, Eleanor also offers its Camping 101: {npc:5759} in the {area:159} inn takes it."] = "Wenn du {skill:129} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:5759} im Gasthaus von {area:159} nimmt es an.",
	-- ["With {skill:164} learned, Eleanor also offers its Camping 101: {npc:4605} in the {zone:1458} (next guide) takes it."] = "Wenn du {skill:164} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:4605} in {zone:1458} (nächster Guide) nimmt es an.",
	-- ["With {skill:165} learned, Eleanor also offers its Camping 101: {npc:3549} at {npc:1495}'s camp takes it."] = "Wenn du {skill:165} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:3549} im Lager von {npc:1495} nimmt es an.",
	-- ["With {skill:171} learned, Eleanor also offers its Camping 101: {npc:2132} in {area:159} takes it."] = "Wenn du {skill:171} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:2132} in {area:159} nimmt es an.",
	-- ["With {skill:182} learned, Eleanor also offers its Camping 101: {npc:2114} in {area:159} takes it."] = "Wenn du {skill:182} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:2114} in {area:159} nimmt es an.",
	-- ["With {skill:186} learned, Eleanor also offers its Camping 101: {npc:4598} in the {zone:1458} (next guide) takes it."] = "Wenn du {skill:186} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:4598} in {zone:1458} (nächster Guide) nimmt es an.",
	-- ["With {skill:197} learned, Eleanor also offers its Camping 101: {npc:3523} on the road west of {area:159} takes it."] = "Wenn du {skill:197} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:3523} an der Straße westlich von {area:159} nimmt es an.",
	-- ["With {skill:202} learned, Eleanor also offers its Camping 101: {npc:4586} in the {zone:1458} (next guide) takes it."] = "Wenn du {skill:202} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:4586} in {zone:1458} (nächster Guide) nimmt es an.",
	-- ["With {skill:333} learned, Eleanor also offers its Camping 101: {npc:5695} in the {area:159} inn takes it."] = "Wenn du {skill:333} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:5695} im Gasthaus von {area:159} nimmt es an.",
	-- ["With {skill:393} learned, Eleanor also offers its Camping 101: {npc:6289} at {npc:1495}'s camp takes it."] = "Wenn du {skill:393} erlernt hast, bietet Eleanor auch das passende Camping 101 an: {npc:6289} im Lager von {npc:1495} nimmt es an.",
	-- ["Zeppelin to {zone:1411}"] = "Zeppelin nach {zone:1411}",
	-- ["Zeppelin tower"] = "Zeppelinturm",
	-- ["in the inn: ask him about cooking"] = "im Gasthaus: Frag ihn nach dem Kochen",
	-- ["{area:16881} is the hollow at the west edge of the glades. Go down into the big basement under the ruined house (only a floor and a few pillars left, not the two-storey house): the bottles lie on its floor among the Shadowvale Lurchers and Mystics."] = "{area:16881} ist die Senke am Westrand der Lichtungen. Geh hinunter in den großen Keller unter dem zerstörten Haus (nur ein Boden und ein paar Säulen sind übrig, nicht das zweistöckige Haus): Die Flaschen liegen auf seinem Boden zwischen den Schattentalschlingern und Mystikern.",
	-- ["{area:16881} is the hollow at the west edge of the glades. The Shadowvale Lurchers and Mystics drop the bones; the bottles lie on the ground among them, and the {item:286269} is at the south end."] = "{area:16881} ist die Senke am Westrand von Tirisfal. Die Schattentalschlinger und Schattentalmystiker lassen die Knochen fallen; die Flaschen liegen zwischen ihnen am Boden, und {item:286269} ist am Südende.",
	-- ["{item:286326}, from {npc:276020}"] = "{item:286326}, von {npc:276020}",
	-- ["{npc:10666}, the big abomination, walks the road a little further east. The {item:12737} grows along the road around him."] = "{npc:10666}, die große Monstrosität, geht ein Stück weiter östlich die Straße entlang. Das {item:12737} wächst entlang der Straße um ihn herum.",
	-- ["{npc:12428} kneels by the north gate of {area:159}'s graveyard, on your way north. Cast Lesser Heal (Rank 2) on him, then Power Word: Fortitude: Fortitude first does not count."] = "{npc:12428} kniet am Nordtor des Friedhofs von {area:159}, auf deinem Weg nach Norden. Wirke Geringes Heilen (Rang 2) auf ihn, dann Machtwort: Seelenstärke: Seelenstärke zuerst zählt nicht.",
	-- ["{npc:1495}: {npc:276020}, an elite abomination in the east"] = "{npc:1495}: {npc:276020}, eine Elite-Monstrosität im Osten",
	-- ["{npc:1496} stands in {area:159}. {npc:6390} waits in the mausoleum on the hill just north of town: open the gate and fight him."] = "{npc:1496} steht in {area:159}. {npc:6390} wartet im Mausoleum auf dem Hügel direkt nördlich des Ortes: Öffne das Tor und kämpfe gegen ihn.",
	-- ["{npc:1496}: Defensive Stance"] = "{npc:1496}: Verteidigungshaltung",
	-- ["{npc:1525} and Ravaged Corpses shamble through the fields just west of {area:159}; Darkhounds roam a little further west, toward {npc:10666}."] = "{npc:1525} und Verheerte Kadaver schlurfen über die Felder direkt westlich von {area:159}; Schattenhunde streifen etwas weiter westlich umher, Richtung {npc:10666}.",
	-- ["{npc:1661}, beside the church"] = "{npc:1661}, neben der Kirche",
	-- ["{npc:1667} stands at the south end of the Scarlet farm."] = "{npc:1667} steht am Südende des scharlachroten Bauernhofs.",
	-- ["{npc:2119}, the warrior trainer"] = "{npc:2119}, der Kriegerlehrer",
	-- ["{npc:2123}, the priest trainer in the church, sends you to {npc:2129} in {area:159}. Train Lesser Heal (Rank 2) from him now: the wounded guard Beryl sends you to needs it."] = "{npc:2123}, der Priesterlehrer in der Kirche, schickt dich zu {npc:2129} in {area:159}. Lerne Geringes Heilen (Rang 2) jetzt bei ihm: Die verwundete Wache, zu der Beryl dich schickt, braucht es.",
	-- ["{npc:2132}, beside Johaan"] = "{npc:2132}, neben Johaan",
	-- ["{npc:244808} and {npc:5667}"] = "{npc:244808} und {npc:5667}",
	-- ["{npc:244808} and {npc:5667} stand beside the church."] = "{npc:244808} und {npc:5667} stehen neben der Kirche.",
	-- ["{npc:246389} and {npc:259190} camp at the forest's edge, just south of Leonid. Their quests need level 10."] = "{npc:246389} und {npc:259190} lagern am Waldrand, direkt südlich von Leonid. Ihre Quests brauchen Stufe 10.",
	-- ["{npc:267009} stands at {npc:1495}'s camp."] = "{npc:267009} steht im Lager von {npc:1495}.",
	-- ["{npc:3615}, the wind rider master"] = "{npc:3615}, der Windreitermeister",
	-- ["{npc:5667}: Summon Imp"] = "{npc:5667}: Wichtel beschwören",
	-- ["{npc:5675}: Summon Voidwalker"] = "{npc:5675}: Leerwandler beschwören",
	-- ["{quest:90902}: the {npc:259377} lie around the church. Heal five of them with Holy Light."] = "{quest:90902}: Die {npc:259377} liegen rund um die Kirche. Heile fünf von ihnen mit Heiliges Licht.",
	-- ["{quest:91208}: the {npc:246143} fled into the hills just west of the church."] = "{quest:91208}: Der {npc:246143} ist in die Hügel direkt westlich der Kirche geflohen.",
	-- ["{quest:96897} holds the farm just south-east of the camp. The Necrotic Crystal Fragments lie on the ground among the cultists, and the cultists carry some too."] = "{quest:96897} hält den Hof direkt südöstlich des Lagers. Die Nekrotischen Kristallfragmente liegen zwischen den Kultisten am Boden, und die Kultisten tragen auch einige bei sich.",
}
