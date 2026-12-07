-- Turkish (trTR): the guide forever/class/mage/destroy-morphaz (forever/class/mage/destroy-morphaz.guide).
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

	-- Step 1: Magecraft (Stormwind)
	-- {npc:331} Maginor Dumas · {zone:1453} Stormwind · {object:2101} Mage Quarter · {zone:1455} Ironforge
	["{npc:331}, the Master Mage, stands in the Wizard's Sanctum in {zone:1453}'s {object:2101}; Dink in {zone:1455} gives the same quest."] = "Master Mage {npc:331}, {zone:1453}'in {object:2101} semtindeki Wizard's Sanctum'da durur; {zone:1455}'daki Dink de aynı görevi verir.",

	-- Step 2: Magecraft (Orgrimmar)
	-- {npc:7311} Uthel'nay · {zone:1454} Orgrimmar · {object:173161} Darkbriar Lodge · {npc:4567} Pierce Shackleton · {zone:1458} Undercity · {npc:3047} Archmage Shymm · {zone:1456} Thunder Bluff
	["{npc:7311}, one of {zone:1454}'s mage trainers in {object:173161}, gives it; so do {npc:4567} in the {zone:1458} and {npc:3047} in {zone:1456}."] = "Bu görevi {zone:1454}'ın {object:173161} binasındaki Mage eğitmenlerinden {npc:7311} verir; {zone:1458}'deki {npc:4567} ve {zone:1456}'taki {npc:3047} de verir.",

	-- Step 3: Sanath Lim-yo
	-- {area:3137} Talrendis Point · {area:1237} Valormok · {npc:8395} Sanath Lim-yo · {zone:1447} Azshara · {area:1221} Ruins of Eldarath · {npc:8379} Archmage Xylem
	["Fly to {area:3137} (Alliance) or {area:1237} (Horde). {npc:8395} camps below his master's tower, a short way east of {area:1237}: from the fork of {zone:1447}'s main road at the {area:1221}, head straight north to the cliffs. Get off your mount before he teleports you up, or the teleport may not take you. A trail with no enemies climbs to {npc:8379} at the top of the tower; an attendant at the top sends you back down, as often as you like."] = "{area:3137}'e (Alliance) ya da {area:1237}'a (Horde) uç. {npc:8395}, {area:1237}'un biraz doğusunda, efendisinin kulesinin altında kamp kurmuştur: {zone:1447}'nın ana yolunun {area:1221} harabelerindeki çatalından dümdüz kuzeye, uçurumlara git. Seni yukarı ışınlamadan önce bineğinden in, yoksa ışınlama seni götürmeyebilir. Düşman olmayan bir patika kulenin tepesindeki {npc:8379}'e çıkar; tepedeki bir hizmetli seni istediğin kadar aşağı geri gönderir.",
	-- {npc:8379} Archmage Xylem
	["{npc:8379}, in the tower"] = "{npc:8379}, kulede",

	-- Step 4: Glittering Dust
	-- {area:1220} Thalassian Base Camp · {zone:1447} Azshara · {spell:8349} Fire Nova · {spell:133} Fireball · {spell:139} Renew
	-- plural, as words: Blood Elf Surveyors = {npc:6198} Blood Elf Surveyor
	["The blood elves hold the {area:1220} on the hills of north-eastern {zone:1447}. Blood Elf Surveyors (51-52, {spell:8349} up close) and Reclaimers (52-53, {spell:133}, and they heal and {spell:139} each other) each drop the dust about one time in four; they spot you from far off, so pull at the edges. They come back after 5 1/2 minutes."] = "Blood elf'ler {zone:1447}'nın kuzeydoğusundaki tepelerde {area:1220} kampını tutar. Blood Elf Surveyors (51-52, yakından {spell:8349}) ve Reclaimers (52-53, {spell:133}; birbirlerini iyileştirir ve birbirlerine {spell:139} atarlar) yaklaşık dörtte bir ihtimalle tozu düşürür; seni uzaktan fark ederler, bu yüzden kenarlardan çek. 5 1/2 dakika sonra yeniden doğarlar.",

	-- Step 5: Archmage Xylem
	-- {npc:8395} Sanath Lim-yo
	["Back to {npc:8395}, who teleports you up to the tower."] = "Seni kuleye ışınlayan {npc:8395}'ya dön.",

	-- Step 6: Enchanted Coral
	-- {area:1221} Ruins of Eldarath · {area:1237} Valormok · {area:1223} Temple of Zin-Malor · {npc:7864} Lingering Highborne
	-- plural, as words: Spitelash Sirens = {npc:6195} Spitelash Siren · Spitelash Screamers = {npc:6193} Spitelash Screamer
	["The Spitelash Sirens (level 50-52) walk the ruins and beaches around the {area:1221} and the bay east of {area:1237}, often three together, and a few stand inside the {area:1223}; each drops a coral about one time in four. The Spitelash Screamers look almost the same but never drop it. Killing the other naga there makes more Sirens appear in their spots. {npc:7864} ghosts wander the ruins: watch your back."] = "Spitelash Sirens (50-52. seviye) {area:1221} çevresindeki harabelerde ve sahillerde, ayrıca {area:1237}'un doğusundaki koyda, çoğu zaman üçlü gruplar halinde dolaşır; birkaçı da {area:1223} tapınağının içinde durur; her biri yaklaşık dörtte bir ihtimalle bir mercan düşürür. Spitelash Screamers neredeyse aynı görünür ama hiç düşürmez. Oradaki diğer nagaları öldürmek, onların yerinde daha fazla Siren doğmasını sağlar. Harabelerde {npc:7864} hayaletleri dolaşır: arkanı kolla.",

	-- Step 7: Archmage Xylem again
	-- {npc:8379} Archmage Xylem
	["{npc:8379} again"] = "Yine {npc:8379}",
	-- {npc:8395} Sanath Lim-yo
	["Back to {npc:8395} and up to the tower."] = "{npc:8395}'ya dön ve kuleye çık.",

	-- Step 8: Morphaz
	["Morphaz"] = "Morphaz",
	-- {area:1477} The Temple of Atal'Hakkar · {area:1417} Sunken Temple · {area:74} Pool of Tears · {npc:5710} Jammal'an the Prophet · {npc:5711} Ogom the Wretched · {spell:12533} Acid Breath · {spell:11019} Wing Flap
	["{area:1477}, the {area:1417}, lies in the {area:74}: climb the steps into the sunken building, swim down through it and follow the passage down to the portal. A group of five, level 50-54. Morphaz is not waiting when you arrive. First kill the six troll guardians (elites of 50-52) on the platforms around the upper ring; that opens the way down (the left-hand ramp from the entrance) to {npc:5710} and {npc:5711} in the Pit of Sacrifice. Once Jammal'an dies, two green drakes, Weaver and Dreamscythe, come out and patrol the pit: pull them one at a time. When both are dead, Morphaz (level 52 elite, {spell:12533} and {spell:11019}) and Hazzas appear together and cannot be split, so fight both. The shard always drops. Hunters, Priests and Rogues of 50 need Morphaz too: a group of them shares one clear."] = "{area:1477}, yani {area:1417}, {area:74} gölündedir: batık binaya basamaklardan tırman, içinden aşağı yüz ve geçidi izleyerek portala in. Beş kişilik grup, 50-54. seviye. Vardığında Morphaz orada değildir. Önce üst halkanın çevresindeki platformlarda duran altı troll muhafızı (50-52. seviye elitler) öldür; bu, Pit of Sacrifice'taki {npc:5710} ve {npc:5711}'e inen yolu (girişten soldaki rampa) açar. Jammal'an ölünce iki yeşil ejderha, Weaver ve Dreamscythe, ortaya çıkıp çukurda devriye gezer: onları tek tek çek. İkisi de ölünce Morphaz (52. seviye elit, {spell:12533} ve {spell:11019}) ve Hazzas birlikte belirir ve ayrılamazlar, bu yüzden ikisiyle birden savaş. Kıymık her zaman düşer. 50. seviyedeki Hunter, Priest ve Rogue'ların da Morphaz'a ihtiyacı var: bunlardan oluşan bir grup tek bir temizlemeyi paylaşabilir.",
	-- {item:20085} Arcane Shard
	["{item:20085}: Morphaz"] = "{item:20085}: Morphaz",

	-- Step 9: The Arcane Shard
	-- {item:20085} Arcane Shard
	["The {item:20085}"] = "{item:20085}",
	-- {zone:1447} Azshara · {npc:8395} Sanath Lim-yo · {item:20037} Arcane Crystal Pendant · {item:20036} Fire Ruby · {item:20035} Glacial Spike
	["Back to {zone:1447}, {npc:8395} and the tower. Look at the reward window before you hand in: Classic offered the {item:20037}, the {item:20036} or the {item:20035}, and Forever's notes say the choice may be gone."] = "{zone:1447} bölgesine, {npc:8395}'ya ve kuleye geri dön. Teslim etmeden önce ödül penceresine bak: Classic {item:20037}, {item:20036} ya da {item:20035} sunuyordu ve Forever'ın notları seçimin kalkmış olabileceğini söylüyor.",
}
