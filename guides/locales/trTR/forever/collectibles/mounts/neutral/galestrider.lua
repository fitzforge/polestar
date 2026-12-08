-- Turkish (trTR): the guide forever/collectibles/mounts/neutral/galestrider (forever/collectibles/mounts/neutral/galestrider.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Galestrider"] = "Galestrider",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Binmeyi öğren",
	-- {skill:762} Riding
	["Galestriders need level 40 and {skill:762}. Train it at your own race's riding trainer; see the Level 40 mount guides for where."] = "Galestrider'lar için 40. seviye ve {skill:762} gerekir. Bunu kendi ırkının binicilik eğitmeninden öğren; nerede olduğu için 40. seviye binek rehberlerine bak.",

	-- Step 2: Skyboat from Dalaran
	-- {area:279} Dalaran
	["Skyboat from {area:279}"] = "{area:279}'dan gök gemisi",
	-- {zone:2521} Zephras Isle · {area:279} Dalaran · {zone:1456} Thunder Bluff
	["{zone:2521} is the Skyborne starting island; anyone may visit. A skyboat leaves the north side of {area:279} about every five minutes (another flies from north of {zone:1456}; either faction may take either). Skip this if you are already on the island."] = "{zone:2521} Skyborne'ların başlangıç adasıdır; herkes ziyaret edebilir. {area:279}'ın kuzey tarafından yaklaşık beş dakikada bir gök gemisi kalkar (bir diğeri {zone:1456}'ın kuzeyinden uçar; iki taraf da ikisine de binebilir). Zaten adadaysan bunu atla.",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "{zone:2521}'a gök gemisi",

	-- Step 3: Skyboat from Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["Skyboat from {zone:1456}"] = "{zone:1456}'tan gök gemisi",
	-- {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:279} Dalaran
	["{zone:2521} is the Skyborne starting island; anyone may visit. A skyboat leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes (another flies from {area:279}; either faction may take either). Skip this if you are already on the island."] = "{zone:2521} Skyborne'ların başlangıç adasıdır; herkes ziyaret edebilir. {zone:1456}'ın kuzeyinde, {area:17045} platosunun güneyindeki uçurumlardan yaklaşık beş dakikada bir gök gemisi kalkar (bir diğeri {area:279}'dan uçar; iki taraf da ikisine de binebilir). Zaten adadaysan bunu atla.",

	-- Step 4: Riding with Genn Fairweather
	-- {skill:762} Riding · {npc:265756} Genn Fairweather
	["{skill:762} with {npc:265756}"] = "{npc:265756}'dan {skill:762}",
	-- {skill:762} Riding · {npc:265756} Genn Fairweather · {quest:97205} Learning to Ride · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Skyborne learn {skill:762} from {npc:265756} himself for 100g. Take his quest, {quest:97205}, as you train: once you've trained he gives you your first Galestrider for free through his next quest. He stands at the {area:17684} in {area:16638}, near the skyboat docks."] = "Skyborne'lar {skill:762}'i 100 altın karşılığında doğrudan {npc:265756}'ın kendisinden öğrenir. Eğitim alırken onun {quest:97205} görevini al: eğitimi aldıktan sonra sıradaki göreviyle ilk Galestrider'ını sana ücretsiz verir. {area:16638}'daki {area:17684} ahırlarında, gök gemisi iskelelerinin yakınında durur.",
	-- {npc:265756} Genn Fairweather
	["{npc:265756}, riding trainer"] = "{npc:265756}, binicilik eğitmeni",

	-- Step 5: Your free Galestrider
	["Your free Galestrider"] = "Ücretsiz Galestrider'ın",
	-- {npc:265756} Genn Fairweather · {quest:97205} Learning to Ride · {quest:96996} Your First Riding Galestrider
	["{npc:265756} takes {quest:97205} and offers {quest:96996}: talk to each Galestrider at his stables, then go back to him and pick the one you like as your reward. It's one free mount per character."] = "{npc:265756}, {quest:97205} görevini teslim alır ve {quest:96996} görevini verir: ahırlarındaki her Galestrider ile konuş, sonra ona dön ve ödül olarak beğendiğini seç. Her karaktere bir ücretsiz binek.",
	["talk to each Galestrider at the stables"] = "ahırlardaki her Galestrider ile konuş",
	["pick your Galestrider"] = "Galestrider'ını seç",

	-- Step 6: Galestrider Riding for other races
	-- {spell:1285849} Galestrider Riding
	["{spell:1285849} for other races"] = "Diğer ırklar için {spell:1285849}",
	-- {spell:1285849} Galestrider Riding · {skill:762} Riding · {npc:265756} Genn Fairweather
	["Any race can buy Galestriders, but riding one also takes {spell:1285849}, which only the Skyborne get with {skill:762}. Other races can learn it too, but how is not known yet: in Classic another race's riding needed Exalted with its home faction, here the High Order (Alliance) or the Windshapers (Horde). Ask {npc:265756} before you buy."] = "Her ırk Galestrider satın alabilir, ama birine binmek için ayrıca {spell:1285849} gerekir; bunu {skill:762} ile birlikte yalnızca Skyborne'lar alır. Diğer ırklar da öğrenebilir, ama nasıl olduğu henüz bilinmiyor: Classic'te başka bir ırkın binicilik becerisi için o ırkın ana fraksiyonunda Exalted olmak gerekiyordu; burada bu High Order (Alliance) ya da Windshapers (Horde) olur. Satın almadan önce {npc:265756}'a sor.",

	-- Step 7: Genn Fairweather
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["{npc:265756} is at the {area:17684} in {area:16638}, the island's harbour town, near the skyboat docks. A Skyborne's first Galestrider is free through his quest above; the Forever client lists each Galestrider at 20g."] = "{npc:265756}, adanın liman kasabası {area:16638}'daki {area:17684} ahırlarında, gök gemisi iskelelerinin yakınındadır. Bir Skyborne'un ilk Galestrider'ı yukarıdaki göreviyle ücretsiz; Forever istemcisi her Galestrider'ı 20 altın olarak gösteriyor.",
	["20g"] = "20g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Skyborne learn {skill:762} from {npc:265756} himself for 100g, and it comes with a Galestrider. He stands at the {area:17684} in {area:16638}, near the skyboat docks."] = "Skyborne'lar {skill:762}'i 100 altın karşılığında doğrudan {npc:265756}'ın kendisinden öğrenir ve yanında bir Galestrider da gelir. {area:16638}'daki {area:17684} ahırlarında, gök gemisi iskelelerinin yakınında durur.",
	-- ["{npc:265756} is at the {area:17684} in {area:16638}, the island's harbour town, near the skyboat docks. The Forever client lists each Galestrider at 20g; choose one."] = "{npc:265756}, adanın liman kasabası {area:16638}'daki {area:17684} ahırlarında, gök gemisi iskelelerinin yakınındadır. Forever istemcisi her Galestrider'ı 20 altın olarak gösteriyor; birini seç.",
}
