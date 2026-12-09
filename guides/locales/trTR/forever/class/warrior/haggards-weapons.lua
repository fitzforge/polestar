-- Turkish (trTR): the guide forever/class/warrior/haggards-weapons (forever/class/warrior/haggards-weapons.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:71} Defensive Stance
	["{spell:71} and a Weapon (Alliance)"] = "{spell:71} ve bir silah (Alliance)",
	-- {spell:71} Defensive Stance · {zone:1453} Stormwind · {zone:1455} Ironforge · {zone:1457} Darnassus
	["{spell:71} at 10 and a one-hand weapon of your choice from {zone:1453}, {zone:1455} or {zone:1457}."] = "10. seviyede {spell:71} ve {zone:1453}, {zone:1455} ya da {zone:1457}'tan seçeceğin tek elli bir silah.",

	-- Step 1: Seena Skybreaker in Valanaar
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar
	["{npc:252377} in {area:16638}"] = "{area:16638}'daki {npc:252377}",
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar · {npc:257196} Zaal Stormshield · {area:16629} Shrine of Akir
	["At 10, {npc:252377} stands with the trainers by {area:16638}'s west gate. A cultist, {npc:257196}, holds her family's shield at the {area:16629}."] = "10. seviyede {npc:252377}, {area:16638}'ın batı kapısının yanında eğitmenlerle birlikte duruyor. Bir tarikatçı olan {npc:257196}, ailesinin kalkanını {area:16629}'de tutuyor.",

	-- Step 2: Zaal Stormshield
	-- {area:16638} Valanaar · {area:16629} Shrine of Akir · {npc:257196} Zaal Stormshield · {item:263993} Skybreaker Bulwark
	["Head north-west from {area:16638} to the {area:16629}. {npc:257196} stands west of the shrine's approach, among the cult's Guardians, Spiritcallers and Blademasters: pull them one at a time before you take him. He drops the {item:263993}."] = "{area:16638}'dan kuzeybatıya, {area:16629}'e git. {npc:257196}, tapınağa çıkan yolun batısında, tarikatın Guardian, Spiritcaller ve Blademaster'larının arasında duruyor: ona saldırmadan önce onları tek tek çek. {item:263993} düşürür.",
	-- {item:263993} Skybreaker Bulwark · {npc:257196} Zaal Stormshield
	["{item:263993}, from {npc:257196}"] = "{item:263993}, {npc:257196}'den",

	-- Step 3: The Skybreaker Bulwark
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar · {spell:71} Defensive Stance · {item:275290} Stormforged Protector · {npc:6090} Bartleby · {zone:1453} Stormwind
	["Back to {npc:252377} in {area:16638}. She teaches {spell:71} and gives you the {item:275290}, a shield to use it with. {npc:6090}'s road below still gives a weapon, once you reach {zone:1453}."] = "{area:16638}'daki {npc:252377}'e dön. Sana {spell:71} öğretir ve onunla kullanman için bir kalkan, {item:275290} verir. Aşağıdaki {npc:6090} yolu, {zone:1453}'e ulaştığında yine de bir silah verir.",

	-- Step 4: Muren Stormpike
	-- {npc:1229} Granis Swiftaxe · {area:131} Kharanos · {quest:1679} Muren Stormpike · {zone:1455} Ironforge · {zone:1453} Stormwind · {npc:5480} Ilsa Corbin · {quest:1638} A Warrior's Training
	["At 10, {npc:1229}, the warrior trainer in {area:131}, sends you to {quest:1679} in {zone:1455}. Any Alliance warrior may take one of the three roads, never two: in {zone:1453} at 10 anyway? {npc:5480}'s {quest:1638} is the quickest stance (one fight in a tavern), with a Haggard's weapon after it."] = "10. seviyede {area:131}'taki Warrior eğitmeni {npc:1229}, seni {zone:1455}'daki {quest:1679}'a gönderir. Her Alliance Warrior'ı üç yoldan birini seçebilir, asla ikisini değil: 10. seviyede zaten {zone:1453}'de misin? {npc:5480}'in {quest:1638} görevi bu stance'e giden en hızlı yol (bir meyhanede tek bir dövüş), ardından da bir Haggard silahı gelir.",

	-- Step 5: Muren Stormpike in Ironforge
	-- {quest:1679} Muren Stormpike · {zone:1455} Ironforge
	["{quest:1679} in {zone:1455}"] = "{zone:1455}'daki {quest:1679}",
	-- {quest:1679} Muren Stormpike · {object:32390} Hall of Arms · {object:32359} Military Ward
	["{quest:1679} stands in the {object:32390} in the {object:32359}."] = "{quest:1679}, {object:32359}'daki {object:32390}'da duruyor.",

	-- Step 6: Vejrek
	-- {quest:1678} Vejrek · {area:135} Frostmane Hold · {spell:71} Defensive Stance · {spell:6343} Thunder Clap
	["{quest:1678} (level 11, a lone troll) waits at his hut on a hill south of {area:135}, near the mountains at the top of a short ramp, with no other trolls around; the hut at the front of {area:135} is the wrong one. He fights in {spell:71} and sunders your armor; {spell:6343} slows him. His head always drops; he returns about 8 minutes after dying."] = "{quest:1678} (11. seviye, yalnız bir troll), {area:135}'un güneyindeki bir tepede, dağların yakınında, kısa bir rampanın tepesindeki kulübesinde bekler; etrafta başka troll yoktur; {area:135}'un önündeki kulübe o değil. {spell:71} ile dövüşür ve zırhını Sunder ile zayıflatır; {spell:6343} onu yavaşlatır. Kafası her zaman düşer; öldükten yaklaşık 8 dakika sonra geri gelir.",

	-- Step 7: Tormus Deepforge
	-- {npc:6114} Muren Stormpike · {spell:71} Defensive Stance · {quest:1680} Tormus Deepforge · {object:32372} Great Forge · {zone:1455} Ironforge
	["Back to {npc:6114} for {spell:71}, then to {quest:1680} at the {object:32372} in the middle of {zone:1455}."] = "{spell:71} için {npc:6114}'a dön, sonra {zone:1455}'un ortasındaki {object:32372}'daki {quest:1680}'a git.",

	-- Step 8: Ironband's Compound
	-- {quest:1681} Ironband's Compound · {zone:1426} Dun Morogh · {area:212} Helm's Bed Lake · {object:85562} Ironband's Strongbox · {npc:6124} Captain Beld
	["{quest:1681} lies in eastern {zone:1426}, below {area:212} on its south side. Dark Iron Spies (level 8-10) stand along the way, far enough apart to pull one at a time. {object:85562} is in the basement of the southernmost house; {npc:6124} (level 11) stands by it and charges on sight. The box always holds the ore and refills 15 minutes after opening."] = "{quest:1681}, {zone:1426}'un doğusunda, {area:212}'in güney tarafında, aşağıda. Yol boyunca Dark Iron Spy'lar (8-10. seviye) durur, aralarında tek tek çekebileceğin kadar mesafe var. {object:85562} en güneydeki evin bodrumunda; {npc:6124} (11. seviye) yanında durur ve seni görür görmez saldırır. Kutuda her zaman cevher olur ve açıldıktan 15 dakika sonra yeniden dolar.",
	-- {item:6800} Umbral Ore · {object:85562} Ironband's Strongbox
	["{item:6800}, from {object:85562}"] = "{item:6800}, {object:85562}'tan",

	-- Step 10: Elanaria
	-- {npc:3598} Kyra Windblade · {area:186} Dolanaar · {npc:2151} Moon Priestess Amara · {quest:1684} Elanaria · {area:1660} Warrior's Terrace · {zone:1457} Darnassus · {zone:1453} Stormwind · {npc:5480} Ilsa Corbin · {quest:1638} A Warrior's Training
	["At 10, {npc:3598}, the warrior trainer in {area:186}, or {npc:2151}, who patrols the road west of {area:186}, sends you to {quest:1684} on the {area:1660} in {zone:1457}. Any Alliance warrior may take one of the three roads, never two: in {zone:1453} at 10 anyway? {npc:5480}'s {quest:1638} teaches the same stance after one fight in a tavern."] = "10. seviyede {area:186}'daki Warrior eğitmeni {npc:3598} ya da {area:186}'ın batısındaki yolda devriye gezen {npc:2151}, seni {zone:1457}'ta, {area:1660}'deki {quest:1684}'ya gönderir. Her Alliance Warrior'ı üç yoldan birini seçebilir, asla ikisini değil: 10. seviyede zaten {zone:1453}'de misin? {npc:5480}'in {quest:1638} görevi bir meyhanedeki tek bir dövüşten sonra aynı stance'i öğretir.",

	-- Step 11: Elanaria in Darnassus
	-- {quest:1684} Elanaria · {zone:1457} Darnassus
	["{quest:1684} in {zone:1457}"] = "{zone:1457}'taki {quest:1684}",
	-- {quest:1684} Elanaria · {area:1660} Warrior's Terrace
	["{quest:1684} stands on the {area:1660}."] = "{quest:1684}, {area:1660}'de duruyor.",

	-- Step 12: Vorlus Vilehoof
	-- {quest:1683} Vorlus Vilehoof · {area:186} Dolanaar
	["{quest:1683} (level 10, a satyr) stands at a hidden moonwell up a hillside west of {area:186}. The trail is hard to spot: it starts behind a Gnarlpine camp and climbs in switchbacks lined with lamp posts. The furbolgs below can come in groups. His horn always drops; he returns 5 minutes after dying."] = "{quest:1683} (10. seviye, bir satyr), {area:186}'ın batısında bir yamacın yukarısındaki gizli bir moonwell'in yanında duruyor. Patikayı fark etmek zor: bir Gnarlpine kampının arkasından başlar ve lamba direkleriyle çevrili zikzaklarla tırmanır. Aşağıdaki furbolg'lar grup halinde gelebilir. Boynuzu her zaman düşer; öldükten 5 dakika sonra geri gelir.",

	-- Step 14: Elunite under Auberdine
	-- {area:442} Auberdine
	["Elunite under {area:442}"] = "{area:442} altındaki Elunite",
	-- {area:702} Rut'theran Village · {area:442} Auberdine · {npc:6133} Shade of Elura
	["Take the boat from {area:702} to {area:442}. The wreck lies underwater just south of {area:442}'s southern pier, where the Menethil boat docks. Open Crates of Elunite on the sea floor around the wreck, by a huge sunken turtle, toward the beach and under the pier until you have eight; every crate holds ore and comes back in 3-5 minutes. The grey {npc:6133} (level 11) drifts around the middle of the wreck and always drops the medallion: target it when you see it, so you can find it after surfacing for air. Watch your breath; Threshers can join in."] = "{area:702}'den {area:442} limanına giden gemiye bin. Batık, {area:442} kasabasının güney iskelesinin, Menethil gemisinin yanaştığı yerin hemen güneyinde su altında duruyor. Sekiz tane olana kadar batığın çevresinde, devasa batık bir kaplumbağanın yanında, kumsala doğru ve iskelenin altında deniz tabanındaki Crate of Elunite sandıklarını aç; her sandıkta cevher olur ve 3-5 dakikada geri gelir. Gri {npc:6133} (11. seviye) batığın ortasında süzülür ve madalyonu her zaman düşürür: gördüğünde onu hedef al, böylece hava almak için yüzeye çıktıktan sonra yeniden bulabilirsin. Nefesine dikkat et; Thresher'lar da işe karışabilir.",
	-- {item:6808} Elunite Ore
	["{item:6808}, from Crates of Elunite"] = "{item:6808}, Crate of Elunite sandıklarından",
	-- {item:6809} Elura's Medallion · {npc:6133} Shade of Elura
	["{item:6809}, from the {npc:6133}"] = "{item:6809}, {npc:6133}'dan",

	-- Step 15: Smith Mathiel
	-- {area:1660} Warrior's Terrace · {npc:4088} Elanaria · {item:6812} Case of Elunite · {npc:6142} Mathiel
	["Back on the {area:1660}: {npc:4088} hands you the {item:6812}; {npc:6142} works on the far, south side of the same terrace, easy to miss."] = "Yeniden {area:1660}'de: {npc:4088} sana {item:6812} verir; {npc:6142} aynı terasın uzak, güney tarafında çalışıyor, gözden kaçırmak kolay.",

	-- Step 16: A Warrior's Training
	-- {npc:913} Lyria Du Lac · {area:87} Goldshire · {npc:6089} Harry Burlguard · {zone:1453} Stormwind · {npc:5480} Ilsa Corbin · {object:2100} Old Town
	["At 10, {npc:913}, the warrior trainer by the inn in {area:87}, sends you to {npc:6089} in {zone:1453}; {npc:5480}, the warrior trainer in {zone:1453}'s {object:2100}, offers it too."] = "10. seviyede {area:87}'daki hanın yanındaki Warrior eğitmeni {npc:913}, seni {zone:1453}'deki {npc:6089}'a gönderir; {zone:1453}'in {object:2100} kısmındaki Warrior eğitmeni {npc:5480} de bu görevi sunar.",

	-- Step 17: Bartleby
	-- {npc:6089} Harry Burlguard · {npc:6090} Bartleby · {object:2100} Old Town · {quest:1638} A Warrior's Training · {npc:5480} Ilsa Corbin · {zone:1453} Stormwind
	["{npc:6089} and {npc:6090} are in the Pig and Whistle tavern in {object:2100}; {npc:6090} is the drunk at the far end of the bar. {npc:6090} (level 10) hits harder than his level, so start at full health; he gives up at low health instead of dying. If he wins, he disappears for about three minutes: keep the quest and talk to him again when he is back. A Dwarf, Gnome or Night Elf who took {quest:1638} from {npc:5480} instead of their home road is led through {zone:1453} from here."] = "{npc:6089} ve {npc:6090}, {object:2100}'daki Pig and Whistle meyhanesinde; {npc:6090} barın en ucundaki sarhoş. {npc:6090} (10. seviye) seviyesinden daha sert vurur, bu yüzden dövüşe tam canla başla; canı azalınca ölmek yerine pes eder. O kazanırsa yaklaşık üç dakikalığına ortadan kaybolur: görevi bırakma ve geri geldiğinde onunla yeniden konuş. Kendi ırkının yolu yerine {quest:1638} görevini {npc:5480}'den alan bir Dwarf, Gnome ya da Night Elf, buradan itibaren {zone:1453} üzerinden yönlendirilir.",

	-- Step 18: Marshal Haggard
	-- {npc:294} Marshal Haggard · {area:88} Eastvale Logging Camp
	["{npc:294}'s manor stands at the south-east edge of the {area:88} in eastern Elwynn, at the end of a short road that does not join the main one."] = "{npc:294}'ın malikânesi, Elwynn'in doğusunda, {area:88}'in güneydoğu kenarında, ana yola bağlanmayan kısa bir yolun sonunda duruyor.",

	-- Step 19: Dead-tooth Jack
	-- {npc:6093} Dead-Tooth Jack · {item:6783} Dead-tooth's Key · {object:85563} Dead-tooth's Strongbox · {item:6782} Marshal Haggard's Badge
	["{npc:6093} (level 11) camps in the far south-east of Elwynn. A guard stands beside him and Defias and wolves are spread around the camp (now and then a rarer guard too): clear them one at a time, then kill Jack. He always drops {item:6783}; open {object:85563} in the crates by him for {item:6782}. Jack returns 3 minutes after dying, the box 1 minute after opening."] = "{npc:6093} (11. seviye), Elwynn'in en güneydoğusunda kamp kurmuş. Yanında bir muhafız durur, kampın çevresine de Defias'lar ve kurtlar dağılmıştır (arada bir daha nadir bir muhafız da çıkar): onları tek tek temizle, sonra Jack'i öldür. Her zaman {item:6783} düşürür; {item:6782} için yanındaki sandıkların arasındaki {object:85563} kutusunu aç. Jack öldükten 3 dakika, kutu da açıldıktan 1 dakika sonra geri gelir.",
	-- {npc:6093} Dead-Tooth Jack
	["from {npc:6093}"] = "{npc:6093}'ten",
	-- {item:6782} Marshal Haggard's Badge · {object:85563} Dead-tooth's Strongbox
	["{item:6782}, from {object:85563}"] = "{item:6782}, {object:85563}'tan",

	-- Step 20: Back to Marshal Haggard
	-- {npc:294} Marshal Haggard
	["Back to {npc:294}"] = "{npc:294}'a dön",
}
