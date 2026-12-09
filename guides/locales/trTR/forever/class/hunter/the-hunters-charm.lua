-- Turkish (trTR): the guide forever/class/hunter/the-hunters-charm (forever/class/hunter/the-hunters-charm.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1447} Azshara · {area:1417} Sunken Temple
	["Experience at 50 through {zone:1447} and the {area:1417}; Classic's item choice may be gone on Forever."] = "50. seviyede {zone:1447} ve {area:1417} üzerinden XP; Classic'teki eşya seçimi Forever'da kalkmış olabilir.",
	["Experience"] = "XP",

	-- Step 1: The Hunter's Charm (Alliance)
	-- {quest:8151} The Hunter's Charm
	["{quest:8151} (Alliance)"] = "{quest:8151} (Alliance)",
	-- {npc:5516} Ulfir Ironbeard · {zone:1453} Stormwind · {object:28027} Dwarven District · {npc:5116} Olmin Burningbeard · {zone:1455} Ironforge · {object:32390} Hall of Arms · {zone:1457} Darnassus
	["At 50 any Alliance hunter trainer offers it: {npc:5516} in {zone:1453}'s {object:28027}, {npc:5116} in {zone:1455}'s {object:32390} or Dorion in {zone:1457}' Cenarion Enclave."] = "50. seviyede her Alliance Hunter eğitmeni bu görevi verir: {zone:1453}'in {object:28027} semtinde {npc:5516}, {zone:1455}'un {object:32390} salonunda {npc:5116} ya da {zone:1457}'taki Cenarion Enclave'de Dorion.",

	-- Step 2: The Hunter's Charm (Horde)
	-- {quest:8151} The Hunter's Charm
	["{quest:8151} (Horde)"] = "{quest:8151} (Horde)",
	-- {npc:3352} Ormak Grimshot · {zone:1454} Orgrimmar · {object:172958} Valley of Honor · {npc:3039} Holt Thunderhorn · {area:1641} Hunter Rise · {zone:1456} Thunder Bluff
	["At 50 any Horde hunter trainer offers it: {npc:3352} in {zone:1454}'s {object:172958} or {npc:3039} on {area:1641} in {zone:1456}."] = "50. seviyede her Horde Hunter eğitmeni bu görevi verir: {zone:1454}'ın {object:172958} vadisinde {npc:3352} ya da {zone:1456}'taki {area:1641} tepesinde {npc:3039}.",

	-- Step 3: Ogtinc
	-- {npc:8405} Ogtinc · {area:1221} Ruins of Eldarath · {zone:1447} Azshara · {area:3137} Talrendis Point · {area:1237} Valormok
	["{npc:8405} lives on a raised spot on the cliffs at the north-east rim of the {area:1221}, west-central {zone:1447}. Keep to the high ridges around the ruins: the pit below does not lead up to him. Alliance: fly to {area:3137}; Horde: fly to {area:1237}, a short ride west of him."] = "{npc:8405}, {zone:1447}'nın batı-orta kesiminde, {area:1221} harabelerinin kuzeydoğu kenarındaki uçurumlarda yüksekçe bir noktada yaşar. Harabelerin çevresindeki yüksek sırtlardan ayrılma: aşağıdaki çukur ona çıkmaz. Alliance: {area:3137}'e uç; Horde: onun batısında, kısa bir binek yolu uzaktaki {area:1237}'a uç.",

	-- Step 4: Courser Antlers
	-- {zone:1447} Azshara · {area:1220} Thalassian Base Camp · {area:1237} Valormok · {area:1234} Lake Mennar
	-- plural, as words: Perfect Courser Antlers = {item:20017} Perfect Courser Antler · Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["You need two Perfect Courser Antlers. Mosshoof Coursers (level 52-53, deer) graze all over {zone:1447} and drop one about one kill in twelve, so expect two dozen kills. Good herds: north of the {area:1220} in the north, and the hills north-east and south-east of {area:1237}; the {area:1234} area also has elite giants and dragonkin. They Enrage at 30% health. Coursers share spawn points with the Thunderhead hippogryphs: if none are around, kill the hippogryphs and coursers may spawn instead. Respawn is about five and a half minutes."] = "İki Perfect Courser Antler gerekiyor. Mosshoof Coursers (52-53. seviye, geyik) tüm {zone:1447} bölgesinde otlar ve yaklaşık her on iki öldürmede bir tane düşürür, yani iki düzine öldürmeyi göze al. İyi sürüler: kuzeyde {area:1220} kampının kuzeyi, ayrıca {area:1237}'un kuzeydoğusundaki ve güneydoğusundaki tepeler; {area:1234} çevresinde elit devler ve dragonkin de var. Canları %30'a inince Enrage olurlar. Courser'lar Thunderhead hipogrifleriyle aynı doğma noktalarını paylaşır: etrafta hiç yoksa hipogrifleri öldür, yerlerine courser'lar doğabilir. Yeniden doğma süresi yaklaşık beş buçuk dakika.",
	-- {item:20017} Perfect Courser Antler
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["{item:20017}, from Mosshoof Coursers"] = "{item:20017}, Mosshoof Courser'lardan",

	-- Step 6: Wavethrashing
	-- {item:20087} Wavethrasher Scales · {zone:1447} Azshara · {area:1229} Tower of Eldara · {spell:1494} Track Beasts
	-- plural, as words: Young Wavethrashers = {npc:6347} Young Wavethrasher · Great Wavethrashers = {npc:6349} Great Wavethrasher
	["You need six {item:20087}. Wavethrashers (three-headed sea beasts) live along {zone:1447}'s coasts, mostly underwater: the Young Wavethrashers (level 51-52) of the north-east shore drop a scale about one kill in three, the Wavethrashers (52-53) of the east coast by the {area:1229} about as often (a few walk the beach there), the Great Wavethrashers (53-54) of the south-east shore about one in seven. {spell:1494} does not show them; fight them where you can breathe, and bring water breathing if you can. Elite sharks swim the deeper water."] = "Altı {item:20087} gerekiyor. Wavethrasher'lar (üç başlı deniz canavarları) {zone:1447} kıyıları boyunca, çoğunlukla su altında yaşar: kuzeydoğu kıyısındaki Young Wavethrashers (51-52. seviye) yaklaşık her üç öldürmede bir pul düşürür, doğu kıyısında {area:1229} kulesinin yakınındaki Wavethrashers (52-53) aşağı yukarı aynı sıklıkta düşürür (birkaçı orada sahilde dolaşır), güneydoğu kıyısındaki Great Wavethrashers (53-54) ise yaklaşık yedide bir. {spell:1494} onları göstermez; nefes alabildiğin yerde savaş, imkânın varsa su altında nefes almanı sağlayan bir şey getir. Daha derin sularda elit köpekbalıkları yüzer.",

	-- Step 8: Morphaz in the Sunken Temple
	-- {area:1417} Sunken Temple
	["Morphaz in the {area:1417}"] = "{area:1417} zindanında Morphaz",
	-- {area:1417} Sunken Temple · {area:74} Pool of Tears · {zone:1435} Swamp of Sorrows · {area:75} Stonard · {area:1438} Nethergarde Keep · {area:42} Darkshire · {npc:5710} Jammal'an the Prophet · {spell:12533} Acid Breath · {spell:11019} Wing Flap
	["Morphaz is an elite green drake (level 52) inside the {area:1417}, a five-player dungeon: needs a group of five. The temple stands in the {area:74} in eastern {zone:1435}: climb its outer steps, dive into the flooded hall and follow the stairs down to the entrance. Horde: fly to {area:75}; Alliance: fly to {area:1438} or {area:42} and ride on. He is not there when you arrive: first kill the six troll guardians on the platforms around the upper ring, which opens the way down to {npc:5710} in the Pit of Sacrifice. Jammal'an's death brings out two drakes, Weaver and Dreamscythe (pull them one at a time); when both are dead, Morphaz and Hazzas appear together and cannot be split. Clear the dragonkin around the pit first, because they call for help. Morphaz uses {spell:12533} and {spell:11019}. The tooth always drops. Warriors in the group may want the same run for the voodoo feathers of the balcony trolls."] = "Morphaz, beş kişilik bir zindan olan {area:1417} içindeki elit yeşil bir ejderhadır (52. seviye): beş kişilik grup gerekir. Tapınak, {zone:1435} bölgesinin doğusundaki {area:74} gölünde durur: dış basamaklarına tırman, su basmış salona dal ve merdivenleri aşağı izleyerek girişe in. Horde: {area:75}'a uç; Alliance: {area:1438}'e ya da {area:42}'a uç ve bineğinle devam et. Vardığında orada değildir: önce üst halkanın çevresindeki platformlarda duran altı troll muhafızı öldür; bu, Pit of Sacrifice'taki {npc:5710}'e inen yolu açar. Jammal'an ölünce iki ejderha, Weaver ve Dreamscythe ortaya çıkar (onları tek tek çek); ikisi de ölünce Morphaz ve Hazzas birlikte belirir ve ayrılamazlar. Önce çukurun çevresindeki dragonkin'leri temizle, çünkü yardım çağırırlar. Morphaz {spell:12533} ve {spell:11019} kullanır. Diş her zaman düşer. Gruptaki Warrior'lar balkondaki trollerin voodoo tüyleri için aynı zindan turunu isteyebilir.",
	-- {item:20019} Tooth of Morphaz · {area:1417} Sunken Temple
	["{item:20019}, inside the {area:1417}"] = "{item:20019}, {area:1417} zindanında",

	-- Step 9: The Green Drake
	-- {item:19991} Devilsaur Eye · {item:19992} Devilsaur Tooth · {item:20083} Hunting Spear
	["In Classic Ogtinc let you choose the {item:19991}, the {item:19992} or the {item:20083} here. Forever's change notes say the choice is gone, though its quest page still lists three unnamed rewards: look at the reward window before you hand in."] = "Classic'te Ogtinc burada {item:19991}, {item:19992} ya da {item:20083} arasında seçim yapmana izin veriyordu. Forever'ın değişiklik notları seçimin kalktığını söylüyor, ama görev sayfası hâlâ üç isimsiz ödül listeliyor: teslim etmeden önce ödül penceresine bak.",
}
