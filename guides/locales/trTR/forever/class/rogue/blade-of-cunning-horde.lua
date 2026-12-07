-- Turkish (trTR): the guide forever/class/rogue/blade-of-cunning-horde (forever/class/rogue/blade-of-cunning-horde.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:7298} Blade of Cunning
	["{item:7298} (Horde)"] = "{item:7298} (Horde)",
	["A dagger at 10 from your home town's rogue quests."] = "10. seviyede başlangıç kasabandaki Rogue görevlerinden gelen bir hançer.",

	-- Step 1: Therzok
	-- {npc:3170} Kaplak · {area:362} Razor Hill · {quest:1859} Therzok · {zone:1454} Orgrimmar · {quest:1963} The Shattered Hand
	["At 10 {npc:3170}, the rogue trainer in {area:362}, sends you to {quest:1859} in {zone:1454}. It is only a pointer: an Orc already in {zone:1454} can skip it and take {quest:1963} from {quest:1859} straight away."] = "10. seviyede {area:362}'deki Rogue eğitmeni {npc:3170}, seni {zone:1454}'daki {quest:1859}'a gönderir. Bu yalnızca bir yönlendirmedir: zaten {zone:1454}'da olan bir Orc bunu atlayıp {quest:1963} görevini doğrudan {quest:1859}'tan alabilir.",

	-- Step 2: The Shattered Hand
	-- {quest:1859} Therzok · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {quest:1963} The Shattered Hand
	["{quest:1859} stands in the {object:172960}, the canyon under the {object:172982}. Trolls: take {quest:1963} from him at 10."] = "{quest:1859}, {object:172982}'in altındaki kanyon olan {object:172960}'da durur. Troll'san: 10. seviyede {quest:1963} görevini ondan al.",

	-- Step 3: Tazan
	-- {npc:6494} Tazan · {area:391} Merchant Coast · {area:392} Ratchet
	["{npc:6494} (level 13, not elite) is a troll pirate on the {area:391} south of {area:392}: he walks the fenced hill path between the lower pirate camp by the beached ship and the upper camp by a big tree. Fight him at the foot of the hill, away from the camps. He always drops his satchel and is back 4 1/2 minutes after a death; one satchel per kill, so two rogues need two kills. Hand the satchel in unopened: picking its lock now destroys it and you must kill him again."] = "{npc:6494} (seviye 13, elit değil), {area:392}'in güneyindeki {area:391}'ta dolaşan bir Troll korsandır: karaya oturmuş geminin yanındaki alt korsan kampı ile büyük bir ağacın yanındaki üst kamp arasındaki çitle çevrili tepe patikasında yürür. Onunla kamplardan uzakta, tepenin eteğinde dövüş. Heybesini her zaman düşürür ve öldükten 4,5 dakika sonra geri gelir; her öldürmede bir heybe düşer, yani iki Rogue için iki öldürme gerekir. Heybeyi açmadan teslim et: kilidini şimdi açarsan heybe yok olur ve onu yeniden öldürmen gerekir.",

	-- Step 4: Back to Therzok
	-- {npc:6446} Therzok
	["Back to {npc:6446}"] = "{npc:6446}'a dön",

	-- Step 5: Tazan's Key
	-- {quest:1859} Therzok · {npc:6466} Gamon · {object:172982} Valley of Strength · {item:7208} Tazan's Key · {item:7209} Tazan's Satchel · {spell:1804} Pick Lock
	["{quest:1859} hands the satchel back: now open it. {npc:6466} (level 12) kneels by the innkeeper in the inn in the {object:172982}; stealth up and pick his pocket for {item:7208} (do not kill him: the key almost never drops). Players often kill him, so you may wait up to 5 minutes for him. Then use the key on {item:7209} in your bags. If you have trained {spell:1804}, you can pick the satchel's lock instead."] = "{quest:1859} heybeyi sana geri verir: şimdi aç. {npc:6466} (seviye 12), {object:172982}'teki handa hancının yanında diz çökmüş durur; Stealth'e geç ve {item:7208} için ona Pick Pocket kullan (onu öldürme: anahtar neredeyse hiç düşmez). Oyuncular onu sık sık öldürür, bu yüzden onun için 5 dakikaya kadar beklemen gerekebilir. Sonra anahtarı çantandaki {item:7209} üzerinde kullan. {spell:1804} öğrendiysen bunun yerine heybenin kilidini açabilirsin.",
	-- {item:7208} Tazan's Key
	["Pick Pocket Gamon for {item:7208}"] = "{item:7208} için Gamon'a Pick Pocket kullan",
	-- {item:7209} Tazan's Satchel
	["{item:7209}, once you have the key"] = "{item:7209}, anahtar sende olunca",
	-- {item:7295} Tazan's Logbook
	["{item:7295}, from the satchel"] = "{item:7295}, heybeden",

	-- Step 6: Therzok's reward
	-- {npc:6446} Therzok
	["{npc:6446}'s reward"] = "{npc:6446}'un ödülü",

	-- Step 7: Mennet Carkad
	-- {npc:2130} Marion Call · {area:2119} Gallows' End Tavern · {area:159} Brill · {quest:1885} Mennet Carkad · {zone:1458} Undercity
	["At 10 {npc:2130}, the rogue trainer upstairs in the {area:2119} in {area:159}, sends you to {quest:1885} in the {zone:1458}."] = "10. seviyede {area:159}'deki {area:2119}'ın üst katındaki Rogue eğitmeni {npc:2130}, seni {zone:1458}'deki {quest:1885}'a gönderir.",

	-- Step 8: The Rogues' Quarter
	-- {object:36073} Rogues' Quarter
	["The {object:36073}"] = "{object:36073}",
	-- {quest:1885} Mennet Carkad · {object:36073} Rogues' Quarter
	["{quest:1885} stands in the {object:36073}."] = "{quest:1885}, {object:36073}'da durur.",

	-- Step 9: Astor Hadren
	-- {npc:6497} Astor Hadren · {area:228} Sepulcher · {zone:1458} Undercity
	["{npc:6497} (level 13) walks the road between the {area:228} and the {zone:1458}, north of the {area:228}. He looks like a friendly traveller with no quest mark, and both of his answers turn him hostile. His letter always drops, but guards nearby can take the kill and leave no loot; only one rogue per kill gets the letter. He is back 5 minutes after a death."] = "{npc:6497} (13. seviye), {area:228}'ın kuzeyinde, {area:228} ile {zone:1458} arasındaki yolda dolaşır. Görev işareti olmayan, dost canlısı bir yolcu gibi görünür; iki cevap seçeneği de onu düşmana çevirir. Mektubu her zaman düşer, ama yakındaki muhafızlar onu öldürüp ganimetsiz bırakabilir; her öldürmede mektubu yalnızca bir rogue alır. Öldükten 5 dakika sonra geri gelir.",

	-- Step 10: Back to Mennet Carkad
	-- {npc:6467} Mennet Carkad
	["Back to {npc:6467}"] = "{npc:6467}'a dön",

	-- Step 11: Andron Gant
	-- {npc:6522} Andron Gant
	["{npc:6522} is in the Apothecarium, in its biggest room, where two huge guards watch a small bridge. His ledger is on the bookshelf in the back room behind him, not the shelf on the wall next to him."] = "{npc:6522}, Apothecarium'un en büyük odasındadır; orada iki dev muhafız küçük bir köprüyü bekler. Defteri yanındaki duvar rafında değil, arkasındaki odanın kitaplığındadır.",

	-- Step 12: Mennet Carkad and Varimathras
	-- {npc:6467} Mennet Carkad · {npc:2425} Varimathras
	["{npc:6467} and {npc:2425}"] = "{npc:6467} ve {npc:2425}",
	-- {npc:6467} Mennet Carkad · {npc:2425} Varimathras · {object:36126} Royal Quarter · {npc:6522} Andron Gant
	["{npc:6467} sends the ledger on to {npc:2425}, the big demon in the middle of the Hall of the Dark Lady in the {object:36126}, past its elite guards; the way in is the passage off the Apothecarium. If you lose the ledger, take another from {npc:6522}'s bookshelf."] = "{npc:6467} seni defterle, {object:36126}'daki Hall of the Dark Lady'nin ortasında, elit muhafızlarının ötesinde duran büyük iblis {npc:2425}'a gönderir; giriş Apothecarium'dan ayrılan geçittir. Defteri kaybedersen {npc:6522}'in kitaplığından bir tane daha al.",
}
