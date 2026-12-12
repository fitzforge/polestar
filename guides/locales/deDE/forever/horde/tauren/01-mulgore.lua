-- German (deDE): the guide forever/horde/tauren/01-mulgore (forever/horde/tauren/01-mulgore.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Camp Narache
	-- {area:221} Camp Narache · {npc:2980} Grull Hawkwind
	["You start on the mesa of {area:221}. {npc:2980} and the chief stand by the big tent in the middle."] = "Du beginnst auf dem Tafelberg von {area:221}. {npc:2980} und der Häuptling stehen beim großen Zelt in der Mitte.",
	-- {npc:2981} Chief Hawkwind
	["{npc:2981}, inside"] = "{npc:2981}, drinnen",

	-- Step 2: Greatmother Hawkwind
	-- {npc:2991} Greatmother Hawkwind · {object:2907} Water Pitcher
	["{npc:2991} sits by the tent on the camp's eastern edge; the {object:2907} stands next to her."] = "{npc:2991} sitzt beim Zelt am Ostrand des Lagers; {object:2907} steht neben ihr.",

	-- Step 3: Camp Narache: kill these as you meet them
	-- {area:221} Camp Narache
	["{area:221}: kill these as you meet them"] = "{area:221}: Töte sie, wenn sie dir begegnen",
	-- {npc:2980} Grull Hawkwind
	["Plainstriders roam the mesa all around the camp: take their meat and feathers on the way back to {npc:2980}."] = "Ebenenschreiter streifen über die ganze Mesa rund ums Lager: Nimm ihr Fleisch und ihre Federn auf dem Rückweg zu {npc:2980} mit.",

	-- Step 4: Grull Hawkwind
	-- {npc:3059} Harutt Thunderhorn
	["{npc:3059}, the warrior trainer; inside"] = "{npc:3059}, der Kriegerlehrer; drinnen",
	-- {npc:3061} Lanka Farshot
	["{npc:3061}, the hunter trainer"] = "{npc:3061}, die Jägerlehrerin",
	-- {npc:3062} Meela Dawnstrider
	["{npc:3062}, the shaman trainer in camp"] = "{npc:3062}, die Schamanenlehrerin im Lager",
	-- {npc:3060} Gart Mistrunner
	["{npc:3060}, the druid trainer beside him"] = "{npc:3060}, der Druidenlehrer neben ihr",
	["Inside"] = "Drinnen",

	-- Step 5: The Hunt Continues
	-- {npc:6775} Antur Fallow
	-- plural, as words: Mountain Cougars = {npc:2961} Mountain Cougar
	["{npc:6775} stands at the west end of the camp, at the north-west corner of the hills where the Mountain Cougars prowl: take his quest, then hunt the cougars south through the hills towards the Seer's tent at their foot."] = "{npc:6775} steht am Westende des Lagers, an der Nordwestecke der Hügel, wo die Bergpumas umherstreifen: Nimm seine Quest an und jag dann die Pumas durch die Hügel nach Süden, zum Zelt des Sehers an ihrem Fuß.",

	-- Step 6: Seer Graytongue
	["The Seer's tent stands at the foot of the cougars' hills."] = "Das Zelt des Sehers steht am Fuß der Hügel mit den Pumas.",

	-- Step 7: The shrine of An'she and Mu'sha
	["The shrine of An'she and Mu'sha"] = "Der Schrein von An'she und Mu'sha",
	-- {object:660739} Ritual Fire
	["The incense burns out in ten minutes: run straight east along the southern hills to the {object:660739}."] = "Der Weihrauch brennt in zehn Minuten ab: Lauf an den südlichen Hügeln entlang direkt nach Osten zum {object:660739}.",

	-- Step 8: Grull Hawkwind
	-- {area:221} Camp Narache
	["Back north-west up to {area:221}."] = "Zurück nach Nordwesten hinauf nach {area:221}.",
	-- {npc:3209} Brave Windfeather · {npc:2980} Grull Hawkwind · {area:221} Camp Narache
	["{npc:3209}, next to {npc:2980}; walks around {area:221}: look inside the circle on the map"] = "{npc:3209}, neben {npc:2980}; läuft um {area:221} herum: Schau im Kreis auf der Karte nach",

	-- Step 9: Red Cloud Mesa: kill these as you meet them
	-- {area:220} Red Cloud Mesa
	["{area:220}: kill these as you meet them"] = "{area:220}: Töte sie, wenn sie dir begegnen",
	-- {npc:8554} Chief Sharptusk Thornmantle · {object:3076} Dirt-stained Map
	-- plural, as words: Battleboars = {npc:2966} Battleboar
	["Battleboars graze north of the shrine; the Bristleback quilboar hold the ravine to the north-east. {npc:8554} stands at its eastern end, and the {object:3076} lies on the ground in the camp."] = "Kampfeber grasen nördlich des Schreins; die Stacheleber der Borstennacken halten die Schlucht im Nordosten. {npc:8554} steht an ihrem östlichen Ende, und {object:3076} liegt im Lager auf dem Boden.",
	["Below ground"] = "Unter der Erde",

	-- Step 10: Deathskip to Red Cloud Mesa
	-- {area:220} Red Cloud Mesa
	["Deathskip to {area:220}"] = "Deathskip nach {area:220}",
	-- {npc:2954} Bristleback Battleboar · {npc:6491} Spirit Healer
	["Die to the mobs at 63.7,78.4 ({npc:2954}): a death there sends you to this graveyard. Release your spirit and take the {npc:6491}'s resurrection."] = "Stirb bei den Mobs auf 63.7,78.4 ({npc:2954}): Ein Tod dort schickt dich zu diesem Friedhof. Gib deinen Geist frei und nimm die Wiederbelebung des {npc:6491} an.",

	-- Step 11: Camp Narache
	["Back west to the camp."] = "Zurück nach Westen zum Lager.",
	-- {npc:3209} Brave Windfeather · {area:221} Camp Narache
	["{npc:3209} walks around {area:221}: look inside the circle on the map"] = "{npc:3209} läuft um {area:221} herum: Schau im Kreis auf der Karte nach",

	-- Step 12: Seer Ravenfeather
	-- {npc:5888} Seer Ravenfeather · {area:221} Camp Narache · {quest:1519} Call of Earth
	["{npc:5888} stands in {area:221}. {quest:1519} needs level 4, which you reach with the turn-ins here."] = "{npc:5888} steht im {area:221}. {quest:1519} erfordert Stufe 4, die du mit den Abgaben hier erreichst.",

	-- Step 13: Ritual Salve
	-- {area:358} Brambleblade Ravine
	-- plural, as words: Bristleback Shamans = {npc:2953} Bristleback Shaman
	["Back east to {area:358}: the Bristleback Shamans stand among the quilboar there."] = "Zurück nach Osten zur {area:358}: Die Schamanen der Borstennacken stehen dort zwischen den Stacheleber.",

	-- Step 14: Call of Earth
	-- {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["Only the {item:6635} shows the {npc:5891}, on the mesa east of the camp."] = "Nur der {item:6635} zeigt den {npc:5891}, auf der Mesa östlich des Lagers.",
	-- {npc:5888} Seer Ravenfeather · {npc:5873} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5888}: {npc:5873} and your {item:5175}"] = "{npc:5888}: {npc:5873} und dein {item:5175}",

	-- Step 15: Kaga Wildhoof
	-- {npc:265810} Kaga Wildhoof · {area:222} Bloodhoof Village · {area:220} Red Cloud Mesa · {spell:1229451} Boosted Rest · {zone:1456} Thunder Bluff · {zone:1413} Barrens
	["{npc:265810} waits on the road just south of {area:222}, north out of {area:220}, and sitting by her campfire gives {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the {zone:1456} stop, or in the western {zone:1413} for engineering."] = "{npc:265810} wartet an der Straße direkt südlich von {area:222}, wenn du {area:220} nach Norden verlässt, und am Lagerfeuer bei ihr zu sitzen gibt {spell:1229451}. Hast du einen Beruf gelernt, bietet Kaga auch dessen Camping 101 an, das der Lehrer dieses Berufs annimmt: in Bloodhoof, beim Halt in {zone:1456} oder für Ingenieurskunst im Westen von {zone:1413}.",
	-- {spell:1229451} Boosted Rest
	["/sit by Kaga's campfire until you get {spell:1229451}"] = "/sit an Kagas Lagerfeuer, bis du {spell:1229451} bekommst",

	-- Step 16: Camping 101: Skinning
	-- {npc:6290} Yonn Deepcut · {skill:393} Skinning
	["{npc:6290} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:6290} nimmt sie entgegen, sobald deine Fertigkeit in {skill:393} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:6290} Yonn Deepcut
	["{npc:265810}: for {npc:6290}"] = "{npc:265810}: für {npc:6290}",

	-- Step 17: Camping 101: Leatherworking
	-- {npc:3069} Chaw Stronghide · {skill:165} Leatherworking
	["{npc:3069} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3069} nimmt sie entgegen, sobald deine Fertigkeit in {skill:165} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:3069} Chaw Stronghide
	["{npc:265810}: for {npc:3069}"] = "{npc:265810}: für {npc:3069}",

	-- Step 18: Camping 101: First Aid
	-- {npc:5939} Vira Younghoof · {skill:129} First Aid
	["{npc:5939} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:5939} nimmt sie entgegen, sobald deine Fertigkeit in {skill:129} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:5939} Vira Younghoof
	["{npc:265810}: for {npc:5939}"] = "{npc:265810}: für {npc:5939}",

	-- Step 19: Camping 101: Fishing
	-- {npc:5938} Uthan Stillwater · {skill:356} Fishing
	["{npc:5938} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:5938} nimmt sie entgegen, sobald deine Fertigkeit in {skill:356} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:5938} Uthan Stillwater
	["{npc:265810}: for {npc:5938}"] = "{npc:265810}: für {npc:5938}",

	-- Step 20: Camping 101: Herbalism
	-- {npc:3013} Komin Winterhoof · {skill:182} Herbalism
	["{npc:3013} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3013} nimmt sie entgegen, sobald deine Fertigkeit in {skill:182} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:3013} Komin Winterhoof
	["{npc:265810}: for {npc:3013}"] = "{npc:265810}: für {npc:3013}",

	-- Step 21: Camping 101: Mining
	-- {npc:3001} Brek Stonehoof · {skill:186} Mining
	["{npc:3001} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3001} nimmt sie entgegen, sobald deine Fertigkeit in {skill:186} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:3001} Brek Stonehoof
	["{npc:265810}: for {npc:3001}"] = "{npc:265810}: für {npc:3001}",

	-- Step 22: Camping 101: Alchemy
	-- {npc:11047} Kray · {skill:171} Alchemy
	["{npc:11047} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11047} nimmt sie entgegen, sobald deine Fertigkeit in {skill:171} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:11047} Kray
	["{npc:265810}: for {npc:11047}"] = "{npc:265810}: für {npc:11047}",

	-- Step 23: Camping 101: Blacksmithing
	-- {npc:10278} Thrag Stonehoof · {skill:164} Blacksmithing
	["{npc:10278} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:10278} nimmt sie entgegen, sobald deine Fertigkeit in {skill:164} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:10278} Thrag Stonehoof
	["{npc:265810}: for {npc:10278}"] = "{npc:265810}: für {npc:10278}",

	-- Step 24: Camping 101: Enchanting
	-- {npc:11071} Mot Dawnstrider · {skill:333} Enchanting
	["{npc:11071} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11071} nimmt sie entgegen, sobald deine Fertigkeit in {skill:333} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:11071} Mot Dawnstrider
	["{npc:265810}: for {npc:11071}"] = "{npc:265810}: für {npc:11071}",

	-- Step 25: Camping 101: Tailoring
	-- {npc:11051} Vhan · {skill:197} Tailoring
	["{npc:11051} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11051} nimmt sie entgegen, sobald deine Fertigkeit in {skill:197} 20 beträgt: Sammle oder stelle bis dahin her, der Guide geht inzwischen weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:11051} Vhan
	["{npc:265810}: for {npc:11051}"] = "{npc:265810}: für {npc:11051}",

	-- Step 26: Camping 101: Engineering
	-- {npc:10993} Twizwick Sprocketgrind · {skill:202} Engineering
	["{npc:10993} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:10993} nimmt sie an, sobald deine Fertigkeit in {skill:202} 20 erreicht: Sammle oder stelle bis dahin her, der Guide läuft so lange weiter.",
	-- {npc:265810} Kaga Wildhoof · {npc:10993} Twizwick Sprocketgrind · {zone:1413} Barrens
	["{npc:265810}: for {npc:10993}, in the western {zone:1413}"] = "{npc:265810}: für {npc:10993}, im Westen von {zone:1413}",

	-- Step 27: Bloodhoof Village
	-- {npc:3063} Krang Stonehoof
	-- plural, as words: Novice Warriors = {npc:10721} Novice Warrior
	["{npc:3063}'s quest: beat three Novice Warriors (or players in duels) next to him."] = "Die Quest von {npc:3063}: Besiege drei Kriegernovizen (oder Spieler im Duell) neben ihm.",
	-- {npc:3222} Brave Wildrunner · {area:222} Bloodhoof Village
	["{npc:3222} walks around {area:222}: look inside the circle on the map"] = "{npc:3222} läuft um {area:222} herum: Schau im Kreis auf der Karte nach",

	-- Step 28: Bloodhoof Village
	-- {npc:3067} Pyall Silentstride
	["{npc:3067}: Camping 101 asks you to learn it"] = "{npc:3067}: Camping 101 verlangt, dass du es lernst",

	-- Step 29: Yonn Deepcut
	-- {npc:6290} Yonn Deepcut · {npc:3067} Pyall Silentstride · {quest:97936} Camping 101: Skinning
	["{npc:6290}, beside {npc:3067}: {quest:97936}"] = "{npc:6290}, neben {npc:3067}: {quest:97936}",

	-- Step 30: Chaw Stronghide
	-- {npc:3069} Chaw Stronghide · {npc:3067} Pyall Silentstride · {quest:97934} Camping 101: Leatherworking
	["{npc:3069}, beside {npc:3067}: {quest:97934}"] = "{npc:3069}, neben {npc:3067}: {quest:97934}",

	-- Step 33: Poison Water
	-- plural, as words: Wiry Swoops = {npc:2969} Wiry Swoop · Adult Plainstriders = {npc:2956} Adult Plainstrider · Elder Plainstriders = {npc:2957} Elder Plainstrider · Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["Prairie Wolves, Wiry Swoops and Adult Plainstriders roam the plains around the village; the plains just south of it, toward the well, hold them without the Elder Plainstriders (8-9) and Prairie Wolf Alphas (9-10) that roam farther out."] = "Präriewölfe, Drahtige Sturzflieger und Erwachsene Ebenenschreiter streifen über die Ebenen um das Dorf; die Ebenen direkt südlich davon, Richtung Brunnen, haben sie ohne die Alten Ebenenschreiter (8-9) und Präriewolfalphas (9-10), die weiter draußen umherstreifen.",
	-- plural, as words: Wiry Swoops = {npc:2969} Wiry Swoop
	["Wiry Swoops south-east of the village"] = "",
	-- {object:2910} Well Stone
	["{object:2910}, 170 yd east"] = "{object:2910}, 170 yd östlich",

	-- Step 35: Winterhoof Water Well
	-- {npc:2988} Morin Cloudstalker · {quest:99079} Longwalker Malah · {area:821} Rolling Plains
	["The well lies south-east of the village. {npc:2988} camps beside it, and {quest:99079} stands on the {area:821} a little east."] = "Der Brunnen liegt südöstlich des Dorfes. {npc:2988} lagert daneben, und {quest:99079} steht ein Stück östlich in den {area:821}.",
	-- {npc:2988} Morin Cloudstalker
	["{npc:2988} walks around here: look inside the circle on the map"] = "{npc:2988} läuft hier herum: Schau im Kreis auf der Karte nach",

	-- Step 37: Mulgore: kill these as you meet them
	-- {zone:1412} Mulgore
	["{zone:1412}: kill these as you meet them"] = "{zone:1412}: Töte sie, wenn sie dir begegnen",
	-- {quest:96130} Chakuyak · {npc:3056} Ghost Howl
	-- plural, as words: Prairie Stalkers = {npc:2959} Prairie Stalker · Flatland Cougars = {npc:3035} Flatland Cougar
	["{quest:96130}, a lone wolf, prowls the plains west of the village. Prairie Stalkers and Flatland Cougars roam the plains north and west of it.\nCareful: {npc:3056} (12, a rare white wolf) roams the plains too: leave it be."] = "{quest:96130}, ein einsamer Wolf, pirscht über die Ebenen westlich des Dorfes. Prärie-Pirscher und Flachland-Pumas ziehen über die Ebenen nördlich und westlich davon.\nVorsicht: {npc:3056} (12, ein seltener weißer Wolf) streift ebenfalls über die Ebenen: lass ihn in Ruhe.",

	-- Step 38: Bloodhoof Village
	-- {npc:277182} Ahab Wheathoof · {item:287505} Tender Strider Meat
	["{npc:277182} stands at the north edge of the village. Kyle wants {item:287505} from plainstriders."] = "{npc:277182} steht am Nordrand des Dorfs. Kyle will {item:287505} von Ebenenschreitern.",

	-- Step 39: Thunderhorn Water Well
	-- {item:287505} Tender Strider Meat
	-- plural, as words: Adult Plainstriders = {npc:2956} Adult Plainstrider
	["The well lies north of the village. Adult Plainstriders graze around it: they drop the {item:287505} for Kyle."] = "Der Brunnen liegt nördlich des Dorfes. Ausgewachsene Ebenenschreiter grasen um ihn herum: Sie lassen das {item:287505} für Kyle fallen.",

	-- Step 40: Bloodhoof Village
	-- {npc:277154} Kyle the Frenzied · {item:287505} Tender Strider Meat
	["{npc:277154} runs around the village: give him the {item:287505}"] = "{npc:277154} rennt durchs Dorf: Gib ihm das {item:287505}",
	-- {npc:277182} Ahab Wheathoof
	["{npc:277182}, at the north end of the village"] = "{npc:277182}, am Nordende des Dorfs",

	-- Step 41: Dwarven Digging
	-- {area:222} Bloodhoof Village · {area:404} Bael'dun Digsite
	-- plural, as words: Prospector's Picks = {item:4702} Prospector's Pick
	["Head west from {area:222} to the {area:404}: the dwarves (level 7-9) carry the Prospector's Picks."] = "",
	-- {item:4703} Broken Tools
	["{item:4703}, at the digsite forge"] = "{item:4703}, an der Schmiede der Ausgrabungsstätte",

	-- Step 42: Sharing the Land
	-- {area:818} Palemane Rock · {npc:272203} Perith Stormhoof
	["South of the digsite, the Palemane gnolls (level 5-8) hold {area:818}. {npc:272203} is held in their camp: lead him out."] = "",
	-- {npc:2950} Palemane Skinner · {area:16677} Bristleback Retreat
	["{npc:2950} walks around {area:16677}: look inside the circle on the map"] = "{npc:2950} läuft um {area:16677} herum: Schau im Kreis auf der Karte nach",
	-- {npc:2951} Palemane Poacher
	["{npc:2951}, below ground"] = "{npc:2951}, unter der Erde",

	-- Step 44: The Ravaged Caravan
	-- {zone:1456} Thunder Bluff
	["The wrecked caravan lies north-east of the village, east of the road to {zone:1456}."] = "Die zerstörte Karawane liegt nordöstlich des Dorfes, östlich der Straße nach {zone:1456}.",

	-- Step 45: Morin Cloudstalker
	-- {area:396} Winterhoof Water Well
	["South to the {area:396}, south-east of the village."] = "Nach Süden zum {area:396}, südöstlich des Dorfes.",

	-- Step 46: Venture Co. Workers
	-- plural, as words: Venture Co. Workers = {npc:2978} Venture Co. Worker
	["Venture Co. Workers"] = "Venture Co.-Arbeiter",
	-- {quest:764} The Venture Co. · {npc:3051} Supervisor Fizsprocket
	-- plural, as words: Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["The goblins work the hills north-east of the well, around the mine's mouth: the Workers and Supervisors outside are all {quest:764} needs. Prairie Wolf Alphas roam among the wolves on the plains on the way.\nCareful: stay out of the mine itself, where the goblins stand close together and {npc:3051} is level 12."] = "Die Goblins arbeiten in den Hügeln nordöstlich des Brunnens, um den Eingang der Mine: Die Workers und Supervisors draußen sind alles, was {quest:764} braucht. Präriewolfalphas streifen unter den Wölfen in der Ebene auf dem Weg umher.\nVorsicht: Bleib aus der Mine selbst heraus, wo die Goblins dicht beieinander stehen und {npc:3051} Stufe 12 ist.",

	-- Step 47: Galak centaurs
	["Galak centaurs"] = "Zentauren der Galak",
	-- {npc:275767} Herak the Pillager
	["South-east to the Galak camp on the plains east of the well; Herak leads them.\nCareful: {npc:275767} is level 11: clear the centaurs around him first and fight him alone."] = "Südöstlich zum Galak-Lager auf den Ebenen östlich des Brunnens; Herak führt sie.\nVorsicht: {npc:275767} ist Stufe 11: räume zuerst die Zentauren um ihn herum auf und kämpfe allein gegen ihn.",

	-- Step 48: Morin Cloudstalker
	-- {area:396} Winterhoof Water Well
	["Back west to the {area:396}."] = "Wieder nach Westen zum {area:396}.",

	-- Step 49: Bloodhoof Village
	-- {npc:2993} Baine Bloodhoof · {npc:3057} Cairne Bloodhoof · {zone:1456} Thunder Bluff
	["{npc:2993}, for {npc:3057} in {zone:1456}"] = "{npc:2993}, für {npc:3057} in {zone:1456}",

	-- Step 50: Wildmane Water Well
	-- {zone:1456} Thunder Bluff · {area:398} Wildmane Water Well · {zone:1412} Mulgore
	["Cross north-west past {zone:1456} to the {area:398} in the far north of {zone:1412}."] = "Zieh nach Nordwesten an {zone:1456} vorbei zum {area:398} im äußersten Norden von {zone:1412}.",

	-- Step 51: Seer Wiserunner
	-- {npc:2984} Seer Wiserunner · {area:404} Bael'dun Digsite
	["{npc:2984} stands at the edge of the {area:404}, south of the well."] = "{npc:2984} steht am Rand der {area:404}, südlich des Brunnens.",

	-- Step 52: Dangers of the Windfury
	-- {area:819} Windfury Ridge
	["The Windfury harpies hold {area:819}, north and west of the well."] = "Die Harpyien der Windfurien halten {area:819}, nördlich und westlich des Brunnens.",

	-- Step 53: Bloodhoof Village
	-- {npc:2948} Mull Thunderhorn · {zone:1456} Thunder Bluff
	["{npc:2948}, for Hamuul in {zone:1456}"] = "{npc:2948}, für Hamuul in {zone:1456}",

	-- Step 54: Yaw Sharpmane
	-- {npc:3065} Yaw Sharpmane · {area:222} Bloodhoof Village · {item:15908} Taming Rod · {npc:2956} Adult Plainstrider · {npc:2959} Prairie Stalker · {npc:2970} Swoop
	["{npc:3065} stands at the north end of {area:222}. Tame with the {item:15908}: an {npc:2956} on the plains, a {npc:2959} north of the village, a {npc:2970} to the north-west."] = "{npc:3065} steht am Nordende von {area:222}. Zähme mit der {item:15908}: einen {npc:2956} auf den Ebenen, einen {npc:2959} nördlich des Dorfes, einen {npc:2970} im Nordwesten.",
	-- {item:15908} Taming Rod
	["Tame it with the {item:15908}"] = "Zähm ihn mit {item:15908}",

	-- Step 55: Red Rocks
	-- {area:225} Red Rocks · {zone:1456} Thunder Bluff · {npc:3233} Lorekeeper Raintotem · {npc:2994} Ancestral Spirit
	-- plural, as words: Bristleback Interlopers = {npc:3232} Bristleback Interloper
	["Head north to {area:225}, east of {zone:1456}. {npc:3233} stands at the foot of the rocks; the Bristleback Interlopers dig at the burial ground and the {npc:2994} waits on top."] = "Geh nach Norden zu {area:225}, östlich von {zone:1456}. {npc:3233} steht am Fuß der Felsen; die Eindringlinge der Borstennacken graben auf der Grabstätte, und {npc:2994} wartet oben.",
	-- {item:5203} Flatland Prowler Claw · {area:225} Red Rocks
	-- plural, as words: Flatland Prowlers = {npc:3566} Flatland Prowler
	["{item:5203}: Flatland Prowlers roam the plains around {area:225}"] = "{item:5203}: Flachlandstreuner streifen über die Ebenen um {area:225}",

	-- Step 56: Thunder Bluff
	-- {npc:3057} Cairne Bloodhoof
	["{npc:3057}'s tent"] = "Das Zelt von {npc:3057}",

	-- Step 57: Thunder Bluff
	-- {npc:2995} Tal · {npc:3057} Cairne Bloodhoof
	["Ride a lift up to the mesas. {npc:2995} keeps the wind riders on the central rise; {npc:3057} stands in the great tent there."] = "Fahr mit einem Aufzug hinauf zu den Tafelbergen. {npc:2995} hält die Windreiter auf der mittleren Anhöhe; {npc:3057} steht dort im großen Zelt.",
	-- {npc:3057} Cairne Bloodhoof · {npc:3058} Arra'chea · {zone:1456} Thunder Bluff
	["{npc:3057}: {npc:3058} roams the plains east of {zone:1456}"] = "",

	-- Step 58: Traditions of the Bluff
	-- {npc:269068} Eylah Sunhorn · {npc:3014} Nida Winterhoof · {npc:3012} Nata Dawnstrider · {npc:3005} Mahu · {npc:3027} Naal Mistrunner
	["{npc:269068} wants tauren incense, made from four parts that {npc:3014} the herbalist, {npc:3012} the enchanting supplier, {npc:3005} the leatherworking supplier and {npc:3027} the cooking supplier sell."] = "{npc:269068} will Taurenweihrauch, gemacht aus vier Teilen, die {npc:3014}, die Kräuterhändlerin, {npc:3012}, die Händlerin für Verzauberkunstbedarf, {npc:3005}, der Händler für Lederverarbeitungsbedarf, und {npc:3027}, der Händler für Kochbedarf, verkaufen.",
	-- {npc:2987} Eyahn Eagletalon · {npc:269068} Eylah Sunhorn
	["{npc:2987}, beside {npc:269068}"] = "{npc:2987}, neben {npc:269068}",
	-- {item:278079} Bundle of Herbs · {npc:3014} Nida Winterhoof
	["{item:278079}, from {npc:3014}"] = "{item:278079}, von {npc:3014}",
	-- {item:278080} Bundle of Dried Cedar Twigs · {npc:3012} Nata Dawnstrider
	["{item:278080}, from {npc:3012}"] = "{item:278080}, von {npc:3012}",
	-- {item:278081} Sinew Thread · {npc:3005} Mahu
	["{item:278081}, from {npc:3005}"] = "{item:278081}, von {npc:3005}",
	-- {item:278083} Ceremonial Flint and Tinder · {npc:3027} Naal Mistrunner
	["{item:278083}, from {npc:3027}"] = "{item:278083}, von {npc:3027}",
	-- {npc:6746} Innkeeper Pala · {quest:5922} Moonglade
	["{npc:6746}, at the south end of the central rise: the hearth from {quest:5922} brings you back here"] = "{npc:6746}, am Südende der zentralen Anhöhe: Der Ruhestein aus {quest:5922} bringt dich hierher zurück",
	-- {npc:6746} Innkeeper Pala · {quest:5926} Heeding the Call · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:6746}: {quest:5926}, for {npc:3033} on {area:1639}"] = "{npc:6746}: {quest:5926}, für {npc:3033} auf {area:1639}",

	-- Step 65: Hunter Rise
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Use the {item:278078} at the ceremonial mat and burner on the south-facing cliff of {area:1641}."] = "Benutze {item:278078} an der Zeremonienmatte und dem Räuchergefäß an der Südklippe der {area:1641}.",
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Spread the {item:278078} off {area:1641}"] = "Verstreu {item:278078} von der {area:1641}",
	-- {npc:3441} Melor Stonehoof · {quest:860} Sergra Darkthorn
	["{npc:3441}: for {quest:860} at the Crossroads"] = "{npc:3441}: für {quest:860} an der Kreuzung",
	-- {npc:3039} Holt Thunderhorn · {npc:3041} Torm Ragetotem
	["{npc:3039}, beside {npc:3041}"] = "{npc:3039}, neben {npc:3041}",

	-- Step 67: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "Wenn du schon hier bist: Lerne {spell:199} bei {npc:11869} (10 Silber); Zweihandwaffen lassen einen Krieger am schnellsten leveln.",

	-- Step 68: Ansekhwa
	-- {npc:11869} Ansekhwa
	["While you're here: learn Staves from {npc:11869} (10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Wenn du schon hier bist: Lerne Stäbe bei {npc:11869} (10 Silber); die Nahkampfwaffe eines Jägers besteht hauptsächlich aus ihren Werten, und Zweihänder bringen am meisten.",

	-- Step 69: Class trainer
	["Class trainer"] = "Klassenlehrer",

	-- Step 70: Rogue trainer
	["Rogue trainer"] = "Schurkenlehrer",
	-- {npc:3155} Rwag · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:3155} in {zone:1411}; {zone:1412} has no rogue trainer"] = "{npc:3155} in {zone:1411}; {zone:1412} hat keinen Schurkenlehrer",

	-- Step 71: Warlock trainer
	["Warlock trainer"] = "Hexenmeisterlehrer",
	-- {npc:3156} Nartok · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:3156} in {zone:1411}; {zone:1412} has no warlock trainer"] = "{npc:3156} in {zone:1411}; {zone:1412} hat keinen Hexenmeisterlehrer",

	-- Step 73: Arra'chea
	-- {npc:3058} Arra'chea · {zone:1456} Thunder Bluff · {area:225} Red Rocks
	["{npc:3058} (level 11), a black kodo, roams the plains east of {zone:1456} between {area:225} and the cliffs: kill him for his horn before heading back up the lift."] = "",

	-- Step 74: Clarice Foster
	-- {npc:5543} Clarice Foster · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:5543} stands in the {area:2197}, the cave under {area:1640}: go down inside, the arrow cannot tell the floors apart."] = "{npc:5543} steht in {area:2197}, der Höhle unter {area:1640}: Geh drinnen hinunter, der Pfeil kann die Stockwerke nicht unterscheiden.",
	-- {npc:5906} Xanis Flameweaver · {npc:5543} Clarice Foster · {area:1640} Spirit Rise
	["{npc:5906}, a few steps from {npc:5543} on {area:1640}"] = "{npc:5906}, ein paar Schritte von {npc:5543} auf {area:1640}",

	-- Step 75: Eyahn Eagletalon
	-- {npc:3057} Cairne Bloodhoof
	["{npc:3057}, in the great tent nearby"] = "",

	-- Step 76: Elder Rise
	-- {npc:5769} Arch Druid Hamuul Runetotem · {npc:3448} Tonga Runetotem
	["{npc:5769}: for {npc:3448} at the Crossroads"] = "{npc:5769}: für {npc:3448} an der Kreuzung",

	-- Step 77: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:3033} trains druids in the Cenarion Circle's tent on {area:1639}."] = "{npc:3033} bildet Druiden im Zelt des Cenarischen Zirkels auf {area:1639} aus.",

	-- Step 78: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {quest:5930} Great Bear Spirit
	["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5930} sits in the north-western woods. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Wirke {spell:18960}. {npc:11802} ist in {area:2361}; der {quest:5930} sitzt in den nordwestlichen Wäldern. {npc:11802} steht oben in seinem Gebäude: Geh drinnen nach oben, der Pfeil kann die Stockwerke nicht unterscheiden.",

	-- Step 79: Back to Thunder Bluff
	-- {area:1639} Elder Rise
	["Cross to {area:1639}."] = "Geh hinüber nach {area:1639}.",

	-- Step 80: The Moonkin Stone
	-- {object:177525} Moonkin Stone
	["The {object:177525}"] = "Der {object:177525}",
	-- {zone:1412} Mulgore · {item:15710} Cenarion Lunardust
	["The stone stands in the pass out of {zone:1412}, on your way east. Use the {item:15710} there and defeat Lunaclaw."] = "Der Stein steht im Pass aus {zone:1412} hinaus, auf deinem Weg nach Osten. Benutze dort {item:15710} und besiege Mondklaue.",

	-- Step 81: Into Mulgore
	-- {zone:1412} Mulgore
	["Into {zone:1412}"] = "Nach {zone:1412}",
	-- {area:1639} Elder Rise · {zone:1456} Thunder Bluff · {zone:1412} Mulgore · {zone:1413} Barrens
	["From {area:1639}, take {zone:1456}'s north lift down: at its foot the way runs east along the ledge, then south-east across {zone:1412} to the {zone:1413}."] = "Nimm von {area:1639} aus den Nordaufzug von {zone:1456} nach unten: An seinem Fuß führt der Weg nach Osten den Felsvorsprung entlang, dann nach Südosten durch {zone:1412} ins {zone:1413}.",

	-- Step 83: Into Barrens
	-- {zone:1413} Barrens
	["Into {zone:1413}"] = "Hinein nach {zone:1413}",

	-- Step 84: Kirge Sternhorn
	-- {npc:3418} Kirge Sternhorn · {area:378} Camp Taurajo · {zone:1412} Mulgore · {area:458} Gold Road
	["{npc:3418} stands at {area:378}, where the road from {zone:1412} meets the {area:458} north to the Crossroads."] = "{npc:3418} steht bei {area:378}, wo die Straße aus {zone:1412} auf die {area:458} nach Norden zum Wegekreuz trifft.",
	-- {npc:3418} Kirge Sternhorn · {npc:3429} Thork
	["{npc:3418}: for {npc:3429} at the Crossroads"] = "{npc:3418}: für {npc:3429} am Wegekreuz",
	-- {npc:10378} Omusa Thunderhorn · {npc:3418} Kirge Sternhorn
	["{npc:10378}, beside {npc:3418}"] = "{npc:10378}, neben {npc:3418}",

	-- Step 86: The Crossroads
	-- {zone:1412} Mulgore · {npc:3448} Tonga Runetotem · {quest:860} Sergra Darkthorn · {npc:3615} Devrak · {area:380} The Crossroads · {zone:1421} Silverpine Forest · {zone:1413} Barrens
	["Leave {zone:1412} by the south-eastern pass and follow the road to the Crossroads. {npc:3448} stands at the south gate, {quest:860} by the inn, {npc:3615} on the tower platform. {area:380}' own quests come after {zone:1421}, in the {zone:1413} guide."] = "Verlasse {zone:1412} über den südöstlichen Pass und folge der Straße zur Kreuzung. {npc:3448} steht am Südtor, {quest:860} beim Gasthaus, {npc:3615} auf der Turmplattform. Die eigenen Quests von {area:380} kommen nach {zone:1421}, im Guide für {zone:1413}.",
	-- {npc:3429} Thork
	["{npc:3429}, by the wind rider tower"] = "{npc:3429}, beim Windreiterturm",
	-- {npc:3615} Devrak
	["{npc:3615}, the wind rider master"] = "{npc:3615}, der Windreitermeister",

	-- Step 87: Jahan Hawkwing
	-- {npc:3483} Jahan Hawkwing · {npc:3615} Devrak · {zone:1456} Thunder Bluff · {npc:3033} Turak Runetotem
	["{npc:3483} sells armor on the north side of the Crossroads. His bundle goes to {npc:3615}, who sends it with you on the flight to {zone:1456} you take for {npc:3033} anyway."] = "{npc:3483} verkauft Rüstungen auf der Nordseite der Kreuzung. Sein Bündel geht an {npc:3615}, der es dir auf dem Flug nach {zone:1456} mitgibt, den du ohnehin für {npc:3033} nimmst.",

	-- Step 88: Class turn-in in Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Class turn-in in {area:1638}"] = "Klassen-Abgabe in {area:1638}",
	-- {npc:8359} Ahanu
	["{npc:8359}, by the wind riders on the central rise"] = "{npc:8359}, bei den Windreitern auf der zentralen Anhöhe",

	-- Step 93: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {area:379} Far Watch Post
	["{npc:5907} stands alone on the ridge above the Razormane camp, north-east of the Crossroads on the road to {area:379}."] = "{npc:5907} steht allein auf dem Grat über dem Lager der Klingenmähnen, nordöstlich des Wegekreuzes an der Straße nach {area:379}.",

	-- Step 94: Uzzek
	-- {area:379} Far Watch Post · {area:814} Southfury River · {zone:1454} Orgrimmar · {npc:5810} Uzzek · {npc:3337} Kargal Battlescar
	["{area:379} sits above the {area:814} bridge on the road to {zone:1454}: {npc:5810} stands beside {npc:3337}."] = "{area:379} liegt über der Brücke von {area:814} an der Straße nach {zone:1454}: {npc:5810} steht neben {npc:3337}.",

	-- Step 95: Telf Joolam
	-- {area:379} Far Watch Post · {zone:1411} Durotar · {npc:5900} Telf Joolam
	["Over the bridge below {area:379} and south along the {zone:1411} bank of the river to where a narrow trail climbs the mountain: {npc:5900} keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail."] = "Über die Brücke unter {area:379} und nach Süden am Flussufer auf der Seite von {zone:1411} entlang, bis ein schmaler Pfad den Berg hinaufführt: {npc:5900} hütet den Schrein oben. Achte auf dem Weg nach oben auf die Kanten und komm denselben Pfad wieder herunter.",

	-- Step 96: Thunder lizards on the way north
	["Thunder lizards on the way north"] = "Donnerechsen auf dem Weg nach Norden",
	-- {area:369} Thunder Ridge · {zone:1454} Orgrimmar · {item:6486} Singed Scale · {npc:5810} Uzzek · {area:379} Far Watch Post
	-- plural, as words: Thunder Lizards = {npc:3130} Thunder Lizard · Lightning Hides = {npc:3131} Lightning Hide
	["Thunder Lizards and Lightning Hides graze on {area:369}, beside the road north to {zone:1454}; any of them can drop a {item:6486}. {npc:5810} takes them when the next guide passes {area:379}.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "Donnerechsen und Blitzechsen grasen auf {area:369}, neben der Straße nach Norden nach {zone:1454}; jede von ihnen kann {item:6486} fallen lassen. {npc:5810} nimmt sie entgegen, wenn der nächste Guide an {area:379} vorbeikommt.\nVorsicht: Halikor, ein Elite der Stufe 12, streift zwischen den Echsen über {area:369}: Achte auf ihn, bevor du pullst.",

	-- Step 97: Rezlak
	-- {npc:3293} Rezlak · {zone:1454} Orgrimmar · {area:370} Drygulch Ravine
	["{npc:3293} camps beside the road north to {zone:1454}, below {area:370}. The stolen sacks lie along the road just east of him."] = "{npc:3293} lagert neben der Straße nach Norden zu {zone:1454}, unterhalb von {area:370}. Die gestohlenen Säcke liegen entlang der Straße gleich östlich von ihm.",

	-- Step 98: Drygulch Ravine
	-- {area:370} Drygulch Ravine · {npc:3293} Rezlak · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm · {area:371} Dustwind Cave · {item:6652} Reagent Pouch · {item:5026} Fire Tar
	-- plural, as words: Burning Blade Cultists = {npc:3199} Burning Blade Cultist
	["Savages and Storm Witches nest in {area:370}, east of {npc:3293}. A Storm Witch drops the {item:277661}, which starts {quest:97281}.\nShamans: the Burning Blade Cultists by {area:371}, at the ravine's south end, drop the {item:6652}. The {item:5026} comes from the Razormane on the next guide's first visit to their camp."] = "Wildlinge und Storm Witches nisten in {area:370}, östlich von {npc:3293}. Eine Storm Witch lässt das {item:277661} fallen, das {quest:97281} startet.\nSchamanen: die Kultisten der Burning Blade bei {area:371}, am südlichen Ende der Schlucht, lassen das {item:6652} fallen. Das {item:5026} stammt von den Razormane beim ersten Besuch des nächsten Guides in ihrem Lager.",

	-- Step 99: Rezlak
	-- {npc:3293} Rezlak
	["Back to {npc:3293} by the road."] = "Zurück zu {npc:3293} am Weg.",

	-- Step 100: To Orgrimmar
	-- {zone:1454} Orgrimmar
	["To {zone:1454}"] = "Nach {zone:1454}",
	-- {npc:3293} Rezlak · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades · {zone:1421} Silverpine Forest
	["From {npc:3293}'s camp, go on to {zone:1454}'s main gate, a few hundred yards away. The next guide starts in {zone:1454} and takes the zeppelin to {zone:1420} and {zone:1421}."] = "Vom Lager von {npc:3293} aus geh weiter zum Haupttor von {zone:1454}, ein paar hundert Meter entfernt. Der nächste Guide beginnt in {zone:1454} und nimmt den Zeppelin nach {zone:1420} und {zone:1421}.",
	-- {zone:1454} Orgrimmar · {object:172982} Valley of Strength
	["{zone:1454}'s {object:172982}"] = "{object:172982} von {zone:1454}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["/sit by Kaga's campfire until you get Boosted Rest"] = "/sit an Kagas Lagerfeuer, bis du Verbesserter Ruhebonus bekommst",
	-- ["Back south to the {area:396}."] = "Zurück nach Süden zum {area:396}.",
	-- ["Back south-east to the {area:396}."] = "Zurück nach Südosten zum {area:396}.",
	-- ["Back to Bloodhoof"] = "Zurück nach Bloodhoof",
	-- ["Back to {npc:5888} in the camp. The {npc:5891} waits on the mesa east of the camp: drink the {item:6635} there to see it, then take the {item:6656} back to the Seer."] = "Zurück zu {npc:5888} im Lager. {npc:5891} wartet auf dem Tafelberg östlich des Lagers: Trink dort {item:6635}, um sie zu sehen, und bring dann {item:6656} zurück zum Seher.",
	-- ["Battleboars graze north of the shrine; the Bristleback quilboar hold the ravine to the north-east. {npc:8554} stands at its eastern end, and the {item:4851} lies on the ground in the camp."] = "Kampfeber grasen nördlich des Schreins; die Stacheleber der Borstennacken halten die Schlucht im Nordosten. {npc:8554} steht an ihrem östlichen Ende, und {item:4851} liegt im Lager auf dem Boden.",
	-- ["Burning Blade Cultists hold {area:1898}, east of the road north to {zone:1454}; they drop the {item:6652}. The {item:5026} comes from the Razormane on the next guide's first visit to their camp."] = "Kultisten der Burning Blade halten {area:1898}, östlich der Straße nach Norden nach {zone:1454}; sie lassen {item:6652} fallen. {item:5026} bekommst du von den Klingenmähnen beim ersten Besuch ihres Lagers im nächsten Guide.",
	-- ["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5930} sits in the north-western woods."] = "Wirke {spell:18960}. {npc:11802} ist in {area:2361}; {quest:5930} sitzt im Wald im Nordwesten.",
	-- ["Class turn-ins in {area:1638}"] = "Klassenabgaben in {area:1638}",
	-- ["Finish the wolf heart, cougar femur, plainstrider scale and swoop gizzard on the plains around the village."] = "Sammle das restliche Wolfsherz, den Pumaknochen, die Ebenenschreiterschuppe und den Sturzfliegermagen auf den Ebenen ums Dorf.",
	-- ["Flatland Prowlers roam the plains around {area:225}"] = "Flachlandstreuner streifen über die Ebenen um {area:225}",
	-- ["Follow the path south out of camp to the Seer's tent at the foot of the hills."] = "Folge dem Pfad nach Süden aus dem Lager zum Zelt des Sehers am Fuß der Hügel.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get Boosted Rest. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof or on the {zone:1456} stop."] = "Folge der Straße nach Norden aus {area:220} hinaus. {npc:265810} wartet an der Straße kurz südlich von {area:222}; /sit an ihrem Lagerfeuer, bis du Verbesserter Ruhebonus bekommst. Hast du einen Beruf gelernt, bietet Kaga auch Camping 101 an, das ihr Lehrer annimmt: in Bluthuf oder an der Haltestelle in {zone:1456}.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}."] = "Folge der Straße nach Norden aus {area:220}. {npc:265810} wartet auf der Straße gleich südlich von {area:222}; /sit an ihrem Lagerfeuer, bis du {spell:1229451} bekommst.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof or on the {zone:1456} stop."] = "Folge der Straße nach Norden aus {area:220}. {npc:265810} wartet auf der Straße gleich südlich von {area:222}; /sit an ihrem Lagerfeuer, bis du {spell:1229451} bekommst. Wenn du einen Beruf erlernt hast, bietet Kaga auch ihr Camping 101 an, das dessen Lehrer entgegennimmt: in Bloodhoof oder beim Halt in {zone:1456}.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the {zone:1456} stop, or in the western {zone:1413} for engineering."] = "Folge der Straße nach Norden aus {area:220} hinaus. {npc:265810} wartet an der Straße direkt südlich von {area:222}; /sit an ihrem Lagerfeuer, bis du {spell:1229451} bekommst. Mit einem erlernten Beruf bietet Kaga auch dessen Camping 101 an, das sein Lehrer annimmt: im Dorf der Bluthufe, beim Stopp in {zone:1456} oder im Westen von {zone:1413} für Ingenieurskunst.",
	-- ["From the Crossroads follow the road north-east to {area:379}, cross the {area:814} into {zone:1411} and keep north to {zone:1454}'s main gate. The next guide starts in {zone:1454} and takes the zeppelin to {zone:1420} and {zone:1421}."] = "Folge von der Kreuzung der Straße nach Nordosten bis {area:379}, überquere den {area:814} nach {zone:1411} und halte dich weiter nördlich bis zum Haupttor von {zone:1454}. Der nächste Guide beginnt in {zone:1454} und nimmt das Zeppelin nach {zone:1420} und {zone:1421}.",
	-- ["Galak centaurs and Prairie Wolf Alphas"] = "Zentauren der Galak und Präriewolfalphas",
	-- ["Head down to {area:222} and tame with the {item:15908}: an {npc:2956} on the plains, a {npc:2959} north of the village, a Swoop to the north-west."] = "Geh hinunter nach {area:222} und zähme mit {item:15908}: einen {npc:2956} auf den Ebenen, einen {npc:2959} nördlich des Dorfes, einen Sturzflieger im Nordwesten.",
	-- ["Hearth to {area:222} and head north to {area:1639}."] = "Kehr per Ruhestein nach {area:222} zurück und geh nach Norden zum {area:1639}.",
	-- ["Hearth to {area:222} and ride north to {area:1639}."] = "Ruhestein nach {area:222} und reite nach Norden zur {area:1639}.",
	-- ["Leave {zone:1412} by the south-eastern pass and follow the road to the {area:380}. {quest:860} stands by the inn, {npc:3448} at the south gate. {zone:1413} guide starts here."] = "Verlass {zone:1412} durch den südöstlichen Pass und folge der Straße nach {area:380}. {quest:860} steht beim Gasthaus, {npc:3448} am Südtor. Hier beginnt der Guide für das {zone:1413}.",
	-- ["Level 11"] = "Stufe 11",
	-- ["Plainstriders roam the grass all around the camp."] = "Ebenenschreiter streifen überall ums Lager durchs Gras.",
	-- ["Prairie Wolf Alphas"] = "Präriewolfalphas",
	-- ["Prairie Wolf Alphas roam among the wolves on the plains around {npc:275789} and the Galak camp to the east."] = "Präriewolfalphas streifen zwischen den Wölfen auf den Ebenen um {npc:275789} und das Lager der Galak im Osten umher.",
	-- ["Prairie Wolves and Adult Plainstriders roam the plains around the village."] = "Präriewölfe und Erwachsene Ebenenschreiter streifen über die Ebenen ums Dorf.",
	-- ["Ride down to {area:222} and tame with the {item:15908}: an {npc:2956} on the plains, a {npc:2959} north of the village, a Swoop to the north-west."] = "Reite hinunter nach {area:222} und zähm mit {item:15908}: einen {npc:2956} auf den Ebenen, einen {npc:2959} nördlich des Dorfs und einen Sturzflieger im Nordwesten.",
	-- ["South-east to the {area:396}."] = "Nach Südosten zum {area:396}.",
	-- ["Speak with {npc:3067}"] = "Sprich mit {npc:3067}",
	-- ["Swoops glide over the plains all around Bloodhoof."] = "Sturzflieger gleiten überall um Bloodhoof über die Ebenen.",
	-- ["Tame Beast"] = "Wildtier zähmen",
	-- ["Tame {npc:2956}"] = "{npc:2956} zähmen",
	-- ["Tame {npc:2959}"] = "{npc:2959} zähmen",
	-- ["Tame {npc:2970}"] = "{npc:2970} zähmen",
	-- ["The Galak centaurs camp on the plains east of the well; Herak leads them."] = "Die Galak-Zentauren lagern auf den Ebenen östlich des Brunnens; Herak führt sie an.",
	-- ["The Galak centaurs camp on the plains east of the well; {npc:275767} leads them."] = "Die Zentauren der Galak lagern auf den Ebenen östlich des Brunnens; {npc:275767} führt sie an.",
	-- ["The Galak centaurs camp on the plains north of the {area:821}; Herak leads them. Prairie Wolf Alphas roam among the wolves."] = "Die Zentauren der Galak lagern auf den Ebenen nördlich der {area:821}; Herak führt sie an. Präriewolfalphas streifen zwischen den Wölfen umher.",
	-- ["The Palemane gnolls hold {area:818}, south of the digsite and west of Bloodhoof. {npc:272203} is held in their camp: lead him out."] = "Die Gnolle der Bleichmähnen halten den {area:818}, südlich der Grabungsstätte und westlich von Bloodhoof. {npc:272203} wird in ihrem Lager festgehalten: Führ ihn hinaus.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks."] = "Die Zwerge von {area:404} tragen die Spitzhacken der Prospektoren.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks. Smash them at the dwarves' forge in the digsite."] = "Die Zwerge der {area:404} tragen die Ausgrabungsleiterhacken. Zerschlag sie an der Schmiede der Zwerge in der Ausgrabungsstätte.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks. Smash them at the forge in {area:222}."] = "Die Zwerge der {area:404} tragen die Ausgrabungsleiterhacken. Zerschlag sie an der Schmiede in {area:222}.",
	-- ["The goblins work the mine in the hills north-east of the well. {quest:765} stands in the back of the mine; his {item:281031} start {quest:98424}, and the other pages lie inside the mine."] = "Die Goblins arbeiten in der Mine in den Hügeln nordöstlich des Brunnens. {quest:765} steht hinten in der Mine; seine {item:281031} starten {quest:98424}, und die anderen Seiten liegen in der Mine.",
	-- ["The goblins work the mine in the hills north-east of the well. {quest:765} stands in the back of the mine; his {item:281031} start {quest:98424}, and the other pages lie inside the mine.\nCareful: the goblins stand close together in the tunnels and {quest:765} is level 12: clear the way one pull at a time."] = "Die Goblins arbeiten in der Mine in den Hügeln nordöstlich des Brunnens. {quest:765} steht hinten in der Mine; seine {item:281031} starten {quest:98424}, und die anderen Seiten liegen in der Mine.\nVorsicht: Die Goblins stehen in den Tunneln dicht beieinander und {quest:765} ist Stufe 12: Räum den Weg Pull für Pull frei.",
	-- ["The well lies north of the village. Well Stones sit around the well, {item:4809} lies under the trees nearby. Kill wolves, cougars, plainstriders and swoops on the way for {quest:766} and {quest:761}."] = "Der Brunnen liegt nördlich des Dorfs. Quellsteine liegen um den Brunnen, {item:4809} unter den Bäumen in der Nähe. Töte unterwegs Wölfe, Pumas, Ebenenschreiter und Sturzflieger für {quest:766} und {quest:761}.",
	-- ["The well lies north of the village. Well Stones sit around the well, {object:2912} lies under the trees nearby. Kill wolves, cougars, plainstriders and swoops on the way for {quest:766} and {quest:761}."] = "Der Brunnen liegt nördlich des Dorfs. Quellsteine liegen um den Brunnen, {object:2912} unter den Bäumen in der Nähe. Töte unterwegs Wölfe, Pumas, Ebenenschreiter und Sturzflieger für {quest:766} und {quest:761}.",
	-- ["The well lies south-east of the village."] = "Der Brunnen liegt südöstlich des Dorfs.",
	-- ["The wrecked caravan lies north-west of the centaurs, east of the road to {zone:1456}."] = "Die zerstörte Karawane liegt nordwestlich der Zentauren, östlich der Straße nach {zone:1456}.",
	-- ["The {area:380}"] = "{area:380}",
	-- ["Top up here to level 11 before the mine: {quest:765} is 12. The Venture Co. Workers (8-9) in the hills outside it count for {quest:764} too."] = "Hol hier vor der Mine Stufe 11 auf: {quest:765} ist 12. Die Tagelöhner der Venture Co. (8-9) in den Hügeln davor zählen auch für {quest:764}.",
	-- ["With {skill:129} learned, Kaga also offers its Camping 101: {npc:5939} in Bloodhoof takes it."] = "Wenn du {skill:129} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:5939} in Bloodhoof nimmt es entgegen.",
	-- ["With {skill:164} learned, Kaga also offers its Camping 101: {npc:10278} in {zone:1456} takes it."] = "Wenn du {skill:164} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:10278} in {zone:1456} nimmt es entgegen.",
	-- ["With {skill:165} learned, Kaga also offers its Camping 101: {npc:3069} in Bloodhoof takes it."] = "Wenn du {skill:165} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:3069} in Bloodhoof nimmt es entgegen.",
	-- ["With {skill:171} learned, Kaga also offers its Camping 101: {npc:11047} in {zone:1456} takes it."] = "Wenn du {skill:171} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:11047} in {zone:1456} nimmt es entgegen.",
	-- ["With {skill:182} learned, Kaga also offers its Camping 101: {npc:3013} in {zone:1456} takes it."] = "Wenn du {skill:182} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:3013} in {zone:1456} nimmt es entgegen.",
	-- ["With {skill:186} learned, Kaga also offers its Camping 101: {npc:3001} in {zone:1456} takes it."] = "Wenn du {skill:186} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:3001} in {zone:1456} nimmt es entgegen.",
	-- ["With {skill:197} learned, Kaga also offers its Camping 101: {npc:11051} in {zone:1456} takes it."] = "Wenn du {skill:197} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:11051} in {zone:1456} nimmt es entgegen.",
	-- ["With {skill:333} learned, Kaga also offers its Camping 101: {npc:11071} in {zone:1456} takes it."] = "Wenn du {skill:333} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:11071} in {zone:1456} nimmt es entgegen.",
	-- ["With {skill:356} learned, Kaga also offers its Camping 101: {npc:5938} in Bloodhoof takes it."] = "Wenn du {skill:356} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:5938} in Bloodhoof nimmt es entgegen.",
	-- ["With {skill:393} learned, Kaga also offers its Camping 101: {npc:6290} in Bloodhoof takes it."] = "Wenn du {skill:393} erlernt hast, bietet Kaga auch ihr Camping 101 an: {npc:6290} in Bloodhoof nimmt es entgegen.",
	-- ["grind on {npc:2978}"] = "Grinde an {npc:2978}",
	-- ["{area:1898} cultists"] = "Kultisten in {area:1898}",
	-- ["{area:474}: kill these as you meet them"] = "{area:474}: Töte sie, wenn sie dir begegnen",
	-- ["{npc:269068} wants tauren incense: buy its four parts from {npc:3014} the herbalist, {npc:3012} the enchanting supplier, {npc:3005} the leatherworking supplier and {npc:3027} the cooking supplier, then combine them into {item:278078}."] = "{npc:269068} will Taurenweihrauch: Kauf seine vier Teile bei {npc:3014}, der Kräuterhändlerin, {npc:3012}, der Händlerin für Verzauberkunstbedarf, {npc:3005}, dem Händler für Lederverarbeitungsbedarf, und {npc:3027}, dem Händler für Kochbedarf, und kombiniere sie dann zu {item:278078}.",
	-- ["{npc:275789} stands on the {area:821} a little east of the well."] = "{npc:275789} steht auf den {area:821} ein Stück östlich des Brunnens.",
	-- ["{npc:277182} stands at the north edge of the village. Kyle wants {item:287505} from plainstriders."] = "{npc:277182} steht am Nordrand des Dorfs. Kyle will {item:287505} von Ebenenschreitern.",
	-- ["{npc:2988} camps by the {area:396} south-east of Bloodhoof."] = "{npc:2988} lagert beim {area:396} südöstlich von Bloodhoof.",
	-- ["{npc:2991} sits by the tent on the camp's eastern edge; the {item:4755} stands next to her."] = "{npc:2991} sitzt beim Zelt am Ostrand des Lagers; {item:4755} steht neben ihr.",
	-- ["{npc:3059}, the warrior trainer"] = "{npc:3059}, der Kriegerlehrer",
	-- ["{npc:3209}, next to {npc:2980}"] = "{npc:3209}, neben {npc:2980}",
	-- ["{npc:3441}: for {quest:860} at the {area:380}"] = "{npc:3441}: für {quest:860} in {area:380}",
	-- ["{npc:5769}: for {npc:3448} at the {area:380}"] = "{npc:5769}: für {npc:3448} in {area:380}",
	-- ["{npc:5888} stands in {area:221}. {quest:1516} needs level 4, which you reach with the turn-ins here."] = "{npc:5888} steht im {area:221}. {quest:1516} erfordert Stufe 4, die du mit den Abgaben hier erreichst.",
	-- ["{npc:6746} on the central rise sends you to {npc:3033} on {area:1639}."] = "{npc:6746} auf der mittleren Anhöhe schickt dich zu {npc:3033} auf der {area:1639}.",
	-- ["{npc:6775} stands at the west end of the camp, at the north-west corner of the hills where the Mountain Cougars prowl: take his quest, hunt the cougars from there south and east, then come back up to {npc:2980}."] = "{npc:6775} steht am Westende des Lagers, an der Nordwestecke der Hügel, wo die Bergpumas umherstreifen: Nimm seine Quest an, jag die Pumas von dort nach Süden und Osten und komm dann zurück hinauf zu {npc:2980}.",
	-- ["{quest:96130} and {quest:756}"] = "{quest:96130} und {quest:756}",
	-- ["{quest:96130}, a lone wolf, prowls the plains west of the village. Prairie Stalkers and Flatland Cougars roam the plains north and west of it."] = "{quest:96130}, ein einsamer Wolf, streift über die Ebenen westlich des Dorfs. Präriepirscher und Flachlandpumas streifen über die Ebenen nördlich und westlich davon.",
}
