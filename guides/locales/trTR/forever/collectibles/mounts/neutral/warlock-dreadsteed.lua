-- Turkish (trTR): the guide forever/collectibles/mounts/neutral/warlock-dreadsteed (forever/collectibles/mounts/neutral/warlock-dreadsteed.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Warlock Dreadsteed"] = "Warlock Dreadsteed",
	["Your epic mount at 60, summoned anywhere: no epic horse to buy and no 1,000g Journeyman Riding needed."] = "60. seviyede her yerde çağırabileceğin Epic bineğin: satın alacağın bir Epic at da, 1.000 altınlık Journeyman Riding de gerekmez.",

	-- Step 1: Mor'zul Bloodbringer (Stormwind)
	-- {npc:5520} Spackle Thornberry · {object:2164} Slaughtered Lamb · {quest:7562} Mor'zul Bloodbringer · {zone:1428} Burning Steppes
	["At 60 {npc:5520}, the demon trainer in the {object:2164}, sends you to {quest:7562} in the {zone:1428}."] = "60. seviyede {object:2164} meyhanesindeki iblis eğitmeni {npc:5520}, {quest:7562} göreviyle seni {zone:1428} bölgesine yollar.",

	-- Step 2: Mor'zul Bloodbringer (Ironforge)
	-- {npc:6382} Jubahl Corpseseeker · {zone:1455} Ironforge · {quest:7562} Mor'zul Bloodbringer · {zone:1428} Burning Steppes
	["At 60 {npc:6382}, the demon trainer in {zone:1455}, sends you to {quest:7562} in the {zone:1428}."] = "60. seviyede {zone:1455}'daki iblis eğitmeni {npc:6382}, {quest:7562} göreviyle seni {zone:1428} bölgesine yollar.",

	-- Step 3: Mor'zul Bloodbringer (Orgrimmar)
	-- {npc:5815} Kurgul · {object:172960} Cleft of Shadow · {quest:7562} Mor'zul Bloodbringer · {zone:1428} Burning Steppes
	["At 60 {npc:5815}, the demon trainer in the {object:172960}, sends you to {quest:7562} in the {zone:1428}."] = "60. seviyede {object:172960}'daki iblis eğitmeni {npc:5815}, {quest:7562} göreviyle seni {zone:1428} bölgesine yollar.",

	-- Step 4: Mor'zul Bloodbringer (Undercity)
	-- {npc:5753} Martha Strain · {object:36082} Magic Quarter · {quest:7562} Mor'zul Bloodbringer · {zone:1428} Burning Steppes
	["At 60 {npc:5753}, the demon trainer in the {object:36082}, sends you to {quest:7562} in the {zone:1428}."] = "60. seviyede {object:36082} semtindeki iblis eğitmeni {npc:5753}, {quest:7562} göreviyle seni {zone:1428} bölgesine yollar.",

	-- Step 5: Mor'zul Bloodbringer
	-- {quest:7562} Mor'zul Bloodbringer · {npc:14437} Gorzeeki Wildeyes · {area:255} Altar of Storms · {zone:1428} Burning Steppes · {area:254} Blackrock Mountain · {npc:14522} Ur'dan · {area:2057} Scholomance · {area:2577} Dire Maul
	["{quest:7562} and his goblin {npc:14437} camp on the hill across the road from the {area:255}, in the far north-west of the {zone:1428}, west of {area:254}. The chain is long: about 420 gold in {npc:14437}'s and {npc:14522}'s goods, a pile of crafted materials, the {area:2057} and {area:2577}. Start buying or gathering the materials of the next steps now."] = "{quest:7562} ve goblini {npc:14437}, {zone:1428} bölgesinin en kuzeybatısında, {area:254} dağının batısında, {area:255} sunağının karşısında yolun öbür yanındaki tepede kamp kurmuştur. Zincir uzun: {npc:14437} ile {npc:14522}'dan alınacak mallar için yaklaşık 420 altın, bir yığın üretilmiş malzeme, ayrıca {area:2057} ve {area:2577} zindanları. Sonraki adımların malzemelerini şimdiden satın almaya ya da toplamaya başla.",

	-- Step 6: Raging Beast's Blood
	-- {zone:1452} Winterspring · {area:2250} Owl Wing Thicket · {area:2242} Hidden Grove
	["Every owlbeast of {zone:1452} (level 53-58, none elite) drops the blood about one time in three: about ninety kills for thirty. {area:2250}, in the north-east, and the {area:2242}'s surroundings are packed with them, and they respawn in five and a half minutes."] = "{zone:1452} bölgesindeki her owlbeast (53-58. seviye, hiçbiri elit değil) kanı yaklaşık üç öldürmede bir düşürür: otuz kan için yaklaşık doksan öldürme. Kuzeydoğudaki {area:2250} ile {area:2242} korusunun çevresi bunlarla dolu ve beş buçuk dakikada yeniden doğarlar.",

	-- Step 7: Wildeyes
	-- {npc:14436} Mor'zul Bloodbringer · {item:18591} Case of Blood · {npc:14437} Gorzeeki Wildeyes · {quest:7623} Lord Banehollow · {area:1763} Jaedenar · {npc:14523} Ulathek
	-- plural, as words: Shadowy Potions = {item:18802} Shadowy Potion
	["Back to {npc:14436}: he gives you the {item:18591} for {npc:14437} beside him. Then {npc:14436} asks for the bell, the wheel and the candle, and {npc:14437} sends you to {quest:7623} in {area:1763}: buy three Shadowy Potions from him for that trip (6 gold each: one to walk in, one after {npc:14523}, and a spare in case one runs out) and bring 150 gold for the stardust."] = "{npc:14436}'a geri dön: yanındaki {npc:14437} için sana {item:18591} verir. Ardından {npc:14436} zili, çarkı ve mumu ister; {npc:14437} de seni {quest:7623} göreviyle {area:1763}'a yollar: bu yolculuk için ondan üç Shadowy Potion satın al (tanesi 6 altın: biri içeri girmek için, biri {npc:14523}'ten sonrası için, biri de etkisi biterse diye yedek) ve yıldız tozu için 150 altın götür.",
	-- {item:18591} Case of Blood
	["he gives you the {item:18591}"] = "sana {item:18591} verir",
	-- {item:18802} Shadowy Potion · {npc:14437} Gorzeeki Wildeyes
	["{item:18802}, from {npc:14437}"] = "{item:18802}, {npc:14437}'dan",

	-- Step 8: The ritual pieces
	["The ritual pieces"] = "Ritüel parçaları",
	-- {npc:14437} Gorzeeki Wildeyes · {skill:171} Alchemy · {item:8925} Crystal Vial · {skill:333} Enchanting · {item:11370} Dark Iron Ore · {skill:186} Mining · {zone:1428} Burning Steppes · {area:1584} Blackrock Depths · {skill:393} Skinning · {npc:7043} Flamescale Wyrmkin
	-- plural, as words: Ghost Mushrooms = {item:8845} Ghost Mushroom · Large Brilliant Shards = {item:14344} Large Brilliant Shard · Dark Iron Deposits = {object:165658} Dark Iron Deposit · Black Dragonscales = {item:15416} Black Dragonscale
	["{npc:14437} wants 10 Elixirs of Shadow Power ({skill:171}: 3 Ghost Mushrooms and a {item:8925} each), 6 Large Brilliant Shards ({skill:333}: disenchant level 51+ blue items), 25 {item:11370} ({skill:186} 230: the Dark Iron Deposits of the {zone:1428} and {area:1584}) and 35 Black Dragonscales ({skill:393}: the black dragonkin of the {zone:1428}, a few percent a kill, best from the {npc:7043}). Make or gather what your professions allow and buy the rest at the Auction House; it can take a while to find 35 scales."] = "{npc:14437} senden 10 Elixir of Shadow Power ({skill:171}: her biri için 3 Ghost Mushroom ve 1 {item:8925}), 6 Large Brilliant Shard ({skill:333}: 51+ seviye mavi eşyalara Disenchant uygula), 25 {item:11370} ({skill:186} 230: {zone:1428} bölgesindeki ve {area:1584} içindeki Dark Iron Deposit damarları) ve 35 Black Dragonscale ({skill:393}: {zone:1428} bölgesindeki siyah dragonkin'ler, öldürme başına yüzde birkaç şans, en çok da {npc:7043} yaratıklarından) ister. Mesleklerinin elverdiğini kendin üret ya da topla, kalanını Auction House'tan satın al; 35 pul bulmak biraz zaman alabilir.",
	-- {item:9264} Elixir of Shadow Power
	["{item:9264}: the Auction House"] = "{item:9264}: Auction House",
	-- {item:14344} Large Brilliant Shard
	["{item:14344}: the Auction House"] = "{item:14344}: Auction House",

	-- Step 9: Arcanite
	-- {npc:14437} Gorzeeki Wildeyes · {item:18629} Black Lodestone · {item:12363} Arcane Crystal · {item:12359} Thorium Bar
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["Hand the three pieces to {npc:14437}. He then wants 3 Arcanite Bars for the {item:18629}: alchemists transmute them (an {item:12363} and a {item:12359} each, on a long cooldown); everyone else buys them."] = "Üç parçayı {npc:14437}'a teslim et. Ardından {item:18629} için 3 Arcanite Bar ister: Alchemy mesleği olanlar bunları Transmute ile üretir (her biri için 1 {item:12363} ve 1 {item:12359}, bekleme süresi uzun); diğer herkes satın alır.",
	-- {item:12360} Arcanite Bar
	["{item:12360}: the Auction House"] = "{item:12360}: Auction House",

	-- Step 10: Lord Banehollow
	-- {area:1763} Jaedenar · {area:1997} Bloodvenom Post · {zone:1448} Felwood · {area:1770} Shadow Hold · {item:18802} Shadowy Potion · {spell:23179} Taint of Shadow · {quest:7623} Lord Banehollow
	["{area:1763} lies just south of {area:1997} in western {zone:1448}, west of the road; of its two caves, {area:1770} is the northern one, further up the hill. A {item:18802} makes the Shadow Council there treat you as one of their own for 20 minutes ({spell:23179}), and {quest:7623} talks only while it lasts. The oozes in the red pool and the succubus Rakaiah beyond them still attack. Banehollow, a great winged dreadlord, is at the back: past the second, red pool, up the ramp and across two bridges."] = "{area:1763}, {zone:1448} bölgesinin batısında, {area:1997}'un hemen güneyinde, yolun batısındadır; iki mağarasından kuzeyde, tepenin daha yukarısında olanı {area:1770}'dur. {item:18802} oradaki Shadow Council'in seni 20 dakika boyunca kendilerinden biri saymasını sağlar ({spell:23179}); {quest:7623} görevi için konuşma ancak bu etki sürerken mümkündür. Kırmızı havuzdaki balçıklar ve onların ötesindeki succubus Rakaiah yine de saldırır. Büyük, kanatlı bir dreadlord olan Banehollow en arkadadır: ikinci, kırmızı havuzu geç, rampadan çık ve iki köprüyü aş.",

	-- Step 11: Ulathek the Traitor
	-- {npc:14523} Ulathek · {spell:23179} Taint of Shadow · {npc:9516} Lord Banehollow
	["{npc:14523} waits in a small side room up a bridge you passed on the way down. Speak to him and he and four guards attack (all level 57, none elite): let your voidwalker hold the guards and burn {npc:14523}, sacrificing it if you must. Or click off your {spell:23179} aura to start the fight, kill {npc:14523}, then drink another potion: the guards stop at once. Take his heart back to {npc:9516} with a potion active."] = "{npc:14523}, aşağı inerken geçtiğin bir köprünün yukarısındaki küçük bir yan odada bekler. Onunla konuşunca o ve dört muhafız saldırır (hepsi 57. seviye, hiçbiri elit değil): muhafızları voidwalker'ın tutsun, sen {npc:14523}'i hızla indir; gerekirse voidwalker'ı feda et. Ya da dövüşü başlatmak için {spell:23179} aurasına tıklayıp kaldır, {npc:14523}'i öldür, sonra yeni bir iksir iç: muhafızlar hemen durur. Kalbini, bir iksirin etkisi sürerken {npc:9516}'ya götür.",

	-- Step 12: Xorothian Stardust
	-- {npc:14522} Ur'dan · {quest:7623} Lord Banehollow · {item:18687} Xorothian Stardust · {item:18802} Shadowy Potion
	["{npc:14522}, beside {quest:7623}, sells the {item:18687} for 150 gold. He deals with you only while a {item:18802} is active."] = "{quest:7623}'nun yanındaki {npc:14522}, {item:18687}'ı 150 altına satar. Seninle yalnızca bir {item:18802} etkisi sürerken alışveriş yapar.",
	-- {item:18687} Xorothian Stardust · {npc:14522} Ur'dan
	["{item:18687}, from {npc:14522}"] = "{item:18687}, {npc:14522}'dan",

	-- Step 13: Imp Delivery
	-- {npc:14437} Gorzeeki Wildeyes · {quest:7630} Arcanite · {item:18688} Imp in a Jar · {area:2057} Scholomance
	["Back to {npc:14437} with the stardust; with the {quest:7630} also done he gives you the {item:18688} for the {area:2057}. Put a group of five together now: a party, not a raid group."] = "Yıldız tozuyla {npc:14437}'a dön; {quest:7630} görevini de bitirdiysen sana {area:2057} için {item:18688} verir. Şimdi beş kişilik bir grup kur: raid grubu değil, normal bir grup.",
	-- {quest:7625} Xorothian Stardust · {npc:14522} Ur'dan
	["{quest:7625}, from {npc:14522}"] = "{quest:7625} görevi, {npc:14522}'dan",

	-- Step 14: The Scholomance
	-- {area:2057} Scholomance
	["The {area:2057}"] = "{area:2057}",
	-- {area:2057} Scholomance · {area:2298} Caer Darrow · {zone:1422} Western Plaguelands · {item:13704} Skeleton Key · {npc:10508} Ras Frostwhisper · {item:18688} Imp in a Jar · {npc:14500} J'eevee
	["The {area:2057} (level 58-60, a group of five) lies under {area:2298}, the island town in the south-east of the {zone:1422}, and its door needs the {item:13704} or a rogue. The alchemy lab tables are to the right in {npc:10508}'s room, where the {item:18688} lets {npc:14500} make the parchment; Ras need not die, but it only counts at this lab and only in a party."] = "{area:2057} (58-60. seviye, beş kişilik grup), {zone:1422} bölgesinin güneydoğusundaki ada kasabası {area:2298}'un altındadır ve kapısı için {item:13704} ya da bir Rogue gerekir. Simya laboratuvarı masaları {npc:10508}'ın odasında, sağ taraftadır; burada {item:18688} sayesinde {npc:14500} parşömeni hazırlar. Ras'ın ölmesi gerekmez, ama bu yalnızca bu laboratuvarda ve yalnızca grup halindeyken sayılır.",
	-- {item:18688} Imp in a Jar
	["Use the {item:18688} at the alchemy lab inside"] = "İçerideki simya laboratuvarında {item:18688}'ı kullan",

	-- Step 15: Dreadsteed of Xoroth
	-- {npc:14437} Gorzeeki Wildeyes · {npc:14436} Mor'zul Bloodbringer · {item:18663} J'eevee's Jar · {item:18629} Black Lodestone · {item:18670} Xorothian Glyphs
	-- plural, as words: Soul Shards = {item:6265} Soul Shard
	["Back to {npc:14437}, then {npc:14436} hands you his instructions. Buy {item:18663} (150 gold), the {item:18629} (50) and the {item:18670} (50) from {npc:14437}; a warlock friend who owns them can bring theirs instead. Every other warlock who will recharge the nodes needs a Lodestone of their own. Carry 15 or more Soul Shards."] = "{npc:14437}'a dön, ardından {npc:14436} sana talimatlarını verir. {npc:14437}'dan {item:18663} (150 altın), {item:18629} (50) ve {item:18670} (50) satın al; bunlara sahip bir Warlock arkadaşın onun yerine kendininkileri getirebilir. Düğümleri yeniden dolduracak diğer her Warlock'un kendi Lodestone'u olmalı. Yanında 15 veya daha fazla Soul Shard taşı.",
	-- {item:18663} J'eevee's Jar
	["{item:18663}, 150 gold"] = "{item:18663}, 150 altın",
	-- {item:18629} Black Lodestone
	["{item:18629}, 50 gold"] = "{item:18629}, 50 altın",
	-- {item:18670} Xorothian Glyphs
	["{item:18670}, 50 gold"] = "{item:18670}, 50 altın",

	-- Step 16: Into Dire Maul West
	["Into Dire Maul West"] = "Dire Maul West'e gir",
	-- {area:2577} Dire Maul · {zone:1444} Feralas · {item:18249} Crescent Key · {npc:11496} Immol'thar
	["{area:2577} stands in the ruins of central {zone:1444}: from the gate at the foot of the ruins, walk up through the outer courtyards to the west wing's door at the north end. That door and an inner door need the {item:18249} (it drops from Pusillin in Dire Maul East) or a rogue with 300 Lockpicking. Bring a party of five. Lower {npc:11496}'s shield by killing the guardians of the five pylons (two stand in his own room), then kill {npc:11496}: his dais is the summoning circle. Rest and rebuff before you start."] = "{area:2577}, {zone:1444} bölgesinin ortasındaki harabelerdedir: harabelerin eteğindeki kapıdan dış avlulardan geçerek yukarı, kuzey uçtaki batı kanadı kapısına yürü. Bu kapı ve içerideki bir kapı için {item:18249} (Dire Maul East'teki Pusillin düşürür) ya da 300 Lockpicking becerisine sahip bir Rogue gerekir. Beş kişilik bir grup getir. Beş pilonun bekçilerini öldürerek {npc:11496}'ın kalkanını indir (ikisi onun kendi odasındadır), sonra {npc:11496}'ı öldür: kürsüsü çağırma çemberidir. Başlamadan önce dinlen ve buff'larını tazele.",
	-- {npc:11496} Immol'thar
	["{npc:11496}, inside the west wing"] = "{npc:11496}, batı kanadının içinde",

	-- Step 17: The ritual
	["The ritual"] = "Ritüel",
	-- {item:18663} J'eevee's Jar · {npc:14500} J'eevee · {item:6265} Soul Shard · {item:18670} Xorothian Glyphs · {npc:14502} Xorothian Dreadsteed · {npc:14506} Lord Hel'nurath · {npc:14504} Dreadsteed Spirit
	-- plural, as words: Dread Guards = {npc:14483} Dread Guard
	["Stand on the dais and use {item:18663}: {npc:14500} sets out the Bell, the Wheel and the Candle. The Bell heals warlocks, the Wheel shields the party, the Candle burns the imps: ignore the imps and kill the Dread Guards (elite felguards, about ten, sometimes two at once); Banish or Enslave helps. Give one player each node to watch: when one sags, tilts and sounds, a warlock with a Lodestone recharges it, a 3-second cast that any hit breaks (a {item:6265} each), so keep attackers off them. If all three fail, the ritual ends and you start again; while one stands it survives even a wipe. After about six minutes nine symbols glow and a red vortex closes the circle: walk out and the remaining demons vanish at its edge. Rest, then use the {item:18670}. Kill the {npc:14502} (level 62, elite); at half health {npc:14506} joins, a hard hitter who knocks you back. Speak to the {npc:14504}: every warlock in the party who is on this quest can bind it."] = "Kürsüye çık ve {item:18663}'ı kullan: {npc:14500} zili, çarkı ve mumu yerleştirir. Zil Warlock'ları iyileştirir, çark grubu kalkanla korur, mum imp'leri yakar: imp'leri boş ver ve Dread Guards'ı öldür (elit felguard'lar, yaklaşık on tane, bazen ikisi birden); Banish ya da Enslave işe yarar. Her düğümü izlemesi için bir oyuncu görevlendir: biri sarkıp eğilir ve ses çıkarırsa, Lodestone'u olan bir Warlock onu yeniden doldurur; bu, herhangi bir vuruşun kestiği 3 saniyelik bir büyüdür (her biri bir {item:6265} harcar), o yüzden saldırganları onlardan uzak tut. Üçü de sönerse ritüel biter ve baştan başlarsın; biri ayakta kaldıkça ritüel, grup tamamen ölse (wipe) bile sürer. Yaklaşık altı dakika sonra dokuz sembol parlar ve kırmızı bir girdap çemberi kapatır: dışarı yürü, kalan iblisler girdabın kenarında yok olur. Dinlen, sonra {item:18670}'i kullan. {npc:14502}'i öldür (62. seviye, elit); canı yarıya inince {npc:14506} da katılır: sert vurur ve seni geri savurur. {npc:14504} ile konuş: grupta bu görevi yapan her Warlock onu bağlayabilir.",
	-- {item:18663} J'eevee's Jar · {npc:11496} Immol'thar
	["{item:18663}, on {npc:11496}'s dais"] = "{item:18663}, {npc:11496}'ın kürsüsünde",
	-- {item:18670} Xorothian Glyphs
	["{item:18670}, once the circle is complete"] = "{item:18670}, çember tamamlanınca",
}
