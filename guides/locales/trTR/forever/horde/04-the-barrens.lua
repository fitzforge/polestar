-- Turkish (trTR): the guide forever/horde/04-the-barrens (forever/horde/04-the-barrens.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {area:1638} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore · {npc:3419} Apothecary Zamah
	["Fly to {area:1638} (without its flight path the arrow goes by {area:378} and {zone:1412}): two of its elders give quests worked on this guide's and the next guide's walks, and {npc:3419} takes Lydon's toxin."] = "{area:1638}'a uç (uçuş noktası yoksa ok {area:378} ve {zone:1412} üzerinden gider): oradaki yaşlılardan ikisi bu rehberin ve sonraki rehberin yürüyüşlerinde yapılan görevler verir, {npc:3419} da Lydon'un toksinini alır.",

	-- Step 2: Elder Rise
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:4046} stands on {area:1639}; {npc:3419} waits in the {area:2197} under {area:1640}."] = "",
	-- {npc:4046} Magatha Grimtotem · {npc:3419} Apothecary Zamah
	["{npc:4046}: for {npc:3419} below"] = "",

	-- Step 3: Elder Rise
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {quest:1064} Forsaken Aid · {npc:3419} Apothecary Zamah
	["{npc:4046} stands on {area:1639}; take {quest:1064} for {npc:3419} below."] = "",

	-- Step 4: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:2995} Tal
	["{npc:3419} stands in the {area:2197}, the caves under {area:1640}, west of {npc:2995}."] = "{npc:3419}, {area:1640} altındaki mağaralar olan {area:2197} içinde, {npc:2995}'ın batısında durur.",
	-- {quest:1065} Journey to Tarren Mill
	["{quest:1065}, handed in on 30-40/01-hillsbrad-foothills"] = "",

	-- Step 5: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {item:5638} Toxic Fogger · {object:19594} Venture Co. Copter Pad · {area:461} Windshear Crag
	["{npc:3419}: the {item:5638} goes on the {object:19594} at {area:461}, on this guide's Windshear trip"] = "{npc:3419}: {item:5638}, bu rehberin Windshear gezisinde {area:461} bölgesindeki {object:19594} üzerine konur",

	-- Step 6: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {quest:1086} The Flying Machine Airport · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["The toxin is already with {npc:3419}: take {quest:1086} from her in the {area:2197}, under {area:1640}."] = "Toksini {npc:3419}'a zaten teslim ettin: {area:1640} altındaki {area:2197} içinde ondan {quest:1086} görevini al.",

	-- Step 7: Thunder Bluff
	-- {npc:2995} Tal · {npc:3024} Tah Winterhoof · {npc:4721} Zangen Stonehoof
	["{npc:2995}, the wind rider master, stands on the central rise: take his flight path if you don't have it. {npc:3024} and {npc:4721} stand a short walk east of him."] = "Wind rider ustası {npc:2995} ortadaki yükseltide durur: uçuş noktası sende yoksa al. {npc:3024} ve {npc:4721} onun kısa bir yürüyüş doğusunda durur.",
	-- {npc:3024} Tah Winterhoof · {object:667362} Mirkweed · {area:464} Mirkfallon Lake
	["{npc:3024}: the {object:667362} grows in {area:464}, by Sun Rock"] = "{npc:3024}: {object:667362}, Sun Rock yakınındaki {area:464} gölünde yetişir",
	-- {npc:4721} Zangen Stonehoof · {zone:1440} Ashenvale
	["{npc:4721}: the phial comes from {zone:1440}, next guide"] = "{npc:4721}: şişe {zone:1440} bölgesinden gelir, sonraki rehberde",

	-- Step 8: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "{area:378}'ya uç",
	-- {area:378} Camp Taurajo · {npc:2995} Tal · {zone:1456} Thunder Bluff
	["Fly to {area:378}: {npc:2995} on {zone:1456}'s central rise, or the Crossroads' wind rider master if you start this guide there."] = "{area:378}'ya uç: {zone:1456}'ın ortadaki yükseltisinde {npc:2995}, ya da bu rehbere oradan başlıyorsan Crossroads'un wind rider ustası.",

	-- Step 9: Camp Taurajo
	-- {area:378} Camp Taurajo · {npc:3433} Tatternack Steelforge · {npc:3387} Jorn Skyseer · {npc:3430} Mangletooth
	["The flight lands at {area:378}'s wind rider master. {npc:3433} stands at the north edge of the camp, {npc:3387} and {npc:3430} (in the cage) in the middle."] = "Uçuş, {area:378} kampının wind rider ustasının yanına iner. {npc:3433} kampın kuzey kenarında, {npc:3387} ve {npc:3430} (kafeste) ortada durur.",
	-- {npc:3433} Tatternack Steelforge
	["{npc:3433}, at the north edge of the camp"] = "{npc:3433}, kampın kuzey kenarında",
	-- {npc:3430} Mangletooth
	["{npc:3430}, in the cage"] = "{npc:3430}, kafeste",

	-- Step 10: Grunt Logmar
	-- {npc:5911} Grunt Logmar · {npc:268623} Outraged Pillager
	-- plural, as words: Encroaching Soldiers = {npc:268622} Encroaching Soldier
	["{npc:5911} stands by the flight master. His {npc:268623} (23) is elite: grouping up is advised; the two Encroaching Soldiers are not."] = "{npc:5911} uçuş ustasının yanında durur. Onun istediği {npc:268623} (23) elittir: grup kurman önerilir; iki Encroaching Soldier elit değildir.",
	-- {npc:5911} Grunt Logmar · {npc:3341} Gann Stonespire
	["{npc:5911}: the soldiers and the pillager camp just east of {npc:3341}, on the way south"] = "{npc:5911}: askerler ve yağmacı, güneye giderken {npc:3341}'ın hemen doğusunda kamp kurmuş",

	-- Step 11: Field of Giants
	-- {quest:884} Owatanka · {npc:3387} Jorn Skyseer
	-- plural, as words: Silithid Swarmers = {npc:3252} Silithid Swarmer
	["Silithid Swarmers defend the mounds and release many tiny adds that interrupt spells, and damage shields such as Thorns kill those adds in one hit. If you cross paths with {quest:884} (24) among the thunder lizards on the way south, his Tailspike starts a quest for {npc:3387}."] = "",
	-- {item:5102} Owatanka's Tailspike
	["{item:5102}, if you meet him"] = "",

	-- Step 12: Barrens Kodos
	-- plural, as words: Barrens Kodos = {npc:3236} Barrens Kodo
	["Barrens Kodos"] = "",
	-- {area:390} Field of Giants · {item:4896} Kodo Liver
	-- plural, as words: Barrens Kodos = {npc:3236} Barrens Kodo · Greater Barrens Kodos = {npc:3235} Greater Barrens Kodo
	["Barrens Kodos (19-20) and Greater Barrens Kodos (24-25) graze just east of the {area:390}: kill one or two for the {item:4896}."] = "",

	-- Step 14: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo · {area:359} Bael Modan
	["{npc:5899}'s hut stands on the ridge above the quilboar watering hole, south of {area:378}, on the way to {area:359}."] = "{npc:5899}'ın kulübesi, {area:378} kampının güneyinde, {area:359} yolunda quilboar sulama yerinin üstündeki sırtta durur.",
	-- {npc:5899} Brine · {area:272} Tarren Mill
	["{npc:5899}: the red waterskin from {area:272}"] = "{npc:5899}: kırmızı su tulumu {area:272} kasabasından",

	-- Step 15: Brine
	-- {npc:5899} Brine · {zone:1440} Ashenvale
	["{npc:5899}: the blue waterskin is filled in {zone:1440}, next guide"] = "{npc:5899}: mavi su tulumu {zone:1440} bölgesinde doldurulur, sonraki rehberde",

	-- Step 16: Gann Stonespire
	-- {npc:3341} Gann Stonespire · {area:359} Bael Modan · {npc:14242} Sulhasa
	["{npc:3341} walks the road south toward {area:359}, between about 46,75 and 46,81: if he isn't at the arrow, follow the road until you meet him. {npc:14242} sits up in the tree just east of the road at 47.9,77.5."] = "{npc:3341}, yaklaşık 46,75 ile 46,81 arasında {area:359} yönüne giden yolda güneye doğru yürür: okun gösterdiği yerde değilse onunla karşılaşana kadar yolu takip et. {npc:14242}, yolun hemen doğusunda 47.9,77.5 noktasındaki ağacın tepesinde oturur.",
	-- {npc:3341} Gann Stonespire · {area:1701} Blackthorn Ridge
	["{npc:3341} walks around {area:1701}: look inside the circle on the map"] = "{npc:3341}, {area:1701} çevresinde dolaşır: haritadaki dairenin içine bak",
	-- {npc:14242} Sulhasa · {npc:3341} Gann Stonespire
	["{npc:14242}, up in the tree just east of {npc:3341}"] = "{npc:14242}, {npc:3341}'ın hemen doğusundaki ağacın tepesinde",

	-- Step 17: Wrongly Blamed, Justly Corrected
	-- {npc:14242} Sulhasa · {npc:268623} Outraged Pillager
	-- plural, as words: Encroaching Soldiers = {npc:268622} Encroaching Soldier
	["A few steps east of {npc:14242}'s tree, a small camp: two Encroaching Soldiers and the {npc:268623} for Logmar. The {npc:268623} is elite: grouping up is advised."] = "{npc:14242}'nın ağacının birkaç adım doğusunda küçük bir kamp var: iki Encroaching Soldier ve Logmar için {npc:268623}. {npc:268623} elittir: grup kurman önerilir.",

	-- Step 18: Blackthorn Ridge
	-- {area:1701} Blackthorn Ridge · {npc:3436} Kuz · {npc:3434} Nak · {npc:3435} Lok Orcbane · {npc:5859} Hagg Taurenbane · {quest:885} Washte Pawne · {npc:3387} Jorn Skyseer · {spell:1752} Sinister Strike
	-- plural, as words: Razormane Stalkers = {npc:3457} Razormane Stalker
	-- was: ["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are a few levels above you; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885}, a rare red wind serpent, flies over the ridge: its feather starts a quest.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "Gann'ın batısında {area:1701} Razormane'lerin elindedir. {npc:3436} doğu tarafında, {npc:3434} güneyde, {npc:3435} batı ucunda. Lok (25) ve Warfrenzy'ler (24-25) senden birkaç seviye yüksektir; nadir bir elit olan {npc:5859} bazen sırtta dolaşır: ona bulaşma. Pathfinder ve Stalker'lar Backstabber'ı, Seer'lar Wand'ı, Warfrenzy'ler War Shield'ı düşürür. Nadir, kırmızı bir rüzgâr yılanı olan {quest:885} sırtın üstünde uçar: tüyü bir görev başlatır.\nDikkat: Razormane Stalker'lar gizlilik içinde dolaşır ve {spell:1752} ile vurur, bu yüzden bir savaşa hiç uyarı vermeden katılabilirler."
	["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are around your level; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885} (25), a red wind serpent, sometimes flies over the ridge: its feather starts a quest for {npc:3387} if you cross paths with it.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "",
	-- {item:5103} Washte Pawne's Feather
	["{item:5103}, if you meet it"] = "",

	-- Step 19: Field to Clear
	-- {npc:3341} Gann Stonespire · {npc:3238} Stormhide
	-- plural, as words: Hecklefang Stalkers = {npc:4128} Hecklefang Stalker · Qiraji Lieutenants = {npc:15806} Qiraji Lieutenant
	["On the way back east to {npc:3341}: Hecklefang Stalkers and {npc:3238} lizards roam the plain between the ridge and his camp. Careful: Qiraji Lieutenants (28, elite) sometimes stand on that plain: give them a wide berth."] = "Doğuya, {npc:3341}'a dönerken: sırt ile onun kampı arasındaki düzlükte Hecklefang Stalker'lar ve {npc:3238} kertenkeleleri dolaşır. Dikkat: o düzlükte bazen Qiraji Lieutenant'lar (28, elit) durur: onlardan uzak dur.",
	-- {npc:4128} Hecklefang Stalker · {area:1156} Southern Barrens
	["{npc:4128} walks around {area:1156}: look inside the circle on the map"] = "{npc:4128}, {area:1156} çevresinde dolaşır: haritadaki dairenin içine bak",

	-- Step 20: Chen's Empty Keg: Stormhides and Thunderhawks
	-- {quest:822} Chen's Empty Keg
	-- plural, as words: Stormhides = {npc:3238} Stormhide
	["{quest:822}: Stormhides and Thunderhawks"] = "",
	-- {area:1701} Blackthorn Ridge · {npc:3341} Gann Stonespire · {item:4897} Thunderhawk Saliva Gland
	-- plural, as words: Stormhides = {npc:3238} Stormhide · Greater Thunderhawks = {npc:3249} Greater Thunderhawk · Lightning Glands = {item:4898} Lightning Gland
	["Stormhides (22-23) and Greater Thunderhawks (23-24) share the same plain between {area:1701} and {npc:3341}: finish the Lightning Glands and {item:4897} here."] = "",

	-- Step 21: Bael Modan
	-- {area:359} Bael Modan · {npc:3392} Prospector Khazgorm
	["South of Gann, the Bael'dun dwarves dig at {area:359}. Excavators and Foremen work the pit; {npc:3392} (26) carries the journal: pull him alone.\nCareful: Excavators (level 21-22) and Foremen (level 22-23) run off for help once they fall to 15% health, so more dwarves can join the fight."] = "Gann'ın güneyinde Bael'dun cüceleri {area:359} alanında kazı yapar. Excavator ve Foreman'lar çukurda çalışır; günlük {npc:3392} (26) üzerindedir: onu tek başına çek.\nDikkat: Excavator'lar (seviye 21-22) ve Foreman'lar (seviye 22-23) canları %15'e düşünce yardım çağırmak için kaçar, bu yüzden savaşa daha fazla cüce katılabilir.",
	-- {npc:3375} Bael'dun Foreman · {area:359} Bael Modan
	["{npc:3375} walks around {area:359}: look inside the circle on the map"] = "{npc:3375}, {area:359} çevresinde dolaşır: haritadaki dairenin içine bak",

	-- Step 22: Gann Stonespire
	-- {npc:14242} Sulhasa · {npc:3341} Gann Stonespire
	["{npc:14242}, in the tree just east of {npc:3341}"] = "",

	-- Step 23: Bael'dun fortress
	["Bael'dun fortress"] = "Bael'dun kalesi",
	-- {npc:3414} General Twinbraid
	-- plural, as words: Bael'dun Soldiers = {npc:3376} Bael'dun Soldier
	["Stay on the outer western ramparts of Bael'dun fortress, where Bael'dun Soldiers (23-24) and Riflemen (24-25) drop all three items. Keep out of the central hall and bottom floor, where {npc:3414} (30) and his Officers stand.\nCareful: Riflemen (level 24-25) Shoot from 5-30 yd, so nearby ones can join a fight from range."] = "",

	-- Step 25: The flying machine
	["The flying machine"] = "Uçan makine",
	-- {item:5021} Explosive Stick of Gann
	["The {item:5021} destroys the dwarves' flying machine, on its platform inside the dig site."] = "{item:5021}, cücelerin kazı alanının içinde, platformunda duran uçan makinelerini yok eder.",

	-- Step 27: To Camp Taurajo
	-- {area:378} Camp Taurajo
	["To {area:378}"] = "{area:378} kampına",
	-- {area:378} Camp Taurajo
	["North up the road to {area:378}: your hearthstone takes you there if it is ready."] = "Yoldan kuzeye, {area:378} kampına git: Hearthstone hazırsa seni oraya götürür.",

	-- Step 32: Grunt Logmar
	-- {npc:5911} Grunt Logmar
	["{npc:5911}, beside the flight master"] = "{npc:5911}, uçuş ustasının yanında",

	-- Step 33: Fly to Crossroads
	["Fly to Crossroads"] = "Crossroads'a uç",
	-- {area:378} Camp Taurajo
	["{area:378} flight master"] = "{area:378} uçuş ustası",

	-- Step 34: The Crossroads
	-- {npc:3429} Thork
	["{npc:3429}, at the top of the tower"] = "{npc:3429}, kulenin tepesinde",
	-- {npc:3428} Korran
	["{npc:3428}, west of the north gate"] = "{npc:3428}, kuzey kapısının batısında",

	-- Step 35: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "{area:392}'e uç",
	["Crossroads flight master"] = "Crossroads uçuş ustası",

	-- Step 36: Sputtervalve
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442} stands beside the flight master you land at. His new orders go back to {npc:4201} on the {area:1076}, later in this guide."] = "{npc:3442}, indiğin uçuş ustasının yanında durur. Yeni emirlerini bu rehberin ilerleyen kısmında {area:1076} üzerindeki {npc:4201}'e götüreceksin.",
	-- {npc:3442} Sputtervalve · {quest:1094} Further Instructions · {npc:4201} Ziz Fizziks
	["{npc:3442}: {quest:1094}, from {npc:4201}"] = "{npc:3442}: {quest:1094}, {npc:4201}'den",
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442}: for {npc:4201}, on the way up the {area:1076}"] = "{npc:3442}: {area:1076} yokuşunda yukarı çıkarken {npc:4201} için",

	-- Step 37: Sputtervalve
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442} stands beside the flight master. His new orders go back to {npc:4201} on the {area:1076}, later in this guide."] = "{npc:3442}, uçuş ustasının yanında durur. Yeni emirlerini bu rehberin ilerleyen kısmında {area:1076} üzerindeki {npc:4201}'e götüreceksin.",

	-- Step 38: Brewmaster Drohn
	-- {npc:3292} Brewmaster Drohn · {area:392} Ratchet
	["{npc:3292} stands beside the inn in {area:392}, a short walk west of the flight master."] = "",

	-- Step 39: Mebok Mizzyrix: Deepmoss Spider Eggs
	-- {npc:3446} Mebok Mizzyrix · {npc:3442} Sputtervalve
	["{npc:3446} stands beside the WANTED poster, a few steps from {npc:3442}."] = "",

	-- Step 40: Mebok Mizzyrix
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix
	["{area:718} quests still in your log: {npc:3446} stands beside the WANTED poster, Bigglefuzz on the dock by the flight master."] = "Görev günlüğünde hâlâ {area:718} görevleri varsa: {npc:3446} WANTED ilanının yanında, Bigglefuzz uçuş ustasının yanındaki iskelede durur.",

	-- Step 41: Crane Operator Bigglefuzz
	-- {npc:3665} Crane Operator Bigglefuzz
	["{npc:3665}, on the dock"] = "{npc:3665}, iskelede",

	-- Step 42: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak
	["Follow the road west past Regthar's bunkers: {npc:4049} camps beside it at the edge of Stonetalon."] = "Regthar'ın sığınaklarını geçerek yolu batıya takip et: {npc:4049}, Stonetalon'un kenarında yolun yanında kamp kurmuş.",
	-- {npc:4049} Seereth Stonebreak · {npc:4074} XT:9 · {npc:4073} XT:4 · {npc:4201} Ziz Fizziks
	["{npc:4049}: {npc:4074} and {npc:4073} roam east of {npc:4201}, on the way back down from Sun Rock"] = "{npc:4049}: {npc:4074} ve {npc:4073}, Sun Rock'tan aşağı dönerken {npc:4201}'in doğusunda dolaşır",

	-- Step 43: The road west
	["The road west"] = "Batıya giden yol",
	-- {npc:4049} Seereth Stonebreak
	["The road west past {npc:4049}'s camp"] = "{npc:4049}'in kampını geçip batıya giden yol",

	-- Step 44: Malaka'jin
	-- {npc:4049} Seereth Stonebreak · {npc:3995} Witch Doctor Jin'Zil · {area:2539} Malaka'jin · {area:1076} Webwinder Path
	["Follow the road on west past {npc:4049}'s camp into Stonetalon: {npc:3995} waits below ground in {area:2539}, at the foot of the {area:1076}."] = "Yolu batıya, {npc:4049}'in kampını geçerek Stonetalon'a doğru takip et: {npc:3995}, {area:1076} yolunun eteğinde, {area:2539} köyünde yer altında bekler.",
	-- {npc:3995} Witch Doctor Jin'Zil
	["{npc:3995}, below ground"] = "{npc:3995}, yer altında",

	-- Step 45: Ziz Fizziks
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:461} Windshear Crag · {npc:3442} Sputtervalve
	["Up the {area:1076} to {npc:4201}' hut, where the road forks east to {area:461}: {npc:3442}'s orders are for him."] = "{area:1076} yolundan yukarı, yolun doğuya {area:461} yönüne ayrıldığı yerdeki {npc:4201}'in kulübesine çık: {npc:3442}'ın emirleri onun için.",
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, içeride",
	-- {npc:4201} Ziz Fizziks · {npc:4202} Gerenzo Wrenchwhistle · {area:461} Windshear Crag
	["{npc:4201}: {npc:4202}, at the top of the Venture Co. tower on {area:461}"] = "{npc:4201}: {npc:4202}, {area:461} bölgesindeki Venture Co. kulesinin tepesinde",
	-- {npc:4202} Gerenzo Wrenchwhistle · {npc:4049} Seereth Stonebreak · {area:461} Windshear Crag
	["Keep {npc:4202} (27) and {npc:4049}'s robots: {area:461} comes in one trip on the way back down from Sun Rock."] = "{npc:4202} (27) ve {npc:4049}'in robotlarını sonraya bırak: {area:461} bölgesini Sun Rock'tan aşağı dönerken tek seferde halledersin.",

	-- Step 46: Sun Rock Retreat
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:460} Sun Rock Retreat
	["On up the {area:1076} from {npc:4201}' hut to {area:460}."] = "{npc:4201}'in kulübesinden {area:1076} yolunu yukarı, {area:460}'e devam et.",
	-- {npc:11862} Tsunaman · {npc:12736} Je'neu Sancrea
	["{npc:11862}: {npc:12736} at Zoram'gar, next guide"] = "{npc:11862}: Zoram'gar'daki {npc:12736}, sonraki rehberde",
	-- {npc:11860} Maggran Earthbinder · {area:1718} Great Lift · {zone:1441} Thousand Needles
	["{npc:11860}: Grish is at the {area:1718}, on the next guide's way into {zone:1441}"] = "{npc:11860}: Grish, sonraki rehberin {zone:1441} bölgesine giriş yolunda, {area:1718} yanında",
	-- {npc:11860} Maggran Earthbinder
	-- plural, as words: Glittering Sunstones = {item:277936} Glittering Sunstone
	["{npc:11860}: Glittering Sunstones from the Bloodfury harpies"] = "{npc:11860}: Glittering Sunstone'lar Bloodfury harpilerinden",
	-- {npc:4198} Braelyn Firehand
	["{npc:4198}, outside the gate"] = "{npc:4198}, kapının dışında",

	-- Step 47: Tammra Windfield
	-- {npc:11864} Tammra Windfield
	["{npc:11864} stands by the bonfire inside Sun Rock: Makaba's news that Kaya is alive is for her."] = "{npc:11864}, Sun Rock'ın içindeki büyük ateşin yanında durur: Makaba'nın, Kaya'nın yaşadığına dair haberi onun için.",

	-- Step 48: Gaea Seeds
	-- plural, as words: Gaea Seeds = {item:16205} Gaea Seed
	["Gaea Seeds"] = "Gaea Seeds",
	-- {area:464} Mirkfallon Lake
	-- plural, as words: Gaea Seeds = {item:16205} Gaea Seed
	["The Gaea Seeds lie in the grass around the southern shore of {area:464}, north of Sun Rock.\nCareful: Pridewings around the lake can aggro as a linked group."] = "Gaea Seeds, Sun Rock'ın kuzeyindeki {area:464} gölünün güney kıyısında çimenlerin arasında durur.\nDikkat: gölün çevresindeki Pridewing'ler bağlı bir grup olarak saldırabilir.",

	-- Step 49: Mirkweed
	-- {object:667362} Mirkweed · {area:464} Mirkfallon Lake
	-- plural, as words: Dried Mirkweed Piles = {object:667364} Dried Mirkweed Pile
	["The {object:667362} grows on the bottom of {area:464}, off the same southern shore: dive to the plants and the Dried Mirkweed Piles; both give pods. Watch your breath."] = "{object:667362}, aynı güney kıyının açıklarında {area:464} gölünün dibinde yetişir: bitkilere ve Dried Mirkweed Pile'lara dal; ikisi de kapsül verir. Nefesine dikkat et.",

	-- Step 50: Stonetalon Mountains: kill these as you meet them
	-- {zone:1442} Stonetalon Mountains
	["{zone:1442}: kill these as you meet them"] = "{zone:1442}: karşılaştıkça bunları öldür",
	-- {area:467} Stonetalon Peak
	-- plural, as words: Antlered Coursers = {npc:4018} Antlered Courser · Sap Beasts = {npc:4020} Sap Beast · Twilight Runners = {npc:4067} Twilight Runner · Fey Dragons = {npc:4016} Fey Dragon
	["Follow the road north toward {area:467}. Antlered Coursers graze along the way; the Sap Beasts, Twilight Runners and Fey Dragons roam the woods below the Peak, and the Cenarion druids hold the grove there."] = "Yolu kuzeye, {area:467} yönünde takip et. Yol boyunca Antlered Courser'lar otlar; Sap Beast, Twilight Runner ve Fey Dragon'lar zirvenin altındaki ormanda dolaşır, oradaki koruluk da Cenarion druidlerinin elindedir.",

	-- Step 52: Braelyn Firehand: Ordanus
	-- {npc:4273} Keeper Ordanus · {area:426} Raynewood Retreat
	["{npc:4273} (29) stands at the top of the tower in {area:426} alongside several level 25-27 Cenarion guards that pull together: grouping up is advised. Skip it if you are alone."] = "",
	-- {npc:4198} Braelyn Firehand · {npc:4273} Keeper Ordanus · {area:426} Raynewood Retreat · {zone:1440} Ashenvale
	["{npc:4198}: {npc:4273} waits at {area:426} in {zone:1440}, next guide"] = "",

	-- Step 53: The Charred Vale: kill these as you meet them
	-- {area:465} The Charred Vale
	["{area:465}: kill these as you meet them"] = "{area:465}: karşılaştıkça bunları öldür",
	-- {area:465} The Charred Vale · {item:16312} Incendrites
	-- plural, as words: Burning Destroyers = {npc:4038} Burning Destroyer · Scorched Basilisks = {npc:4041} Scorched Basilisk
	["{area:465} is south-west of Sun Rock, and its fire elementals drop {item:16312}. Bloodfury Harpies and Ambushers nest on the north side, Slayers and Roguefeathers to the south. Careful: Burning Destroyers, Scorched Basilisks and Bloodfury Storm Witches are level 27, and the valley floor is crowded."] = "{area:465}, Sun Rock'ın güneybatısında; ateş elementalleri {item:16312} düşürür. Bloodfury Harpy ve Ambusher'lar kuzey tarafta, Slayer ve Roguefeather'lar güneyde yuva yapar. Dikkat: Burning Destroyer, Scorched Basilisk ve Bloodfury Storm Witch'ler 27. seviyedir ve vadi tabanı kalabalıktır.",
	-- {item:277936} Glittering Sunstone
	["{item:277936}, from any Bloodfury harpy"] = "{item:277936}, herhangi bir Bloodfury harpisinden",
	-- plural, as words: Gaea Dirt Mounds = {object:177929} Gaea Dirt Mound
	["Gaea Dirt Mounds"] = "Gaea Dirt Mounds",

	-- Step 54: Sun Rock Retreat
	-- {npc:11861} Mor'rogal · {npc:11862} Tsunaman
	["{npc:11861}, beside {npc:11862}"] = "{npc:11861}, {npc:11862}'ın yanında",
	-- {npc:11862} Tsunaman
	["{npc:11862}, up on the ledge"] = "{npc:11862}, yukarıdaki çıkıntıda",

	-- Step 55: Shredding Machines
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:461} Windshear Crag · {npc:4074} XT:9 · {npc:4073} XT:4
	["Back down the {area:1076} to {npc:4201}' hut, then east along the road toward {area:461}: {npc:4074} patrols the road just east of the fork, {npc:4073} the slopes further north-east below the crag. Both are lone shredder robots; they roam, so follow the road until you meet them."] = "{area:1076} yolundan {npc:4201}'in kulübesine geri in, sonra yol boyunca doğuya, {area:461} yönüne git: {npc:4074} yol ayrımının hemen doğusunda yolda devriye gezer, {npc:4073} ise daha kuzeydoğuda, kayalığın altındaki yamaçlarda. İkisi de tek başına dolaşan shredder robotlarıdır; gezindikleri için onlarla karşılaşana kadar yolu takip et.",

	-- Step 56: Gerenzo Wrenchwhistle
	-- {area:461} Windshear Crag · {npc:4073} XT:4 · {quest:1096} Gerenzo Wrenchwhistle
	["On east to {area:461}, past where {npc:4073} roams: {quest:1096} (27) stands at the top of the Venture Co. tower. Clear the Venture Co. on the way up. His Mechanical Arm is for Ziz."] = "{npc:4073} robotunun dolaştığı yeri geçerek doğuya, {area:461} bölgesine devam et: {quest:1096} (27) Venture Co. kulesinin tepesinde durur. Yukarı çıkarken Venture Co. adamlarını temizle. Mechanical Arm'ı Ziz için.",
	-- {item:5736} Gerenzo's Mechanical Arm · {quest:1096} Gerenzo Wrenchwhistle
	["{item:5736}, from {quest:1096}"] = "{item:5736}, {quest:1096}'dan",

	-- Step 57: The Flying Machine Airport
	-- {zone:1456} Thunder Bluff
	["Zamah takes the fogger back at the next guide's {zone:1456} stop."] = "Zamah sis makinesini bir sonraki rehberin {zone:1456} durağında geri alır.",
	-- {item:5638} Toxic Fogger · {object:19594} Venture Co. Copter Pad
	["Place the {item:5638} on the {object:19594}"] = "{item:5638} eşyasını {object:19594} üzerine yerleştir",

	-- Step 58: Ziz Fizziks
	-- {npc:4201} Ziz Fizziks · {area:2539} Malaka'jin
	["Back west to {npc:4201}' hut, on the way down to {area:2539}."] = "{area:2539} köyüne inerken yol üstünde, batıya, {npc:4201}'in kulübesine dön.",

	-- Step 59: Malaka'jin
	-- {area:1076} Webwinder Path · {area:2539} Malaka'jin
	["On down the {area:1076} to {area:2539}."] = "{area:1076} yolundan aşağı, {area:2539} köyüne devam et.",

	-- Step 60: Seereth Stonebreak
	-- {area:2539} Malaka'jin · {npc:4049} Seereth Stonebreak
	["East along the road from {area:2539} to {npc:4049}'s camp."] = "{area:2539} köyünden yol boyunca doğuya, {npc:4049}'in kampına git.",

	-- Step 61: Fly to Ratchet
	-- {area:378} Camp Taurajo · {area:392} Ratchet · {quest:873} Isha Awak
	["East along the road to the Crossroads (or hearth to {area:378}) and fly to {area:392}: {quest:873} (27) is on-level now."] = "",

	-- Step 62: Merchant Coast
	-- {quest:874} Mahren Skyseer · {area:392} Ratchet
	["{quest:874} camps on the shore south of {area:392}'s flight master."] = "",

	-- Step 63: Isha Awak
	-- {quest:873} Isha Awak · {area:391} Merchant Coast · {npc:3388} Mahren Skyseer
	-- was: ["{quest:873}, a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "Büyük bir threshadon olan {quest:873}, {npc:3388}'in doğusunda, {area:391} kıyısının açıklarındaki sığ sularda yüzer."
	["{quest:873} (level 27), a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "",

	-- Step 64: The Tidus Stair
	-- {area:2897} Zoram'gar Outpost · {area:392} Ratchet
	["The next guide flies to {area:2897} from {area:392}'s flight master."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Silithid Swarmers defend the mounds and release many tiny adds that interrupt spells, and damage shields such as Thorns kill those adds in one hit."] = "Silithid Swarmer'lar höyükleri korur ve büyüleri kesen bir sürü minik ek yaratık salar; Thorns gibi hasar kalkanları bu minikleri tek vuruşta öldürür.",
	-- ["The Bael'dun Soldiers, Riflemen and Officers guard the fortress on the east side of the dig; all three items drop from them. {npc:3414} (30) and his Officers stand on the bottom floor: work the soldiers and riflemen on the upper levels and keep away from him.\nCareful: Riflemen (level 24-25) Shoot from 5-30 yd, so nearby ones can join a fight from range."] = "Bael'dun Soldier, Rifleman ve Officer'lar kazının doğu tarafındaki kaleyi korur; üç eşyanın üçü de onlardan düşer. {npc:3414} (30) ve Officer'ları en alt katta durur: üst katlardaki askerlerle ve tüfekçilerle uğraş, ondan uzak dur.\nDikkat: Rifleman'lar (seviye 24-25) 5-30 yd mesafeden Shoot kullanır, bu yüzden yakındakiler savaşa uzaktan katılabilir.",
	-- ["The next guide flies to {area:2897}: hearth to {area:378} if your hearthstone is ready, or walk on east to the Crossroads' flight master."] = "Sonraki rehber {area:2897} karakoluna uçar: Hearthstone hazırsa {area:378} kampına dön, değilse doğuya, Crossroads'un uçuş ustasına yürü.",
	-- ["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are a few levels above you; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885}, a rare red wind serpent, flies over the ridge: its feather starts a quest.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "Gann'ın batısında {area:1701} Razormane'lerin elindedir. {npc:3436} doğu tarafında, {npc:3434} güneyde, {npc:3435} batı ucunda. Lok (25) ve Warfrenzy'ler (24-25) senden birkaç seviye yüksektir; nadir bir elit olan {npc:5859} bazen sırtta dolaşır: ona bulaşma. Pathfinder ve Stalker'lar Backstabber'ı, Seer'lar Wand'ı, Warfrenzy'ler War Shield'ı düşürür. Nadir, kırmızı bir rüzgâr yılanı olan {quest:885} sırtın üstünde uçar: tüyü bir görev başlatır.\nDikkat: Razormane Stalker'lar gizlilik içinde dolaşır ve {spell:1752} ile vurur, bu yüzden bir savaşa hiç uyarı vermeden katılabilirler.",
	-- ["{npc:4198}'s next quest, Ordanus, is on the Alliance side of {zone:1440}. Skip it."] = "{npc:4198}'in sonraki görevi Ordanus, {zone:1440} bölgesinin Alliance tarafında. Atla.",
	-- ["{quest:873}, a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "Büyük bir threshadon olan {quest:873}, {npc:3388}'in doğusunda, {area:391} kıyısının açıklarındaki sığ sularda yüzer.",
	-- ["{quest:874} camps on the shore just north of {area:392}'s flight master."] = "{quest:874}, {area:392}'in uçuş ustasının hemen kuzeyinde, kıyıda kamp kurmuş.",
}
