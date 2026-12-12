-- Turkish (trTR): the guide forever/horde/02-the-barrens (forever/horde/02-the-barrens.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Razor Hill
	-- {zone:1454} Orgrimmar · {zone:1411} Durotar · {area:814} Southfury River · {area:362} Razor Hill · {npc:3336} Takrin Pathseeker · {npc:3142} Orgnil Soulscar
	["Leave {zone:1454} by the main gate and follow the road south through {zone:1411}. Before it turns west to the {area:814} bridge, step east into {area:362}: {npc:3336} stands on the west side of town, {npc:3142} in the middle."] = "{zone:1454}'ın ana kapısından çık ve {zone:1411} içinden güneye giden yolu izle. Yol {area:814} köprüsüne doğru batıya dönmeden önce doğuya sapıp {area:362} kasabasına gir: {npc:3336} kasabanın batı tarafında, {npc:3142} ortasında durur.",
	-- {npc:3336} Takrin Pathseeker · {npc:3337} Kargal Battlescar · {area:379} Far Watch Post
	["{npc:3336}: {npc:3337} at {area:379}, on the way"] = "{npc:3336}: yol üstünde, {area:379} karakolundaki {npc:3337}",

	-- Step 2: Orgnil Soulscar
	-- {npc:3142} Orgnil Soulscar · {area:362} Razor Hill
	["{npc:3142} stands in the middle of {area:362}."] = "{npc:3142}, {area:362} kasabasının ortasında durur.",
	-- {npc:3142} Orgnil Soulscar · {quest:99051} Threat from Below · {zone:1411} Durotar
	["{npc:3142}: {quest:99051}, from {zone:1411}'s naga beach"] = "{npc:3142}: {quest:99051}, {zone:1411}'ın naga sahilinden",

	-- Step 4: Uzzek
	-- {npc:5810} Uzzek · {area:379} Far Watch Post · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth
	["{npc:5810} stands at {area:379} with {npc:3337} and {quest:809}."] = "{npc:5810}, {area:379} karakolunda {npc:3337} ve {quest:809} ile birlikte durur.",

	-- Step 5: Far Watch Post
	-- {area:814} Southfury River · {area:379} Far Watch Post · {zone:1413} The Barrens · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth · {npc:5810} Uzzek · {quest:924} The Demon Seed · {item:4986} Flawed Power Stone · {object:3525} Altar of Fire
	["Back west to the road and over the {area:814} bridge: {area:379} sits just above it on the {zone:1413} side. {npc:3337}, {quest:809} and {npc:5810} stand together. Orcs and Trolls: after taking {quest:924} from {quest:809}, grab a {item:4986} beside him (30-minute timer) for the {object:3525} north of the Crossroads."] = "",
	-- {quest:809} Ak'Zeloth · {npc:3337} Kargal Battlescar · {npc:3216} Neeru Fireblade · {zone:1454} Orgrimmar
	["{quest:809}, beside {npc:3337}: from {npc:3216} in {zone:1454}"] = "{quest:809}, {npc:3337}'ın yanında: {zone:1454}'daki {npc:3216}'den",
	-- {quest:809} Ak'Zeloth · {item:4986} Flawed Power Stone
	["{quest:809}: grab a {item:4986} beside him"] = "",

	-- Step 6: Far Watch Post
	-- {zone:1454} Orgrimmar · {zone:1411} Durotar · {area:814} Southfury River · {npc:5810} Uzzek · {area:379} Far Watch Post
	["Leave {zone:1454} by the main gate and follow the road south through {zone:1411}, then west over the {area:814} bridge: {npc:5810} stands at {area:379} just above it, on the road to the Crossroads."] = "{zone:1454}'ın ana kapısından çık ve {zone:1411} içinden güneye giden yolu izle, sonra batıya, {area:814} köprüsünün üzerinden geç: {npc:5810}, köprünün hemen yukarısında, Crossroads yolundaki {area:379} karakolunda durur.",

	-- Step 7: Far Watch Post
	-- {npc:5810} Uzzek · {area:379} Far Watch Post · {area:814} Southfury River
	["{npc:5810} stands at {area:379}, just above the {area:814} bridge."] = "{npc:5810}, {area:814} köprüsünün hemen yukarısındaki {area:379} karakolunda durur.",

	-- Step 8: The Crossroads
	-- {area:379} Far Watch Post · {npc:3489} Zargh · {npc:3338} Sergra Darkthorn · {npc:3464} Gazrog · {npc:3615} Devrak · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger
	["You arrive from {area:379}. {npc:3489} and {npc:3338} stand by the inn, Helbrim and {npc:3464} by the north gate; {npc:3615}, {npc:3429} and {npc:3449} on the tower platform."] = "{area:379} tarafından gelirsin. {npc:3489} ve {npc:3338} hanın yanında, Helbrim ve {npc:3464} kuzey kapısının yanında; {npc:3615}, {npc:3429} ve {npc:3449} kule platformunda durur.",
	-- {npc:3390} Apothecary Helbrim · {quest:1358} Sample for Helbrim
	["{npc:3390}: {quest:1358}, from Zinge"] = "{npc:3390}: {quest:1358}, Zinge'den",
	-- {npc:3615} Devrak
	["{npc:3615}, on the tower"] = "{npc:3615}, kulede",
	-- {npc:3449} Darsok Swiftdagger · {area:383} Dry Hills
	["{npc:3449}: the harpies come later, in the {area:383}"] = "{npc:3449}: harpiler daha sonra, {area:383} tepelerinde",

	-- Step 9: Thork
	-- {npc:3429} Thork
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:3429}'s supply crates lie in the Razormane camp's north-east, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:3429}'un erzak sandıkları, Razormane kampının kuzeydoğusunda, Flesheaters ve Berserkers (18-19, elit) arasındadır: 3 kişilik bir grup gerekir. Yalnızsan atla.",
	-- {npc:3429} Thork
	["{npc:3429}, on the tower"] = "{npc:3429}, kulede",

	-- Step 10: The Demon Seed
	-- {area:384} Dreadmist Peak · {item:4986} Flawed Power Stone · {object:3525} Altar of Fire · {object:3524} Demon Seed
	["Head north from the Crossroads up onto {area:384} while your {item:4986} is active: fight through the Burning Blade cultists (10-14) to the {object:3525} at the top and destroy the {object:3524}."] = "",
	-- {object:3525} Altar of Fire · {area:384} Dreadmist Peak
	["{object:3525}, on {area:384}"] = "",

	-- Step 11: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze · {area:392} Ratchet
	["{npc:5878} camps beside the road east toward {area:392}."] = "{npc:5878}, {area:392}'e doğru doğuya giden yolun kenarında kamp kurmuştur.",

	-- Step 12: Razormane camp
	["Razormane camp"] = "Razormane kampı",
	-- {object:58369} Stolen Iron Chest · {item:5026} Fire Tar
	["The Razormane camp lies east of the Crossroads. Warriors: the {object:58369} stands in the camp. Shamans: the quilboar drop the {item:5026}.\nCareful: The chest stands next to a broken wagon, guarded by a pair of Razormanes, including hunters that can pull more quilboar into the fight."] = "Razormane kampı Crossroads'un doğusundadır. Warrior'lar: {object:58369} kamptadır. Shaman'lar: quilboar'lar {item:5026} düşürür.\nDikkat: Sandık kırık bir arabanın yanındadır ve onu iki Razormane korur; aralarındaki avcılar dövüşe başka quilboar'ları da çekebilir.",

	-- Step 13: Razormane camp: Thork's quilboar
	-- {npc:3429} Thork
	["Razormane camp: {npc:3429}'s quilboar"] = "Razormane kampı: {npc:3429}'un quilboar'ları",
	-- {npc:3429} Thork
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["While you are in the camp: {npc:3429}'s Water Seekers and Thornweavers in its western half, the Hunters in the middle, and, if you took his supplies with a group, the supply crates at its eastern end.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "Kamptayken: {npc:3429}'un istediği Water Seekers ve Thornweavers batı yarısında, Hunters ortada ve erzak görevini bir grupla aldıysan erzak sandıkları doğu ucunda.\nDikkat: Razormane Flesheaters ve Berserkers (18-19) elittir; kampın kuzeydoğusunda, erzak sandıklarının yanında dururlar: quilboar'ları onlardan uzağa tek tek çek.",

	-- Step 14: Thork's supply crates
	-- {npc:3429} Thork
	["{npc:3429}'s supply crates"] = "{npc:3429}'un erzak sandıkları",
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["With your group: the supply crates sit at the camp's eastern end. Careful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand beside the crates."] = "Grubunla: erzak sandıkları kampın doğu ucundadır. Dikkat: Razormane Flesheaters ve Berserkers (18-19) elittir; sandıkların yanında dururlar.",

	-- Step 15: Far Watch Post: The Demon Seed
	-- {quest:924} The Demon Seed · {npc:3521} Ak'Zeloth · {area:379} Far Watch Post
	["Just east of the Razormane camp, hand {quest:924} back to {npc:3521} at {area:379}."] = "",

	-- Step 17: Telf Joolam
	-- {npc:5900} Telf Joolam · {item:6636} Fire Sapta · {npc:5893} Minor Manifestation of Fire · {item:6655} Glowing Ember
	["{npc:5900}'s shrine is back east over the bridge and up the trail, and he makes {item:6636} from the tar and pouch. The Sapta shows the {npc:5893} by the brazier next to him, and its {item:6655} goes into the brazier."] = "{npc:5900}'ın tapınağı doğuda, köprünün karşısında ve patikanın yukarısında; katran ve keseden {item:6636} yapar. Sapta, onun yanındaki mangalın başında {npc:5893}'i görünür kılar; onun düşürdüğü {item:6655} de mangala konur.",

	-- Step 19: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {npc:2523} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:5907}: {npc:2523}, your {item:5176} and the {item:263412}"] = "{npc:5907}: {npc:2523}, kendi {item:5176}'in ve {item:263412}",

	-- Step 21: The Crossroads
	-- {area:380} The Crossroads · {npc:3338} Sergra Darkthorn · {npc:3464} Gazrog · {npc:3615} Devrak · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger · {npc:3448} Tonga Runetotem
	["{area:380} is your base for this guide. Everyone you need stands within a few steps of the inn: {npc:3338} by the inn, Helbrim and {npc:3464} by the north gate, then up the tower to {npc:3615}, the wind rider master, {npc:3429} and {npc:3449}, and {npc:3448} at the south gate on the way out."] = "{area:380} bu rehberdeki üssündür. İhtiyacın olan herkes hana birkaç adım mesafededir: hanın yanında {npc:3338}, kuzey kapısının yanında Helbrim ve {npc:3464}, sonra kuleye çıkıp uçuş ustası (wind rider ustası) {npc:3615}, {npc:3429} ve {npc:3449}, çıkışta da güney kapısında {npc:3448}.",
	-- {quest:860} Sergra Darkthorn · {quest:842} Crossroads Conscription · {area:379} Far Watch Post
	["{quest:860}: {quest:842}, from {area:379}"] = "{quest:860}: {quest:842}, {area:379} karakolundan",
	-- {npc:3429} Thork
	["{npc:3429}, at the top of the tower"] = "{npc:3429}, kulenin tepesinde",

	-- Step 23: Raptor Heads as you go
	-- plural, as words: Raptor Heads = {item:5062} Raptor Head
	["Raptor Heads as you go"] = "Yolda giderken Raptor Heads",
	-- plural, as words: Sunscale Screechers = {npc:3255} Sunscale Screecher
	["Sunscale raptors roam the plains north and east of the Crossroads, and about three in four drop a head: kill the ones you pass on the way. Careful: Sunscale Screechers call nearby allies within 30 yd once below 30% health."] = "Sunscale raptor'ları Crossroads'un kuzeyindeki ve doğusundaki ovalarda dolaşır ve yaklaşık dörtte üçü bir kafa düşürür: yolda karşına çıkanları öldür. Dikkat: Sunscale Screechers canları %30'un altına inince 30 yarda içindeki müttefiklerini çağırır.",

	-- Step 24: Plainstrider Beaks as you go
	-- plural, as words: Plainstrider Beaks = {item:5087} Plainstrider Beak
	["Plainstrider Beaks as you go"] = "Yolda giderken Plainstrider Beaks",
	-- {zone:1413} The Barrens
	["Plainstriders roam the plains all over the {zone:1413}, and about one in four drops a beak: kill the ones you pass on the way."] = "Plainstrider'lar {zone:1413} bölgesinin her yanındaki ovalarda dolaşır ve yaklaşık dörtte biri bir gaga düşürür: yolda karşına çıkanları öldür.",

	-- Step 25: Razormane camp
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates (with a group only) sit at its eastern end.\nPlainstriders here count toward the beaks.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "Kampta batı yarısını Water Seekers ve Thornweavers, ortayı Hunters tutar; erzak sandıkları (yalnızca grupla) doğu ucundadır.\nBuradaki Plainstrider'lar da gagalar için sayılır.\nDikkat: Razormane Flesheaters ve Berserkers (18-19) elittir; kampın kuzeydoğusunda, erzak sandıklarının yanında dururlar: quilboar'ları onlardan uzağa tek tek çek.",

	-- Step 27: Finish the Plainstrider Beaks
	-- plural, as words: Plainstrider Beaks = {item:5087} Plainstrider Beak
	["Finish the Plainstrider Beaks"] = "Plainstrider Beaks toplamayı bitir",
	["Still short of seven? Plainstriders are thickest on the plains north of the Crossroads, along the road north."] = "Hâlâ yedi taneye ulaşmadın mı? Plainstrider'lar en çok Crossroads'un kuzeyindeki ovalarda, kuzeye giden yol boyunca bulunur.",

	-- Step 30: Thork
	-- {npc:3438} Kreenig Snarlsnout
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:3438} and the Geomancers and Defenders of The Disruption Ends stand in the camp's eastern half, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:3438} ile The Disruption Ends görevinin Geomancers ve Defenders'ı, kampın doğu yarısında, Flesheaters ve Berserkers (18-19, elit) arasında durur: 3 kişilik bir grup gerekir. Yalnızsan atla.",

	-- Step 31: The Zhevra
	-- {area:392} Ratchet
	-- plural, as words: Zhevra Runners = {npc:3242} Zhevra Runner
	["Zhevra Runners graze along the road east toward {area:392}: take their hooves on the way out."] = "Zhevra Runners, {area:392}'e doğru doğuya giden yol boyunca otlar: çıkarken toynaklarını al.",

	-- Step 32: Ratchet
	-- {area:392} Ratchet · {npc:3391} Gazlowe · {npc:7161} Wrenix the Wretched · {npc:3442} Sputtervalve · {npc:16227} Bragok · {npc:3446} Mebok Mizzyrix · {quest:1492} Wharfmaster Dizzywig
	["Follow the road south-east to {area:392} on the coast: {npc:3391} and {npc:7161} at the north end of town, {npc:3442} and {npc:16227}, {npc:3446} and the WANTED poster, then {quest:1492} on the dock on the way out south."] = "Güneydoğuya, kıyıdaki {area:392}'e giden yolu izle: kasabanın kuzey ucunda {npc:3391} ve {npc:7161}, sonra {npc:3442} ve {npc:16227}, {npc:3446} ve WANTED ilanı, güneye çıkarken de iskelede {quest:1492}.",
	-- {npc:3391} Gazlowe
	["{npc:3391}, upstairs"] = "{npc:3391}, üst katta",
	-- {npc:3442} Sputtervalve · {area:382} Sludge Fen
	["{npc:3442}: the console is in the {area:382}, later"] = "{npc:3442}: konsol {area:382} bataklığında, daha sonra",
	-- {npc:16227} Bragok · {npc:3442} Sputtervalve
	["{npc:16227}, beside {npc:3442}"] = "{npc:16227}, {npc:3442}'ın yanında",
	-- {npc:3446} Mebok Mizzyrix · {area:392} Ratchet
	["{npc:3446}, beside the WANTED poster: the Sunscale raptors come on the next {area:392} stop, at 18"] = "{npc:3446}, WANTED ilanının yanında: Sunscale raptor'ları bir sonraki {area:392} durağında, 18. seviyede gelir",
	-- {npc:3467} Baron Longshore · {area:392} Ratchet
	["The WANTED poster: {npc:3467} comes on the next {area:392} stop too"] = "WANTED ilanı: {npc:3467} da bir sonraki {area:392} durağında gelir",
	-- {quest:1492} Wharfmaster Dizzywig
	["{quest:1492}, on the dock"] = "{quest:1492}, iskelede",
	-- {quest:1492} Wharfmaster Dizzywig · {area:381} Boulder Lode Mine
	["{quest:1492}: the emerald comes from the {area:381}, later"] = "{quest:1492}: zümrüt daha sonra {area:381} madeninden gelir",
	-- {npc:3446} Mebok Mizzyrix · {quest:865} Raptor Horns · {npc:3467} Baron Longshore · {area:392} Ratchet
	["Keep {npc:3446}'s {quest:865} and {npc:3467} for the next {area:392} stop, at 18: Scytheclaws you meet on the plains before then drop the horns too."] = "{npc:3446}'in {quest:865} görevini ve {npc:3467} görevini 18. seviyedeki bir sonraki {area:392} durağına bırak: o zamana kadar ovalarda karşılaştığın Scytheclaws da boynuz düşürür.",

	-- Step 33: The Barrens: kill these as you meet them
	-- {zone:1413} The Barrens
	["{zone:1413}: kill these as you meet them"] = "{zone:1413}: karşılaştıkça bunları öldür",
	-- {area:392} Ratchet · {npc:3467} Baron Longshore
	["The pirates camp on the beach south of {area:392}: the piles of complicated parts lie in the sand among them. {npc:3467} (16) stands at the camp's southern end: leave him for the next {area:392} stop."] = "Korsanlar {area:392}'in güneyindeki sahilde kamp kurar: karmaşık parça yığınları aralarında, kumun üstündedir. {npc:3467} (16) kampın güney ucunda durur: onu bir sonraki {area:392} durağına bırak.",

	-- Step 34: Ratchet
	-- {npc:3391} Gazlowe · {area:392} Ratchet
	["{npc:3391}: the crates lie at the south end of the beach camp, on the next {area:392} stop at 18"] = "{npc:3391}: sandıklar sahil kampının güney ucunda; 18. seviyedeki bir sonraki {area:392} durağında",

	-- Step 35: Fly to Crossroads
	["Fly to Crossroads"] = "Crossroads'a uç",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392} uçuş ustası",

	-- Step 37: Gur'ak
	-- {npc:267310} Gur'ak · {quest:97003} Chol'aruk the Ravener · {npc:267307} Chol'aruk · {area:1699} Thorn Hill · {npc:3438} Kreenig Snarlsnout
	["{npc:267310} stands on the north-east side of the Crossroads. {quest:97003} is a group quest: {npc:267307} is a level 20 elite boar in the Razormane's {area:1699} cave, east of the town, where the route goes back for {npc:3438} later."] = "{npc:267310}, Crossroads'un kuzeydoğu tarafında durur. {quest:97003} bir grup görevidir: {npc:267307}, kasabanın doğusunda, Razormane'lerin {area:1699} mağarasında bulunan 20. seviye elit bir yaban domuzudur; rota daha sonra {npc:3438} için oraya geri döner.",

	-- Step 38: Regthar Deathgate
	-- {npc:3389} Regthar Deathgate
	["West to {npc:3389}'s watch post on the Kolkar border."] = "Batıya, Kolkar sınırındaki {npc:3389}'in gözetleme noktasına git.",

	-- Step 39: The Barrens: kill these as you meet them
	-- {npc:3389} Regthar Deathgate · {npc:3394} Barak Kodobane · {quest:4021} Counterattack! · {npc:9456} Warlord Krom'zar
	-- plural, as words: Laden Mushrooms = {object:3640} Laden Mushroom · Kolkar Invaders = {npc:9524} Kolkar Invader
	["The pools lie just north of {npc:3389}. Walk into the water to explore them; the Laden Mushrooms for Helbrim grow around them. Kill every Kolkar you pass for bracers. {npc:3394} stands in the Kolkar camp west of the pools.\nCareful: the Kolkar stand in packs around their camp west of the pools, and the Stormers cast from range: pull them one at a time from the edge. When anyone starts {npc:3389}'s {quest:4021}, Kolkar Invaders (16-17) and {npc:9456} (20, elite) charge his watch post: keep away from it until the attack is over."] = "Gölcükler {npc:3389}'in hemen kuzeyindedir. Keşfetmek için suya gir; Helbrim için Laden Mushrooms çevrelerinde yetişir. Bilezikler için karşına çıkan her Kolkar'ı öldür. {npc:3394}, gölcüklerin batısındaki Kolkar kampında durur.\nDikkat: Kolkar'lar gölcüklerin batısındaki kamplarının çevresinde gruplar hâlinde durur ve Stormers uzaktan büyü yapar: onları kenardan tek tek çek. Biri {npc:3389}'in {quest:4021} görevini başlattığında Kolkar Invaders (16-17) ve {npc:9456} (20, elit) gözetleme noktasına hücum eder: saldırı bitene kadar oradan uzak dur.",

	-- Step 40: Regthar Deathgate
	-- {npc:3389} Regthar Deathgate · {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis
	["{npc:3389}: {npc:3395} comes out when you kill the Kolkar at the {area:388}, later"] = "{npc:3389}: {npc:3395}, daha sonra {area:388} vahasındaki Kolkar'ları öldürdüğünde ortaya çıkar",

	-- Step 41: Dry Hills
	-- {area:383} Dry Hills · {npc:3389} Regthar Deathgate
	-- plural, as words: Savannah Prowlers = {npc:3425} Savannah Prowler · Witchwing Ambushers = {npc:3279} Witchwing Ambusher
	["West to the {area:383}. Any Witchwing harpy drops a talon: keep to the eastern slopes, where the Witchwing Harpies and Roguefeathers (14-15) nest; the Slayers and Windcallers (16-17) hold the western hills. Savannah Prowlers hunt the plains between {npc:3389} and the hills: take their claws on the way.\nCareful: There are 2 Witchwing Ambushers (level 17-18). They stay stealthed with Sneak while out of combat."] = "Batıya, {area:383} tepelerine git. Her Witchwing harpisi bir pençe (talon) düşürür: Witchwing Harpies ve Roguefeathers'ın (14-15) yuvalandığı doğu yamaçlarında kal; batı tepelerini Slayers ve Windcallers (16-17) tutar. Savannah Prowlers, {npc:3389} ile tepeler arasındaki ovalarda avlanır: yolda pençelerini (claw) al.\nDikkat: 2 Witchwing Ambusher (17-18. seviye) var. Savaş dışındayken Sneak ile gizli kalırlar.",

	-- Step 42: Samophlange
	-- {object:4141} Control Console · {area:382} Sludge Fen · {item:5089} Console Key · {npc:3471} Tinkerer Sniggles
	["The {object:4141} stands at the Venture Co. research site west of the {area:382}. Close the three valves around the drill, use the console again, then take the {item:5089} from {npc:3471} beside it.\nCareful: Several guards stand within aggro range of the valves, respawn in under about 3 minutes, and run at low health to bring back help; nearby mobs also join if you use a valve while they are close."] = "{object:4141}, {area:382} bataklığının batısındaki Venture Co. araştırma alanında durur. Matkabın çevresindeki üç vanayı kapat, konsolu yeniden kullan, sonra yanındaki {npc:3471}'dan {item:5089} al.\nDikkat: Vanaların aggro menzilinde birkaç muhafız durur; yaklaşık 3 dakikadan kısa sürede yeniden doğarlar ve canları azalınca yardım getirmeye kaçarlar. Yakındayken bir vanayı kullanırsan çevredeki yaratıklar da dövüşe katılır.",
	["Inside"] = "İçeride",
	-- {npc:3442} Sputtervalve · {area:392} Ratchet
	["{npc:3442} in {area:392}: on the next {area:392} stop"] = "{area:392}'teki {npc:3442}: bir sonraki {area:392} durağında",

	-- Step 43: The Disruption Ends
	-- {npc:3438} Kreenig Snarlsnout · {npc:267307} Chol'aruk · {area:1699} Thorn Hill
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["Back to the Razormane camp. Geomancers and Defenders hold its eastern half; {npc:3438} walks among them. Careful: Razormane Flesheaters and Berserkers (18-19) are elites in the camp's north-east, near {npc:3438} and the supply crates, and {npc:267307} (20, elite) lies in the cave under {area:1699} beside them: pull {npc:3438} and the quilboar away from them one at a time, and leave the cave alone unless you are in a group."] = "Razormane kampına dön. Doğu yarısını Geomancers ve Defenders tutar; {npc:3438} aralarında dolaşır. Dikkat: Razormane Flesheaters ve Berserkers (18-19), kampın kuzeydoğusunda, {npc:3438} ve erzak sandıklarının yakınında bulunan elitlerdir; {npc:267307} (20, elit) de onların yanında, {area:1699} altındaki mağaradadır: {npc:3438} ve quilboar'ları onlardan uzağa tek tek çek ve grupta değilsen mağaraya bulaşma.",

	-- Step 44: Chol'aruk
	-- {npc:267307} Chol'aruk · {area:1699} Thorn Hill
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:267307} (level 20 elite) needs a group of 3 and sits deep in the cave under {area:1699}, past the Razormane Flesheaters and Berserkers (18-19, elite). Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:267307} (20. seviye elit) 3 kişilik bir grup ister ve Razormane Flesheaters ve Berserkers'ın (18-19, elit) ötesinde, {area:1699} altındaki mağaranın derinliklerinde bekler. Yalnızsan atla.",

	-- Step 45: The Crossroads
	-- {npc:3338} Sergra Darkthorn · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger · {npc:3432} Mankrik · {npc:3448} Tonga Runetotem · {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis · {area:383} Dry Hills · {quest:853} Apothecary Zamah · {zone:1456} Thunder Bluff
	["{npc:3338} by the inn first, then Helbrim by the north gate, {npc:3429} and {npc:3449} on the tower platform, {npc:3432} by the inn, and {npc:3448} at the south gate last. His seed test waits for the {npc:3395} pass at the {area:388}: go straight on north-west to the {area:383}. After the spores Helbrim offers {quest:853}, a delivery to {zone:1456} within 45 minutes: this route doesn't go there, so leave it (Druids take it on the next Crossroads stop, right before their flight to {zone:1456})."] = "Önce hanın yanındaki {npc:3338}, sonra kuzey kapısının yanındaki Helbrim, kule platformundaki {npc:3429} ve {npc:3449}, hanın yanındaki {npc:3432} ve en son güney kapısındaki {npc:3448}. Tonga'nın tohum denemesi {area:388} vahasındaki {npc:3395} turunu bekler: doğruca kuzeybatıya, {area:383} tepelerine git. Sporlardan sonra Helbrim, 45 dakika içinde {zone:1456}'a yapılacak bir teslimat olan {quest:853} görevini verir: bu rota oraya gitmez, o yüzden alma (Druid'ler bunu bir sonraki Crossroads durağında, {zone:1456}'a uçmadan hemen önce alır).",
	-- {npc:3432} Mankrik
	["{npc:3432}: his wife lies at the north edge of the Bristleback camps, later"] = "{npc:3432}: karısı Bristleback kamplarının kuzey kenarında yatıyor, daha sonra",
	-- {npc:3448} Tonga Runetotem · {area:388} Stagnant Oasis · {npc:3395} Verog the Dervish
	["{npc:3448}: the bubbling fissure at the {area:388}, on the {npc:3395} pass"] = "{npc:3448}: {area:388} vahasındaki fokurdayan yarık, {npc:3395} turunda",

	-- Step 48: Harpy Lieutenants
	-- {area:383} Dry Hills
	-- plural, as words: Witchwing Slayers = {npc:3278} Witchwing Slayer
	["North-west to the {area:383}: the Witchwing Slayers hold their western end; they wear the rings.\nCareful: Some stealthed harpy ambushers wait in the area and stay hidden until you get close. A level 19 elite harpy also patrols there."] = "Kuzeybatıya, {area:383} tepelerine: batı ucunu Witchwing Slayers tutar; yüzükler onlardadır.\nDikkat: Bölgede gizlenmiş bazı harpi pusucuları bekler ve sen yaklaşana kadar saklı kalır. Orada 19. seviye elit bir harpi de devriye gezer.",

	-- Step 50: Vrang Wildgore
	-- {quest:881} Echeyakee · {npc:3682} Vrang Wildgore
	["East from the keg toward {quest:881}: {npc:3682} camps below the hills, and his errands lie in the plains beside his camp."] = "Fıçıdan doğuya, {quest:881} yönüne: {npc:3682} tepelerin altında kamp kurmuştur ve verdiği görevlerin hedefleri kampının yanındaki ovalardadır.",

	-- Step 51: Savannah lions
	["Savannah lions"] = "Savannah aslanları",
	-- {npc:3682} Vrang Wildgore
	-- plural, as words: Savannah Patriarchs = {npc:3241} Savannah Patriarch · Sprung Traps = {object:640104} Sprung Trap
	["Savannah Patriarchs roam the plains east of {npc:3682}'s camp, and the Sprung Traps lie among them."] = "Savannah Patriarchs, {npc:3682}'un kampının doğusundaki ovalarda dolaşır; Sprung Traps de onların arasındadır.",

	-- Step 52: Vrang Wildgore
	-- {npc:261366} Walton · {npc:3682} Vrang Wildgore · {area:383} Dry Hills · {npc:3452} Serena Bloodfeather
	["{npc:261366}, the hermit on the ridge behind {npc:3682}: on the next {area:383} visit, with {npc:3452}"] = "{npc:3682}'un arkasındaki sırtta yaşayan münzevi {npc:261366}: bir sonraki {area:383} ziyaretinde, {npc:3452} ile birlikte",

	-- Step 53: Echeyakee
	-- {quest:881} Echeyakee
	["South-east on the way back to the Crossroads: {quest:881}, a white lion, prowls the plains north of the Razormane camp.\nCareful: Savannah Huntresses roam around the lair. They respawn quickly and often join the fight alongside {quest:881}, so clear them out before you blow the horn.\nSunscale raptors here count toward the heads."] = "Crossroads'a dönerken güneydoğuda: beyaz bir aslan olan {quest:881}, Razormane kampının kuzeyindeki ovalarda dolaşır.\nDikkat: İnin çevresinde Savannah Huntresses dolaşır. Çabuk yeniden doğarlar ve çoğu zaman {quest:881} ile birlikte dövüşe katılırlar, bu yüzden boruyu çalmadan önce onları temizle.\nBuradaki Sunscale raptor'ları da kafalar için sayılır.",

	-- Step 54: Finish the Raptor Heads
	-- plural, as words: Raptor Heads = {item:5062} Raptor Head
	["Finish the Raptor Heads"] = "Raptor Heads toplamayı bitir",
	-- {quest:881} Echeyakee
	-- plural, as words: Sunscale Screechers = {npc:3255} Sunscale Screecher
	["Still short of twelve? Sunscale Screechers are thickest on the open plains just north of {quest:881}'s lair: finish there, then head back south-west to the Crossroads, keeping west of the Razormane camp."] = "Hâlâ on iki taneye ulaşmadın mı? Sunscale Screechers en çok {quest:881}'nin ininin hemen kuzeyindeki açık ovalarda bulunur: orada bitir, sonra Razormane kampının batısında kalarak güneybatıya, Crossroads'a dön.",

	-- Step 55: The Crossroads
	-- {npc:3464} Gazrog · {npc:3338} Sergra Darkthorn · {npc:3449} Darsok Swiftdagger · {npc:3429} Thork
	["In from the north gate: {npc:3464} first, {npc:3338} by the inn, then up to {npc:3449} and {npc:3429} on the tower platform, where the flight master stands."] = "Kuzey kapısından gir: önce {npc:3464}, hanın yanında {npc:3338}, sonra uçuş ustasının da durduğu kule platformuna, {npc:3449} ve {npc:3429}'a çık.",
	-- {npc:3464} Gazrog · {quest:3281} Stolen Silver · {area:385} Northwatch Hold
	["{npc:3464}: the {quest:3281}, in a raptor nest north-west of {area:385}"] = "{npc:3464}: {quest:3281}, {area:385} kalesinin kuzeybatısındaki bir raptor yuvasında",
	-- {npc:3390} Apothecary Helbrim · {zone:1456} Thunder Bluff
	["{npc:3390}: 45 minutes, for Zamah on the {zone:1456} step next"] = "{npc:3390}: 45 dakika; sıradaki {zone:1456} adımında Zamah için",
	-- {npc:3338} Sergra Darkthorn
	["{npc:3338}: the raptor nests south of the Crossroads"] = "{npc:3338}: Crossroads'un güneyindeki raptor yuvaları",
	-- {npc:3449} Darsok Swiftdagger · {quest:876} Serena Bloodfeather · {area:383} Dry Hills
	["{npc:3449}, on the tower: {quest:876} leads the harpies in the {area:383}"] = "{npc:3449}, kulede: {area:383} tepelerindeki harpilere {quest:876} önderlik eder",
	-- {npc:3429} Thork · {area:1703} Mor'shan Rampart
	["{npc:3429}, on the tower, from level 17. Keep it: Kadrak at the {area:1703}, next guide"] = "{npc:3429}, kulede, 17. seviyeden itibaren. Elinde tut: sonraki rehberde {area:1703} surundaki Kadrak",

	-- Step 56: Thunder Bluff
	-- {area:1638} Thunder Bluff · {quest:853} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["Fly from the Crossroads to {area:1638}. {quest:853} waits in the {area:2197}, the cave under {area:1640}: hand in the spores there first, while their time runs. Then {npc:3033} trains you on {area:1639}."] = "Crossroads'tan {area:1638}'a uç. {quest:853}, {area:1640} altındaki mağara olan {area:2197} içinde bekler: süre dolmadan önce sporları orada teslim et. Sonra {npc:3033} seni {area:1639} üzerinde eğitir.",
	-- {quest:853} Apothecary Zamah · {area:2197} Pools of Vision
	["{quest:853}, in the {area:2197}"] = "{quest:853}, {area:2197} içinde",

	-- Step 57: Moonglade
	-- {spell:18960} Teleport: Moonglade
	["Cast {spell:18960}"] = "{spell:18960} büyüsünü kullan",

	-- Step 58: Trial of the Lake
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {area:656} Lake Elune'ara · {area:2362} Shrine of Remulos · {npc:11799} Tajarri · {quest:28} Trial of the Lake
	-- plural, as words: Shrine Baubles = {item:15877} Shrine Bauble
	["{npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart. The Shrine Baubles lie on the bed of {area:656} and fade within minutes: swim one straight to the {area:2362} on the north-west shore, use it there and speak to {npc:11799}. {quest:28} runs on a timer: no teleport or Hearthstone until {npc:11799} has it."] = "{npc:11802}, {area:2361}'daki binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez. Shrine Baubles, {area:656} gölünün dibinde durur ve birkaç dakika içinde kaybolur: birini alıp doğruca kuzeybatı kıyısındaki {area:2362} tapınağına yüz, orada kullan ve {npc:11799} ile konuş. {quest:28} süreli bir görevdir: {npc:11799} onu alana kadar ışınlanma ya da Hearthstone yok.",
	-- {quest:6127} The Principal Source · {area:384} Dreadmist Peak
	["{quest:6127}: {area:384}, next guide"] = "{quest:6127}: {area:384}, sonraki rehberde",
	-- {item:15877} Shrine Bauble · {object:177785} Bauble Container
	["{item:15877}, from a {object:177785} in the lake"] = "{item:15877}, göldeki bir {object:177785}'dan",
	-- {area:2362} Shrine of Remulos · {npc:11799} Tajarri
	["At the {area:2362} terrace, beside {npc:11799}"] = "",
	-- {npc:11799} Tajarri · {area:2362} Shrine of Remulos
	["{npc:11799}, at the {area:2362}"] = "{npc:11799}, {area:2362} tapınağında",
	-- {quest:30} Trial of the Sea Lion · {area:382} Sludge Fen · {area:287} Hillsbrad
	["{quest:30}, carried: one half pendant in the {area:382} in this guide, the other underwater off Silverpine on the way to {area:287} at 21; the pendant is handed in after {area:287}"] = "{quest:30}, devam ediyor: kolyenin bir yarısı bu rehberde {area:382} bataklığında, diğeri 21. seviyede {area:287} yolunda Silverpine açıklarında su altında; kolye {area:287} sonrasında teslim edilir",
	-- {npc:11798} Bunthen Plainswind · {area:2361} Nighthaven
	["{npc:11798} in {area:2361} flies druids there"] = "{area:2361}'daki {npc:11798} Druid'leri oraya uçurur",

	-- Step 59: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "{area:392}'e uç",
	-- {zone:1456} Thunder Bluff · {area:392} Ratchet
	["Fly from {zone:1456} straight on to {area:392}."] = "{zone:1456}'tan doğruca {area:392}'e uç.",

	-- Step 60: Fly to Ratchet
	["Crossroads flight master"] = "Crossroads uçuş ustası",

	-- Step 61: Ratchet
	["WANTED poster"] = "WANTED ilanı",

	-- Step 62: Mebok Mizzyrix
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix · {quest:1491} Smart Drinks
	["For your {area:718} run: {npc:3446}'s next errand, {quest:1491}."] = "{area:718} zindan turun için: {npc:3446}'in sıradaki görevi, {quest:1491}.",

	-- Step 63: Ratchet
	-- {npc:3292} Brewmaster Drohn · {npc:3682} Vrang Wildgore · {area:378} Camp Taurajo
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["{npc:3292}: tusks and kidneys below {npc:3682}'s camp, horn from Stormsnouts near {area:378}"] = "",

	-- Step 64: Ratchet
	-- {npc:3442} Sputtervalve · {quest:1483} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442}: keep it, {quest:1483} is on the {area:1076} in Stonetalon, at the end of this guide"] = "{npc:3442}: elinde tut, {quest:1483} bu rehberin sonunda Stonetalon'daki {area:1076} patikasında",
	-- {npc:3442} Sputtervalve · {npc:9316} Wenikee Boltbucket · {area:382} Sludge Fen
	["{npc:3442}: {npc:9316} stands on the road north of the Crossroads, on the way to the {area:382}"] = "{npc:3442}: {npc:9316}, {area:382} bataklığına giderken Crossroads'un kuzeyindeki yolda durur",

	-- Step 65: Bruuz
	-- {npc:209797} Bruuz
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:209797} (level 20 elite) needs a group of 2. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:209797} (20. seviye elit) 2 kişilik bir grup ister. Yalnızsan atla.",

	-- Step 66: Ratchet
	-- {npc:3391} Gazlowe
	["{npc:3391} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:3391} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 67: Raptor nests
	["Raptor nests"] = "Raptor yuvaları",
	-- {item:5165} Sunscale Feather
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["Sunscale Scytheclaws guard the three nests. Most Sunscale raptors drop a {item:5165}, and each nest takes one."] = "Üç yuvayı Sunscale Scytheclaw'lar korur. Sunscale raptor'ların çoğu bir {item:5165} düşürür ve her yuva bir tane ister.",

	-- Step 68: Raptor Grounds: kill these as you meet them
	-- {area:1697} Raptor Grounds
	["{area:1697}: kill these as you meet them"] = "{area:1697}: karşılaştıkça bunları öldür",
	-- {area:1697} Raptor Grounds · {npc:3446} Mebok Mizzyrix · {area:392} Ratchet · {npc:3682} Vrang Wildgore · {area:385} Northwatch Hold
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["Sunscale Scytheclaws hunt the plains around the {area:1697}; they drop the horns. {npc:3446} takes them back in {area:392}; any still missing come with {npc:3682}'s hills later.\nSouth-east toward the coast: the stolen silver lies in a raptor nest north-west of {area:385}."] = "Sunscale Scytheclaws, {area:1697} çevresindeki ovalarda avlanır; boynuzları onlar düşürür. {npc:3446} onları {area:392}'te alır; eksik kalanları daha sonra {npc:3682}'un tepelerinde tamamlarsın.\nGüneydoğuya, kıyıya doğru: çalınan gümüş {area:385} kalesinin kuzeybatısındaki bir raptor yuvasındadır.",

	-- Step 69: Stolen Booty
	-- {npc:3467} Baron Longshore
	["East to the beach, at the south end of the pirate camp: the crate of boots and the fragile crate with the lens sit there, and {npc:3467} (16) stands beside them."] = "Doğuya, sahile, korsan kampının güney ucuna: çizme sandığı ve merceğin bulunduğu kırılgan sandık oradadır, {npc:3467} (16) da yanlarında durur.",

	-- Step 70: Ratchet
	-- {area:392} Ratchet
	["Back north along the beach to {area:392}."] = "Sahil boyunca kuzeye, {area:392}'e dön.",
	-- {npc:3446} Mebok Mizzyrix
	["{npc:3446}, beside the WANTED poster"] = "{npc:3446}, WANTED ilanının yanında",

	-- Step 75: Dreadmist Peak
	-- {npc:3490} Hula'mahi · {npc:3448} Tonga Runetotem · {item:2449} Earthroot
	["{npc:3490} beside {npc:3448} sells {item:2449}, three at a time until he restocks."] = "{npc:3448}'in yanındaki {npc:3490}, {item:2449} satar; stoğunu yenileyene kadar bir seferde üç tane.",
	-- {item:2449} Earthroot · {npc:3490} Hula'mahi
	["{item:2449} from {npc:3490}; herbalists pick it on the plains"] = "{item:2449}, {npc:3490}'den; Herbalism bilenler ovalarda toplar",

	-- Step 76: Kolkar camp
	["Kolkar camp"] = "Kolkar kampı",
	-- {npc:3389} Regthar Deathgate · {item:2449} Earthroot
	-- plural, as words: Lost Barrens Kodos = {npc:3234} Lost Barrens Kodo
	["Lost Barrens Kodos roam the plains around the Kolkar camp north-west of {npc:3389}; herbalists pick {item:2449} there too."] = "Lost Barrens Kodos, {npc:3389}'in kuzeybatısındaki Kolkar kampının çevresindeki ovalarda dolaşır; Herbalism bilenler orada {item:2449} da toplar.",

	-- Step 77: Wenikee Boltbucket
	-- {area:382} Sludge Fen · {npc:9316} Wenikee Boltbucket
	["North along the road from the Crossroads toward the {area:382}: {npc:9316} stands at her camp beside the road."] = "",

	-- Step 78: Ignition
	-- {npc:3439} Wizzlecrank's Shredder · {area:382} Sludge Fen · {npc:3445} Supervisor Lugwizzle
	["{npc:3439} stands inside the Venture Co. camp in the {area:382}; {npc:3445} carries the key."] = "{npc:3439}, {area:382} bataklığındaki Venture Co. kampının içinde durur; anahtarı {npc:3445} taşır.",

	-- Step 79: Strange Lockbox
	-- {object:177794} Strange Lockbox · {area:382} Sludge Fen · {item:15883} Half Pendant of Aquatic Agility · {quest:30} Trial of the Sea Lion
	["The {object:177794} lies at the north edge of the {area:382}, by the Venture Co. tower. It holds the {item:15883} for {quest:30}."] = "{object:177794}, {area:382} bataklığının kuzey kenarında, Venture Co. kulesinin yanındadır. İçinde {quest:30} için {item:15883} bulunur.",

	-- Step 80: The Escape
	-- {npc:3442} Sputtervalve · {area:392} Ratchet
	["Wizzlecrank drives his shredder out of the camp: stay with him and kill whatever attacks him. {npc:3442} takes it in {area:392}.\nCareful: The route leads west and climbs a ramp. Once you reach the top, two Venture Company mobs ambush you."] = "Wizzlecrank shredder'ını kamptan dışarı sürer: yanında kal ve ona saldıran her şeyi öldür. Görevi {area:392}'te {npc:3442} alır.\nDikkat: Yol batıya gider ve bir rampayı tırmanır. Tepeye varınca iki Venture Company yaratığı seni pusuya düşürür.",

	-- Step 81: Nugget Slugs
	-- {area:382} Sludge Fen
	["The tool buckets with the slugs lie around the Venture Co. drill site in the {area:382}."] = "İçinde slug'lar olan alet kovaları {area:382} bataklığındaki Venture Co. sondaj alanının çevresindedir.",

	-- Step 82: Boulder Lode Mine
	-- {item:5097} Cats Eye Emerald
	-- plural, as words: Venture Co. Overseers = {npc:3286} Venture Co. Overseer
	["The Venture Co. Overseers and Enforcers at the mine in the north-east corner of the zone drop the {item:5097}."] = "Bölgenin kuzeydoğu köşesindeki madende bulunan Venture Co. Overseers ve Enforcers {item:5097} düşürür.",

	-- Step 83: Wenikee Boltbucket
	-- {npc:9316} Wenikee Boltbucket · {area:383} Dry Hills · {npc:261366} Walton · {quest:876} Serena Bloodfeather
	["West from the mine to {npc:9316}'s camp, then west toward the {area:383} for {npc:261366} and {quest:876}."] = "",
	-- {quest:3923} Rilli Greasygob · {zone:1454} Orgrimmar · {object:172958} Valley of Honor
	["Keep it: {quest:3923} is in {zone:1454}'s {object:172958}, on the {zone:1454} trip at 20"] = "Elinde tut: {quest:3923}, {zone:1454}'ın {object:172958} kesimindedir; 20. seviyedeki {zone:1454} gezisinde",

	-- Step 84: Chen's Empty Keg: lions and plainstriders
	-- {quest:821} Chen's Empty Keg
	["{quest:821}: lions and plainstriders"] = "",
	-- {npc:9316} Wenikee Boltbucket · {area:383} Dry Hills
	-- plural, as words: Savannah Prowlers = {npc:3425} Savannah Prowler · Ornery Plainstriders = {npc:3245} Ornery Plainstrider
	["Savannah Prowlers (14-15) and Ornery Plainstriders (16-17) roam the plains west of {npc:9316} on the way to the {area:383}: gather the tusks and kidneys here."] = "",

	-- Step 85: Walton
	-- {npc:261366} Walton · {npc:3682} Vrang Wildgore
	["{npc:261366}, the hermit, stands on the ridge behind {npc:3682}'s camp."] = "Münzevi {npc:261366}, {npc:3682}'un kampının arkasındaki sırtta durur.",

	-- Step 86: Trouble in the Valley
	-- {npc:262119} Corporal Adamore · {npc:261366} Walton
	["{npc:262119} and his marines hold the wrecked caravan south of {npc:261366}. The marines are linked: pulling one calls the rest. Pull from the edge and run; they leash short, so you can thin the camp one at a time before tackling the Corporal."] = "{npc:262119} ve deniz piyadeleri, {npc:261366}'ın güneyindeki harap kervanı tutar. Deniz piyadeleri birbirine bağlıdır: birini çekmek diğerlerini de çağırır. Kenardan çek ve kaç; seni çok uzağa kovalamazlar, bu yüzden Corporal'a saldırmadan önce kampı tek tek seyreltebilirsin.",

	-- Step 87: Walton
	-- {npc:261366} Walton · {npc:261367} Terry Longdrink · {area:21} Kul Tiras
	["Assist {npc:261366}: stay by him when {npc:261367} and the {area:21} marines come up the ridge"] = "{npc:261366}'a yardım et: {npc:261367} ve {area:21} deniz piyadeleri sırta çıktığında yanında kal",

	-- Step 88: The Barrens: kill these as you meet them
	-- {area:383} Dry Hills · {npc:261366} Walton · {quest:876} Serena Bloodfeather
	-- was: ["North to the {area:383}: {quest:876} leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "Kuzeye, {area:383} tepelerine: batıdaki tepelerde Witchwing harpilerine {quest:876} önderlik eder.\nDikkat: İçeri giden yol, gizlenmiş Harpy Ambushers'ın ve devriye gezen elit bir harpinin yanından geçer."
	["West along the {area:383} ridge from {npc:261366}: {quest:876} (level 20) leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "",
	-- {quest:865} Raptor Horns · {npc:3682} Vrang Wildgore
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["{quest:865}, if still open: Sunscale Scytheclaws prowl among the lions below {npc:3682}'s camp"] = "{quest:865}, hâlâ açıksa: Sunscale Scytheclaws, {npc:3682}'un kampının aşağısında aslanların arasında dolaşır",

	-- Step 89: the Crossroads
	["the Crossroads"] = "Crossroads",
	-- {npc:3449} Darsok Swiftdagger · {npc:3448} Tonga Runetotem
	["South down the road to the Crossroads: {npc:3449} stands on the tower platform, {npc:3448} at the south gate."] = "Yol boyunca güneye, Crossroads'a: {npc:3449} kule platformunda, {npc:3448} güney kapısında durur.",
	-- {item:15826} Curative Animal Salve
	["He gives you the {item:15826}"] = "Sana {item:15826} verir",

	-- Step 90: Verog the Dervish
	-- {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis
	["{npc:3395} doesn't wander on his own: he comes out when you kill the Kolkar centaurs at the {area:388}."] = "{npc:3395} kendi başına dolaşmaz: {area:388} vahasındaki Kolkar centaur'larını öldürdüğünde ortaya çıkar.",
	["Underwater"] = "Su altında",
	-- {npc:12296} Sickly Gazelle · {item:15826} Curative Animal Salve
	["{npc:12296}: use the {item:15826} on them; they roam the plains all around the Crossroads"] = "{npc:12296}: üzerlerinde {item:15826} kullan; Crossroads'un her yanındaki ovalarda dolaşırlar",
	-- {npc:12296} Sickly Gazelle
	["Cure {npc:12296}"] = "{npc:12296}'leri iyileştir",

	-- Step 91: Bristleback camps
	["Bristleback camps"] = "Bristleback kampları",
	-- {area:378} Camp Taurajo · {area:458} Gold Road · {npc:3432} Mankrik · {npc:3430} Mangletooth · {quest:883} Lakota'mani
	["The Bristleback quilboar camps spread over the plains north of {area:378}, either side of the {area:458}. {npc:3432}'s wife lies at their north edge, on your way south. Leave the quilboar for now: {npc:3430} in {area:378} wants the same camps cleared. {quest:883}, a grey kodo (level 22), sometimes wanders here: his hoof starts a quest. Leave him alone below level 21."] = "Bristleback quilboar kampları {area:378}'nun kuzeyindeki ovalara, {area:458} yolunun iki yanına yayılır. {npc:3432}'in karısı, güneye giderken yolunun üstünde, kampların kuzey kenarında yatar. Quilboar'ları şimdilik bırak: {area:378}'daki {npc:3430} aynı kampların temizlenmesini istiyor. Gri bir kodo olan {quest:883} (22. seviye) bazen burada dolaşır: toynağı bir görev başlatır. 21. seviyenin altındaysan ona bulaşma.",

	-- Step 92: Camp Taurajo
	-- {area:458} Gold Road · {area:378} Camp Taurajo
	["Follow the {area:458} south to {area:378}."] = "{area:458} yolunu güneye, {area:378}'ya kadar izle.",
	-- {npc:3430} Mangletooth
	["{npc:3430}, in the cage"] = "{npc:3430}, kafeste",

	-- Step 93: Bramblescar
	-- {npc:3432} Mankrik · {npc:3430} Mangletooth · {item:5075} Blood Shard
	["Back north into the Bristleback camps. Any Bristleback can drop a tusk for {npc:3432}, so collect them while you kill these for {npc:3430}. Keep one {item:5075}."] = "Kuzeye, Bristleback kamplarına geri dön. Her Bristleback {npc:3432} için bir diş düşürebilir, bu yüzden {npc:3430} için bunları öldürürken dişleri de topla. Bir {item:5075} sakla.",

	-- Step 96: Chen's Empty Keg: Stormsnouts
	-- {quest:821} Chen's Empty Keg
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["{quest:821}: Stormsnouts"] = "",
	-- {area:1700} Agama'gor · {area:378} Camp Taurajo · {item:4895} Thunder Lizard Horn
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["Stormsnouts (18-19) roam the plains just west of {area:1700} and north of {area:378}: kill them for the {item:4895} on the way back north to the Crossroads."] = "",

	-- Step 97: The Crossroads
	-- {area:458} Gold Road · {npc:3448} Tonga Runetotem · {npc:3432} Mankrik · {npc:3428} Korran · {item:5075} Blood Shard · {npc:3430} Mangletooth · {area:378} Camp Taurajo
	["North up the {area:458} to the Crossroads: {npc:3448} at the south gate, {npc:3432} by the inn, {npc:3428} west of the north gate. Keep the {item:5075}: {npc:3430} takes it on the next stop in {area:378}."] = "{area:458} yolundan kuzeye, Crossroads'a: güney kapısında {npc:3448}, hanın yanında {npc:3432}, kuzey kapısının batısında {npc:3428}. {item:5075}'ı sakla: {area:378}'daki bir sonraki durakta {npc:3430} onu alır.",
	-- {npc:3448} Tonga Runetotem · {area:387} Lushwater Oasis · {npc:3396} Hezrul Bloodmark · {zone:1454} Orgrimmar
	-- plural, as words: Oasis Snapjaws = {npc:3461} Oasis Snapjaw
	["{npc:3448}: the Oasis Snapjaws at {area:387}, with {npc:3396} after the {zone:1454} trip"] = "{npc:3448}: {area:387} vahasındaki Oasis Snapjaws, {zone:1454} gezisinden sonra {npc:3396} ile birlikte",
	-- {npc:3432} Mankrik · {quest:95774} Her Name Is Olgra · {quest:4921} Lost in Battle
	["{npc:3432} offers {quest:95774} once {quest:4921} is handed in"] = "{npc:3432}, {quest:4921} teslim edildikten sonra {quest:95774} görevini verir",
	-- {npc:3428} Korran · {quest:868} Egg Hunt · {zone:1413} The Barrens
	["{npc:3428}'s {quest:868} waits for this guide's last Crossroads stop: its eggs come on the next {zone:1413} guide's walk south, at about 25."] = "{npc:3428}'ın {quest:868} görevi bu rehberin son Crossroads durağını bekler: yumurtaları, bir sonraki {zone:1413} rehberinin güneye yürüyüşünde, yaklaşık 25. seviyede gelir.",

	-- Step 98: Ishamuhale
	-- {area:392} Ratchet · {quest:882} Ishamuhale · {item:10338} Fresh Zhevra Carcass · {object:147538} Dead Tree
	-- was: ["{quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, then use it at the {object:147538} north-west of {area:392}, north of the road to the Crossroads, and be ready when he arrives."] = "Büyük bir Sunscale raptor'u olan {quest:882}, yalnızca taze bir leşe gelir: bir zhevra'dan {item:10338} topla, sonra onu {area:392}'in kuzeybatısında, Crossroads yolunun kuzeyindeki {object:147538} yanında kullan ve geldiğinde hazır ol."
	["Head east from the Crossroads toward {area:392}. {quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, lay it at the {object:147538} north-west of {area:392}, north of the road, and be ready when he arrives."] = "",
	-- {item:10338} Fresh Zhevra Carcass
	-- plural, as words: Zhevra Chargers = {npc:3426} Zhevra Charger
	["{item:10338}, from any zhevra; Zhevra Chargers graze around the tree"] = "{item:10338}, herhangi bir zhevra'dan; ağacın çevresinde Zhevra Chargers otlar",
	-- {object:147538} Dead Tree · {quest:882} Ishamuhale
	["At the {object:147538}: summons {quest:882}"] = "{object:147538} yanında: {quest:882} raptorunu çağırır",

	-- Step 99: Ratchet
	-- {npc:3446} Mebok Mizzyrix · {object:19541} Deepmoss Eggs · {area:1076} Webwinder Path
	["{npc:3446}: {object:19541} along the {area:1076} at the end of this guide"] = "",

	-- Step 100: Brewmaster Drohn
	-- {npc:3292} Brewmaster Drohn · {area:392} Ratchet · {zone:1413} The Barrens
	["{npc:3292} stands beside the inn in {area:392}. Keep his next keg errand for the southern {zone:1413} in the next {zone:1413} guide."] = "",
	-- {npc:3292} Brewmaster Drohn · {item:4896} Kodo Liver · {item:4897} Thunderhawk Saliva Gland · {zone:1413} The Barrens
	-- plural, as words: Lightning Glands = {item:4898} Lightning Gland
	["{npc:3292}: Lightning Glands, {item:4896} and {item:4897} in southern {zone:1413}, next {zone:1413} guide"] = "",

	-- Step 101: Northwatch Hold: kill these as you meet them
	-- {area:385} Northwatch Hold
	["{area:385}: kill these as you meet them"] = "{area:385}: karşılaştıkça bunları öldür",
	-- {area:385} Northwatch Hold · {npc:3393} Captain Fairmount
	-- plural, as words: Theramore Marines = {npc:3385} Theramore Marine
	["South along the beach past the pirate camp to {area:385}, on the coast. The Theramore Marines and Preservers (15-16) drop the medals; {npc:3393} (20) and the two cannoneers (19) stand in the keep and on its walls.\nCareful: Each named target is linked to a healer and guards, and Fairmount has three extra marines with her. Killing the healer first makes the fight easier."] = "Sahil boyunca güneye, korsan kampını geçerek kıyıdaki {area:385} kalesine git. Theramore Marines ve Preservers (15-16) madalyaları düşürür; {npc:3393} (20) ve iki topçu (19) kalede ve surlarında durur.\nDikkat: Her isimli hedef bir şifacıya ve muhafızlara bağlıdır, Fairmount'un yanında da üç ek deniz piyadesi vardır. Önce şifacıyı öldürmek dövüşü kolaylaştırır.",
	["On the top floor"] = "En üst katta",
	["Upstairs"] = "Üst kat",

	-- Step 102: Free From the Hold
	-- {npc:3465} Gilthares Firebough · {area:392} Ratchet
	["{npc:3465} is chained inside the hold. Talk to him to start the escort and stay close: Theramore soldiers attack on the way out. He walks you back to {area:392}."] = "{npc:3465} kalenin içinde zincirlidir. Eskort görevini başlatmak için onunla konuş ve yakınında kal: çıkarken Theramore askerleri saldırır. Seninle birlikte {area:392}'e kadar yürür.",

	-- Step 105: Ratchet: Wailing Caverns quests
	-- {area:392} Ratchet · {area:718} Wailing Caverns
	["{area:392}: {area:718} quests"] = "{area:392}: {area:718} görevleri",
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix · {npc:3665} Crane Operator Bigglefuzz · {npc:3396} Hezrul Bloodmark
	["Your {area:718} quests, if you have not taken them yet: {npc:3446} beside the WANTED poster, {npc:3665} on the dock by the flight master. The run is later in this guide, after {npc:3396}."] = "Henüz almadıysan {area:718} görevlerin: WANTED ilanının yanında {npc:3446}, iskelede uçuş ustasının yanında {npc:3665}. Zindan turu bu rehberde daha sonra, {npc:3396}'tan sonra gelir.",

	-- Step 106: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",
	-- {area:1637} Orgrimmar · {npc:16227} Bragok · {area:392} Ratchet
	["Train your level 20 ranks in {area:1637} now: fly from {npc:16227} in {area:392}, then hearth back to the Crossroads."] = "",

	-- Step 107: Orgrimmar
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom
	["{npc:3354} is in the {object:172958}, {npc:5892} in the {object:172957}."] = "{npc:3354} {object:172958}'da, {npc:5892} {object:172957}'dadır.",

	-- Step 108: Valley of Honor
	-- {quest:3923} Rilli Greasygob · {object:172958} Valley of Honor
	["{quest:3923} stands by the {object:172958}'s water, east of the Drag."] = "{quest:3923}, Drag'in doğusunda, {object:172958}'daki suyun yanında durur.",

	-- Step 109: Shenthul
	-- {quest:2458} Deep Cover · {npc:7233} Taskmaster Fizzule · {area:382} Sludge Fen
	["{quest:2458}: {npc:7233}, by the {area:382} on the next guide's walk north"] = "{quest:2458}: {npc:7233}, bir sonraki rehberin kuzeye yürüyüşünde {area:382} bataklığının yanında",

	-- Step 110: Orgrimmar class quests
	-- {zone:1454} Orgrimmar
	["{zone:1454} class quests"] = "{zone:1454} sınıf görevleri",
	-- {npc:6018} Ur'kyo · {object:172961} Valley of Spirits
	["{npc:6018} stands in the {object:172961} on the city's west side."] = "{npc:6018}, şehrin batı tarafındaki {object:172961}'te durur.",

	-- Step 111: Gan'rul Bloodeye
	-- {object:172960} Cleft of Shadow · {object:172982} Valley of Strength
	["The {object:172960} is the canyon under the {object:172982}."] = "{object:172960}, {object:172982}'in altındaki kanyondur.",
	-- {npc:5909} Cazul
	["{npc:5909}, a few steps away"] = "{npc:5909}, birkaç adım ötede",

	-- Step 112: Ur'kyo
	-- {npc:6018} Ur'kyo · {object:172961} Valley of Spirits
	["{npc:6018} stands in the {object:172961}, on the city's west side."] = "{npc:6018}, {object:172961}'te, şehrin batı tarafında durur.",
	-- {npc:6018} Ur'kyo · {npc:4606} Aelthalyste · {zone:1458} Undercity
	["{npc:6018}: {npc:4606} in the {zone:1458}, two guides on"] = "{npc:6018}: {zone:1458}'deki {npc:4606}, iki rehber sonra",

	-- Step 114: Thunder Bluff
	-- {npc:246344} Alodan the Hopeful · {area:1638} Thunder Bluff · {zone:1454} Orgrimmar · {area:378} Camp Taurajo · {zone:1412} Mulgore · {npc:2995} Tal
	["Train your level 20 ranks: {npc:246344} teaches Paladins in {area:1638}; {zone:1454} has no Paladin trainer. You have no flight path there yet: fly to {area:378}, head west through {zone:1412} and up a lift, and take the flight path from {npc:2995} on the central rise."] = "20. seviye rank'lerini öğren: {area:1638}'ta Paladin'leri {npc:246344} eğitir; {zone:1454}'da Paladin eğitmeni yoktur. Oraya henüz uçuş noktan yok: {area:378}'ya uç, {zone:1412} üzerinden batıya git, bir asansörle yukarı çık ve ortadaki tepede {npc:2995}'dan uçuş noktasını al.",

	-- Step 116: The Great Cat Spirit
	-- {area:392} Ratchet · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:499} Cat Form · {spell:526} Cure Poison · {zone:1450} Moonglade · {npc:11798} Bunthen Plainswind
	-- was: ["Fly from the Crossroads to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and on to {area:392}."] = "Crossroads'tan {area:1638}'a uç ve 20. seviye rank'lerini öğren: {npc:3033} {area:1639} üzerindedir. Aynı gezide {zone:1450}'de {spell:499} ve {spell:526} gelir, sonra {npc:11798} seni buraya geri, oradan da {area:392}'e uçurur."
	["Fly from {area:392} to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and you hearth to the Crossroads."] = "",

	-- Step 117: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["Cast {spell:18960}. {npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart."] = "{spell:18960} kullan. {npc:11802}, {area:2361}'daki binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 119: Moonglade
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["{npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart."] = "{npc:11802}, {area:2361} içindeki binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 120: Moonglade
	-- {npc:11802} Dendrite Starblaze · {npc:3033} Turak Runetotem
	["{npc:11802}: the welcome from {npc:3033}"] = "{npc:11802}: {npc:3033}'den gelen karşılama",

	-- Step 121: The Stormrage Barrow Dens
	-- {area:2363} Stormrage Barrow Dens
	["The {area:2363}"] = "{area:2363}",
	-- {npc:11957} Great Cat Spirit · {npc:272054} Avatar of Saeyleenan · {item:280680} Relic of the Silent Shadow
	-- plural, as words: Territorial Terrans = {npc:230558} Territorial Terran
	["Tauren: the {npc:11957} waits on the southern hill above the bridge. Skyborne: the {npc:272054} stands south of the twin bridges. Then the dens east of the lake: leave your form, click the statue at the entrance for five minutes of stealth, keep clear of the spirits inside and take one of each relic; the {item:280680} lies at the foot of the white cat statue. Careful: the spirits are Territorial Terrans (level 60) that kill whoever they see: stay off their paths, and click the statue again before the stealth runs out."] = "Tauren: {npc:11957}, köprünün yukarısındaki güney tepede bekler. Skyborne: {npc:272054}, ikiz köprülerin güneyinde durur. Sonra gölün doğusundaki inler: formundan çık, beş dakikalık gizlilik için girişteki heykele tıkla, içerideki ruhlardan uzak dur ve her kalıntıdan birer tane al; {item:280680} beyaz kedi heykelinin dibindedir. Dikkat: ruhlar, gördükleri herkesi öldüren Territorial Terrans'tır (60. seviye): yollarından uzak dur ve gizlilik bitmeden heykele yeniden tıkla.",

	-- Step 124: Fly to Ratchet
	-- {area:392} Ratchet · {npc:5901} Islen Waterseer
	["Fly to {area:392} for {npc:5901} on the hill south of town, then hearth back to the Crossroads."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 125: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	-- was: ["{npc:5901} waits on the hill south of {area:392}, on your way north."] = "{npc:5901}, kuzeye giderken yolunun üstünde, {area:392}'in güneyindeki tepede bekler."
	["{npc:5901} waits on the hill south of {area:392}."] = "",

	-- Step 126: The Crossroads
	-- {area:392} Ratchet
	["Back to the Crossroads (use your hearthstone if it is ready, or fly from {area:392})."] = "",

	-- Step 127: Gazrog
	-- {npc:3464} Gazrog
	["{npc:3464}, by the Crossroads' north gate"] = "{npc:3464}, Crossroads'un kuzey kapısının yanında",

	-- Step 130: Ken'zigla
	-- {npc:4197} Ken'zigla · {area:2539} Malaka'jin · {npc:3389} Regthar Deathgate
	["{npc:4197} lives in {area:2539}, the troll village just inside Stonetalon at the end of the road west from {npc:3389}."] = "{npc:4197}, {npc:3389}'ten batıya giden yolun sonunda, Stonetalon'un hemen girişindeki troll köyü {area:2539}'de yaşar.",

	-- Step 131: To Regthar Deathgate
	-- {npc:3389} Regthar Deathgate
	["To {npc:3389}"] = "{npc:3389}'e git",

	-- Step 133: Hezrul Bloodmark
	-- {npc:3396} Hezrul Bloodmark · {area:387} Lushwater Oasis · {npc:3389} Regthar Deathgate · {npc:3448} Tonga Runetotem
	-- plural, as words: Oasis Snapjaws = {npc:3461} Oasis Snapjaw
	["{npc:3396} leads the Kolkar on the west shore of {area:387}, south of {npc:3389}. He walks that shore, from about 46,36 in the north to 46,42 in the south: if he isn't at the arrow, follow the shore until you meet him. Hand his head to {npc:3389} on your last Crossroads stop. Oasis Snapjaws crawl in the oasis' water there: their shells are for {npc:3448}."] = "{npc:3396}, {npc:3389}'in güneyinde, {area:387} vahasının batı kıyısındaki Kolkar'lara önderlik eder. O kıyıda, kuzeyde yaklaşık 46,36'dan güneyde 46,42'ye kadar yürür: okun gösterdiği yerde değilse onunla karşılaşana kadar kıyıyı izle. Kafasını son Crossroads durağında {npc:3389}'e teslim et. Orada vahanın suyunda Oasis Snapjaws sürünür: kabukları {npc:3448} için.",

	-- Step 134: Nalpak and Ebru
	-- {npc:5767} Nalpak · {npc:5768} Ebru
	["{npc:5767} and {npc:5768}"] = "{npc:5767} ve {npc:5768}",
	-- {area:718} Wailing Caverns · {npc:5767} Nalpak · {npc:5768} Ebru
	["For your {area:718} run: {npc:5767} and {npc:5768} stand in a hidden cave in the rocks above the entrance, at the north end of the oasis' west shore: climb up from the west side. Follow the arrow up."] = "{area:718} zindan turun için: {npc:5767} ve {npc:5768}, vahanın batı kıyısının kuzey ucunda, girişin yukarısındaki kayalıklarda gizli bir mağarada durur: batı tarafından tırman. Oku izleyerek yukarı çık.",

	-- Step 135: Wailing Caverns
	-- {area:718} Wailing Caverns · {npc:3396} Hezrul Bloodmark · {area:387} Lushwater Oasis · {npc:5767} Nalpak · {npc:3655} Mad Magglish · {item:5334} 99-Year-Old Port · {npc:5768} Ebru · {item:6464} Wailing Essence · {npc:3678} Disciple of Naralex · {npc:3654} Mutanus the Devourer · {item:10441} Glowing Shard · {area:392} Ratchet · {npc:8418} Falla Sagewind
	["{area:718} is a dungeon for a group of five, about levels 17 to 24, and a full run takes about an hour. Its mouth is just north of {npc:3396}'s shore, at the north end of {area:387}, under {npc:5767}'s cave.\nIn the caves before the portal: {npc:3655}, stealthed, with the {item:5334} (he moves between a few spots and comes back slowly: leave him if he's gone). Inside: the Deviates for {npc:5768}, and their hides for {npc:5767} (they drop rarely: one run may not be enough, so leave the rest for another run), {item:6464} from the Ectoplasms. After the four Fanglords, the {npc:3678} at the entrance leads you to Naralex: {npc:3654} drops the {item:10441}: its quest (someone in {area:392}, then {npc:8418} above the caverns) is not on this route; the Dungeons page's hand-in guide takes it."] = "{area:718}, yaklaşık 17-24. seviyeler için beş kişilik bir grup zindanıdır ve tam bir tur yaklaşık bir saat sürer. Girişi {npc:3396}'ın kıyısının hemen kuzeyinde, {area:387} vahasının kuzey ucunda, {npc:5767}'ın mağarasının altındadır.\nPortaldan önceki mağaralarda: gizlenmiş hâlde {npc:3655}, yanında {item:5334} ile (birkaç nokta arasında yer değiştirir ve yavaş geri gelir: yoksa boş ver). İçeride: {npc:5768} için Deviates ve {npc:5767} için onların derileri (nadiren düşer: bir tur yetmeyebilir, kalanını başka bir tura bırak), Ectoplasms'tan {item:6464}. Dört Fanglord'dan sonra girişteki {npc:3678} seni Naralex'e götürür: {npc:3654} {item:10441} düşürür: görevi ({area:392}'teki biri, sonra mağaraların yukarısındaki {npc:8418}) bu rotada yok; onu Zindanlar sayfasındaki teslim rehberi alır.",
	-- {item:6464} Wailing Essence
	["{item:6464}: the Ectoplasms"] = "{item:6464}: Ectoplasms",

	-- Step 136: Nalpak
	["Back out of the caverns and up to the cave above the entrance."] = "Mağaralardan dışarı çık ve girişin yukarısındaki mağaraya tırman.",

	-- Step 138: Olgra's Adornments
	-- {area:458} Gold Road · {area:378} Camp Taurajo · {item:277277} Olgra's Adornments · {npc:3432} Mankrik
	-- plural, as words: Razormane Raiders = {npc:268624} Razormane Raider
	["On the way back down the {area:458} to {area:378}: the Razormane Raiders among the Bristleback camps, either side of the road north of the camp, carry {item:277277}. Hand them to {npc:3432} on your last Crossroads stop."] = "{area:458} yolundan {area:378}'ya geri inerken: kampın kuzeyinde, yolun iki yanındaki Bristleback kamplarının arasında dolaşan Razormane Raiders {item:277277} taşır. Bunları son Crossroads durağında {npc:3432}'e ver.",

	-- Step 139: Camp Taurajo
	-- {area:458} Gold Road · {area:378} Camp Taurajo
	["Down the {area:458} to {area:378} again."] = "{area:458} yolundan yine {area:378}'ya in.",
	-- {npc:12696} Senani Thunderheart · {zone:1440} Ashenvale
	["Keep it: {npc:12696} in {zone:1440}, next guide"] = "Elinde tut: sonraki rehberde {zone:1440} bölgesindeki {npc:12696}",
	-- {npc:6394} Ruga Ragetotem
	["{npc:6394}, inside"] = "{npc:6394}, içeride",

	-- Step 141: Grunt Dogran
	["Dogran is chained up in the quilboar camp west of the road."] = "Dogran, yolun batısındaki quilboar kampında zincirlidir.",
	-- {npc:5875} Gan'rul Bloodeye · {zone:1454} Orgrimmar
	["Keep it: {npc:5875} in {zone:1454}, on the next guide's {zone:1454} stop"] = "Elinde tut: bir sonraki rehberin {zone:1454} durağında {zone:1454}'daki {npc:5875}",

	-- Step 142: Enraged Thunder Lizards
	-- {area:378} Camp Taurajo · {quest:884} Owatanka
	["Thunderheads graze on the plains just south of {area:378}. {quest:884}, a blue thunder lizard (level 24), roams among them: his Tailspike starts a quest. Leave him alone below level 23."] = "Thunderheads, {area:378}'nun hemen güneyindeki ovalarda otlar. Mavi bir thunder lizard olan {quest:884} (24. seviye) aralarında dolaşır: Tailspike'ı bir görev başlatır. 23. seviyenin altındaysan ona bulaşma.",

	-- Step 143: Jorn Skyseer
	-- {quest:1824} Trial at the Field of Giants · {npc:6394} Ruga Ragetotem
	-- plural, as words: Silithid Mounds = {object:3685} Silithid Mound
	["Warriors: take {quest:1824} from {npc:6394} now: it runs for 30 minutes from the accept. The antennae come first, at the Silithid Mounds south of the camp, then straight back to {npc:6394}; the thunderhawks after."] = "Warrior'lar: {quest:1824} görevini şimdi {npc:6394}'den al: kabul ettiğin andan itibaren 30 dakika sürer. Önce kampın güneyindeki Silithid Mounds'ta antenler, sonra doğruca {npc:6394}'e dönüş; thunderhawk'lar ondan sonra.",

	-- Step 144: Twitching Antennae
	["Twitching Antennae"] = "Twitching Antennae",
	-- {area:390} Field of Giants · {area:378} Camp Taurajo · {npc:6394} Ruga Ragetotem · {npc:4196} Silithid Swarm · {npc:5781} Silithid Creeper Egg · {npc:3253} Silithid Harvester
	-- plural, as words: Silithid Swarmers = {npc:3252} Silithid Swarmer · Silithid Mounds = {object:3685} Silithid Mound · Silithid Creepers = {npc:3250} Silithid Creeper
	["The antennae vanish fifteen minutes after they drop: kill the Silithid Swarmers and Creepers at the Silithid Mounds in the {area:390}, south of {area:378}, until you have five, then take them straight to {npc:6394} in {area:378}, before the thunderhawks. Careful: Silithid Swarmers (level 21-22) cast {npc:4196} both in and out of combat, which brings several small adds; Silithid Creepers (level 20-21) periodically cast {npc:5781} in combat, which spawns extra adds. A {npc:3253} (24, rare) also wanders the mounds: leave it."] = "Antenler düştükten on beş dakika sonra kaybolur: {area:378}'nun güneyindeki {area:390} alanında, Silithid Mounds'taki Silithid Swarmers ve Creepers'ı beş tane olana kadar öldür, sonra thunderhawk'lardan önce onları doğruca {area:378}'daki {npc:6394}'e götür. Dikkat: Silithid Swarmers (21-22. seviye) savaşta da savaş dışında da {npc:4196} çağırır ve bu birkaç küçük ek düşman getirir; Silithid Creepers (20-21. seviye) savaşta ara ara {npc:5781} bırakır ve bundan ek düşmanlar çıkar. Tepeciklerde bir {npc:3253} (24, nadir) da dolaşır: ona bulaşma.",
	["Twitching Antennae from the silithid"] = "Silithid'lerden Twitching Antennae",

	-- Step 145: Ruga Ragetotem
	-- {area:378} Camp Taurajo · {npc:6394} Ruga Ragetotem
	["Back north into {area:378} before the antennae fade: {npc:6394} is inside."] = "Antenler kaybolmadan kuzeye, {area:378}'ya dön: {npc:6394} içeridedir.",

	-- Step 146: Cry of the Thunderhawk
	-- plural, as words: Thunderhawk Cloudscrapers = {npc:3424} Thunderhawk Cloudscraper
	["Thunderhawk Cloudscrapers circle over the plains south of the camp."] = "Thunderhawk Cloudscrapers kampın güneyindeki ovaların üzerinde daireler çizer.",

	-- Step 147: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo
	["{npc:5899}'s hut is on the ridge above the quilboar watering hole, south of {area:378}."] = "{npc:5899}'ın kulübesi, {area:378}'nun güneyinde, quilboar sulama çukurunun yukarısındaki sırtta.",
	-- {item:7766} Empty Brown Waterskin
	["Fill the {item:7766} at the quilboar watering hole"] = "{item:7766}'i quilboar sulama çukurunda doldur",
	-- {object:107045} Spring Well · {area:272} Tarren Mill · {area:287} Hillsbrad
	["Keep it: the {object:107045} is beside {area:272}, on the {area:287} guide"] = "Elinde tut: {object:107045}, {area:287} rehberinde, {area:272} yanındadır",

	-- Step 148: Camp Taurajo
	-- {area:378} Camp Taurajo
	["Back north into {area:378} on the way to the Crossroads: Jorn takes the thunderhawk wings."] = "Crossroads'a giderken kuzeye, {area:378}'ya dön: thunderhawk kanatlarını Jorn alır.",

	-- Step 149: The Crossroads
	-- {area:458} Gold Road · {npc:3448} Tonga Runetotem · {npc:3432} Mankrik · {npc:3428} Korran
	["North up the {area:458} to the Crossroads: {npc:3448} at the south gate, {npc:3432} by the inn, {npc:3428} west of the north gate."] = "{area:458} yolundan kuzeye, Crossroads'a: güney kapısında {npc:3448}, hanın yanında {npc:3432}, kuzey kapısının batısında {npc:3428}.",
	-- {npc:3428} Korran · {quest:868} Egg Hunt · {zone:1413} The Barrens · {area:378} Camp Taurajo
	["{npc:3428}, west of the north gate: keep {quest:868}, its eggs lie on the next {zone:1413} guide's walk south from {area:378}, at about 25"] = "{npc:3428}, kuzey kapısının batısında: {quest:868} görevini elinde tut, yumurtaları bir sonraki {zone:1413} rehberinde {area:378}'dan güneye yürüyüşte, yaklaşık 25. seviyede",

	-- Step 150: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze
	["{npc:5878} camps beside the road east of the Crossroads."] = "{npc:5878}, Crossroads'un doğusundaki yolun kenarında kamp kurmuştur.",
	-- {quest:1838} Brutal Armor · {area:1717} Razorfen Kraul
	["He offers {quest:1838} next (1838, level 30): it needs {area:1717} and sends you all over Kalimdor and the Eastern Kingdoms. The Warrior class guide {quest:1838} covers it."] = "Sırada {quest:1838} görevini verir (1838, 30. seviye): {area:1717} gerektirir ve seni bütün Kalimdor'a ve Eastern Kingdoms'a gönderir. Bunu Warrior sınıf rehberi {quest:1838} anlatır.",

	-- Step 152: Counterattack!
	-- {npc:3389} Regthar Deathgate · {npc:9456} Warlord Krom'zar
	["Speak to {npc:3389} again to start the attack: the Kolkar charge the bunkers just west of him in waves. Fight beside the grunts until {npc:9456} (elite, 20) arrives with two bodyguards, usually from the south, then click the banner over his body."] = "Saldırıyı başlatmak için {npc:3389} ile yeniden konuş: Kolkar'lar onun hemen batısındaki sığınaklara dalgalar hâlinde hücum eder. {npc:9456} (elit, 20) genellikle güneyden iki korumasıyla gelene kadar grunt'ların yanında dövüş, sonra cesedinin üstündeki sancağa tıkla.",

	-- Step 153: Seereth Stonebreak's camp
	-- {npc:4049} Seereth Stonebreak
	["{npc:4049}'s camp"] = "{npc:4049}'in kampı",

	-- Step 154: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak · {npc:11857} Makaba Flathoof
	["{npc:4049} and {npc:11857} share the camp on the road west to Stonetalon."] = "{npc:4049} ve {npc:11857}, Stonetalon'a batıya giden yoldaki kampı paylaşır.",
	-- {npc:4049} Seereth Stonebreak · {area:461} Windshear Crag
	["{npc:4049}: the Venture loggers at {area:461}"] = "{npc:4049}: {area:461}'daki Venture oduncuları",

	-- Step 155: Grimtotem camp
	["Grimtotem camp"] = "Grimtotem kampı",
	-- {npc:11857} Makaba Flathoof
	["The Grimtotem camp is just north of {npc:11857}, a short walk off the road: Ruffians and Mercenaries stand among the tents."] = "Grimtotem kampı {npc:11857}'un hemen kuzeyinde, yoldan kısa bir yürüyüş uzaklıktadır: çadırların arasında Ruffians ve Mercenaries durur.",

	-- Step 156: Makaba Flathoof
	-- {npc:11857} Makaba Flathoof
	["Back down to {npc:11857}."] = "{npc:11857}'a geri in.",
	-- {npc:11858} Grundig Darkcloud · {area:1076} Webwinder Path
	["{npc:11858} waits up the {area:1076}"] = "{npc:11858}, {area:1076} patikasının yukarısında bekler",

	-- Step 157: To Malaka'jin
	-- {area:2539} Malaka'jin
	["To {area:2539}"] = "{area:2539}'e git",

	-- Step 158: Malaka'jin
	-- {npc:4049} Seereth Stonebreak · {area:2539} Malaka'jin
	["Follow the road on west from {npc:4049} into Stonetalon. The troll village of {area:2539} sits at the entrance of the canyon."] = "{npc:4049}'ten batıya devam eden yolu izleyerek Stonetalon'a gir. Troll köyü {area:2539}, kanyonun girişindedir.",
	-- {npc:12816} Xen'Zilla · {area:1076} Webwinder Path
	["{npc:12816}: the spiders along the {area:1076}"] = "{npc:12816}: {area:1076} boyunca örümcekler",

	-- Step 159: Webwinder Path: kill these as you meet them
	-- {area:1076} Webwinder Path
	["{area:1076}: kill these as you meet them"] = "{area:1076}: karşılaştıkça bunları öldür",
	-- {area:2539} Malaka'jin · {npc:11858} Grundig Darkcloud · {object:19541} Deepmoss Eggs · {npc:3446} Mebok Mizzyrix
	-- plural, as words: Grimtotem Brutes = {npc:11912} Grimtotem Brute · Deepmoss Creepers = {npc:4005} Deepmoss Creeper
	-- was: ["North up the road from {area:2539}: {npc:11858} and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers and Venomspitters lurk in the webs on both sides of the path all the way up."] = "{area:2539}'den yol boyunca kuzeye: yolun dönemecini {npc:11858} ve emrindeki Grimtotem Brutes tutar; yukarıya kadar patikanın iki yanındaki ağlarda Deepmoss Creepers ve Venomspitters pusuda bekler."
	["North up the road from {area:2539}: {npc:11858} and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers and Venomspitters lurk in the webs on both sides of the path all the way up. Pick up {object:19541} among the webs for {npc:3446} as you go."] = "",
	-- {object:19541} Deepmoss Eggs · {area:1076} Webwinder Path
	["{object:19541}, along the eastern {area:1076} clear of Besseleth"] = "",

	-- Step 160: Ziz Fizziks
	-- {area:1076} Webwinder Path · {quest:1483} Ziz Fizziks · {area:461} Windshear Crag
	["The road climbs north as the {area:1076}. {quest:1483} has a hut where the road forks east to {area:461}."] = "Yol buradan itibaren {area:1076} adını alır ve kuzeye tırmanır. Yolun doğuya, {area:461}'a ayrıldığı yerde {quest:1483}'in bir kulübesi vardır.",
	-- {quest:1483} Ziz Fizziks
	["{quest:1483}, inside"] = "{quest:1483}, içeride",

	-- Step 161: Windshear Crag
	-- {area:461} Windshear Crag
	["East of Ziz, the Venture Company is clear-cutting {area:461}; one of the Operators carries the blueprints."] = "Ziz'in doğusunda Venture Company, {area:461}'daki ormanı tamamen kesiyor; Operator'lardan biri planları taşır.",
	-- plural, as words: Venture Co. Loggers = {npc:3989} Venture Co. Logger
	["Venture Co. Loggers, all over the clear-cut"] = "Venture Co. Loggers, kesim alanının her yerinde",

	-- Step 162: Piznik
	-- {npc:4276} Piznik · {area:2160} Windshear Mine
	["{npc:4276}'s defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone.\n{npc:4276} mines at the bottom of the {area:2160} on the east side of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails."] = "{npc:4276}'i korumak bu seviyede tek başına zordur: grup kurman önerilir, birlikte yapacak oyuncular ara. Yalnızsan atla.\n{npc:4276}, kayalığın doğu tarafındaki {area:2160} madeninin dibinde, kobold'ların (19-23. seviye) ötesinde maden kazar. Onunla konuş, sonra o kazarken beş dakika boyunca hayatta tut: bir düzine ya da daha fazla kobold dalgalar hâlinde ona saldırır, önce yakın dövüşçüler, sonra büyücüler; madenin kendi kobold'ları da yeniden doğup dövüşe katılır. Ölürse görev başarısız olur.",
	-- {npc:4276} Piznik
	["{npc:4276}, below ground"] = "{npc:4276}, yerin altında",

	-- Step 163: Ziz Fizziks: Gerenzo's Orders
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, içeride",

	-- Step 164: Ziz Fizziks
	-- {npc:4201} Ziz Fizziks · {npc:3442} Sputtervalve · {area:392} Ratchet · {zone:1413} The Barrens
	["{npc:4201}: for {npc:3442}, beside {area:392}'s flight master at the end of the {zone:1413} & Stonetalon guide"] = "{npc:4201}: {zone:1413} & Stonetalon rehberinin sonunda, {area:392} uçuş ustasının yanındaki {npc:3442} için",

	-- Step 165: Kaya Flathoof
	-- {area:1076} Webwinder Path · {npc:11856} Kaya Flathoof · {npc:11858} Grundig Darkcloud · {area:2538} Camp Aparaje
	["On the way back down the {area:1076}, {npc:11856} is held in {npc:11858}'s hut at the bend in the road. Once you take her quest she walks straight off south-east to {area:2538}, the burned village, without waiting: stay close, or the quest fails.\nCareful: Three Grimtotems ambush her at the burned village and go for her, not you: pull them off her and kill their caster quickly."] = "{area:1076} patikasından geri inerken, {npc:11856} yolun dönemecindeki {npc:11858}'un kulübesinde tutsaktır. Görevini alır almaz beklemeden doğruca güneydoğuya, yanmış köye, {area:2538} kampına yürür: yakınında kal, yoksa görev başarısız olur.\nDikkat: Yanmış köyde üç Grimtotem onu pusuya düşürür ve sana değil ona saldırır: onları üstünden çek ve büyücülerini çabuk öldür.",
	-- {npc:11856} Kaya Flathoof · {npc:11858} Grundig Darkcloud
	["{npc:11856}, inside {npc:11858}'s hut"] = "{npc:11856}, {npc:11858}'un kulübesinin içinde",

	-- Step 166: Malaka'jin
	-- {area:2539} Malaka'jin · {npc:12816} Xen'Zilla
	["West from the burned village to {area:2539}: {npc:12816} stands just outside it, before the village."] = "Yanmış köyden batıya, {area:2539}'e: {npc:12816} köyden önce, hemen dışında durur.",

	-- Step 168: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak · {npc:11857} Makaba Flathoof
	["East along the road to {npc:4049} and {npc:11857}'s camp, on the way back out of Stonetalon."] = "Stonetalon'dan çıkarken yol boyunca doğuya, {npc:4049} ve {npc:11857}'un kampına git.",
	-- {npc:4049} Seereth Stonebreak · {quest:1063} The Elder Crone · {zone:1456} Thunder Bluff
	["{npc:4049}: {quest:1063}, Magatha in {zone:1456}, on the {zone:1456} stop ahead"] = "",
	-- {npc:11857} Makaba Flathoof · {npc:11864} Tammra Windfield · {area:460} Sun Rock Retreat · {zone:1413} The Barrens
	["{npc:11857}: keep it, {npc:11864} at {area:460} in the {zone:1413} & Stonetalon guide"] = "{npc:11857}: elinde tut, {zone:1413} & Stonetalon rehberinde {area:460}'teki {npc:11864}",
	-- {zone:1413} The Barrens · {area:1703} Mor'shan Rampart · {zone:1440} Ashenvale
	["The next guide goes north-east across the {zone:1413} to the {area:1703} and {zone:1440}."] = "Sonraki rehber {zone:1413} bölgesini geçerek kuzeydoğuya, {area:1703} suruna ve {zone:1440} bölgesine gider.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At the {area:2362}"] = "{area:2362}'da",
	-- ["Back west to the road and over the {area:814} bridge: {area:379} sits just above it on the {zone:1413} side. {npc:3337}, {quest:809} and {npc:5810} stand together."] = "Batıya, yola geri dön ve {area:814} köprüsünü geç: {area:379}, {zone:1413} tarafında köprünün hemen yukarısındadır. {npc:3337}, {quest:809} ve {npc:5810} bir arada durur.",
	-- ["Bristleback Geomancers"] = "Bristleback Geomancers",
	-- ["East from {npc:261366} toward the {area:382}: {npc:9316} stands at the camp on the road north of the Crossroads."] = "{npc:261366}'dan doğuya, {area:382} bataklığına doğru: {npc:9316}, Crossroads'un kuzeyindeki yoldaki kampta durur.",
	-- ["Fly from the Crossroads to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and on to {area:392}."] = "Crossroads'tan {area:1638}'a uç ve 20. seviye rank'lerini öğren: {npc:3033} {area:1639} üzerindedir. Aynı gezide {zone:1450}'de {spell:499} ve {spell:526} gelir, sonra {npc:11798} seni buraya geri, oradan da {area:392}'e uçurur.",
	-- ["Fly from {zone:1456} on to {area:392}."] = "{zone:1456}'tan {area:392}'e uç.",
	-- ["Fly on to {area:392} from Doras on the tower in the {object:172982}."] = "{object:172982}'teki kulede bulunan Doras'tan {area:392}'e uç.",
	-- ["Level 20"] = "20. seviye",
	-- ["North to the {area:383}: {quest:876} leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "Kuzeye, {area:383} tepelerine: batıdaki tepelerde Witchwing harpilerine {quest:876} önderlik eder.\nDikkat: İçeri giden yol, gizlenmiş Harpy Ambushers'ın ve devriye gezen elit bir harpinin yanından geçer.",
	-- ["North up the road from {area:2539}: {npc:11858} and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers and Venomspitters lurk in the webs on both sides of the path all the way up."] = "{area:2539}'den yol boyunca kuzeye: yolun dönemecini {npc:11858} ve emrindeki Grimtotem Brutes tutar; yukarıya kadar patikanın iki yanındaki ağlarda Deepmoss Creepers ve Venomspitters pusuda bekler.",
	-- ["Train your level 20 ranks in {area:1637} now: fly from {npc:3615} on the Crossroads' tower."] = "20. seviye rank'lerini şimdi {area:1637}'da öğren: Crossroads kulesindeki {npc:3615}'tan uç.",
	-- ["West from the mine to {npc:9316}'s camp, then south down the road to the Crossroads."] = "Madenden batıya, {npc:9316}'ın kampına, sonra yol boyunca güneye, Crossroads'a git.",
	-- ["grind on {npc:3263}"] = "{npc:3263} keserek XP topla",
	-- ["{npc:4049}: {quest:1063}, Magatha in {zone:1456}, on the next guide's way back from Zoram'gar"] = "{npc:4049}: {quest:1063}, {zone:1456}'taki Magatha; bir sonraki rehberde Zoram'gar'dan dönüş yolunda",
	-- ["{npc:5901} waits on the hill south of {area:392}, on your way north."] = "{npc:5901}, kuzeye giderken yolunun üstünde, {area:392}'in güneyindeki tepede bekler.",
	-- ["{quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, then use it at the {object:147538} north-west of {area:392}, north of the road to the Crossroads, and be ready when he arrives."] = "Büyük bir Sunscale raptor'u olan {quest:882}, yalnızca taze bir leşe gelir: bir zhevra'dan {item:10338} topla, sonra onu {area:392}'in kuzeybatısında, Crossroads yolunun kuzeyindeki {object:147538} yanında kullan ve geldiğinde hazır ol.",
	-- ["{zone:1454}'s level 20 class quests come right after the Crossroads, and they are offered only from 20. Still short of 20? The Bristleback Geomancers (19-20) hold {area:1700} around you: kill them until level 20. Or, with a group, run the {area:718} dungeon instead."] = "{zone:1454}'ın 20. seviye sınıf görevleri Crossroads'tan hemen sonra gelir ve yalnızca 20. seviyeden itibaren verilir. Hâlâ 20. seviyede değil misin? Çevrendeki {area:1700} alanını Bristleback Geomancers (19-20) tutar: 20. seviyeye kadar onları öldür. Ya da bunun yerine bir grupla {area:718} zindanına gir.",
	-- ["{zone:1456} flight master"] = "{zone:1456} uçuş ustası",
}
