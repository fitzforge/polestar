-- Turkish (trTR): the guide forever/miscellaneous/library-books (forever/miscellaneous/library-books.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- plural, as words: Library Books = {object:386759} Library Book
	["Library Books"] = "Kütüphane kitapları",
	["Lost books and scrolls all over the world: each pays experience at the library, and 10, 20 and 25 of them earn a necklace, a ring and an off-hand."] = "Dünyanın dört bir yanına dağılmış kayıp kitaplar ve parşömenler: her biri kütüphanede XP kazandırır; 10, 20 ve 25 tanesi de sana bir kolye, bir yüzük ve bir off-hand eşya kazandırır.",

	-- Step 1: Elwynn Forest
	-- {area:91} Tower of Azora · {area:87} Goldshire
	["Halfway up the {area:91}, east of {area:87}. Nothing hostile inside."] = "{area:87}'ın doğusundaki {area:91} kulesinin yarı yüksekliğinde. İçeride düşman yok.",

	-- Step 2: Westfall
	-- {area:20} Moonbrook · {area:108} Sentinel Hill
	["Two books: one in a house at {area:20}, one at {area:108} (Alliance only)."] = "İki kitap: biri {area:20} köyündeki bir evde, biri {area:108} tepesinde (yalnızca Alliance).",
	["Rumi of Gnomeregan"] = "Rumi of Gnomeregan",

	-- Step 3: Duskwood
	-- {area:2098} Dawning Wood Catacombs · {zone:1431} Duskwood
	["The spellbook lies in the {area:2098}, the crypt in north-western {zone:1431}. Undead fill it; a corpse run works if you are low."] = "Büyü kitabı, {zone:1431} bölgesinin kuzeybatısındaki mezar odası {area:2098} içindedir. İçi undead dolu; seviyen düşükse ölüp cesedine koşmak (corpse run) da işe yarar.",

	-- Step 5: Loch Modan
	-- {area:144} Thelsamar · {area:108} Sentinel Hill
	["Scrolls in the Mo'grosh ogre cave in the north-east. The ogres in the cave are level 18-19 elites: grouping up is advised. (Rumi of Gnomeregan also lies in {area:144}, if you missed it at {area:108}.)"] = "Parşömenler kuzeydoğudaki Mo'grosh ogre mağarasında. Mağaradaki ogre'lar 18-19. seviye elittir: grup kurman önerilir. ({area:108} tepesinde kaçırdıysan Rumi of Gnomeregan {area:144} kasabasında da bulunur.)",

	-- Step 6: Wetlands
	-- {area:118} Whelgar's Excavation Site · {zone:1437} Wetlands
	["At {area:118}, the dig in the middle of the {zone:1437}."] = "{zone:1437} bölgesinin ortasındaki kazı alanı {area:118}'ta.",

	-- Step 7: Silverpine Forest
	-- {area:233} Ambermill
	["At {area:233}, the mage village in south-eastern Silverpine."] = "Silverpine'ın güneydoğusundaki büyücü köyü {area:233}'de.",

	-- Step 8: Tirisfal Glades
	-- {area:159} Brill
	["On a shelf in {area:159}'s apothecary."] = "{area:159} kasabasındaki eczacı dükkânında, bir rafta.",

	-- Step 9: Darkshore
	-- {area:443} Ruins of Mathystra · {zone:1439} Darkshore
	["Down the stairs at the {area:443} in northern {zone:1439}."] = "{zone:1439} bölgesinin kuzeyindeki {area:443} harabelerinde, merdivenlerden aşağıda.",

	-- Step 10: Stonetalon Mountains
	-- {area:2537} Grimtotem Post
	["On a barrel in a tent at {area:2537}, in the far south-east of the zone."] = "Bölgenin en güneydoğusundaki {area:2537} karakolunda, bir çadırdaki fıçının üstünde.",

	-- Step 11: The Barrens
	-- {area:382} Sludge Fen · {object:407566} Goblin Tome · {area:392} Ratchet
	["Two books: the manual in the control room at the top of the oil rig at the {area:382}, and the {object:407566} beside Gazlowe in {area:392}."] = "İki kitap: {area:382} bataklığındaki petrol kulesinin tepesindeki kontrol odasında duran el kitabı ve {area:392}'te Gazlowe'un yanındaki {object:407566}.",

	-- Step 12: The Wailing Caverns' cave
	-- {area:718} Wailing Caverns
	["The {area:718}' cave"] = "{area:718} çevresindeki mağara",
	-- {area:387} Lushwater Oasis · {area:718} Wailing Caverns
	["The scrolls lie underground, in the cave below {area:387} by the {area:718} entrance, not inside the dungeon. Go in at the cave mouth in the oasis and follow the cave down; the arrow points at the scrolls from the surface."] = "Parşömenler yeraltında, zindanın içinde değil, {area:718} girişinin yanında, {area:387} vahasının altındaki mağaradadır. Vahadaki mağara ağzından gir ve mağarayı aşağı takip et; ok parşömenleri yüzeyden gösterir.",
	-- {area:387} Lushwater Oasis
	["Cave mouth at {area:387}"] = "{area:387} vahasındaki mağara ağzı",

	-- Step 13: Orgrimmar
	-- {object:405149} Mural of Ta'zo · {object:172961} Valley of Spirits
	-- was: ["The Mural of Ta'zo is the stone tablet leaning against the wall in the {object:172961}, on the way to the mage trainers. Use it to take the book."] = "Das Wandgemälde von Ta'zo ist die Steintafel, die im {object:172961} an der Wand lehnt, auf dem Weg zu den Magierlehrern. Benutze es, um das Buch zu nehmen."
	["The {object:405149}, the stone tablet leaning against the wall in the {object:172961} on the way to the mage trainers, holds the book."] = "{object:405149}, {object:172961} vadisinde, Mage eğitmenlerine giden yolda duvara yaslanmış taş tablettir; kitap ondan alınır.",

	-- Step 14: The library: first books
	["The library: first books"] = "Kütüphane: ilk kitaplar",
	-- {npc:211033} Garion Wendell · {object:2101} Mage Quarter
	["Hand in the books so far. {npc:211033} keeps the library at the top of the Wizard's Sanctum in the {object:2101}. He offers each book's quest while the book is in your bags: take it and hand it in, one at a time, so your quest log stays free. Skip the books you did not find."] = "Şimdiye kadarki kitapları teslim et. {npc:211033}, {object:2101} semtindeki Wizard's Sanctum'un en üst katındaki kütüphaneye bakar. Kitap çantandayken her kitabın görevini verir: görev günlüğün boş kalsın diye birer birer al ve teslim et. Bulamadığın kitapları atla.",

	-- Step 15: The library: first books (Horde)
	["The library: first books (Horde)"] = "Kütüphane: ilk kitaplar (Horde)",
	-- {npc:211022} Owen Thadd · {object:36082} Magic Quarter
	["Hand in the books so far. {npc:211022} keeps the library in the {object:36082}. He offers each book's quest while the book is in your bags: take it and hand it in, one at a time, so your quest log stays free. Skip the books you did not find."] = "Şimdiye kadarki kitapları teslim et. {npc:211022}, {object:36082} semtindeki kütüphaneye bakar. Kitap çantandayken her kitabın görevini verir: görev günlüğün boş kalsın diye birer birer al ve teslim et. Bulamadığın kitapları atla.",

	-- Step 16: Friend of the Library
	-- {quest:78150} Friend of the Library · {item:277203} Scholarly Pendant · {item:277204} Erudite's Amulet
	["With 10 different books handed in, the librarian offers {quest:78150}: a choice of two necklaces ({item:277203} or {item:277204}). Take it when it appears."] = "10 farklı kitap teslim ettiğinde kütüphaneci {quest:78150} görevini verir: iki kolyeden birini seçersin ({item:277203} ya da {item:277204}). Görev çıkınca al.",

	-- Step 17: Alterac Mountains
	-- {area:1357} Gallows' Corner
	["Inside the first tower of the ogre fort at {area:1357}, in the middle of the zone."] = "Bölgenin ortasında, {area:1357}'daki ogre kalesinin ilk kulesinin içinde.",

	-- Step 18: Arathi Highlands
	["Beside a tent entrance in the troll village in south-eastern Arathi."] = "Arathi'nin güneydoğusundaki troll köyünde, bir çadır girişinin yanında.",

	-- Step 19: Stranglethorn Vale
	-- {area:310} Crystalvein Mine
	["On a bench beside the {area:310} entrance, in the middle of the zone."] = "Bölgenin ortasında, {area:310} madeninin girişinin yanındaki bir bankta.",

	-- Step 20: Badlands
	["Inside a crypt near the middle of the zone, reached from the path to its south."] = "Bölgenin ortasına yakın bir mezar odasının içinde; oraya güneyindeki patikadan ulaşılır.",

	-- Step 21: Swamp of Sorrows
	-- {area:1477} Temple of Atal'Hakkar
	["On the top walkway of the {area:1477}, outside the dungeon."] = "{area:1477} tapınağının en üst yürüyüş yolunda, zindanın dışında.",

	-- Step 23: Thousand Needles
	-- {area:2097} Darkcloud Pinnacle
	["Inside a hut on the {area:2097} mesa."] = "{area:2097} platosundaki bir kulübenin içinde.",

	-- Step 24: Dustwallow Marsh
	["On the ground at the eastern side of the murloc camp in north-eastern Dustwallow."] = "Dustwallow'un kuzeydoğusundaki murloc kampının doğu tarafında, yerde.",

	-- Step 25: The library: second books
	["The library: second books"] = "Kütüphane: ikinci kitaplar",
	-- {npc:211033} Garion Wendell · {object:2101} Mage Quarter
	["Hand in this part's books. {npc:211033} keeps the library at the top of the Wizard's Sanctum in the {object:2101}. He offers each book's quest while the book is in your bags: take it and hand it in, one at a time, so your quest log stays free. Skip the books you did not find."] = "Bu bölümün kitaplarını teslim et. {npc:211033}, {object:2101} semtindeki Wizard's Sanctum'un en üst katındaki kütüphaneye bakar. Kitap çantandayken her kitabın görevini verir: görev günlüğün boş kalsın diye birer birer al ve teslim et. Bulamadığın kitapları atla.",

	-- Step 26: The library: second books (Horde)
	["The library: second books (Horde)"] = "Kütüphane: ikinci kitaplar (Horde)",
	-- {npc:211022} Owen Thadd · {object:36082} Magic Quarter
	["Hand in this part's books. {npc:211022} keeps the library in the {object:36082}. He offers each book's quest while the book is in your bags: take it and hand it in, one at a time, so your quest log stays free. Skip the books you did not find."] = "Bu bölümün kitaplarını teslim et. {npc:211022}, {object:36082} semtindeki kütüphaneye bakar. Kitap çantandayken her kitabın görevini verir: görev günlüğün boş kalsın diye birer birer al ve teslim et. Bulamadığın kitapları atla.",

	-- Step 27: Greater Friend of the Library
	-- {npc:211033} Garion Wendell · {quest:79536} Greater Friend of the Library · {item:281634} Field Researcher's Loop · {item:281635} Philanthropist's Ring
	["From level 20, with 20 different books handed in, {npc:211033} offers {quest:79536}: {item:281634} or {item:281635}."] = "20. seviyeden itibaren, 20 farklı kitap teslim ettiğinde {npc:211033} sana {quest:79536} görevini verir: {item:281634} ya da {item:281635}.",

	-- Step 28: The Hinterlands
	-- {area:353} Shadra'Alor · {zone:1425} The Hinterlands
	["In the troll ruins of {area:353}, in the south of the {zone:1425}."] = "{zone:1425} bölgesinin güneyinde, {area:353} troll harabelerinde.",

	-- Step 29: Searing Gorge
	["On a table inside a tent near the middle of the zone."] = "Bölgenin ortasına yakın bir çadırın içindeki masada.",

	-- Step 30: Blackrock Mountain
	-- {area:254} Blackrock Mountain · {npc:8888} Franclorn Forgewright · {npc:14387} Lothos Riftwaker
	["Inside {area:254}, not in a dungeon: the book lies on the altar in {npc:8888}'s tomb, near {npc:14387}. The waypoint marks the mountain."] = "Bir zindanda değil, {area:254} dağının içinde: kitap, {npc:14387} yakınındaki {npc:8888}'ın mezarında, sunağın üstündedir. Hedef noktası dağı gösterir.",

	-- Step 32: Azshara
	-- {area:1236} Haldarr Encampment · {zone:1447} Azshara
	["On a crate in the {area:1236}, in the far west of {zone:1447}."] = "{zone:1447} bölgesinin en batısındaki {area:1236} kampında, bir sandığın üstünde.",

	-- Step 33: Tanaris
	["On a bookshelf in the middle building of the pirate camp on the eastern coast."] = "Doğu kıyısındaki korsan kampının ortadaki binasında, bir kitap rafında.",

	-- Step 34: The library: third books
	["The library: third books"] = "Kütüphane: üçüncü kitaplar",

	-- Step 35: The library: third books (Horde)
	["The library: third books (Horde)"] = "Kütüphane: üçüncü kitaplar (Horde)",

	-- Step 36: The second Greater Friend of the Library
	-- {quest:79536} Greater Friend of the Library
	["The second {quest:79536}"] = "İkinci {quest:79536} görevi",
	-- {npc:211033} Garion Wendell · {quest:79536} Greater Friend of the Library · {item:277254} Truthseeker's Bow · {item:277258} Crest of Elucidation · {item:277260} Researcher's Night Light
	["From level 35, with 25 different books handed in, {npc:211033} offers the second {quest:79536}: {item:277254}, {item:277258} or {item:277260} (level 40 to equip)."] = "35. seviyeden itibaren, 25 farklı kitap teslim ettiğinde {npc:211033} sana ikinci {quest:79536} görevini verir: {item:277254}, {item:277258} ya da {item:277260} (kuşanmak için 40. seviye gerekir).",

	-- Step 37: Level 60 books: Western Plaguelands
	-- {zone:1422} Western Plaguelands
	["Level 60 books: {zone:1422}"] = "60. seviye kitaplar: {zone:1422}",
	-- {item:228141} Necromancy 101 · {area:2298} Caer Darrow · {area:2057} Scholomance · {item:228132} Undead Potatoes · {area:199} Felstone Field
	["Eight more books lie in level 55-60 zones; the mage trainers beside the librarians take them, not the librarians. {item:228141} lies on a table in the ruined keep on {area:2298}, above {area:2057} (outside the dungeon); {item:228132} at {area:199}."] = "Sekiz kitap daha 55-60. seviye bölgelerde bulunur; bunları kütüphaneciler değil, onların yanındaki Mage eğitmenleri alır. {item:228141}, {area:2298} üzerindeki yıkık kalede, {area:2057}'ın üstünde (zindanın dışında) bir masada durur; {item:228132} ise {area:199} tarlasında.",

	-- Step 38: Level 60 books: Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Level 60 books: {zone:1423}"] = "60. seviye kitaplar: {zone:1423}",
	-- {item:228135} A Study of the Light · {area:2268} Light's Hope Chapel · {item:228138} The Knight and the Lady · {area:2264} Corin's Crossing · {area:2279} Stratholme · {item:228140} Scourge: Undead Menace or Misunderstood? · {area:2277} Plaguewood
	["{item:228135} is inside {area:2268}. {item:228138} lies at {area:2264}; other copies lie elsewhere in the zone (one by the {area:2279} gates), and you can take only one. {item:228140} is on a table in {area:2277}: wait for the patrolling elite to clear the creatures beside it and walk on."] = "{item:228135}, {area:2268} şapelinin içindedir. {item:228138}, {area:2264} kavşağındadır; bölgenin başka yerlerinde de kopyaları vardır (biri {area:2279} kapılarının yanında) ve yalnızca birini alabilirsin. {item:228140}, {area:2277} ormanında bir masanın üstündedir: devriye gezen elitin masanın yanındaki yaratıklardan uzaklaşmasını bekle, sonra yürüyüp geç.",

	-- Step 39: Level 60 books: Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["Level 60 books: {area:1769}"] = "60. seviye kitaplar: {area:1769}",
	-- {item:228134} Northern Kalimdor - A Comprehensive Guide · {area:1769} Timbermaw Hold · {zone:1448} Felwood · {zone:1452} Winterspring
	["{item:228134} lies inside the {area:1769} tunnel between {zone:1448} and {zone:1452}."] = "{item:228134}, {zone:1448} ile {zone:1452} arasındaki {area:1769} tünelinin içindedir.",

	-- Step 40: Level 60 books: Everlook
	-- {area:2255} Everlook
	["Level 60 books: {area:2255}"] = "60. seviye kitaplar: {area:2255}",
	-- {item:228136} Ka-Boom! · {area:2255} Everlook
	["{item:228136} sits on a shelf behind the alchemy supplier in {area:2255}."] = "{item:228136}, {area:2255} kasabasındaki simya malzemeleri satıcısının arkasındaki bir rafta durur.",

	-- Step 41: Level 60 books: Blackrock Mountain
	-- {area:254} Blackrock Mountain
	["Level 60 books: {area:254}"] = "60. seviye kitaplar: {area:254}",
	-- {item:228133} Magma or Lava? · {area:254} Blackrock Mountain · {area:1584} Blackrock Depths · {area:2717} Molten Core
	["{item:228133} lies inside {area:254}, in the mine passage towards {area:1584} beyond the {area:2717} quest giver. The waypoint marks the mountain."] = "{item:228133}, {area:254} dağının içinde, {area:2717} görev vericisinin ötesinde, {area:1584}'e doğru giden maden geçidindedir. Hedef noktası dağı gösterir.",

	-- Step 42: The level 60 books: Jennea Cannon
	-- {npc:5497} Jennea Cannon
	["The level 60 books: {npc:5497}"] = "60. seviye kitaplar: {npc:5497}",
	-- {npc:5497} Jennea Cannon · {npc:211033} Garion Wendell · {item:228132} Undead Potatoes · {item:228138} The Knight and the Lady · {item:228140} Scourge: Undead Menace or Misunderstood?
	["{npc:5497}, the mage trainer beside {npc:211033} in the Wizard's Sanctum, takes the level 60 books: she offers each book's quest while the book is in your bags. Hand in {item:228132}, {item:228138} and {item:228140} the same way (their quests are not in Polestar's data yet)."] = "Wizard's Sanctum'da {npc:211033}'in yanındaki Mage eğitmeni {npc:5497}, 60. seviye kitapları alır: kitap çantandayken her kitabın görevini verir. {item:228132}, {item:228138} ve {item:228140} kitaplarını da aynı şekilde teslim et (görevleri henüz Polestar'ın verilerinde yok).",

	-- Step 43: The level 60 books: Oran Snakewrithe
	-- {npc:7825} Oran Snakewrithe
	["The level 60 books: {npc:7825}"] = "60. seviye kitaplar: {npc:7825}",
	-- {npc:7825} Oran Snakewrithe · {npc:211022} Owen Thadd · {object:36082} Magic Quarter
	["{npc:7825}, beside {npc:211022} in the {object:36082}, takes the level 60 books: each book's quest is offered while the book is in your bags. Take and hand them in one at a time (Polestar cannot track these quests for the Horde yet)."] = "{object:36082} semtinde {npc:211022}'in yanındaki {npc:7825}, 60. seviye kitapları alır: kitap çantandayken her kitabın görevi sunulur. Görevleri birer birer al ve teslim et (Polestar bu görevleri Horde için henüz takip edemiyor).",
}
