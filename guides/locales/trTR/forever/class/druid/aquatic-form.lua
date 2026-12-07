-- Turkish (trTR): the guide forever/class/druid/aquatic-form (forever/class/druid/aquatic-form.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Your water travel form: swim fast and breathe underwater, with a belt and an idol besides."] = "Su yolculuğu formun: hızlı yüz ve su altında nefes al; üstüne bir kemer ve bir idol de var.",

	-- Step 1: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {spell:18960} Teleport: Moonglade · {npc:11800} Silva Fil'naveth · {area:2361} Nighthaven · {area:702} Rut'theran Village
	["{npc:4217} stands upstairs in the druids' building of the {area:1658}. Skyborne: cast {spell:18960} and take {npc:11800}'s flight from the middle of {area:2361} (she flies druids to {area:702}, no flight path needed), then the portal up."] = "{npc:4217}, {area:1658}'deki druid binasının üst katında durur. Skyborne: {spell:18960} kullan ve {area:2361}'ın ortasındaki {npc:11800} ile uç (druid'leri {area:702}'e uçurur, uçuş noktası gerekmez), sonra yukarı çıkan portala gir.",

	-- Step 3: Trial of the Lake
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {quest:29} Trial of the Lake · {npc:11799} Tajarri · {area:656} Lake Elune'ara · {area:2361} Nighthaven · {object:177524} Bubbly Fissure · {item:15877} Shrine Bauble · {area:2362} Shrine of Remulos
	-- plural, as words: Bauble Containers = {object:177785} Bauble Container
	["Cast {spell:18960} to get here: {npc:11802} stands upstairs in the building beside where you land. {quest:29} runs on a 30-minute timer: once you accept it, no teleport or Hearthstone until {npc:11799} has it. Six Bauble Containers (vases) lie in narrow hollows deep on the floor of {area:656} below {area:2361}, often near the bubbling fissures (the {object:177524} in the middle of the lake refills your breath); each comes back three minutes after it is opened, and other druids take them too. Check the {item:15877} is in your bags before you surface: it fades five minutes after you loot it. Swim it straight to the {area:2362} on the north-west shore, use it inside the shrine grounds and speak to {npc:11799} by the tree."] = "Buraya gelmek için {spell:18960} kullan: {npc:11802}, indiğin yerin yanındaki binanın üst katında durur. {quest:29} görevinin 30 dakikalık süresi var: kabul ettikten sonra, {npc:11799} görevi alana kadar ne ışınlan ne de Hearthstone kullan. {area:2361}'ın altındaki {area:656}'nın derin dibinde, dar çukurlarda altı Bauble Container (vazo) durur, çoğu kabarcıklı yarıkların yakınında (gölün ortasındaki {object:177524} nefesini yeniler); her biri açıldıktan üç dakika sonra geri gelir ve diğer druid'ler de onları alır. Yüzeye çıkmadan önce {item:15877}'ın çantanda olduğundan emin ol: topladıktan beş dakika sonra kaybolur. Onu dosdoğru kuzeybatı kıyısındaki {area:2362}'a yüzerek götür, sunak alanının içinde kullan ve ağacın yanındaki {npc:11799} ile konuş.",
	-- {item:15877} Shrine Bauble · {object:177785} Bauble Container
	["{item:15877}, from a {object:177785} in the lake"] = "{item:15877}, göldeki bir {object:177785}'dan",
	-- {area:2362} Shrine of Remulos
	["At the {area:2362}"] = "{area:2362}'da",

	-- Step 4: Half Pendant of Aquatic Agility
	-- {area:2361} Nighthaven · {area:442} Auberdine · {object:177792} Strange Lockbox · {area:456} Cliffspring River
	-- plural, as words: Darkshore Threshers = {npc:2185} Darkshore Thresher
	["Fly from {area:2361} to {area:442}. The {object:177792} lies far out on the sea floor off the north coast, between tall rocks west of where the {area:456} reaches the sea: it cannot be seen from the east side of the rocks. Watch your breath and the Darkshore Threshers; fight above water."] = "{area:2361}'dan {area:442}'e uç. {object:177792}, kuzey kıyısının açıklarında, deniz dibinde, {area:456}'ın denize ulaştığı yerin batısındaki yüksek kayaların arasında durur: kayaların doğu tarafından görülmez. Nefesine ve Darkshore Threshers'a dikkat et; su yüzeyinde savaş.",
	-- {item:15883} Half Pendant of Aquatic Agility · {object:177792} Strange Lockbox
	["{item:15883}, from the {object:177792}"] = "{item:15883}, {object:177792}'tan",

	-- Step 5: Half Pendant of Aquatic Endurance
	-- {area:442} Auberdine · {zone:1453} Stormwind · {area:108} Sentinel Hill · {object:177790} Strange Lockbox
	["Take the boat from {area:442} to {zone:1453} and fly to {area:108}. Head west to the coast: the {object:177790} lies far out on the sea floor beside a bubbling fissure (air), west of a sunken anchor. Sharks roam here; do not swim on past the wreck beyond it, the deep water brings fatigue."] = "{area:442}'den {zone:1453}'e giden gemiye bin ve {area:108}'e uç. Batıya, kıyıya git: {object:177790} açıklarda, deniz dibinde, batık bir çapanın batısında, kabarcıklı bir yarığın (hava) yanında durur. Burada köpekbalıkları dolaşır; ötesindeki batığı geçip yüzmeye devam etme, derin su yorgunluk getirir.",
	-- {item:15882} Half Pendant of Aquatic Endurance · {object:177790} Strange Lockbox
	["{item:15882}, from the {object:177790}"] = "{item:15882}, {object:177790}'tan",

	-- Step 6: Pendant of the Sea Lion
	-- {spell:18960} Teleport: Moonglade · {zone:1450} Moonglade · {npc:11802} Dendrite Starblaze · {npc:11800} Silva Fil'naveth · {area:2361} Nighthaven · {area:702} Rut'theran Village
	["{spell:18960} also works inside {zone:1450} and lands by {npc:11802}, who is upstairs in his building, and the arrow cannot tell the floors apart. {npc:11800}, in the middle of {area:2361}, flies druids straight to {area:702}."] = "{spell:18960} {zone:1450} içinde de çalışır ve seni {npc:11802}'in yanına indirir; o, binasının üst katındadır ve ok katları ayırt edemez. {area:2361} köyünün ortasındaki {npc:11800}, druid'leri doğrudan {area:702}'e uçurur.",
	-- {item:15885} Pendant of the Sea Lion
	["{item:15885}: join the halves at the shrine"] = "{item:15885}: yarımları sunakta birleştir",

	-- Step 7: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {quest:31} Aquatic Form
	["Take the portal up to {npc:4217} in the {area:1658}. {quest:31}: swim fast and breathe underwater."] = "Portaldan yukarı, {area:1658}'deki {npc:4217}'a çık. {quest:31}: hızlı yüz ve su altında nefes al.",

	-- Step 8: Aquatic Form
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {quest:5061} Aquatic Form
	["Take the portal up to {npc:4217} in the {area:1658}. {quest:5061}: swim fast and breathe underwater."] = "Portaldan yukarı, {area:1658}'deki {npc:4217}'a çık. {quest:5061}: hızlı yüz ve su altında nefes al.",

	-- Step 9: A Lesson to Learn
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:3033} stands in the druids' hut on {area:1639}."] = "{npc:3033}, {area:1639}'daki druid kulübesinde durur.",

	-- Step 10: Trial of the Lake
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {quest:28} Trial of the Lake · {npc:11799} Tajarri · {area:656} Lake Elune'ara · {area:2361} Nighthaven · {object:177524} Bubbly Fissure · {item:15877} Shrine Bauble · {area:2362} Shrine of Remulos
	-- plural, as words: Bauble Containers = {object:177785} Bauble Container
	["Cast {spell:18960} to get here: {npc:11802} stands upstairs in the building beside where you land. {quest:28} runs on a 30-minute timer: once you accept it, no teleport or Hearthstone until {npc:11799} has it. Six Bauble Containers (vases) lie in narrow hollows deep on the floor of {area:656} below {area:2361}, often near the bubbling fissures (the {object:177524} in the middle of the lake refills your breath); each comes back three minutes after it is opened, and other druids take them too. Check the {item:15877} is in your bags before you surface: it fades five minutes after you loot it. Swim it straight to the {area:2362} on the north-west shore, use it inside the shrine grounds and speak to {npc:11799} by the tree."] = "Buraya gelmek için {spell:18960} kullan: {npc:11802}, indiğin yerin yanındaki binanın üst katında durur. {quest:28} görevinin 30 dakikalık süresi var: kabul ettikten sonra, {npc:11799} görevi alana kadar ne ışınlan ne de Hearthstone kullan. {area:2361}'ın altındaki {area:656}'nın derin dibinde, dar çukurlarda altı Bauble Container (vazo) durur, çoğu kabarcıklı yarıkların yakınında (gölün ortasındaki {object:177524} nefesini yeniler); her biri açıldıktan üç dakika sonra geri gelir ve diğer druid'ler de onları alır. Yüzeye çıkmadan önce {item:15877}'ın çantanda olduğundan emin ol: topladıktan beş dakika sonra kaybolur. Onu dosdoğru kuzeybatı kıyısındaki {area:2362}'a yüzerek götür, sunak alanının içinde kullan ve ağacın yanındaki {npc:11799} ile konuş.",

	-- Step 11: Half Pendant of Aquatic Agility
	-- {npc:11798} Bunthen Plainswind · {area:1638} Thunder Bluff · {area:1637} Orgrimmar · {object:177794} Strange Lockbox · {area:382} Sludge Fen
	["Take {npc:11798}'s flight to {area:1638} and fly on to {area:1637}. The {object:177794} lies underwater in the {area:382} pond, a short walk out of {area:1637}'s west gate, in front of a wooden wall. The Venture Co. there are quick to join a fight: come in from the west to avoid most of them."] = "{npc:11798} ile {area:1638}'a uç ve oradan {area:1637}'a devam et. {object:177794}, {area:1637}'ın batı kapısından kısa bir yürüyüş uzaklıktaki {area:382} gölcüğünde, su altında, ahşap bir duvarın önünde durur. Oradaki Venture Co. üyeleri kavgaya hemen katılır: çoğundan kaçınmak için batıdan yaklaş.",
	-- {item:15883} Half Pendant of Aquatic Agility · {object:177794} Strange Lockbox
	["{item:15883}, from the {object:177794}"] = "{item:15883}, {object:177794}'tan",

	-- Step 12: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "{zone:1458}'ye zeplin",
	-- {area:1637} Orgrimmar · {zone:1458} Undercity · {zone:1420} Tirisfal Glades · {zone:1421} Silverpine Forest
	["Back through {area:1637} to the zeppelin towers outside its main gate: the zeppelin to the {zone:1458} lands in {zone:1420}, and {zone:1421} is south of the {zone:1458}."] = "{area:1637}'ın içinden geçerek ana kapısının dışındaki zeplin kulelerine dön: {zone:1458} zeplini {zone:1420}'e iner, {zone:1421} de {zone:1458}'nin güneyindedir.",

	-- Step 13: Half Pendant of Aquatic Endurance
	-- {object:177844} Strange Lockbox · {area:228} Sepulcher · {spell:18960} Teleport: Moonglade
	["The {object:177844} lies at the bottom of very deep water off the coast north-west of the {area:228}, beside an air fissure where you can breathe: watch your breath on the way down. Then {spell:18960} takes you straight back."] = "{object:177844}, {area:228}'ın kuzeybatısındaki kıyının açıklarında, çok derin suyun dibinde, nefes alabileceğin bir hava yarığının yanında durur: aşağı inerken nefesine dikkat et. Sonra {spell:18960} seni doğrudan geri götürür.",
	-- {item:15882} Half Pendant of Aquatic Endurance · {object:177844} Strange Lockbox
	["{item:15882}, from the {object:177844}"] = "{item:15882}, {object:177844}'tan",

	-- Step 14: Pendant of the Sea Lion
	-- {spell:18960} Teleport: Moonglade · {zone:1450} Moonglade · {npc:11802} Dendrite Starblaze · {npc:11798} Bunthen Plainswind · {area:1638} Thunder Bluff
	["{spell:18960} also works inside {zone:1450} and lands by {npc:11802}, who is upstairs in his building, and the arrow cannot tell the floors apart. {npc:11798} flies druids to {area:1638}."] = "{spell:18960} {zone:1450} içinde de çalışır ve seni {npc:11802}'in yanına indirir; o, binasının üst katındadır ve ok katları ayırt edemez. {npc:11798} druid'leri {area:1638}'a uçurur.",
}
