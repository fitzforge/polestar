-- Turkish (trTR): the guide forever/class/priest/blood-of-morphaz (forever/class/priest/blood-of-morphaz.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1447} Azshara · {area:1417} Sunken Temple
	["17,060 XP and 1g55s at 50: {zone:1447}, then Morphaz in the {area:1417} (group of 5). The item choice may be gone."] = "50. seviyede 17.060 XP ve 1 altın 55 gümüş: {zone:1447}, sonra {area:1417} zindanında Morphaz (5 kişilik grup). Eşya seçimi kalkmış olabilir.",
	["17,060 experience and 1 gold 55 silver"] = "17.060 XP ve 1 altın 55 gümüş",

	-- Step 1: Cenarion Aid: High Priest Rohan
	-- {zone:1455} Ironforge · {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {object:32362} Mystic Ward · {quest:8254} Cenarion Aid · {item:7972} Ichor of Undeath
	["At 50 in {zone:1455}, {npc:11406} in the {object:32386} ({object:32362}) offers {quest:8254}. Before you leave a city, buy an {item:7972} at the Auction House (a few silver): the third quest asks for one and it drops rarely."] = "50. seviyede {zone:1455}'da, {object:32362} semtindeki {object:32386} salonunda bulunan {npc:11406} {quest:8254} görevini verir. Şehirden ayrılmadan önce Auction House'tan bir {item:7972} satın al (birkaç gümüş): üçüncü görev bir tane istiyor ve nadiren düşüyor.",

	-- Step 2: Cenarion Aid: Brother Joshua
	-- {npc:5489} Brother Joshua · {zone:1453} Stormwind · {quest:8254} Cenarion Aid · {npc:11406} High Priest Rohan · {zone:1455} Ironforge · {item:7972} Ichor of Undeath · {object:2096} Trade District
	["At 50, {npc:5489} at the altar of {zone:1453}'s Cathedral of Light offers {quest:8254} ({npc:11406} in {zone:1455} has it too). Before you leave, buy an {item:7972} at the Auction House in the {object:2096} (a few silver): the third quest asks for one and it drops rarely."] = "50. seviyede {zone:1453}'in Cathedral of Light'ındaki sunakta duran {npc:5489} {quest:8254} görevini verir ({zone:1455}'daki {npc:11406}'da da var). Ayrılmadan önce {object:2096} semtindeki Auction House'tan bir {item:7972} satın al (birkaç gümüş): üçüncü görev bir tane istiyor ve nadiren düşüyor.",

	-- Step 3: Cenarion Aid: Ur'kyo
	-- {npc:6018} Ur'kyo · {zone:1454} Orgrimmar · {object:172961} Valley of Spirits · {quest:8254} Cenarion Aid · {item:7972} Ichor of Undeath
	["At 50, {npc:6018} in {zone:1454}'s {object:172961} offers {quest:8254}. Before you leave, buy an {item:7972} at the Auction House (a few silver): the third quest asks for one and it drops rarely."] = "50. seviyede {zone:1454}'ın {object:172961} vadisindeki {npc:6018} {quest:8254} görevini verir. Ayrılmadan önce Auction House'tan bir {item:7972} satın al (birkaç gümüş): üçüncü görev bir tane istiyor ve nadiren düşüyor.",

	-- Step 4: Ogtinc
	-- {npc:8405} Ogtinc · {area:1221} Ruins of Eldarath · {area:3137} Talrendis Point · {area:1237} Valormok
	["{npc:8405}, a furbolg, lives on the clifftop north-east of the {area:1221}. Alliance: fly to {area:3137}; Horde: fly to {area:1237}. Ride east and leave the road at the fork before the ruins, then follow the northern cliff edge east to him: the naga ruins and the beach below are walled in by cliffs with no way up."] = "Bir furbolg olan {npc:8405}, {area:1221} harabelerinin kuzeydoğusundaki uçurumun tepesinde yaşar. Alliance: {area:3137}'e uç; Horde: {area:1237}'a uç. Doğuya git ve harabelerden önceki çatalda yoldan ayrıl, sonra kuzeydeki uçurum kenarını doğuya doğru izleyerek ona ulaş: naga harabeleri ve aşağıdaki sahil, yukarı çıkış yolu olmayan uçurumlarla çevrilidir.",

	-- Step 5: Of Coursers We Know
	-- {zone:1447} Azshara · {npc:8405} Ogtinc · {item:20027} Healthy Courser Gland · {item:7972} Ichor of Undeath
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["Mosshoof Coursers (level 52-53, not elite) graze all over {zone:1447}, thickest north-east of {npc:8405} and south of the mountains; about one in three drops a {item:20027}, so plan on a dozen kills for four. They enrage at 30% health: finish them fast. Killing them costs no Cenarion Circle reputation. Keep any {item:7972} you loot."] = "Mosshoof Coursers (52-53. seviye, elit değil) tüm {zone:1447} bölgesinde otlar; en yoğun oldukları yerler {npc:8405}'in kuzeydoğusu ve dağların güneyi. Yaklaşık üçte biri bir {item:20027} düşürür, yani dört tane için bir düzine öldürmeyi planla. Canları %30'a inince Enrage olurlar: onları çabuk bitir. Onları öldürmek Cenarion Circle itibarını düşürmez. Ganimetten çıkan her {item:7972} eşyasını sakla.",

	-- Step 7: The Ichor of Undeath
	-- {item:7972} Ichor of Undeath · {npc:7864} Lingering Highborne · {area:1221} Ruins of Eldarath · {npc:8405} Ogtinc · {zone:1447} Azshara · {zone:1440} Ashenvale · {npc:7523} Suffering Highborne · {zone:1452} Winterspring
	["Carrying an {item:7972} already? It counts at once. Otherwise any undead may drop one, rarely: the {npc:7864} (level 48) in the {area:1221} below {npc:8405}'s cliff drop it about one kill in ten, the highborne ghosts on {zone:1447}'s border with {zone:1440} (level 45-46) a little less, the Anguished and {npc:7523} in {zone:1452} (54-55) about one in eight. The Auction House is usually quicker."] = "Çantanda zaten bir {item:7972} var mı? Hemen sayılır. Yoksa herhangi bir Undead yaratık nadiren düşürebilir: {npc:8405}'in uçurumunun altındaki {area:1221} harabelerinde bulunan {npc:7864} (48. seviye) yaklaşık her on öldürmede bir, {zone:1447}'nın {zone:1440} sınırındaki highborne hayaletleri (45-46. seviye) biraz daha az, {zone:1452} bölgesindeki Anguished ve {npc:7523} (54-55) yaklaşık sekizde bir düşürür. Auction House genelde daha hızlıdır.",

	-- Step 9: Morphaz in the Sunken Temple
	-- {area:1417} Sunken Temple
	["Morphaz in the {area:1417}"] = "{area:1417} zindanında Morphaz",
	-- {area:1417} Sunken Temple · {area:75} Stonard · {area:1438} Nethergarde Keep · {zone:1419} Blasted Lands · {area:74} Pool of Tears · {npc:5710} Jammal'an the Prophet
	["Morphaz is a level 52 elite green dragon inside the {area:1417}, a five-player dungeon: bring a group of five (a level 60 group clears it with ease). Horde: fly to {area:75}; Alliance: fly to {area:1438} in the {zone:1419} and ride north. The temple stands in the middle of the {area:74}: climb the steps on its south side, swim down through the flooded hall and take the stairs to the portal. Inside, Morphaz only appears late: kill the six troll minibosses on the upper balconies, then {npc:5710} below them; that wakes the drakes Weaver and Dreamscythe in the Pit of Sacrifice, and killing both brings Morphaz and Hazzas. The pair patrols together and cannot be split: pull them into a hallway and have the tank face them away from the group (breath and a knockback). Loot him in a party, not a raid group: the blood always drops."] = "Morphaz, beş kişilik bir zindan olan {area:1417} içinde 52. seviye elit yeşil bir ejderhadır: beş kişilik bir grup getir (60. seviye bir grup orayı kolayca temizler). Horde: {area:75}'a uç; Alliance: {zone:1419} bölgesindeki {area:1438}'e uç ve kuzeye git. Tapınak {area:74} gölünün ortasında durur: güney tarafındaki basamaklara tırman, su basmış salonda aşağı yüz ve merdivenlerden portala in. İçeride Morphaz ancak geç çıkar: üst balkonlardaki altı troll miniboss'u, sonra onların altındaki {npc:5710}'i öldür; bu, Pit of Sacrifice'taki Weaver ve Dreamscythe ejderhalarını uyandırır, ikisini öldürmek de Morphaz ve Hazzas'ı getirir. İkili birlikte devriye gezer ve ayrılamaz: onları bir koridora çek ve tank onları gruptan uzağa çevirsin (nefes ve geri itme). Ganimetini raid grubunda değil, normal grupta topla: kan her zaman düşer.",
	-- {quest:8257} Blood of Morphaz · {area:1417} Sunken Temple
	["{quest:8257}: the {area:1417} entrance"] = "{quest:8257}: {area:1417} girişi",

	-- Step 10: Greta Mosshoof
	-- {npc:10922} Greta Mosshoof · {area:2479} Emerald Sanctuary · {zone:1448} Felwood · {area:1997} Bloodvenom Post · {area:415} Astranaar · {zone:1440} Ashenvale · {item:19990} Blessed Prayer Beads · {item:20006} Circle of Hope
	["{npc:10922} is at the {area:2479} in southern {zone:1448}. Horde: fly to {area:1997} and ride south-east; Alliance: fly to {area:415} in {zone:1440} and ride north into {zone:1448}. She takes the blood for experience and gold. Look at the reward window before you hand in: Classic let you pick {item:19990}, {item:20006} or Woestave, and Forever's notes say that choice may be gone."] = "{npc:10922}, {zone:1448} bölgesinin güneyindeki {area:2479} kampındadır. Horde: {area:1997}'a uç ve güneydoğuya git; Alliance: {zone:1440} bölgesindeki {area:415}'a uç ve kuzeye, {zone:1448} bölgesine git. Kanı alır, karşılığında XP ve altın verir. Teslim etmeden önce ödül penceresine bak: Classic {item:19990}, {item:20006} ya da Woestave arasında seçim yaptırıyordu ve Forever'ın notları bu seçimin kalkmış olabileceğini söylüyor.",
}
