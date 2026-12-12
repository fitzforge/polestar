-- Turkish (trTR): the guide forever/horde/50-60/04-azshara (forever/horde/50-60/04-azshara.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:1237} Valormok · {zone:1448} Felwood · {area:340} Kargath · {zone:1427} Searing Gorge · {zone:1428} Burning Steppes · {zone:1435} Swamp of Sorrows · {zone:1419} Blasted Lands · {zone:1458} Undercity · {area:199} Felstone Field
	["{area:1237} and {zone:1448} first, then {area:340} and one south-to-north Eastern Kingdoms sweep through {zone:1427}, {zone:1428}, {zone:1435}, {zone:1419}, {zone:1458} and {area:199}."] = "",

	-- Step 1: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",

	-- Step 2: Belgrom Rockmaul
	-- {area:1637} Orgrimmar · {zone:1448} Felwood · {zone:1456} Thunder Bluff · {npc:3326} Zevrost · {object:172960} Cleft of Shadow · {npc:8659} Jes'rimon · {object:172959} The Drag
	["Hearth back to {area:1637} (bound on the {zone:1448} guide), or fly from {zone:1456} if your Hearthstone is cooling down. {npc:3326} stands in the {object:172960} and {npc:8659} upstairs in {object:172959}."] = "",
	-- {npc:3326} Zevrost · {object:172960} Cleft of Shadow
	["{npc:3326}, the {object:172960}"] = "{npc:3326}, {object:172960}",
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659}, upstairs in {object:172959}"] = "{npc:8659}, {object:172959} içinde, üst katta",
	-- {npc:8659} Jes'rimon · {quest:3563} Jes'rimon's Payment to Jediga · {area:1237} Valormok
	["{npc:8659}: {quest:3563}, turned in on this guide's {area:1237} stop"] = "",

	-- Step 3: Jes'rimon: Payment
	-- {npc:8659} Jes'rimon
	["{npc:8659}: Payment"] = "",

	-- Step 5: Orgrimmar
	-- {npc:15188} Cenarion Emissary Blackhoof · {object:172982} Valley of Strength · {zone:1451} Silithus
	["{npc:15188}, {object:172982}: keep it for {zone:1451}"] = "{npc:15188}, {object:172982}: {zone:1451} için elinde tut",

	-- Step 6: Zilzibin Drumlore
	-- {npc:7010} Zilzibin Drumlore
	["{npc:7010} works in the Drag."] = "{npc:7010} Drag'de çalışıyor.",

	-- Step 7: Zilzibin Drumlore
	-- {quest:4494} March of the Silithid · {npc:7010} Zilzibin Drumlore · {area:976} Gadgetzan · {zone:1451} Silithus
	-- was: ["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1451} guide's first stop, after {zone:2482}."] = "Sadece {quest:4494} henüz yapılmadıysa: {npc:7010} Drag'de çalışıyor. Pestlezugg onu {zone:2482}'dan sonra, {zone:1451} rehberinin ilk durağında {area:976} kasabasında teslim alır."
	["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1451} guide's first stop."] = "",

	-- Step 8: Vehena
	-- {object:172961} Valley of Spirits
	["In the {object:172961}. Each donation takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "{object:172961}'te. Her bağış çantandan altmış Wool, Silk ya da Mageweave alır: üzerinde olanları teslim et, gerisini atla.",

	-- Step 9: Rashona Straglash
	-- {object:172958} Valley of Honor
	["In the {object:172958}."] = "{object:172958}'da.",
	-- {item:14047} Runecloth
	["Both {item:14047} donations are handed in later in the route: save sixty {item:14047} for each if you want them."] = "İki {item:14047} bağışı da rotanın ilerisinde teslim edilir: istiyorsan her biri için altmış {item:14047} sakla.",

	-- Step 10: Paladin trainer
	["Paladin trainer"] = "Paladin eğitmeni",
	-- {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {zone:1454} Orgrimmar
	["{npc:246344} in {zone:1456}; {zone:1454} has no paladin trainer"] = "{zone:1456}'ta {npc:246344}; {zone:1454}'da Paladin eğitmeni yok",

	-- Step 11: Fly to Valormok
	-- {area:1237} Valormok
	["Fly to {area:1237}"] = "{area:1237}'a uç",
	-- {area:1237} Valormok · {npc:8587} Jediga · {object:3202} Grom'gol
	["Fly north to {area:1237} for {npc:8587}'s payments and the level 54-55 Kalimdor loop before taking the {object:3202} zeppelin, so Eastern Kingdoms and the Plaguelands run cleanly on-level."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 12: Jediga: Payments
	-- {npc:8587} Jediga
	["{npc:8587}: Payments"] = "",
	-- {npc:8659} Jes'rimon · {npc:8587} Jediga · {area:1237} Valormok · {zone:1448} Felwood
	["Hand Magatha's and {npc:8659}'s payments back to {npc:8587} in {area:1237}, then ride west into {zone:1448}."] = "",
	-- {npc:8587} Jediga
	["{npc:8587}: Magatha's Payment"] = "",
	-- {npc:8587} Jediga · {npc:8659} Jes'rimon
	["{npc:8587}: {npc:8659}'s Payment"] = "",

	-- Step 13: The Emerald Sanctuary
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",
	-- {zone:1447} Azshara · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride west out of {zone:1447} through northern {zone:1440} and up into {zone:1448}. The {area:2479} is the druids' camp just past the border."] = "",
	-- {npc:10922} Greta Mosshoof · {zone:1413} Barrens
	["{npc:10922}: the Cleansed Water from Islen in the {zone:1413}"] = "{npc:10922}: {zone:1413} bölgesindeki Islen'den gelen Cleansed Water",

	-- Step 14: Greta Mosshoof: Dousing the Flames
	-- {npc:10922} Greta Mosshoof
	["{npc:10922}: Dousing the Flames"] = "",
	-- {npc:10922} Greta Mosshoof
	["{npc:10922}: catch-up if 5159 was handed in earlier"] = "",

	-- Step 15: Dousing the Flames of Protection
	-- {area:1770} Shadow Hold · {item:12906} Purified Moonwell Water
	["{area:1770} is full of level 53-55 Shadow Council mobs, often in linked groups, and many of them can stun. The braziers take Greta's {item:12906}."] = "{area:1770}, çoğu zaman birbirine bağlı gruplar halinde duran 53-55. seviye Shadow Council yaratıklarıyla dolu ve birçoğu sersemletebilir (stun). Mangallar Greta'nın {item:12906} eşyasını alır.",
	["Below ground"] = "Yer altında",

	-- Step 16: Greta Mosshoof
	-- {quest:5242} A Final Blow · {area:1770} Shadow Hold
	["Back south to the Sanctuary, a short ride; keep {quest:5242} for the next guide's {area:1770} clear at 56+."] = "",

	-- Step 17: Dreka'Sur
	-- {area:1997} Bloodvenom Post · {npc:9464} Overlord Ror · {npc:9620} Dreka'Sur · {area:1769} Timbermaw Hold · {area:493} Moonglade · {zone:1452} Winterspring
	["Ride north past {area:1997}: hand {npc:9464}'s tusks to {npc:9620} before continuing through {area:1769} to {area:493} and {zone:1452}."] = "",
	-- {npc:9620} Dreka'Sur · {npc:9464} Overlord Ror
	["{npc:9620}: {npc:9464}'s tusks"] = "",

	-- Step 19: Rabine Saturna
	-- {area:493} Moonglade · {area:1769} Timbermaw Hold · {npc:11801} Rabine Saturna · {area:2361} Nighthaven · {quest:5527} A Reliquary of Purity · {area:2577} Dire Maul · {zone:2482} Mount Hyjal
	["Take the {area:493} branch of {area:1769}. {npc:11801} is in {area:2361}.\n{npc:11801} offers {quest:5527} from level 56 only after you have been inside {area:2577} once: if she does not offer it, carry on without it (you also pass her again at 58+ on {zone:2482}'s {area:493} stop)."] = "",

	-- Step 20: Rabine Saturna
	-- {zone:1451} Silithus
	["Both quests lead to {zone:1451}: keep them."] = "İki görev de {zone:1451} bölgesine götürür: elinde tut.",

	-- Step 21: Rabine Saturna: Wasteland
	-- {quest:1123} Rabine Saturna
	["{quest:1123}: catch-up if 1123 was handed in earlier"] = "",

	-- Step 22: Faustron
	-- {area:493} Moonglade · {area:656} Lake Elune'ara · {npc:12740} Faustron · {zone:2482} Mount Hyjal
	["Before leaving {area:493}, ride to the south-western edge of {area:656} and learn the flight path from {npc:12740} so {zone:2482} can fly straight back here."] = "",

	-- Step 24: Donova Snowden
	-- {zone:1452} Winterspring · {area:2246} Frostfire Hot Springs
	["From the tunnel's {zone:1452} exit, ride south to {area:2246}."] = "Tünelin {zone:1452} çıkışından güneye, {area:2246}'e git.",

	-- Step 26: Frostfire Hot Springs: kill these as you meet them
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: kill these as you meet them"] = "{area:2246}: bunları karşına çıktıkça öldür",
	-- {item:14047} Runecloth
	["Pathfinders and Totemics share the furbolg camps around the hot springs. Kill Totemics first and save every {item:14047} you loot for Meilosh."] = "",
	-- {item:12771} Empty Firewater Flask · {area:2246} Frostfire Hot Springs
	["{item:12771}: about one Winterfall furbolg in ten at {area:2246} carries one; keep killing Pathfinders and Totemics until it drops"] = "",
	-- {quest:8471} Winterfall Ritual Totem
	["{quest:8471}, a rare drop from the Winterfall furbolgs"] = "{quest:8471}, Winterfall furbolg'larından nadiren düşer",

	-- Step 27: Donova Snowden: Winterfall Firewater
	-- {item:12771} Empty Firewater Flask · {npc:9298} Donova Snowden · {area:1769} Timbermaw Hold · {object:176091} Deadwood Cauldron
	["Hand the {item:12771} to {npc:9298} right beside the hot springs, then dip through {area:1769} to the {object:176091} before tackling the level 55-56 Den Watchers at 54+."] = "",

	-- Step 28: Deadwood Cauldron
	-- {area:1769} Timbermaw Hold · {object:176091} Deadwood Cauldron · {area:1762} Felpaw Village · {zone:1448} Felwood
	["Quick dip west through {area:1769} to the {object:176091} in {area:1762}, just outside the {zone:1448} mouth; the Deadwood furbolgs around the cauldron are hostile."] = "",

	-- Step 29: Kernda
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda · {zone:1448} Felwood · {area:1769} Timbermaw Hold
	["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw: {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "Yalnızca sana bir {quest:8471} düştüyse ve Timbermaw ile Neutral isen: {npc:11558}, {area:1769}'un {zone:1448} girişinde bekler.",
	-- {npc:11558} Kernda
	["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} burada dolaşır: haritadaki çemberin içine bak",

	-- Step 30: Gorn One Eye
	-- {area:1769} Timbermaw Hold · {npc:11555} Gorn One Eye · {quest:87346} Chieftain Bloodmaw
	["Inside {area:1769}, hand Rageroar's letter to {npc:11555} and take {quest:87346} (killed right after Den Watchers)."] = "",

	-- Step 31: Gorn One Eye: Chieftain Bloodmaw
	-- {npc:11555} Gorn One Eye
	["{npc:11555}: catch-up if 86798 was handed in earlier"] = "",

	-- Step 32: Donova Snowden: Mystery Goo
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs
	["Back through the tunnel to {npc:9298} at {area:2246}."] = "",
	-- {quest:5086} Toxic Horrors · {zone:1448} Felwood
	["{quest:5086} are in {zone:1448}, on a later trip: keep it."] = "{quest:5086} görevi {zone:1448} bölgesinde, daha sonraki bir yolculukta: elinde tut.",

	-- Step 33: Frostfire Hot Springs: Den Watchers
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: Den Watchers"] = "",
	-- plural, as words: Winterfall Den Watchers = {npc:7440} Winterfall Den Watcher · Winterfall Shamans = {npc:7439} Winterfall Shaman
	["Work the Winterfall Den Watchers (55-56) along the western edge of the hot springs camp now that you are 54+, staying clear of the higher-level Winterfall Shamans further east."] = "",

	-- Step 34: Donova Snowden: Winterfall
	-- {npc:9298} Donova Snowden
	["{npc:9298}: Winterfall"] = "",

	-- Step 35: Chieftain Bloodmaw
	-- {npc:9462} Chieftain Bloodmaw · {area:1762} Felpaw Village
	["{npc:9462} (55-56) stands just north of {area:1762} outside the tunnel."] = "",

	-- Step 36: Timbermaw Hold
	-- {area:1769} Timbermaw Hold · {area:2255} Everlook
	["Step back into {area:1769} to hand Gorn One Eye Bloodmaw's head before riding east to {area:2255}."] = "",
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["{npc:11555}, inside {area:1769}"] = "",

	-- Step 37: Fly to Valormok for Magus Rimtori
	-- {area:1237} Valormok · {npc:8578} Magus Rimtori
	["Fly to {area:1237} for {npc:8578}"] = "",
	-- {area:2255} Everlook · {area:1237} Valormok · {npc:8578} Magus Rimtori
	["Ride east to {area:2255} and fly south to {area:1237} to finish {npc:8578} at 54+."] = "",
	-- {area:2255} Everlook
	["{area:2255} flight master"] = "{area:2255} uçuş ustası",

	-- Step 38: Magus Rimtori
	-- {area:1220} Thalassian Base Camp · {item:249390} Seals of the Sin'dorei · {npc:8578} Magus Rimtori · {npc:250023} Blackmaw Thrall
	["Ride east to {area:1220} now that you are 54+. The {item:249390} at one of the camp's tall crystals on the eastern side draw {npc:8578} (55), well clear of the {npc:250023} to the west. Which crystal is linked to her is random: each of the other two summons a hostile infernal instead."] = "",
	-- {npc:8578} Magus Rimtori
	["{npc:8578} (55) comes to the explosion and drops her head"] = "",

	-- Step 39: Ag'tor Bloodfist
	-- {area:1237} Valormok · {zone:1454} Orgrimmar · {npc:4485} Belgrom Rockmaul · {object:3202} Grom'gol
	["Ride west back to {area:1237} to turn in Rimtori's head, then hearth back to {zone:1454} for {npc:4485} and the {object:3202} zeppelin."] = "",

	-- Step 40: Ag'tor Bloodfist: Revenge Exacted
	-- {npc:8576} Ag'tor Bloodfist · {quest:91531} Revenge Exacted · {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["{npc:8576}: {quest:91531}, for {npc:4485} in {zone:1454}"] = "{npc:8576}: {quest:91531}, {zone:1454}'daki {npc:4485} için",

	-- Step 41: Return to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Return to {zone:1454}"] = "",
	-- {zone:1454} Orgrimmar · {area:1237} Valormok · {area:2255} Everlook · {area:1997} Bloodvenom Post
	["Hearth back to {zone:1454} (bound at the start of this guide), or fly to {zone:1454} from {area:1237}, {area:2255} or {area:1997} if your Hearthstone is cooling down."] = "",

	-- Step 42: Belgrom Rockmaul: Return to Orgrimmar
	-- {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["{npc:4485}: Return to {zone:1454}"] = "",
	-- {quest:91531} Revenge Exacted · {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor · {object:3202} Grom'gol
	["Turn in {quest:91531} to {npc:4485} in the {object:172958} before taking the {object:3202} zeppelin."] = "",

	-- Step 43: Into Durotar
	-- {zone:1411} Durotar
	["Into {zone:1411}"] = "{zone:1411} bölgesine",

	-- Step 44: Zeppelin to Grom'gol
	-- {object:3202} Grom'gol
	["Zeppelin to {object:3202}"] = "{object:3202}'a zeplin",

	-- Step 45: Fly to Kargath
	-- {area:340} Kargath
	["Fly to {area:340}"] = "{area:340}'a uç",
	-- {object:3202} Grom'gol
	["{object:3202} flight master"] = "{object:3202} uçuş ustası",

	-- Step 46: Kargath
	-- {area:340} Kargath · {zone:1418} Badlands · {npc:9082} Thal'trak Proudtusk · {npc:9079} Hierophant Theodora Mulvadania · {quest:4061} The Rise of the Machines · {zone:1428} Burning Steppes
	["{area:340} is built into the cliffs on the {zone:1418}' west edge. Take {npc:9082}'s quest and {npc:9079}'s {quest:4061} for {zone:1428}."] = "",
	-- {npc:9079} Hierophant Theodora Mulvadania · {zone:1428} Burning Steppes
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["{npc:9079}: War Reavers in {zone:1428}"] = "",

	-- Step 47: Kargath's poster
	-- {area:340} Kargath
	["{area:340}'s poster"] = "{area:340} afişi",
	-- {area:1584} Blackrock Depths · {area:254} Blackrock Mountain · {area:340} Kargath
	["For your {area:1584} run, next, on the way through {area:254}: the WANTED poster in {area:340} wants the Anvilrage dwarves inside thinned out."] = "Sıradaki {area:1584} turun için, {area:254} içinden geçerken: {area:340}'taki WANTED afişi, içerideki Anvilrage Dwarf'larının sayısını azaltmanı istiyor.",

	-- Step 48: Thunderheart
	-- {npc:9084} Thunderheart · {area:340} Kargath · {npc:9079} Hierophant Theodora Mulvadania · {quest:3906} Disharmony of Flame · {npc:9026} Overmaster Pyron · {area:1584} Blackrock Depths · {area:254} Blackrock Mountain
	["{npc:9084} stands in {area:340} beside the {npc:9079}. His {quest:3906} is {npc:9026} (52, elite), at the {area:1584} portal inside {area:254}, on the way through the mountain: a fight for a group."] = "",

	-- Step 49: Into the Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into the {zone:1427}"] = "{zone:1427} bölgesine",
	-- {area:340} Kargath · {zone:1427} Searing Gorge · {npc:8479} Velarok Windblade
	["Take the pass out of {area:340}'s west side into the {zone:1427} and ride west toward {npc:8479} and the western ridge."] = "",

	-- Step 51: The Flame's Casing
	-- plural, as words: Twilight Fire Guards = {npc:5861} Twilight Fire Guard
	["Work the Twilight Fire Guards (48-49) and Geomancers (49-50) at the north-eastern edge of the Twilight camps, well under you now and clear of the higher-level Flamebringer elites further west."] = "",

	-- Step 52: Weathered Etching
	-- {object:441061} Weathered Etching · {npc:7506} Bloodmage Lynnore · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["On the western ridge past the Twilight camp, check the {object:441061} for {npc:7506} in the {zone:1419}, visited right after {zone:1428}."] = "",

	-- Step 54: The Torch of Retribution
	-- {npc:8479} Velarok Windblade
	["Listen to {npc:8479}'s story once more."] = "{npc:8479}'in hikâyesini bir kez daha dinle.",

	-- Step 55: Velarok Windblade
	-- {quest:3453} The Torch of Retribution · {npc:8479} Velarok Windblade · {quest:3462} Squire Maltrake
	["{quest:3453} lies on the ground at {npc:8479}'s feet; {quest:3462} stands beside him."] = "{quest:3453}, {npc:8479}'in ayaklarının dibinde, yerde duruyor; {quest:3462} ise hemen yanında.",

	-- Step 56: Sentry Braziers
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["Sentry Braziers"] = "Sentry Braziers",

	-- Step 57: Squire Maltrake
	-- {npc:8509} Squire Maltrake · {npc:8479} Velarok Windblade
	["Back north to {npc:8509} beside {npc:8479}."] = "Kuzeye, {npc:8479}'in yanındaki {npc:8509}'e dön.",
	-- {object:149502} Hoard of the Black Dragonflight · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous · {zone:1428} Burning Steppes
	["The {object:149502} holds a {item:10575}: keep it for {npc:9459} in the {zone:1428}"] = "{object:149502} içinde bir {item:10575} var: {zone:1428} bölgesindeki {npc:9459} için sakla",

	-- Step 58: Into Blackrock Mountain
	-- {area:254} Blackrock Mountain
	["Into {area:254}"] = "{area:254} içine",
	-- {area:254} Blackrock Mountain
	["Ride south across the gorge to the long bridge into {area:254}. Inside, follow the chain walkways down and leave through the southern exit; stay off the paths to the dungeon portals."] = "Kanyonu güneye geçerek {area:254}'a açılan uzun köprüye git. İçeride zincirli geçitleri takip ederek aşağı in ve güney çıkışından çık; zindan portallarına giden yollardan uzak dur.",
	-- {area:254} Blackrock Mountain
	["Bridge into {area:254}"] = "{area:254}'a açılan köprü",

	-- Step 59: Overmaster Pyron
	-- {npc:9026} Overmaster Pyron · {area:1584} Blackrock Depths
	["With your group: {npc:9026} (52, elite) guards the way to the {area:1584} portal, down the walkways inside the mountain."] = "Grubunla: {npc:9026} (52, elit), dağın içinde geçitlerden aşağıda, {area:1584} portalına giden yolu koruyor.",

	-- Step 60: Blackrock Depths
	-- {area:1584} Blackrock Depths · {zone:1428} Burning Steppes
	["{area:1584} is a dungeon for a group of five from about level 48, the biggest in the mountain: its Anvilrage dwarves are this quest's, and you need not go further in than they are. Its portal is deep inside the mountain, down the chain walkways from the bridge.\nInside: the Anvilrage Guardsmen, Wardens and Footmen. Then back out of the portal and on through the mountain's southern exit to the {zone:1428}."] = "{area:1584}, yaklaşık 48. seviyeden itibaren beş kişilik grup için bir zindan, dağdaki en büyüğü: bu görev oradaki Anvilrage Dwarf'larını istiyor ve onların bulunduğu yerden daha içeri girmen gerekmiyor. Portalı dağın derinliklerinde, köprüden zincirli geçitlerle aşağıda.\nİçeride: Anvilrage Guardsman, Warden ve Footman'lar. Sonra portaldan geri çık ve dağın güney çıkışından {zone:1428} bölgesine devam et.",
	-- {quest:4081} KILL ON SIGHT: Dark Iron Dwarves
	["{quest:4081}: the Anvilrage dwarves, inside"] = "{quest:4081}: içerideki Anvilrage Dwarf'ları",

	-- Step 61: Flame Crest
	-- {area:252} Blackrock Stronghold · {area:251} Flame Crest
	["The mountain lets you out beside {area:252}, full of 55-57 orcs. Follow the road east along the northern cliffs to the Horde camp at {area:251}."] = "Dağdan, 55-57 seviye Orc'larla dolu {area:252}'un yanında çıkarsın. Kuzey uçurumları boyunca yolu doğuya, {area:251}'teki Horde kampına kadar takip et.",

	-- Step 62: Sha'ni Proudtusk
	-- {quest:3821} Dreadmaul Rock · {npc:9136} Sha'ni Proudtusk
	["Follow the cliffs south to {quest:3821}, the Firegut ogres' hill. {npc:9136}'s remains lie at its foot."] = "Uçurumları güneye doğru takip ederek Firegut ogre'larının tepesi {quest:3821}'a git. {npc:9136}'ın kalıntıları eteğinde yatıyor.",

	-- Step 63: Krom'Grul
	-- {quest:3822} Krom'Grul · {quest:3821} Dreadmaul Rock
	["{quest:3822} (54) walks the caves and mine tunnels of {quest:3821}, not the hill above them: go in at the cave mouth on its north side. If he isn't home, clear the ogres around the entrances until he comes back."] = "",
	-- {quest:3821} Dreadmaul Rock
	["{quest:3821} cave"] = "{quest:3821} mağarası",

	-- Step 64: Cyrus Therepentous
	-- {quest:3821} Dreadmaul Rock · {zone:1428} Burning Steppes · {npc:9459} Cyrus Therepentous · {object:149502} Hoard of the Black Dragonflight · {zone:1427} Searing Gorge · {item:10575} Black Dragonflight Molt
	["Ride north-east from {quest:3821} to the small cave in the far east of the {zone:1428}. Slip inside {npc:9459}'s cave, open the {object:149502} from the {zone:1427} for its {item:10575}, and tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "",
	-- {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous
	["{item:10575}, from the hoard inside {npc:9459}'s cave"] = "",
	-- {npc:9459} Cyrus Therepentous · {area:1584} Blackrock Depths
	["{npc:9459}' next errand is in {area:1584}: leave it."] = "{npc:9459}'ın sonraki işi {area:1584} içinde: bırak.",

	-- Step 65: Black Broodlings
	-- plural, as words: Black Broodlings = {npc:7047} Black Broodling
	["Black Broodlings"] = "",
	-- {npc:9459} Cyrus Therepentous · {npc:10267} Tinkee Steamboil · {npc:7040} Black Dragonspawn · {npc:7044} Black Drake
	-- plural, as words: Black Broodlings = {npc:7047} Black Broodling
	["Black Broodlings nest along the eastern hills south of {npc:9459}'s cave (89.5,43.9 to 90.6,47.4), clear of Volchan's northern route. Bring each broodling low before capturing its essence with {npc:10267}'s device.\nCareful: a {npc:7040} and a {npc:7044} (elites 50-53) wander the hills: pull the broodlings away from them."] = "",

	-- Step 66: War Reavers
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["War Reavers"] = "",
	-- {area:250} Ruins of Thaurissan · {npc:8978} Thauris Balgarr
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["Ride west to the flats east of the {area:250} (65.9,36.6 to 66.7,36.3): work the War Reavers (53-55) here clear of {npc:8978} to the west."] = "",

	-- Step 67: Tablet of the Seven
	-- {area:250} Ruins of Thaurissan · {quest:4296} Tablet of the Seven
	["Ride west into the {area:250} for the {quest:4296}."] = "",

	-- Step 68: Flame Crest
	-- {area:251} Flame Crest
	["Back north-east to {area:251}."] = "Kuzeydoğuya, {area:251}'e geri dön.",
	-- {npc:10267} Tinkee Steamboil · {quest:4808} Felnok Steelspring · {area:2255} Everlook
	["{npc:10267}: {quest:4808} in {area:2255}, turned in on 50-60/05's {area:2255} stop"] = "",

	-- Step 71: Hierophant Theodora Mulvadania
	-- {npc:9079} Hierophant Theodora Mulvadania · {npc:2921} Lotwil Veriatus
	["{npc:9079}: quick delivery east to {npc:2921}"] = "",

	-- Step 72: Lotwil Veriatus
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus
	["Quick ride east from {area:340} to {npc:2921}'s camp, then ride back to the {area:340} flight master."] = "",

	-- Step 74: Warlord Goretooth
	-- {area:1584} Blackrock Depths · {npc:9077} Warlord Goretooth · {area:340} Kargath
	["The Anvilrage dwarves of your {area:1584} run: {npc:9077}, in {area:340}."] = "{area:1584} turundaki Anvilrage Dwarf'ları: {area:340}'ta {npc:9077}.",

	-- Step 75: Fly to Stonard
	-- {area:75} Stonard
	["Fly to {area:75}"] = "{area:75}'a uç",
	-- {area:340} Kargath
	["{area:340} flight master"] = "{area:340} uçuş ustası",

	-- Step 76: To Stonard
	-- {area:75} Stonard
	["To {area:75}"] = "{area:75}'a",
	-- {area:75} Stonard · {object:3202} Grom'gol · {zone:1431} Duskwood · {zone:1430} Deadwind Pass
	["No flight path to {area:75} yet: take the {object:3202} flight and ride east through {zone:1431} and {zone:1430}. Learn {area:75}'s flight path when you arrive."] = "",

	-- Step 77: Fel'zerul
	["On the top floor"] = "En üst katta",

	-- Step 78: Fallen Hero of the Horde
	-- {zone:1419} Blasted Lands
	["The ghostly orc stands by the road where the swamp meets the canyon into the {zone:1419}. Listen to his story."] = "Hayalet ork, bataklığın {zone:1419} bölgesine açılan kanyonla birleştiği yerde, yolun kenarında duruyor. Hikâyesini dinle.",

	-- Step 80: Fallen Hero of the Horde
	-- {npc:7623} Dispatch Commander Ruag · {area:75} Stonard
	["for {npc:7623} in {area:75}"] = "",

	-- Step 81: Stonard
	-- {area:75} Stonard · {npc:7643} Bengor · {quest:2623} The Swamp Talker
	["Ride back east to {area:75}: Ruag and {npc:7643} open {quest:2623} (level 50, non-elite) in the south-eastern swamp."] = "",

	-- Step 82: The Swamp Talker
	-- {npc:950} Swamp Talker · {item:8463} Warchief's Orders
	["Ride south-east into the swamp to find {npc:950} (level 50, non-elite) and take back the {item:8463}."] = "",

	-- Step 83: Fallen Hero of the Horde
	-- {npc:10996} Fallen Hero · {zone:1419} Blasted Lands
	["Ride back west to the {npc:10996} by the {zone:1419} canyon and hear the rest of his tale."] = "",

	-- Step 84: Bloodmage Lynnore
	-- {zone:1419} Blasted Lands · {npc:7506} Bloodmage Lynnore
	["Ride south through the canyon into the {zone:1419}: {npc:7506} stands by the road just inside."] = "",
	-- {quest:81917} Chains That Bind
	["{quest:81917}: Shadowsworn cultists at the eastern camp"] = "",

	-- Step 86: The bloodmages
	["The bloodmages"] = "Bloodmage'ler",
	-- {npc:7505} Bloodmage Drazial · {npc:7506} Bloodmage Lynnore
	["Take the five beast-part quests from {npc:7505} and {npc:7506}: at 54-55+ every beast here is at or below your level."] = "",

	-- Step 87: Serpent's Coil: kill these as you meet them
	-- {area:1440} Serpent's Coil
	["{area:1440}: kill these as you meet them"] = "{area:1440}: karşına çıktıkça bunları öldür",
	-- {zone:1419} Blasted Lands · {area:1440} Serpent's Coil
	["Work the basilisks and vultures in the northern {zone:1419} around {area:1440}."] = "",

	-- Step 88: Blasted Lands: Ashmane Boars
	-- {zone:1419} Blasted Lands
	-- plural, as words: Ashmane Boars = {npc:5992} Ashmane Boar
	["{zone:1419}: Ashmane Boars"] = "",
	-- plural, as words: Ashmane Boars = {npc:5992} Ashmane Boar · Blasted Boar Lungs = {item:8392} Blasted Boar Lung · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Work the Ashmane Boars (48-49) across the north-eastern ridge (58.2,27.3 to 62.9,27.8) for Blasted Boar Lungs, staying well north of the level-60 Snickerfang Matriarchs to the south. Watch for rare spawns Grunter (50) and Spiteflayer (52) along this ridge."] = "",

	-- Step 89: Shadowsworn Cultists: Chains That Bind
	-- {quest:81917} Chains That Bind
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist
	["Shadowsworn Cultists: {quest:81917}"] = "",
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist · Ashmane Boars = {npc:5992} Ashmane Boar
	["The Shadowsworn Cultists, Thugs and Adepts (51-53) camp in the eastern hills south of the Ashmane Boars."] = "",

	-- Step 90: Blasted Lands: Scorpok Stingers
	-- {zone:1419} Blasted Lands
	-- plural, as words: Scorpok Stingers = {npc:5988} Scorpok Stinger
	["{zone:1419}: Scorpok Stingers"] = "",
	-- plural, as words: Scorpok Stingers = {npc:5988} Scorpok Stinger · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Work the Scorpok Stingers (50-51) across the western flats (44.2,19.8 to 48.8,23.8), staying west of the level-60 Snickerfang Matriarchs to the east."] = "",

	-- Step 91: Blasted Lands: Snickerfang Hyenas
	-- {zone:1419} Blasted Lands
	-- plural, as words: Snickerfang Hyenas = {npc:5985} Snickerfang Hyena
	["{zone:1419}: Snickerfang Hyenas"] = "",
	-- plural, as words: Snickerfang Hyenas = {npc:5985} Snickerfang Hyena · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Work the Snickerfang Hyenas (49-50) across the central flats west of the road (49.1,36.6 to 51.0,36.5), staying west of the level-60 Snickerfang Matriarchs to the north-east."] = "",

	-- Step 93: Bloodmage Lynnore: Chains That Bind hand-in
	-- {npc:7506} Bloodmage Lynnore · {quest:81917} Chains That Bind
	["{npc:7506}: {quest:81917} hand-in"] = "",

	-- Step 94: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "{area:1497}'ye uç",
	-- {area:75} Stonard
	["{area:75} flight master"] = "{area:75} uçuş ustası",

	-- Step 95: Harbinger Balthazad
	-- {npc:10879} Harbinger Balthazad · {object:36078} Trade Quarter
	["{npc:10879}, the {object:36078}, beside the bat master"] = "{npc:10879}, {object:36078}, yarasa ustasının yanında",

	-- Step 96: Genavie Callow
	-- {quest:1164} To Steal From Thieves · {npc:4486} Genavie Callow
	["Only if you still carry {quest:1164} from Arathi: {npc:4486} stands beside the flight master."] = "",

	-- Step 97: Oran Snakewrithe
	-- {npc:7825} Oran Snakewrithe · {object:36082} Magic Quarter
	["{npc:7825} stands in the {object:36082}."] = "{npc:7825} {object:36082}'da duruyor.",

	-- Step 98: Oran Snakewrithe
	-- {npc:7825} Oran Snakewrithe · {object:36082} Magic Quarter · {zone:1425} Hinterlands
	["{npc:7825}, {object:36082} (Highvale objectives in the {zone:1425} guide)"] = "",

	-- Step 99: Apothecary Zinge
	-- {quest:864} Return to Apothecary Zinge
	["Only if you carry {quest:864} from Tanaris Field Sampling."] = "",
	-- {npc:5204} Apothecary Zinge
	["{npc:5204}, the Apothecarium"] = "",

	-- Step 100: Chemist Cuely
	-- {quest:3568} Seeping Corruption · {npc:8390} Chemist Cuely · {npc:8393} Thersa Windsong
	["Turn in {quest:3568} to {npc:8390} in the Apothecarium and hand the follow-up right beside him to {npc:8393}."] = "",
	-- {npc:8390} Chemist Cuely
	["{npc:8390}, the Apothecarium"] = "",

	-- Step 101: Thersa Windsong
	-- {npc:8393} Thersa Windsong
	["{npc:8393}, beside him"] = "Onun yanında {npc:8393}",

	-- Step 102: Andron Gant
	-- {npc:6522} Andron Gant · {object:36126} Royal Quarter · {npc:8587} Jediga · {zone:1447} Azshara · {area:1237} Valormok
	["{npc:6522} stands just outside the Apothecarium, on the way to the {object:36126}: take his payment back to {npc:8587} in {zone:1447} (turned in on 50-60/05's {area:1237} stop)."] = "",

	-- Step 103: Andron Gant: Payment
	-- {npc:6522} Andron Gant
	["{npc:6522}: Payment"] = "",

	-- Step 104: Chemist Fuely
	-- {zone:1448} Felwood · {object:174848} Testing Equipment · {npc:10136} Chemist Fuely
	-- plural, as words: Un'Goro Slime Samples = {item:12235} Un'Goro Slime Sample · Corrupted Felwood Samples = {item:12234} Corrupted Felwood Sample · Pure Un'Goro Samples = {item:12236} Pure Un'Goro Sample
	["Inside the Apothecarium: test your {zone:1448} and Un'Goro Slime Samples at the {object:174848} right beside {npc:10136} for five Corrupted Felwood Samples and five Pure Un'Goro Samples, then turn both quests in."] = "",
	-- {npc:10136} Chemist Fuely
	["{npc:10136}: ... and a Batch of Ooze"] = "",

	-- Step 105: The Undercity
	-- {object:36126} Royal Quarter
	["Lady Sylvanas holds the {object:36126}."] = "Lady Sylvanas {object:36126}'da.",

	-- Step 106: The Undercity: training
	-- {object:1661} The Undercity
	["{object:1661}: training"] = "",

	-- Step 108: The Bulwark
	-- {zone:1458} Undercity · {zone:1420} Tirisfal Glades · {area:152} The Bulwark
	["Leave the {zone:1458} and ride east along the road through {zone:1420} to the {area:152}, the Forsaken fort on the border."] = "{zone:1458}'den çık ve yol boyunca doğuya, {zone:1420} üzerinden sınırdaki Forsaken kalesi {area:152}'a git.",
	-- {quest:5405} Argent Dawn Commission
	["Equip the {quest:5405}: Scourgestones only drop while you wear it."] = "{quest:5405}'ı kuşan: Scourgestone'lar sadece onu takarken düşer.",
	-- {item:12814} Flame in a Bottle · {object:176092} Box of Incendiaries · {quest:5096} Scarlet Diversions
	["{item:12814}, from the {object:176092} next to Derrington: {quest:5096}, done on the way back"] = "{item:12814}, Derrington'ın yanındaki {object:176092}'den: {quest:5096}, dönüş yolunda yapılır",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: the termites are in {area:2627}, on the next guide"] = "{npc:11615}: termitler bir sonraki rehberde, {area:2627}'de",

	-- Step 109: Scarlet forward camp
	["Scarlet forward camp"] = "Scarlet ileri kampı",
	["The Scarlets around the tents reach level 54, and the Invokers are casters."] = "Çadırların çevresindeki Scarlet'ler 54. seviyeye kadar çıkar; Invoker'lar büyü yapan yaratıklardır (caster).",

	-- Step 110: Janice Felstone
	-- {npc:10778} Janice Felstone
	["Back a few steps west to Felstone Farm, the first farm along the road; {npc:10778} waits in the house."] = "Birkaç adım batıya, yol boyunca ilk çiftlik olan Felstone Farm'a dön; {npc:10778} evde bekliyor.",
	["Upstairs"] = "Üst kat",
	-- {object:175894} Janice's Parcel
	["{object:175894}, beside the house; inside"] = "{object:175894}, evin yanında; içeride",

	-- Step 111: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver
	["Ride east past {area:200} to the {area:202}: {npc:10739} camps inside the farmhouse."] = "",
	["Inside"] = "İçeride",

	-- Step 112: Diseased Wolves
	["Diseased Wolves"] = "Diseased Wolves",
	-- {area:200} Dalson's Tears · {area:202} Writhing Haunt
	["The wolves roam the fields between Andorhal, {area:200} and the {area:202}."] = "",

	-- Step 113: Mulgris Deepriver
	["His next hunt, the Diseased Grizzlies (55-56), runs in the next guide."] = "",

	-- Step 114: The Bulwark
	-- {area:152} The Bulwark · {quest:5096} Scarlet Diversions
	["Ride west back to the {area:152} to turn in {quest:5096} and pick up the watchtowers and first cauldron."] = "",

	-- Step 115: Royal Quarter
	-- {zone:1458} Undercity · {object:175894} Janice's Parcel · {npc:10781} Royal Overseer Bauhaus · {object:36078} Trade Quarter · {npc:8403} Jeremiah Payson
	["Short ride west to the {zone:1458} for {object:175894}: {npc:10781} stands in the {object:36078}, beside the guild and tabard registrars near the bank, and {npc:8403} stands nearby."] = "",
	-- {npc:8403} Jeremiah Payson
	["{npc:8403}, nearby"] = "Yakında {npc:8403}",
	-- {quest:79095} The Apothecary's Metaphysical Primer · {area:159} Brill
	-- plural, as words: Library Books = {object:386759} Library Book
	["Only with {quest:79095} from {area:159}'s alchemy shop in your bags (the Library Books guide)"] = "Sadece çantanda {area:159} kasabasındaki Alchemy dükkânından alınmış {quest:79095} varsa (Kütüphane kitapları rehberi)",

	-- Step 116: Felstone Field
	-- {area:152} The Bulwark · {npc:11075} Cauldron Lord Bilemaw
	["Ride back east past the {area:152} to Felstone Farm. {npc:11075} guards the cauldron in the field. Careful: one or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron."] = "",

	-- Step 118: Good Luck Other-Half-Charm
	-- {item:12722} Good Luck Other-Half-Charm · {npc:10778} Janice Felstone
	-- plural, as words: Jabbering Ghouls = {npc:10801} Jabbering Ghoul
	["Jabbering Ghouls on Felstone Farm carry the {item:12722}. {npc:10778} is upstairs."] = "Felstone Farm'daki Jabbering Ghoul'lar {item:12722} taşır. {npc:10778} üst katta.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Cleansed Water goes to the {area:2479} in {zone:1448}: keep it for later."] = "Cleansed Water, {zone:1448} bölgesindeki {area:2479}'ye gider: sonrası için elinde tut.",
	-- ["Fly to {area:392}"] = "{area:392}'e uç",
	-- ["Fly to {zone:1454} and train."] = "{zone:1454}'a uç ve eğitim al.",
	-- ["Liv's workshop is at the north end of {area:392}'s docks; {object:149036} stands inside it."] = "Liv'in atölyesi {area:392} rıhtımının kuzey ucunda; {object:149036} içeride duruyor.",
	-- ["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1451} guide's first stop, after {zone:2482}."] = "Sadece {quest:4494} henüz yapılmadıysa: {npc:7010} Drag'de çalışıyor. Pestlezugg onu {zone:2482}'dan sonra, {zone:1451} rehberinin ilk durağında {area:976} kasabasında teslim alır.",
	-- ["Ride east out of the {zone:1458} along the road; the {area:152} guards the way into the {zone:1422}."] = "{zone:1458}'den yol boyunca doğuya çık; {area:152}, {zone:1422} bölgesine giden yolu korur.",
	-- ["Zeppelin to {zone:1458}"] = "{zone:1458}'ye zeplin",
	-- ["{area:392} flight master"] = "{area:392} uçuş ustası",
	-- ["{area:392}, {zone:1454} and the {zone:1458}, then into the Plaguelands."] = "{area:392}, {zone:1454} ve {zone:1458}, ardından Plaguelands'e.",
	-- ["{item:12771}: about one Winterfall furbolg in ten carries one; keep killing them until it drops"] = "{item:12771}: yaklaşık her on Winterfall furbolg'undan biri taşır; düşene kadar öldürmeye devam et",
	-- ["{npc:10778}'s farm is the first one east of the {area:152}. {npc:11075} guards the cauldron in the field. Careful: one or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron."] = "{npc:10778}'un çiftliği {area:152}'ın doğusundaki ilk çiftlik. Tarladaki kazanı {npc:11075} korur. Dikkat: genelde bir iki undead onunla birlikte dövüşür ve kazanı kullandıktan sonra başka Cauldron Lord'lar da saldırabilir.",
	-- ["{npc:10781} keeps the census in the {object:36078}, beside the guild and tabard registrars near the bank."] = "Nüfus sayımıyla {object:36078}'da, bankanın yakınındaki lonca ve tabard kayıt görevlilerinin yanında duran {npc:10781} ilgilenir.",
	-- ["{npc:5901} camps on the shore just south of {area:392}, at the water's edge."] = "{npc:5901}, {area:392}'in hemen güneyindeki kıyıda, su kenarında kamp kurmuş.",
	-- ["{npc:6522} stands just outside the Apothecarium, on the way to the {object:36126}."] = "{npc:6522}, {object:36126}'a giden yolda, Apothecarium'un hemen dışında duruyor.",
	-- ["{npc:8390} and {npc:8393} work in the Apothecarium."] = "{npc:8390} ve {npc:8393} Apothecarium'da çalışıyor.",
	-- ["{npc:8390} works in the Apothecarium."] = "{npc:8390} Apothecarium'da çalışıyor.",
	-- ["{quest:5050} goes back to {npc:10778} in the {zone:1422}: keep it."] = "{quest:5050}, {zone:1422} bölgesindeki {npc:10778}'a geri gider: elinde tut.",
}
