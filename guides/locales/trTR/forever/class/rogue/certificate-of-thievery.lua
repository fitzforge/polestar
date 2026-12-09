-- Turkish (trTR): the guide forever/class/rogue/certificate-of-thievery (forever/class/rogue/certificate-of-thievery.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:6966} Lucius · {quest:2282} Alther's Mill · {quest:2300} SI:7
	["Your first lockpicking job at 16: {npc:6966}'s lockbox at {quest:2282}, for {quest:2300}."] = "16. seviyede ilk kilit açma (Lockpicking) işin: {quest:2300} için {quest:2282}'deki {npc:6966}'un kilitli kutusu.",

	-- Step 1: SI:7 (Goldshire)
	-- {npc:917} Keryn Sylvius · {area:87} Goldshire · {npc:6946} Renzik "The Shiv" · {zone:1453} Stormwind
	["At 16 {npc:917}, the rogue trainer upstairs in the Lion's Pride Inn in {area:87}, sends you to {npc:6946} in {zone:1453}. Taking it shuts out the other towns' breadcrumbs."] = "16. seviyede {area:87}'daki Lion's Pride Inn'in üst katındaki Rogue eğitmeni {npc:917}, seni {zone:1453}'deki {npc:6946}'e gönderir. Bu görevi alınca diğer şehirlerin yönlendirme görevleri kapanır.",

	-- Step 2: To Hulfdan! (Kharanos)
	-- {npc:1234} Hogral Bakkan · {area:2102} Thunderbrew Distillery · {area:131} Kharanos · {npc:5165} Hulfdan Blackbeard · {zone:1455} Ironforge · {object:32383} Forlorn Cavern
	["At 16 {npc:1234} in the {area:2102} in {area:131} sends you to {npc:5165} in {zone:1455}'s {object:32383}."] = "16. seviyede {area:131}'ta, {area:2102}'deki {npc:1234} seni {zone:1455}'un {object:32383} kısmındaki {npc:5165} yanına gönderir.",

	-- Step 3: Hulfdan Blackbeard
	-- {npc:5165} Hulfdan Blackbeard · {object:32383} Forlorn Cavern · {area:2257} Deeprun Tram · {zone:1453} Stormwind
	["{npc:5165} is in the house with a shady dealer outside, in the {object:32383}, down the stairs. Then fly or take the {area:2257} to {zone:1453}."] = "{npc:5165}, {object:32383} içinde, dışında şüpheli bir satıcı duran evde, merdivenlerin aşağısında. Sonra uçarak ya da {area:2257} ile {zone:1453}'e git.",

	-- Step 4: Erion Shadewhisper (Dolanaar)
	-- {npc:3599} Jannok Breezesong · {area:186} Dolanaar · {quest:2259} Erion Shadewhisper · {zone:1457} Darnassus
	["At 16 {npc:3599} in the {area:186} inn sends you to {quest:2259} in {zone:1457}."] = "16. seviyede {area:186} hanındaki {npc:3599} seni {zone:1457}'taki {quest:2259}'a gönderir.",

	-- Step 5: Erion Shadewhisper
	-- {npc:4214} Erion Shadewhisper · {area:1658} Cenarion Enclave · {area:702} Rut'theran Village · {area:442} Auberdine · {area:17203} Stormwind Harbor
	["{npc:4214} stands in the {area:1658}. Then the boat from {area:702} to {area:442}, and the boat from {area:442} to {area:17203}."] = "{npc:4214}, {area:1658}'de duruyor. Sonra {area:702}'den {area:442} limanına giden gemiye, ardından {area:442}'den {area:17203}'a giden gemiye bin.",

	-- Step 6: Renzik "The Shiv"
	-- {npc:6946} Renzik "The Shiv" · {quest:2300} SI:7 · {object:2100} Old Town · {spell:1804} Pick Lock · {npc:13283} Lord Tony Romano
	["{npc:6946} stands upstairs in the {quest:2300} building in {object:2100}, behind the rogue trainers. Before you leave: if you lack {spell:1804}, {npc:13283} in the {quest:2300} building teaches it; Lockpicking is the test of the next quest."] = "{npc:6946}, {object:2100}'daki {quest:2300} binasının üst katında, Rogue eğitmenlerinin arkasında duruyor. Ayrılmadan önce: {spell:1804} sende yoksa {quest:2300} binasındaki {npc:13283} öğretir; bir sonraki görevin sınavı Lockpicking.",

	-- Step 7: Lucius
	-- {zone:1429} Elwynn Forest · {area:69} Lakeshire · {npc:6966} Lucius · {item:5060} Thieves' Tools · {npc:3090} Gerald Crawley · {spell:1804} Pick Lock
	["Head east through {zone:1429} into Redridge, or fly to {area:69}. {npc:6966} stands on a crate on one of the {area:69} docks, south of town; he gives you {item:5060} with the job ({npc:3090} in {area:69} sells more). {spell:1804} does not work without the tools in your bags."] = "{zone:1429} üzerinden doğuya, Redridge'e git ya da {area:69}'a uç. {npc:6966}, kasabanın güneyindeki {area:69} iskelelerinden birinde bir sandığın üstünde duruyor; işle birlikte sana {item:5060} verir ({area:69}'daki {npc:3090} daha fazlasını satar). Bu aletler çantanda yoksa {spell:1804} çalışmaz.",

	-- Step 8: Alther's Mill
	-- {quest:2282} Alther's Mill · {area:69} Lakeshire · {object:121264} Lucius's Lockbox
	["{quest:2282} stands east of {area:69}, up off the road; Blackrock orcs roam near it. Inside, the Practice Lockboxes come back almost at once: pick them until {object:121264} opens for you (about 25 Lockpicking). Your Lockpicking cap rises 5 per level, so a low character may stall. Some boxes are trapped (a frost trap, for one); the skill still goes up. On Forever level 20 spiders wander near the boxes: clear them first or bring a friend. The lockbox always holds the token and is back two seconds after use. Practise on while it still gives skill: the next class quest needs about 75."] = "{quest:2282}, {area:69}'ın doğusunda, yoldan biraz yukarıda duruyor; yakınında Blackrock orc'ları dolaşır. İçeride Practice Lockbox'lar neredeyse anında yeniden belirir: {object:121264} senin için açılana kadar onları aç (yaklaşık 25 Lockpicking). Lockpicking üst sınırın her seviyede 5 artar, bu yüzden düşük seviyeli bir karakter takılıp kalabilir. Bazı kutular tuzaklıdır (örneğin bir buz tuzağı); beceri yine de artar. Forever'da kutuların yakınında 20. seviye örümcekler dolaşır: önce onları temizle ya da bir arkadaş getir. Kilitli kutuda her zaman jeton bulunur ve kullanıldıktan iki saniye sonra geri gelir. Beceri kazandırdığı sürece çalışmaya devam et: bir sonraki sınıf görevi yaklaşık 75 ister.",

	-- Step 9: Back to Lucius
	-- {npc:6966} Lucius
	["Back to {npc:6966}"] = "{npc:6966}'a dön",
}
