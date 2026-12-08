-- Turkish (trTR): the guide forever/reputation/kirin-tor (forever/reputation/kirin-tor.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Kirin Tor Reputation"] = "Kirin Tor itibarı",
	-- {area:279} Dalaran
	["New in Forever: {area:279}'s mages sell Azure armour recipes at Friendly and their tabard at Exalted."] = "Forever'da yeni: {area:279}'ın büyücüleri Friendly'de Azure zırh tariflerini, Exalted'da da tabard'larını satar.",
	-- {skill:164} Blacksmithing · {skill:165} Leatherworking · {skill:197} Tailoring
	["Eight Azure helm and shoulder recipes at Friendly ({skill:164}, {skill:165}, {skill:197})"] = "Friendly'de sekiz Azure miğfer ve omuzluk tarifi ({skill:164}, {skill:165}, {skill:197})",

	-- Step 1: Skyborne: the recipes now
	["Skyborne: the recipes now"] = "Skyborne: tarifleri hemen al",
	-- {faction:2740} Kirin Tor · {npc:32287} Archmage Alvareaux · {area:279} Dalaran
	["Alliance Skyborne start Friendly with the {faction:2740}, and their arrival quests The Magical City of Dalaran and Exploring the Alliance pay 100 more each, so {npc:32287} sells you the Azure recipes at once (10g each, they need skill 175). He stands upstairs in the building with the {faction:2740} banners in {area:279}, past the Sky Enclave. Buy the ones for your profession."] = "Alliance Skyborne'lar {faction:2740} ile Friendly başlar, varış görevleri The Magical City of Dalaran ve Exploring the Alliance da her biri 100 daha verir; bu yüzden {npc:32287} Azure tariflerini sana hemen satar (her biri 10 altın, 175 beceri seviyesi ister). {area:279}'da, Sky Enclave'i geçince {faction:2740} sancaklarının asılı olduğu binanın üst katında durur. Mesleğine uygun olanları satın al.",

	-- Step 2: An Alarming Request
	-- {npc:247264} Emissary Jacques · {faction:2740} Kirin Tor · {area:271} Southshore · {npc:246748} Archmage Modera · {area:1338} Lordamere Lake · {area:279} Dalaran
	["{npc:247264} of the {faction:2740} waits in {area:271}. He sends you to {npc:246748}'s image by the shore of {area:1338}, outside {area:279}'s walls. The {faction:2740} quests start at level 24 to 30 and pay full reputation at any level in Forever."] = "{faction:2740}'dan {npc:247264}, {area:271}'da bekler. Seni {area:279}'ın surlarının dışında, {area:1338}'in kıyısındaki {npc:246748}'nın görüntüsüne gönderir. {faction:2740} görevleri 24-30. seviyelerde başlar ve Forever'da her seviyede tam itibar verir.",

	-- Step 3: Archmage Modera's image
	-- {npc:246748} Archmage Modera
	["{npc:246748}'s image"] = "{npc:246748}'nın görüntüsü",
	-- {item:277507} Dalaran Sewer Key
	["you get the {item:277507} with it"] = "yanında {item:277507} de alırsın",

	-- Step 4: The City of Dalaran
	["The City of Dalaran"] = "The City of Dalaran",
	-- {quest:92457} Starving Arcane · {npc:246020} Shade of the Archmage · {npc:246748} Archmage Modera · {item:251961} Arcane Mote · {faction:2740} Kirin Tor
	["The City of Dalaran is a dungeon for levels 28 to 33: go in through the sewers with the key Modera gave you. The arcane elementals throughout the city count for {quest:92457}. The {npc:246020}, the last boss, waits in the Purple Parlor above the Violet Citadel (a portal by {npc:246748} in the Citadel takes you up) and drops the {item:251961}. Beta players saw every kill in the dungeon pay {faction:2740} reputation, the bosses the most. Group of five advised below level 35."] = "The City of Dalaran, 28-33. seviyeler için bir zindandır: Modera'nın verdiği anahtarla kanalizasyondan gir. Şehrin her yerindeki arcane elementaller {quest:92457} görevi için sayılır. Son boss {npc:246020}, Violet Citadel'in üstündeki Purple Parlor'da bekler (Citadel'deki {npc:246748}'nın yanındaki portal seni yukarı çıkarır) ve {item:251961} düşürür. Beta oyuncuları zindandaki her öldürmenin {faction:2740} itibarı verdiğini gördü, en çok da boss'ların. 35. seviyenin altında beş kişilik grup önerilir.",
	-- {item:251961} Arcane Mote · {npc:246020} Shade of the Archmage
	["{item:251961}, from the {npc:246020}"] = "{item:251961}, {npc:246020}'den",

	-- Step 5: Back to Modera's image
	["Back to Modera's image"] = "Modera'nın görüntüsüne dön",

	-- Step 6: Archmage Celindra
	-- {npc:252085} Archmage Celindra · {area:279} Dalaran
	["{npc:252085} waits in the Violet Citadel in {area:279}."] = "{npc:252085}, {area:279}'daki Violet Citadel'de bekler.",

	-- Step 7: Past Due
	-- {npc:264265} Magus Olvek · {area:279} Dalaran · {npc:6487} Arcanist Doan · {area:796} Scarlet Monastery · {zone:1420} Tirisfal Glades
	["{npc:264265} in {area:279} wants a book back from {npc:6487}, the last boss of the {area:796}'s Library (levels 33 to 41), in {zone:1420}."] = "{area:279}'daki {npc:264265}, {zone:1420}'deki {area:796}'nin Library kanadının (33-41. seviyeler) son boss'u {npc:6487}'dan bir kitabı geri ister.",

	-- Step 8: Arcanist Doan
	-- {area:796} Scarlet Monastery · {zone:1420} Tirisfal Glades
	["The {area:796} stands in the north-east of {zone:1420}; Doan waits at the end of the Library wing. Group of five advised below level 40."] = "{area:796}, {zone:1420}'in kuzeydoğusundadır; Doan, Library kanadının sonunda bekler. 40. seviyenin altında beş kişilik grup önerilir.",
	-- {item:273169} The Lost Magic of the Runemasters · {npc:6487} Arcanist Doan
	["{item:273169}, from {npc:6487}"] = "{item:273169}, {npc:6487}'dan",

	-- Step 9: Back to Magus Olvek
	-- {npc:264265} Magus Olvek
	["Back to {npc:264265}"] = "{npc:264265}'e dön",

	-- Step 10: City of Dalaran runs to Friendly
	["City of Dalaran runs to Friendly"] = "Friendly'ye kadar City of Dalaran turları",
	["The quests leave a non-Skyborne at about 320 of the 3,000 Friendly needs. The rest comes from kills in the City of Dalaran dungeon: run it until Friendly. How much each kill pays is not in the game's data; the bosses pay the most. At 60 you clear it alone."] = "Görevler Skyborne olmayan bir karakteri Friendly için gereken 3.000'in yaklaşık 320'sinde bırakır. Gerisi City of Dalaran zindanındaki öldürmelerden gelir: Friendly olana kadar tekrar tekrar gir. Her öldürmenin ne kadar verdiği oyunun verilerinde yok; en çok boss'lar verir. 60. seviyede tek başına temizlersin.",

	-- Step 11: Archmage Alvareaux: the Azure recipes
	-- {npc:32287} Archmage Alvareaux
	["{npc:32287}: the Azure recipes"] = "{npc:32287}: Azure tarifleri",
	-- {npc:32287} Archmage Alvareaux · {faction:2740} Kirin Tor · {area:279} Dalaran
	["{npc:32287} sells the Azure helm and shoulder recipes at Friendly, 10g each (skill 175). He stands upstairs in the building with the {faction:2740} banners in {area:279}. Buy the ones for your profession."] = "{npc:32287}, Azure miğfer ve omuzluk tariflerini Friendly'de tanesi 10 altına satar (175 beceri seviyesi). {area:279}'da {faction:2740} sancaklarının asılı olduğu binanın üst katında durur. Mesleğine uygun olanları satın al.",

	-- Step 12: City of Dalaran runs to Exalted
	["City of Dalaran runs to Exalted"] = "Exalted'a kadar City of Dalaran turları",
	["Nothing is sold at Honored or Revered in the game's data. Friendly to Exalted is 39,000 reputation, all from City of Dalaran kills. In Classic most dungeon kills stop paying at Honored or Revered; whether these do is not known yet."] = "Oyunun verilerinde Honored ya da Revered'de satılan bir şey yok. Friendly'den Exalted'a 39.000 itibar var, hepsi City of Dalaran öldürmelerinden. Classic'te zindan öldürmelerinin çoğu Honored ya da Revered'de itibar vermeyi bırakır; bunların da bırakıp bırakmadığı henüz bilinmiyor.",

	-- Step 13: The Kirin Tor Tabard
	-- {item:285327} Kirin Tor Tabard
	["The {item:285327}"] = "{item:285327}",
	-- {npc:32287} Archmage Alvareaux · {npc:28776} Elizabeth Ross · {area:279} Dalaran · {item:285327} Kirin Tor Tabard
	["{npc:32287} and {npc:28776}, the tabard vendor in {area:279}, sell the {item:285327} at Exalted for 25g."] = "{npc:32287} ve {area:279}'daki tabard satıcısı {npc:28776}, {item:285327}'ı Exalted'da 25 altına satar.",
}
