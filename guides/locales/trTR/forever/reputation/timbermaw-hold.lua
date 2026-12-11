-- Turkish (trTR): the guide forever/reputation/timbermaw-hold (forever/reputation/timbermaw-hold.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Timbermaw Hold Reputation"] = "Timbermaw Hold itibarı",
	["Safe passage through the tunnels, agility enchants and furbolg recipes; the trinket at Exalted."] = "Tünellerden güvenli geçiş, Agility enchant'ları ve furbolg tarifleri; Exalted'da trinket.",
	["Recipes for Leatherworkers, Tailors, Enchanters and Alchemists from Friendly to Revered"] = "Friendly'den Revered'a Leatherworking, Tailoring, Enchanting ve Alchemy tarifleri",

	-- Step 1: Grazle
	-- {faction:576} Timbermaw Hold · {npc:11554} Grazle · {npc:15395} Nafien · {npc:11556} Salfa · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["{faction:576} starts at Hostile (2,500 of 3,000), so its furbolgs attack you in their tunnels; {npc:11554}, {npc:15395} and {npc:11556} talk to everyone. {npc:11554} waits by the road in the south of {zone:1448}, near the {area:2479}. Every Deadwood and Winterfall furbolg you kill gives 5 reputation up to the last point of Honored, so the quests below pay twice. The Legacy perk Diplomat adds up to 10% to every gain."] = "{faction:576} Hostile'da başlar (2.500/3.000), bu yüzden furbolg'ları tünellerinde sana saldırır; {npc:11554}, {npc:15395} ve {npc:11556} ise herkesle konuşur. {npc:11554}, {zone:1448} bölgesinin güneyinde, {area:2479} yakınında yol kenarında bekler. Öldürdüğün her Deadwood ve Winterfall furbolg'u Honored'ın son puanına kadar 5 itibar verir; yani aşağıdaki görevler sana iki kez kazandırır. Legacy avantajı Diplomat her kazanca %10'a kadar ekler.",

	-- Step 2: Deadwood Village
	-- {zone:1448} Felwood · {item:21377} Deadwood Headdress Feather · {npc:9464} Overlord Ror · {npc:14342} Ragepaw
	["The Deadwood furbolgs (level 48-50) hold the village at the south end of {zone:1448}. Keep every {item:21377}: they are worth 10 reputation each later and never stop counting. {npc:9464} (15 reputation) and the rare {npc:14342} (25) live here and count until Exalted. Forever pays quests in full at any level; in Classic grey mobs gave about a fifth, about 1 a kill for these furbolgs at 60. Do it while leveling if you can."] = "Deadwood furbolg'ları (48-50. seviye) {zone:1448} bölgesinin güney ucundaki köyü tutar. Her {item:21377} eşyasını sakla: sonra her biri 10 itibar eder ve hiçbir zaman itibar vermeyi bırakmaz. {npc:9464} (15 itibar) ve nadir {npc:14342} (25) burada yaşar ve Exalted'a kadar sayılır. Forever görevleri her seviyede tam öder; Classic'te gri yaratıklar yaklaşık beşte bir verirdi, 60. seviyede bu furbolg'lar için öldürme başına yaklaşık 1. Yapabiliyorsan seviye atlarken yap.",
	-- {npc:14342} Ragepaw
	["{npc:14342}, rare"] = "{npc:14342}, nadir",

	-- Step 3: Back to Grazle
	-- {npc:11554} Grazle
	["Back to {npc:11554}"] = "{npc:11554}'a dön",

	-- Step 4: Nafien
	-- {npc:15395} Nafien · {zone:1448} Felwood
	["{npc:15395} stands at the {zone:1448} mouth of the Timbermaw tunnel, at the top of the road in the north of {zone:1448}."] = "{npc:15395}, Timbermaw tünelinin {zone:1448} tarafındaki ağzında, {zone:1448} bölgesinin kuzeyindeki yolun tepesinde durur.",

	-- Step 5: Felpaw Village
	-- {npc:9462} Chieftain Bloodmaw
	-- plural, as words: Deadwood Avengers = {npc:7157} Deadwood Avenger
	["The northern Deadwood camp just south of the tunnel, its Deadwood Avengers up to level 55. They drop feathers about half the time: the best feather spot. {npc:9462} (up to level 56) gives 15 until Exalted. At 53 pull them one at a time."] = "Tünelin hemen güneyindeki kuzey Deadwood kampı; Deadwood Avenger'ları 55. seviyeye kadar çıkar. Yaklaşık yarı yarıya tüy düşürürler: en iyi tüy yeri burası. {npc:9462} (56. seviyeye kadar) Exalted'a kadar 15 verir. 53. seviyedeysen onları tek tek pull'la.",

	-- Step 6: Back to Nafien
	-- {npc:15395} Nafien
	["Back to {npc:15395}"] = "{npc:15395}'e dön",
	-- {quest:8460} Timbermaw Ally
	["These quests and their kills bring you just past Unfriendly (500 from the start). If {quest:8460} paid you less (at level 60 in Classic: 30), kill about 40 more northern Deadwood. From Unfriendly the Timbermaw in the tunnel leave you alone."] = "Bu görevler ve öldürmeleri seni Unfriendly'nin hemen ötesine taşır (başlangıçtan 500). {quest:8460} görevi sana daha az verdiyse (Classic'te 60. seviyede: 30), yaklaşık 40 kuzey Deadwood'u daha öldür. Unfriendly'den itibaren tüneldeki Timbermaw'lar sana dokunmaz.",

	-- Step 7: Salfa
	-- {zone:1452} Winterspring · {npc:11556} Salfa
	["Walk through the tunnel to its {zone:1452} mouth; {npc:11556} stands just outside. Do not attack any Timbermaw: each one costs 25 reputation."] = "Tünelden geçip {zone:1452} tarafındaki ağzına yürü; {npc:11556} hemen dışarıda durur. Hiçbir Timbermaw'a saldırma: her biri 25 itibara mal olur.",

	-- Step 8: Unfriendly to Neutral
	["Unfriendly to Neutral"] = "Unfriendly'den Neutral'a",
	-- {quest:8464} Winterfall Activity · {zone:1448} Felwood · {area:2246} Frostfire Hot Springs · {area:2243} Timbermaw Post · {npc:11556} Salfa · {area:2244} Winterfall Village · {item:21383} Winterfall Spirit Beads
	-- was: ["Unfriendly to Neutral is 3,000: about 570 more kills after these quests ({quest:8464}'s 150 comes later, at 58). Three camps: the northern Deadwood by the {zone:1448} mouth of the tunnel; the Winterfall camps around {area:2246} and {area:2243}, just south and south-east of {npc:11556} (Pathfinders give 6 a kill, Den Watchers and Totemics 5, the shortest walk to a turn-in); and {area:2244} in the east. Pick the least crowded. Keep all feathers and beads."] = "Unfriendly'den Neutral'a 3.000: bu görevlerden sonra yaklaşık 570 öldürme daha ({quest:8464} görevinin 150'si daha sonra, 58. seviyede gelir). Üç kamp var: tünelin {zone:1448} ağzındaki kuzey Deadwood'lar; {npc:11556}'nın hemen güneyi ve güneydoğusunda, {area:2246} ve {area:2243} çevresindeki Winterfall kampları (Pathfinder'lar öldürme başına 6, Den Watcher ve Totemic'ler 5 verir; teslime en kısa yürüyüş burası); ve doğudaki {area:2244}. En az kalabalık olanı seç. Tüm tüyleri ve boncukları sakla."
	["Unfriendly to Neutral is 3,000: about 570 more kills after these quests ({quest:8464}'s 150 comes later, at 58). Three camps: the northern Deadwood by the {zone:1448} mouth of the tunnel; the Winterfall camps around {area:2246} and {area:2243}, just south and south-east of {npc:11556} (Pathfinders give 6 a kill, Den Watchers and Totemics 5, the shortest walk to a turn-in); and {area:2244} in the east. Pick the least crowded. Keep all feathers; {item:21383} do not drop until {quest:8464} is handed in."] = "",
	-- plural, as words: Deadwood Headdress Feathers = {item:21377} Deadwood Headdress Feather
	["Deadwood Headdress Feathers: keep them"] = "Deadwood Headdress Feather'lar: sakla",
	-- {area:2246} Frostfire Hot Springs
	-- plural, as words: Winterfall Pathfinders = {npc:7442} Winterfall Pathfinder
	["Winterfall Pathfinders, {area:2246}"] = "Winterfall Pathfinder'lar, {area:2246}",

	-- Step 9: Deadwood Ritual Totem
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {zone:1448} Felwood
	-- plural, as words: Mana Potions = {item:3827} Mana Potion
	["The northern Deadwood rarely drop a {quest:8470} (about 3%). From Neutral, {npc:11558} takes it in the tunnel, on the {zone:1448} side: 150 reputation and two Major Healing and Mana Potions."] = "Kuzey Deadwood'lar nadiren bir {quest:8470} düşürür (yaklaşık %3). Neutral'dan itibaren {npc:11558} bunu tünelde, {zone:1448} tarafında alır: 150 itibar ve iki Major Healing ve Mana Potion.",

	-- Step 10: Kernda: the Deadwood totem
	-- {npc:11558} Kernda
	["{npc:11558}: the Deadwood totem"] = "{npc:11558}: Deadwood totemi",

	-- Step 11: Winterfall Ritual Totem
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda
	-- plural, as words: Mana Potions = {item:3827} Mana Potion
	["The Winterfall furbolgs rarely drop a {quest:8471} (3-4%). {npc:11558} takes it in the tunnel too: 150 reputation and three Major Healing and Mana Potions."] = "Winterfall furbolg'ları nadiren bir {quest:8471} düşürür (%3-4). {npc:11558} bunu da tünelde alır: 150 itibar ve üç Major Healing ve Mana Potion.",

	-- Step 12: Kernda: the Winterfall totem
	-- {npc:11558} Kernda
	["{npc:11558}: the Winterfall totem"] = "{npc:11558}: Winterfall totemi",

	-- Step 13: To Azshara
	-- {zone:1447} Azshara
	["To {zone:1447}"] = "{zone:1447} bölgesine",
	-- {area:1225} Ursolan · {zone:1447} Azshara · {npc:11555} Gorn One Eye · {faction:576} Timbermaw Hold · {area:1237} Valormok · {area:3137} Talrendis Point · {npc:235903} Ekkal
	["Neutral opens {area:1225}, the camp of the Blackmaw furbolgs in northern {zone:1447}: their quests and {npc:11555}'s in {faction:576} are levels 53-55, about 50,000 experience below level 60, all outdoors. Below Neutral the Blackmaw attack you. The nearest flight masters are {area:1237} (Horde) and {area:3137} (Alliance); {npc:235903} camps by the road between them and {area:1225}."] = "Neutral, {zone:1447} bölgesinin kuzeyindeki Blackmaw furbolg'larının kampı {area:1225}'ı açar: onların görevleri ve {faction:576} içindeki {npc:11555}'ın görevleri 53-55. seviyelerdedir, 60. seviyenin altında yaklaşık 50.000 XP verir ve hepsi açık alandadır. Neutral'ın altındayken Blackmaw sana saldırır. En yakın uçuş ustaları {area:1237} (Horde) ve {area:3137} (Alliance); {npc:235903} bunlarla {area:1225} arasındaki yolun kenarında kamp kurmuştur.",
	-- {npc:235903} Ekkal
	["{npc:235903}'s camp"] = "{npc:235903}'ın kampı",

	-- Step 14: Ekkal
	-- {npc:235903} Ekkal · {zone:1447} Azshara · {area:1219} Legashi Encampment
	-- plural, as words: Legashi Satyrs = {npc:6200} Legashi Satyr
	["{npc:235903} camps by the road in the middle of {zone:1447}. His satyrs come first: the Legashi Satyrs, Rogues and Hellcallers (51-53) of the {area:1219}, north-east of him."] = "{npc:235903}, {zone:1447} bölgesinin ortasında, yolun kenarında kamp kurmuştur. İlk iş satyr'lar: onun kuzeydoğusundaki {area:1219} kampının Legashi Satyr, Rogue ve Hellcaller'ları (51-53).",

	-- Step 15: The Legashi Encampment
	-- {area:1219} Legashi Encampment
	["The {area:1219}"] = "{area:1219}",

	-- Step 18: Ursolan
	-- {area:1225} Ursolan · {npc:235909} Furze · {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["Ride north up the road to {area:1225}. {npc:235909} sits on the camp's south-east side; {npc:236573} and {npc:235906} stand together on its west side."] = "Yol boyunca kuzeye, {area:1225}'a git. {npc:235909} kampın güneydoğu tarafında oturur; {npc:236573} ve {npc:235906} kampın batı tarafında birlikte durur.",

	-- Step 19: The Legashi Cauldron
	-- {object:506307} Legashi Cauldron
	["The {object:506307}"] = "{object:506307}",
	-- {area:1219} Legashi Encampment
	["Ride east to the {area:1219}: the satyrs' cauldron stands in the middle of their camp."] = "Doğuya, {area:1219} kampına git: satyr'ların kazanı kamplarının ortasında durur.",

	-- Step 20: The Legashi Encampment
	["Any of the encampment's satyrs may carry the recipe."] = "Kamptaki satyr'ların herhangi birinde tarif çıkabilir.",

	-- Step 22: Satyrweed
	-- plural, as words: Satyrweed Brambles = {object:507746} Satyrweed Bramble
	["The Satyrweed Brambles grow all around the encampment."] = "Satyrweed Bramble'lar kampın her yanında yetişir.",

	-- Step 23: Korsa
	-- {area:16234} Legashi Stronghold · {npc:236770} Korsa
	["East to the {area:16234}: {npc:236770}, the missing Blackmaw scout, waits outside it."] = "Doğuya, {area:16234} kalesine git: kayıp Blackmaw izcisi {npc:236770} kalenin dışında bekler.",

	-- Step 24: Graal
	-- {npc:237007} Graal · {npc:235892} Prince Halanox
	["{npc:237007} is held at the north end of the stronghold: free {npc:237007} and see the breakout through. Careful: {npc:235892} (55, elite) stands just south of there, around 67,19."] = "{npc:237007} kalenin kuzey ucunda tutsak: {npc:237007}'ı serbest bırak ve kaçışını sonuna kadar koru. Dikkat: {npc:235892} (55, elit) hemen güneyinde, yaklaşık 67,19 civarında durur.",

	-- Step 25: The Legashi Stronghold: kill these as you meet them
	-- {area:16234} Legashi Stronghold
	["The {area:16234}: kill these as you meet them"] = "{area:16234}: bunları karşına çıktıkça öldür",
	-- {npc:235892} Prince Halanox
	["The Hellraisers, Soulstealers and Blackguards (53-54) hold the stronghold. Careful: {npc:235892} (55, elite) stands at its north-east end, around 67,19: leave him be."] = "Kaleyi Hellraiser, Soulstealer ve Blackguard'lar (53-54) tutar. Dikkat: {npc:235892} (55, elit) kalenin kuzeydoğu ucunda, yaklaşık 67,19 civarında durur: ona bulaşma.",

	-- Step 26: Master Feardred
	-- {quest:86777} Master Feardred · {item:235471} Fel Mote
	["{quest:86777} (53) walks the stronghold's south side; the {item:235471} floats nearby."] = "{quest:86777} (53) kalenin güney tarafında dolaşır; {item:235471} yakınlarda süzülür.",

	-- Step 28: The Legashi Cauldron
	["Back west to the cauldron."] = "Batıya, kazana geri dön.",

	-- Step 29: Ursolan
	-- {area:1225} Ursolan
	["Back west to {area:1225}."] = "Batıya, {area:1225}'a geri dön.",
	-- {npc:11555} Gorn One Eye · {faction:576} Timbermaw Hold
	["For {npc:11555} in {faction:576}, at the end of this part"] = "Bu bölümün sonunda {faction:576} içindeki {npc:11555} için",

	-- Step 30: Mosshoof Coursers
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["Mosshoof Coursers"] = "Mosshoof Coursers",
	-- {area:1225} Ursolan · {item:235509} Satyrweed Tincture
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser · Thunderhead Skystormers = {npc:6378} Thunderhead Skystormer
	["The Mosshoof Coursers (52-53) and Thunderhead Skystormers (50-52) graze just east of {area:1225}, and the {item:235509} works on one brought low, three times."] = "Mosshoof Courser'lar (52-53) ve Thunderhead Skystormer'lar (50-52) {area:1225}'ın hemen doğusunda otlar; {item:235509} canı iyice düşürülmüş birinin üzerinde işe yarar, üç kez.",

	-- Step 32: Furze
	-- {npc:235909} Furze
	["Give {npc:235909} the panacea."] = "Dermanı {npc:235909}'e ver.",

	-- Step 34: To Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["To {area:1769}"] = "{area:1769}'a",
	-- {zone:1448} Felwood · {area:1997} Bloodvenom Post · {area:1998} Talonbranch Glade
	["Back to {zone:1448}: fly to {area:1997} (Horde) or {area:1998} (Alliance) and ride north up the road to the {zone:1448} mouth of the tunnel."] = "{zone:1448} bölgesine dön: {area:1997} (Horde) ya da {area:1998} (Alliance) noktasına uç ve yol boyunca kuzeye, tünelin {zone:1448} tarafındaki ağzına git.",

	-- Step 35: Gorn One Eye
	-- {npc:11555} Gorn One Eye · {npc:11558} Kernda · {npc:11557} Meilosh
	["{npc:11555} stands just inside the tunnel, by {npc:11558} and {npc:11557}."] = "{npc:11555}, tünelin hemen içinde, {npc:11558} ve {npc:11557}'un yanında durur.",

	-- Step 36: Chieftain Bloodmaw
	-- {npc:9462} Chieftain Bloodmaw
	["{npc:9462} (55-56) leads the Deadwood of Felpaw Village, just west of the tunnel."] = "{npc:9462} (55-56), tünelin hemen batısındaki Felpaw Village'ın Deadwood'larına önderlik eder.",

	-- Step 38: Blackmaw Counter-Offensive
	-- {npc:11555} Gorn One Eye · {zone:1447} Azshara · {npc:235892} Prince Halanox
	["{npc:11555}'s next task sends you back to {zone:1447} against {npc:235892}, a level 55 elite: grouping up is advised."] = "",

	-- Step 39: Prince Halanox
	-- {npc:235892} Prince Halanox · {area:16234} Legashi Stronghold · {area:1225} Ursolan
	["{npc:235892} is elite (level 55) and waits in the {area:16234}, east of {area:1225}: grouping up is advised."] = "",
	-- {item:235518} Timbermaw War Banner
	["{item:235518}: where players' recordings saw the objective done"] = "",

	-- Step 40: Gatekeeper Rageroar
	-- {area:1225} Ursolan · {npc:236573} Gatekeeper Rageroar · {area:1216} Blackmaw Hold
	["Back west to {area:1225}. {npc:236573} takes the victory and then offers Blackmaw Reclamation, the {area:1216} dungeon quest."] = "",

	-- Step 41: Winterfall Village
	-- {area:2244} Winterfall Village · {zone:1452} Winterspring · {area:2255} Everlook · {npc:10199} Grizzle Snowpaw · {npc:10738} High Chief Winterfall
	-- was: ["{area:2244} lies in the east of {zone:1452}, just past {area:2255}. Keep every {item:21383} you loot (10 reputation each later). The Shamans, Den Watchers and Ursas share their spawn points, so kill every furbolg in the village to make the ones you need appear; more Ursas walk the ridge just south-west of the village. {npc:10199} (rare) and {npc:10738}, in the cave at the back, give 25 until Exalted. Alliance: the Wintersaber Trainers' Winterfall Intrusion asks for the same Shamans and Ursas."] = "{area:2244}, {zone:1452} bölgesinin doğusunda, {area:2255} kasabasının hemen ötesindedir. Topladığın her {item:21383} eşyasını sakla (sonra her biri 10 itibar). Shaman, Den Watcher ve Ursa'lar aynı doğma noktalarını paylaşır; ihtiyacın olanların çıkması için köydeki her furbolg'u öldür. Köyün hemen güneybatısındaki sırtta da Ursa'lar dolaşır. {npc:10199} (nadir) ve arkadaki mağarada bulunan {npc:10738}, Exalted'a kadar 25 verir. Alliance: Wintersaber Trainers'ın Winterfall Intrusion görevi de aynı Shaman ve Ursa'ları ister."
	["{area:2244} lies in the east of {zone:1452}, just past {area:2255}. The Shamans, Den Watchers and Ursas share their spawn points, so kill every furbolg in the village to make the ones you need appear; more Ursas walk the ridge just south-west of the village. {npc:10199} (rare) and {npc:10738}, in the cave at the back, give 25 until Exalted. Alliance: the Wintersaber Trainers' Winterfall Intrusion asks for the same Shamans and Ursas."] = "",
	-- {npc:10199} Grizzle Snowpaw
	["{npc:10199}, rare"] = "{npc:10199}, nadir",
	-- {npc:10738} High Chief Winterfall
	["{npc:10738}, elite"] = "{npc:10738}, elit",

	-- Step 42: Back to Salfa
	-- {npc:11556} Salfa
	["Back to {npc:11556}"] = "{npc:11556}'ya dön",
	-- {quest:8466} Feathers for Grazle · {quest:8467} Feathers for Nafien · {quest:8469} Beads for Salfa · {item:21383} Winterfall Spirit Beads
	-- was: ["{quest:8466}, {quest:8467} and {quest:8469} are open now: 50 reputation for 5 feathers or 5 beads, as often as you like. Do not hand them in yet."] = "{quest:8466}, {quest:8467} ve {quest:8469} görevleri artık açık: 5 tüy ya da 5 boncuk karşılığında 50 itibar, istediğin kadar. Henüz teslim etme."
	["{quest:8466}, {quest:8467} and {quest:8469} are open now, so {item:21383} start dropping: 50 reputation for 5 feathers or 5 beads, as often as you like. Do not hand them in yet."] = "",

	-- Step 43: Neutral to Friendly
	["Neutral to Friendly"] = "Neutral'dan Friendly'ye",
	["Neutral to Friendly is 3,000: 600 kills. Keep all feathers and beads."] = "Neutral'dan Friendly'ye 3.000: 600 öldürme. Tüm tüyleri ve boncukları sakla.",

	-- Step 44: Meilosh
	-- {npc:11557} Meilosh · {zone:1448} Felwood · {item:13484} Recipe: Transmute Earth to Water · {item:22392} Formula: Enchant 2H Weapon - Agility · {item:20253} Pattern: Warbear Harness · {item:15065} Warbear Woolies · {quest:6031} Runecloth · {item:14342} Mooncloth · {item:15802} Mooncloth Boots
	["{npc:11557} stands in the tunnel, near its {zone:1448} mouth. From Friendly he sells: {item:13484} (1 gold 50 silver), {item:22392} (2 gold 50 silver), {item:20253} (1 gold 60 silver) and {item:15065} (2 gold). He also takes 30 {quest:6031} once for 100 reputation and a choice of shoulders or gauntlets, and Tailors with skill 290 can bring him 2 {item:14342} for 100 more and the {item:15802} pattern."] = "{npc:11557} tünelde, {zone:1448} tarafındaki ağzının yakınında durur. Friendly'den itibaren şunları satar: {item:13484} (1 altın 50 gümüş), {item:22392} (2 altın 50 gümüş), {item:20253} (1 altın 60 gümüş) ve {item:15065} (2 altın). Ayrıca bir kereliğine 30 {quest:6031} alır ve karşılığında 100 itibar ile omuzluk ya da eldiven seçeneği verir; Tailoring becerisi 290 olanlar ona 2 {item:14342} getirip 100 itibar daha ve {item:15802} desenini alabilir.",

	-- Step 45: Runecloth for Meilosh
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	["{quest:6031} for {npc:11557}"] = "{npc:11557} için {quest:6031}",
	-- {quest:6031} Runecloth
	["{quest:6031} drops from the humanoids of the level 50-60 zones, the Deadwood and Winterfall furbolgs among them."] = "{quest:6031}, 50-60. seviye bölgelerindeki insansılardan düşer; Deadwood ve Winterfall furbolg'ları da bunlara dahil.",

	-- Step 46: Sacred Cloth
	-- {npc:11557} Meilosh · {item:14342} Mooncloth · {item:15802} Mooncloth Boots
	["Tailors with skill 290: {npc:11557} takes 2 {item:14342} once for 100 reputation and teaches the {item:15802}."] = "Tailoring becerisi 290 olanlar: {npc:11557} bir kereliğine 2 {item:14342} alır, 100 itibar verir ve {item:15802} tarifini öğretir.",

	-- Step 47: Friendly to Honored
	["Friendly to Honored"] = "Friendly'den Honored'a",
	-- {npc:11557} Meilosh · {item:19445} Formula: Enchant Weapon - Agility · {item:19202} Pattern: Heavy Timbermaw Belt · {item:19044} Might of the Timbermaw · {skill:165} Leatherworking · {item:19047} Wisdom of the Timbermaw · {skill:197} Tailoring
	["Friendly to Honored is 6,000: 1,200 kills. Keep all feathers and beads. Honored opens at {npc:11557}: {item:19445} (3 gold), and for 2 gold 20 silver each {item:19202} and {item:19044} ({skill:165}) and {item:19047} ({skill:197})."] = "Friendly'den Honored'a 6.000: 1.200 öldürme. Tüm tüyleri ve boncukları sakla. Honored'da {npc:11557} şunları satmaya başlar: {item:19445} (3 altın) ve tanesi 2 altın 20 gümüşe {item:19202} ile {item:19044} ({skill:165}) ve {item:19047} ({skill:197}).",

	-- Step 48: Honored to Revered
	["Honored to Revered"] = "Honored ile Revered arası",
	["Honored to Revered is 12,000: 2,400 kills, the last ones that count. Kills stop at 11,999 of 12,000 Honored and never tip you into Revered: when they stop, hand in one set of 5 feathers or beads to cross over. Saving every feather and bead pays off now: about 4,800 kills from the start to the end of Honored leave you with about 2,100 feathers and beads, and that is all of Revered to Exalted. Turning them in early would cost you about 2,400 more kills."] = "Honored'dan Revered'a 12.000: 2.400 öldürme; itibar veren son öldürmeler bunlar. Öldürmeler Honored'da 11.999/12.000'de durur ve seni asla Revered'a geçirmez: durduklarında geçmek için 5 tüy ya da 5 boncukluk bir set teslim et. Her tüyü ve boncuğu saklamanın karşılığını şimdi alırsın: başlangıçtan Honored'ın sonuna kadar yaklaşık 4.800 öldürme sana yaklaşık 2.100 tüy ve boncuk bırakır; bu da Revered'dan Exalted'a yolun tamamı demek. Onları erken teslim etmek sana yaklaşık 2.400 öldürme daha kaybettirirdi.",
	-- {item:19445} Formula: Enchant Weapon - Agility · {skill:333} Enchanting
	["{item:19445} ({skill:333}), 3 gold"] = "{item:19445} ({skill:333}), 3 altın",
	-- {quest:8467} Feathers for Nafien
	["{quest:8467}: once your kills stop, 5 feathers into Revered"] = "{quest:8467}: öldürmeler itibar vermeyi bırakınca 5 tüyle Revered'a geç",
	-- {quest:8469} Beads for Salfa
	["{quest:8469}: or 5 beads"] = "{quest:8469}: ya da 5 boncuk",

	-- Step 49: Revered to Exalted
	["Revered to Exalted"] = "Revered ile Exalted arası",
	-- {npc:15395} Nafien · {npc:11554} Grazle · {npc:11556} Salfa · {npc:14342} Ragepaw · {npc:10199} Grizzle Snowpaw · {npc:10738} High Chief Winterfall · {npc:11557} Meilosh · {item:19204} Pattern: Heavy Timbermaw Boots · {item:19049} Timbermaw Brawlers · {skill:165} Leatherworking · {item:19050} Mantle of the Timbermaw · {skill:197} Tailoring
	["Kills stopped at the end of Honored. Revered to Exalted is 21,000: 420 turn-ins, 2,100 feathers and beads. Hand in the feathers to {npc:15395} at the tunnel or {npc:11554} in the south, the beads to {npc:11556}, five at a time. The named furbolgs (Ror, Bloodmaw, {npc:14342}, {npc:10199}, {npc:10738}) still count. Revered opens at {npc:11557}, for 4 gold each: {item:19204} and {item:19049} ({skill:165}) and {item:19050} ({skill:197})."] = "Öldürmeler Honored'ın sonunda itibar vermeyi bıraktı. Revered'dan Exalted'a 21.000: 420 teslim, 2.100 tüy ve boncuk. Tüyleri tüneldeki {npc:15395} ya da güneydeki {npc:11554}, boncukları ise {npc:11556} alır; beşer beşer teslim et. İsimli furbolg'lar (Ror, Bloodmaw, {npc:14342}, {npc:10199}, {npc:10738}) hâlâ sayılır. Revered'da {npc:11557} tanesi 4 altına şunları satmaya başlar: {item:19204} ile {item:19049} ({skill:165}) ve {item:19050} ({skill:197}).",
	-- {quest:8467} Feathers for Nafien
	["{quest:8467}: 5 feathers, 50 reputation"] = "{quest:8467}: 5 tüy, 50 itibar",
	-- {quest:8466} Feathers for Grazle
	["{quest:8466}: 5 feathers, 50 reputation"] = "{quest:8466}: 5 tüy, 50 itibar",
	-- {quest:8469} Beads for Salfa
	["{quest:8469}: 5 beads, 50 reputation"] = "{quest:8469}: 5 boncuk, 50 itibar",

	-- Step 50: The Root of All Evil
	-- {npc:11555} Gorn One Eye · {npc:11557} Meilosh · {quest:8481} The Root of All Evil · {item:21144} Demon Summoning Torch · {npc:10738} High Chief Winterfall · {npc:15623} Xandivious · {item:21326} Defender of the Timbermaw
	["At Exalted, {npc:11555}, in the tunnel by {npc:11557}, gives {quest:8481}: his {item:21144}, planted in the mouth of {npc:10738}'s cave, calls the demon {npc:15623} (level 62, elite, a group's fight). The reward is {item:21326}, a trinket that calls a Timbermaw ally, and 200 reputation."] = "Exalted'da, tünelde {npc:11557}'un yanındaki {npc:11555} sana {quest:8481} görevini verir: onun {item:21144} eşyası {npc:10738}'un mağarasının ağzına dikilince {npc:15623} adlı iblisi çağırır (62. seviye, elit, grup işi). Ödül, bir Timbermaw müttefiki çağıran trinket {item:21326} ve 200 itibar.",

	-- Step 51: Xandivious
	-- {area:2244} Winterfall Village · {npc:15623} Xandivious
	["{area:2244}, the cave at the back, with furbolgs around its mouth. The torch planted there calls {npc:15623}, and the Essence is in his Demon Bag."] = "{area:2244}, arkadaki mağara; ağzının çevresinde furbolg'lar var. Oraya dikilen meşale {npc:15623}'u çağırır; Essence onun Demon Bag'indedir.",
	-- {npc:15623} Xandivious
	["{npc:15623}, 25 reputation"] = "{npc:15623}, 25 itibar",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["His next task, Blackmaw Counter-Offensive, sends you back to {zone:1447} against {npc:235892}, a level 55 elite: bring a friend."] = "Sıradaki görevi Blackmaw Counter-Offensive, seni 55. seviye elit {npc:235892}'a karşı yeniden {zone:1447} bölgesine gönderir: yanına bir arkadaş al.",
	-- ["The northern Deadwood (level 53-55) camp just south of the tunnel. They drop feathers about half the time: the best feather spot. {npc:9462} gives 15 until Exalted."] = "Kuzeydeki Deadwood'lar (53-55. seviye) tünelin hemen güneyinde kamp kurar. Yaklaşık yarı yarıya tüy düşürürler: tüy için en iyi yer. {npc:9462}, Exalted'a kadar 15 verir.",
	-- ["Unfriendly to Neutral is 3,000: about 540 more kills after these quests. Three camps: the northern Deadwood by the {zone:1448} mouth of the tunnel; the Winterfall camps around {area:2246} and {area:2243}, just south and south-east of {npc:11556} (Pathfinders give 6 a kill, Den Watchers and Totemics 5, the shortest walk to a turn-in); and {area:2244} in the east. Pick the least crowded. Keep all feathers and beads."] = "Unfriendly'den Neutral'a 3.000: bu görevlerden sonra yaklaşık 540 öldürme daha. Üç kamp var: tünelin {zone:1448} ağzındaki kuzey Deadwood'lar; {npc:11556}'nın hemen güneyi ve güneydoğusunda, {area:2246} ve {area:2243} çevresindeki Winterfall kampları (Pathfinder'lar öldürme başına 6, Den Watcher ve Totemic'ler 5 verir; teslime en kısa yürüyüş burası); ve doğudaki {area:2244}. En az kalabalık olanı seç. Tüm tüyleri ve boncukları sakla.",
	-- ["Unfriendly to Neutral is 3,000: about 570 more kills after these quests ({quest:8464}'s 150 comes later, at 58). Three camps: the northern Deadwood by the {zone:1448} mouth of the tunnel; the Winterfall camps around {area:2246} and {area:2243}, just south and south-east of {npc:11556} (Pathfinders give 6 a kill, Den Watchers and Totemics 5, the shortest walk to a turn-in); and {area:2244} in the east. Pick the least crowded. Keep all feathers and beads."] = "Unfriendly'den Neutral'a 3.000: bu görevlerden sonra yaklaşık 570 öldürme daha ({quest:8464} görevinin 150'si daha sonra, 58. seviyede gelir). Üç kamp var: tünelin {zone:1448} ağzındaki kuzey Deadwood'lar; {npc:11556}'nın hemen güneyi ve güneydoğusunda, {area:2246} ve {area:2243} çevresindeki Winterfall kampları (Pathfinder'lar öldürme başına 6, Den Watcher ve Totemic'ler 5 verir; teslime en kısa yürüyüş burası); ve doğudaki {area:2244}. En az kalabalık olanı seç. Tüm tüyleri ve boncukları sakla.",
	-- ["{area:2244} lies in the east of {zone:1452}, just past {area:2255}. Keep every {item:21383} you loot (10 reputation each later). The Shamans, Den Watchers and Ursas share their spawn points, so kill every furbolg in the village to make the ones you need appear; more Ursas walk the ridge just south-west of the village. {npc:10199} (rare) and {npc:10738}, in the cave at the back, give 25 until Exalted. Alliance: the Wintersaber Trainers' Winterfall Intrusion asks for the same Shamans and Ursas."] = "{area:2244}, {zone:1452} bölgesinin doğusunda, {area:2255} kasabasının hemen ötesindedir. Topladığın her {item:21383} eşyasını sakla (sonra her biri 10 itibar). Shaman, Den Watcher ve Ursa'lar aynı doğma noktalarını paylaşır; ihtiyacın olanların çıkması için köydeki her furbolg'u öldür. Köyün hemen güneybatısındaki sırtta da Ursa'lar dolaşır. {npc:10199} (nadir) ve arkadaki mağarada bulunan {npc:10738}, Exalted'a kadar 25 verir. Alliance: Wintersaber Trainers'ın Winterfall Intrusion görevi de aynı Shaman ve Ursa'ları ister.",
	-- ["{item:21383}: keep them"] = "{item:21383}: sakla",
	-- ["{quest:8466}, {quest:8467} and {quest:8469} are open now: 50 reputation for 5 feathers or 5 beads, as often as you like. Do not hand them in yet."] = "{quest:8466}, {quest:8467} ve {quest:8469} görevleri artık açık: 5 tüy ya da 5 boncuk karşılığında 50 itibar, istediğin kadar. Henüz teslim etme.",
}
