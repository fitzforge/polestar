-- Turkish (trTR): the guide forever/class/mage/spellfire-robes (forever/class/mage/spellfire-robes.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1458} Undercity · {zone:1421} Silverpine Forest
	["A robe at 15 for Horde mages, from the {zone:1458} and {zone:1421}."] = "Horde Mage'leri için 15. seviyede bir cüppe, {zone:1458} ve {zone:1421} bölgelerinden.",

	-- Step 1: Uthel'nay (Orgrimmar)
	-- {npc:7311} Uthel'nay · {zone:1454} Orgrimmar · {object:173161} Darkbriar Lodge · {object:172961} Valley of Spirits · {zone:1420} Tirisfal Glades
	["{npc:7311} is one of {zone:1454}'s mage trainers, in {object:173161} in the {object:172961}. Then take the zeppelin to {zone:1420} from the tower outside {zone:1454}'s main gate."] = "{npc:7311}, {zone:1454}'ın Mage eğitmenlerinden biridir; {object:172961}'teki {object:173161}'dadır. Sonra {zone:1454}'ın ana kapısının dışındaki kuleden {zone:1420}'e zeplinle git.",

	-- Step 2: Cain Firesong (Brill)
	-- {npc:2128} Cain Firesong · {area:159} Brill · {area:2119} Gallows' End Tavern
	["{npc:2128} is the {area:159} mage trainer, upstairs in the {area:2119}: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:2128}, {area:2119}'ın üst katındaki {area:159} Mage eğitmenidir: içerideki merdivenleri kullan, ok katları ayırt edemez.",

	-- Step 3: Anastasia Hartwell
	-- {npc:4568} Anastasia Hartwell · {object:36082} Magic Quarter · {item:7247} Chest of Containment Coffers · {item:7308} Cantation of Manifestation
	["{npc:4568} stands in the {object:36082}. The {item:7247} and the {item:7308} lie on the ledge behind her (both come back 5 minutes after someone takes them). You hand both in at the end, so keep them."] = "{npc:4568}, {object:36082}'da durur. {item:7247} ve {item:7308} arkasındaki çıkıntının üzerindedir (ikisi de biri aldıktan 5 dakika sonra geri gelir). İkisini de sonunda teslim edeceksin, o yüzden sakla.",

	-- Step 4: The alchemist shop
	["The alchemist shop"] = "Simyacı dükkânı",
	-- {item:7308} Cantation of Manifestation · {item:7247} Chest of Containment Coffers · {item:7292} Filled Containment Coffer
	-- plural, as words: Rift Spawns = {npc:6492} Rift Spawn
	["Algernon's alchemist shop is in the Apothecarium. Stand on the steps or the bridge outside the shop and read the {item:7308}: up to four invisible Rift Spawns (level 16-17) appear and attack at once, and the city guards do not help. Hit one with a single-target spell and back off over the bridge: the others give up and fade, the one you hit follows. Beat it down on the shop's half of the bridge (past halfway the coffer will not work on it) until it stops fighting and sits stunned under a spiral, use the {item:7247} on it, then click the {item:7292} once it appears on the floor (clicking too early wastes a charge). Three are needed."] = "Algernon'un simyacı dükkânı Apothecarium'dadır. Dükkânın dışındaki basamaklarda ya da köprüde dur ve {item:7308}'u oku: dört taneye kadar görünmez Rift Spawn (seviye 16-17) belirir ve hemen saldırır, şehir muhafızları da yardım etmez. Birine tek hedefli bir büyüyle vur ve köprünün üzerinden geri çekil: diğerleri vazgeçip kaybolur, vurduğun seni izler. Köprünün dükkân tarafındaki yarısında kal (yarıyı geçince kutu onda işe yaramaz) ve onu, savaşmayı bırakıp bir sarmalın altında sersemlemiş halde oturana kadar döv; sonra üzerinde {item:7247}'ı kullan, sonra yerde belirdiğinde {item:7292}'a tıkla (çok erken tıklamak bir şarjı boşa harcar). Üç tane gerekir.",
	-- {npc:6492} Rift Spawn
	["{npc:6492}, down to the stun"] = "{npc:6492}, sersemleyene kadar vur",
	-- {item:7247} Chest of Containment Coffers · {npc:6492} Rift Spawn
	["{item:7247}, on the stunned {npc:6492}"] = "{item:7247}, sersemlemiş {npc:6492} üzerinde",

	-- Step 5: Back to Anastasia Hartwell
	-- {npc:4568} Anastasia Hartwell
	["Back to {npc:4568}"] = "{npc:4568}'e dön",

	-- Step 6: Ambermill
	-- {zone:1458} Undercity · {zone:1421} Silverpine Forest · {area:279} Dalaran · {item:7293} Dalaran Mana Gem · {item:2589} Linen Cloth · {spell:116} Frostbolt · {area:228} Sepulcher · {area:233} Ambermill · {spell:134} Fire Shield · {spell:2120} Flamestrike · {spell:122} Frost Nova
	-- plural, as words: Dalaran Apprentices = {npc:1867} Dalaran Apprentice
	["Leave the {zone:1458} and follow the road south through {zone:1421}. Every {area:279} human drops a {item:7293} four times in five, and {item:2589} too: the easiest are the Dalaran Apprentices (level 13-14, {spell:116}) on the hills south-east of the {area:228}, either side of the road south; deeper in, the walled town of {area:233} in south-east Silverpine has Watchers (18-19, {spell:134} and {spell:2120}) and Wizards (19-20, {spell:122}) that come back every 4 1/2 minutes and run for help at low health, so pull at the edge. Ten {item:2589} also come from any humanoid or the Undercity Auction House."] = "{zone:1458}'den çık ve {zone:1421} boyunca güneye giden yolu izle. Her {area:279} insanı beş seferden dördünde bir {item:7293} düşürür, {item:2589} de düşürür: en kolayları {area:228}'ın güneydoğusundaki tepelerde, güneye giden yolun iki yanındaki Dalaran Apprentice'lerdir (seviye 13-14, {spell:116}); daha içeride, Silverpine'ın güneydoğusundaki surlarla çevrili {area:233} kasabasında Watcher'lar (18-19, {spell:134} ve {spell:2120}) ve Wizard'lar (19-20, {spell:122}) var; 4,5 dakikada bir geri gelirler ve canları azalınca yardım çağırmak için kaçarlar, bu yüzden kenardakileri çek. On {item:2589} kumaşını herhangi bir insansıdan da toplayabilir ya da Undercity Auction House'tan alabilirsin.",

	-- Step 7: Josef Gregorian
	-- {zone:1458} Undercity · {npc:4576} Josef Gregorian · {npc:11048} Victor Ward · {npc:11049} Rhiannon Davis · {object:36082} Magic Quarter · {quest:1962} Spellfire Robes
	["Back to the {zone:1458}. {npc:4576}, {npc:11048} and {npc:11049} keep the tailor's shop in the {object:36082}. Hand the gems and cloth to {npc:4576} and let the three of them talk for a moment; then {npc:4576} offers {quest:1962}: take it and hand it straight back to him for the robe."] = "{zone:1458}'ye dön. {npc:4576}, {npc:11048} ve {npc:11049}, {object:36082}'daki terzi dükkânını işletir. Taşları ve kumaşı {npc:4576}'a ver ve üçünün bir süre konuşmasını bekle; ardından {npc:4576} {quest:1962} görevini önerir: al ve cüppe için hemen ona geri teslim et.",
}
