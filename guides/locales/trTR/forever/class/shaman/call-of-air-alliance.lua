-- Turkish (trTR): the guide forever/class/shaman/call-of-air-alliance (forever/class/shaman/call-of-air-alliance.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:94789} Call of Air
	["{quest:94789} and the Tempest's Weapons (Alliance)"] = "{quest:94789} ve Tempest'in silahları (Alliance)",
	-- {item:5178} Air Totem
	["The {item:5178} that lets you place air totems, then a weapon of your choice at 40."] = "Hava totemlerini dikmeni sağlayan {item:5178}, ardından 40. seviyede seçeceğin bir silah.",

	-- Step 1: Eldrun Stormbreaker
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {npc:259023} Veyric Thunderhame · {zone:1417} Arathi Highlands · {spell:10596} Nature Resistance · {item:5178} Air Totem
	["At 30 {npc:258098}, the shaman trainer in {zone:1455}, sends you to {npc:259023} in {zone:1417}. Your level 30 air totems (Grounding, {spell:10596}) need the {item:5178} he gives."] = "30. seviyede {zone:1455}'daki Shaman eğitmeni {npc:258098}, seni {zone:1417} bölgesindeki {npc:259023}'e gönderir. 30. seviye hava totemlerin (Grounding, {spell:10596}) için onun verdiği {item:5178} gerekir.",

	-- Step 2: Veyric Thunderhame
	-- {npc:259023} Veyric Thunderhame · {area:321} Hammerfall · {area:320} Refuge Pointe
	["{npc:259023} camps in the hills just west of {area:321}, the Horde town in the north-east of Arathi: mind its guards. Fly to {area:320} and head north-east."] = "{npc:259023}, Arathi'nin kuzeydoğusundaki Horde kasabası {area:321}'un hemen batısındaki tepelerde kamp kurmuş: muhafızlarına dikkat et. {area:320} karakoluna uç ve kuzeydoğuya git.",
	-- {npc:259023} Veyric Thunderhame · {item:5178} Air Totem
	["{npc:259023}: your {item:5178}"] = "{npc:259023}: {item:5178} eşyan",

	-- Step 3: Veyric Thunderhame
	-- {quest:96264} Elemental Aid · {npc:4421} Charlga Razorflank · {area:1717} Razorfen Kraul · {npc:259023} Veyric Thunderhame
	["{quest:96264} sends you to {npc:4421}, a level 33 elite at the end of {area:1717}: {npc:259023}'s next quest waits for 32."] = "{quest:96264} görevi seni {area:1717}'un sonundaki 33. seviye elit {npc:4421}'e gönderir: {npc:259023}'in bir sonraki görevi 32. seviyeyi bekler.",

	-- Step 4: Charlga Razorflank
	-- {area:1717} Razorfen Kraul · {zone:1413} Barrens · {npc:4421} Charlga Razorflank · {spell:8292} Chain Bolt · {spell:139} Renew · {item:274463} Tattered Note
	["{area:1717} is a five-player dungeon at the southern edge of the {zone:1413} (the arrow points at its entrance); {npc:4421} (level 33 elite) is its last boss. She casts {spell:8292}, {spell:139} on her allies and Purity; the {item:274463} drops only from her."] = "{area:1717}, {zone:1413} bölgesinin güney ucunda beş kişilik bir zindan (ok girişini gösteriyor); {npc:4421} (33. seviye elit) son boss'u. {spell:8292} ve Purity kullanır, müttefiklerine de {spell:139} atar; {item:274463} yalnızca ondan düşer.",
	-- {item:274463} Tattered Note · {npc:4421} Charlga Razorflank
	["{item:274463}, from {npc:4421}"] = "{item:274463}, {npc:4421}'ten",

	-- Step 6: Twisted Fire Totems
	-- plural, as words: Twisted Fire Totems = {item:274044} Twisted Fire Totem
	["Twisted Fire Totems"] = "Twisted Fire Totems",
	-- {area:338} Angor Fortress · {zone:1418} Badlands · {npc:3560} Healing Ward
	-- plural, as words: Twisted Fire Totems = {item:274044} Twisted Fire Totem · Fire Nova Totems = {npc:5879} Fire Nova Totem
	["Five Twisted Fire Totems. The Stonevault troggs (Skullthumpers, Bonesnappers and Shamans, level 37-41) south of {area:338} in the {zone:1418} carry them; the Shamans drop Fire Nova Totems and a {npc:3560}, the Bonesnappers run for help when hurt. Respawn about five minutes."] = "Beş Twisted Fire Totem. {zone:1418} bölgesinde {area:338} kalesinin güneyindeki Stonevault trogg'ları (Skullthumper, Bonesnapper ve Shaman'lar, 37-41. seviye) bunları taşır; Shaman'lar Fire Nova Totem ve {npc:3560} diker, Bonesnapper'lar yaralanınca yardım çağırmak için kaçar. Yeniden doğma süresi yaklaşık beş dakika.",

	-- Step 7: Twisted Earth Totems
	-- plural, as words: Twisted Earth Totems = {item:274045} Twisted Earth Totem
	["Twisted Earth Totems"] = "Twisted Earth Totems",
	-- {area:75} Stonard · {zone:1435} Swamp of Sorrows
	-- plural, as words: Twisted Earth Totems = {item:274045} Twisted Earth Totem · The Lost Ones = {npc:256028} The Lost One
	["Five Twisted Earth Totems. The Lost Ones (murlocs, level 34-39) north and north-east of {area:75} in the {zone:1435} carry them; most run for help when hurt."] = "Beş Twisted Earth Totem. {zone:1435} bölgesinde {area:75}'ın kuzeyindeki ve kuzeydoğusundaki Lost One'lar (murloc, 34-39. seviye) bunları taşır; çoğu yaralanınca yardım çağırmak için kaçar.",

	-- Step 8: Twisted Water Totems
	-- plural, as words: Twisted Water Totems = {item:274046} Twisted Water Totem
	["Twisted Water Totems"] = "Twisted Water Totems",
	-- {area:496} Brackenwall Village · {zone:1445} Dustwallow Marsh
	-- plural, as words: Twisted Water Totems = {item:274046} Twisted Water Totem
	["Five Twisted Water Totems. The Mirefin murlocs (level 35-38) north-east of {area:496} in northern {zone:1445} carry them."] = "Beş Twisted Water Totem. {zone:1445}'ın kuzeyinde, {area:496}'in kuzeydoğusundaki Mirefin murloc'ları (35-38. seviye) bunları taşır.",

	-- Step 9: Twisted Air Totems
	-- plural, as words: Twisted Air Totems = {item:274047} Twisted Air Totem
	["Twisted Air Totems"] = "Twisted Air Totems",
	-- {area:2408} Shadowprey Village · {zone:1443} Desolace · {spell:9654} Jumping Lightning
	-- plural, as words: Twisted Air Totems = {item:274047} Twisted Air Totem
	["Five Twisted Air Totems. The Maraudine centaurs (level 36-40) north and north-east of {area:2408} in western {zone:1443} carry them; the Scouts drop one nearly every other kill. Wranglers Net and Disarm, Windchasers heal, Stormers throw {spell:9654}: pull one at a time. Respawn about five minutes."] = "Beş Twisted Air Totem. {zone:1443} bölgesinin batısında, {area:2408}'in kuzeyindeki ve kuzeydoğusundaki Maraudine centaur'ları (36-40. seviye) bunları taşır; Scout'lar neredeyse her iki öldürmede bir düşürür. Wrangler'lar Net ve Disarm kullanır, Windchaser'lar iyileştirir, Stormer'lar {spell:9654} atar: tek tek çek. Yeniden doğma süresi yaklaşık beş dakika.",

	-- Step 11: The steam pools
	["The steam pools"] = "Buhar havuzları",
	-- {npc:259023} Veyric Thunderhame · {item:268582} Corrupted Totems · {zone:1441} Thousand Needles · {area:489} Thalanaar · {zone:1444} Feralas · {area:484} Freewind Post · {npc:216474} Ravaging Tempest · {item:212792} Eye of the Tempest
	-- was: ["{npc:259023} hands you the {item:268582}. {zone:1441} is far: the boat to Theramore and the road west, or fly to {area:489} on the {zone:1444} border and head east into the canyon. Place the {item:268582} at the steam pools north-west of {area:484} to call the corrupted elementals and then the {npc:216474}; Razormane quilboar join the fight while the ritual runs. A group quest: bring at least one or two friends. The {item:212792} drops about every other kill, and every group member can loot it."] = "{npc:259023} gibt dir {item:268582}. {zone:1441} ist weit: das Boot nach Theramore und die Straße nach Westen, oder flieg nach {area:489} an der Grenze zu {zone:1444} und geh nach Osten in die Schlucht. Stelle {item:268582} an den Dampfbecken nordwestlich von {area:484} auf, um die verderbten Elementare und dann {npc:216474} herbeizurufen; Razormane-Quilboar mischen sich in den Kampf ein, während das Ritual läuft. Eine Gruppenquest: Bring mindestens einen oder zwei Freunde mit. {item:212792} fällt etwa bei jedem zweiten Kill, und jedes Gruppenmitglied kann es plündern."
	["{npc:259023} hands over the {item:268582}. {zone:1441} is far: the boat to Theramore and the road west, or the flight to {area:489} on the {zone:1444} border and east into the canyon. The totems at the steam pools north-west of {area:484} call the corrupted elementals and then the {npc:216474}; Razormane quilboar join the fight while the ritual runs. A group quest: one or two friends at least. The {item:212792} drops about every other kill, and every group member can loot it."] = "{npc:259023} sana {item:268582} verir. {zone:1441} uzakta: ya Theramore'a giden gemi ve batıya giden yol, ya da {zone:1444} sınırındaki {area:489}'a uçup doğuya, kanyona gitmek. {area:484}'un kuzeybatısındaki buhar havuzlarında totemler bozulmuş elementalleri, ardından da {npc:216474}'i çağırır; ritüel sürerken Razormane quilboar'ları da savaşa katılır. Bir grup görevi: en az bir iki arkadaş gerekir. {item:212792} yaklaşık her iki öldürmede bir düşer ve her grup üyesi onu toplayabilir.",
	-- {item:212792} Eye of the Tempest · {npc:216474} Ravaging Tempest
	["{item:212792}, from the {npc:216474}"] = "{item:212792}, {npc:216474}'ten",

	-- Step 13: Bath'rah the Windwatcher
	-- {npc:6176} Bath'rah the Windwatcher · {zone:1416} Alterac Mountains · {area:272} Tarren Mill · {item:280607} Lightning's Grasp · {item:280605} Tidebringer's Claw · {item:280604} Rage of the Storm
	["{npc:6176} camps in the ruins in the east of {zone:1416}: from {area:272} follow the river east of town north into the hills. Pick your weapon: {item:280607}, {item:280605} or {item:280604}."] = "{npc:6176}, {zone:1416} bölgesinin doğusundaki harabelerde kamp kurmuş: {area:272}'den kasabanın doğusundaki nehri kuzeye, tepelere doğru takip et. Silahını seç: {item:280607}, {item:280605} ya da {item:280604}.",
	-- {npc:6176} Bath'rah the Windwatcher · {item:280696} Elementalist's Guard
	["{npc:6176}: the {item:280696} and your weapon"] = "{npc:6176}: {item:280696} ve silahın",
}
