-- Turkish (trTR): the guide forever/class/mage/mages-wand (forever/class/mage/mages-wand.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["A wand of your school for the 30s: frost, arcane or fire."] = "30'lu seviyeler için kendi büyü okulundan bir wand: Frost, Arcane ya da Fire.",

	-- Step 1: Journey to the Marsh (Stormwind)
	-- {npc:5497} Jennea Cannon · {zone:1453} Stormwind · {object:2101} Mage Quarter · {npc:6546} Tabetha · {zone:1455} Ironforge
	["{npc:5497} at the top of the Wizard's Sanctum, {zone:1453}'s {object:2101}, sends you to {npc:6546}; Bink in {zone:1455} gives the same quest."] = "{zone:1453}'in {object:2101} semtindeki Wizard's Sanctum'un en üstünde bulunan {npc:5497} seni {npc:6546}'ya gönderir; {zone:1455}'daki Bink de aynı görevi verir.",

	-- Step 2: Journey to the Marsh (Orgrimmar)
	-- {npc:5885} Deino · {zone:1454} Orgrimmar · {object:173161} Darkbriar Lodge · {npc:6546} Tabetha · {npc:4568} Anastasia Hartwell · {zone:1458} Undercity · {npc:3048} Ursyn Ghull · {zone:1456} Thunder Bluff
	["{npc:5885}, one of {zone:1454}'s mage trainers in {object:173161}, sends you to {npc:6546}; {npc:4568} in the {zone:1458} and {npc:3048} in {zone:1456} give the same quest."] = "{zone:1454}'ın {object:173161} binasındaki Mage eğitmenlerinden {npc:5885} seni {npc:6546}'ya gönderir; {zone:1458}'deki {npc:4568} ve {zone:1456}'taki {npc:3048} de aynı görevi verir.",

	-- Step 3: Tabetha
	-- {npc:6546} Tabetha · {area:508} Stonemaul Ruins · {zone:1413} Barrens
	["{npc:6546}, a hermit, lives in a cottage deep in the marsh west of Theramore, just north of the {area:508}. Level 38-41 elites roam the east side of her farm, and swimming in passes level 42 Muckshells: come in from the west along the road from the {zone:1413}. Her cottage is no refuge: mobs follow you inside. Take both her quests."] = "Münzevi bir kadın olan {npc:6546}, Theramore'un batısındaki bataklığın derinliklerinde, {area:508} harabelerinin hemen kuzeyindeki bir kulübede yaşar. Çiftliğinin doğu tarafında 38-41. seviye elitler dolaşır, yüzerek gelirsen de 42. seviye Muckshell'lerin yanından geçersin: batıdan, {zone:1413} bölgesinden gelen yolu izleyerek gel. Kulübesi sığınak değildir: yaratıklar seni içeri kadar takip eder. İki görevini de al.",

	-- Step 4: Magus Tirth
	-- {npc:6548} Magus Tirth · {area:439} Shimmering Flats · {zone:1441} Thousand Needles
	["{npc:6548} spends his days at the race track in the {area:439}, south-east {zone:1441}."] = "{npc:6548} günlerini {zone:1441} bölgesinin güneydoğusundaki {area:439} düzlüğünde, yarış pistinde geçirir.",

	-- Step 5: "Plucky" Johnson
	["\"Plucky\" Johnson"] = "\"Plucky\" Johnson",
	["Tirth's apprentice is \"Plucky\" Johnson, a small grey chicken pecking around the foot of the race track's lookout tower; at night type /target plucky. Target him and type /beckon (not /chicken or /wave): he turns human for a moment. Talk to him and ask for the phrase. Do not attack him. If he is gone, he is back within 5 minutes."] = "Tirth'ün çırağı \"Plucky\" Johnson'dır: yarış pistinin gözetleme kulesinin dibinde eşelenen küçük gri bir tavuk; gece /target plucky yaz. Onu hedef al ve /beckon yaz (/chicken ya da /wave değil): bir anlığına insana dönüşür. Onunla konuş ve parolayı iste. Ona saldırma. Ortada yoksa 5 dakika içinde geri gelir.",

	-- Step 6: Witherbark trolls and the Bolt Charged Bramble
	-- {item:7272} Bolt Charged Bramble
	["Witherbark trolls and the {item:7272}"] = "Witherbark trolleri ve {item:7272}",
	-- {area:321} Hammerfall · {item:7273} Witherbark Totem Stick · {area:336} Circle of Outer Binding · {item:7272} Bolt Charged Bramble
	["The Witherbark trolls (level 30-36) hold the villages in south-eastern Arathi and south of {area:321}; every kind of them drops a {item:7273} about two times in five: you need ten. Then go to the {area:336} (the outer one, not the Inner circle). Three elementals (level 33-39) stand around its middle stone: pull them one at a time and clear them first. Stand at the middle stone and use a totem stick; about ten seconds later the {item:7272} forms on the stone: click it. If you die before you pick it up, the bramble and the sticks are lost and you need ten more."] = "Witherbark trolleri (30-36. seviye) Arathi'nin güneydoğusundaki ve {area:321}'ın güneyindeki köyleri tutar; her türü yaklaşık beşte iki ihtimalle bir {item:7273} düşürür: on tane gerekiyor. Sonra {area:336} çemberine git (dıştaki, Inner circle değil). Ortadaki taşın çevresinde üç elemental (33-39. seviye) durur: onları tek tek çek ve önce temizle. Ortadaki taşın yanında dur ve bir totem çubuğu kullan; yaklaşık on saniye sonra taşın üzerinde {item:7272} oluşur: ona tıkla. Onu almadan ölürsen diken de çubuklar da kaybolur ve on tane daha gerekir.",
	-- {area:336} Circle of Outer Binding
	["at the middle stone of the {area:336}"] = "{area:336} çemberinin orta taşında",

	-- Step 7: Jade
	-- {npc:6546} Tabetha · {item:1529} Jade · {area:271} Southshore
	-- plural, as words: Torn Fin Coastrunners = {npc:2375} Torn Fin Coastrunner
	["{npc:6546} also wants one {item:1529}, a green gem. Miners sometimes find one in ore veins; the Auction House sells it; the Torn Fin Coastrunners on the coast south-west of {area:271} drop one about every fifth kill. Do not sell it to a vendor by mistake."] = "{npc:6546} ayrıca yeşil bir taş olan bir {item:1529} istiyor. Madenciler bazen maden damarlarında bulur; Auction House'ta satılır; {area:271}'un güneybatısındaki kıyıda Torn Fin Coastrunners yaklaşık her beş öldürmede bir tane düşürür. Yanlışlıkla bir satıcıya satma.",

	-- Step 8: Rituals of Power
	-- {area:796} Scarlet Monastery · {zone:1420} Tirisfal Glades · {npc:6487} Arcanist Doan · {item:5535} Compendium of the Fallen
	["Tirth sold the book to the Scarlet Crusade. The {area:796} stands in north-eastern {zone:1420}; take the Library wing with a group of five. The book is in the last long hallway, the one that ends in {npc:6487}'s round room: on the left-hand shelf as you face his room, next to the {item:5535}. Take the thick, highlighted blue book sticking out of the shelf; a magnifying-glass cursor means a book you can only read."] = "Tirth kitabı Scarlet Crusade'e sattı. {area:796}, {zone:1420} bölgesinin kuzeydoğusunda durur; Library kanadına beş kişilik bir grupla gir. Kitap son uzun koridorda, {npc:6487}'ın yuvarlak odasıyla biten koridordadır: odasına dönük dururken soldaki rafta, {item:5535} kitabının yanında. Raftan dışarı çıkıntı yapan, kalın, vurgulu mavi kitabı al; büyüteç imleci yalnızca okuyabileceğin bir kitap demektir.",
	-- {quest:1951} Rituals of Power
	["{quest:1951}: Scarlet Monastery Library"] = "{quest:1951}: Scarlet Monastery Library",

	-- Step 9: Tabetha's ritual
	-- {npc:6546} Tabetha
	["{npc:6546}'s ritual"] = "{npc:6546}'nın ritüeli",
	-- {npc:6546} Tabetha
	["Back to {npc:6546}. With both quests handed in she starts the ritual: wait a few seconds, then talk to her again and pick your wand: Icefury (frost), Nether Force (arcane) or Ragefire (fire)."] = "{npc:6546}'ya dön. İki görev de teslim edilince ritüele başlar: birkaç saniye bekle, sonra onunla tekrar konuş ve wand'ını seç: Icefury (frost), Nether Force (arcane) ya da Ragefire (fire).",
}
