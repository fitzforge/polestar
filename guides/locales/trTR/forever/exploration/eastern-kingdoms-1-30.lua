-- Turkish (trTR): the guide forever/exploration/eastern-kingdoms-1-30 (forever/exploration/eastern-kingdoms-1-30.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1415} Eastern Kingdoms
	["Exploration: {zone:1415} 1-30"] = "Keşif: {zone:1415} 1-30",

	-- Step 1: Elwynn Forest (1/2)
	-- {zone:1429} Elwynn Forest · {zone:1426} Dun Morogh
	["Discovering an area gives experience scaled to its level, so this runs alongside leveling. Alliance starts in {zone:1429}; dwarves and gnomes can begin at the {zone:1426} step. 12 areas to discover here, levels 5-10."] = "Bir alanı keşfetmek, o alanın seviyesine göre XP verir, bu yüzden bu rehber seviye atlamayla birlikte yürür. Alliance {zone:1429} bölgesinde başlar; Dwarf'lar ve Gnome'lar {zone:1426} adımından başlayabilir. Burada keşfedilecek 12 alan var, 5-10. seviyeler.",
	["Exploring the entire world map on one character is a Forever Legacy Challenge (1 account-wide Legacy Point)."] = "Tek bir karakterle tüm dünya haritasını keşfetmek bir Forever Legacy Challenge'dır (hesap genelinde 1 Legacy Point).",
	-- {area:9} Northshire Valley · {zone:1429} Elwynn Forest · {area:87} Goldshire
	["{area:9} opens onto {zone:1429}; {area:87} is south down the road."] = "{area:9}, {zone:1429} bölgesine açılır; {area:87} yoldan aşağı, güneydedir.",

	-- Step 2: Elwynn Forest (2/2)
	["any one of these names counts"] = "bu adlardan herhangi biri sayılır",

	-- Step 3: Dun Morogh (1/3)
	["18 areas to discover here, levels 4-12."] = "Burada keşfedilecek 18 alan var, 4-12. seviyeler.",
	-- {area:2257} Deeprun Tram · {zone:1453} Stormwind City · {object:28027} Dwarven District · {zone:1455} Ironforge
	["Take the {area:2257} from {zone:1453}'s {object:28027} to {zone:1455}, then leave the city through its gates."] = "{zone:1453} şehrinin {object:28027} semtinden {area:2257}'a binip {zone:1455}'a git, sonra şehrin kapılarından dışarı çık.",

	-- Step 6: Loch Modan (1/2)
	["11 areas to discover here, levels 10-18."] = "Burada keşfedilecek 11 alan var, 10-18. seviyeler.",
	-- {zone:1426} Dun Morogh · {zone:1432} Loch Modan · {area:924} Valley of Kings
	["Leave {zone:1426} east through the South Gate tunnel; it opens into {zone:1432} by the dwarf king statues of the {area:924}."] = "{zone:1426} bölgesinden doğuya, South Gate tünelinden çık; tünel {zone:1432} bölgesine, {area:924} vadisindeki Dwarf kral heykellerinin yanında açılır.",
	-- {area:144} Thelsamar · {npc:1572} Thorgrum Borrelson
	["Flight path here: {area:144} ({npc:1572})."] = "Buradaki uçuş noktası: {area:144} ({npc:1572}).",

	-- Step 8: Westfall (1/2)
	["14 areas to discover here, levels 9-18."] = "Burada keşfedilecek 14 alan var, 9-18. seviyeler.",
	-- {area:144} Thelsamar · {zone:1453} Stormwind City · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {zone:1429} Elwynn Forest · {area:120} Westbrook Garrison · {zone:1436} Westfall
	["Fly from {area:144} to {zone:1453} if you have its flight path; otherwise ride back to {zone:1455} and take the {area:2257}. Walk west out of {zone:1429} past the {area:120} into {zone:1436}."] = "Uçuş noktası sende varsa {area:144}'dan {zone:1453} şehrine uç; yoksa bineğinle {zone:1455}'a dön ve {area:2257}'a bin. {zone:1429} bölgesinden batıya, {area:120} garnizonunun yanından geçerek {zone:1436}'a yürü.",
	-- {area:108} Sentinel Hill
	["Flight path here: {area:108} (Thor)."] = "Buradaki uçuş noktası: {area:108} (Thor).",

	-- Step 10: Redridge Mountains (1/2)
	["11 areas to discover here, levels 15-24."] = "Burada keşfedilecek 11 alan var, 15-24. seviyeler.",
	-- {zone:1429} Elwynn Forest · {area:88} Eastvale Logging Camp · {area:1002} Three Corners · {zone:1431} Duskwood
	["Go back east through {zone:1429}: the road past the {area:88} enters Redridge at {area:1002}, where the roads from {zone:1429} and {zone:1431} meet."] = "{zone:1429} bölgesinden doğuya geri git: {area:88} kampının yanından geçen yol, {zone:1429} ve {zone:1431} yollarının buluştuğu {area:1002} kavşağında Redridge'e girer.",
	-- {area:69} Lakeshire · {npc:931} Ariena Stormfeather
	["Flight path here: {area:69} ({npc:931})."] = "Buradaki uçuş noktası: {area:69} ({npc:931}).",

	-- Step 12: Duskwood (1/2)
	["13 areas to discover here, levels 10-30."] = "Burada keşfedilecek 13 alan var, 10-30. seviyeler.",
	-- {area:1002} Three Corners · {zone:1431} Duskwood · {area:42} Darkshire
	["From {area:1002} take the road south into {zone:1431}; {area:42} is east along its main road. Most of Duskwood is level 24-30: come with Redridge behind you."] = "{area:1002} kavşağından güneye giden yolla {zone:1431} bölgesine gir; {area:42} ana yol boyunca doğudadır. Duskwood'un çoğu 24-30. seviyedir: Redridge'i bitirmiş olarak gel.",
	-- {area:42} Darkshire · {npc:2409} Felicia Maline
	["Flight path here: {area:42} ({npc:2409})."] = "Buradaki uçuş noktası: {area:42} ({npc:2409}).",

	-- Step 14: Wetlands (1/2)
	["15 areas to discover here, levels 20-30."] = "Burada keşfedilecek 15 alan var, 20-30. seviyeler.",
	-- {area:42} Darkshire · {area:144} Thelsamar · {zone:1432} Loch Modan · {area:836} Dun Algaz · {zone:1437} Wetlands
	["Fly from {area:42} to {area:144} in {zone:1432} and ride north through the {area:836} pass into the {zone:1437}."] = "{area:42}'dan {zone:1432} bölgesindeki {area:144}'a uç ve bineğinle kuzeye, {area:836} geçidinden {zone:1437} bölgesine git.",
	-- {area:150} Menethil Harbor · {npc:1571} Shellei Brondir
	["Flight path here: {area:150} ({npc:1571})."] = "Buradaki uçuş noktası: {area:150} ({npc:1571}).",
	-- {area:1038} Dragonmaw Gates · {area:1037} Grim Batol
	["the discovery triggers at the {area:1038}: do not go into {area:1037} itself"] = "keşif {area:1038} kapılarında tetiklenir: {area:1037} içine girme",

	-- Step 16: Hillsbrad Foothills (1/2)
	["12 areas to discover here, levels 20-31."] = "Burada keşfedilecek 12 alan var, 20-31. seviyeler.",
	-- {area:150} Menethil Harbor · {area:271} Southshore
	["Take the boat from {area:150} to {area:271}."] = "{area:150} limanından {area:271}'a giden gemiye bin.",
	-- {area:271} Southshore · {npc:2432} Darla Harris
	["Flight path here: {area:271} ({npc:2432})."] = "Buradaki uçuş noktası: {area:271} ({npc:2432}).",
	-- {area:272} Tarren Mill
	["Horde guards: touch the edge of {area:272} and move on"] = "Horde muhafızları: {area:272} sınırına değip yoluna devam et",

	-- Step 18: Silverpine Forest (1/2)
	["15 areas to discover here, levels 10-20."] = "Burada keşfedilecek 15 alan var, 10-20. seviyeler.",
	-- {area:287} Hillsbrad · {area:285} Southpoint Tower · {zone:1421} Silverpine Forest · {area:228} Sepulcher
	["Follow the road west from {area:287} past {area:285} into {zone:1421}, Horde country with Horde guards at the {area:228}."] = "{area:287}'den batıya giden yolu {area:285} kulesinin yanından geçerek {zone:1421} bölgesine kadar takip et; burası Horde toprağıdır, {area:228}'da Horde muhafızları vardır.",
	-- {area:228} Sepulcher
	["Horde guards: touch the edge of {area:228} and move on"] = "Horde muhafızları: {area:228} sınırına değip yoluna devam et",

	-- Step 20: Tirisfal Glades (1/3)
	["17 areas to discover here, levels 5-10."] = "Burada keşfedilecek 17 alan var, 5-10. seviyeler.",
	-- {zone:1420} Tirisfal Glades · {area:159} Brill · {area:154} Deathknell · {zone:1458} Undercity
	["Silverpine's road north leads into {zone:1420}. {area:159}, {area:154} and the {zone:1458} ruins are Horde ground."] = "Silverpine'ın kuzey yolu {zone:1420} bölgesine çıkar. {area:159}, {area:154} ve {zone:1458} harabeleri Horde toprağıdır.",
	-- {area:153} Ruins of Lordaeron
	["Horde guards: touch the edge of {area:153} and move on"] = "Horde muhafızları: {area:153} sınırına değip yoluna devam et",

	-- Step 21: Tirisfal Glades (2/3)
	-- {area:159} Brill
	["Horde guards: touch the edge of {area:159} and move on"] = "Horde muhafızları: {area:159} sınırına değip yoluna devam et",

	-- Step 22: Tirisfal Glades (3/3)
	-- {area:154} Deathknell
	["Horde guards: touch the edge of {area:154} and move on"] = "Horde muhafızları: {area:154} sınırına değip yoluna devam et",

	-- Step 23: Tirisfal Glades (1/3)
	-- {zone:1420} Tirisfal Glades · {zone:1454} Orgrimmar
	["Discovering an area gives experience scaled to its level, so this runs alongside leveling. Horde starts in {zone:1420}; orcs, trolls and tauren arrive by zeppelin from {zone:1454}. 17 areas to discover here, levels 5-10."] = "Bir alanı keşfetmek, o alanın seviyesine göre XP verir, bu yüzden bu rehber seviye atlamayla birlikte yürür. Horde {zone:1420} bölgesinde başlar; Orc'lar, Troll'ler ve Tauren'ler {zone:1454}'dan zeplinle gelir. Burada keşfedilecek 17 alan var, 5-10. seviyeler.",
	-- {area:154} Deathknell · {zone:1420} Tirisfal Glades · {area:159} Brill · {zone:1458} Undercity
	["{area:154} opens onto {zone:1420}; {area:159} is east along the road. Orcs, trolls and tauren arrive at the zeppelin tower by the {zone:1458}."] = "{area:154}, {zone:1420} bölgesine açılır; {area:159} yol boyunca doğudadır. Orc'lar, Troll'ler ve Tauren'ler {zone:1458} yakınındaki zeplin kulesine gelir.",

	-- Step 26: Silverpine Forest (1/2)
	-- {zone:1421} Silverpine Forest · {zone:1420} Tirisfal Glades · {area:159} Brill
	["{zone:1421} is south of {zone:1420}: follow the road south from {area:159}."] = "{zone:1421}, {zone:1420} bölgesinin güneyindedir: {area:159}'den güneye giden yolu takip et.",
	-- {area:228} Sepulcher · {npc:2226} Karos Razok
	["Flight path here: {area:228} ({npc:2226})."] = "Buradaki uçuş noktası: {area:228} ({npc:2226}).",

	-- Step 28: Hillsbrad Foothills (1/2)
	-- {zone:1424} Hillsbrad Foothills · {area:285} Southpoint Tower · {area:272} Tarren Mill · {area:271} Southshore
	["At the south end of Silverpine the road turns east into {zone:1424} by {area:285}. {area:272} in the north-east is the Horde town; {area:271} is Alliance."] = "Silverpine'ın güney ucunda yol, {area:285} kulesinin yanında doğuya dönerek {zone:1424} bölgesine girer. Kuzeydoğudaki {area:272} Horde kasabasıdır; {area:271} ise Alliance'ın.",
	-- {area:272} Tarren Mill
	["Flight path here: {area:272} (Zarise)."] = "Buradaki uçuş noktası: {area:272} (Zarise).",
	-- {area:271} Southshore
	["Alliance guards: touch the edge of {area:271} and move on"] = "Alliance muhafızları: {area:271} sınırına değip yoluna devam et",

	-- Step 30: Wetlands (1/2)
	-- {area:287} Hillsbrad · {zone:1417} Arathi Highlands · {area:881} Thandol Span · {zone:1437} Wetlands · {area:150} Menethil Harbor
	["Walk east from {area:287} into the {zone:1417} (level 30+ creatures off the road), south to the {area:881} bridge, and across it into the {zone:1437}. {area:150} is an Alliance town."] = "{area:287}'den doğuya, {zone:1417} bölgesine yürü (yol dışında 30+ seviye yaratıklar var), güneye {area:881} köprüsüne in ve onu geçerek {zone:1437} bölgesine gir. {area:150} bir Alliance kasabasıdır.",
	-- {area:150} Menethil Harbor
	["Alliance guards: touch the edge of {area:150} and move on"] = "Alliance muhafızları: {area:150} sınırına değip yoluna devam et",

	-- Step 32: Loch Modan (1/2)
	-- {area:836} Dun Algaz · {zone:1437} Wetlands · {zone:1432} Loch Modan · {area:925} Algaz Station
	["The {area:836} pass in south-eastern {zone:1437} leads down into {zone:1432} by {area:925}."] = "{zone:1437} bölgesinin güneydoğusundaki {area:836} geçidi, {area:925} yakınında aşağı, {zone:1432} bölgesine iner.",

	-- Step 33: Loch Modan (2/2)
	-- {area:144} Thelsamar
	["Alliance guards: touch the edge of {area:144} and move on"] = "Alliance muhafızları: {area:144} sınırına değip yoluna devam et",

	-- Step 34: Dun Morogh (1/3)
	-- {area:925} Algaz Station · {area:807} North Gate Pass · {zone:1426} Dun Morogh · {area:131} Kharanos · {zone:1455} Ironforge
	["From {area:925} take the {area:807} tunnel west into {zone:1426}. {area:131} and {zone:1455}'s gates are Alliance ground."] = "{area:925}'dan batıya, {area:807} tünelinden {zone:1426} bölgesine geç. {area:131} ve {zone:1455} kapıları Alliance toprağıdır.",

	-- Step 35: Dun Morogh (2/3)
	-- {area:809} Gates of Ironforge
	["Alliance guards: touch the edge of {area:809} and move on; any one of these names counts"] = "Alliance muhafızları: {area:809} sınırına değip yoluna devam et; bu adlardan herhangi biri sayılır",
	-- {area:131} Kharanos
	["Alliance guards: touch the edge of {area:131} and move on"] = "Alliance muhafızları: {area:131} sınırına değip yoluna devam et",

	-- Step 36: Dun Morogh (3/3)
	-- {area:132} Coldridge Valley
	["Alliance guards: touch the edge of {area:132} and move on; any one of these names counts"] = "Alliance muhafızları: {area:132} sınırına değip yoluna devam et; bu adlardan herhangi biri sayılır",

	-- Step 37: Duskwood (1/2)
	-- {zone:1458} Undercity · {zone:1454} Orgrimmar · {area:117} Grom'gol Base Camp · {zone:1434} Stranglethorn Vale · {zone:1431} Duskwood
	["Hearth or fly back to the {zone:1458} (or go to {zone:1454}), take the zeppelin to {area:117} in {zone:1434} and walk north along the road into {zone:1431}. Northern Stranglethorn is level 30+ off the road."] = "Hearthstone ile ya da uçarak {zone:1458} şehrine dön (veya {zone:1454}'a git), {zone:1434} bölgesindeki {area:117}'e giden zepline bin ve yol boyunca kuzeye, {zone:1431} bölgesine yürü. Kuzey Stranglethorn yol dışında 30+ seviyedir.",
	-- {area:42} Darkshire
	["Alliance guards: touch the edge of {area:42} and move on"] = "Alliance muhafızları: {area:42} sınırına değip yoluna devam et",

	-- Step 39: Westfall (1/2)
	-- {zone:1436} Westfall · {zone:1431} Duskwood · {area:108} Sentinel Hill
	["{zone:1436} borders {zone:1431} to the west. {area:108} is an Alliance town."] = "{zone:1436}, {zone:1431} bölgesinin batısında, ona komşudur. {area:108} bir Alliance kasabasıdır.",

	-- Step 40: Westfall (2/2)
	-- {area:108} Sentinel Hill
	["Alliance guards: touch the edge of {area:108} and move on"] = "Alliance muhafızları: {area:108} sınırına değip yoluna devam et",

	-- Step 41: Elwynn Forest (1/2)
	["12 areas to discover here, levels 5-10."] = "Burada keşfedilecek 12 alan var, 5-10. seviyeler.",
	-- {zone:1429} Elwynn Forest · {zone:1436} Westfall · {zone:1431} Duskwood · {area:87} Goldshire · {area:9} Northshire Valley · {zone:1453} Stormwind City
	["{zone:1429} is north of {zone:1436} and {zone:1431}. {area:87}, {area:9} and {zone:1453}'s gates are Alliance ground with guards."] = "{zone:1429}, {zone:1436} ve {zone:1431} bölgelerinin kuzeyindedir. {area:87}, {area:9} ve {zone:1453} kapıları muhafızlı Alliance toprağıdır.",
	-- {zone:1453} Stormwind City
	["Alliance guards: touch the edge of {zone:1453} and move on; any one of these names counts"] = "Alliance muhafızları: {zone:1453} sınırına değip yoluna devam et; bu adlardan herhangi biri sayılır",
	-- {area:9} Northshire Valley
	["Alliance guards: touch the edge of {area:9} and move on"] = "Alliance muhafızları: {area:9} sınırına değip yoluna devam et",
	-- {area:87} Goldshire
	["Alliance guards: touch the edge of {area:87} and move on"] = "Alliance muhafızları: {area:87} sınırına değip yoluna devam et",

	-- Step 43: Redridge Mountains (1/2)
	-- {zone:1429} Elwynn Forest · {area:1002} Three Corners · {area:69} Lakeshire
	["Go east through {zone:1429} to {area:1002}, where Redridge starts. {area:69} is an Alliance town."] = "{zone:1429} bölgesinden doğuya, Redridge'in başladığı {area:1002} kavşağına git. {area:69} bir Alliance kasabasıdır.",
	-- {area:69} Lakeshire
	["Alliance guards: touch the edge of {area:69} and move on"] = "Alliance muhafızları: {area:69} sınırına değip yoluna devam et",
}
