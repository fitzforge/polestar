-- Turkish (trTR): the guide forever/collectibles/pets/mechanical-chicken (forever/collectibles/pets/mechanical-chicken.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: OOX-22/FE Distress Beacon in Feralas
	-- {item:8705} OOX-22/FE Distress Beacon · {zone:1444} Feralas
	["{item:8705} in {zone:1444}"] = "{zone:1444} bölgesinde {item:8705}",
	-- {zone:1444} Feralas · {area:1108} Forgotten Coast
	-- plural, as words: Coast Crawl Snapclaws = {npc:5327} Coast Crawl Snapclaw · Sprite Dragons = {npc:5276} Sprite Dragon
	["Each robot starts with a distress beacon that mobs in its zone drop, about one kill in 40 to 100 in Classic's data. In {zone:1444} the best are the Coast Crawl Snapclaws and Deepseers (levels 43-45) on the {area:1108} and the Sprite Dragons (47-48), about 2.5%; ogres, harpies, naga and Grimtotems drop it about 1%. You can loot it from level 40."] = "Her robot, kendi bölgesindeki yaratıkların düşürdüğü bir imdat işaretiyle başlar; Classic verilerine göre yaklaşık 40 ila 100 öldürmede bir. {zone:1444} bölgesinde en iyileri {area:1108} kıyısındaki Coast Crawl Snapclaws ve Deepseers (43-45. seviye) ile Sprite Dragons (47-48), yaklaşık %2,5; ogre'lar, harpy'ler, naga'lar ve Grimtotem'ler yaklaşık %1 düşürür. 40. seviyeden itibaren toplayabilirsin.",

	-- Step 2: OOX-22/FE's beacon
	["OOX-22/FE's beacon"] = "OOX-22/FE robotunun işareti",
	-- {quest:2766} Find OOX-22/FE!
	["Right-click the beacon: it starts {quest:2766}"] = "İşarete sağ tıkla: {quest:2766} görevini başlatır",

	-- Step 3: Rescue OOX-22/FE
	["Rescue OOX-22/FE"] = "OOX-22/FE robotunu kurtar",
	-- {area:1105} Feral Scar Vale · {area:1108} Forgotten Coast · {area:35} Booty Bay
	["OOX-22/FE sits in a cave near {area:1105}, among yetis and apes. Its escort runs west along the road to the dock on the {area:1108} with three ambushes: three yetis, then three gorillas, then four or five gnolls with a caster. Bring a friend if you are under 47. The robot keeps walking unless it is hit, so stay close; if it will not move, another player has it: wait for it to come back. Its turn-in is in {area:35}; keep the quest for later."] = "OOX-22/FE, {area:1105} yakınındaki bir mağarada, yetiler ve maymunlar arasında durur. Eskortu yol boyunca batıya, {area:1108} kıyısındaki iskeleye gider ve üç pusu vardır: üç yeti, sonra üç goril, sonra yanlarında bir büyücüyle dört-beş gnoll. 47. seviyenin altındaysan bir arkadaşını getir. Robot vurulmadıkça yürümeye devam eder, o yüzden yakınında kal; hareket etmiyorsa başka bir oyuncu onu almıştır: geri gelmesini bekle. Teslim yeri {area:35}; görevi sonrası için elinde tut.",
	["Escort OOX-22/FE"] = "OOX-22/FE robotuna eskortluk et",

	-- Step 4: OOX-17/TN Distress Beacon in Tanaris
	-- {item:8623} OOX-17/TN Distress Beacon · {zone:1446} Tanaris
	["{item:8623} in {zone:1446}"] = "{zone:1446} bölgesinde {item:8623}",
	-- {zone:1446} Tanaris
	-- plural, as words: Treasure Hunting Pirates = {npc:7899} Treasure Hunting Pirate · Ground Pounders = {npc:9396} Ground Pounder
	["{zone:1446} mobs drop OOX-17/TN's beacon about one kill in 50 to 150. Best: the Treasure Hunting Pirates and Buccaneers on the south shore (44-45) and the Ground Pounders in the north (41-43), about 2%. You can loot it from level 43."] = "{zone:1446} yaratıkları OOX-17/TN robotunun işaretini yaklaşık 50 ila 150 öldürmede bir düşürür. En iyileri: güney kıyıdaki Treasure Hunting Pirates ve Buccaneers (44-45) ile kuzeydeki Ground Pounders (41-43), yaklaşık %2. 43. seviyeden itibaren toplayabilirsin.",

	-- Step 5: OOX-17/TN's beacon
	["OOX-17/TN's beacon"] = "OOX-17/TN robotunun işareti",
	-- {quest:351} Find OOX-17/TN!
	["Right-click the beacon: it starts {quest:351}"] = "İşarete sağ tıkla: {quest:351} görevini başlatır",

	-- Step 6: Rescue OOX-17/TN
	["Rescue OOX-17/TN"] = "OOX-17/TN robotunu kurtar",
	-- {area:981} Gaping Chasm · {zone:1446} Tanaris · {area:977} Steamwheedle Port · {area:35} Booty Bay
	["OOX-17/TN stands in the hills near the {area:981} in south-east {zone:1446}. Its escort to {area:977} has two ambushes: three scorpids near the start, three Wastewander bandits near the end. The robot has about 3,000 health and stops to fight what you attack, so it can tank for a moment while you recover. Its turn-in is in {area:35} too."] = "OOX-17/TN, {zone:1446} bölgesinin güneydoğusunda, {area:981} yakınındaki tepelerde durur. {area:977} limanına giden eskortunda iki pusu vardır: başlangıca yakın üç scorpid, sona yakın üç Wastewander haydudu. Robotun yaklaşık 3.000 canı vardır ve senin saldırdığın şeyle dövüşmek için durur, böylece sen toparlanırken bir süre tank olabilir. Teslim yeri yine {area:35}.",
	["Escort OOX-17/TN"] = "OOX-17/TN robotuna eskortluk et",

	-- Step 7: OOX-09/HL Distress Beacon in the Hinterlands
	-- {item:8704} OOX-09/HL Distress Beacon · {zone:1425} Hinterlands
	["{item:8704} in the {zone:1425}"] = "{zone:1425} bölgesinde {item:8704}",
	-- {zone:1425} Hinterlands
	["Most {zone:1425} mobs drop OOX-09/HL's beacon about once in 100 kills: Silvermane wolves, owlbeasts, Highvale elves, Witherbark and Vilebranch trolls. You can loot it from level 43."] = "{zone:1425} bölgesindeki yaratıkların çoğu OOX-09/HL robotunun işaretini yaklaşık 100 öldürmede bir düşürür: Silvermane kurtları, owlbeast'ler, Highvale elfleri, Witherbark ve Vilebranch trolleri. 43. seviyeden itibaren toplayabilirsin.",

	-- Step 8: OOX-09/HL's beacon
	["OOX-09/HL's beacon"] = "OOX-09/HL robotunun işareti",
	-- {quest:485} Find OOX-09/HL!
	["Right-click the beacon: it starts {quest:485}"] = "İşarete sağ tıkla: {quest:485} görevini başlatır",

	-- Step 9: Rescue OOX-09/HL
	["Rescue OOX-09/HL"] = "OOX-09/HL robotunu kurtar",
	-- {area:351} Skulk Rock
	-- plural, as words: Marauding Owlbeasts = {npc:7808} Marauding Owlbeast · Vilebranch Ambushers = {npc:7809} Vilebranch Ambusher
	["OOX-09/HL waits on the largest island of the lake west of {area:351}. Its escort to the shore beyond Overlook Cliff has two ambushes of three: Marauding Owlbeasts, then Vilebranch Ambushers; the robot warns you just before each."] = "OOX-09/HL, {area:351} kayalığının batısındaki gölün en büyük adasında bekler. Overlook Cliff'in ötesindeki kıyıya giden eskortunda üçer yaratıklık iki pusu vardır: önce Marauding Owlbeasts, sonra Vilebranch Ambushers; robot her birinden hemen önce seni uyarır.",
	["Escort OOX-09/HL"] = "OOX-09/HL robotuna eskortluk et",

	-- Step 10: Oglethorpe Obnoticus in Booty Bay
	-- {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	["{npc:7406} in {area:35}"] = "{area:35}'deki {npc:7406}",
	-- {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay · {npc:2490} First Mate Crazz · {quest:3721} An OOX of Your Own · {item:10398} Mechanical Chicken
	["{npc:7406} is in {area:35}, upstairs in the building north of the inn, above {npc:2490}. Hand in all three rescues; at level 45 he then offers {quest:3721}, which you turn straight back in for the {item:10398}."] = "{npc:7406}, {area:35}'de, hanın kuzeyindeki binanın üst katında, {npc:2490}'ın üstündedir. Üç kurtarma görevini de teslim et; 45. seviyede sana {quest:3721} görevini verir, {item:10398} için bunu hemen geri teslim edersin.",
}
