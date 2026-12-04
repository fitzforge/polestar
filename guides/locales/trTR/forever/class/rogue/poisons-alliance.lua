-- Turkish (trTR): the guide forever/class/rogue/poisons-alliance (forever/class/rogue/poisons-alliance.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Poisons (Alliance)"] = "Poisons (Alliance)",
	-- {item:7676} Thistle Tea
	["Forever teaches Poisons through this chain, not the trainer; the {item:7676} recipe comes with it."] = "Forever'da Poisons'ı eğitmen değil bu zincir öğretir; {item:7676} tarifi de onunla gelir.",

	-- Step 1: Mathias and the Defias
	-- {npc:332} Master Mathias Shaw · {object:2100} Old Town · {npc:7024} Agent Kearnen · {zone:1436} Westfall
	["At 20 {npc:332}, upstairs in the SI:7 building in {object:2100}, sends you to {npc:7024} in {zone:1436}. This chain is how you learn Poisons on Forever, so do not skip it."] = "20. seviyede {object:2100}'daki SI:7 binasının üst katındaki {npc:332}, seni {zone:1436}'daki {npc:7024}'e gönderir. Forever'da Poisons'ı bu zincirle öğrenirsin, o yüzden atlama.",

	-- Step 2: Agent Kearnen
	-- {npc:7053} Klaven Mortwake · {zone:1436} Westfall · {zone:1431} Duskwood · {item:8046} Kearnen's Journal
	-- was: ["Kearnen hides stealthed against the west side of a big tree with two small trees in front of it, just north of {npc:7053}'s Defias tower in the far east of {zone:1436}, by the {zone:1431} border. Read {item:8046} for the tower's layout if you like."] = "Kearnen versteckt sich getarnt an der Westseite eines großen Baums mit zwei kleinen Bäumen davor, nördlich des Defias-Turms von {npc:7053} im äußersten Osten von {zone:1436}, an der Grenze zu {zone:1431}. Lies {item:8046} für den Grundriss des Turms, wenn du magst."
	["Kearnen hides stealthed against the west side of a big tree with two small trees in front of it, just north of {npc:7053}'s Defias tower in the far east of {zone:1436}, by the {zone:1431} border. {item:8046} describes the tower's layout."] = "Kearnen, {zone:1436}'ın en doğusunda, {zone:1431} sınırının yanında, {npc:7053}'in Defias kulesinin hemen kuzeyinde, önünde iki küçük ağaç olan büyük bir ağacın batı tarafına yaslanmış, gizlenmiş bekliyor. {item:8046} kulenin planını anlatır.",

	-- Step 3: Klaven's Tower, with a group
	-- {quest:2359} Klaven's Tower
	["{quest:2359}, with a group"] = "{quest:2359}, grupla",
	-- {npc:7053} Klaven Mortwake · {npc:7051} Malformed Defias Drone · {spell:921} Pick Pocket · {object:123214} Duskwood Chest · {spell:9810} Touch of Zanzil
	-- plural, as words: Defias Tower Patrollers = {npc:7052} Defias Tower Patroller
	["{npc:7053} on the top floor is a level 26 elite: easier at 24 or with a friend. Get the key first: the {npc:7051} (level 23, the spiky-haired one trailing yellow sparkles) walks a loop around the tower; stealth up and {spell:921} it from behind. Then up the tower past the Defias Tower Patrollers (23) and Sentries (24) to the {object:123214} beside Klaven's desk (it needs 80 Lockpicking). Opening it poisons you with the {spell:9810}, which stops your stealth for a while."] = "En üst kattaki {npc:7053} 26. seviye elit: 24. seviyede ya da bir arkadaşla daha kolay. Önce anahtarı al: {npc:7051} (23. seviye, arkasında sarı kıvılcımlar bırakan diken saçlı olan) kulenin etrafında tur atar; gizlen ve arkasından {spell:921} uygula. Sonra Defias Tower Patroller'ları (23) ve Sentry'leri (24) geçerek kuleye çık ve Klaven'ın masasının yanındaki {object:123214}'e git (80 Lockpicking ister). Sandığı açmak seni {spell:9810} ile zehirler; bu da bir süre gizlenmeni (stealth) engeller.",
	-- {spell:921} Pick Pocket · {npc:7051} Malformed Defias Drone · {item:7923} Defias Tower Key
	["{spell:921} the {npc:7051} for the {item:7923}"] = "{spell:921} ile {npc:7051}'dan {item:7923} al",
	-- {item:7908} Klaven Mortwake's Journal · {object:123214} Duskwood Chest
	["{item:7908}: the {object:123214}, top floor"] = "{item:7908}: en üst kattaki {object:123214}",

	-- Step 4: Klaven's Tower, solo
	-- {quest:2359} Klaven's Tower
	["{quest:2359}, solo"] = "{quest:2359}, tek başına",
	-- {npc:7051} Malformed Defias Drone · {spell:921} Pick Pocket · {spell:2983} Sprint · {npc:7053} Klaven Mortwake · {object:123214} Duskwood Chest · {area:97} Alther's Mill · {spell:9810} Touch of Zanzil
	-- plural, as words: Defias Drones = {npc:7050} Defias Drone · Defias Tower Patrollers = {npc:7052} Defias Tower Patroller
	["Get the key first. The {npc:7051} (level 23, not elite) starts at the tower entrance and walks a loop around the outside; it is the spiky-haired one trailing yellow sparkles. Stealth up and {spell:921} it from behind: it always has the key. It hits hard: if stealth breaks, {spell:2983} away. Watch for the pair of Defias Drones that also patrol. Then sneak up the tower. Defias Tower Patrollers (23) and Sentries (24) guard the floors; an Ambush with a dagger kills them outright if you would rather clear them. {npc:7053}, a level 26 elite, waits on the top floor: Sap him, or bring a friend. The {object:123214} beside his desk needs 80 Lockpicking (practise on the boxes at {area:97} in Redridge first). A trick: while the Sentries are away, jump from the chair to the lamp to the bookshelf above the chest, step out of stealth and open the chest from there. Opening it poisons you with the {spell:9810}, which stops your stealth for a while and lets the drone see you; that is why the key comes first. Then get out."] = "Önce anahtarı al. {npc:7051} (23. seviye, elit değil) kule girişinden başlar ve dışarıda kulenin etrafında tur atar; arkasında sarı kıvılcımlar bırakan diken saçlı olan o. Gizlen ve arkasından {spell:921} uygula: anahtar her zaman onda. Sert vurur: stealth bozulursa {spell:2983} ile uzaklaş. Ayrıca devriye gezen iki Defias Drone'a dikkat et. Sonra gizlice kuleye çık. Katları Defias Tower Patroller'lar (23) ve Sentry'ler (24) korur; temizlemeyi tercih edersen hançerle yapılan bir Ambush onları anında öldürür. 26. seviye elit {npc:7053} en üst katta bekliyor: ona Sap uygula ya da bir arkadaş getir. Masasının yanındaki {object:123214} 80 Lockpicking ister (önce Redridge'de, {area:97}'deki kutularda çalış). Bir hile: Sentry'ler uzaktayken sandalyeden lambaya, oradan sandığın üstündeki kitaplığa zıpla, stealth'ten çık ve sandığı oradan aç. Sandığı açmak seni {spell:9810} ile zehirler; bu bir süre gizlenmeni engeller ve drone'un seni görmesine yol açar; anahtarın önce gelmesinin sebebi bu. Sonra oradan çık.",

	-- Step 5: Master Mathias Shaw
	-- {zone:1453} Stormwind · {item:7676} Thistle Tea · {spell:8681} Instant Poison · {item:2928} Dust of Decay · {item:3371} Empty Vial · {npc:1325} Jasper Fel · {npc:1326} Sloan McCoy · {object:2100} Old Town
	["Mathias Shaw is upstairs in SI:7, north through Elwynn in {zone:1453}. He teaches Poisons and gives the {item:7676} recipe. Poisons are made, not bought: each batch of {spell:8681} takes a {item:2928} and an {item:3371}, which {npc:1325} and {npc:1326} sell in {object:2100} next to SI:7. A poison from the Poisons window then goes on the weapon."] = "Mathias Shaw, Elwynn'in kuzeyindeki {zone:1453} şehrinde, SI:7'nin üst katında. Sana Poisons'ı öğretir ve {item:7676} tarifini verir. Zehirler satın alınmaz, üretilir: her {spell:8681} partisi bir {item:2928} ve bir {item:3371} ister; bunları {object:2100}'da, SI:7'nin yanında {npc:1325} ve {npc:1326} satar. Ardından Poisons penceresinden bir zehri silahına sürersin.",
	-- {npc:332} Master Mathias Shaw
	["{npc:332}: Poisons"] = "{npc:332}: Poisons",

	-- Step 6: Doc Mixilpixil
	-- {quest:2607} The Touch of Zanzil · {npc:7207} Doc Mixilpixil · {npc:1325} Jasper Fel
	["{quest:2607} still sits on you. {npc:7207} works in the cellar of the SI:7 building: the stairs down are under the stairs to the upper floor, behind {npc:1325}. Target him and type /lay (nothing after it) to be examined, then wait. If he does nothing, abandon the quest, take it again and wait until he asks you to lie down."] = "{quest:2607} hâlâ üzerinde. {npc:7207}, SI:7 binasının mahzeninde çalışıyor: aşağı inen merdivenler, üst kata çıkan merdivenlerin altında, {npc:1325}'in arkasında. Muayene edilmek için onu hedef al ve /lay yaz (arkasına bir şey ekleme), sonra bekle. Hiçbir şey yapmazsa görevi iptal et, yeniden al ve sana uzanmanı söyleyene kadar bekle.",
	["/lay with the Doc targeted"] = "Doc'u hedef alıp /lay yaz",

	-- Step 7: The cure's ingredients
	["The cure's ingredients"] = "İlacın malzemeleri",
	-- {zone:1453} Stormwind · {item:3421} Simple Wildflowers · {npc:1303} Felicia Gump · {object:2096} Trade District · {item:3372} Leaded Vial · {npc:1257} Keldric Boucher · {npc:1325} Jasper Fel · {item:4371} Bronze Tube · {item:8431} Spool of Light Chartreuse Silk Thread · {object:2177} The Finest Thread · {item:6452} Anti-Venom · {skill:129} First Aid · {spell:526} Cure Poison · {spell:9810} Touch of Zanzil
	["All four are in {zone:1453}. {item:3421}: Bernard or {npc:1303}'s flower shop by the {object:2096} canal. A {item:3372}: many general goods and alchemy vendors ({npc:1257}, {npc:1325} and others). A {item:4371}: the Auction House in the {object:2096}; the engineering suppliers keep only one and are nearly always sold out, and an engineer can make one. The {item:8431} lies on the floor beside the left end of the counter in {object:2177}, the tailor's shop on the canals; you can only pick it up with this quest. If you skip the cure, an {item:6452} ({skill:129}) or a druid's {spell:526} also clears the {spell:9810}."] = "Dördü de {zone:1453}'de. {item:3421}: Bernard ya da {object:2096} kanalının yanındaki {npc:1303}'ın çiçekçisi. {item:3372}: birçok genel eşya ve Alchemy satıcısı ({npc:1257}, {npc:1325} ve diğerleri). {item:4371}: {object:2096}'teki Auction House; Engineering malzeme satıcılarında yalnızca bir tane bulunur ve neredeyse her zaman tükenmiştir, bir Engineering ustası da üretebilir. {item:8431}, kanallardaki terzi dükkânı {object:2177}'de, tezgâhın sol ucunun yanında yerde duruyor; onu yalnızca bu görevle alabilirsin. İlacı atlarsan bir {item:6452} ({skill:129}) ya da bir Druid'in {spell:526} büyüsü de {spell:9810}'i temizler.",
	-- {item:4371} Bronze Tube
	["{item:4371}: the Auction House"] = "{item:4371}: Auction House",

	-- Step 8: Back to Doc Mixilpixil
	-- {npc:7207} Doc Mixilpixil
	["Back to {npc:7207}"] = "{npc:7207}'e dön",
}
