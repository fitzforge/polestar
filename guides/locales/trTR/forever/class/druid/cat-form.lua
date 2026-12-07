-- Turkish (trTR): the guide forever/class/druid/cat-form (forever/class/druid/cat-form.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:768} Cat Form
	["Your stealth and melee form: in Forever this chain gives {spell:768} at 20, not the trainer."] = "Gizlilik ve yakın dövüş formun: Forever'da {spell:768} 20. seviyede eğitmenden değil, bu görev zincirinden gelir.",

	-- Step 1: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {zone:1457} Darnassus · {spell:18960} Teleport: Moonglade · {npc:11800} Silva Fil'naveth · {area:2361} Nighthaven · {area:702} Rut'theran Village · {spell:1066} Aquatic Form · {npc:11802} Dendrite Starblaze · {area:493} Moonglade
	["{npc:4217} stands in the {area:1658}. Skyborne far from {zone:1457}: cast {spell:18960} and take {npc:11800}'s flight from the middle of {area:2361} (she flies druids to {area:702}, no flight path needed), then the portal up. No {spell:1066} yet? Take A Lesson to Learn from him too: it also goes to {npc:11802}, and its Trial of the Lake (the {spell:1066} guide) is in the same {area:493}."] = "{npc:4217}, {area:1658}'de durur. Skyborne isen ve {zone:1457}'tan uzaktaysan: {spell:18960} kullan ve {area:2361}'ın ortasındaki {npc:11800} ile uç (druid'leri {area:702}'e uçurur, uçuş noktası gerekmez), sonra yukarı çıkan portala gir. Henüz {spell:1066} yok mu? Ondan A Lesson to Learn görevini de al: o da {npc:11802}'e gider ve onun Trial of the Lake görevi ({spell:1066} rehberi) aynı {area:493} bölgesindedir.",

	-- Step 3: Dendrite Starblaze
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {area:493} Moonglade · {npc:10897} Sindrayl
	["Cast {spell:18960}. {npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart. No {area:493} flight path yet? Learn it from {npc:10897}, south of the lake: the flight master in {area:2361} flies only Druids, from her gossip, and has none to learn."] = "{spell:18960} kullan. {npc:11802}, {area:2361}'daki binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez. Henüz {area:493} uçuş noktan yok mu? Gölün güneyindeki {npc:10897}'den öğren: {area:2361}'daki uçuş ustası yalnızca Druid'leri, konuşma menüsünden uçurur ve öğrenilecek bir uçuş noktası yoktur.",

	-- Step 4: The relics of the Barrow Dens
	["The relics of the Barrow Dens"] = "Barrow Dens emanetleri",
	-- {quest:98394} The Great Cat Spirit · {area:493} Moonglade · {npc:272054} Avatar of Saeyleenan · {area:2361} Nighthaven · {area:2363} Stormrage Barrow Dens
	["{quest:98394} (Night Elves) waits on the hill above the bridge in southern {area:493}; the {npc:272054} (Skyborne) stands on high ground past the twin bridges, south-west of {area:2361}: climb up to it. The relics lie in the {area:2363} east of the lake: leave your form and click the statue at the den's entrance for a short stealth (five minutes), then go deep into the cave and over the bridge. Enraged spirits guard the relics and attack anything they see: stay in the statue's stealth and keep moving. Each relic is a small orb beside a cat statue in an alcove: the Fang and the Claw have one spot each, the Silent Shadow two, and it is the one players camp. A relic shows as unusable while another player loots it: wait a moment and try again. Stealth gone? Walk back to the entrance statue for more."] = "{quest:98394} (Night Elf'ler) {area:493}'in güneyindeki köprünün yukarısındaki tepede bekler; {npc:272054} (Skyborne) ise {area:2361}'ın güneybatısında, ikiz köprülerin ötesindeki yüksek yerde durur: yanına tırman. Emanetler gölün doğusundaki {area:2363}'dedir: formundan çık ve kısa bir gizlilik (beş dakika) için inin girişindeki heykele tıkla, sonra mağaranın derinliklerine in ve köprüyü geç. Öfkeli ruhlar emanetleri korur ve gördükleri her şeye saldırır: heykelin verdiği gizlilikte kal ve hareket etmeyi sürdür. Her emanet, bir oyukta, kedi heykelinin yanındaki küçük bir küredir: Fang ile Claw için birer yer, Silent Shadow için iki yer vardır ve oyuncuların başında beklediği budur. Başka bir oyuncu bir emaneti toplarken o emanet kullanılamaz görünür: biraz bekle ve yeniden dene. Gizlilik bitti mi? Yenisi için girişteki heykele geri yürü.",

	-- Step 5: Back to Dendrite Starblaze
	-- {npc:11802} Dendrite Starblaze
	["Back to {npc:11802}"] = "{npc:11802}'e dön",
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {npc:11800} Silva Fil'naveth · {area:702} Rut'theran Village
	["Cast {spell:18960} to land by {npc:11802} in {area:2361} (nobody on Zephras Isle takes the Skyborne quest), then take {npc:11800}'s flight to {area:702}: she stands in the middle of {area:2361} and flies druids there, no flight path needed. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{area:2361}'da {npc:11802}'in yanına inmek için {spell:18960} kullan (Zephras Isle'da Skyborne görevini teslim alan kimse yok), sonra {npc:11800} ile {area:702}'e uç: {area:2361}'ın ortasında durur ve druid'leri oraya uçurur, uçuş noktası gerekmez. {npc:11802} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 6: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {spell:768} Cat Form
	["Take the portal up to {npc:4217}, upstairs in the {area:1658}: he teaches you {spell:768}."] = "Portaldan yukarı, {area:1658}'de üst kattaki {npc:4217}'a çık: sana {spell:768} öğretir.",

	-- Step 8: The Great Cat Spirit
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:1066} Aquatic Form · {npc:11802} Dendrite Starblaze · {area:493} Moonglade
	["{npc:3033} stands in the druids' hut on {area:1639}. No {spell:1066} yet? Take A Lesson to Learn from him too: it also goes to {npc:11802}, and its Trial of the Lake (the {spell:1066} guide) is in the same {area:493}."] = "{npc:3033}, {area:1639}'daki druid kulübesinde durur. Henüz {spell:1066} yok mu? Ondan A Lesson to Learn görevini de al: o da {npc:11802}'e gider ve onun Trial of the Lake görevi ({spell:1066} rehberi) aynı {area:493} bölgesindedir.",

	-- Step 9: Dendrite Starblaze
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["Cast {spell:18960}. {npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart."] = "{spell:18960} kullan. {npc:11802}, {area:2361}'daki binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 10: The Stormrage Barrow Dens
	-- {area:2363} Stormrage Barrow Dens
	["The {area:2363}"] = "{area:2363}",
	-- {quest:98342} The Great Cat Spirit · {area:493} Moonglade · {npc:272054} Avatar of Saeyleenan · {area:2361} Nighthaven · {area:2363} Stormrage Barrow Dens
	["{quest:98342} (Tauren) waits on the hill above the bridge in southern {area:493}; the {npc:272054} (Skyborne) stands on high ground past the twin bridges, south-west of {area:2361}: climb up to it. The relics lie in the {area:2363} east of the lake: leave your form and click the statue at the den's entrance for a short stealth (five minutes), then go deep into the cave and over the bridge. Enraged spirits guard the relics and attack anything they see: stay in the statue's stealth and keep moving. Each relic is a small orb beside a cat statue in an alcove: the Fang and the Claw have one spot each, the Silent Shadow two, and it is the one players camp. A relic shows as unusable while another player loots it: wait a moment and try again. Stealth gone? Walk back to the entrance statue for more."] = "{quest:98342} (Tauren'ler) {area:493}'in güneyindeki köprünün yukarısındaki tepede bekler; {npc:272054} (Skyborne) ise {area:2361}'ın güneybatısında, ikiz köprülerin ötesindeki yüksek yerde durur: yanına tırman. Emanetler gölün doğusundaki {area:2363}'dedir: formundan çık ve kısa bir gizlilik (beş dakika) için inin girişindeki heykele tıkla, sonra mağaranın derinliklerine in ve köprüyü geç. Öfkeli ruhlar emanetleri korur ve gördükleri her şeye saldırır: heykelin verdiği gizlilikte kal ve hareket etmeyi sürdür. Her emanet, bir oyukta, kedi heykelinin yanındaki küçük bir küredir: Fang ile Claw için birer yer, Silent Shadow için iki yer vardır ve oyuncuların başında beklediği budur. Başka bir oyuncu bir emaneti toplarken o emanet kullanılamaz görünür: biraz bekle ve yeniden dene. Gizlilik bitti mi? Yenisi için girişteki heykele geri yürü.",

	-- Step 11: Back to Dendrite Starblaze
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {npc:11798} Bunthen Plainswind · {area:1638} Thunder Bluff
	["Cast {spell:18960} to land by {npc:11802} in {area:2361} (nobody on Zephras Isle takes the Skyborne quest), then take {npc:11798}'s flight to {area:1638}. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{area:2361}'da {npc:11802}'in yanına inmek için {spell:18960} kullan (Zephras Isle'da Skyborne görevini teslim alan kimse yok), sonra {npc:11798} ile {area:1638}'a uç. {npc:11802} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 12: To Thunder Bluff
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:768} Cat Form
	["{npc:3033} on {area:1639} teaches you {spell:768}."] = "{area:1639}'daki {npc:3033} sana {spell:768} öğretir.",
}
