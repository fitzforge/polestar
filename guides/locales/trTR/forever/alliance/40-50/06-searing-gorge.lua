-- Turkish (trTR): the guide forever/alliance/40-50/06-searing-gorge (forever/alliance/40-50/06-searing-gorge.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "{zone:1455}'a",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {area:144} Thelsamar
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn for the short gryphon flight to {area:144}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "{zone:1455} hanı",

	-- Step 2: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "{area:144}'a uç",

	-- Step 3: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "{zone:1427}'a giriş",

	-- Step 4: Searing Gorge
	["The Grimesilt outhouse"] = "Grimesilt tuvalet kulübesi",

	-- Step 5: The Grimesilt outhouse
	-- {area:144} Thelsamar · {zone:1418} Badlands · {area:340} Kargath · {zone:1427} Searing Gorge · {area:247} Grimesilt Dig Site · {item:4306} Silk Cloth
	-- plural, as words: Dark Iron Geologists = {npc:5839} Dark Iron Geologist
	["From {area:144} ride south into the {zone:1418}, then west past the Horde town of {area:340} (give it room) and up the trail into {zone:1427}: the {area:247} is just inside, in the south-east. The prisoner in the wooden outhouse wants 15 {item:4306} and eight dead Dark Iron Geologists from the dig site around it. The outhouse also opens with the key, if you found one."] = "{area:144}'dan güneye, {zone:1418} bölgesine git, sonra batıya, Horde kasabası {area:340}'ın yanından geç (ondan uzak dur) ve patikadan yukarı {zone:1427}'a çık: {area:247} hemen girişte, güneydoğuda. Ahşap tuvalet kulübesindeki tutsak 15 {item:4306} istiyor ve çevresindeki kazı alanında sekiz Dark Iron Geologist öldürmeni bekliyor. Bir anahtar bulduysan tuvalet kulübesi onunla da açılır.",

	-- Step 6: The Grimesilt outhouse
	-- {quest:4450} Ledger from Tanaris · {item:11727} Goodsteel Ledger
	["{quest:4450}: {item:11727} right beside the outhouse"] = "",

	-- Step 7: Glassweb Spiders
	-- plural, as words: Glassweb Spiders = {npc:5856} Glassweb Spider
	["Glassweb Spiders"] = "",
	-- {area:247} Grimesilt Dig Site
	-- plural, as words: Glassweb Spiders = {npc:5856} Glassweb Spider · Solid Crystal Leg Shafts = {item:11725} Solid Crystal Leg Shaft
	["Sweep the south-eastern hills just outside the {area:247} for Glassweb Spiders (43-45) until you have 20 Solid Crystal Leg Shafts."] = "",

	-- Step 8: Dorius Stonetender
	-- {area:247} Grimesilt Dig Site · {area:1959} Dustfire Valley · {object:175704} Singed Letter
	["Dorius stands by the road beside the {area:247}. The escort runs north-east to {area:1959}, and the {object:175704} he leaves on the road takes the hand-in."] = "Dorius, {area:247} yanında, yolun kenarında durur. Eskort kuzeydoğuya, {area:1959}'ye kadar sürer; görev, yolda bıraktığı {object:175704} üzerinden teslim edilir.",
	-- {npc:8256} Curator Thorius · {zone:1455} Ironforge
	["For {npc:8256} in {zone:1455}, at the end of this guide"] = "Bu rehberin sonunda, {zone:1455}'daki {npc:8256} için",

	-- Step 9: Thorium Point
	-- {area:1446} Thorium Point
	["Ride west along the north of the Gorge to {area:1446}, the scaffolded camp on the north-west rim."] = "Boğazın kuzeyi boyunca batıya, kuzeybatı kenarındaki iskeleli kamp {area:1446}'e git.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "{object:179827} panosu",

	-- Step 11: Zamael Lunthistle
	-- {npc:8436} Zamael Lunthistle · {area:1442} Firewatch Ridge · {area:1446} Thorium Point · {npc:8282} Highlord Mastrogonde · {quest:3377} Prayer to Elune
	-- plural, as words: Twilight Fire Guards = {npc:5861} Twilight Fire Guard
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:8436} stands inside the Twilight camp at {area:1442}, west of {area:1446}, among Twilight Fire Guards, Idolaters and Geomancers (level 48-49 elites), with {npc:8282} (level 51, rare elite) beside him: {quest:3377} needs a group of 4. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:8436}, {area:1446}'in batısında, {area:1442}'deki Twilight kampının içinde, Twilight Fire Guard, Idolater ve Geomancer'ların (48-49. seviye elitler) arasında duruyor; yanında {npc:8282} (51. seviye, nadir elit) var: {quest:3377} görevi için 4 kişilik grup gerekir. Yalnızsan atla.",

	-- Step 14: Prayer to Elune: the page
	-- {quest:3378} Prayer to Elune
	["{quest:3378}: the page"] = "{quest:3378}: sayfa",
	-- {npc:8436} Zamael Lunthistle · {quest:3378} Prayer to Elune
	["The Twilight elites of {npc:8436}'s camp drop the {quest:3378} page, about one in five: keep the group together here until one drops."] = "{npc:8436}'ın kampındaki Twilight elitleri {quest:3378} sayfasını yaklaşık beşte bir ihtimalle düşürür: biri düşene kadar grubu burada bir arada tut.",

	-- Step 15: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands on the rim of the Cauldron, south of {area:1446}. Listen to his story."] = "{npc:8479}, {area:1446}'in güneyinde, Cauldron'un kenarında duruyor. Hikâyesini dinle.",

	-- Step 18: Heavy War Golems: Cauldron rim
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems: Cauldron rim"] = "",
	-- {npc:8479} Velarok Windblade · {item:10511} Golem Oil · {npc:8283} Slave Master Blackheart
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems patrol the upper Cauldron rim below {npc:8479} along this four-point loop and drop {item:10511} too — pull the level 49 golems one at a time and watch for {npc:8283} (rare, 50) patrolling the rim. If the rim is contested, you can optionally ride down the Cauldron ramp for extra golems on the floor, staying clear of Dark Iron Sentries and Scald (rare, 49)."] = "",

	-- Step 19: Magma and Blazing Elementals
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental
	["Magma and Blazing Elementals"] = "",
	-- {area:1443} Slag Pit
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental · Infernus Siege Giants = {npc:228722} Infernus Siege Giant
	["Magma and Blazing Elementals roam the open lava floor east of the Cauldron along this loop and drop Hearts of Flame, staying away from the {area:1443} elites and patrolling Infernus Siege Giants."] = "",

	-- Step 21: Dark Iron Taskmasters
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster
	["Dark Iron Taskmasters"] = "Dark Iron Taskmasters",
	-- {area:1443} Slag Pit
	["Pull Taskmasters (46-47) singly on the open ledges around the Cauldron first; if you still need a few, take the lift (the scaffold cars) down into the {area:1443} below, where four more stand."] = "",

	-- Step 22: Dark Iron Slavers
	-- plural, as words: Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	["Dark Iron Slavers"] = "Dark Iron Slavers",
	["Careful: Slavers (44-45) can net you and call allies within 15 yards. A Taskmaster or Steamsmith may stand beside one: wait for a clean solo pull from the outer edges."] = "",

	-- Step 23: The furnaces and southern ridges
	["The furnaces and southern ridges"] = "Ocaklar ve güney sırtları",
	-- {item:18959} Smithing Tuyere · {item:11818} Grimesilt Outhouse Key
	["The Steamsmiths at the furnaces carry the {item:18959}; the Lookouts on the south-eastern ridge around 52.5,58.4 carry the Spyglass (keep clear of the level 48 elite Dark Iron Sentries by the four sentry towers and any patrolling siege giant). Keep the {item:11818} if a dwarf drops it."] = "",

	-- Step 24: Thorium Plated Daggers
	-- plural, as words: Thorium Plated Daggers = {item:10551} Thorium Plated Dagger
	["Thorium Plated Daggers"] = "Thorium Plated Daggers",
	-- {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith · Thorium Plated Daggers = {item:10551} Thorium Plated Dagger
	["Dark Iron Steamsmiths at the surface furnaces carry Thorium Plated Daggers as well as the {item:18959}. Pull from the outside of the camp."] = "Yüzeydeki ocaklarda bulunan Dark Iron Steamsmith'ler {item:18959} yanında Thorium Plated Dagger da taşır. Kampın dışından çek.",

	-- Step 26: Searing Lava Spiders
	-- plural, as words: Searing Lava Spiders = {npc:5858} Searing Lava Spider
	["Searing Lava Spiders"] = "Searing Lava Spiders",
	-- plural, as words: Searing Lava Spiders = {npc:5858} Searing Lava Spider
	["Ride south-west onto the lava plateaus for the Searing Lava Spiders (47-49). Pull them one at a time, staying along this western stretch away from the Anvilrage elites to the east and Smoldar (rare, 50) to the north-east."] = "",

	-- Step 27: Weathered Etching
	-- {object:441061} Weathered Etching · {npc:7506} Bloodmage Lynnore · {area:1438} Nethergarde Keep · {npc:8282} Highlord Mastrogonde · {area:1442} Firewatch Ridge
	-- plural, as words: Twilight Geomancers = {npc:5862} Twilight Geomancer
	["Just west of the lava plateaus, examine the {object:441061} on the western slope: its note hands in to {npc:7506} on the road out of {area:1438} at the end of this guide.\nCareful: Twilight Geomancers (49-50, elite) and {npc:8282} (51, rare elite) hold {area:1442} just north-east of the etching: approach from the lava slope and pull back west if a patrol nears."] = "",

	-- Step 30: Searing Gorge: kill these as you meet them
	-- {zone:1427} Searing Gorge
	["{zone:1427}: kill these as you meet them"] = "{zone:1427}: bunları karşına çıktıkça öldür",
	-- {area:1443} Slag Pit · {npc:14621} Overseer Maltorius
	-- plural, as words: Incendosaurs = {npc:9318} Incendosaur
	["{area:1443} opens in the north of the Cauldron. The Secret Plans lie on its upper ledge; Incendosaurs swim in the lava pools further in, so pull them to the edge. Stay clear of {npc:14621} and his elite guards deep inside."] = "{area:1443}, Cauldron'un kuzeyinde açılıyor. Secret Plans üst çıkıntısında duruyor; daha içerideki lav havuzlarında Incendosaur'lar yüzüyor, onları kenara çek. Derinlerdeki {npc:14621} ve elit korumalarından uzak dur.",
	-- {item:18922} Secret Plans: Fiery Flux
	["{item:18922}; below ground"] = "{item:18922}; yerin altında",

	-- Step 31: Searing Gorge: kill these as you meet them
	-- {npc:14621} Overseer Maltorius
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:14621} is a level 50 elite: most classes solo it at level 52, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:14621} 50. seviye bir elit: çoğu sınıf onu 52. seviyede tek başına keser, ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi sana yaratık keserek geri kazandırır.",

	-- Step 34: The Flame's Casing
	-- {npc:5860} Twilight Dark Shaman
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:5860} (level 50 elite) needs a group of 3. Skip it if you are alone: the route has you grind the XP back."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:5860} (50. seviye elit) için 3 kişilik grup gerekir. Yalnızsan atla: rota bu XP'yi sana yaratık keserek geri kazandırır.",

	-- Step 36: The Torch of Retribution
	-- {npc:8479} Velarok Windblade
	["Listen to {npc:8479}'s story once more."] = "{npc:8479}'in hikâyesini bir kez daha dinle.",

	-- Step 37: Velarok Windblade
	-- {quest:3453} The Torch of Retribution · {npc:8479} Velarok Windblade · {quest:3462} Squire Maltrake
	["{quest:3453} lies on the ground at {npc:8479}'s feet; {quest:3462} stands beside him."] = "{quest:3453}, {npc:8479}'in ayaklarının dibinde, yerde duruyor; {quest:3462} ise hemen yanında.",
	-- {quest:3462} Squire Maltrake · {area:1446} Thorium Point
	["{quest:3462}: hand it in on the way back to {area:1446}"] = "{quest:3462}: {area:1446}'e dönerken teslim et",

	-- Step 38: Sentry Braziers
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["Sentry Braziers"] = "Sentry Braziers",
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["The four Sentry Braziers sit along the rim of the Cauldron, from the south-west round to the south-east."] = "Dört Sentry Brazier, Cauldron'un kenarı boyunca güneybatıdan güneydoğuya doğru dizilidir.",

	-- Step 39: Margol's Horn
	-- {quest:3181} The Horn of the Beast
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:3181} needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {quest:3181} görevi için 2 kişilik grup gerekir. Yalnızsan atla: rota bu XP'yi sana yaratık keserek geri kazandırır.",
	["Below ground"] = "Yer altında",

	-- Step 41: Squire Maltrake
	-- {npc:8509} Squire Maltrake · {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8509} and the dragonflight's hoard are beside {npc:8479}, on the rim south of {area:1446}."] = "{npc:8509} ve ejderha soyunun hazinesi, {area:1446}'in güneyindeki kenarda, {npc:8479}'in yanında.",
	-- {object:149502} Hoard of the Black Dragonflight · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous · {zone:1428} Burning Steppes
	["The {object:149502} it gives holds a {item:10575}: keep it for {npc:9459} in the {zone:1428}"] = "Verdiği {object:149502} içinde bir {item:10575} var: onu {zone:1428} bölgesindeki {npc:9459} için sakla",

	-- Step 43: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "{area:1537}'a uç",
	-- {area:1446} Thorium Point
	["{area:1446} flight master"] = "{area:1446} uçuş ustası",

	-- Step 44: Hall of Explorers
	-- {npc:8256} Curator Thorius · {quest:3371} Dwarven Justice · {npc:8417} Dying Archaeologist · {area:1443} Slag Pit
	["{npc:8256}: {quest:3371}, for the {npc:8417} in the {area:1443}"] = "",
	-- {npc:9616} Laris Geardawdle · {zone:1448} Felwood
	["{npc:9616}: the oozes are in {zone:1448}, keep it"] = "{npc:9616}: ooze'lar {zone:1448} bölgesinde, elinde tut",

	-- Step 45: Mystic Ward
	-- {zone:1447} Azshara
	["Four rune rubbings in {zone:1447}: keep it"] = "{zone:1447} bölgesinde dört rün kopyası: elinde tut",

	-- Step 46: Mystic Ward: Azshara class errands
	-- {object:32362} Mystic Ward · {zone:1447} Azshara
	["{object:32362}: {zone:1447} class errands"] = "",
	-- {npc:11406} High Priest Rohan · {zone:1447} Azshara
	["{npc:11406}: for Ogtinc in {zone:1447}, keep it"] = "",
	-- {npc:7312} Dink · {npc:8395} Sanath Lim-yo · {zone:1447} Azshara
	["{npc:7312}, the mage trainer: for {npc:8395} in {zone:1447}, keep it"] = "",

	-- Step 47: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 48: Xiggs Fuselighter
	-- {object:32359} Military Ward
	["Xiggs waits in the {object:32359}."] = "Xiggs, {object:32359} içinde bekliyor.",

	-- Step 49: Fly to Thorium Point
	-- {area:1446} Thorium Point
	["Fly to {area:1446}"] = "",
	-- {area:1446} Thorium Point · {npc:8417} Dying Archaeologist · {area:1443} Slag Pit · {area:1438} Nethergarde Keep
	["Fly back to {area:1446} for the quick hand-in to the {npc:8417} in the {area:1443} before heading south to {area:1438}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "{zone:1455} uçuş ustası",

	-- Step 50: Dying Archaeologist
	-- {area:1443} Slag Pit · {npc:8417} Dying Archaeologist
	["Drop into the northern {area:1443} entrance and speak with the {npc:8417} at 41.0,25.7 (skip his group follow-up Release Them)."] = "",
	-- {npc:8417} Dying Archaeologist
	["{npc:8417}, below ground"] = "",

	-- Step 51: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "{area:1438}'e uç",
	-- {area:1438} Nethergarde Keep · {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows
	["Fly down to {area:1438} for the {zone:1419} hand-ins and {zone:1435} on your way to Kalimdor."] = "",

	-- Step 52: Lieutenant Connar
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {area:1440} Serpent's Coil · {zone:1419} Blasted Lands
	["{npc:266524} stands inside {area:1438} where the gryphon lands (leave his {area:1440} follow-up for the later {zone:1419} pass at 55+)."] = "",

	-- Step 53: Bloodmage Lynnore
	-- {area:1438} Nethergarde Keep · {zone:1435} Swamp of Sorrows · {npc:7506} Bloodmage Lynnore · {zone:1419} Blasted Lands
	["On the ride north out of {area:1438} toward the {zone:1435}, stop by {npc:7506} at the camp beside the northern road (leave Chains That Bind for the later {zone:1419} pass)."] = "",

	-- Step 54: Jarquia
	-- {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows · {npc:9916} Jarquia · {item:11723} Goodsteel's Balanced Flameberge
	["Ride north out of {zone:1419} and east to the {zone:1435} coast around 91.2,65.4: kill {npc:9916} (level 46) for {item:11723}."] = "",

	-- Step 55: A Soggy Scroll
	-- {zone:1435} Swamp of Sorrows · {object:2553} A Soggy Scroll
	["Ride west across the {zone:1435} to the bridge at the western border (22.7,48.1): {object:2553} sits under the bridge."] = "",

	-- Step 56: A Soggy Scroll
	-- {quest:624} Cortello's Riddle · {object:2555} Musty Scroll · {zone:1445} Dustwallow Marsh
	["{quest:624}: {object:2555} in {zone:1445}, next guide"] = "",

	-- Step 57: Darkshire
	-- {zone:1430} Deadwind Pass · {area:42} Darkshire · {area:150} Menethil Harbor
	["Ride west through {zone:1430} to {area:42} for the flight to {area:150}."] = "",
	-- {area:42} Darkshire
	["{area:42} flight master"] = "{area:42} uçuş ustası",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Careful: Slavers can net you and call allies within 15 yards. A Taskmaster or Steamsmith may be standing beside one. Wait for a clear pull or leave the pack; don't descend into the Cauldron for this bounty."] = "Dikkat: Slaver'lar seni ağla tutup 15 yard içindeki müttefiklerini çağırabilir. Birinin yanında bir Taskmaster veya Steamsmith duruyor olabilir. Temiz bir çekiş için bekle ya da o grubu bırak; bu ödül için Cauldron'a inme.",
	-- ["Culling the Competition"] = "Culling the Competition",
	-- ["Golems and elementals"] = "Golemler ve elementaller",
	-- ["Heavy War Golems patrol the floor of the Cauldron below {npc:8479}; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts."] = "{npc:8479}'in aşağısında, Cauldron'un tabanında Heavy War Golem'ler devriye geziyor; aralarında Magma Elemental'ler süzülüyor. Yağı golemler ve elementaller, kalpleri ise elementaller düşürür.",
	-- ["If you skipped The {item:3985} or Facing Negolash, grind here to level 48.27 to stay on the route's plan."] = "The {item:3985} veya Facing Negolash görevlerini atladıysan, rotanın planında kalmak için burada 48,27. seviyeye kadar yaratık kes.",
	-- ["Level 48.27"] = "Seviye 48,27",
	-- ["Level 48.66"] = "Seviye 48,66",
	-- ["Level 48.98"] = "Seviye 48,98",
	-- ["Still under level 48.66 after the {area:1443} (a solo player usually is; a group's Culling the Competition or {quest:7701} covers it)? Top up on the Incendosaurs (47) in the {area:1443}'s lava pools, pulled to the edge.\nCareful: {npc:14621} (50, elite) and his elite guards hold the {area:1443}'s depths: keep to the pools near the entrance and don't follow the tunnels in."] = "{area:1443}'ten sonra hâlâ 48,66. seviyenin altında mısın (tek başına oynayan biri genelde öyledir; bir grubun yaptığı Culling the Competition veya {quest:7701} bunu karşılar)? Eksiğini {area:1443}'in lav havuzlarındaki Incendosaur'ları (47) kenara çekip keserek tamamla.\nDikkat: {area:1443}'in derinliklerini {npc:14621} (50, elit) ve elit korumaları tutuyor: girişe yakın havuzlarda kal ve tünellerden içeri girme.",
	-- ["Still under level 48.98 (a solo player usually is; a group's {quest:3452} covers it)? Top up on the Searing Lava Spiders (47-48) of the western plateaus, away from the {object:147516} camps.\nCareful: Magma Elementals (46-48) drift among the spiders: pull one at a time. Keep south of the Twilight camp at {area:1442}, whose cultists are elites."] = "Hâlâ 48,98. seviyenin altında mısın (tek başına oynayan biri genelde öyledir; bir grubun yaptığı {quest:3452} bunu karşılar)? Eksiğini batı platolarındaki Searing Lava Spider'ları (47-48) {object:147516} kamplarından uzakta keserek tamamla.\nDikkat: Örümceklerin arasında Magma Elemental'ler (46-48) süzülüyor: tek tek çek. Tarikatçıları elit olan {area:1442}'deki Twilight kampının güneyinde kal.",
	-- ["Take the bounty from the board only if you want to hunt the linked dwarf packs with a group."] = "Ödül ilanını panodan yalnızca birbirine bağlı Dwarf gruplarını bir grupla avlamak istiyorsan al.",
	-- ["The Steamsmiths at the furnaces carry the {item:18959}; the Lookouts on the southern ridges carry the Spyglass. Keep the {item:11818} if a dwarf drops it."] = "Ocaklardaki Steamsmith'ler {item:18959} taşır; güney sırtlarındaki Lookout'lar ise Spyglass taşır. Bir Dwarf {item:11818} düşürürse sakla.",
	-- ["The prisoner's next task, Ledger from {zone:1446}, sends you to the {zone:1435} and {zone:1445}: skip it."] = "Tutsağın sonraki görevi Ledger from {zone:1446}, seni {zone:1435} ve {zone:1445} bölgelerine gönderiyor: atla.",
	-- ["The spiders roam the plateaus and lava pools south of {npc:8436}, on the way to {npc:8479}."] = "Örümcekler {npc:8436}'ın güneyindeki platolarda ve lav havuzlarında, {npc:8479}'e giden yol üzerinde dolaşıyor.",
	-- ["With your group, look for Taskmasters on the open ledges first. Last stop, if you still need some: take the lift (the scaffold cars) down into the {area:1443} below, where four more stand."] = "Grubunla önce açıktaki çıkıntılarda Taskmaster ara. Hâlâ eksiğin varsa son durak: asansörle (iskele vagonları) aşağıdaki {area:1443}'e in; orada dört tane daha duruyor.",
	-- ["grind on {npc:5839}"] = "{npc:5839} keserek XP topla",
	-- ["grind on {npc:5858}"] = "{npc:5858} keserek XP topla",
	-- ["grind on {npc:9318}"] = "{npc:9318} keserek XP topla",
}
