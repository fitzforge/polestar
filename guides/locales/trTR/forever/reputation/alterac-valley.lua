-- Turkish (trTR): the guide forever/reputation/alterac-valley (forever/reputation/alterac-valley.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Alterac Valley Reputation"] = "Alterac Valley itibarı",
	["One-time quests worth 2,000 and big wins make it the quickest of the four; Exalted gives a Legacy Point."] = "2.000 itibarlık tek seferlik görevler ve büyük galibiyetler sayesinde dördünün en hızlısıdır; Exalted bir Legacy Point verir.",
	["Master of Alterac Valley: a Legacy Point at Exalted"] = "Master of Alterac Valley: Exalted olunca bir Legacy Point",

	-- Step 1: Lieutenant Rotimer
	-- {zone:1459} Alterac Valley · {zone:1455} Ironforge · {npc:13843} Lieutenant Rotimer · {object:32372} Great Forge
	["{zone:1459} is a 40 against 40 battle for level 51 and up, and the fastest of the four battleground reputations: it has about 2,000 reputation of one-time quests, and a full win pays several hundred. The same one-time quests also pay 1,870 {zone:1455} reputation. {npc:13843} recruits outside the {object:32372}. Forever's Legacy Diplomat perk adds up to 10% to every number in this guide."] = "{zone:1459}, 51. seviye ve üstü için 40'a 40 bir savaştır ve dört savaş alanı itibarının en hızlısıdır: yaklaşık 2.000 itibarlık tek seferlik görevleri vardır ve tam bir galibiyet birkaç yüz itibar kazandırır. Aynı tek seferlik görevler ayrıca 1.870 {zone:1455} itibarı verir. {npc:13843}, {object:32372} önünde asker toplar. Forever'ın Legacy Diplomat avantajı bu rehberdeki her sayıyı %10'a kadar artırır.",

	-- Step 2: Lieutenant Haggerdin
	-- {zone:1459} Alterac Valley · {zone:1416} Alterac Mountains · {area:287} Hillsbrad
	["The Stormpike camp stands outside the {zone:1459} gate, on the {zone:1416} side above {area:287}. Take every quest here: they all pay 100 or more, once."] = "Stormpike kampı {zone:1459} kapısının dışında, {zone:1416} tarafında, {area:287} alanının yukarısındadır. Buradaki her görevi al: hepsi bir kereliğine 100 ya da daha fazla itibar verir.",
	-- {quest:7162} Proving Grounds · {item:17849} Stormpike Banner · {area:3058} Icewing Cavern
	["{quest:7162}: the {item:17849} in {area:3058}, 100"] = "{quest:7162}: {area:3058} mağarasındaki {item:17849}, 100",
	-- {npc:13777} Sergeant Durgen Stormpike
	["{npc:13777}: assault a graveyard, 100"] = "{npc:13777}: bir mezarlığa saldır, 100",
	["destroy a tower or bunker banner, 100"] = "bir kule ya da sığınak sancağını yok et, 100",
	["capture a mine, 100"] = "bir madeni ele geçir, 100",

	-- Step 3: Dun Baldar
	-- {area:2959} Dun Baldar
	["Queue at the gate, at any battlemaster or from the battleground screen; you enter at {area:2959} in the north. Before the gates open, take the quests in the town: they are done during the battle."] = "Kapıda, herhangi bir Battlemaster yanında ya da savaş alanı penceresinden sıraya gir; kuzeydeki {area:2959} kasabasında başlarsın. Kapılar açılmadan önce kasabadaki görevleri al: savaş sırasında tamamlanırlar.",

	-- Step 4: Icewing Cavern
	-- {area:3058} Icewing Cavern · {area:2959} Dun Baldar · {item:17849} Stormpike Banner
	["{area:3058} lies southwest of {area:2959}. The {item:17849} stands at the back of the cave, past the yetis and harpies."] = "{area:3058} mağarası {area:2959} kasabasının güneybatısındadır. {item:17849} mağaranın en arkasında, yetileri ve harpileri geçince durur.",

	-- Step 5: The battle
	["The battle"] = "Savaş",
	-- {npc:11946} Drek'Thar · {quest:7223} Armor Scraps · {area:3301} Snowfall Graveyard · {area:2963} Coldtooth Mine · {npc:13154} Commander Louis Philips · {area:2962} Tower Point · {npc:13597} Frostwolf Explosives Expert · {area:2961} Frostwolf Village · {quest:7301} Fallen Sky Lords · {npc:11947} Captain Galvangar
	["Most of this happens on the way to {npc:11946}. Loot {quest:7223} from Horde players and guards you kill. Assault the {area:3301} or any Horde graveyard, burn a Horde tower (click its banner), and take {area:2963}. {npc:13154} stands at {area:2962}; the {npc:13597} at {area:2961}. {quest:7301} asks you to find where the three wing commanders landed. In Classic every tower, graveyard or mine paid 12 reputation, {npc:11947} 125 and {npc:11946} about 300."] = "Bunların çoğu {npc:11946} yolunda olur. Öldürdüğün Horde oyuncularından ve muhafızlardan {quest:7223} topla. {area:3301} mezarlığına ya da herhangi bir Horde mezarlığına saldır, bir Horde kulesini yak (sancağına tıkla) ve {area:2963} madenini ele geçir. {npc:13154} {area:2962} kulesinde durur; {npc:13597} ise {area:2961} köyünde. {quest:7301} görevi üç kanat komutanının nereye indiğini bulmanı ister. Classic'te her kule, mezarlık ya da maden 12 itibar, {npc:11947} 125, {npc:11946} ise yaklaşık 300 itibar veriyordu.",
	["assault a graveyard"] = "bir mezarlığa saldır",
	["Iceblood Tower banner"] = "Iceblood Tower sancağı",
	-- {npc:13437} Wing Commander Ichman
	["{npc:13437}'s spot"] = "{npc:13437}'ın yeri",
	-- {npc:13439} Wing Commander Vipore
	["{npc:13439}'s spot"] = "{npc:13439}'un yeri",
	-- {npc:13438} Wing Commander Slidore
	["{npc:13438}'s spot"] = "{npc:13438}'un yeri",

	-- Step 6: Back in Dun Baldar
	-- {area:2959} Dun Baldar
	["Back in {area:2959}"] = "Yeniden {area:2959} kasabasında",

	-- Step 7: Back at the gate
	["Back at the gate"] = "Yeniden kapıda",
	-- {npc:15351} Alliance Brigadier General · {npc:13841} Lieutenant Haggerdin · {quest:8375} Remember Alterac Valley! · {zone:1459} Alterac Valley
	["Your first Alterac Valley Marks of Honor go to the {npc:15351} beside {npc:13841}: 150 the first time ({quest:8375}), then 100 for every 3 more. Forever's PvP gear also costs Marks of Honor along with honor: decide what you want before you hand them in. You can carry at most 30 {zone:1459} marks: hand in or spend them before you reach that."] = "İlk Alterac Valley Mark of Honor'larını {npc:13841}'in yanındaki {npc:15351} adlı NPC'ye teslim et: ilk seferde 150 itibar ({quest:8375}), sonra her 3 mark için 100. Forever'ın PvP ekipmanı da onurun yanında Mark of Honor ister: teslim etmeden önce ne istediğine karar ver. En fazla 30 {zone:1459} mark'ı taşıyabilirsin: o sayıya ulaşmadan teslim et ya da harca.",
	["Alterac Valley Marks of Honor: play games"] = "Alterac Valley Mark of Honor: maçlara gir",

	-- Step 8: Stormpike Guard to Friendly
	-- {faction:730} Stormpike Guard
	["{faction:730} to Friendly"] = "{faction:730} itibarını Friendly seviyesine çıkar",
	-- {npc:13816} Prospector Stonehewer · {npc:11946} Drek'Thar · {quest:8271} Hero of the Stormpike
	["{npc:13816} by the gate wants {npc:11946} dead: win a game in which your team kills him. Then he lets you pick a weapon ({quest:8271})."] = "Kapının yanındaki {npc:13816}, {npc:11946}'ın ölümünü istiyor: takımının onu öldürdüğü bir maç kazan. Sonra bir silah seçmene izin verir ({quest:8271}).",
	-- {quest:8271} Hero of the Stormpike
	["{quest:8271}, 10 and a weapon"] = "{quest:8271}, 10 ve bir silah",

	-- Step 9: Rise and Be Recognized
	-- {npc:13841} Lieutenant Haggerdin · {item:17354} Master Ryson's All Seeing Eye · {npc:12159} Korrak the Bloodrager · {item:19032} Stormpike Battle Tabard · {npc:13217} Thanthaldis Snowgleam
	["Friendly lets {npc:13841} upgrade your insignia: 100 reputation. Friendly to Honored is 6000 reputation. In Classic a full win paid 300 to 700 with its 3 marks; the Brigadier General keeps taking 3 marks for 100. Inside, {item:17354} (75, from the Winterax caves) repeats every game; {npc:12159} (200, when he appears in the middle of the valley) goes back to {npc:13841} here. Friendly opens the {item:19032} (1g) and the Superior Healing and Mana Draughts (5s) at {npc:13217} beside him."] = "Friendly olunca {npc:13841} nişanını yükseltir: 100 itibar. Friendly ile Honored arası 6000 itibardır. Classic'te tam bir galibiyet 3 mark'ıyla birlikte 300 ila 700 itibar veriyordu; Brigadier General 3 mark karşılığında 100 itibar vermeye devam eder. İçeride {item:17354} (75, Winterax mağaralarından) her maçta tekrarlanır; {npc:12159} (200, vadinin ortasında belirdiğinde) buradaki {npc:13841}'e teslim edilir. Friendly, onun yanındaki {npc:13217} adlı satıcıda {item:19032} (1 altın) ile Superior Healing ve Mana Draught'larını (5 gümüş) açar.",
	-- {item:19032} Stormpike Battle Tabard
	["{item:19032}, 1g"] = "{item:19032}, 1 altın",
	-- {npc:15351} Alliance Brigadier General · {quest:8375} Remember Alterac Valley!
	["{npc:15351}: {quest:8375} again, 100 for 3 marks"] = "{npc:15351}: yine {quest:8375}, 3 mark karşılığında 100",

	-- Step 10: Honored Amongst the Guard
	-- {npc:13217} Thanthaldis Snowgleam · {npc:13841} Lieutenant Haggerdin
	-- plural, as words: Sage's Cloaks = {item:6614} Sage's Cloak
	["Honored: insignia rank 3, 100 reputation. Honored to Revered is 12000 reputation. {npc:13217} beside {npc:13841} sells the Stormpike Soldier's and Sage's Cloaks and Pendants (about 7g each), the Stormpike belts (4g74s to 7g12s) and the Major Healing and Mana Draughts (10s)."] = "Honored: nişan 3. kademe, 100 itibar. Honored ile Revered arası 12000 itibardır. {npc:13841}'in yanındaki {npc:13217}, Stormpike Soldier's ve Sage's Cloak ile Pendant'larını (her biri yaklaşık 7 altın), Stormpike kemerlerini (4 altın 74 gümüş ile 7 altın 12 gümüş arası) ve Major Healing ve Mana Draught'larını (10 gümüş) satar.",
	-- {npc:15351} Alliance Brigadier General
	["{npc:15351}: 100 for 3 marks"] = "{npc:15351}: 3 mark karşılığında 100",

	-- Step 11: Earned Reverence
	-- {npc:13217} Thanthaldis Snowgleam · {item:19100} Electrified Dagger · {item:19102} Crackling Staff · {item:19104} Stormstrike Hammer · {npc:14752} Stormpike Battle Standard · {zone:1459} Alterac Valley · {zone:1461} Arathi Basin · {zone:1460} Warsong Gulch
	["Revered: insignia rank 4, 150 reputation. Revered to Exalted is 21000 reputation, half the climb. Revered opens the weapons at {npc:13217}: {item:19100}, {item:19102} and {item:19104} (31g65s to 39g85s), and the {npc:14752} (5g). At 51 and up Concerted Efforts (3 marks each from {zone:1459}, {zone:1461} and {zone:1460}) pays 200 the first time and 150 after, plus reputation for the other two battlegrounds."] = "Revered: nişan 4. kademe, 150 itibar. Revered ile Exalted arası 21000 itibardır, tüm tırmanışın yarısı. Revered, {npc:13217} adlı satıcıda silahları açar: {item:19100}, {item:19102} ve {item:19104} (31 altın 65 gümüş ile 39 altın 85 gümüş arası) ve {npc:14752} (5 altın). 51. seviye ve üstünde Concerted Efforts ({zone:1459}, {zone:1461} ve {zone:1460} savaş alanlarının her birinden 3 mark) ilk seferde 200, sonrasında 150 itibar verir; ayrıca diğer iki savaş alanı için de itibar kazandırır.",
	-- {npc:15351} Alliance Brigadier General
	["{npc:15351}: Concerted Efforts"] = "{npc:15351}: Concerted Efforts",
	-- {npc:13217} Thanthaldis Snowgleam
	["{npc:13217}: Revered rewards"] = "{npc:13217}: Revered ödülleri",

	-- Step 12: Legendary Heroes
	-- {npc:13217} Thanthaldis Snowgleam · {item:19030} Stormpike Battle Charger · {item:19325} Don Julio's Band · {item:21563} Don Rodrigo's Band · {item:19323} The Unstoppable Force · {item:19321} The Immovable Object · {item:19324} The Lobotomizer
	["Exalted gives the Legacy Point \"Master of Alterac Valley\" and the last two insignia, 400 reputation that no longer counts for anything but the insignia. {npc:13217} sells the {item:19030} (200g, level 60; its own guide), {item:19325} and {item:21563} (75g56s), {item:19323} (156g49s), {item:19321} (79g53s), {item:19324} (125g66s) and the 50g tomes and off-hands."] = "Exalted, \"Master of Alterac Valley\" Legacy Point'ini ve son iki nişan yükseltmesini verir; bunların 400 itibarı artık nişanlar dışında hiçbir şeye sayılmaz. {npc:13217}, {item:19030} (200 altın, 60. seviye; kendi rehberi var), {item:19325} ve {item:21563} (75 altın 56 gümüş), {item:19323} (156 altın 49 gümüş), {item:19321} (79 altın 53 gümüş), {item:19324} (125 altın 66 gümüş) ile 50 altınlık tome'ları ve off-hand eşyaları satar.",
	-- {npc:13217} Thanthaldis Snowgleam
	["{npc:13217}: Exalted rewards"] = "{npc:13217}: Exalted ödülleri",

	-- Step 13: Frostwolf Ambassador Rokhstrom
	-- {zone:1459} Alterac Valley · {zone:1454} Orgrimmar · {npc:13842} Frostwolf Ambassador Rokhstrom · {object:172982} Valley of Strength
	["{zone:1459} is a 40 against 40 battle for level 51 and up, and the fastest of the four battleground reputations: it has about 2,000 reputation of one-time quests, and a full win pays several hundred. The same one-time quests also pay 1,870 {zone:1454} reputation. {npc:13842} stands in the {object:172982}. Forever's Legacy Diplomat perk adds up to 10% to every number in this guide."] = "{zone:1459}, 51. seviye ve üstü için 40'a 40 bir savaştır ve dört savaş alanı itibarının en hızlısıdır: yaklaşık 2.000 itibarlık tek seferlik görevleri vardır ve tam bir galibiyet birkaç yüz itibar kazandırır. Aynı tek seferlik görevler ayrıca 1.870 {zone:1454} itibarı verir. {npc:13842}, {object:172982} içinde durur. Forever'ın Legacy Diplomat avantajı bu rehberdeki her sayıyı %10'a kadar artırır.",

	-- Step 14: Warmaster Laggrond
	-- {zone:1459} Alterac Valley · {zone:1416} Alterac Mountains
	["The Frostwolf camp stands outside the {zone:1459} gate in the {zone:1416}. Take every quest here: they all pay 100 or more, once."] = "Frostwolf kampı {zone:1416} bölgesinde, {zone:1459} kapısının dışındadır. Buradaki her görevi al: hepsi bir kereliğine 100 ya da daha fazla itibar verir.",
	-- {quest:7161} Proving Grounds · {item:17850} Frostwolf Banner · {area:3337} Wildpaw Cavern
	["{quest:7161}: the {item:17850} in {area:3337}, 100"] = "{quest:7161}: {area:3337} mağarasındaki {item:17850}, 100",
	-- {npc:13776} Corporal Teeka Bloodsnarl
	["{npc:13776}: assault a graveyard, 100"] = "{npc:13776}: bir mezarlığa saldır, 100",
	["capture a tower or bunker, 100"] = "bir kule ya da sığınağı ele geçir, 100",

	-- Step 15: Frostwolf Village
	-- {area:2961} Frostwolf Village
	["Queue at the gate, at any battlemaster or from the battleground screen; you enter at {area:2961} in the south. Before the gates open, take the quests in the village: they are done during the battle."] = "Kapıda, herhangi bir Battlemaster yanında ya da savaş alanı penceresinden sıraya gir; güneydeki {area:2961} köyünde başlarsın. Kapılar açılmadan önce köydeki görevleri al: savaş sırasında tamamlanırlar.",

	-- Step 16: Wildpaw Cavern
	-- {area:3337} Wildpaw Cavern · {area:2978} Frostwolf Keep · {item:17850} Frostwolf Banner
	["{area:3337} lies south of {area:2978}. The {item:17850} stands at the back of the cave, past the gnolls."] = "{area:3337} mağarası {area:2978} kalesinin güneyindedir. {item:17850} mağaranın en arkasında, gnoll'ları geçince durur.",

	-- Step 17: The battle
	-- {npc:11948} Vanndar Stormpike · {item:17422} Armor Scraps · {area:3301} Snowfall Graveyard · {area:2957} Irondeep Mine · {npc:13320} Commander Karl Philips · {area:3304} Icewing Bunker · {npc:13598} Stormpike Explosives Expert · {area:2959} Dun Baldar · {quest:7302} Fallen Sky Lords · {npc:11949} Captain Balinda Stonehearth
	["Most of this happens on the way to {npc:11948}. Loot {item:17422} from Alliance players and guards you kill. Assault the {area:3301} or any Alliance graveyard, burn an Alliance bunker (click its banner), and take {area:2957}. {npc:13320} stands at {area:3304}; the {npc:13598} in {area:2959}. {quest:7302} asks you to find where the three wing commanders landed. In Classic every tower, graveyard or mine paid 12 reputation, {npc:11949} 125 and Vanndar about 300."] = "Bunların çoğu {npc:11948} yolunda olur. Öldürdüğün Alliance oyuncularından ve muhafızlardan {item:17422} topla. {area:3301} mezarlığına ya da herhangi bir Alliance mezarlığına saldır, bir Alliance sığınağını yak (sancağına tıkla) ve {area:2957} madenini ele geçir. {npc:13320} {area:3304} sığınağında durur; {npc:13598} ise {area:2959} kasabasında. {quest:7302} görevi üç kanat komutanının nereye indiğini bulmanı ister. Classic'te her kule, mezarlık ya da maden 12 itibar, {npc:11949} 125, Vanndar ise yaklaşık 300 itibar veriyordu.",
	-- {area:3305} Stonehearth Bunker
	["{area:3305} banner"] = "{area:3305} sancağı",
	-- {npc:13179} Wing Commander Guse
	["{npc:13179}'s spot"] = "{npc:13179}'un yeri",
	-- {npc:13180} Wing Commander Jeztor
	["{npc:13180}'s spot"] = "{npc:13180}'un yeri",
	-- {npc:13181} Wing Commander Mulverick
	["{npc:13181}'s spot"] = "{npc:13181}'in yeri",

	-- Step 18: Back in Frostwolf Village
	-- {area:2961} Frostwolf Village
	["Back in {area:2961}"] = "Yeniden {area:2961} köyünde",

	-- Step 19: Back at the gate
	-- {npc:15350} Horde Warbringer · {quest:8369} Invaders of Alterac Valley · {zone:1459} Alterac Valley
	["Your first Alterac Valley Marks of Honor go to the {npc:15350} by the gate: 150 the first time ({quest:8369}), then 100 for every 3 more. Forever's PvP gear also costs Marks of Honor along with honor: decide what you want before you hand them in. You can carry at most 30 {zone:1459} marks: hand in or spend them before you reach that."] = "İlk Alterac Valley Mark of Honor'larını kapının yanındaki {npc:15350} adlı NPC'ye teslim et: ilk seferde 150 itibar ({quest:8369}), sonra her 3 mark için 100. Forever'ın PvP ekipmanı da onurun yanında Mark of Honor ister: teslim etmeden önce ne istediğine karar ver. En fazla 30 {zone:1459} mark'ı taşıyabilirsin: o sayıya ulaşmadan teslim et ya da harca.",

	-- Step 20: Frostwolf Clan to Friendly
	-- {faction:729} Frostwolf Clan
	["{faction:729} to Friendly"] = "{faction:729} itibarını Friendly seviyesine çıkar",
	-- {npc:13817} Voggah Deathgrip · {npc:11948} Vanndar Stormpike · {quest:8272} Hero of the Frostwolf
	["{npc:13817} by the gate wants {npc:11948} dead: win a game in which your team kills him. Then he lets you pick a weapon ({quest:8272})."] = "Kapının yanındaki {npc:13817}, {npc:11948}'ın ölümünü istiyor: takımının onu öldürdüğü bir maç kazan. Sonra bir silah seçmene izin verir ({quest:8272}).",
	-- {quest:8272} Hero of the Frostwolf
	["{quest:8272}, 10 and a weapon"] = "{quest:8272}, 10 ve bir silah",

	-- Step 21: Rise and Be Recognized
	-- {npc:13840} Warmaster Laggrond · {item:17354} Master Ryson's All Seeing Eye · {item:19031} Frostwolf Battle Tabard · {npc:13219} Jekyll Flandring
	["Friendly lets {npc:13840} upgrade your insignia: 100 reputation. Friendly to Honored is 6000 reputation. In Classic a full win paid 300 to 700 with its 3 marks; the Warbringer keeps taking 3 marks for 100. Inside, {item:17354} (75, from the Winterax caves) repeats every game; The Legend of Korrak (200, when he appears in the middle of the valley) goes back to {npc:13840} here. Friendly opens the {item:19031} (1g) and the Superior Healing and Mana Draughts (5s) at {npc:13219} beside him."] = "Friendly olunca {npc:13840} nişanını yükseltir: 100 itibar. Friendly ile Honored arası 6000 itibardır. Classic'te tam bir galibiyet 3 mark'ıyla birlikte 300 ila 700 itibar veriyordu; Warbringer 3 mark karşılığında 100 itibar vermeye devam eder. İçeride {item:17354} (75, Winterax mağaralarından) her maçta tekrarlanır; The Legend of Korrak (200, vadinin ortasında belirdiğinde) buradaki {npc:13840}'a teslim edilir. Friendly, onun yanındaki {npc:13219} adlı satıcıda {item:19031} (1 altın) ile Superior Healing ve Mana Draught'larını (5 gümüş) açar.",
	-- {item:19031} Frostwolf Battle Tabard
	["{item:19031}, 1g"] = "{item:19031}, 1 altın",
	-- {npc:15350} Horde Warbringer · {quest:8369} Invaders of Alterac Valley
	["{npc:15350}: {quest:8369} again, 100 for 3 marks"] = "{npc:15350}: yine {quest:8369}, 3 mark karşılığında 100",

	-- Step 22: Honored Amongst the Clan
	-- {npc:13219} Jekyll Flandring · {npc:13840} Warmaster Laggrond · {npc:12051} Frostwolf Legionnaire
	["Honored: insignia rank 3, 100 reputation. Honored to Revered is 12000 reputation. {npc:13219} beside {npc:13840} sells the {npc:12051}'s and Advisor's Cloaks and Pendants (about 7g each), the Frostwolf belts (5g9s to 7g66s) and the Major Healing and Mana Draughts (10s)."] = "Honored: nişan 3. kademe, 100 itibar. Honored ile Revered arası 12000 itibardır. {npc:13840}'un yanındaki {npc:13219}, {npc:12051}'s ve Advisor's Cloak ile Pendant'larını (her biri yaklaşık 7 altın), Frostwolf kemerlerini (5 altın 9 gümüş ile 7 altın 66 gümüş arası) ve Major Healing ve Mana Draught'larını (10 gümüş) satar.",
	-- {npc:15350} Horde Warbringer
	["{npc:15350}: 100 for 3 marks"] = "{npc:15350}: 3 mark karşılığında 100",

	-- Step 23: Earned Reverence
	-- {npc:13219} Jekyll Flandring · {item:19099} Glacial Blade · {item:19101} Whiteout Staff · {npc:14751} Frostwolf Battle Standard · {zone:1459} Alterac Valley · {zone:1461} Arathi Basin · {zone:1460} Warsong Gulch
	["Revered: insignia rank 4, 150 reputation. Revered to Exalted is 21000 reputation, half the climb. Revered opens the weapons at {npc:13219}: {item:19099}, {item:19101} and Frostbite (31g53s to 39g71s), and the {npc:14751} (5g). At 51 and up For Great Honor (3 marks each from {zone:1459}, {zone:1461} and {zone:1460}) pays 200 the first time and 150 after, plus reputation for the other two battlegrounds."] = "Revered: nişan 4. kademe, 150 itibar. Revered ile Exalted arası 21000 itibardır, tüm tırmanışın yarısı. Revered, {npc:13219} adlı satıcıda silahları açar: {item:19099}, {item:19101} ve Frostbite (31 altın 53 gümüş ile 39 altın 71 gümüş arası) ve {npc:14751} (5 altın). 51. seviye ve üstünde For Great Honor ({zone:1459}, {zone:1461} ve {zone:1460} savaş alanlarının her birinden 3 mark) ilk seferde 200, sonrasında 150 itibar verir; ayrıca diğer iki savaş alanı için de itibar kazandırır.",
	-- {npc:15350} Horde Warbringer
	["{npc:15350}: For Great Honor"] = "{npc:15350}: For Great Honor",
	-- {npc:13219} Jekyll Flandring
	["{npc:13219}: Revered rewards"] = "{npc:13219}: Revered ödülleri",

	-- Step 24: Legendary Heroes
	-- {npc:13219} Jekyll Flandring · {item:19029} Horn of the Frostwolf Howler · {item:19325} Don Julio's Band · {item:21563} Don Rodrigo's Band · {item:19323} The Unstoppable Force · {item:19321} The Immovable Object · {item:19324} The Lobotomizer
	["Exalted gives the Legacy Point \"Master of Alterac Valley\" and the last two insignia, 400 reputation that no longer counts for anything but the insignia. {npc:13219} sells the {item:19029} (200g, level 60; its own guide), {item:19325} and {item:21563} (75g56s), {item:19323} (156g49s), {item:19321} (79g53s), {item:19324} (125g66s) and the 50g tomes and off-hands."] = "Exalted, \"Master of Alterac Valley\" Legacy Point'ini ve son iki nişan yükseltmesini verir; bunların 400 itibarı artık nişanlar dışında hiçbir şeye sayılmaz. {npc:13219}, {item:19029} (200 altın, 60. seviye; kendi rehberi var), {item:19325} ve {item:21563} (75 altın 56 gümüş), {item:19323} (156 altın 49 gümüş), {item:19321} (79 altın 53 gümüş), {item:19324} (125 altın 66 gümüş) ile 50 altınlık tome'ları ve off-hand eşyaları satar.",
	-- {npc:13219} Jekyll Flandring
	["{npc:13219}: Exalted rewards"] = "{npc:13219}: Exalted ödülleri",
}
