-- Turkish (trTR): the guide forever/exploration/eastern-kingdoms-30-45 (forever/exploration/eastern-kingdoms-30-45.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1415} Eastern Kingdoms
	["Exploration: {zone:1415} 30-45"] = "Keşif: {zone:1415} 30-45",

	-- Step 1: Alterac Mountains (1/2)
	-- {zone:1416} Alterac Mountains · {zone:1424} Hillsbrad Foothills · {zone:1434} Stranglethorn Vale
	["Starts in the {zone:1416}, north of {zone:1424}, and ends in {zone:1434}. 15 areas to discover here, levels 27-39."] = "{zone:1424} bölgesinin kuzeyindeki {zone:1416} bölgesinde başlar ve {zone:1434} bölgesinde biter. Burada keşfedilecek 15 alan var, 27-39. seviyeler.",
	["Exploring the entire world map on one character is a Forever Legacy Challenge (1 account-wide Legacy Point)."] = "Tek bir karakterle tüm dünya haritasını keşfetmek bir Forever Legacy Challenge'dır (hesap genelinde 1 Legacy Point).",
	-- {area:271} Southshore · {zone:1424} Hillsbrad Foothills · {zone:1416} Alterac Mountains
	["Fly to {area:271} in {zone:1424} and walk north into the {zone:1416}."] = "{zone:1424} bölgesindeki {area:271}'a uç ve kuzeye, {zone:1416} bölgesine yürü.",
	-- {area:272} Tarren Mill · {zone:1424} Hillsbrad Foothills · {zone:1416} Alterac Mountains
	["Fly to {area:272} in {zone:1424} and walk north into the {zone:1416}."] = "{zone:1424} bölgesindeki {area:272}'e uç ve kuzeye, {zone:1416} bölgesine yürü.",
	["any one of these names counts"] = "bu adlardan herhangi biri sayılır",

	-- Step 3: Arathi Highlands (1/2)
	["16 areas to discover here, levels 30-40."] = "Burada keşfedilecek 16 alan var, 30-40. seviyeler.",
	-- {zone:1417} Arathi Highlands · {zone:1416} Alterac Mountains · {zone:1424} Hillsbrad Foothills
	["The {zone:1417} lie east of the {zone:1416} and {zone:1424}."] = "{zone:1417}, {zone:1416} ve {zone:1424} bölgelerinin doğusundadır.",
	-- {area:320} Refuge Pointe · {area:321} Hammerfall
	["{area:320} in the middle is the Alliance town; {area:321} in the east is Horde."] = "Ortadaki {area:320} Alliance kasabasıdır; doğudaki {area:321} ise Horde'un.",
	-- {area:321} Hammerfall · {area:320} Refuge Pointe
	["{area:321} in the east is the Horde town; {area:320} in the middle is Alliance."] = "Doğudaki {area:321} Horde kasabasıdır; ortadaki {area:320} ise Alliance'ın.",
	-- {area:320} Refuge Pointe · {npc:2835} Cedrik Prose
	["Flight path here: {area:320} ({npc:2835})."] = "Buradaki uçuş noktası: {area:320} ({npc:2835}).",
	-- {area:321} Hammerfall
	["Flight path here: {area:321} (Urda)."] = "Buradaki uçuş noktası: {area:321} (Urda).",
	["Alliance town: Horde characters only need to touch its edge (guards)"] = "Alliance kasabası: Horde karakterlerinin yalnızca sınırına değmesi yeterli (muhafızlar var)",

	-- Step 4: Arathi Highlands (2/2)
	["Horde town: Alliance characters only need to touch its edge (guards)"] = "Horde kasabası: Alliance karakterlerinin yalnızca sınırına değmesi yeterli (muhafızlar var)",
	["elite Syndicate and ogres inside the walls: the discovery triggers at the gate"] = "surların içinde elit Syndicate üyeleri ve ogre'lar var: keşif kapıda tetiklenir",

	-- Step 5: Badlands (1/2)
	["14 areas to discover here, levels 36-45."] = "Burada keşfedilecek 14 alan var, 36-45. seviyeler.",
	-- {area:880} Thandol Span · {zone:1437} Wetlands · {object:1668} Dun Algaz · {zone:1432} Loch Modan · {zone:1418} Badlands
	["Cross the {area:880} south into the {zone:1437}, go through the {object:1668} pass into {zone:1432} and take the road south out of {zone:1432} into the {zone:1418}."] = "{area:880} köprüsünü geçip güneye, {zone:1437} bölgesine in, {object:1668} geçidinden {zone:1432} bölgesine geç ve {zone:1432} bölgesinden güneye çıkan yolla {zone:1418} bölgesine git.",
	-- {area:144} Thelsamar · {zone:1432} Loch Modan
	["Faster: fly to {area:144} in {zone:1432}."] = "Daha hızlısı: {zone:1432} bölgesindeki {area:144}'a uç.",
	-- {area:340} Kargath
	["{area:340} in the west is the Horde town."] = "Batıdaki {area:340} Horde kasabasıdır.",
	-- {area:340} Kargath
	["Flight path here: {area:340} (Gorrik)."] = "Buradaki uçuş noktası: {area:340} (Gorrik).",

	-- Step 7: Riverglades (1/2)
	-- {area:16724} Farholde Keep · {area:16743} Rog'mar
	["14 areas to discover here, levels 36-44. Flight paths: {area:16724} in the south-east (Alliance), {area:16743} in the middle (Horde)."] = "Burada keşfedilecek 14 alan var, 36-44. seviyeler. Uçuş noktaları: güneydoğuda {area:16724} (Alliance), ortada {area:16743} (Horde).",
	-- {zone:1418} Badlands · {area:345} Agmond's End · {zone:2548} Riverglades · {area:16685} Twilight's Shroud · {area:2417} Blackrock Pass · {area:977} Steamwheedle Port · {zone:1446} Tanaris · {area:16727} Powderfuse Port · {area:17780} Krol'dok Stronghold
	["From the south of the {zone:1418}, past {area:345}, a way leads down into the {zone:2548} by {area:16685}. (The {zone:2548} also open off northern Redridge through {area:2417}, and a ship runs from {area:977} in {zone:1446} to {area:16727}, the neutral goblin port on its coast.) {area:17780} is an ogre clan's outdoor dungeon."] = "{zone:1418} bölgesinin güneyinden, {area:345}'in ötesinden bir yol {area:16685} yakınında aşağı, {zone:2548} bölgesine iner. ({zone:2548} bölgesine kuzey Redridge'den {area:2417} geçidiyle de girilir; ayrıca {zone:1446} bölgesindeki {area:977} limanından, bölgenin kıyısındaki tarafsız goblin limanı {area:16727}'a bir gemi işler.) {area:17780}, bir ogre klanının açık hava zindanıdır.",
	-- {area:16724} Farholde Keep · {npc:257087} Gretchen Mayberry
	["Flight path here: {area:16724} ({npc:257087})."] = "Buradaki uçuş noktası: {area:16724} ({npc:257087}).",
	-- {area:16743} Rog'mar
	["Flight path here: {area:16743} (Grakna)."] = "Buradaki uçuş noktası: {area:16743} (Grakna).",

	-- Step 9: Swamp of Sorrows (1/2)
	["11 areas to discover here, levels 36-43."] = "Burada keşfedilecek 11 alan var, 36-43. seviyeler.",
	-- {zone:1435} Swamp of Sorrows · {zone:2548} Riverglades · {area:16725} Wheeler's Grange · {area:16737} Bristle Hills
	["The {zone:1435} lies south of the {zone:2548}: swim south from {area:16725}, or walk through Redridge Pass, south of the {area:16737}."] = "{zone:1435}, {zone:2548} bölgesinin güneyindedir: {area:16725} çiftliğinden güneye yüz ya da {area:16737} tepelerinin güneyindeki Redridge Pass'ten yürü.",
	-- {area:75} Stonard
	["{area:75} is the Horde town."] = "{area:75} Horde kasabasıdır.",
	-- {area:75} Stonard
	["Flight path here: {area:75} (Breyk)."] = "Buradaki uçuş noktası: {area:75} (Breyk).",

	-- Step 11: Stranglethorn Vale (1/4)
	-- {area:35} Booty Bay · {area:392} Ratchet
	["27 areas to discover here, levels 30-50. {area:35} at the southern tip is a neutral goblin port with a boat to {area:392}."] = "Burada keşfedilecek 27 alan var, 30-50. seviyeler. Güney uçtaki {area:35}, {area:392}'e gemisi olan tarafsız bir goblin limanıdır.",
	-- {zone:1435} Swamp of Sorrows · {zone:1430} Deadwind Pass · {zone:1431} Duskwood · {zone:1434} Stranglethorn Vale
	["Ride west out of the {zone:1435} through {zone:1430} (level 50+ creatures off the road) into {zone:1431} and take the road south into northern {zone:1434}."] = "Bineğinle {zone:1435} bölgesinden batıya çık, {zone:1430} üzerinden (yol dışında 50+ seviye yaratıklar var) {zone:1431} bölgesine geç ve güneye giden yolla kuzey {zone:1434} bölgesine in.",
	-- {zone:1454} Orgrimmar · {zone:1458} Undercity · {area:117} Grom'gol Base Camp
	["Or take the zeppelin from {zone:1454} or the {zone:1458} to {area:117}."] = "Ya da {zone:1454}'dan veya {zone:1458} şehrinden {area:117}'e giden zepline bin.",
	-- {area:35} Booty Bay
	["Flight path here: {area:35} (Gyll)."] = "Buradaki uçuş noktası: {area:35} (Gyll).",
	-- {area:35} Booty Bay · {object:3202} Grom'gol
	["Flight paths here: {area:35} (Gringer), {object:3202} (Thysta)."] = "Buradaki uçuş noktaları: {area:35} (Gringer), {object:3202} (Thysta).",
	["free-for-all PvP inside the arena ring"] = "arena halkasının içinde herkesin herkese karşı olduğu serbest PvP",

	-- Step 12: Stranglethorn Vale (2/4)
	["level 50 area, well above this guide's range"] = "50. seviye alan, bu rehberin aralığının çok üstünde",

	-- Step 13: Stranglethorn Vale (3/4)
	["elite ogres: discover it from the edge"] = "elit ogre'lar: kenarından keşfet",
}
