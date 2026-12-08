-- Turkish (trTR): the guide forever/class/warrior/brutal-armor (forever/class/warrior/brutal-armor.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Starts now at 20 at your trainer; four armor pieces at 30 (hauberk, helm, gauntlets, legguards), a shield on the way."] = "Artık 20. seviyede eğitmeninden başlar; 30. seviyede dört zırh parçası (zincir zırh, miğfer, eldiven, bacaklık), yolda da bir kalkan.",

	-- Step 1: Speak with Ruga (Orgrimmar)
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {npc:6394} Ruga Ragetotem · {area:378} Camp Taurajo
	["At 20, {npc:3354} in the {object:172958} sends you to {npc:6394} in {area:378}."] = "20. seviyede {object:172958}'daki {npc:3354}, seni {area:378}'daki {npc:6394}'e gönderir.",

	-- Step 2: Speak with Ruga (Thunder Bluff)
	-- {npc:3041} Torm Ragetotem · {zone:1456} Thunder Bluff · {npc:6394} Ruga Ragetotem · {area:378} Camp Taurajo
	["At 20, {npc:3041}, the warrior trainer of {zone:1456}, sends you to {npc:6394} in {area:378}."] = "20. seviyede {zone:1456}'un Warrior eğitmeni {npc:3041}, seni {area:378}'daki {npc:6394}'e gönderir.",

	-- Step 3: Speak with Ruga (Undercity)
	-- {npc:4595} Baltus Fowler · {zone:1458} Undercity · {npc:6394} Ruga Ragetotem · {area:378} Camp Taurajo
	["At 20, {npc:4595}, a warrior trainer of the {zone:1458}, sends you to {npc:6394} in {area:378}."] = "20. seviyede {zone:1458}'nin Warrior eğitmenlerinden {npc:4595}, seni {area:378}'daki {npc:6394}'e gönderir.",

	-- Step 4: Ruga Ragetotem
	-- {area:378} Camp Taurajo · {npc:6394} Ruga Ragetotem
	["Fly to {area:378}. {npc:6394} stands in the hut with the leatherworking and tailoring trainers."] = "{area:378}'ya uç. {npc:6394}, Leatherworking ve Tailoring eğitmenlerinin bulunduğu kulübede durur.",

	-- Step 5: Trial at the Field of Giants
	-- {item:7119} Twitching Antenna · {area:390} Field of Giants · {area:378} Camp Taurajo · {item:7120} Ruga's Bulwark
	-- plural, as words: Silithid Mounds = {object:3685} Silithid Mound
	["You have 30 minutes, and each {item:7119} rots 15 minutes after you loot it, so take the quest only when ready (logging out does not stop the clock). The Silithid Mounds dot the {area:390} south of {area:378}; every silithid drops an antenna. Creepers (level 20-21) and Grubs are the easiest: Swarmers (21-22) call small swarms and Creepers lay eggs that hatch adds. The eastern part of the field has plenty of Creepers. {item:7120}, a shield, is the reward."] = "30 dakikan var ve her {item:7119} topladıktan 15 dakika sonra çürür, bu yüzden görevi ancak hazır olduğunda al (oyundan çıkmak süreyi durdurmaz). {area:378}'nun güneyindeki {area:390} boyunca Silithid Mounds serpilmiştir; her silithid bir anten düşürür. En kolayları Creepers (20-21. seviye) ve Grubs: Swarmers (21-22) küçük sürüler çağırır, Creepers ise içinden ek düşman çıkan yumurtalar bırakır. Alanın doğu kısmında bol Creeper vardır. Ödül bir kalkan: {item:7120}.",
	-- {item:7119} Twitching Antenna
	["{item:7119}, from the silithid"] = "{item:7119}, silithid'lerden",

	-- Step 6: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze · {area:1699} Thorn Hill · {quest:1838} Brutal Armor · {item:7587} Thun'grim's Instructions
	["{npc:5878}'s hut sits on top of {area:1699}, east of the Crossroads: climb the broad ridge on the north or east side. {quest:1838} is a level 30 quest, so the guide waits for level 29 before you take it. {item:7587} list where each material comes from."] = "{npc:5878}'in kulübesi, Crossroads'un doğusundaki {area:1699} tepesinin üstündedir: kuzey ya da doğu taraftaki geniş sırttan tırman. {quest:1838} 30. seviye bir görevdir, bu yüzden rehber onu almadan önce 29. seviyeyi bekler. {item:7587}, her malzemenin nereden geldiğini listeler.",

	-- Step 7: Windshear Mine
	-- {area:2160} Windshear Mine · {area:461} Windshear Crag · {area:460} Sun Rock Retreat · {spell:116} Frostbolt
	-- plural, as words: Smoky Iron Ingots = {item:7126} Smoky Iron Ingot
	["You need 15 Smoky Iron Ingots. The {area:2160} lies at the east end of {area:461}, east of {area:460}; every Windshear kobold (level 19-23) drops an ingot four kills in five. Stonecutters, Geomancers and Overlords run for help when low; Geomancers cast {spell:116}."] = "15 Smoky Iron Ingot gerekir. {area:2160}, {area:460}'in doğusunda, {area:461}'in doğu ucundadır; her Windshear kobold'u (19-23. seviye) beş öldürmede dört kez bir külçe düşürür. Stonecutters, Geomancers ve Overlords canları azalınca yardım çağırmaya kaçar; Geomancers {spell:116} büyüsü yapar.",
	-- {item:7126} Smoky Iron Ingot
	["{item:7126}, from the Windshear kobolds"] = "{item:7126}, Windshear kobold'larından",

	-- Step 8: Hillsbrad Miners
	-- plural, as words: Hillsbrad Miners = {npc:2269} Hillsbrad Miner
	["Hillsbrad Miners"] = "Hillsbrad Miners",
	-- {item:7127} Powdered Azurite · {quest:1838} Brutal Armor · {area:271} Southshore · {spell:71} Defensive Stance · {area:272} Tarren Mill
	-- plural, as words: Hillsbrad Miners = {npc:2269} Hillsbrad Miner
	["You need 10 {item:7127}. The guide waits for level 30 first ({quest:1838} is a level 30 quest). The Hillsbrad Miners (level 26-27) work the mine in the hills west of {area:271} and drop the azurite four kills in five; they fight in {spell:71}, sunder your armor and run for help at 30% health. Fly to {area:272} and head south-west."] = "10 {item:7127} gerekir. Rehber önce 30. seviyeyi bekler ({quest:1838} 30. seviye bir görevdir). Hillsbrad Miners (26-27. seviye), {area:271}'un batısındaki tepelerdeki madende çalışır ve beş öldürmede dört kez azurit düşürür; {spell:71} duruşunda dövüşür, zırhını parçalar ve canları %30'a inince yardım çağırmaya kaçarlar. {area:272}'e uç ve güneybatıya git.",
	-- {item:7127} Powdered Azurite
	-- plural, as words: Hillsbrad Miners = {npc:2269} Hillsbrad Miner
	["{item:7127}, from the Hillsbrad Miners"] = "{item:7127}, Hillsbrad Miners'dan",

	-- Step 9: Roogug in Razorfen Kraul
	-- {area:1717} Razorfen Kraul
	["Roogug in {area:1717}"] = "{area:1717}'daki Roogug",
	-- {area:1717} Razorfen Kraul · {zone:1413} Barrens · {spell:403} Lightning Bolt
	["Roogug is an elite quilboar (level 28) inside {area:1717}, the dungeon at the south end of the {zone:1413}; a five-player dungeon: needs a group of five, his guards come with him. The guide waits for level 30 first. Inside take the left path at the first fork, cross the vine bridge over the pig pens, go past the room with the big cauldron: he waits in the room on the right. He casts {spell:403} and calls Earth Rumblers. The vial always drops."] = "Roogug, {zone:1413} bölgesinin güney ucundaki zindan olan {area:1717} içinde bulunan elit bir quilboar'dır (28. seviye); beş oyunculuk bir zindan: beş kişilik bir grup gerekir, muhafızları da onunla birlikte gelir. Rehber önce 30. seviyeyi bekler. İçeride ilk çatalda soldaki yolu al, domuz ağıllarının üstündeki sarmaşık köprüyü geç, büyük kazanlı odanın önünden geç: sağdaki odada bekler. {spell:403} büyüsü yapar ve Earth Rumblers çağırır. Şişe her zaman düşer.",
	-- {item:6841} Vial of Phlogiston
	["{item:6841}, from Roogug"] = "{item:6841}, Roogug'dan",

	-- Step 10: Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Iron Bars"] = "Iron Bars",
	-- {item:2772} Iron Ore · {spell:3307} Smelt Iron · {skill:186} Mining · {zone:1454} Orgrimmar
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["You need 10 Iron Bars. Miners smelt them from {item:2772} (one ore a bar, {spell:3307} at {skill:186} 125); everyone else buys them at the auction house in {zone:1454}."] = "10 Iron Bar gerekir. Madenciler bunları {item:2772}'dan eritir (külçe başına bir cevher, {skill:186} 125'te {spell:3307}); diğer herkes {zone:1454}'daki Auction House'tan satın alır.",
	-- {npc:8673} Auctioneer Thathung
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Iron Bars: {npc:8673}"] = "Iron Bars: {npc:8673}",

	-- Step 11: Brutal Hauberk
	-- {npc:5878} Thun'grim Firegaze · {area:1699} Thorn Hill · {quest:1848} Brutal Hauberk
	["Back to {npc:5878} on {area:1699}. {quest:1848} is the first piece; he then sends you to three crafters, one per piece: take all three."] = "{area:1699} tepesindeki {npc:5878}'e dön. {quest:1848} ilk parçadır; sonra seni her parça için bir tane olmak üzere üç zanaatkâra gönderir: üçünü de al.",

	-- Step 12: Ula'elek
	-- {npc:6408} Ula'elek · {area:367} Sen'jin Village · {zone:1411} Durotar
	["{npc:6408} is in {area:367} on the {zone:1411} coast. He wants 7 Uncloven Satyr Hooves."] = "{npc:6408}, {zone:1411} kıyısındaki {area:367} köyündedir. 7 Uncloven Satyr Hoof ister.",

	-- Step 13: Satyr Hooves
	-- {area:430} Satyrnaar · {area:431} Splintertree Post · {area:429} Xavian · {spell:6925} Gift of the Xavian
	-- plural, as words: Fireballs = {spell:133} Fireball
	["The satyrs of {area:430}, north-east of {area:431} ({area:429}, level 28-30), and the Felmusk satyrs north-west of the post (25-27) drop a hoof four kills in five. A {area:429} satyr at 15% health may cast {spell:6925} and heal to full: finish it fast or stun it. Hellcallers throw Fireballs from 40 yards; Felmusk satyrs reek in melee and run for help at 15%."] = "{area:431}'un kuzeydoğusundaki {area:430} satirleri ({area:429}, 28-30. seviye) ve karakolun kuzeybatısındaki Felmusk satirleri (25-27) beş öldürmede dört kez toynak düşürür. Canı %15'e inen bir {area:429} satiri {spell:6925} kullanıp canını tamamen doldurabilir: onu çabuk bitir ya da sersemlet. Hellcallers 40 yarda mesafeden Fireball atar; Felmusk satirleri yakın dövüşte pis koku yayar ve canları %15'e inince yardım çağırmaya kaçar.",

	-- Step 15: Orm Stonehoof
	-- {npc:6410} Orm Stonehoof · {zone:1456} Thunder Bluff
	["{npc:6410} works on {zone:1456}'s lowest level, close to the blacksmith."] = "{npc:6410}, {zone:1456}'un en alt katında, demircinin yakınında çalışır.",

	-- Step 16: Chimaeric Horn
	-- {npc:6167} Chimaera Matriarch · {area:465} Charred Vale · {zone:1443} Desolace · {item:6840} Galvanized Horn · {spell:3396} Corrosive Poison
	["The {npc:6167} (level 28, not elite, larger than the young ones around her) roams the south edge of the {area:465} in south-west Stonetalon, near the road to {zone:1443}. She is the only one: she returns 5 minutes after dying and drops the {item:6840} four kills in five. She spits {spell:3396} from 30 yards."] = "{npc:6167} (28. seviye, elit değil, çevresindeki yavrulardan daha büyük), Stonetalon'un güneybatısında, {zone:1443}'e giden yolun yakınında {area:465} vadisinin güney kenarında dolaşır. Tek bir tane vardır: öldükten 5 dakika sonra geri gelir ve beş öldürmede dört kez {item:6840} düşürür. 30 yarda mesafeden {spell:3396} tükürür.",
	-- {item:6840} Galvanized Horn · {npc:6167} Chimaera Matriarch
	["{item:6840}, from the {npc:6167}"] = "{item:6840}, {npc:6167}'tan",

	-- Step 18: Velora Nitely
	-- {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades · {npc:6411} Velora Nitely · {zone:1458} Undercity · {object:36078} Trade Quarter
	-- plural, as words: Sturdy Dragonmaw Shinbones = {item:7134} Sturdy Dragonmaw Shinbone
	["Take the zeppelin from {zone:1454} to {zone:1420}; {npc:6411} works in the {zone:1458}'s {object:36078}. She wants 8 Sturdy Dragonmaw Shinbones."] = "{zone:1454}'dan {zone:1420}'e zeplinle git; {npc:6411}, {zone:1458}'nin {object:36078} kesiminde çalışır. 8 Sturdy Dragonmaw Shinbone ister.",

	-- Step 19: Dragonmaw Shinbones
	-- {spell:686} Shadow Bolt · {area:150} Menethil Harbor
	["Shinbones drop only while the quest is in your log, and only about one in four tests sturdy, so 8 can take 30 or more kills. The Dragonmaw (26-30) run for help at 15%: Raiders net, Centurions shield-bash, Shadowwarders cast {spell:686} and Bonewarders raise skeletons. {area:150} is Alliance."] = "Shinbone'lar yalnızca görev günlüğündeyken düşer ve denendiğinde yalnızca yaklaşık dörtte biri sağlam çıkar, bu yüzden 8 tane için 30 ya da daha fazla öldürme gerekebilir. Dragonmaw'lar (26-30) %15 canda yardım çağırmaya kaçar: Raider'lar ağ atar, Centurion'lar kalkanla vurur (shield bash), Shadowwarder'lar {spell:686} atar, Bonewarder'lar da iskelet diriltir. {area:150} Alliance'a ait.",
	["from the Dragonmaw orcs"] = "Dragonmaw orklarından",
}
