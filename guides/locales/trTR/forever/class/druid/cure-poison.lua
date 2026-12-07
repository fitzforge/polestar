-- Turkish (trTR): the guide forever/class/druid/cure-poison (forever/class/druid/cure-poison.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:8946} Cure Poison
	["{spell:8946} is no longer trained in Forever: this chain teaches it, with a medicine bag on the way."] = "{spell:8946} Forever'da artık eğitmenden öğrenilmiyor: bu zincir onu öğretir, yolda bir de ilaç çantası verir.",

	-- Step 1: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {skill:182} Herbalism · {item:2449} Earthroot
	["{npc:4217} stands upstairs in the druids' building of the {area:1658}. No {skill:182}? Buy five {item:2449} on the Auction House first: you need them later."] = "{npc:4217}, {area:1658}'deki druid binasının üst katında durur. {skill:182} yok mu? Önce Auction House'tan beş {item:2449} satın al: daha sonra lazım olacak.",

	-- Step 3: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {npc:270459} Alfina Nightgaze · {spell:18960} Teleport: Moonglade · {npc:11800} Silva Fil'naveth · {area:2361} Nighthaven · {area:702} Rut'theran Village · {skill:182} Herbalism · {item:2449} Earthroot
	["{npc:4217} stands upstairs in the druids' building of the {area:1658}; {npc:270459} by the Skyborne Portal does not give this quest. Cast {spell:18960} and take {npc:11800}'s flight from the middle of {area:2361} (she flies druids to {area:702}, no flight path needed), then the portal up. No {skill:182}? Buy five {item:2449} on the Auction House first: you need them later."] = "{npc:4217}, {area:1658}'deki druid binasının üst katında durur; Skyborne Portal'ın yanındaki {npc:270459} bu görevi vermez. {spell:18960} kullan ve {area:2361}'ın ortasındaki {npc:11800} ile uç (druid'leri {area:702}'e uçurur, uçuş noktası gerekmez), sonra yukarı çıkan portala gir. {skill:182} yok mu? Önce Auction House'tan beş {item:2449} satın al: daha sonra lazım olacak.",

	-- Step 5: Dendrite Starblaze
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {item:15844} Empty Cliffspring Falls Sampler · {area:442} Auberdine · {zone:1450} Moonglade
	["Cast {spell:18960}: {npc:11802} stands upstairs in the building beside you. He hands you the {item:15844}. Then fly to {area:442} (learn the {zone:1450} flight path at Sindrayl first if you have not)."] = "{spell:18960} kullan: {npc:11802} yanındaki binanın üst katında durur. Sana {item:15844}'ı verir. Sonra {area:442}'e uç (henüz öğrenmediysen önce Sindrayl'den {zone:1450} uçuş noktasını öğren).",

	-- Step 6: Cliffspring Falls
	-- {area:442} Auberdine · {area:445} Cliffspring Falls · {item:15844} Empty Cliffspring Falls Sampler · {item:12350} Empty Sampling Tube
	["Head north-east from {area:442} to {area:445}. Stand at the cave mouth at the top of the waterfall, not in the river below, and use the {item:15844} (not the {item:12350} of another quest). Naga line the climb, a caster waits on the far bank, and filling the sampler calls two more (a Wave Rider and a Toxicologist, level 15): clear the way first and be ready to fight."] = "{area:442}'den kuzeydoğuya, {area:445}'a git. Aşağıdaki nehirde değil, şelalenin tepesindeki mağara ağzında dur ve {item:15844}'ı kullan (başka bir görevin {item:12350}'unu değil). Tırmanış boyunca Naga dizilir, karşı kıyıda bir büyücü bekler ve numune kabını doldurduğunda iki tane daha gelir (bir Wave Rider ve bir Toxicologist, 15. seviye): önce yolu temizle ve savaşa hazır ol.",
	-- {item:15844} Empty Cliffspring Falls Sampler
	["{item:15844}, at the cave mouth"] = "{item:15844}, mağara ağzında",

	-- Step 7: Alanndarian Nightsong
	-- {area:442} Auberdine
	["Back in {area:442}, at the north end of the village."] = "{area:442}'e geri dön: köyün kuzey ucunda.",

	-- Step 8: Lunar Fungus and Earthroot
	-- {item:15851} Lunar Fungus · {item:2449} Earthroot
	["{item:15851} and {item:2449}"] = "{item:15851} ve {item:2449}",
	-- {area:442} Auberdine · {skill:182} Herbalism · {item:2449} Earthroot · {zone:1439} Darkshore · {npc:1313} Maria Lumere · {npc:1302} Bernard Gump · {zone:1453} Stormwind
	-- plural, as words: Lunar Fungal Blooms = {object:177750} Lunar Fungal Bloom
	["The Lunar Fungal Blooms are tiny white-spotted mushrooms on the floors and walls of the small moonkin caves in the hills just east and south-east of {area:442}; each gives one or two fungus, and each cave holds only a few, so go from cave to cave (they regrow in three minutes). The moonkin there are irritable. No {skill:182} needed for the blooms. {item:2449} needs {skill:182}: herbalists pick it all over {zone:1439}, anyone else buys it ({npc:1313} or {npc:1302} in {zone:1453}, or the Auction House)."] = "Lunar Fungal Blooms, {area:442}'in hemen doğusundaki ve güneydoğusundaki tepelerde bulunan küçük moonkin mağaralarının zemininde ve duvarlarında yetişen, beyaz benekli minik mantarlardır; her biri bir ya da iki mantar verir ve her mağarada yalnızca birkaç tane vardır, o yüzden mağaradan mağaraya dolaş (üç dakikada yeniden çıkarlar). Oradaki moonkin'ler huysuzdur. Bu mantarlar için {skill:182} gerekmez. {item:2449} için {skill:182} gerekir: Herbalism yapanlar onu {zone:1439}'un her yerinde toplar, diğerleri satın alır ({zone:1453}'deki {npc:1313} ya da {npc:1302}, veya Auction House).",

	-- Step 9: Alanndarian Nightsong
	-- {item:15826} Curative Animal Salve · {item:15851} Lunar Fungus
	["She hands you the {item:15826}: ten doses, one per deer. Destroy any leftover {item:15851}."] = "Sana {item:15826}'i verir: on doz, her geyik için bir tane. Artan {item:15851}'ı yok et.",

	-- Step 10: Sickly Deer
	-- {npc:12298} Sickly Deer · {zone:1439} Darkshore · {area:456} Cliffspring River · {zone:1440} Ashenvale · {spell:339} Entangling Roots · {npc:3702} Alanndarian Nightsong
	["{npc:12298} (level 5) have a green cloud over them and roam {zone:1439} from the {area:456} to the {zone:1440} border, many around the Blackwood furbolg camp. A deer rooted by {spell:339} and salved before the roots tick counts twice. {npc:3702} gives a fresh salve if the quest is abandoned and taken again."] = "{npc:12298} (5. seviye) üstlerindeki yeşil buluttan tanınır; {zone:1439}'da {area:456}'dan {zone:1440} sınırına kadar dolaşırlar, çoğu Blackwood furbolg kampının çevresindedir. {spell:339} ile kökleyip kökler hasar vurmadan merhem sürdüğün bir geyik iki kez sayılır. Görevi iptal edip yeniden alırsan {npc:3702} sana yeni bir merhem verir.",
	-- {item:15826} Curative Animal Salve · {npc:12298} Sickly Deer
	["Use the {item:15826} on {npc:12298}"] = "{item:15826}'i {npc:12298} üzerinde kullan",

	-- Step 11: Curing the Sick
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {npc:11800} Silva Fil'naveth · {area:2361} Nighthaven · {area:702} Rut'theran Village · {zone:1457} Darnassus
	["Cast {spell:18960} and see {npc:11802}, then take {npc:11800}'s flight from the middle of {area:2361} (she flies druids to {area:702}, no flight path needed) and the portal up to {zone:1457}. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{spell:18960} kullan ve {npc:11802} ile görüş, sonra {area:2361}'ın ortasındaki {npc:11800} ile uç (druid'leri {area:702}'e uçurur, uçuş noktası gerekmez) ve portaldan yukarı, {zone:1457}'a çık. {npc:11802} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 12: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {spell:8946} Cure Poison
	["{npc:4217}, upstairs in the {area:1658}, teaches you {spell:8946}."] = "{area:1658}'de üst kattaki {npc:4217} sana {spell:8946} öğretir.",

	-- Step 14: Lessons Anew
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:262560} Hana Lighthoof · {zone:1412} Mulgore · {skill:182} Herbalism · {npc:3490} Hula'mahi · {item:2449} Earthroot
	["{npc:3033} stands in the druids' hut on {area:1639}; {npc:262560}, the Skyborne druid trainer where the airship from Zephras Isle lands in northern {zone:1412}, gives the same quest. No {skill:182}? {npc:3490} at the Crossroads sells {item:2449} later, or buy five on the Auction House now."] = "{npc:3033}, {area:1639}'daki druid kulübesinde durur; {zone:1412}'un kuzeyinde, Zephras Isle'dan gelen hava gemisinin indiği yerdeki Skyborne druid eğitmeni {npc:262560} de aynı görevi verir. {skill:182} yok mu? Crossroads'daki {npc:3490} daha sonra {item:2449} satar, ya da şimdi Auction House'tan beş tane al.",
	-- {npc:3033} Turak Runetotem · {npc:262560} Hana Lighthoof · {zone:1412} Mulgore
	["{npc:3033}, or {npc:262560} in northern {zone:1412}"] = "{npc:3033} ya da {zone:1412}'un kuzeyindeki {npc:262560}",

	-- Step 15: Dendrite Starblaze
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {item:15842} Empty Dreadmist Peak Sampler · {npc:11798} Bunthen Plainswind · {area:1638} Thunder Bluff
	["Cast {spell:18960}: {npc:11802} stands upstairs in the building beside you. He hands you the {item:15842}. {npc:11798} flies druids to {area:1638}; fly on to the Crossroads from there."] = "{spell:18960} kullan: {npc:11802} yanındaki binanın üst katında durur. Sana {item:15842}'ı verir. {npc:11798} druid'leri {area:1638}'a uçurur; oradan Crossroads'a devam et.",

	-- Step 16: Dreadmist Peak
	-- {area:384} Dreadmist Peak · {object:19464} Dreadmist Peak Pool · {item:15842} Empty Dreadmist Peak Sampler
	-- plural, as words: Burning Blade Toxicologists = {npc:12319} Burning Blade Toxicologist
	["From the Crossroads head north to {area:384} and climb to the bubbling {object:19464} on its summit. Burning Blade cultists camp around it: pull them one or two at a time. Stand in the water and use the {item:15842}: three Burning Blade Toxicologists (level 13-14, curses and warlock spells) appear and attack. You need not kill them: once the sampler is full, run."] = "Crossroads'dan kuzeye, {area:384}'e git ve tepesindeki fokurdayan {object:19464}'a tırman. Çevresinde Burning Blade tarikatçıları kamp kurmuştur: onları birer ikişer çek. Suyun içinde dur ve {item:15842}'ı kullan: üç Burning Blade Toxicologist (13-14. seviye, lanetler ve warlock büyüleri) ortaya çıkıp saldırır. Onları öldürmen gerekmez: numune kabı dolunca kaç.",
	-- {item:15842} Empty Dreadmist Peak Sampler
	["{item:15842}, standing in the pool"] = "{item:15842}, havuzun içinde durarak",

	-- Step 17: Tonga Runetotem
	-- {npc:3448} Tonga Runetotem · {skill:182} Herbalism · {npc:3490} Hula'mahi · {item:2449} Earthroot
	["{npc:3448} stands in the Crossroads. No {skill:182}? {npc:3490}, a few steps away by the wind rider master, sells {item:2449} for 80 copper each, three at a time until he restocks."] = "{npc:3448} Crossroads'da durur. {skill:182} yok mu? Birkaç adım ötede, wind rider ustasının yanındaki {npc:3490}, {item:2449}'u tanesi 80 bakıra satar; stoğu yenilenene kadar seferde üç tane.",
	-- {item:2449} Earthroot
	["{item:2449}; herbalists pick it on the plains"] = "{item:2449}; Herbalism yapanlar onu ovalarda toplar",

	-- Step 18: Earthroot and Kodo Horns
	-- {item:2449} Earthroot
	-- plural, as words: Kodo Horns = {item:15852} Kodo Horn
	["{item:2449} and Kodo Horns"] = "{item:2449} ve Kodo Horns",
	-- {npc:3234} Lost Barrens Kodo · {area:382} Sludge Fen · {area:388} Stagnant Oasis · {item:2449} Earthroot · {zone:1413} Barrens
	["Every {npc:3234} (level 14-15) drops a horn, but they are few and wander: search the far north near the {area:382} and the oases, above all the {area:388} south-east of the Crossroads. They charge from range and stomp. Herbalists find {item:2449} all over the northern {zone:1413}."] = "Her {npc:3234} (14-15. seviye) bir boynuz düşürür, ama sayıları az ve dolaşırlar: en kuzeyde {area:382} yakınlarını ve vahaları, özellikle de Crossroads'un güneydoğusundaki {area:388}'i ara. Uzaktan hücum eder ve yere basarak sarsarlar. Herbalism yapanlar {item:2449}'u {zone:1413}'ın kuzeyinin her yerinde bulur.",

	-- Step 19: Tonga Runetotem
	-- {item:15826} Curative Animal Salve
	["He hands you the {item:15826}: ten doses, one per gazelle."] = "Sana {item:15826}'i verir: on doz, her ceylan için bir tane.",

	-- Step 20: Sickly Gazelles
	-- plural, as words: Sickly Gazelles = {npc:12296} Sickly Gazelle
	["Sickly Gazelles"] = "Sickly Gazelles",
	-- {zone:1440} Ashenvale · {area:392} Ratchet · {spell:339} Entangling Roots · {npc:3448} Tonga Runetotem
	-- plural, as words: Sickly Gazelles = {npc:12296} Sickly Gazelle
	["Sickly Gazelles (level 3) graze along the road north of the Crossroads up to the {zone:1440} border and west of {area:392}. A gazelle rooted by {spell:339} and salved before the roots tick counts twice. {npc:3448} gives a fresh salve if the quest is abandoned and taken again."] = "Sickly Gazelle'ler (3. seviye) Crossroads'un kuzeyindeki yol boyunca {zone:1440} sınırına kadar ve {area:392}'in batısında otlar. {spell:339} ile kökleyip kökler hasar vurmadan merhem sürdüğün bir ceylan iki kez sayılır. Görevi iptal edip yeniden alırsan {npc:3448} sana yeni bir merhem verir.",
	-- {item:15826} Curative Animal Salve
	-- plural, as words: Sickly Gazelles = {npc:12296} Sickly Gazelle
	["Use the {item:15826} on Sickly Gazelles"] = "{item:15826}'i Sickly Gazelles üzerinde kullan",

	-- Step 21: Curing the Sick
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {npc:11798} Bunthen Plainswind · {area:1638} Thunder Bluff
	["Cast {spell:18960} and see {npc:11802}, then take {npc:11798}'s flight to {area:1638}. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{spell:18960} kullan ve {npc:11802} ile görüş, sonra {npc:11798} ile {area:1638}'a uç. {npc:11802} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 22: Power over Poison
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:8946} Cure Poison
	["{npc:3033} on {area:1639} teaches you {spell:8946}."] = "{area:1639}'daki {npc:3033} sana {spell:8946} öğretir.",
}
