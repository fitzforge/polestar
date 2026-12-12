-- Turkish (trTR): the guide forever/horde/40-50/03-feralas (forever/horde/40-50/03-feralas.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1454} Orgrimmar · {area:1099} Camp Mojache · {area:511} Wyrmbog · {area:496} Brackenwall Village
	["{zone:1454}'s hand-ins, {area:1099}'s Muisek vessel, then Dustwallow's {area:511} and {area:496}."] = "{zone:1454} teslimleri, {area:1099} kampındaki Muisek kabı, ardından Dustwallow'daki {area:511} ve {area:496}.",
	["Takes you to level 47"] = "Seni 47. seviyeye çıkarır",
	-- {zone:1446} Tanaris
	["Then on to {zone:1446}"] = "Ardından {zone:1446}'e",
	["Stays on the main route"] = "Ana rotada kalır",
	-- {zone:2652} Shen'dralas · {zone:1446} Tanaris
	["Skips {zone:2652}: about a dozen fewer quests, a third of a level lower into {zone:1446}"] = "{zone:2652}'ı atlar: yaklaşık bir düzine daha az görev, {zone:1446}'e üçte bir seviye daha düşük girersin",

	-- Step 1: Orgrimmar
	-- {object:172960} Cleft of Shadow · {object:172958} Valley of Honor
	["From the flight master: the {object:172960}, then the Drag, then the {object:172958}."] = "Uçuş ustasından: {object:172960}, sonra Drag, sonra {object:172958}.",
	-- {npc:6986} Dran Droffers
	["{npc:6986}, the Drag"] = "{npc:6986}, Drag",
	-- {zone:1425} Hinterlands
	["for the {zone:1425}, around level 49"] = "{zone:1425} için, 49. seviye civarında",

	-- Step 2: Zilzibin Drumlore
	-- {npc:7010} Zilzibin Drumlore · {quest:7731} Stinglasher
	["{npc:7010}, the Drag (catch-up if you already finished {quest:7731})"] = "",

	-- Step 4: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {area:1638} Thunder Bluff · {area:1099} Camp Mojache
	["Your trainer is in {area:1638}, on the way to {area:1099}."] = "Eğitmenin {area:1099} yolu üzerinde, {area:1638}'ta.",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 6: Fly to Brackenwall Village
	-- {area:496} Brackenwall Village
	["Fly to {area:496}"] = "{area:496} köyüne uç",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456} uçuş ustası",

	-- Step 8: Brackenwall Village
	-- {npc:4500} Overlord Mok'Morokk · {npc:4502} Tharg · {npc:4883} Krak · {npc:4501} Draz'Zilb · {area:511} Wyrmbog
	-- was: ["{npc:4500}, {npc:4502} and {npc:4501} (below ground) are in the village; their quests are for the {area:511} on this trip."] = "{npc:4500}, {npc:4502} ve {npc:4501} (yeraltında) köyde; görevleri bu turda {area:511} içindir."
	["{npc:4500}, {npc:4502}, {npc:4883} and {npc:4501} (below ground) are in the village; their quests are for the Bloodfen raptors and {area:511} on this trip."] = "",
	-- {npc:4883} Krak · {quest:98192} Skin Careful, Skin Sharp
	["{npc:4883}: {quest:98192}, Bloodfen raptors on the way south to Mudsprocket"] = "",
	-- {npc:4501} Draz'Zilb
	["{npc:4501}, below ground"] = "Yeraltında {npc:4501}",

	-- Step 9: Bloodfen raptors
	["Bloodfen raptors"] = "",
	-- {object:2555} Musty Scroll · {area:498} Bloodfen Burrow
	-- plural, as words: Bloodfen Razormaws = {npc:4356} Bloodfen Razormaw
	["Ride south-west toward the {object:2555} and Mudsprocket: Bloodfen Razormaws and Lashtails (39-40) roam the marsh around {area:498}."] = "",
	-- {item:279601} Intact Raptor Hide
	-- plural, as words: Bloodfen Razormaws = {npc:4356} Bloodfen Razormaw
	["{item:279601}, from Bloodfen Razormaws and Lashtails"] = "",

	-- Step 10: Dustwallow Marsh
	-- {object:2555} Musty Scroll
	["The {object:2555}"] = "{object:2555}",

	-- Step 11: The Musty Scroll
	-- {object:2555} Musty Scroll
	["Ride south-west to the {object:2555}."] = "Güneybatıya, {object:2555}'a git.",
	-- {object:2555} Musty Scroll
	["the {object:2555}"] = "{object:2555}",
	-- {area:498} Bloodfen Burrow
	["Inside {area:498}"] = "{area:498} içinde",

	-- Step 12: The Musty Scroll
	-- {object:2555} Musty Scroll
	["The {object:2555} lies to the south-west."] = "{object:2555} güneybatıda duruyor.",

	-- Step 13: Mudsprocket
	["Mudsprocket"] = "Mudsprocket",
	-- {object:2555} Musty Scroll · {area:511} Wyrmbog · {npc:270723} Drazzit Dripvalve · {npc:270727} Gizzix Grimegurgle · {item:280092} Wyrmtail
	["South-east from the {object:2555} to Mudsprocket, the goblin camp at the {area:511}'s western edge: {npc:270723} and {npc:270727} stand together in the camp. Their whelps, scales and {item:280092} come on the same {area:511} loop as Brackenwall's quests."] = "{object:2555}'dan güneydoğuya, {area:511} bataklığının batı kenarındaki Mudsprocket adlı goblin kampına git: {npc:270723} ve {npc:270727} kampta birlikte duruyor. İstedikleri ejderha yavruları, pullar ve {item:280092}, Brackenwall görevleriyle aynı {area:511} turunda toplanır.",

	-- Step 14: The Dragonmurk: kill these as you meet them
	-- {area:510} The Dragonmurk
	["{area:510}: kill these as you meet them"] = "{area:510}: karşına çıktıkça bunları öldür",
	-- {area:511} Wyrmbog · {item:280092} Wyrmtail
	["East through the {area:511}: the Firemane scouts and ash tails roam its northern edge with the Searing hatchlings and whelps; the scalebanes guard the dragon caves further south-east. Mok'Morokk's snuff, grog and strongbox lie in the dragonkin camps. The {item:280092} grows in the bog just east of Mudsprocket."] = "{area:511} boyunca doğuya: Firemane scout'lar ve ash tail'lar, Searing hatchling'ler ve whelp'lerle birlikte kuzey kenarında dolaşır; scalebane'ler daha güneydoğudaki ejderha mağaralarını korur. Mok'Morokk'un enfiyesi, grog'u ve kasası ejderha soyu kamplarında duruyor. {item:280092}, Mudsprocket kampının hemen doğusundaki bataklıkta yetişir.",
	-- {npc:4329} Firemane Scout · {area:510} The Dragonmurk
	["{npc:4329} walks around {area:510}: look inside the circle on the map"] = "{npc:4329} {area:510} çevresinde dolaşır: haritadaki çemberin içine bak",
	["Below ground"] = "Yer altında",

	-- Step 15: Mudsprocket
	["Back to Mudsprocket before you ride north."] = "Kuzeye gitmeden önce Mudsprocket kampına dön.",

	-- Step 16: Brackenwall Village
	["Ride back north to Brackenwall."] = "Kuzeye, Brackenwall'a geri dön.",

	-- Step 17: Onyxia's eggs
	["Onyxia's eggs"] = "Onyxia'nın yumurtaları",
	-- {area:511} Wyrmbog
	["The Eggs of Onyxia lie in the dragon caves in the {area:511}'s south-east, guarded by the scalebanes; smash five."] = "Eggs of Onyxia, {area:511} bataklığının güneydoğusundaki ejderha mağaralarında, scalebane'lerin koruması altında duruyor; beş tanesini kır.",

	-- Step 18: Muckshell crabs
	["Muckshell crabs"] = "Muckshell yengeçleri",
	-- plural, as words: Muckshell Razorclaws = {npc:4405} Muckshell Razorclaw
	["On the way back north from the dragon caves, the Muckshell Razorclaws and Pincers (41-44) crowd the shallows just north of the caves; about one in twenty carries the Jeweled Pendant Marg Speaks asks for."] = "Ejderha mağaralarından kuzeye dönerken Muckshell Razorclaw'lar ve Pincer'lar (41-44) mağaraların hemen kuzeyindeki sığlıkları doldurur; yaklaşık yirmide biri Marg Speaks görevinin istediği Jeweled Pendant'ı taşır.",

	-- Step 19: Gizmorium Shipping Crate
	-- {item:5862} Seaforium Booster · {object:20727} Gizmorium Shipping Crate · {area:2240} Mirage Raceway
	["Just north of the Muckshell shore, loot the {item:5862} from the {object:20727} for Razzeric at {area:2240} (handed in on the next guide)."] = "",

	-- Step 20: Deadmire
	-- {area:496} Brackenwall Village · {quest:1205} Deadmire · {npc:3441} Melor Stonehoof · {zone:1456} Thunder Bluff
	["On the ride back north-west to {area:496}, kill {quest:1205} (45) in the central marsh for {npc:3441} (handed in at {zone:1456} on 40-50/06)."] = "",

	-- Step 21: Brackenwall Village
	-- {npc:4791} Nazeer Bloodpike · {item:5942} Jeweled Pendant
	["{npc:4791}: the {item:5942}"] = "{npc:4791}: {item:5942}",
	-- {npc:4047} Zor Lonetree · {zone:1454} Orgrimmar · {zone:1447} Azshara
	["for {npc:4047} in {zone:1454}, on the {zone:1447} guide's {zone:1454} stop"] = "{zone:1454}'daki {npc:4047} için, {zone:1447} rehberinin {zone:1454} durağında",
	-- {quest:3128} Natural Materials · {zone:1444} Feralas
	["Keep {quest:3128} and Improved Quality: {zone:1444}' sprites, hippogryphs, Zorbin's coast and the Rage Scar yetis come on your {zone:1444} loop at about 51, with the Muisek chain."] = "{quest:3128} ve Improved Quality görevlerini elinde tut: {zone:1444} bölgesindeki sprite'lar, hipogrifler, Zorbin'in kıyısı ve Rage Scar yetileri, yaklaşık 51. seviyedeki {zone:1444} turunda Muisek zinciriyle birlikte sırası gelir.",

	-- Step 22: Challenge Overlord Mok'Morokk
	-- {quest:1173} Challenge Overlord Mok'Morokk · {npc:4500} Overlord Mok'Morokk · {npc:4501} Draz'Zilb
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:1173} needs a group of 3. Skip it if you are alone: the route has you grind the XP back.\n{npc:4500} is elite: grouping up is advised. Beat him down until he gives up, then report to {npc:4501}."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {quest:1173} üç kişilik bir grup ister. Yalnızsan atla: rota bu XP'yi yaratık keserek geri kazanmanı sağlar.\n{npc:4500} elit: grup kurman önerilir. Pes edene kadar onu hırpala, sonra {npc:4501}'e rapor ver.",

	-- Step 23: Camp Mojache
	-- {area:1099} Camp Mojache · {zone:1444} Feralas · {zone:1446} Tanaris · {area:496} Brackenwall Village · {npc:8115} Witch Doctor Uzer'i · {area:1101} The Writhing Deep · {area:976} Gadgetzan
	["Hearth back to {area:1099} (your Hearthstone is still bound there from the {zone:1444} & {zone:1446} guide), or fly from {area:496} if it is cooling down: {npc:8115} takes his delivery, then clear {area:1101} just south-east of camp before the {zone:1446} guide flies straight to {area:976}."] = "",
	-- {zone:1425} Hinterlands
	["for the {zone:1425} owlbeasts, around level 49"] = "{zone:1425} owlbeast'leri için, 49. seviye civarında",

	-- Step 24: The Writhing Deep
	-- {area:1099} Camp Mojache · {quest:7731} Stinglasher
	["The Zukk'ash hive burrows into the hills just south-east of {area:1099}; {quest:7731} (47) waits in its deepest chamber. Clear the hive around him and pull him alone at full health."] = "",

	-- Step 26: Hadoken Swiftstrider: Zukk'ash Report
	-- {npc:7875} Hadoken Swiftstrider · {npc:7010} Zilzibin Drumlore · {zone:1454} Orgrimmar
	["{npc:7875}: for {npc:7010} in {zone:1454} on 40-50/06"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Fly to {area:1099}"] = "{area:1099} kampına uç",
	-- ["Fly to {area:1099} (or hearth there, if your hearthstone is ready: it is still bound there from the {zone:1444} & {zone:1446} guide)."] = "{area:1099} kampına uç (ya da Hearthstone'un hazırsa onunla oraya dön: {zone:1444} & {zone:1446} rehberinden beri hâlâ oraya bağlı).",
	-- ["Level 45.37"] = "Seviye 45.37",
	-- ["No Muisek vessel to bring Uzer'i (you didn't take the {zone:1444} & {zone:1446} guide's chain): fly from here straight to {area:496}."] = "Uzer'i için Muisek kabın yoksa ({zone:1444} & {zone:1446} rehberinin zincirini yapmadın): buradan doğrudan {area:496} köyüne uç.",
	-- ["grind on {npc:4329}"] = "{npc:4329} keserek XP topla",
	-- ["{area:1099} flight master"] = "{area:1099} uçuş ustası",
	-- ["{npc:4500}'s challenge, back in Brackenwall, needs a group of three. Alone, grind the Firemane scouts here on the {area:511}'s northern edge to level 45.37 before you ride back north, so you don't come back down for it. Or, with a group, run the {area:978} dungeon instead."] = "Brackenwall'daki {npc:4500}'un meydan okuması üç kişilik bir grup ister. Tek başınaysan kuzeye dönmeden önce burada, {area:511} bataklığının kuzey kenarında Firemane scout'ları 45.37. seviyeye kadar kes; böylece bunun için tekrar aşağı inmek zorunda kalmazsın. Ya da grubun varsa onun yerine {area:978} zindanını yap.",
	-- ["{npc:4500}, {npc:4502} and {npc:4501} (below ground) are in the village; their quests are for the {area:511} on this trip."] = "{npc:4500}, {npc:4502} ve {npc:4501} (yeraltında) köyde; görevleri bu turda {area:511} içindir.",
	-- ["{npc:7010}, the Drag"] = "{npc:7010}, Drag",
}
