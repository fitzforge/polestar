-- Turkish (trTR): the guide forever/class/paladin/lumina-windsinger (forever/class/paladin/lumina-windsinger.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:268484} Moonsilver Blade · {item:267369} Wolfsbane
	["{item:268484} and {item:267369} (Forsaken)"] = "{item:268484} ve {item:267369} (Forsaken)",
	-- {quest:91862} Lumina Windsinger · {quest:95140} Old Fire-Eye
	["The Forsaken paladin's two-handed sword: rescue {quest:91862}, gather three parts, slay {quest:95140}."] = "Forsaken Paladin'in iki elli kılıcı: {quest:91862}'ı kurtar, üç parçayı topla, {quest:95140}'ı öldür.",

	-- Step 1: Danitha Morr
	-- {npc:246378} Danitha Morr · {area:16602} Bandarion Keep · {area:156} Solliden Farmstead · {area:228} Sepulcher · {zone:1421} Silverpine Forest
	["At 18 {npc:246378}, inside {area:16602} on the bluffs north-west of the {area:156}, sends you south to the {area:228} in {zone:1421}."] = "18. seviyede {area:156}'in kuzeybatısındaki yamaçlarda bulunan {area:16602}'in içindeki {npc:246378}, seni güneye, {zone:1421}'taki {area:228}'a gönderir.",

	-- Step 2: Sepulcher
	-- {npc:248840} Trevan Rol · {area:228} Sepulcher · {npc:259611} Deathguard Baldren
	["{npc:248840} stands in the lower part of the {area:228}, below the surface; {npc:259611} keeps watch near the town's entrance."] = "{npc:248840}, {area:228}'ın alt kısmında, yüzeyin altında durur; {npc:259611} kasabanın girişinin yakınında nöbet tutar.",

	-- Step 3: The pyre on Fenris Isle
	-- {area:172} Fenris Isle
	["The pyre on {area:172}"] = "{area:172}'daki yakma yığını",
	-- {area:172} Fenris Isle · {area:228} Sepulcher · {object:566037} Charred Remains
	["{area:172} lies in the lake north-east of the {area:228}. The gnolls' pyre, with the {object:566037}, is on its shore: click the remains to hand in, and click them again for the next quest. The body is a tauren's, not the elf's."] = "{area:172}, {area:228}'ın kuzeydoğusundaki göldedir. Gnoll'ların {object:566037} bulunan yakma yığını adanın kıyısındadır: teslim etmek için kalıntılara tıkla, sonraki görev için yeniden tıkla. Ceset elfe değil, bir Tauren'e aittir.",
	-- {object:566037} Charred Remains
	["from the {object:566037}"] = "{object:566037}'den",

	-- Step 4: Fenris Keep
	-- {quest:91862} Lumina Windsinger · {area:235} Fenris Keep · {item:267412} Fenris Isle Key · {npc:1944} Rot Hide Bruiser
	["{quest:91862} is caged in the basement of {area:235}, at the north end of the isle. The Rot Hide gnolls (level 18-19) fill the keep: they pull in big groups across floors and players report very fast respawns, so clear a path and keep moving. Any of them can carry the {item:267412} (often the first kill); the rare {npc:1944} (22) and Snarlmane (23) can too. If her cage is empty, another player is escorting her: wait for her to come back."] = "{quest:91862}, adanın kuzey ucundaki {area:235}'in bodrumunda kafeste tutulur. Kaleyi Rot Hide gnoll'ları (seviye 18-19) doldurur: katlar arasında büyük gruplar halinde çekilirler ve oyuncular çok hızlı yeniden doğduklarını bildiriyor, bu yüzden bir yol aç ve ilerlemeye devam et. Herhangi biri {item:267412} taşıyabilir (çoğu zaman ilk öldürdüğün); nadir {npc:1944} (22) ve Snarlmane (23) de taşıyabilir. Kafesi boşsa başka bir oyuncu ona eskortluk ediyordur: geri gelmesini bekle.",
	-- {item:267412} Fenris Isle Key
	["{item:267412}, from the Rot Hide gnolls"] = "{item:267412}, Rot Hide gnoll'larından",

	-- Step 5: Free Lumina Windsinger
	-- {npc:248755} Lumina Windsinger
	["Free {npc:248755}"] = "{npc:248755}'ı serbest bırak",
	-- {npc:248755} Lumina Windsinger · {area:228} Sepulcher
	["The key goes in first: starting the escort before that gives the key quest no credit. Once she is out of her cage, {npc:248755} walks out through the keep and its courtyard while the gnolls attack, then runs for the dock and makes her own way back to the {area:228}. If she dies, the quest can be taken again when she is back in her cage."] = "Önce anahtarı teslim et: eskortu bundan önce başlatırsan anahtar görevi sayılmaz. Kafesinden çıkınca {npc:248755}, gnoll'lar saldırırken kaleden ve avlusundan yürüyerek çıkar, sonra iskeleye koşar ve {area:228}'a kendi başına döner. Ölürse kafesine geri döndüğünde görevi yeniden alabilirsin.",

	-- Step 6: Back to the Sepulcher
	-- {area:228} Sepulcher
	["Back to the {area:228}"] = "{area:228}'a dön",
	-- {npc:248840} Trevan Rol · {area:228} Sepulcher · {quest:95034} The Debt
	["Lumina waits beside {npc:248840} in the {area:228} (a different Lumina from the one you escorted). For {quest:95034}, click through every line of her story."] = "Lumina, {area:228}'da {npc:248840}'un yanında bekler (eskortladığın Lumina'dan farklı bir Lumina). {quest:95034} görevi için hikâyesinin her satırını tıklayarak ilerle.",
	-- {npc:248755} Lumina Windsinger · {area:228} Sepulcher
	["{npc:248755}, the {area:228}"] = "{npc:248755}, {area:228}",
	-- {npc:248755} Lumina Windsinger
	["{npc:248755}: hear her story to the end"] = "{npc:248755}: hikâyesini sonuna kadar dinle",

	-- Step 7: A Moon-Kissed Blade
	-- {npc:259620} Lumina Windsinger · {quest:95140} Old Fire-Eye · {npc:248840} Trevan Rol
	["At 20 {npc:259620} asks for a blade that can kill {quest:95140}. Talk to {npc:248840} beside her for his Weapon Notes, which list the parts, and keep them: he wants them back with the parts. Three parts, in any order: two from dungeons (a group of five each) and a gem from elite naga outside a third."] = "20. seviyede {npc:259620}, {quest:95140}'ı öldürebilecek bir kılıç ister. Parçaları listeleyen Weapon Notes için yanındaki {npc:248840} ile konuş ve notları sakla: parçalarla birlikte geri ister. Herhangi bir sırayla üç parça: ikisi zindanlardan (her biri için beş kişilik grup), biri de üçüncü bir zindanın dışındaki elit naga'lardan düşen bir mücevher.",
	-- {item:267454} Trevan's Weapon Notes · {npc:248840} Trevan Rol
	["{item:267454}: talk to {npc:248840}"] = "{item:267454}: {npc:248840} ile konuş",

	-- Step 8: The Enchanted Silver Ingot
	-- {item:267361} Enchanted Silver Ingot
	["The {item:267361}"] = "{item:267361}",
	-- {area:236} Shadowfang Keep · {npc:4275} Archmage Arugal
	["{area:236} is the dungeon in south Silverpine, for a group of five in the low to mid 20s. The ingot sits on the table next to {npc:4275} at the very end. A friend's cleared instance works: walk in and run to the table."] = "{area:236}, Silverpine'ın güneyindeki zindandır; 20'li seviyelerin başından ortasına kadar beş kişilik bir grup için. Külçe, en sondaki {npc:4275}'ın yanındaki masanın üzerinde durur. Bir arkadaşının temizlenmiş zindanı da olur: içeri gir ve masaya koş.",
	-- {item:267361} Enchanted Silver Ingot
	["{item:267361}, on Arugal's table"] = "{item:267361}, Arugal'ın masasında",

	-- Step 9: Whitestone Oak Lumber
	-- {area:1581} The Deadmines · {area:20} Moonbrook · {zone:1436} Westfall · {zone:1458} Undercity · {object:3202} Grom'gol · {zone:1434} Stranglethorn Vale · {zone:1431} Duskwood
	-- plural, as words: Goblin Woodcarvers = {npc:641} Goblin Woodcarver
	["{area:1581} lies under {area:20} in {zone:1436}, Alliance land: a group of five at about 17-24. From the {zone:1458} take the zeppelin to {object:3202} in {zone:1434} and go north through {zone:1431} into {zone:1436}. The way in is the {area:20} mine. The Goblin Woodcarvers (elite, level 18-19) in Sneed's mast room drop the lumber every time."] = "{area:1581}, Alliance topraklarında, {zone:1436}'daki {area:20}'un altındadır: yaklaşık 17-24. seviyede beş kişilik bir grup. {zone:1458}'den zeplinle {zone:1434}'deki {object:3202}'a git ve {zone:1431} üzerinden kuzeye, {zone:1436}'a geç. Giriş {area:20} madenidir. Sneed'in direk odasındaki Goblin Woodcarver'lar (elit, seviye 18-19) keresteyi her seferinde düşürür.",
	-- {area:1581} The Deadmines · {area:20} Moonbrook
	["{area:1581}, in the {area:20} mine"] = "{area:1581}, {area:20} madeninde",
	-- plural, as words: Goblin Woodcarvers = {npc:641} Goblin Woodcarver
	["Goblin Woodcarvers, inside"] = "Goblin Woodcarver'lar, içeride",

	-- Step 10: Ulric Frostveil
	-- {npc:259649} Ulric Frostveil · {area:2897} Zoram'gar Outpost · {zone:1440} Ashenvale · {object:3202} Grom'gol · {zone:1458} Undercity · {zone:1454} Orgrimmar · {zone:1413} Barrens
	["{npc:259649} waits at {area:2897} on {zone:1440}'s west coast: take the zeppelin from {object:3202} (or the {zone:1458}) to {zone:1454}, then go north through the {zone:1413} into {zone:1440} and west along the road. Andruk, the outpost's wind rider master, saves you the walk next time. Take {npc:259649}'s quest before you hunt the naga: the Kor Gem only drops while you have it."] = "{npc:259649}, {zone:1440}'in batı kıyısındaki {area:2897}'ta bekler: {object:3202}'dan (ya da {zone:1458}'den) zeplinle {zone:1454}'a git, sonra {zone:1413} üzerinden kuzeye, {zone:1440}'e geç ve yol boyunca batıya ilerle. Karakolun wind rider ustası Andruk bir dahaki sefere seni bu yürüyüşten kurtarır. Naga avlamadan önce {npc:259649}'in görevini al: Kor Gem yalnızca görev sendeyken düşer.",

	-- Step 11: The north end of the Zoram Strand
	-- {area:414} Zoram Strand
	["The north end of the {area:414}"] = "{area:414} sahilinin kuzey ucu",
	-- {area:414} Zoram Strand
	["The naga's flooded ruins lie just past the north end of the {area:414}. The arrow cannot find its own way down into them, so it leads you to the water's edge first: from there swim north into the ruins."] = "Naga'ların su basmış harabeleri {area:414}'in kuzey ucunun hemen ötesindedir. Ok oraya inen yolu kendi bulamaz, bu yüzden seni önce su kenarına götürür: oradan kuzeye, harabelerin içine yüz.",

	-- Step 12: The Corrupted Kor Gem
	-- {item:6995} Corrupted Kor Gem
	["The {item:6995}"] = "{item:6995}",
	-- {area:2797} Blackfathom Deeps · {item:6995} Corrupted Kor Gem · {spell:122} Frost Nova
	["The naga stand in the flooded ruins and passages around the {area:2797} entrance, just north of Zoram'gar: you do not need to enter the instance (its first naga drop the gem too). Tide Priestesses (level 20-21), Oracles (21-22) and Sea Witches (23-24) drop the {item:6995}, one in two. All are elite: grouping up is encouraged. Players solo them one at a time, with difficulty; a group of three makes it easy. They heal themselves, run for help at low health, and the Sea Witches cast {spell:122} up close. Some players report no drop while in a raid group."] = "Naga'lar Zoram'gar'ın hemen kuzeyinde, {area:2797} girişinin çevresindeki su basmış harabelerde ve geçitlerde durur: zindana girmen gerekmez (içerideki ilk naga'lar da mücevheri düşürür). Tide Priestess'ler (seviye 20-21), Oracle'lar (21-22) ve Sea Witch'ler (23-24) iki seferde bir {item:6995} düşürür. Hepsi elittir: grup kurman önerilir. Oyuncular onları tek tek, zorlanarak tek başına kesiyor; üç kişilik bir grupla kolaydır. Kendilerini iyileştirirler, canları azalınca yardım çağırmak için kaçarlar ve Sea Witch'ler yakın mesafede {spell:122} kullanır. Bazı oyuncular raid grubundayken düşmediğini bildiriyor.",

	-- Step 13: The Purified Kor Gem
	-- {item:272448} Purified Kor Gem
	["The {item:272448}"] = "{item:272448}",
	-- {npc:259649} Ulric Frostveil · {item:272448} Purified Kor Gem · {npc:248840} Trevan Rol
	["Back to {npc:259649} at Zoram'gar: he cleanses the gem. Keep the {item:272448} for {npc:248840}."] = "Zoram'gar'daki {npc:259649}'e dön: mücevheri arındırır. {item:272448}'i {npc:248840} için sakla.",

	-- Step 14: Trevan Rol
	-- {npc:248840} Trevan Rol · {area:228} Sepulcher · {item:268192} Bundle of Blacksmithing Materials · {area:272} Tarren Mill
	["Bring the lumber, the ingot and the gem to {npc:248840} in the {area:228}. He gives you a {item:268192} for a smith in {area:272}: keep it in your bags."] = "Keresteyi, külçeyi ve mücevheri {area:228}'daki {npc:248840}'a götür. Sana {area:272}'deki bir demirci için {item:268192} verir: çantalarında sakla.",

	-- Step 15: Ott
	-- {npc:3539} Ott · {area:272} Tarren Mill · {zone:1424} Hillsbrad Foothills · {quest:95125} Ott's Masterwork
	["{npc:3539}, the weaponsmith, stands just south of {area:272} in {zone:1424}. Accepting {quest:95125} starts the forging: step back and wait near him until he is done."] = "Silah ustası {npc:3539}, {zone:1424}'de {area:272}'in hemen güneyinde durur. {quest:95125} görevini kabul etmek dövme işini başlatır: geri çekil ve işi bitene kadar yakınında bekle.",
	-- {npc:3539} Ott
	["Watch {npc:3539} forge the blade"] = "{npc:3539}'un kılıcı dövmesini izle",
	-- {npc:3539} Ott · {quest:95125} Ott's Masterwork
	["{npc:3539} gives you {quest:95125}"] = "{npc:3539} sana {quest:95125} görevini verir",

	-- Step 16: The Moonsilver Blade
	-- {npc:248840} Trevan Rol · {area:228} Sepulcher · {item:268484} Moonsilver Blade
	["Back to {npc:248840} in the {area:228}'s lower part: he hands you the {item:268484}, a two-handed sword."] = "{area:228}'ın alt kısmındaki {npc:248840}'a dön: sana iki elli bir kılıç olan {item:268484}'i verir.",

	-- Step 17: Two-Handed Swords
	-- {npc:11870} Archibald · {zone:1458} Undercity · {object:36070} War Quarter · {spell:202} Two-Handed Swords
	["The blade is a two-handed sword, and you need the skill to hit a level 25 elite with it. {npc:11870}, the weapon master in the {zone:1458}'s {object:36070}, teaches {spell:202} for a small fee; then swing it on easy mobs until the skill is near its cap (five points per level)."] = "Kılıç iki ellidir; onunla 25. seviye elit bir yaratığa isabet ettirebilmek için silah becerin yeterli olmalı. {zone:1458}'nin {object:36070} bölümündeki silah ustası {npc:11870}, küçük bir ücret karşılığında {spell:202} öğretir; sonra silah becerin sınıra yaklaşana kadar (seviye başına beş puan) kolay yaratıklar üzerinde kılıcı savur.",

	-- Step 18: Old Fire-Eye
	-- {quest:95140} Old Fire-Eye · {area:228} Sepulcher · {area:17065} Gilneas · {item:268484} Moonsilver Blade
	["{quest:95140}, the great worgen, roams the woods south of the {area:228} toward the gates of {area:17065}. He is elite (level 25): players have killed him from 22 up, one needed a second, another soloed him at 25. A purple shield guards him until the first swing with the {item:268484} lands, and a message says when it breaks."] = "Büyük worgen {quest:95140}, {area:228}'ın güneyindeki ormanlarda, {area:17065} kapılarına doğru dolaşır. Elittir (seviye 25): oyuncular onu 22. seviyeden itibaren öldürdü, birinin ikinci bir kişiye ihtiyacı oldu, bir başkası 25'te tek başına kesti. {item:268484} ile ilk vuruşun isabet edene kadar onu mor bir kalkan korur; kırıldığını bir mesaj bildirir.",
	-- {npc:259620} Lumina Windsinger · {area:228} Sepulcher
	["{npc:259620}, the {area:228}"] = "{npc:259620}, {area:228}",
	-- {quest:95140} Old Fire-Eye · {item:268484} Moonsilver Blade
	["{quest:95140}, with the {item:268484} equipped"] = "{quest:95140}, {item:268484} kuşanmışken",

	-- Step 19: Wolfsbane
	-- {npc:259620} Lumina Windsinger · {area:228} Sepulcher · {item:268484} Moonsilver Blade · {item:267369} Wolfsbane
	["Back to {npc:259620} in the {area:228} with the {item:268484} (the quest asks for it): she takes it and blesses it with the magic of her people into {item:267369}."] = "{item:268484} ile {area:228}'daki {npc:259620}'a dön (görev onu ister): kılıcı alır ve halkının büyüsüyle kutsayarak {item:267369}'e dönüştürür.",
}
