-- Turkish (trTR): the guide forever/class/rogue/the-eye-of-bhossca (forever/class/rogue/the-eye-of-bhossca.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:277246} Ruby-Adorned Blade · {area:796} Scarlet Monastery · {quest:78307} The Horn of Xelthos
	["The {item:277246}, C's payment for a solo job in the {area:796}, after {quest:78307}."] = "{quest:78307} görevinden sonra, {area:796} içinde tek başına yapılan bir iş için C'nin ödemesi olan {item:277246}.",

	-- Step 1: C's dead drop
	["C's dead drop"] = "C'nin gizli teslim noktası (Dead Drop)",
	-- {quest:78307} The Horn of Xelthos · {object:410369} Dead Drop · {area:204} Pyrewood Village · {area:236} Shadowfang Keep
	["C's next job comes by letter: once you are level 30 and have done the horn job ({quest:78307}, its payment from this {object:410369} handed in), visit any capital city and C's letter arrives in the mailbox; only then does the {object:410369} near {area:204}, in southern Silverpine just south of {area:236}, offer it. The quest data lists a minimum of 25, but players get the letter, and the job, at 30."] = "C'nin bir sonraki işi mektupla gelir: 30. seviyeye ulaşıp boynuz işini bitirdikten sonra ({quest:78307}; ödemesini de bu {object:410369} üzerinden teslim almış olmalısın) herhangi bir başkenti ziyaret et, C'nin mektubu posta kutusuna gelir; ancak o zaman güney Silverpine'da, {area:236} kalesinin hemen güneyinde, {area:204} köyü yakınlarındaki {object:410369} bu işi sunar. Görev verilerinde en az 25. seviye yazıyor, ama oyuncular mektubu ve işi 30'da alıyor.",

	-- Step 2: The Scarlet Monastery
	-- {area:796} Scarlet Monastery
	["The {area:796}"] = "{area:796}",
	-- {zone:1420} Tirisfal Glades · {item:210955} Scarlet Initiate's Uniform · {object:412147} Supply Locker · {spell:921} Pick Pocket · {npc:4293} Scarlet Scryer · {item:210963} Scryer's Key · {object:412759} Personal Letterbox · {item:210967} Confidential Message · {item:210968} Reliquary Key
	["The monastery stands in the far north-east of {zone:1420}. It is done alone, out of any group. The {item:210955} comes from the {object:412147} in the stables behind the monastery; stealth and suspicious actions remove it, so each wing change needs it again. In the Graveyard, in the Chamber of Atonement (the first big room), {spell:921} a {npc:4293} or Scarlet Crier for the {item:210963}. In the Library, the key opens the {object:412759} in the Athenaeum, which holds the {item:210967}. It sends you back to sit on both benches between the two statues in the Graveyard. Watch for the mechanism's messages, then take the {item:210968} from the stone coffer: an elite stands by the coffer with a patrol behind it, but from beside the northern mausoleum you can turn the camera until the box shows and click it through the wall (an interact key works too). An elite ghost walks near the mausoleum; the broken piece at its edge keeps you out of its path. Then return to the Library for the locked reliquary and the eye. Avoid fighting through the instance."] = "Manastır {zone:1420} bölgesinin en kuzeydoğusunda durur. Bu iş tek başına, hiçbir grupta olmadan yapılır. {item:210955}, manastırın arkasındaki ahırlarda bulunan {object:412147} dolabından çıkar; Stealth ve şüpheli hareketler onu üstünden çıkarır, bu yüzden her kanat değişiminde yeniden giymen gerekir. Graveyard'da, Chamber of Atonement'ta (ilk büyük oda), {item:210963} için bir {npc:4293} ya da Scarlet Crier'a {spell:921} yap. Library'de bu anahtar, Athenaeum'daki {object:412759} kutusunu açar; içinde {item:210967} vardır. Mesaj seni Graveyard'a geri gönderir: iki heykelin arasındaki iki bankın ikisine de otur. Mekanizmanın mesajlarını izle, sonra taş sandıktan {item:210968}'i al: sandığın yanında bir elit durur, arkasında da bir devriye var; ama kuzeydeki mozolenin yanından kamerayı kutu görünene kadar çevirip duvarın içinden ona tıklayabilirsin (etkileşim tuşu da işe yarar). Mozolenin yakınında elit bir hayalet dolaşır; mozolenin kenarındaki kırık parça seni onun yolundan uzak tutar. Sonra kilitli emanet sandığı ve göz için Library'ye dön. Zindanda savaşarak ilerlemekten kaçın.",
	-- {object:412147} Supply Locker
	["{object:412147} in the stables behind the monastery"] = "",
	["Solo route: Graveyard key, Library letter, Graveyard benches and coffer, then Library reliquary for the eye. Read the letter before the bench puzzle; check the disguise each time you change wings."] = "Tek başına rota: Graveyard'da anahtar, Library'de mektup, Graveyard'da banklar ve sandık, sonra göz için Library'deki emanet sandığı. Bank bulmacasından önce mektubu oku; her kanat değiştirdiğinde kılığını kontrol et.",
	["the locked reliquary in the Library"] = "Library'deki kilitli emanet sandığı",

	-- Step 3: Back to the dead drop
	["Back to the dead drop"] = "Dead Drop'a dön",
	-- {object:410369} Dead Drop
	["The {object:410369} near Pyrewood takes the eye. C's payment letter comes by mail, to a capital mailbox on the next planned city visit, before the reward quest here. The payment may not be available immediately; do not repeat the infiltration just because the reward has not appeared."] = "Göz, Pyrewood yakınındaki {object:410369} içine bırakılır. C'nin ödeme mektubu, buradaki ödül görevinden önce, bir sonraki planlı şehir ziyaretinde bir başkentteki posta kutusuna gelir. Ödeme hemen gelmeyebilir; ödül görünmedi diye sızma işini tekrarlama.",
}
