-- Turkish (trTR): the guide forever/alliance/30-40/01-hillsbrad-foothills (forever/alliance/30-40/01-hillsbrad-foothills.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Angerfang Encampment
	-- {object:671518} Tattered Spellbook · {npc:2104} Captain Stoutfist
	["{object:671518}: for {npc:2104}"] = "{object:671518}: {npc:2104} için",

	-- Step 2: Angerfang Encampment
	-- {area:1036} Angerfang Encampment · {object:671518} Tattered Spellbook
	["South-east from Menethil to the Dragonmaw's {area:1036}: the first catapult stands on the way, and the {object:671518} lies in the camp."] = "Menethil'den güneydoğuya, Dragonmaw'ların {area:1036}'ına git: ilk mancınık yolun üstünde, {object:671518} de kampta duruyor.",

	-- Step 4: Defeat Nek'rosh
	-- {npc:2091} Chieftain Nek'rosh
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:2091} is a level 32 elite: most classes solo it at level 34, but you may need help. Skip it if you are alone: the route has you grind the XP back.\nCareful: Shadowcasters stand on either side of him, and at least one is linked to him, so it joins when he is pulled. Non-elite centurions and captains are spread around his ring of tents."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:2091} 32. seviye bir elit: çoğu sınıf onu 34. seviyede tek başına keser ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi yaratık keserek geri kazanmanı sağlar.\nDikkat: İki yanında Shadowcaster'lar duruyor ve en az biri ona bağlı, yani onu çektiğinde o da gelir. Elit olmayan centurion ve captain'lar çadır halkasının çevresine dağılmış.",

	-- Step 5: Golm
	-- {npc:271462} Golm · {npc:271338} Ados · {npc:271458} Neru · {npc:271460} Modr · {item:279996} Goaz Stone
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:271462}, {npc:271338}, {npc:271458} and {npc:271460} are level 32 elites, each called up by using the {item:279996} beside it. Skip them if you are alone. {npc:271462} stands in the south-eastern hills."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:271462}, {npc:271338}, {npc:271458} ve {npc:271460} 32. seviye elitler; her biri yanında {item:279996} kullanılarak çağrılır. Yalnızsan bunları atla. {npc:271462} güneydoğu tepelerinde duruyor.",

	-- Step 6: Ados
	-- {area:1038} Dragonmaw Gates · {npc:271338} Ados · {item:279996} Goaz Stone
	["North-east to the {area:1038}: {npc:271338} stands at the gates (use the {item:279996})."] = "Kuzeydoğuya, {area:1038}'e: {npc:271338} kapılarda duruyor ({item:279996} kullan).",

	-- Step 7: Crimson Whelps
	-- plural, as words: Crimson Whelps = {npc:1069} Crimson Whelp
	["Crimson Whelps"] = "",
	-- plural, as words: Crimson Whelps = {npc:1069} Crimson Whelp
	["Work the Crimson Whelps along this northern hill loop away from the elite Dragonmaw patrols to the south and east."] = "",

	-- Step 8: Maddened Rotclaws
	-- plural, as words: Maddened Rotclaws = {npc:271334} Maddened Rotclaw
	["Maddened Rotclaws"] = "",
	-- {item:280331} Malignant Rotclaw Flesh · {quest:98283} Carnage · {area:205} Dun Modr
	-- plural, as words: Maddened Rotclaws = {npc:271334} Maddened Rotclaw
	["Optional: work the Maddened Rotclaws along this northern ridge beside the whelp area for the {item:280331} that calls {quest:98283} out, staying away from the Dragonmaw elites south and east and the {area:205} elites north. {quest:98283} is elite: grouping up is advised."] = "",
	-- {item:280331} Malignant Rotclaw Flesh · {quest:98283} Carnage
	["{item:280331}, for {quest:98283}"] = "{item:280331}, {quest:98283} için",

	-- Step 9: Dragonmaw Gates: kill these as you meet them
	-- {area:1038} Dragonmaw Gates
	["{area:1038}: kill these as you meet them"] = "{area:1038}: karşına çıktıkça bunları öldür",
	-- {area:205} Dun Modr
	["The Razormaw raptors hunt the highlands on the way north to {area:205}."] = "",

	-- Step 10: Carnage
	-- {quest:98283} Carnage · {item:280331} Malignant Rotclaw Flesh · {area:1038} Dragonmaw Gates
	["{quest:98283} only comes out when the {item:280331} is used at his lair on the hill north of the {area:1038}. He is a level 30 elite: grouping up is advised."] = "{quest:98283} yalnızca {area:1038}'in kuzeyindeki tepede bulunan ininde {item:280331} kullanıldığında ortaya çıkar. 30. seviye bir elit: grup kurman önerilir.",
	-- {quest:98283} Carnage
	["{quest:98283} comes out to it"] = "{quest:98283} et için ortaya çıkar",
	-- {item:280331} Malignant Rotclaw Flesh · {quest:98283} Carnage
	["Use the {item:280331} at {quest:98283}'s lair"] = "{item:280331}'i {quest:98283}'in ininde kullan",

	-- Step 11: Razormaw nests
	["Razormaw nests"] = "Razormaw yuvaları",
	-- {quest:98246} Trying Times · {quest:98283} Carnage
	-- plural, as words: Perfect Razormaw Eggs = {item:280132} Perfect Razormaw Egg
	["The Perfect Razormaw Eggs for {quest:98246} lie in the raptors' nests in the hills around {quest:98283}."] = "{quest:98246} görevi için Perfect Razormaw Eggs, {quest:98283}'in çevresindeki tepelerde, raptor yuvalarında duruyor.",

	-- Step 12: Neru
	-- {npc:271458} Neru · {area:1038} Dragonmaw Gates · {area:205} Dun Modr · {item:279996} Goaz Stone
	["{npc:271458} stands in the hills between the {area:1038} and {area:205} (use the {item:279996})."] = "{npc:271458}, {area:1038} ile {area:205} arasındaki tepelerde duruyor ({item:279996} kullan).",

	-- Step 13: Rethiel the Greenwarden
	-- {quest:98283} Carnage
	["With {quest:98283}'s head and the flesh"] = "{quest:98283}'in kafası ve et ile",

	-- Step 14: Dun Modr
	-- {area:205} Dun Modr · {npc:1071} Longbraid the Grim · {npc:1073} Ashlan Stonesmirk · {npc:1075} Rhag Garmason · {object:147516} Dark Iron
	-- was: ["North along the road to {area:205}. {npc:1071} and {npc:1075} stand together in the dwarves' camp on the east side of the road; the {object:147516} ruins west of it are full of elites."] = "Yol boyunca kuzeye, {area:205}'a git. {npc:1071} ve {npc:1075}, yolun doğu tarafındaki cüce kampında birlikte duruyor; kampın batısındaki {object:147516} harabeleri elitlerle dolu."
	["North along the road to {area:205}. {npc:1071}, {npc:1073} and {npc:1075} stand together in the dwarves' camp on the east side of the road; the {object:147516} ruins west of it are full of elites."] = "",
	-- {npc:1073} Ashlan Stonesmirk · {zone:1432} Loch Modan
	["{npc:1073}, if you still carry it from {zone:1432}"] = "",

	-- Step 15: Motley Garmason
	-- {quest:303} The Dark Iron War
	-- plural, as words: Dark Irons = {object:147516} Dark Iron
	["{quest:303} is a group quest: 30 elite Dark Irons (27-31) in the ruins west of the camp. Skip it if you are alone."] = "{quest:303} bir grup görevi: kampın batısındaki harabelerde 30 elit Dark Iron (27-31). Yalnızsan atla.",
	-- {npc:1074} Motley Garmason
	["{npc:1074}, in the camp"] = "{npc:1074}, kampta",

	-- Step 16: Ashlan Stonesmirk
	-- {quest:88756} Bring Back a Bang · {item:280806} Stolen Explosives · {object:147516} Dark Iron · {area:1016} Direforge Hill · {area:205} Dun Modr
	["{quest:88756} is a group quest: the {item:280806} lie in the {object:147516} camp on {area:1016}, south-east of {area:205}, among the same elite dwarves. Skip it if you are alone."] = "{quest:88756} bir grup görevi: {item:280806}, {area:205}'ın güneydoğusunda, {area:1016} üzerindeki {object:147516} kampında, aynı elit cücelerin arasında duruyor. Yalnızsan atla.",
	-- {npc:1073} Ashlan Stonesmirk
	["{npc:1073}, in the camp"] = "{npc:1073}, kampta",

	-- Step 17: Captive Fire Elemental
	-- {npc:275049} Captive Fire Elemental · {object:147516} Dark Iron · {npc:1364} Balgaras the Foul · {npc:1072} Roggo Harlbarrow
	["These are elite mobs: grouping up is encouraged, look for people to do it with. The {npc:275049} is held at the far west end of the {object:147516} ruins, past level 27-30 elite dwarves, and {npc:1364} (34, elite) can be among them. Lead it east out of the ruins, then hand it in to {npc:1072} in the camp. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:275049}, {object:147516} harabelerinin en batı ucunda, 27-30. seviye elit cücelerin ötesinde tutuluyor; {npc:1364} (34, elit) de onların arasında olabilir. Onu harabelerden doğuya çıkar, sonra kamptaki {npc:1072}'ya teslim et. Yalnızsan atla.",

	-- Step 18: Modr
	-- {npc:271460} Modr · {area:205} Dun Modr · {item:279996} Goaz Stone
	["{npc:271460} stands in the ruins of {area:205} (use the {item:279996})."] = "{npc:271460}, {area:205} harabelerinde duruyor ({item:279996} kullan).",

	-- Step 19: The Dark Iron War
	-- {npc:1364} Balgaras the Foul
	["These are elite mobs: grouping up is encouraged, look for people to do it with. Dark Iron Dwarves, Tunnelers, Saboteurs and Demolitionists (27-31) fill the ruins west of the camp; {npc:1364} (34, elite) walks among them."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. Kampın batısındaki harabeler Dark Iron Dwarves, Tunnelers, Saboteurs ve Demolitionists (27-31) ile dolu; {npc:1364} (34, elit) de aralarında dolaşıyor.",

	-- Step 20: Direforge Hill
	-- {area:1016} Direforge Hill · {item:280806} Stolen Explosives · {area:880} Thandol Span
	-- plural, as words: Dark Irons = {object:147516} Dark Iron
	["These are elite mobs: grouping up is encouraged, look for people to do it with. South-east of Dun Modr, about 500 yards, the Dark Irons camp on {area:1016}: the {item:280806} lie among their tents. Then back past the camp and north to the {area:880}."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. Dun Modr'un yaklaşık 500 yard güneydoğusunda Dark Iron'lar {area:1016} üzerinde kamp kurmuş: {item:280806} çadırlarının arasında. Sonra kampın yanından geri geçip kuzeye, {area:880}'e git.",

	-- Step 21: Ebenezer Rustlocke
	["Ebenezer Rustlocke"] = "Ebenezer Rustlocke",
	-- {area:205} Dun Modr · {area:880} Thandol Span · {npc:1075} Rhag Garmason
	-- plural, as words: Dark Iron Saboteurs = {npc:1052} Dark Iron Saboteur
	["North along the road from {area:205} towards the {area:880}: Ebenezer Rustlocke's corpse lies under the span. Rustlocke's parchment goes back to {npc:1075}.\nTwo elite Dark Iron Saboteurs stand by the corpse inside the span: pull them one at a time, or loot the corpse and run out."] = "{area:205}'dan yol boyunca kuzeye, {area:880}'e doğru git: Ebenezer Rustlocke'un cesedi köprünün altında yatıyor. Rustlocke'un parşömenini {npc:1075}'a geri götür.\nKöprünün içinde, cesedin yanında iki elit Dark Iron Saboteur duruyor: onları tek tek çek ya da cesedin ganimetini alıp kaç.",
	-- {object:2652} Ebenezer Rustlocke's Corpse
	["{object:2652}, inside"] = "{object:2652}, içeride",
	["the same corpse"] = "aynı ceset",

	-- Step 22: Rhag Garmason
	-- {area:205} Dun Modr · {npc:1075} Rhag Garmason · {object:147516} Dark Iron
	["Back down the road to {area:205}: {npc:1075} wants the {object:147516} explosives under the far end of the span destroyed."] = "Yoldan aşağı, {area:205}'a geri dön: {npc:1075}, köprünün öbür ucunun altındaki {object:147516} patlayıcılarının yok edilmesini istiyor.",

	-- Step 23: Motley Garmason
	-- {npc:1075} Rhag Garmason
	["in the camp, beside {npc:1075}"] = "kampta, {npc:1075}'ın yanında",

	-- Step 25: The Cache of Explosives
	-- {object:2704} Cache of Explosives
	["The {object:2704}"] = "{object:2704}",
	-- {area:880} Thandol Span
	-- plural, as words: Dark Irons = {object:147516} Dark Iron
	["Over the {area:880}: the Dark Irons' cache of explosives sits by its Arathi end."] = "{area:880}'in üzerinden geç: Dark Iron'ların patlayıcı deposu köprünün Arathi ucunda duruyor.",

	-- Step 26: Waterlogged Envelope
	["Underwater"] = "Su altında",

	-- Step 27: Rhag Garmason again
	-- {npc:1075} Rhag Garmason
	["{npc:1075} again"] = "Yine {npc:1075}",
	-- {area:205} Dun Modr
	["Back over the span and down the road through {area:205} on the way south."] = "Köprüden geri geç ve güneye giderken yoldan aşağı, {area:205}'dan geç.",
	-- {npc:2700} Captain Nials · {area:320} Refuge Pointe · {zone:1417} Arathi Highlands
	["for {npc:2700} at {area:320}, in the {zone:1417} guide"] = "{zone:1417} rehberinde {area:320}'taki {npc:2700} için",

	-- Step 29: Rethiel the Greenwarden
	-- {area:17732} Excavation Site: Wetlands · {npc:1244} Rethiel the Greenwarden · {npc:270637} Howin Kindfeather
	["The root core from your {area:17732} run: {npc:1244} stands by the river, just east of {npc:270637}."] = "{area:17732} turundan gelen kök çekirdeği: {npc:1244}, {npc:270637}'ın hemen doğusunda, nehrin yanında duruyor.",

	-- Step 30: Howin Kindfeather
	-- {quest:98246} Trying Times
	["{quest:98246}: the eggs"] = "{quest:98246}: yumurtalar",

	-- Step 31: Howin Kindfeather
	-- {quest:98291} Death to the Dragonmaw · {area:17716} Dragonmaw Retreat · {npc:270637} Howin Kindfeather
	["{quest:98291} is a group quest: 16 elite Dragonmaw (29-30) in {area:17716}, just east of {npc:270637}. Skip it if you are alone."] = "{quest:98291} bir grup görevi: {npc:270637}'ın hemen doğusundaki {area:17716}'te 16 elit Dragonmaw (29-30). Yalnızsan atla.",

	-- Step 32: Dragonmaw Retreat
	-- {npc:270637} Howin Kindfeather
	-- plural, as words: Dragonmaw Reclaimers = {npc:271351} Dragonmaw Reclaimer
	["These are elite mobs: grouping up is encouraged, look for people to do it with. The Dragonmaw Reclaimers, Soulbinders and Infiltrators (29-30, elite) camp just east of {npc:270637}."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. Dragonmaw Reclaimers, Soulbinders ve Infiltrators (29-30, elit) {npc:270637}'ın hemen doğusunda kamp kurmuş.",

	-- Step 33: Howin Kindfeather
	-- {npc:270637} Howin Kindfeather
	["back west to {npc:270637}"] = "batıya, {npc:270637}'a geri dön",

	-- Step 34: Prospector Whelgar
	["Below ground"] = "Yer altında",
	-- {npc:2916} Historian Karnik · {zone:1455} Ironforge
	["For {npc:2916} in {zone:1455}, at the end of this guide"] = "Bu rehberin sonunda {zone:1455}'daki {npc:2916} için",

	-- Step 35: Prospector Whelgar
	-- {item:270865} Titan Relic · {area:17732} Excavation Site: Wetlands · {npc:1077} Prospector Whelgar
	["The {item:270865} from your {area:17732} run: {npc:1077} is below ground in his dig, south of the road west."] = "{area:17732} turundan gelen {item:270865}: {npc:1077}, batıya giden yolun güneyindeki kazısında, yer altında.",
	-- {npc:1077} Prospector Whelgar
	["{npc:1077}, below ground"] = "{npc:1077}, yer altında",
	-- {npc:1077} Prospector Whelgar · {npc:5387} High Explorer Magellas · {zone:1455} Ironforge
	["{npc:1077}: for {npc:5387} in {zone:1455}, at the end of this guide"] = "{npc:1077}: bu rehberin sonunda {zone:1455}'daki {npc:5387} için",

	-- Step 36: Prospector Whelgar
	-- {item:287959} Titan Relic · {npc:1077} Prospector Whelgar · {quest:98824} Prehistoric Prism
	["The {item:287959} is already with {npc:1077}: take {quest:98824} from him, below ground in his dig, south of the road west."] = "{item:287959} zaten {npc:1077}'da: batıya giden yolun güneyindeki kazısında, yer altında ondan {quest:98824} görevini al.",

	-- Step 37: Menethil Harbor
	["West along the road to Menethil."] = "Yol boyunca batıya, Menethil'e git.",
	["On the top floor"] = "En üst katta",

	-- Step 38: Menethil Harbor
	-- {npc:4455} Red Jack Flint · {quest:1132} Fiora Longears
	["{npc:4455}, by the keep's door: for {quest:1132} in Theramore, in the next guide"] = "{npc:4455}, kalenin kapısının yanında: bir sonraki rehberde Theramore'daki {quest:1132} için",

	-- Step 39: Menethil Harbor
	-- {npc:2104} Captain Stoutfist · {area:2103} Menethil Keep
	["{npc:2104} stands on the top floor of {area:2103}: go up inside, the arrow cannot tell the floors apart."] = "{npc:2104}, {area:2103}'in en üst katında duruyor: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {npc:2104} Captain Stoutfist · {npc:270637} Howin Kindfeather
	["{npc:2104}: for {npc:270637}, back east along the road"] = "{npc:2104}: yol boyunca doğuya dönünce {npc:270637} için",

	-- Step 40: Howin Kindfeather
	-- {area:1025} The Green Belt · {npc:270637} Howin Kindfeather · {npc:1244} Rethiel the Greenwarden
	["Back east along the road to the {area:1025}: {npc:270637} camps among the Fenrunners, just west of {npc:1244}. Then west again to Menethil for the boat."] = "Yol boyunca doğuya, {area:1025}'e geri dön: {npc:270637}, {npc:1244}'ın hemen batısında, Fenrunner'ların arasında kamp kurmuş. Sonra gemiye binmek için yeniden batıya, Menethil'e git.",

	-- Step 41: Menethil Harbor
	-- {npc:2094} James Halloran · {npc:1239} First Mate Fitzsimmons · {area:2104} Deepwater Tavern
	["{npc:2094} stands by the docks; {npc:1239} sits in the {area:2104}, south of the keep."] = "{npc:2094} rıhtımların yanında duruyor; {npc:1239} kalenin güneyindeki {area:2104}'da oturuyor.",
	-- {npc:1464} Innkeeper Helbrek · {npc:1239} First Mate Fitzsimmons
	["{npc:1464}, beside {npc:1239}: the walk back from the wreck"] = "",

	-- Step 42: Captain Halyndor
	-- {npc:1160} Captain Halyndor · {npc:270589} Nightveiled Rotheap · {zone:1437} Wetlands
	["North along the coast from Menethil to the wreck of the Intrepid: {npc:1160} (30) is aboard, and the locked strongbox sits in the wreck. Careful: {npc:270589}, a level 31-32 elite, roams the {zone:1437}: give it a wide berth."] = "Menethil'den kıyı boyunca kuzeye, Intrepid'in enkazına git: {npc:1160} (30) gemide, kilitli kasa da enkazın içinde. Dikkat: 31-32. seviye elit {npc:270589} {zone:1437} bölgesinde dolaşıyor: ondan uzak dur.",
	-- {item:2629} Intrepid Strongbox Key · {npc:1160} Captain Halyndor
	["{item:2629}, from {npc:1160}"] = "{item:2629}, {npc:1160}'dan",

	-- Step 43: Glorin Steelbrow
	-- {npc:1217} Glorin Steelbrow · {area:2104} Deepwater Tavern
	["Back south to Menethil: {npc:1217} stands in the {area:2104}."] = "Güneye, Menethil'e dön: {npc:1217} {area:2104}'da duruyor.",
	-- {npc:1284} Archbishop Benedictus · {zone:1453} Stormwind
	["For {npc:1284} in {zone:1453}, at the end of this guide"] = "Bu rehberin sonunda {zone:1453}'deki {npc:1284} için",

	-- Step 44: Level 30.8
	["Level 30.8"] = "Seviye 30.8",
	-- {quest:474} Defeat Nek'rosh · {area:133} Gnomeregan · {area:796} Scarlet Monastery
	["Skipped {quest:474} and short of 30.8? Kill the Bluegill murlocs on the coast south of Menethil until level 30.8. Or, with a group, run the {area:133} dungeon or the {area:796} dungeon (Graveyard) instead."] = "{quest:474} görevini atladın ve 30.8'e ulaşamadın mı? Seviye 30.8 olana kadar Menethil'in güneyindeki kıyıda Bluegill murloc'larını öldür. Ya da grupla bunun yerine {area:133} zindanını veya {area:796} zindanını (Graveyard) yap.",
	-- {npc:1418} Bluegill Raider
	["grind on {npc:1418}"] = "{npc:1418} keserek XP topla",

	-- Step 45: Boat to Southshore
	-- {area:271} Southshore
	["Boat to {area:271}"] = "{area:271}'a giden gemi",

	-- Step 46: Southshore
	-- {npc:2711} Phin Odelic · {npc:2430} Chef Jessen · {npc:2382} Darren Malvew · {npc:2381} Micha Yance · {npc:2438} Bartolo Ginsetti · {npc:2366} Barkeep Kelly · {quest:98463} Talk of the Town
	["Off the boat, walk up the pier into town: {npc:2711} and Lieutenant Farren stand by the inn, {npc:2430} upstairs, {npc:2382} east of it; the flight master is at the north end, {npc:2381} and {npc:2438} between her and the inn, Maleb in the town hall at the west side.\n{npc:2366} may not offer {quest:98463} on Forever: if she doesn't, skip it."] = "Gemiden in, iskeleden yukarı kasabaya yürü: {npc:2711} ve Lieutenant Farren hanın yanında, {npc:2430} üst katta, {npc:2382} hanın doğusunda; uçuş ustası kuzey ucunda, {npc:2381} ve {npc:2438} onunla han arasında, Maleb de batı taraftaki belediye binasında.\n{npc:2366} Forever'da {quest:98463} görevini vermeyebilir: vermezse atla.",
	-- {npc:2711} Phin Odelic
	["{npc:2711}: his trail leads to Arathi"] = "{npc:2711}: izi Arathi'ye çıkıyor",
	-- {npc:2228} Lieutenant Farren Orinelle
	["{npc:2228}, inside"] = "{npc:2228}, içeride",
	-- {npc:2705} Brewmeister Bilger · {area:290} Dun Garok
	["{npc:2705}, in the inn: {area:290} lies just east of the naga shore"] = "",
	-- {npc:2366} Barkeep Kelly · {area:35} Booty Bay · {zone:1434} Stranglethorn Vale
	["{npc:2366}, in the inn: for {area:35} (the {zone:1434} guide)"] = "{npc:2366}, handa: {area:35} için ({zone:1434} rehberi)",
	-- {npc:2430} Chef Jessen
	["{npc:2430}, upstairs"] = "{npc:2430}, üst katta",
	-- {npc:2382} Darren Malvew
	["{npc:2382}: the lions come later"] = "{npc:2382}: aslanlar daha sonra",
	-- {item:3713} Soothing Spices · {npc:2381} Micha Yance
	["{item:3713}, from {npc:2381}"] = "{item:3713}, {npc:2381}'ten",
	-- {npc:2276} Magistrate Henry Maleb · {zone:1417} Arathi Highlands
	["{npc:2276}, inside: keep it, the Syndicate camp waits for the road north to Arathi (the {zone:1417} guide)"] = "{npc:2276}, içeride: elinde tut, Syndicate kampı Arathi'ye giden kuzey yolunda yapılacak ({zone:1417} rehberi)",

	-- Step 47: Bartolo Ginsetti
	-- {npc:2438} Bartolo Ginsetti · {item:3719} Hillman's Cloak · {skill:165} Leatherworking · {item:2997} Bolt of Woolen Cloth · {skill:197} Tailoring
	["{npc:2438} makes a yeti fur cloak for anyone who brings a {item:3719} ({skill:165}) and a {item:2997} ({skill:197}); no vendor sells either, so this step shows only when you carry both."] = "{npc:2438}, bir {item:3719} ({skill:165}) ve bir {item:2997} ({skill:197}) getiren herkese yeti kürkünden bir pelerin yapar; ikisini de satan bir satıcı yok, bu yüzden bu adım yalnızca ikisi de sendeyse görünür.",
	-- {npc:2438} Bartolo Ginsetti · {item:3719} Hillman's Cloak · {item:2997} Bolt of Woolen Cloth
	["{npc:2438}, between the flight master and the inn: he wants a {item:3719} and a {item:2997} too"] = "{npc:2438}, uçuş ustasıyla han arasında: ayrıca bir {item:3719} ve bir {item:2997} de istiyor",

	-- Step 48: Torn Fin murlocs
	["Torn Fin murlocs"] = "Torn Fin murloc'ları",
	-- {area:295} Western Strand · {area:271} Southshore
	["The Torn Fin murlocs crowd the {area:295}, south-west of {area:271}.\nCareful: One camp holds a tight cluster of Oracles that all aggro together."] = "Torn Fin murloc'ları {area:271}'ın güneybatısındaki {area:295}'i dolduruyor.\nDikkat: Kamplardan birinde sıkışık duran bir grup Oracle var ve hepsi birlikte saldırır.",

	-- Step 49: Farren
	["Farren"] = "Farren",
	["Inside"] = "İçeride",

	-- Step 50: Murloc heads
	["Murloc heads"] = "Murloc kafaları",
	["Back to the same murlocs; not every one drops a head."] = "Aynı murloc'lara geri dön; her biri kafa düşürmez.",

	-- Step 52: Daggerspine naga
	["Daggerspine naga"] = "Daggerspine naga'ları",
	-- {area:271} Southshore
	["The naga hold the shore south-east of {area:271}."] = "Naga'lar {area:271}'ın güneydoğusundaki kıyıyı tutuyor.",

	-- Step 53: Dun Garok
	-- {area:290} Dun Garok · {item:279389} Sack of Homebrew Hops
	["East from the naga shore to the Alliance dwarves' fortress at {area:290}: deliver the Fallrook Varietal and pick up the {item:279389} inside."] = "",
	["Fallrook Varietal"] = "",

	-- Step 54: Farren
	-- {object:2117} Stormwind Keep
	["A report for {object:2117}; inside"] = "{object:2117} için bir rapor; içeride",
	-- {npc:2705} Brewmeister Bilger
	["{npc:2705}, in the same inn"] = "",

	-- Step 56: Southshore
	-- {npc:251493} Captain McManus · {quest:98059} Hillsbrad's Hoard · {item:279386} Sealed Company Request · {area:287} Hillsbrad · {area:271} Southshore
	["{npc:251493} stands north-west of the flight master, on the way north to the yeti cave.\n{quest:98059}: {npc:251493} hands you a {item:279386} for the {area:287} council, in the farms west of {area:271}."] = "{npc:251493}, yeti mağarasına kuzeye giden yolda, uçuş ustasının kuzeybatısında duruyor.\n{quest:98059}: {npc:251493} sana {area:271}'ın batısındaki çiftliklerde bulunan {area:287} konseyi için bir {item:279386} verir.",

	-- Step 57: Yeti cave
	["Yeti cave"] = "Yeti mağarası",
	-- {area:271} Southshore · {area:277} Foothill Caverns · {npc:13602} The Abominable Greench
	-- plural, as words: Giant Yetis = {npc:2251} Giant Yeti
	["The yetis live in the cave in the hills north of {area:271}.\nStay in the {area:277}: the cave further north has Mountain and Giant Yetis (32-34) in pairs and {npc:13602}, a level 36 elite."] = "Yeti'ler {area:271}'ın kuzeyindeki tepelerde bulunan mağarada yaşar.\n{area:277} içinde kal: daha kuzeydeki mağarada çift halinde Mountain ve Giant Yetis (32-34) ile 36. seviye elit {npc:13602} var.",

	-- Step 58: Hillsbrad Fields
	-- {area:271} Southshore · {area:286} Hillsbrad Fields
	["West from {area:271} to the {area:286} farms."] = "{area:271}'dan batıya, {area:286} çiftliklerine git.",

	-- Step 59: Hillsbrad council
	-- {area:287} Hillsbrad
	["{area:287} council"] = "{area:287} konseyi",
	-- {item:279386} Sealed Company Request · {area:287} Hillsbrad
	["Use the {item:279386} at the {area:287} council."] = "{item:279386}'i {area:287} konseyinde kullan.",

	-- Step 60: Snapjaws
	["Snapjaws"] = "Snapjaws",
	-- {area:271} Southshore · {area:272} Tarren Mill
	["The Snapjaw turtles bask along the river east of {area:271}, south of {area:272} (Horde)."] = "Snapjaw kaplumbağaları {area:271}'ın doğusunda, {area:272}'in (Horde) güneyinde, nehir boyunca güneşleniyor.",

	-- Step 62: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "{area:1537}'a uç",
	-- {area:271} Southshore
	["{area:271} flight master"] = "{area:271} uçuş ustası",

	-- Step 63: Hall of Explorers
	-- {npc:1356} Prospector Stormpike · {npc:2916} Historian Karnik · {npc:5637} Roetten Stonehammer · {object:32356} Hall of Explorers
	["{npc:1356}, {npc:2916} and {npc:5637} stand in the {object:32356}, north-east of the flight master."] = "{npc:1356}, {npc:2916} ve {npc:5637}, uçuş ustasının kuzeydoğusundaki {object:32356}'da duruyor.",
	["Level 30 and 32 spells"] = "30. ve 32. seviye büyüleri",

	-- Step 66: Sara Balloo
	-- {npc:2695} Sara Balloo · {zone:1455} Ironforge
	["{npc:2695}: for King Magni, on the same {zone:1455} stop"] = "{npc:2695}: aynı {zone:1455} durağında King Magni için",

	-- Step 67: King Magni Bronzebeard
	-- {npc:2784} King Magni Bronzebeard · {npc:2790} Grand Mason Marblesten · {zone:1455} Ironforge
	["{npc:2784}: for {npc:2790}, next door in {zone:1455}"] = "",

	-- Step 68: Grand Mason Marblesten
	-- {npc:2790} Grand Mason Marblesten · {zone:1416} Alterac Mountains
	["{npc:2790}: for {zone:1416} in 30-40/05"] = "",

	-- Step 69: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "{zone:1453}'e giden tram",

	-- Step 70: Elling Trias
	-- {object:2096} Trade District
	["The cheese shop in the {object:2096}."] = "{object:2096}'teki peynir dükkânı.",

	-- Step 71: Dashel Stonefist
	-- {npc:4961} Dashel Stonefist · {object:2100} Old Town
	["{npc:4961} waits in the Pig and Whistle tavern in {object:2100}; he and his two thugs fight you, but stop once beaten."] = "{npc:4961}, {object:2100}'daki Pig and Whistle meyhanesinde bekliyor; o ve iki haydudu seninle dövüşür ama yenilince dururlar.",
	-- {npc:4961} Dashel Stonefist
	["Beat {npc:4961} and his thugs: they give up"] = "{npc:4961} ve haydutlarını yen: pes ederler",

	-- Step 72: The Islander
	-- {npc:5479} Wu Shen · {object:2100} Old Town · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens · {area:392} Ratchet · {zone:1434} Stranglethorn Vale
	["{npc:5479} trains warriors in {object:2100}, beside the Pig and Whistle. {npc:6236} waits on {area:720} in the {zone:1413}, on the way to {area:392} much later (the 40-50 {zone:1434} guide)."] = "{npc:5479}, {object:2100}'da, Pig and Whistle'ın yanında Warrior'ları eğitiyor. {npc:6236} ise {zone:1413}'daki {area:720}'da bekliyor; ona çok daha sonra {area:392}'e giderken uğrarsın ({zone:1434} 40-50 rehberi).",

	-- Step 74: Cathedral of Light
	["Cathedral of Light"] = "Cathedral of Light",

	-- Step 76: Mage Quarter
	-- {npc:2708} Archmage Malin · {npc:4078} Collin Mauren · {object:2164} Slaughtered Lamb · {npc:5081} Connor Rivers · {object:2101} Mage Quarter
	["{npc:2708} and {npc:4078} are in the {object:2164}; {npc:5081} south of the {object:2101}."] = "{npc:2708} ve {npc:4078} {object:2164}'de; {npc:5081} {object:2101}'ın güneyinde.",
	-- {npc:4078} Collin Mauren · {area:2240} Mirage Raceway
	-- plural, as words: Saltstone Basilisks = {npc:4147} Saltstone Basilisk
	["{npc:4078}: the Saltstone Basilisks at the {area:2240} drop the scales, in the next guide"] = "{npc:4078}: pulları bir sonraki rehberde {area:2240}'deki Saltstone Basilisks düşürür",

	-- Step 77: Druid training
	["Druid training"] = "Druid eğitimi",
	-- {zone:1455} Ironforge · {npc:5504} Sheldras Moontree · {zone:1453} Stormwind · {object:2101} Mage Quarter
	["{zone:1455} has no druid trainer: {npc:5504} stands in {zone:1453}, north-west of the {object:2101}."] = "{zone:1455}'da Druid eğitmeni yok: {npc:5504}, {zone:1453}'de, {object:2101}'ın kuzeybatısında duruyor.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Fly to {zone:1453}"] = "{zone:1453}'e uç",
	-- ["North along the road to {area:205}. {npc:1071} and {npc:1075} stand together in the dwarves' camp on the east side of the road; the {object:147516} ruins west of it are full of elites."] = "Yol boyunca kuzeye, {area:205}'a git. {npc:1071} ve {npc:1075}, yolun doğu tarafındaki cüce kampında birlikte duruyor; kampın batısındaki {object:147516} harabeleri elitlerle dolu.",
	-- ["The whelps nest in the hills north-east of the {area:1036}, and the Razormaw raptors hunt the highlands on the way north to {area:205}. The Maddened Rotclaws that roam these hills and the {area:1025} drop the {item:280331} that calls {quest:98283} out.\n{quest:98283} is elite: grouping up is advised."] = "Whelp'ler {area:1036}'ın kuzeydoğusundaki tepelerde yuvalanır, Razormaw raptor'ları da kuzeye, {area:205}'a giden yoldaki yaylalarda avlanır. Bu tepelerde ve {area:1025}'te dolaşan Maddened Rotclaws, {quest:98283}'i ortaya çıkaran {item:280331}'i düşürür.\n{quest:98283} elit: grup kurman önerilir.",
	-- ["{zone:1455} flight master"] = "{zone:1455} uçuş ustası",
}
