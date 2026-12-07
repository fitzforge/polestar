-- Turkish (trTR): the guide forever/class/paladin/tome-of-divinity (forever/class/paladin/tome-of-divinity.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:7328} Redemption
	["{spell:7328} (Alliance)"] = "{spell:7328} (Alliance)",
	-- {spell:7328} Redemption
	["{spell:7328} at 12, the paladin's resurrection: an easy chain through your capital and its home zone."] = "12. seviyede Paladin'in diriltme büyüsü {spell:7328}: başkentinde ve çevresindeki bölgede geçen kolay bir görev zinciri.",

	-- Step 1: The summons (Human)
	["The summons (Human)"] = "Çağrı (Human)",
	-- {npc:927} Brother Wilhelm · {area:87} Goldshire · {npc:6171} Duthorian Rall · {zone:1453} Stormwind · {npc:5149} Brandur Ironhammer · {zone:1455} Ironforge
	["At 12 {npc:927}, the paladin trainer in {area:87}, sends you to {npc:6171} in {zone:1453}'s Cathedral of Light. The errand is optional, a little XP: {npc:5149} in {zone:1455} gives the same one (taking one closes the other), and {npc:6171} starts the chain without it."] = "12. seviyede {area:87} kasabasındaki Paladin eğitmeni {npc:927} seni {zone:1453} şehrinin Cathedral of Light'ındaki {npc:6171} yanına gönderir. Bu ayak işi isteğe bağlıdır, biraz XP verir: {zone:1455} şehrindeki {npc:5149} de aynısını verir (birini almak diğerini kapatır) ve {npc:6171} zinciri bu görev olmadan da başlatır.",

	-- Step 2: The summons (Dwarf)
	["The summons (Dwarf)"] = "Çağrı (Dwarf)",
	-- {npc:5149} Brandur Ironhammer · {zone:1455} Ironforge · {object:32362} Mystic Ward · {npc:6179} Tiza Battleforge · {npc:1232} Azar Stronghammer · {area:131} Kharanos · {npc:928} Lord Grayson Shadowbreaker · {zone:1453} Stormwind
	["At 12 {npc:5149}, the paladin trainer in {zone:1455}'s {object:32362}, sends you upstairs to {npc:6179}. The errand is optional, a little XP: {npc:1232} in {area:131} and {npc:928} in {zone:1453} give the same one (taking one closes the others), and {npc:6179} starts the chain without it."] = "12. seviyede {zone:1455} şehrinin {object:32362} bölümündeki Paladin eğitmeni {npc:5149} seni üst kattaki {npc:6179} yanına gönderir. Bu ayak işi isteğe bağlıdır, biraz XP verir: {area:131} köyündeki {npc:1232} ve {zone:1453} şehrindeki {npc:928} de aynısını verir (birini almak diğerlerini kapatır) ve {npc:6179} zinciri bu görev olmadan da başlatır.",

	-- Step 3: Duthorian Rall
	-- {npc:6171} Duthorian Rall
	["{npc:6171}, Cathedral of Light"] = "{npc:6171}, Cathedral of Light",

	-- Step 5: The Tome of Divinity
	-- {npc:6171} Duthorian Rall · {quest:2998} Tome of Divinity · {item:2589} Linen Cloth
	["{npc:6171} stands inside the Cathedral of Light. He hands you the {quest:2998}: right-click it in your bags to start the next quest. If the book says the quest is already done, destroy it and ask {npc:6171} for a new copy. Bring 10 {item:2589} for the next step if you have it."] = "{npc:6171} Cathedral of Light'ın içinde durur. Sana {quest:2998} kitabını verir: sonraki görevi başlatmak için çantanda kitaba sağ tıkla. Kitap görevin zaten tamamlandığını söylüyorsa onu yok et ve {npc:6171}'dan yeni bir kopya iste. Varsa sonraki adım için 10 {item:2589} getir.",
	-- {quest:2998} Tome of Divinity
	["Right-click the {quest:2998}"] = "{quest:2998} eşyasına sağ tıkla",

	-- Step 6: Stephanie Turner
	-- {npc:6174} Stephanie Turner · {object:2096} Trade District · {item:2589} Linen Cloth · {zone:1436} Westfall
	["{npc:6174} stands at a corner in the middle of the {object:2096}, outside a general goods store. She wants 10 {item:2589}: humanoids drop it (Riverpaw gnolls in {zone:1436} about every other kill, Defias and kobolds a little less), or buy it at the Auction House a few steps away in the {object:2096}."] = "{npc:6174}, {object:2096} semtinin ortasında, bir genel eşya dükkânının önündeki köşede durur. 10 {item:2589} ister: insansı yaratıklar düşürür ({zone:1436} bölgesindeki Riverpaw gnoll'ları yaklaşık iki öldürmede bir, Defias ve kobold'lar biraz daha az) ya da {object:2096} semtinde birkaç adım ötedeki Auction House'tan satın al.",
	-- {item:2589} Linen Cloth
	["{item:2589} x10: humanoids, or the Auction House"] = "{item:2589} x10: insansı yaratıklar ya da Auction House",

	-- Step 7: The Symbol of Life
	-- {item:6866} Symbol of Life
	["The {item:6866}"] = "{item:6866}",
	-- {npc:6171} Duthorian Rall · {item:6866} Symbol of Life · {npc:6173} Gazin Tenorm · {npc:6172} Henze Faulk
	["Back to the Cathedral. {npc:6171} gives you the {item:6866}; {npc:6173} lies wounded by the altar of the same hall. Keep the symbol: you need it on {npc:6172}. If you lose it, {npc:6171} gives you another (The {item:6866})."] = "Katedrale dön. {npc:6171} sana {item:6866} verir; {npc:6173} aynı salonda, sunağın yanında yaralı yatıyor. Sembolü sakla: {npc:6172} üzerinde kullanacaksın. Kaybedersen {npc:6171} sana bir tane daha verir (The {item:6866}).",

	-- Step 8: Henze Faulk
	-- {npc:6172} Henze Faulk · {area:56} Heroes' Vigil · {area:86} Stone Cairn Lake · {item:6866} Symbol of Life · {spell:116} Frostbolt
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{npc:6172} lies dead on {area:56}, the island in {area:86} in eastern Elwynn, on top of one of the mounds around the stone circle. Target his body and use the {item:6866} to raise him, then speak to him. If another paladin just raised him, his body is back within about three minutes. The Defias Rogue Wizards on the island (level 9-10) cast {spell:116} from far off: they stand apart, so pull one at a time."] = "{npc:6172}, doğu Elwynn'deki {area:86} gölündeki {area:56} adasında, taş çemberin çevresindeki tümseklerden birinin tepesinde ölü yatıyor. Cesedini hedef al ve onu diriltmek için {item:6866} kullan, sonra onunla konuş. Başka bir Paladin onu az önce dirilttiyse cesedi yaklaşık üç dakika içinde geri gelir. Adadaki Defias Rogue Wizard'lar (9-10. seviye) uzaktan {spell:116} atar: birbirlerinden ayrı dururlar, bu yüzden teker teker çek.",
	-- {item:6866} Symbol of Life · {npc:6172} Henze Faulk
	["{item:6866} on {npc:6172}'s body"] = "{npc:6172}'un cesedine {item:6866}",

	-- Step 9: The Defias Script
	-- {item:6846} Defias Script
	["The {item:6846}"] = "{item:6846}",
	-- {npc:6172} Henze Faulk · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["The Defias Rogue Wizards around the big stone tablet east of {npc:6172} carry the {item:6846}: about one kill in two drops it, but some players need many kills. They respawn in three minutes."] = "{npc:6172}'un doğusundaki büyük taş tabletin çevresindeki Defias Rogue Wizard'lar {item:6846} taşır: yaklaşık iki öldürmede bir düşer, ama bazı oyuncular çok sayıda öldürmek zorunda kalır. Üç dakikada yeniden doğarlar.",
	-- {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{item:6846}: Defias Rogue Wizards"] = "{item:6846}: Defias Rogue Wizard'lar",

	-- Step 10: Redemption
	-- {npc:6173} Gazin Tenorm · {npc:6171} Duthorian Rall · {spell:7328} Redemption
	["Back to the Cathedral of Light: {npc:6173} takes the script, {npc:6171} teaches you {spell:7328}."] = "Cathedral of Light'a dön: {npc:6173} yazıyı alır, {npc:6171} sana {spell:7328} öğretir.",

	-- Step 11: Tiza Battleforge
	-- {npc:6179} Tiza Battleforge · {object:32386} Hall of Mysteries
	["{npc:6179}, upstairs in the {object:32386}"] = "{npc:6179}, {object:32386} salonunun üst katında",

	-- Step 14: The Tome of Divinity
	-- {npc:6179} Tiza Battleforge · {object:32386} Hall of Mysteries · {object:32362} Mystic Ward · {quest:2997} Tome of Divinity · {item:2589} Linen Cloth
	["{npc:6179} stands upstairs in the {object:32386}, in the {object:32362}: take the ramp at the back of the hall. She hands you the {quest:2997}: right-click it in your bags to start the next quest. If the book says the quest is already done, destroy it and ask {npc:6179} for a new copy. Bring 10 {item:2589} for the next step if you have it."] = "{npc:6179}, {object:32362} bölümündeki {object:32386} salonunun üst katında durur: salonun arkasındaki rampayı kullan. Sana {quest:2997} kitabını verir: sonraki görevi başlatmak için çantanda kitaba sağ tıkla. Kitap görevin zaten tamamlandığını söylüyorsa onu yok et ve {npc:6179}'dan yeni bir kopya iste. Varsa sonraki adım için 10 {item:2589} getir.",
	-- {quest:2997} Tome of Divinity
	["Right-click the {quest:2997}"] = "{quest:2997} eşyasına sağ tıkla",

	-- Step 15: John Turner
	-- {npc:6175} John Turner · {item:2589} Linen Cloth · {zone:1432} Loch Modan
	-- plural, as words: Dark Iron Ambushers = {npc:1981} Dark Iron Ambusher
	["{npc:6175} walks the outer ring of the Commons, past the front gate, the bank and the Auction House. He wants 10 {item:2589}: humanoids drop it (in {zone:1432} the Dark Iron Ambushers, Tunnel Rat kobolds and Stonesplinter troggs about two kills in five), or buy it at the Auction House on his ring."] = "{npc:6175}, Commons'ın dış halkasında, ön kapının, bankanın ve Auction House'un önünden geçerek dolaşır. 10 {item:2589} ister: insansı yaratıklar düşürür ({zone:1432} bölgesindeki Dark Iron Ambusher'lar, Tunnel Rat kobold'ları ve Stonesplinter trogg'ları yaklaşık beş öldürmede iki kez) ya da onun dolaştığı halkadaki Auction House'tan satın al.",

	-- Step 16: The Symbol of Life
	-- {object:32386} Hall of Mysteries · {npc:6179} Tiza Battleforge · {item:6866} Symbol of Life · {npc:6178} Muiredon Battleforge · {npc:6177} Narm Faulk
	["Back upstairs in the {object:32386}. {npc:6179} gives you the {item:6866}; her husband {npc:6178} rests on the same floor. Keep the symbol: you need it on {npc:6177}. If you lose it, {npc:6179} gives you another (The {item:6866})."] = "{object:32386} salonunun üst katına dön. {npc:6179} sana {item:6866} verir; kocası {npc:6178} aynı katta dinleniyor. Sembolü sakla: {npc:6177} üzerinde kullanacaksın. Kaybedersen {npc:6179} sana bir tane daha verir (The {item:6866}).",

	-- Step 17: Narm Faulk
	-- {npc:6177} Narm Faulk · {zone:1426} Dun Morogh · {zone:1432} Loch Modan · {area:131} Kharanos · {area:212} Helm's Bed Lake · {object:147516} Dark Iron · {item:6866} Symbol of Life
	["{npc:6177} lies dead in {zone:1426}, not {zone:1432}: east past {area:131}, north-east of Ironband's compound, on the smallest of three little hills between {area:212} and the {object:147516} camp. Target his body and use the {item:6866} to raise him, then speak to him. If another paladin just raised him, his body is back within about three minutes."] = "{npc:6177}, {zone:1432} bölgesinde değil, {zone:1426} bölgesinde ölü yatıyor: {area:131} köyünü geçip doğuya git, Ironband'in yerleşkesinin kuzeydoğusunda, {area:212} gölü ile {object:147516} kampı arasındaki üç küçük tepeden en küçüğünün üstünde. Cesedini hedef al ve onu diriltmek için {item:6866} kullan, sonra onunla konuş. Başka bir Paladin onu az önce dirilttiyse cesedi yaklaşık üç dakika içinde geri gelir.",
	-- {item:6866} Symbol of Life · {npc:6177} Narm Faulk
	["{item:6866} on {npc:6177}'s body"] = "{npc:6177}'un cesedine {item:6866}",

	-- Step 18: The Dark Iron Script
	-- {item:6847} Dark Iron Script
	["The {item:6847}"] = "{item:6847}",
	-- {item:6847} Dark Iron Script
	["The Dark Iron Spies (level 9-11, twelve of them) sneak around the little house below the lake, just south of Narm; you see them from his hill. About one kill in two drops the {item:6847}. They run for help at low health: finish them or step back. They respawn in three minutes."] = "Dark Iron Spy'lar (9-11. seviye, on iki tane) gölün aşağısındaki küçük evin çevresinde, Narm'ın hemen güneyinde sinsice dolaşır; onları onun tepesinden görürsün. Yaklaşık iki öldürmede bir {item:6847} düşer. Canları azalınca yardım çağırmaya kaçarlar: işlerini bitir ya da geri çekil. Üç dakikada yeniden doğarlar.",
	-- {item:6847} Dark Iron Script
	["{item:6847}: Dark Iron Spies"] = "{item:6847}: Dark Iron Spies",

	-- Step 19: Redemption
	-- {object:32386} Hall of Mysteries · {npc:6178} Muiredon Battleforge · {npc:6179} Tiza Battleforge · {spell:7328} Redemption
	["Back up to the {object:32386}: {npc:6178} takes the script, {npc:6179} teaches you {spell:7328}."] = "{object:32386} salonuna geri çık: {npc:6178} yazıyı alır, {npc:6179} sana {spell:7328} öğretir.",
}
