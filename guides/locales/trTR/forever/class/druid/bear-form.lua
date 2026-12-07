-- Turkish (trTR): the guide forever/class/druid/bear-form (forever/class/druid/bear-form.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:5487} Bear Form · {area:493} Moonglade
	["{spell:5487} and {area:493}"] = "{spell:5487} ve {area:493}",
	-- {spell:5487} Bear Form · {area:493} Moonglade
	["Your tanking form: Forever no longer trains {spell:5487}, these quests give it. Opens {area:493} too."] = "Tank formun: Forever'da {spell:5487} artık eğitmenden öğrenilmiyor, bu görevler veriyor. {area:493}'i de açar.",

	-- Step 1: Heeding the Call
	-- {npc:3602} Kal · {area:186} Dolanaar · {zone:1457} Darnassus · {zone:1453} Stormwind · {npc:4217} Mathrengyl Bearwalker
	["At 10 a druid's call reaches you: {npc:3602} in {area:186}, Denatharion in {zone:1457} or Theridran in {zone:1453}. Any one of them sends you to {npc:4217} in the Cenarion Enclave of Darnassus."] = "10. seviyede bir druid'in çağrısı sana ulaşır: {area:186}'daki {npc:3602}, {zone:1457}'taki Denatharion ya da {zone:1453}'deki Theridran. Hangisi olursa olsun seni Darnassus'taki Cenarion Enclave'de bulunan {npc:4217}'a gönderir.",
	-- {npc:3602} Kal · {area:186} Dolanaar
	["{npc:3602}, {area:186}; Denatharion's and Theridran's letters lead to the same place"] = "{npc:3602}, {area:186}; Denatharion'ın ve Theridran'ın mektupları da aynı yere götürür",

	-- Step 2: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {spell:18960} Teleport: Moonglade
	["{npc:4217} stands upstairs in the druids' building of the {area:1658}. He teaches you {spell:18960} with the quest (it stays in your spellbook, Balance tab)."] = "{npc:4217}, {area:1658}'deki druid binasının üst katında durur. Görevle birlikte sana {spell:18960} öğretir (Spellbook'unda, Balance sekmesinde kalır).",

	-- Step 6: Mathrengyl Bearwalker
	["or whichever of the three letters you carry"] = "ya da üç mektuptan hangisini taşıyorsan",

	-- Step 7: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {quest:5929} Great Bear Spirit · {area:2361} Nighthaven · {area:493} Moonglade · {npc:10897} Sindrayl · {npc:11800} Silva Fil'naveth · {area:702} Rut'theran Village · {zone:1457} Darnassus
	["Cast {spell:18960}: it lands you beside the building where {npc:11802} stands upstairs, past the armor vendor. The {quest:5929} sits in the woods to the north-west. Speak to it and go through all of its words (what it represents, the strength of the body, the strength of the heart, then ask for its blessing): the talk is the objective, there is no fight. It blends into the ground, has no quest mark and gives off a faint blue-grey glow by a group of three trees: from {area:2361} go west along the foot of the northern mountains, through the gap between the trees and the hills. If {npc:11802} is missing when you return, step outside and cast {spell:18960} again. Learn the {area:493} flight path ({npc:10897}, south of the lake) for later, then take {npc:11800}'s flight from the middle of {area:2361}: she flies druids straight to {area:702}, no flight path needed. Take the portal up to {zone:1457}."] = "{spell:18960} kullan: seni, zırh satıcısının ilerisinde, {npc:11802}'in üst katında durduğu binanın yanına indirir. {quest:5929} kuzeybatıdaki ormanda oturur. Onunla konuş ve tüm konuşma seçeneklerinden sırayla geç (neyi temsil ettiği, bedenin gücü, yüreğin gücü, ardından kutsamasını iste): hedef bu konuşmadır, savaş yoktur. Zemine karışır, üstünde görev işareti yoktur ve üç ağaçtan oluşan bir grubun yanında soluk mavi-gri bir ışık yayar: {area:2361}'dan kuzey dağlarının eteği boyunca, ağaçlarla tepeler arasındaki boşluktan geçerek batıya git. Döndüğünde {npc:11802} yoksa dışarı çık ve yeniden {spell:18960} kullan. Sonrası için {area:493} uçuş noktasını öğren ({npc:10897}, gölün güneyinde), sonra {area:2361}'ın ortasındaki {npc:11800} ile uç: druid'leri doğrudan {area:702}'e uçurur, uçuş noktası gerekmez. Portaldan yukarı, {zone:1457}'a çık.",
	-- {quest:5929} Great Bear Spirit
	["Speak with the {quest:5929}"] = "{quest:5929} ile konuş",

	-- Step 10: The Moonkin Stone
	-- {object:177525} Moonkin Stone
	["The {object:177525}"] = "{object:177525}",
	-- {object:177525} Moonkin Stone · {area:442} Auberdine · {item:15208} Cenarion Moondust
	["The {object:177525} stands inside the nearest moonkin cave east of {area:442}: the northern of two small rock-pile caves where the {area:442} road meets the main north-south road. Moonkin (level 11-13) stand outside, and the cave is empty. The {item:15208} calls Lunaclaw (level 12-13), who stays three minutes, and the talk with her spirit afterwards, asking for the strength of her body and heart, is the credit. Another druid's Lunaclaw gives you the spirit too."] = "{object:177525}, {area:442}'in doğusundaki en yakın moonkin mağarasının içindedir: {area:442} yolunun ana kuzey-güney yoluyla birleştiği yerdeki iki küçük kaya yığını mağarasından kuzeyde olanı. Dışarıda moonkin'ler (11-13. seviye) durur, mağaranın içi boştur. {item:15208} üç dakika kalan Lunaclaw'u (12-13. seviye) çağırır; ardından ruhuyla konuşup ondan bedeninin ve yüreğinin gücünü istemen hedefi tamamlar. Başka bir druid'in Lunaclaw'u da ruhu senin için bırakır.",

	-- Step 11: Body and Heart
	-- {area:702} Rut'theran Village · {npc:4217} Mathrengyl Bearwalker
	["Fly back to {area:702} and take the portal up to {npc:4217}."] = "{area:702}'e geri uç ve portaldan yukarı, {npc:4217}'a çık.",

	-- Step 12: Heeding the Call
	-- {npc:3064} Gennia Runetotem · {area:222} Bloodhoof Village · {npc:6746} Innkeeper Pala · {zone:1456} Thunder Bluff · {npc:6929} Innkeeper Gryshka · {zone:1454} Orgrimmar · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["At 10 a druid's call reaches you: {npc:3064} in {area:222} or {npc:6746} in {zone:1456} ({npc:6929}'s letter in {zone:1454} works too). Any one of them sends you to {npc:3033} on {area:1639} in {zone:1456}."] = "10. seviyede bir druid'in çağrısı sana ulaşır: {area:222}'deki {npc:3064} ya da {zone:1456}'taki {npc:6746} ({zone:1454}'daki {npc:6929}'nın mektubu da olur). Hangisi olursa olsun seni {zone:1456}'ta, {area:1639}'daki {npc:3033}'a gönderir.",
	-- {npc:3064} Gennia Runetotem · {area:222} Bloodhoof Village
	["{npc:3064}, {area:222}; Pala's and Gryshka's letters lead to the same place"] = "{npc:3064}, {area:222}; Pala'nın ve Gryshka'nın mektupları da aynı yere götürür",

	-- Step 15: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:18960} Teleport: Moonglade
	["{npc:3033} stands in the druids' hut on {area:1639}, over the rope bridges east of the lifts. He teaches you {spell:18960} with the quest (it stays in your spellbook, Balance tab)."] = "{npc:3033}, asansörlerin doğusundaki ip köprülerin ötesinde, {area:1639}'daki druid kulübesinde durur. Görevle birlikte sana {spell:18960} öğretir (Spellbook'unda, Balance sekmesinde kalır).",

	-- Step 16: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {quest:5930} Great Bear Spirit · {area:2361} Nighthaven · {quest:5922} Moonglade · {npc:12740} Faustron · {npc:11798} Bunthen Plainswind · {area:1638} Thunder Bluff
	["Cast {spell:18960}: it lands you beside the building where {npc:11802} stands upstairs. The {quest:5930} sits in the woods to the north-west. Speak to it and go through all of its words (what it represents, the strength of the body, the strength of the heart, then ask for its blessing): the talk is the objective, there is no fight. It blends into the ground, has no quest mark and gives off a faint blue-grey glow by a group of three trees: from {area:2361} go west along the foot of the northern mountains, through the gap between the trees and the hills. If {npc:11802} is missing when you return, step outside and cast {spell:18960} again. Learn the {quest:5922} flight path ({npc:12740}, south-west of the lake); {npc:11798} in {area:2361} flies druids to {area:1638}."] = "{spell:18960} kullan: seni, {npc:11802}'in üst katında durduğu binanın yanına indirir. {quest:5930} kuzeybatıdaki ormanda oturur. Onunla konuş ve tüm konuşma seçeneklerinden sırayla geç (neyi temsil ettiği, bedenin gücü, yüreğin gücü, ardından kutsamasını iste): hedef bu konuşmadır, savaş yoktur. Zemine karışır, üstünde görev işareti yoktur ve üç ağaçtan oluşan bir grubun yanında soluk mavi-gri bir ışık yayar: {area:2361}'dan kuzey dağlarının eteği boyunca, ağaçlarla tepeler arasındaki boşluktan geçerek batıya git. Döndüğünde {npc:11802} yoksa dışarı çık ve yeniden {spell:18960} kullan. {quest:5922} uçuş noktasını öğren ({npc:12740}, gölün güneybatısında); {area:2361}'daki {npc:11798} druid'leri {area:1638}'a uçurur.",
	-- {quest:5930} Great Bear Spirit
	["Speak with the {quest:5930}"] = "{quest:5930} ile konuş",

	-- Step 18: The Moonkin Stone
	-- {object:177525} Moonkin Stone · {zone:1413} Barrens · {area:378} Camp Taurajo · {zone:1412} Mulgore · {item:15710} Cenarion Lunardust
	["The {object:177525} stands in the {zone:1413} just south-west of {area:378}, by the road out of {zone:1412}. Level 20 Thunderheads roam close by. The {item:15710} calls Lunaclaw (level 12-13) for three minutes, and the talk with her spirit afterwards, asking for the strength of her body and heart, is the credit. After a death in the fight, Lunaclaw stays by the stone."] = "{object:177525}, {zone:1413} bölgesinde, {zone:1412}'dan çıkan yolun yanında, {area:378}'nun hemen güneybatısında durur. Yakınlarda 20. seviye Thunderhead'ler dolaşır. {item:15710} Lunaclaw'u (12-13. seviye) üç dakikalığına çağırır; ardından ruhuyla konuşup ondan bedeninin ve yüreğinin gücünü istemen hedefi tamamlar. Savaşta ölürsen Lunaclaw taşın yanında kalır.",

	-- Step 19: Body and Heart
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["Back to {npc:3033} on {area:1639}."] = "{area:1639}'daki {npc:3033}'a dön.",

	-- Step 20: Skyboat from Dalaran
	-- {area:279} Dalaran
	["Skyboat from {area:279}"] = "{area:279}'dan gök gemisi",
	-- {spell:5487} Bear Form · {zone:2521} Zephras Isle · {area:279} Dalaran
	["{spell:5487} is taught on {zone:2521}. Skip this if you are still on the isle; otherwise take the skyboat from the north side of {area:279}."] = "{spell:5487}, {zone:2521}'da öğretilir. Hâlâ adadaysan bunu atla; değilse {area:279}'ın kuzey tarafından gök gemisine bin.",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "{zone:2521}'a gök gemisi",

	-- Step 21: Skyboat from Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["Skyboat from {zone:1456}"] = "{zone:1456}'tan gök gemisi",
	-- {spell:5487} Bear Form · {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff
	["{spell:5487} is taught on {zone:2521}. Skip this if you are still on the isle; otherwise take the skyboat from the cliffs south of {area:17045}, north of {zone:1456}."] = "{spell:5487}, {zone:2521}'da öğretilir. Hâlâ adadaysan bunu atla; değilse {zone:1456}'un kuzeyinde, {area:17045}'nun güneyindeki uçurumlardan gök gemisine bin.",

	-- Step 22: Lotheluum Starbreeze
	-- {npc:252359} Lotheluum Starbreeze · {area:16638} Valanaar
	["{npc:252359} stands in {area:16638}."] = "{npc:252359}, {area:16638}'da durur.",

	-- Step 23: Urs'endris and Ur'endra
	-- {npc:255853} Urs'endris · {npc:258443} Ur'endra
	["{npc:255853} and {npc:258443}"] = "{npc:255853} ve {npc:258443}",
	-- {npc:255853} Urs'endris · {area:16629} Shrine of Akir · {area:16638} Valanaar · {npc:258443} Ur'endra · {area:16623} Shen'dar Highlands · {area:16626} Gustberry Lowlands
	["{npc:255853} waits by the waterfall below the {area:16629}, north-east of {area:16638}. {npc:258443} (the bear you must defeat) lairs in an unmarked cave high on the cliff face west of him, where the {area:16623} meet the {area:16626}: take the path west out of {area:16638} (not north), cross the river on the log bridge and reach the cave from the cliff's upper, northern side. The cave at the foot of the cliffs and the foggy cave are the wrong ones."] = "{npc:255853}, {area:16638}'ın kuzeydoğusunda, {area:16629}'in altındaki şelalenin yanında bekler. {npc:258443} (yenmen gereken ayı), onun batısındaki uçurum yüzünün yükseklerinde, {area:16623}'ın {area:16626} ile birleştiği yerde, işaretsiz bir mağarada yaşar: {area:16638}'dan batıya çıkan patikayı izle (kuzeye değil), nehri kütük köprüden geç ve mağaraya uçurumun üst, kuzey tarafından ulaş. Uçurumların dibindeki mağara ve sisli mağara yanlış olanlardır.",

	-- Step 24: Strength and Mercy
	-- {npc:255853} Urs'endris
	["Back to {npc:255853} by the falls."] = "Şelalenin yanındaki {npc:255853}'e dön.",

	-- Step 25: Skycutter to Mulgore
	-- {zone:1412} Mulgore
	["Skycutter to {zone:1412}"] = "{zone:1412}'a skycutter",
	-- {npc:259118} Muln Earthfury · {zone:1412} Mulgore · {zone:2521} Zephras Isle · {area:16628} Valanaar Skydocks · {area:16638} Valanaar
	["{npc:259118} is in {zone:1412}, where the skycutter from {zone:2521} lands. Board it at the {area:16628} on the village's south-west edge: go down through {area:16638} on its paths, not over the cliffs around it, which drop off the isle."] = "{npc:259118}, {zone:2521}'dan kalkan skycutter'ın indiği {zone:1412}'da. Ona köyün güneybatı kenarındaki {area:16628}'ta bin: {area:16638}'dan patikaları izleyerek aşağı in, çevresindeki uçurumların üzerinden değil: oradan adadan aşağı düşersin.",

	-- Step 26: Child of Nature
	-- {npc:259118} Muln Earthfury · {zone:2521} Zephras Isle · {zone:1412} Mulgore · {zone:1456} Thunder Bluff
	["{npc:259118} waits where the airship from {zone:2521} lands, in northern {zone:1412} beside {zone:1456}."] = "{npc:259118}, {zone:2521}'dan gelen hava gemisinin indiği yerde, {zone:1412}'un kuzeyinde, {zone:1456}'un yanında bekler.",

	-- Step 27: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:18960} Teleport: Moonglade
	["{npc:3033} trains druids in the druids' hut on {area:1639}, over the rope bridges east of the lifts. He teaches you {spell:18960} with the next quest (it stays in your spellbook, Balance tab)."] = "{npc:3033}, asansörlerin doğusundaki ip köprülerin ötesinde, {area:1639}'daki druid kulübesinde druid'leri eğitir. Sonraki görevle birlikte sana {spell:18960} öğretir (Spellbook'unda, Balance sekmesinde kalır).",

	-- Step 28: Child of Nature
	-- {npc:270459} Alfina Nightgaze · {npc:259084} Denaaris Stargale · {area:279} Dalaran · {zone:2521} Zephras Isle · {npc:2543} Archmage Ansirem Runeweaver
	["{npc:270459} stands beside {npc:259084} and the Skyborne Portal, west of {area:279}, where the skycutter from {zone:2521} lands. {npc:2543} offers the same quest."] = "{npc:270459}, {area:279}'ın batısında, {zone:2521}'dan gelen skycutter'ın indiği yerde, {npc:259084} ile Skyborne Portal'ın yanında durur. {npc:2543} de aynı görevi verir.",

	-- Step 29: Sheldras Moontree
	-- {zone:1453} Stormwind · {npc:5504} Sheldras Moontree · {spell:18960} Teleport: Moonglade
	["The Skyborne Portal takes you to {zone:1453}. {npc:5504} is the city's druid trainer (the arrow points at him); he teaches you {spell:18960} with the next quest (it stays in your spellbook, Balance tab)."] = "Skyborne Portal seni {zone:1453}'e götürür. {npc:5504} şehrin druid eğitmenidir (ok onu gösterir); sonraki görevle birlikte sana {spell:18960} öğretir (Spellbook'unda, Balance sekmesinde kalır).",

	-- Step 30: Dendrite Starblaze
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {area:493} Moonglade · {npc:12740} Faustron · {npc:10897} Sindrayl
	["Cast {spell:18960}: it lands you beside the building where {npc:11802} stands upstairs, in {area:2361}. Learn the {area:493} flight path while you are here ({npc:12740} for the Horde, south-west of the lake; {npc:10897} for the Alliance, south of it)."] = "{spell:18960} kullan: seni {area:2361}'da, {npc:11802}'in üst katında durduğu binanın yanına indirir. Buradayken {area:493} uçuş noktasını öğren (Horde için {npc:12740}, gölün güneybatısında; Alliance için {npc:10897}, gölün güneyinde).",
}
