-- Turkish (trTR): the guide forever/collectibles/mounts/neutral/swift-galestrider (forever/collectibles/mounts/neutral/swift-galestrider.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Galestrider"] = "Swift Galestrider",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {skill:762} Riding
	["Swift Galestriders need level 60 and Journeyman {skill:762}. Train it at your own race's riding trainer; see the Level 60 mount guides for where."] = "Swift Galestrider'lar için 60. seviye ve Journeyman {skill:762} gerekir. Bunu kendi ırkının binicilik eğitmeninden öğren; nerede olduğu için 60. seviye binek rehberlerine bak.",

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

	-- Step 4: Journeyman Riding with Genn Fairweather
	-- {skill:762} Riding · {npc:265756} Genn Fairweather
	["Journeyman {skill:762} with {npc:265756}"] = "{npc:265756}'dan Journeyman {skill:762}",
	-- {skill:762} Riding · {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Skyborne train Journeyman {skill:762} with {npc:265756} himself for 1,000g; Blizzard says it comes with a mount. He stands at the {area:17684} in {area:16638}, near the skyboat docks."] = "Skyborne'lar Journeyman {skill:762}'i 1.000 altın karşılığında doğrudan {npc:265756}'ın kendisinden öğrenir; Blizzard'a göre yanında bir binek de geliyor. {area:16638}'daki {area:17684} ahırlarında, gök gemisi iskelelerinin yakınında durur.",
	-- {npc:265756} Genn Fairweather
	["{npc:265756}, riding trainer"] = "{npc:265756}, binicilik eğitmeni",

	-- Step 5: Galestrider Riding for other races
	-- {spell:1285849} Galestrider Riding
	["{spell:1285849} for other races"] = "Diğer ırklar için {spell:1285849}",
	-- {spell:1285849} Galestrider Riding · {skill:762} Riding · {npc:265756} Genn Fairweather
	["Any race can buy Galestriders, but riding one also takes {spell:1285849}, which only the Skyborne get with {skill:762}. Other races can learn it too, but how is not known yet: in Classic another race's riding needed Exalted with its home faction, here the High Order (Alliance) or the Windshapers (Horde). Ask {npc:265756} before you buy."] = "Her ırk Galestrider satın alabilir, ama birine binmek için ayrıca {spell:1285849} gerekir; bunu {skill:762} ile birlikte yalnızca Skyborne'lar alır. Diğer ırklar da öğrenebilir, ama nasıl olduğu henüz bilinmiyor: Classic'te başka bir ırkın binicilik becerisi için o ırkın ana fraksiyonunda Exalted olmak gerekiyordu; burada bu High Order (Alliance) ya da Windshapers (Horde) olur. Satın almadan önce {npc:265756}'a sor.",

	-- Step 6: Genn Fairweather
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["{npc:265756} is at the {area:17684} in {area:16638}, the island's harbour town, near the skyboat docks. The Forever client lists each Swift Galestrider at 200g; choose one."] = "{npc:265756}, adanın liman kasabası {area:16638}'daki {area:17684} ahırlarında, gök gemisi iskelelerinin yakınındadır. Forever istemcisi her Swift Galestrider'ı 200 altın olarak gösteriyor; birini seç.",
	["200g"] = "200g",
}
