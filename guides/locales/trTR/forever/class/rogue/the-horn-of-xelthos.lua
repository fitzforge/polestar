-- Turkish (trTR): the guide forever/class/rogue/the-horn-of-xelthos (forever/class/rogue/the-horn-of-xelthos.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:277210} Pyrewood Signet Ring · {area:236} Shadowfang Keep
	["The {item:277210}, C's payment for a solo job inside {area:236}."] = "{area:236} içinde tek başına yapılan bir iş için C'nin ödemesi olan {item:277210}.",

	-- Step 1: C's dead drop
	["C's dead drop"] = "C'nin gizli teslim noktası (Dead Drop)",
	-- {object:410369} Dead Drop · {area:204} Pyrewood Village · {area:236} Shadowfang Keep
	["The {object:410369} is a chest in a house just outside {area:204} in southern Silverpine, south of {area:236}. C's note in it says the job has to be done alone, out of any group."] = "{object:410369}, güney Silverpine'da, {area:236} kalesinin güneyinde, {area:204} köyünün hemen dışındaki bir evde duran bir sandıktır. İçindeki C'nin notuna göre iş tek başına, hiçbir grupta olmadan yapılmalı.",

	-- Step 2: Veenix
	-- {npc:4086} Veenix · {area:461} Windshear Crag · {area:460} Sun Rock Retreat · {area:467} Stonetalon Peak · {item:210187} Venture Co. Work Order · {spell:921} Pick Pocket · {quest:78270} Goblin Lockpicks · {quest:78261} The Horn of Xelthos · {object:410369} Dead Drop
	-- plural, as words: Venture Co. Loggers = {npc:3989} Venture Co. Logger
	["{npc:4086}, a goblin friendly to both factions, stands among the Venture Co. in the {area:461}, east Stonetalon, a short way north-east of {area:460}. Horde fly to {area:460}; Alliance to {area:467}. He wants a {item:210187} before he hands over explosives: the Venture Co. Loggers (level 18) working around him carry them in their pockets. Stealth up behind one and {spell:921} it; killing them does not give it. Then talk to {npc:4086}: {quest:78270} never goes into your quest log, you hand the Work Order in at once, and he takes it only while {quest:78261} is in your quest log: if you dropped it, take it again from C's {object:410369} by Pyrewood first."] = "İki tarafa da dost bir goblin olan {npc:4086}, doğu Stonetalon'da, {area:460}'in biraz kuzeydoğusunda, {area:461} kayalıklarındaki Venture Co. adamlarının arasında durur. Horde {area:460}'e, Alliance {area:467}'e uçsun. Patlayıcıları vermeden önce bir {item:210187} ister: etrafında çalışan Venture Co. Loggers (18. seviye) bunları ceplerinde taşır. Birinin arkasına Stealth ile yaklaş ve ona {spell:921} yap; onları öldürürsen çıkmaz. Sonra {npc:4086} ile konuş: {quest:78270} görevi hiç görev günlüğüne girmez, Work Order'ı hemen teslim edersin; bunu da yalnızca {quest:78261} görevi görev günlüğündeyken kabul eder: o görevi iptal ettiysen önce Pyrewood yanındaki C'nin {object:410369} sandığından yeniden al.",
	-- {spell:921} Pick Pocket · {npc:3989} Venture Co. Logger · {item:210187} Venture Co. Work Order
	["{spell:921} a {npc:3989} for a {item:210187}"] = "{item:210187} için bir {npc:3989}'a {spell:921} yap",

	-- Step 3: Shadowfang Keep
	-- {item:210186} Breaching Charge · {item:5140} Flash Powder · {item:210213} Sister's Half-Key · {item:210212} Brother's Half-Key
	["It is done alone, and the {item:210186} opens the courtyard gate. Players also report a freed prisoner opening the courtyard door for you: if you die while he is opening it, stay dead until it is open; it stays open once you release. If you know Vanish, bring {item:5140} and check its cooldown before entering; keep it ready for a failed approach. Pickpocket the sister in the dining hall for the {item:210213}, then the brother in the room reached by turning right at the top of the stairs for the {item:210212} (a level 20 rogue without Vanish may need ranks in Master of Deception to reach the second one unseen). Combining them breaks stealth, so a safe spot matters. Free a bag slot first: opening the chest with full bags can use up the key without giving the horn. The combined key opens the chest in the courtyard stables, which holds the horn. Stay clear of the nearby elites; the minimum quest level does not guarantee a safe approach."] = "Bu iş tek başına yapılır ve avlu kapısını {item:210186} açar. Oyuncular ayrıca serbest bırakılan bir mahkûmun avlu kapısını senin için açtığını bildiriyor: o kapıyı açarken ölürsen, kapı açılana kadar ölü kal; açıldıktan sonra ruhunu bıraksan da açık kalır. Vanish biliyorsan {item:5140} getir ve girmeden önce bekleme süresini kontrol et; başarısız bir yaklaşma ihtimaline karşı hazır tut. {item:210213} için yemek salonundaki kız kardeşe, {item:210212} için de merdivenlerin tepesinde sağa dönünce ulaşılan odadaki erkek kardeşe Pick Pocket yap (Vanish'i olmayan 20. seviye bir Rogue'un ikincisine görünmeden ulaşması için Master of Deception'a puan vermesi gerekebilir). Bunları birleştirmek Stealth'i bozar, bu yüzden güvenli bir yer bulmak önemlidir. Önce çantanda bir yuva boşalt: çantalar doluyken sandığı açmak anahtarı harcayıp boynuzu vermeyebilir. Birleştirilmiş anahtar avludaki ahırlarda duran sandığı açar; boynuz onun içindedir. Yakındaki elitlerden uzak dur; görevin minimum seviyesi güvenli bir yaklaşmayı garanti etmez.",
	-- {item:210183} Horn of Xelthos · {area:236} Shadowfang Keep
	["{item:210183}, inside {area:236}"] = "{item:210183}, {area:236} içinde",

	-- Step 4: Back to the dead drop
	["Back to the dead drop"] = "Dead Drop'a dön",
	-- {object:410369} Dead Drop
	["Open the {object:410369} again, the chest outside Pyrewood you took the job from, and hand in the horn there. C's payment is a second hand-in at the same chest, with nothing to accept first, and it may not be there right away: players have waited from a quarter of an hour to two hours. Check a capital mailbox for C's follow-up letter on your next planned city visit, then return to this chest for it. Do not repeat the dungeon just because the payment is not yet offered."] = "İşi aldığın sandığı, Pyrewood dışındaki {object:410369}'u yeniden aç ve boynuzu orada teslim et. C'nin ödemesi aynı sandıkta yapılan ikinci bir teslimdir, önce kabul edilecek bir şey yoktur ve hemen orada olmayabilir: oyuncular çeyrek saatten iki saate kadar beklemiş. Bir sonraki planlı şehir ziyaretinde C'nin devam mektubu için bir başkentteki posta kutusuna bak, sonra onun için bu sandığa dön. Ödeme henüz sunulmuyor diye zindanı tekrarlama.",
}
