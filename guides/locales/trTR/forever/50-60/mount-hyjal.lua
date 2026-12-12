-- Turkish (trTR): the guide forever/50-60/mount-hyjal (forever/50-60/mount-hyjal.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1451} Silithus
	["About 100 quests in Forever's new endgame zone, 57 to 59, then on to {zone:1451}."] = "Forever'ın yeni oyun sonu bölgesinde yaklaşık 100 görev, 57'den 59'a, ardından {zone:1451} bölgesine devam.",

	-- Step 1: Into Mount Hyjal
	-- {area:616} Mount Hyjal
	["Into {area:616}"] = "{area:616}'a giriş",
	-- {area:616} Mount Hyjal · {zone:1452} Winterspring · {area:2255} Everlook · {npc:256222} Ketharas · {area:493} Moonglade · {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge · {npc:10201} Lady Hederine
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant · Hederine Slayers = {npc:7463} Hederine Slayer
	-- was: ["New in Forever: this guide follows what players did on {area:616}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{area:616} lies south of {zone:1452}. Fly to {area:2255} (from Theramore on the Alliance route; the Horde route already ends there), bind your Hearthstone at the inn (partway through this guide {npc:256222} sends you to {area:493}, and the way there starts in {area:2255}), then ride south down the road through {area:2249} and on through {area:2256}, which leads up into {area:616}.\nCareful: elites stand along the whole way in. Frostmaul Giants and Preservers (59-60) flank the road through {area:2249}, and Hederine Slayers, Initiates and Manastalkers (57-58) line {area:2256} from its mouth to the zone line, with {npc:10201} (61) on its east side. Follow the arrows' line at full speed, never stop or fight on the way, and don't turn off it."] = "Forever'da yeni: bu rehber, oyuncuların {area:616}'da yaptıklarını izler. Bir adım yanlışsa Polestar'ın Discord'unda ya da GitHub'ında bize bildir ve hangi adım olduğunu yaz.\n{area:616}, {zone:1452}'in güneyindedir. {area:2255}'a uç (Alliance rotasında Theramore'dan; Horde rotası zaten orada biter), handa Hearthstone'unu buraya bağla (bu rehberin ortalarında {npc:256222} seni {area:493}'e gönderir ve oraya giden yol {area:2255}'ta başlar), sonra yolda güneye, {area:2249}'dan geçerek ilerle ve {area:616}'a tırmanan {area:2256}'dan geçerek devam et.\nDikkat: giriş yolunun tamamı boyunca elitler durur. {area:2249}'dan geçen yolun iki yanında Frostmaul Giants ve Preservers (59-60) var; {area:2256} boyunca, ağzından bölge sınırına kadar Hederine Slayers, Initiates ve Manastalkers (57-58) dizilir, doğu tarafında da {npc:10201} (61) bekler. Okların çizdiği hattı tam hızla izle, yolda asla durma ya da savaşma ve bu hattan sapma."
	["New in Forever: this guide follows what players did on {area:616}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{area:616} lies south of {zone:1452}. Fly to {area:2255} (both routes already end there), bind your Hearthstone at the inn (partway through this guide {npc:256222} sends you to {area:493}, and the way there starts in {area:2255}), then ride south down the road through {area:2249} and on through {area:2256}, which leads up into {area:616}.\nCareful: elites stand along the whole way in. Frostmaul Giants and Preservers (59-60) flank the road through {area:2249}, and Hederine Slayers, Initiates and Manastalkers (57-58) line {area:2256} from its mouth to the zone line, with {npc:10201} (61) on its east side. Follow the arrows' line at full speed, never stop or fight on the way, and don't turn off it."] = "",
	-- {area:2249} Frostwhisper Gorge
	["The road through {area:2249}"] = "{area:2249}'dan geçen yol",
	-- {area:2256} Darkwhisper Gorge
	["The mouth of {area:2256}"] = "{area:2256}'un ağzı",
	["Turn west here"] = "Burada batıya dön",

	-- Step 2: The road in
	["The road in"] = "Giriş yolu",
	-- {npc:266803} Quintus Wainworth · {npc:266802} Thark Gorax
	["{npc:266803} (Alliance) and {npc:266802} (Horde) wait together by the road a little inside the zone."] = "{npc:266803} (Alliance) ve {npc:266802} (Horde), bölgeye biraz girince yolun kenarında birlikte bekler.",
	-- {quest:96833} Venom Maws · {npc:256222} Ketharas
	["{quest:96833}: for {npc:256222}, the hermit"] = "{quest:96833}: münzevi {npc:256222} için",
	-- {quest:96830} Farsight Guided · {npc:244512} Ortak Lomgok · {area:16848} Elderwild
	["{quest:96830}: for {npc:244512} in {area:16848}, later in this guide; keep it"] = "{quest:96830}: bu rehberde daha sonra, {area:16848} bölgesindeki {npc:244512} için; elinde tut",

	-- Step 3: Pick up the loose cog
	["Pick up the loose cog"] = "Gevşek dişliyi al",
	-- {npc:256222} Ketharas
	["The cog lies by the path south-west of the camp, on your way to {npc:256222}."] = "Dişli, kampın güneybatısındaki patikanın kenarında, {npc:256222}'a giderken yolunun üstünde durur.",

	-- Step 4: Ketharas
	-- {npc:256222} Ketharas
	["{npc:256222}, the hermit, lives at the Hermit's Abode a little further south-west. He takes the cog too."] = "Münzevi {npc:256222}, biraz daha güneybatıdaki Hermit's Abode'da yaşar. Dişliyi de o alır.",
	-- {quest:96796} Woods Workshop · {npc:249235} Kaylaena Springwhisper
	["{quest:96796}: for {npc:249235}, on the way"] = "{quest:96796}: yol üstündeki {npc:249235} için",

	-- Step 5: Seeds and owl eggs
	["Seeds and owl eggs"] = "Tohumlar ve baykuş yumurtaları",
	-- {npc:266803} Quintus Wainworth · {npc:266802} Thark Gorax
	["The seeds and the owl eggs lie on the slopes between the Hermit's Abode and the road you came in on: search north-east up towards {npc:266803} and {npc:266802}."] = "Tohumlar ve baykuş yumurtaları, Hermit's Abode ile geldiğin yol arasındaki yamaçlarda durur: kuzeydoğuya, {npc:266803} ve {npc:266802}'a doğru yukarı ara.",

	-- Step 7: Kaylaena Springwhisper's workshop
	-- {npc:249235} Kaylaena Springwhisper
	["{npc:249235}'s workshop"] = "{npc:249235}'ın atölyesi",
	-- {npc:249235} Kaylaena Springwhisper · {quest:91923} Celastrus the Bitter · {npc:248709} Sunderbark
	["North-west over the shrub field to {npc:249235}'s workshop on the slope above it. {quest:91923}, an elite (level 57), patrols the field, and {npc:248709}, an elite ancient (level 56), stands in its middle: give both room. Ghansurok, an elite chimaera (level 61), prowls around the workshop itself: see where he is before you ride up to {npc:249235}."] = "Çalılığın üzerinden kuzeybatıya, çalılığın yukarısındaki yamaçta bulunan {npc:249235}'ın atölyesine git. Elit (57. seviye) {quest:91923} çalılıkta devriye gezer, elit bir kadim (56. seviye) olan {npc:248709} da ortasında durur: ikisinden de uzak dur. Elit bir kimera (61. seviye) olan Ghansurok atölyenin hemen çevresinde dolaşır: {npc:249235}'a yaklaşmadan önce nerede olduğuna bak.",
	-- {quest:92008} Premiere Parts · {npc:228216} Nami · {area:2255} Everlook · {area:493} Moonglade
	["{quest:92008}: for {npc:228216} in {area:2255}; you go there from {area:493} at the end of this guide"] = "{quest:92008}: {area:2255}'taki {npc:228216} için; bu rehberin sonunda {area:493}'den oraya gidersin",

	-- Step 8: The ancients' outpost
	["The ancients' outpost"] = "Kadimlerin karakolu",
	-- {npc:248395} Tainted Shrubbery · {item:247892} Verdant Leaves · {npc:248367} Hyacinth · {quest:91755} Leaves to Ligatures · {npc:249235} Kaylaena Springwhisper · {npc:260626} Bluebell · {npc:265586} Thylaen · {npc:248366} Fraxinus
	["South down the west side of the shrub field to the ancients' outpost. Leave the {npc:248395} for now: their {item:247892} drop only once {npc:248367}'s {quest:91755} is in your log, and the guide brings you back to the shrub field for the leaves and {npc:249235}'s kills together. {npc:260626}, the flight mistress, waits by the outpost; {npc:248367} and {npc:265586} stand with the ancient {npc:248366}."] = "Çalılığın batı tarafından güneye, kadimlerin karakoluna in. {npc:248395} yaratıklarını şimdilik bırak: {item:247892} ancak {npc:248367}'in {quest:91755} görevi günlüğündeyken düşer; rehber seni yapraklar ve {npc:249235}'ın istediği öldürmeler için birlikte çalılığa geri getirir. Uçuş ustası {npc:260626} karakolun yanında bekler; {npc:248367} ve {npc:265586}, kadim {npc:248366} ile birlikte durur.",

	-- Step 9: Celastrus the Bitter
	-- {quest:91923} Celastrus the Bitter
	["{quest:91923} is elite (level 57) and patrols the shrub field: grouping up is advised."] = "{quest:91923} elittir (57. seviye) ve çalılıkta devriye gezer: grup kurman önerilir.",

	-- Step 10: Soil and venison
	["Soil and venison"] = "Toprak ve geyik eti",
	-- {npc:256222} Ketharas · {npc:248709} Sunderbark
	-- plural, as words: Hyjal Stags = {npc:248041} Hyjal Stag
	["The untainted soil lies in the fields south and east of the outpost; Hyjal Stags graze there too, and their venison is for {npc:256222}'s stew.\nCareful: {npc:248709} (56), an elite treant, walks the fields to the south-east around 60,78: give him room."] = "Bozulmamış toprak, karakolun güneyindeki ve doğusundaki tarlalarda bulunur; Hyjal Stags da orada otlar, etleri de {npc:256222}'ın yahnisi içindir.\nDikkat: elit bir treant olan {npc:248709} (56), güneydoğudaki tarlalarda 60,78 civarında dolaşır: ondan uzak dur.",

	-- Step 11: The three wrecks
	["The three wrecks"] = "Üç enkaz",
	-- {npc:256222} Ketharas · {item:269944} Bag of Enchanted Seeds
	["The three wrecks {npc:256222} named lie at the east end of the fields: use the {item:269944} beside each, the catapult and the flying machine first, then the ballista a little north of them."] = "{npc:256222}'ın söylediği üç enkaz tarlaların doğu ucunda durur: her birinin yanında {item:269944}'i kullan; önce mancınık ve uçan makine, sonra onların biraz kuzeyindeki balista.",
	-- {item:269944} Bag of Enchanted Seeds · {npc:266887} Ruined Catapult
	["{item:269944}: the {npc:266887}"] = "{item:269944}: {npc:266887}",
	-- {item:269944} Bag of Enchanted Seeds · {npc:266886} Ruined Flying Machine
	["{item:269944}: the {npc:266886}"] = "{item:269944}: {npc:266886}",
	-- {item:269944} Bag of Enchanted Seeds · {npc:262036} Ruined Ballista
	["{item:269944}: the {npc:262036}"] = "{item:269944}: {npc:262036}",

	-- Step 12: The shrub field
	["The shrub field"] = "Çalılık",
	-- {npc:248395} Tainted Shrubbery · {quest:91923} Celastrus the Bitter · {npc:248709} Sunderbark
	-- plural, as words: Scarlet Dart Tubers = {item:267289} Scarlet Dart Tuber
	["North into the shrub field: the {npc:248395} drop the leaves, and the Scarlet Dart Tubers grow in the open ground, most of them in the field's western half. Keep clear of {quest:91923} and {npc:248709}, the field's elites."] = "Kuzeye, çalılığa git: yaprakları {npc:248395} düşürür, Scarlet Dart Tubers ise açık arazide, çoğu çalılığın batı yarısında yetişir. Çalılığın elitleri {quest:91923} ve {npc:248709}'tan uzak dur.",

	-- Step 13: Celastrus the Bitter
	-- {quest:91923} Celastrus the Bitter
	["{quest:91923} is elite: grouping up is advised. He walks the shrub field."] = "{quest:91923} elittir: grup kurman önerilir. Çalılıkta dolaşır.",

	-- Step 14: Ketharas
	["South-east back to the Hermit's Abode."] = "Güneydoğuya, Hermit's Abode'a geri dön.",

	-- Step 15: Ketharas's shrine
	-- {npc:256222} Ketharas
	["{npc:256222}'s shrine"] = "{npc:256222}'ın sunağı",
	["The shrine is a pair of standing stones west of the Hermit's Abode."] = "Sunak, Hermit's Abode'un batısındaki bir çift dikili taştır.",

	-- Step 17: The ancients' outpost
	-- {npc:248366} Fraxinus
	["put the poultice on {npc:248366}"] = "lapayı {npc:248366}'a sür",

	-- Step 19: Fine Feathered Friend
	-- {quest:91923} Celastrus the Bitter · {npc:248366} Fraxinus · {quest:95766} Fine Feathered Friend · {npc:257753} Curious Crow · {area:17050} Felblood Scar
	["With {quest:91923} handed in, {npc:248366} offers {quest:95766}: the {npc:257753} at {area:17050} takes it later in this guide."] = "{quest:91923} görevini teslim edince {npc:248366} sana {quest:95766} görevini verir: bu rehberde daha sonra {area:17050}'daki {npc:257753} onu alır.",

	-- Step 20: The Dying Ancients
	-- {npc:248709} Sunderbark
	["{npc:248709} is an elite corrupted ancient (level 56) in the middle of the shrub field, back east: grouping up is advised."] = "{npc:248709}, doğuda geride kalan çalılığın ortasında duran, yozlaşmış elit bir kadimdir (56. seviye): grup kurman önerilir.",

	-- Step 21: Sunderbark
	-- {npc:248709} Sunderbark
	["{npc:248709} is elite: grouping up is advised."] = "{npc:248709} elittir: grup kurman önerilir.",
	["plant the seed in his remains"] = "tohumu onun kalıntılarına ek",

	-- Step 23: The Curious Crow
	-- {npc:257753} Curious Crow
	["The {npc:257753}"] = "{npc:257753}",
	-- {area:17050} Felblood Scar · {npc:257753} Curious Crow
	["West of the outpost to {area:17050}: the {npc:257753} perches at its southern end."] = "Karakolun batısına, {area:17050}'a git: {npc:257753} onun güney ucunda tüner.",

	-- Step 24: Felflick
	-- {npc:263757} Felflick
	["North to {npc:263757}, a demon caged in the middle of the scar. He stood at the spot marked here every time he was met in the recording, south of where the quest data puts him."] = "Kuzeye, yarığın ortasında kafese kapatılmış bir iblis olan {npc:263757}'e git. Kayıttaki her karşılaşmada burada işaretli noktadaydı; görev verisinin gösterdiği yerin güneyinde.",

	-- Step 25: The Ashen camp
	["The Ashen camp"] = "Ashen kampı",
	-- plural, as words: Ashen Acolytes = {npc:260422} Ashen Acolyte · Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The Ashen Acolytes hold the camp at the north of the scar. Not every Acolyte carries notes: keep killing them after the twelve kills until you have all twelve notes.\nCareful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: pull the Acolytes away from them."] = "Yarığın kuzeyindeki kampı Ashen Acolytes tutar. Her Acolyte not taşımaz: on iki öldürmeyi tamamladıktan sonra da on iki notun hepsini toplayana kadar onları öldürmeye devam et.\nDikkat: yarıkta Awakened Fel Ash Slimes (58, elit) sürünerek dolaşır: Acolytes'ı onlardan uzağa çek.",

	-- Step 27: Fel-slime crystals
	["Fel-slime crystals"] = "Fel balçığı kristalleri",
	-- {npc:263757} Felflick · {npc:257753} Curious Crow
	["The crystals grow in the scar west and south of {npc:263757}. The pristine one turned up at the scar's southern end, close to the {npc:257753}, at the spot marked."] = "Kristaller yarıkta, {npc:263757}'in batısında ve güneyinde yetişir. Kusursuz olanı yarığın güney ucunda, {npc:257753}'ya yakın, işaretli noktada çıktı.",

	-- Step 28: The Curious Crow
	["The Crow is just south of the pristine crystal."] = "Crow, kusursuz kristalin hemen güneyinde.",

	-- Step 29: Slime ooze as you go
	["Slime ooze as you go"] = "Geçerken balçık sızıntısı",
	-- plural, as words: Noxious Slimes = {npc:243509} Noxious Slime · Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The Noxious Slimes crawl all over the scar's southern half, and not every one leaves ooze: kill the ones you pass from here on.\nCareful: Awakened Fel Ash Slimes (elites, 58) ooze among the slimes: leave them be."] = "Noxious Slimes yarığın güney yarısının her yerinde sürünür ve her biri sızıntı bırakmaz: bundan sonra yanından geçtiklerini öldür.\nDikkat: balçıkların arasında Awakened Fel Ash Slimes (elitler, 58) sürünerek dolaşır: onlara dokunma.",

	-- Step 30: Prickly pinecones
	["Prickly pinecones"] = "Dikenli çam kozalakları",
	-- {npc:257753} Curious Crow
	["The pinecones lie under the healthy trees on the scar's south-western rim, west of the {npc:257753}."] = "",

	-- Step 31: Velician
	-- {npc:278305} Velician
	["West across the slope from the pinecones: {npc:278305} waits alone."] = "",

	-- Step 32: Finish the slime ooze
	["Finish the slime ooze"] = "Balçık sızıntısını tamamla",
	-- {npc:257753} Curious Crow
	["The slimes are thickest in the scar's south-western corner, on your way back east to the {npc:257753}."] = "",

	-- Step 35: The warlocks
	["The warlocks"] = "Warlock'lar",
	-- {npc:260440} Brashann Grimdark
	-- plural, as words: Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The three warlocks and {npc:260440} are in and around the Ashen camp at the north of the scar.\nCareful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: keep clear of them."] = "Üç warlock ve {npc:260440}, yarığın kuzeyindeki Ashen kampının içinde ve çevresinde.\nDikkat: yarıkta Awakened Fel Ash Slimes (58, elit) sürünerek dolaşır: onlardan uzak dur.",

	-- Step 36: The Ashen workstations
	["The Ashen workstations"] = "Ashen çalışma tezgâhları",
	-- {npc:263757} Felflick
	["While you are in the Ashen camp, destroy the four workstations before heading back south to {npc:263757}."] = "",
	["Slime Workstation"] = "Slime Workstation",
	["Alchemy Workstation"] = "Alchemy Workstation",
	["Disease Workstation"] = "Disease Workstation",
	["Vessel Workstation"] = "Vessel Workstation",

	-- Step 38: The bone pile
	["The bone pile"] = "Kemik yığını",
	-- {npc:264306} Awakened Fel Ash Slime
	["Handing the quest in at the pile wakes the {npc:264306}, a level 58 elite that hits hard."] = "Görevi yığının başında teslim edince sert vuran, 58. seviye elit {npc:264306} uyanır.",

	-- Step 39: Amalgamated Marrow
	-- {npc:264306} Awakened Fel Ash Slime
	["The bone pile wakes the {npc:264306}, an elite (level 58) that hits hard: grouping up is advised."] = "Kemik yığını, sert vuran elit (58. seviye) {npc:264306} yaratığını uyandırır: grup kurman önerilir.",

	-- Step 40: Felflick
	-- {npc:263757} Felflick
	["{npc:263757}: decide his fate"] = "{npc:263757}: kaderine karar ver",

	-- Step 41: The Curious Crow
	-- {quest:91881} The Western Post · {npc:244517} Sefira Everbright · {area:16848} Elderwild
	["{quest:91881}: for {npc:244517} in {area:16848}, later in this guide; keep it"] = "{quest:91881}: bu rehberde daha sonra, {area:16848} bölgesindeki {npc:244517} için; elinde tut",
	-- {quest:91881} The Western Post · {npc:244511} Zet'gan · {area:16848} Elderwild
	["{quest:91881}: for {npc:244511} in {area:16848}, later in this guide; keep it"] = "{quest:91881}: bu rehberde daha sonra, {area:16848} bölgesindeki {npc:244511} için; elinde tut",

	-- Step 43: Ketharas
	["East across the foothills to the Hermit's Abode."] = "Dağ eteklerini geçerek doğuya, Hermit's Abode'a git.",

	-- Step 44: Fly to Moonglade
	-- {area:493} Moonglade
	["Fly to {area:493}"] = "{area:493}'e uç",
	-- {npc:260626} Bluebell · {area:493} Moonglade · {spell:18960} Teleport: Moonglade · {area:1769} Timbermaw Hold · {zone:1452} Winterspring · {zone:1448} Felwood
	["Back west to {npc:260626} at the ancients' outpost and fly to {area:493}. Druids: {spell:18960} is quicker. (No flight path to {area:493} yet? The road in is {area:1769}'s tunnel, from {zone:1452} or {zone:1448}.)"] = "Batıya, kadimlerin karakolundaki {npc:260626}'e dön ve {area:493}'e uç. Druid'ler: {spell:18960} daha hızlıdır. ({area:493} için henüz uçuş noktan yok mu? Oraya giden yol, {zone:1452} ya da {zone:1448} tarafından girilen {area:1769} tünelidir.)",
	-- {npc:260626} Bluebell
	["{npc:260626}, the flight mistress"] = "Uçuş ustası {npc:260626}",

	-- Step 45: Fly to Moonglade
	-- {area:493} Moonglade · {area:2255} Everlook · {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Fly to {area:493} from {area:2255}'s flight master. No flight path to {area:493} yet? The way in is the tunnel through {area:1769}, at the western end of {zone:1452}."] = "{area:2255} uçuş ustasından {area:493}'e uç. {area:493} için henüz uçuş noktan yok mu? Oraya, {zone:1452} bölgesinin batı ucundaki {area:1769} içinden geçen tünelden girilir.",

	-- Step 46: Dendrite Starblaze
	-- {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze
	["North into {area:2361}: {npc:11802} stands in the north-east of the village, upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Kuzeye, {area:2361}'a git: {npc:11802} köyün kuzeydoğusunda, binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 47: Orokai
	-- {npc:216289} Orokai
	["South-west to {npc:216289}, the ancient. Talk to him again when you are ready and watch what he shows you."] = "Güneybatıya, kadim {npc:216289} ile buluşmaya git. Hazır olduğunda onunla yeniden konuş ve sana gösterdiklerini izle.",
	-- {npc:216289} Orokai
	["{npc:216289}: ready to watch"] = "{npc:216289}: izlemeye hazır",

	-- Step 48: Dendrite Starblaze
	-- {npc:11802} Dendrite Starblaze
	["{npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:11802} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {quest:93773} The Pact · {npc:256222} Ketharas
	["{quest:93773}: for {npc:256222}"] = "{quest:93773}: {npc:256222} için",

	-- Step 49: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze · {zone:1457} Darnassus
	["{quest:1123}'s house stands in {area:2361}, a short walk from {npc:11802}: hand her the letter from {zone:1457} on the way to the flight master."] = "{quest:1123}'nın evi {area:2361}'da, {npc:11802}'e kısa bir yürüme mesafesinde: uçuş ustasına giderken {zone:1457}'tan getirdiğin mektubu ona ver.",
	-- {npc:13220} Layo Starstrike · {zone:1451} Silithus
	["For {npc:13220} in {zone:1451}, on the next guide: keep it"] = "Sonraki rehberde, {zone:1451} bölgesindeki {npc:13220} için: elinde tut",

	-- Step 50: Rabine Saturna
	-- {zone:1457} Darnassus · {quest:1123} Rabine Saturna · {quest:1124} Wasteland · {area:2361} Nighthaven
	["The letter from {zone:1457} is already with {quest:1123}: take {quest:1124} from her, in her house in {area:2361}."] = "{zone:1457}'tan gelen mektup zaten {quest:1123}'da: {area:2361}'daki evinde ondan {quest:1124} görevini al.",

	-- Step 51: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze · {zone:1456} Thunder Bluff
	["{quest:1123}'s house stands in {area:2361}, a short walk from {npc:11802}: hand her Arch Druid Hamuul's letter from {zone:1456} on the way to the flight master."] = "",
	-- {npc:13220} Layo Starstrike · {zone:1451} Silithus
	["For {npc:13220} in {zone:1451}: keep it"] = "",

	-- Step 52: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {quest:1124} Wasteland · {area:2361} Nighthaven
	["Arch Druid Hamuul's letter is already with {quest:1123}: take {quest:1124} from her, in her house in {area:2361}."] = "",

	-- Step 53: Rabine Saturna: A Reliquary of Purity
	-- {npc:11801} Rabine Saturna · {quest:5527} A Reliquary of Purity · {area:2577} Dire Maul
	["{npc:11801} offers {quest:5527} from level 56 only after you have been inside {area:2577} once: if she does not offer it, carry on without it."] = "",
	-- {area:2738} Southwind Village
	["Worked in {area:2738} on 06-silithus"] = "",

	-- Step 54: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "{area:2255}'a uç",
	-- {area:493} Moonglade · {area:2255} Everlook · {npc:249235} Kaylaena Springwhisper
	["South to {area:493}'s flight master (the Alliance's at the southern end of the valley, the Horde's at its south-western end) and fly to {area:2255} for {npc:249235}'s parts order."] = "Güneye, {area:493} uçuş ustasına git (Alliance'ınki vadinin güney ucunda, Horde'unki güneybatı ucunda) ve {npc:249235}'ın parça siparişi için {area:2255}'a uç.",

	-- Step 55: Nami
	-- {npc:228216} Nami · {area:2255} Everlook · {area:16853} Tainted Foothills · {npc:249235} Kaylaena Springwhisper
	["{npc:228216} stands between {area:2255}'s two flight masters. Her crate holds fragile cells that fizzle out in time and when knocked about: fly straight back to the {area:16853} and take it to {npc:249235} without detours or fights (about four minutes in the recording). If it fizzles out anyway, {npc:228216} fills it again."] = "{npc:228216}, {area:2255}'un iki uçuş ustasının arasında durur. Sandığında, zamanla ve sarsıldığında tükenen hassas enerji hücreleri var: dosdoğru {area:16853}'e geri uç ve sandığı hiç sapmadan ve savaşmadan {npc:249235}'a götür (kayıtta yaklaşık dört dakika). Yine de tükenirse {npc:228216} onu yeniden doldurur.",

	-- Step 56: Fly to the Tainted Foothills
	-- {area:16853} Tainted Foothills
	["Fly to the {area:16853}"] = "{area:16853}'e uç",

	-- Step 57: Kaylaena Springwhisper's workshop
	-- {npc:260626} Bluebell
	["North from {npc:260626} to the workshop, crate first. Watch for Ghansurok, the elite chimaera (level 61) that prowls around the workshop."] = "{npc:260626}'den kuzeye, atölyeye git; önce sandık. Atölyenin çevresinde dolaşan elit kimera Ghansurok'a (61. seviye) dikkat et.",
	["deliver the crate before it fizzles"] = "sandığı tükenmeden teslim et",
	-- {quest:92011} Rubble Rummage · {area:16866} Dae'gun
	["{quest:92011}: in {area:16866}, later in this guide; keep it"] = "{quest:92011}: bu rehberde daha sonra, {area:16866}'da; elinde tut",

	-- Step 58: Ketharas
	["South-east to the Hermit's Abode."] = "Güneydoğuya, Hermit's Abode'a git.",
	-- {quest:96930} The Capricious Corvid · {npc:257753} Curious Crow
	["{quest:96930}: for the {npc:257753}, later in this guide"] = "{quest:96930}: bu rehberde daha sonra {npc:257753} için",
	-- {quest:92171} Taking to New Heights · {npc:254131} Skylord Omnuron
	["{quest:92171}: for {npc:254131}, later in this guide"] = "{quest:92171}: bu rehberde daha sonra {npc:254131} için",

	-- Step 59: The Curious Crow
	-- {npc:257753} Curious Crow · {area:17050} Felblood Scar
	["West across the foothills, past the ancients' outpost, to the {npc:257753} at the southern end of {area:17050}."] = "Dağ eteklerini geçerek batıya, kadimlerin karakolunun ötesine, {area:17050}'ın güney ucundaki {npc:257753}'ya git.",
	-- {quest:96931} Heading Up the Mountain · {area:17145} Cradle of Tranquility
	["{quest:96931}: for the {area:17145}, later in this guide"] = "{quest:96931}: bu rehberde daha sonra {area:17145} için",

	-- Step 60: Brerufa
	-- {npc:256978} Brerufa
	["North-west to Barkskin Burrow, the furbolgs' den in the hillside: {npc:256978} waits just north of its mouth. The Barkskin furbolgs show as hostile until your standing with them improves, but none of them attacked in the recording: the Deadwood furbolgs in the camps around are the ones to fight. {npc:256978} offers more only once this first quest is handed in."] = "Kuzeybatıya, furbolg'ların yamaçtaki ini Barkskin Burrow'a git: {npc:256978} girişinin hemen kuzeyinde bekler. Barkskin furbolg'ları, onlarla itibarın yükselene kadar düşman görünür, ama kayıtta hiçbiri saldırmadı: savaşman gerekenler çevredeki kamplarda bulunan Deadwood furbolg'larıdır. {npc:256978} daha fazla görevi ancak bu ilk görev teslim edildikten sonra verir.",

	-- Step 61: Deadwood Den Guardians
	-- plural, as words: Deadwood Den Guardians = {npc:252063} Deadwood Den Guardian
	["Deadwood Den Guardians"] = "Deadwood Den Guardians",
	-- {npc:256978} Brerufa
	["The Deadwood furbolgs camp on the slopes north and east of {npc:256978}: kill their Den Guardians."] = "Deadwood furbolg'ları, {npc:256978}'nın kuzeyindeki ve doğusundaki yamaçlarda kamp kurmuştur: oradaki Den Guardians'ı öldür.",

	-- Step 63: Osi Mistpaw
	-- {npc:256646} Osi Mistpaw
	["Inside the burrow: {npc:256646} at the far end."] = "İnin içinde: en dipte {npc:256646}.",

	-- Step 64: Bear berries
	["Bear berries"] = "Ayı üzümleri",
	-- {npc:256978} Brerufa
	["The bear berries grow on the slopes around the burrow: a few on the hill north of {npc:256978}, most of them east of the burrow.\nCareful: Grimroot, an elite treant (level 60), walks the slopes west of the burrow, around 16-20,58-66: give him room."] = "Ayı üzümleri inin çevresindeki yamaçlarda yetişir: birkaçı {npc:256978}'nın kuzeyindeki tepede, çoğu inin doğusunda.\nDikkat: elit bir treant (60. seviye) olan Grimroot, inin batısındaki yamaçlarda, 16-20,58-66 civarında dolaşır: ondan uzak dur.",

	-- Step 65: Barkskin Burrow
	["Barkskin Burrow"] = "Barkskin Burrow",
	-- {npc:260661} Suma Mossmane · {npc:256660} Thobon Sapclaw · {area:16848} Elderwild · {area:16867} Shrine of Aviana
	["Back to Osi, then the two elders at the back of the burrow. {npc:260661} stands beside Osi, {npc:256660} a little north-west of them, where the recording met him. {npc:260661}'s moss grows around {area:16848}, later in this guide; {npc:256660}'s amulets come from the harpies at the {area:16867}, also later in this guide, and you bring both back here then."] = "Osi'ye dön, sonra inin dibindeki iki yaşlıya git. {npc:260661} Osi'nin yanında durur, {npc:256660} ise onların biraz kuzeybatısında, kayıtta karşılaşıldığı yerde. {npc:260661}'in yosunu {area:16848} çevresinde yetişir, {npc:256660}'nun tılsımları da {area:16867}'daki harpilerden düşer; ikisine de bu rehberde daha sonra gideceksin ve ikisini de o zaman buraya getireceksin.",
	-- {quest:93826} Deal Dread to Deadwood
	["{quest:93826}: on your way back here later; keep it"] = "{quest:93826}: daha sonra buraya dönerken; elinde tut",

	-- Step 66: The Western Post
	-- {area:16848} Elderwild · {npc:244517} Sefira Everbright · {npc:249968} Hnaz Blunderflame · {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok
	["North up the valley to {area:16848}, where the Alliance outpost ({npc:244517}, {npc:249968}) and the Horde's ({npc:244511}, {npc:244512}) stand next to each other."] = "Vadiden kuzeye, {area:16848} bölgesine git; orada Alliance karakolu ({npc:244517}, {npc:249968}) ile Horde'unki ({npc:244511}, {npc:244512}) yan yana durur.",

	-- Step 67: The Western Post
	-- {area:16848} Elderwild · {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok · {npc:265788} Kal'tinzan
	["North up the valley to {area:16848}, where the Horde outpost ({npc:244511}, {npc:244512}, {npc:265788}) and the Alliance's stand next to each other."] = "Vadiden kuzeye, {area:16848} bölgesine git; orada Horde karakolu ({npc:244511}, {npc:244512}, {npc:265788}) ile Alliance'ınki yan yana durur.",

	-- Step 69: Elderwild
	-- {area:16848} Elderwild
	["The two outposts of {area:16848}."] = "{area:16848} bölgesinin iki karakolu.",
	-- {npc:244512} Ortak Lomgok · {quest:96616} Herbs for the Bruised and Weary · {area:16868} Mourning's Rest
	["{npc:244512}: {quest:96616}, on the way back from {area:16868}"] = "{npc:244512}: {quest:96616}, {area:16868}'ten dönerken",

	-- Step 70: Final Death
	-- {quest:92591} Final Death · {npc:260148} Scourge Reanimator · {area:16868} Mourning's Rest
	["{quest:92591}'s {npc:260148} is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through {area:16868}."] = "{quest:92591} görevindeki {npc:260148} 59-60. seviyededir: rehber {area:16868}'ten iki kez geçer ve 58. seviyeye ulaştıysan bu geçişlerden birinde kemik yığınını yakar.",

	-- Step 71: Final Death
	-- {quest:92592} Final Death · {npc:260148} Scourge Reanimator · {area:16868} Mourning's Rest
	["{quest:92592}'s {npc:260148} is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through {area:16868}."] = "{quest:92592} görevindeki {npc:260148} 59-60. seviyededir: rehber {area:16868}'ten iki kez geçer ve 58. seviyeye ulaştıysan bu geçişlerden birinde kemik yığınını yakar.",

	-- Step 72: Final Death
	-- {npc:260148} Scourge Reanimator · {quest:92591} Final Death
	["A group choice at your level: the {npc:260148} that answers {quest:92591}'s bone pile is level 59-60."] = "Senin seviyende isteğe bağlı bir grup işi: {quest:92591} görevinin kemik yığınından çıkan {npc:260148} 59-60. seviyededir.",

	-- Step 73: Final Death
	-- {npc:260148} Scourge Reanimator · {quest:92592} Final Death
	["A group choice at your level: the {npc:260148} that answers {quest:92592}'s bone pile is level 59-60."] = "Senin seviyende isteğe bağlı bir grup işi: {quest:92592} görevinin kemik yığınından çıkan {npc:260148} 59-60. seviyededir.",

	-- Step 74: Moonveil Moss
	-- {npc:260661} Suma Mossmane · {area:16848} Elderwild
	["The moss for {npc:260661} grows around {area:16848}: by the outposts and on the slopes north of them."] = "{npc:260661} için yosun {area:16848} çevresinde yetişir: karakolların yanında ve kuzeylerindeki yamaçlarda.",

	-- Step 75: Eluneth
	-- {npc:264089} Eluneth · {area:16868} Mourning's Rest
	["South-east to {npc:264089} on the slope above {area:16868}."] = "Güneydoğuya, {area:16868}'in yukarısındaki yamaçta bulunan {npc:264089}'e git.",

	-- Step 76: Owl feathers
	["Owl feathers"] = "Baykuş tüyleri",
	-- {npc:264089} Eluneth · {area:16848} Elderwild
	-- plural, as words: Hyjal Owls = {npc:249053} Hyjal Owl · Death Wailers = {npc:249226} Death Wailer
	["The Hyjal Owls roost on the slopes between {npc:264089} and Barkskin Burrow: their feathers are for {area:16848}. The owls' nests are small and sit low on the ground, each with a feather; the Hyjal Owls drop them too, about two kills in five, so kill the owls you pass between nests.\nCareful: Death Wailers (61, rare elites) drift over the western slopes: give them a wide berth.\nCareful: Grimroot, an elite treant (level 60), walks the slopes beside {npc:264089}. He leaves you alone unless you hit him: don't, and pull the owls away from his path."] = "Hyjal Owls, {npc:264089} ile Barkskin Burrow arasındaki yamaçlarda tüner: tüyleri {area:16848} içindir. Baykuş yuvaları küçüktür ve yere yakın durur, her birinde bir tüy vardır; Hyjal Owls da tüy düşürür, yaklaşık beş öldürmede ikisinde, o yüzden yuvaların arasında yanından geçtiğin baykuşları öldür.\nDikkat: Death Wailers (61, nadir elitler) batı yamaçlarının üzerinde süzülür: onlardan çok uzak dur.\nDikkat: elit bir treant (60. seviye) olan Grimroot, {npc:264089}'in yanındaki yamaçlarda dolaşır. Ona vurmadıkça sana dokunmaz: vurma ve baykuşları onun yolundan uzağa çek.",

	-- Step 77: Examine the unmarked grave
	["Examine the unmarked grave"] = "İsimsiz mezarı incele",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener
	["At the northern end of {area:16868}: something has dug up the grave. The Fleshflay Raveners around it carry what was taken."] = "{area:16868}'in kuzey ucunda: bir şey mezarı kazıp açmış. Çevresindeki Fleshflay Raveners alınanı taşıyor.",

	-- Step 78: Mourning's Rest: Fleshflay Raveners
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener
	["{area:16868}: Fleshflay Raveners"] = "",
	-- {area:16868} Mourning's Rest · {area:16848} Elderwild
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener · Scourge Reanimators = {npc:260148} Scourge Reanimator · Death Wailers = {npc:249226} Death Wailer · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The Scourge hold the ruins of {area:16868}, east of {area:16848}. Pull the Fleshflay Raveners along the western edge of the ruins, staying well clear of the patrolling Scourge Reanimators, Death Wailers and Spectral Frostwyrms further east.\nCareful: Death Wailers (61, rare elites) drift over {area:16868} and Grimroot (level 60, elite) walks the slopes west of it: give both room."] = "",

	-- Step 79: Mourning's Rest: Soldiers and Watchers
	-- {area:16868} Mourning's Rest
	["{area:16868}: Soldiers and Watchers"] = "",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Forgotten Soldiers = {npc:249247} Forgotten Soldier · Death Wailers = {npc:249226} Death Wailer
	["Forgotten Soldiers and Eternal Sentries hold the northern and western ruins: pull them one at a time along the western edge.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way."] = "",

	-- Step 80: Final Death
	-- {area:16868} Mourning's Rest · {item:274411} Survivor's Torch · {npc:260148} Scourge Reanimator
	["Burn the bone pile at the south-eastern end of {area:16868} with the {item:274411}: the {npc:260148} that answers carries the amulet.\nCareful: the {npc:260148} is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared."] = "{area:16868}'in güneydoğu ucundaki kemik yığınını {item:274411} ile yak: ortaya çıkan {npc:260148} tılsımı taşır.\nDikkat: {npc:260148} 59-60. seviyededir: kemik yığınını en son, canın tamken ve çevresindeki harabeleri temizlemişken yak.",

	-- Step 81: Final Death
	-- {npc:260148} Scourge Reanimator
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised; alone, this guide comes back past the pile later."] = "58. seviyenin altındaysan isteğe bağlı bir grup işi: yakılan kemik yığınından çıkan {npc:260148} 59-60. seviyededir. Grup kurman önerilir; tek başınaysan bu rehber daha sonra yığının yanından yeniden geçer.",

	-- Step 82: Eluneth and the veteran
	-- {npc:264089} Eluneth
	["{npc:264089} and the veteran"] = "{npc:264089} ve gazi",
	-- {npc:264089} Eluneth · {npc:255009} Veteran of the Third War · {area:16868} Mourning's Rest
	["Back to {npc:264089}, then the ghostly {npc:255009} on your way west. He doesn't keep to one spot: players have met him anywhere in {area:16868} from its western edge (20,60) north-east to about 25,51, so if he isn't at the arrow, look along that line."] = "{npc:264089}'e dön, sonra batıya giderken hayalet {npc:255009} ile konuş. Tek bir yerde durmaz: oyuncular onu {area:16868} içinde batı ucundan (20,60) kuzeydoğuya, yaklaşık 25,51'e kadar her yerde gördü; okun gösterdiği yerde değilse bu hat boyunca bak.",

	-- Step 83: Hyjal Silphium
	-- {area:16868} Mourning's Rest · {npc:244512} Ortak Lomgok · {area:16848} Elderwild
	-- plural, as words: Death Wailers = {npc:249226} Death Wailer
	["North-east up the slope from the veteran, north of {area:16868}: {npc:244512}'s silphium grows in the meadows there, where the Horde players in our recordings picked it. Then ride west to {area:16848}.\nCareful: Death Wailers (61, rare elites) drift over these slopes: keep out of their way."] = "Gaziden yamaç yukarı kuzeydoğuya, {area:16868}'in kuzeyine git: {npc:244512}'un silfiyumu oradaki çayırlarda yetişir; kayıtlarımızdaki Horde oyuncuları onu orada topladı. Sonra batıya, {area:16848} bölgesine git.\nDikkat: Death Wailers (61, nadir elitler) bu yamaçların üzerinde süzülür: yollarından çekil.",

	-- Step 84: Elderwild
	["West to the Alliance outpost."] = "Batıya, Alliance karakoluna git.",

	-- Step 86: To the Summit of Eternity
	-- {quest:91688} To the Summit of Eternity · {npc:254915} Thisalee Crow
	["{quest:91688}: for {npc:254915}, later in this guide; keep it"] = "{quest:91688}: bu rehberde daha sonra {npc:254915} için; elinde tut",

	-- Step 87: Daythor Brellan and Sefira Everbright
	-- {npc:264521} Daythor Brellan · {npc:244517} Sefira Everbright
	["{npc:264521} and {npc:244517}"] = "{npc:264521} ve {npc:244517}",
	-- {npc:244517} Sefira Everbright · {npc:264521} Daythor Brellan
	["The worker {npc:244517} means is a peasant just north of her; {npc:264521} stands between them."] = "{npc:244517}'ın bahsettiği işçi, onun hemen kuzeyindeki bir köylüdür; {npc:264521} ikisinin arasında durur.",
	-- {quest:94832} Belle's Ring · {npc:2329} Michelle Belle · {area:87} Goldshire
	["{quest:94832}: {npc:2329} at the Lion's Pride Inn in {area:87}; take it only if you'll pass by"] = "{quest:94832}: {area:87}'daki Lion's Pride Inn'de {npc:2329}; yalnızca oradan geçeceksen al",

	-- Step 88: Elderwild
	-- {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok · {npc:265788} Kal'tinzan
	["West to the Horde outpost: {npc:244511}, then {npc:244512} and {npc:265788} beside him."] = "Batıya, Horde karakoluna git: önce {npc:244511}, sonra onun yanındaki {npc:244512} ve {npc:265788}.",
	-- {npc:265788} Kal'tinzan · {quest:91794} Flags of Our Forebears · {area:16866} Dae'gun
	["{npc:265788}: {quest:91794}: the flag and the heraldry are in {area:16866}, later in this guide; keep it"] = "{npc:265788}: {quest:91794}: bayrak ve arma, bu rehberde daha sonra gideceğin {area:16866}'da; elinde tut",

	-- Step 89: Maruke and Enho Runehoof
	-- {npc:265895} Maruke · {npc:265862} Enho Runehoof
	["{npc:265895} and {npc:265862}"] = "{npc:265895} ve {npc:265862}",
	-- {npc:244512} Ortak Lomgok · {npc:265895} Maruke · {area:16848} Elderwild · {npc:265862} Enho Runehoof
	["{npc:244512}'s poultice is for two of the outpost's wounded: {npc:265895} lies at the north end of {area:16848}, {npc:265862} just south of {npc:244512}."] = "{npc:244512}'un lapası karakolun yaralılarından ikisi için: {npc:265895} {area:16848} bölgesinin kuzey ucunda yatıyor, {npc:265862} ise {npc:244512}'un hemen güneyinde.",

	-- Step 90: Head Scratcher
	-- {quest:92446} Head Scratcher · {npc:244511} Zet'gan
	["{quest:92446} is elite (level 60 in our data): grouping up is advised. {npc:244511}'s rabbit carcass lures him out in the woods by the Deadwood camps south-east of here, on part 3's way back to Barkskin Burrow; his claws come back here at the end of this guide."] = "{quest:92446} elittir (verilerimize göre 60. seviye): grup kurman önerilir. {npc:244511}'ın tavşan leşi onu buranın güneydoğusundaki Deadwood kamplarının yanındaki ormanda ortaya çıkarır; bu, 3. bölümde Barkskin Burrow'a dönüş yolunda olur. Pençelerini bu rehberin sonunda buraya getirirsin.",

	-- Step 91: The overlook
	["The overlook"] = "Seyir tepesi",
	["The veteran's spirit appears only once the scabbard is used."] = "Gazinin ruhu ancak kın kullanıldıktan sonra belirir.",

	-- Step 92: Shalla'kal and Galvinquam Leafsyre
	-- {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["{npc:255683} and {npc:267109}"] = "{npc:255683} ve {npc:267109}",
	-- {area:16868} Mourning's Rest · {area:17145} Cradle of Tranquility · {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["East past {area:16868} into the {area:17145}: {npc:255683}, the great cat, waits by the path, and {npc:267109} rests in the ruins just south of her."] = "{area:16868}'i geçerek doğuya, {area:17145}'ye git: büyük kedi {npc:255683} patikanın kenarında bekler, {npc:267109} ise onun hemen güneyindeki harabelerde dinlenir.",

	-- Step 93: Lisbael Highfeather
	-- {npc:268168} Lisbael Highfeather
	["East across the Cradle to {npc:268168}."] = "Cradle'ı geçerek doğuya, {npc:268168}'a git.",
	-- {quest:96145} Past Wing and Claw · {npc:260825} Phoebe Highfeather
	["{quest:96145}: for {npc:260825}, later in this guide; keep it"] = "{quest:96145}: bu rehberde daha sonra {npc:260825} için; elinde tut",

	-- Step 94: Jereman
	-- {npc:267158} Jereman
	["North to the old bridge over the Cradle: touch the crow effigy on it and {npc:267158}, the crow wild god, appears."] = "Kuzeye, Cradle'ın üzerindeki eski köprüye git: üstündeki karga heykelciğine dokun: karga biçimli vahşi tanrı {npc:267158} ortaya çıkar.",

	-- Step 95: The falls and the first kitten
	["The falls and the first kitten"] = "Şelale ve ilk yavru kedi",
	["fill the gourd"] = "su kabağını doldur",

	-- Step 96: Johun "Punchy" Dillas's camp
	-- {npc:249234} Johun "Punchy" Dillas
	["{npc:249234}'s camp"] = "{npc:249234}'ın kampı",
	-- {npc:249234} Johun "Punchy" Dillas
	["North to {npc:249234} and his crates. Drive the skunks out from behind the crates without attacking them."] = "Kuzeye, {npc:249234}'a ve sandıklarına git. Kokarcaları onlara saldırmadan sandıkların arkasından kov.",

	-- Step 97: Brie
	-- {npc:255773} Brie · {npc:249234} Johun "Punchy" Dillas
	["{npc:255773}, the second kitten, plays just west of {npc:249234}'s camp."] = "İkinci yavru {npc:255773}, {npc:249234}'ın kampının hemen batısında oynar.",

	-- Step 98: Foxes
	["Foxes"] = "Tilkiler",
	-- {npc:249234} Johun "Punchy" Dillas · {npc:255183} Jezerelle the Swaying · {npc:256830} Bannerwing Survivor
	["The Rustleaf Foxes are thick in the woods around {npc:249234}'s camp.\nCareful: {npc:255183} (61, rare) walks the woods north of the camp, and a {npc:256830} (60, rare) can turn up there too: leave them be."] = "Rustleaf Foxes, {npc:249234}'ın kampının çevresindeki ormanda boldur.\nDikkat: {npc:255183} (61, nadir) kampın kuzeyindeki ormanda dolaşır ve orada bir {npc:256830} (60, nadir) de çıkabilir: onlara dokunma.",

	-- Step 100: Kala'th
	-- {npc:255693} Kala'th
	["West across the Cradle to {npc:255693}, another of the wild gods."] = "Cradle'ı geçerek batıya, vahşi tanrılardan bir diğeri olan {npc:255693}'a git.",

	-- Step 101: The burnt buildings
	["The burnt buildings"] = "Yanmış binalar",
	-- {npc:255693} Kala'th
	["The burnt buildings stand in the meadows east of {npc:255693}: the nails and brackets lie among the rubble."] = "Yanmış binalar {npc:255693}'ın doğusundaki çayırlarda durur: çiviler ve bağlantı demirleri molozların arasında.",

	-- Step 102: Predatory stags
	["Predatory stags"] = "Yırtıcı geyikler",
	-- {npc:255693} Kala'th
	-- plural, as words: Predatory Hyjal Stags = {npc:256809} Predatory Hyjal Stag · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The Predatory Hyjal Stags roam the same meadows, east of {npc:255693}.\nCareful: Spectral Frostwyrms (61, elites) circle over the western meadows: keep out from under them."] = "Predatory Hyjal Stags, {npc:255693}'ın doğusundaki aynı çayırlarda dolaşır.\nDikkat: Spectral Frostwyrms (61, elitler) batı çayırlarının üzerinde daireler çizer: altlarına girme.",

	-- Step 104: Marrosis
	-- {npc:267113} Marrosis · {area:16868} Mourning's Rest
	["South to {npc:267113}, another wild god, at {area:16868}'s eastern edge."] = "Güneye, {area:16868}'in doğu kenarındaki bir başka vahşi tanrı olan {npc:267113}'e git.",
	-- {quest:92317} Stolen Life · {npc:256222} Ketharas
	["{quest:92317}: for {npc:256222}, later in this guide; keep it"] = "{quest:92317}: bu rehberde daha sonra {npc:256222} için; elinde tut",

	-- Step 105: Bones and stolen life
	["Bones and stolen life"] = "Kemikler ve çalınmış yaşam",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener · Death Wailers = {npc:249226} Death Wailer · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The sun-bleached bones lie along the western ruins of {area:16868}; the Fleshflay Raveners beside them carry the drop of stolen life. Work the western edge to keep clear of the flying level-61 patrols.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way. Spectral Frostwyrms (61, elites) circle over the meadows around it: keep out from under them."] = "",

	-- Step 106: Final Death
	-- {area:16868} Mourning's Rest · {item:274411} Survivor's Torch · {npc:260148} Scourge Reanimator · {area:16848} Elderwild
	["Burn the bone pile at the south-eastern end of {area:16868} with the {item:274411}: the {npc:260148} that answers carries the amulet. The hand-in waits for the ride back to {area:16848} at the end of this guide.\nCareful: the {npc:260148} is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared."] = "{area:16868}'in güneydoğu ucundaki kemik yığınını {item:274411} ile yak: ortaya çıkan {npc:260148} tılsımı taşır. Görevi, bu rehberin sonunda {area:16848} bölgesine dönünce teslim edersin.\nDikkat: {npc:260148} 59-60. seviyededir: kemik yığınını en son, canın tamken ve çevresindeki harabeleri temizlemişken yak.",

	-- Step 107: Final Death
	-- {npc:260148} Scourge Reanimator · {area:16848} Elderwild
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised. The hand-in waits for the ride back to {area:16848} at the end of this guide."] = "58. seviyenin altındaysan isteğe bağlı bir grup işi: yakılan kemik yığınından çıkan {npc:260148} 59-60. seviyededir. Grup kurman önerilir. Görevi, bu rehberin sonunda {area:16848} bölgesine dönünce teslim edersin.",

	-- Step 108: Final Death
	-- {npc:260148} Scourge Reanimator · {npc:244511} Zet'gan · {area:16848} Elderwild
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised. {npc:244511} takes the amulet on the ride back to {area:16848} at the end of this guide."] = "58. seviyenin altındaysan isteğe bağlı bir grup işi: yakılan kemik yığınından çıkan {npc:260148} 59-60. seviyededir. Grup kurman önerilir. Tılsımı, bu rehberin sonunda {area:16848} bölgesine döndüğünde {npc:244511} alır.",

	-- Step 110: Whisperfur
	-- {npc:255771} Whisperfur · {area:16868} Mourning's Rest
	["The last kitten, {npc:255771}, plays at the southern end of {area:16868}."] = "Son yavru {npc:255771}, {area:16868}'in güney ucunda oynar.",

	-- Step 111: Shalla'kal and Galvinquam Leafsyre
	-- {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["North to {npc:255683}, then {npc:267109} in the ruins south of her."] = "Kuzeye, {npc:255683}'a git, sonra onun güneyindeki harabelerde {npc:267109}'a.",

	-- Step 112: Inspect the corrupted growth
	["Inspect the corrupted growth"] = "Bozulmuş bitkiyi incele",
	-- {area:16867} Shrine of Aviana · {npc:260825} Phoebe Highfeather
	["East from the Cradle towards the {area:16867}, where the Wormwing harpies nest: a corrupted growth on the shrine's western slope starts a quest for {npc:260825}."] = "Cradle'dan doğuya, Wormwing harpilerinin yuva yaptığı {area:16867}'ya doğru git: sunağın batı yamacındaki yozlaşmış bir büyüme {npc:260825} için bir görev başlatır.",
	["remove the corrupted knots on the trees just north-west of the shrine, on your way"] = "yol üstünde, sunağın hemen kuzeybatısındaki ağaçlarda bulunan yozlaşmış düğümleri temizle",

	-- Step 113: Skylord Omnuron
	-- {npc:254131} Skylord Omnuron · {npc:260825} Phoebe Highfeather · {area:16867} Shrine of Aviana
	["{npc:254131} and {npc:260825} stand together at the {area:16867}."] = "{npc:254131} ve {npc:260825}, {area:16867}'da birlikte durur.",
	-- {quest:92500} A Bit of the Sky · {npc:256222} Ketharas
	["{quest:92500}: for {npc:256222}, later in this guide"] = "{quest:92500}: bu rehberde daha sonra {npc:256222} için",

	-- Step 115: The Shrine of Aviana
	-- {area:16867} Shrine of Aviana
	["The {area:16867}"] = "{area:16867}",

	-- Step 116: The harpy grounds
	["The harpy grounds"] = "Harpi bölgesi",
	-- {npc:256660} Thobon Sapclaw · {object:650219} Jewel of the Horizon · {npc:260826} Zarrat Wormwing
	["The Wormwing harpies nest on the slopes north-west of the shrine. They drop the pinfeathers and {npc:256660}'s amulets; the bangles lie in their nests, the {object:650219} in a nest on the western slope, and {npc:260826}, who has Omnuron's spear, is among them. The corrupted knots grow on the trees just north-west of the shrine."] = "Wormwing harpileri sunağın kuzeybatısındaki yamaçlarda yuva yapar. Tüy filizlerini ve {npc:256660}'nun tılsımlarını onlar düşürür; bilezikler yuvalarında, {object:650219} batı yamacındaki bir yuvada durur ve Omnuron'un mızrağını taşıyan {npc:260826} de onların arasındadır. Yozlaşmış düğümler sunağın hemen kuzeybatısındaki ağaçlarda büyür.",

	-- Step 118: The way into the Deadwood camps
	["The way into the Deadwood camps"] = "Deadwood kamplarına giden yol",
	-- {area:17144} Malorne's Retreat · {area:16868} Mourning's Rest
	["The Deadwood camps fill {area:17144}, a sunken valley whose northern end runs in under the cliffs: there is no way down into it from {area:16868}. Go round to the valley's mouth in the south-east and follow it west, then north up into the camps, as players do."] = "Deadwood kampları, kuzey ucu uçurumların altına uzanan çukur bir vadi olan {area:17144}'i doldurur: {area:16868}'ten oraya inen bir yol yoktur. Oyuncuların yaptığı gibi dolanarak vadinin güneydoğudaki ağzına git ve vadiyi batıya, sonra kuzeye, kamplara doğru yukarı izle.",
	-- {area:17144} Malorne's Retreat
	["the mouth of the valley up into {area:17144}"] = "{area:17144}'e çıkan vadinin ağzı",

	-- Step 119: The Deadwood camps
	["The Deadwood camps"] = "Deadwood kampları",
	-- {quest:92446} Head Scratcher
	["South-west back towards Barkskin Burrow: the Deadwood camps on the slopes east of the burrow hold the Totemics and Fel-Tenders. An elite named {quest:92446} (level 60) may roam the camps' eastern end."] = "Güneybatıya, Barkskin Burrow'a doğru dön: inin doğusundaki yamaçlarda bulunan Deadwood kamplarında Totemics ve Fel-Tenders var. {quest:92446} adlı bir elit (60. seviye) kampların doğu ucunda dolaşıyor olabilir.",

	-- Step 120: Head Scratcher
	-- {quest:92446} Head Scratcher · {npc:244511} Zet'gan
	["{quest:92446} is elite (level 60 in our data): grouping up is advised. Put {npc:244511}'s rabbit carcass down in the woods at the camps' eastern end, where the Horde players in our recordings fought him, and take his claws."] = "{quest:92446} elittir (verilerimize göre 60. seviye): grup kurman önerilir. {npc:244511}'ın tavşan leşini kampların doğu ucundaki ormana, kayıtlarımızdaki Horde oyuncularının onunla savaştığı yere bırak ve pençelerini al.",

	-- Step 121: Deadwood Den
	["Deadwood Den"] = "",
	-- {npc:244425} Barkskin Matriarch · {quest:91698} Barkskin Breakout · {npc:259874} Deadwood Warden · {npc:265026} Murkborn Elemental
	["North-west into Deadwood Den to the caged {npc:244425}: take {quest:91698}, kill a {npc:259874} (level 58) nearby for the key, free her and escort her out of the den.\nCareful: stay on the upper path north of the den's bottom pond, where a level 59 elite {npc:265026} patrols."] = "",
	-- {item:272936} Deadwood Key · {npc:259874} Deadwood Warden
	["{item:272936}, from {npc:259874}"] = "",
	-- {npc:244425} Barkskin Matriarch
	["escort the {npc:244425} out of Deadwood Den"] = "",

	-- Step 122: Barkskin Burrow
	-- {npc:256978} Brerufa · {quest:91696} Open Season · {npc:260661} Suma Mossmane · {npc:256660} Thobon Sapclaw
	["Back to {npc:256978} outside the burrow's mouth for {quest:91696}, then inside to the elders, {npc:260661} and {npc:256660}."] = "",

	-- Step 123: Malorne's Retreat
	-- {npc:249549} Fenwick Togglespring
	["East from Barkskin Burrow on the way back toward the Cradle: {npc:249549}, a gnome test pilot, hangs tangled up in a tree. A sturdy branch lies just south of him.\nCareful: Fenwick's tree overhangs a sheer cliff drop to the north: stay on the south side of the tree when swinging at the branch so you do not fall off the ledge."] = "",
	-- {npc:254501} Tree Branch
	["{npc:254501}, above Fenwick's head"] = "{npc:254501}, Fenwick'in başının üstünde",

	-- Step 124: Fenwick's survival pack
	["Fenwick's survival pack"] = "Fenwick'in hayatta kalma çantası",
	["His pack fell at the bottom of the cliff just north of the tree: ride around down the slope rather than jumping off the ledge. Its safety lock takes half a minute to discharge between the two hand-ins."] = "",

	-- Step 125: Galvinquam Leafsyre
	-- {area:17145} Cradle of Tranquility · {npc:267109} Galvinquam Leafsyre · {npc:255683} Shalla'kal
	["North-east into the {area:17145}: {npc:267109} rests in the ruins south of {npc:255683}, on your way."] = "Kuzeydoğuya, {area:17145}'ye git: {npc:267109} yol üstünde, {npc:255683}'ın güneyindeki harabelerde dinlenir.",
	-- {quest:96991} Trail Assist · {npc:264795} Marn Euhorn · {area:16849} Summit of Eternity
	["{quest:96991}: for {npc:264795} at the {area:16849}, later in this guide"] = "{quest:96991}: bu rehberde daha sonra, {area:16849}'deki {npc:264795} için",

	-- Step 126: Jereman
	-- {npc:267158} Jereman
	["On to the old bridge over the Cradle: touch the crow effigy on it and {npc:267158} appears again."] = "Cradle'ın üzerindeki eski köprüye devam et: üstündeki karga heykelciğine dokun, {npc:267158} yeniden ortaya çıkar.",
	-- {quest:96964} A Clever Creature · {npc:259695} Renalard · {area:16866} Dae'gun
	["{quest:96964}: for {npc:259695} in {area:16866}, just ahead"] = "{quest:96964}: hemen ileride, {area:16866}'daki {npc:259695} için",

	-- Step 127: Johun "Punchy" Dillas
	-- {npc:249234} Johun "Punchy" Dillas · {area:16866} Dae'gun
	["North-east across the Cradle to {npc:249234}'s camp at the edge of {area:16866}."] = "Cradle'ı geçerek kuzeydoğuya, {area:16866}'un kenarındaki {npc:249234}'ın kampına git.",

	-- Step 128: Elaena Moonwhisper, Witherbeard and Yashiro
	-- {npc:263406} Elaena Moonwhisper · {npc:249052} Witherbeard · {npc:267121} Yashiro
	["{npc:263406}, {npc:249052} and {npc:267121}"] = "{npc:263406}, {npc:249052} ve {npc:267121}",
	-- {area:16866} Dae'gun · {npc:263406} Elaena Moonwhisper · {npc:249052} Witherbeard · {npc:267121} Yashiro
	["Into {area:16866}, north of the Cradle: the ruins of a Horde base, now held by demons. {npc:263406} and {npc:249052} camp at its western edge; {npc:267121}, a blademaster, waits a little east of them. Doomguards (elites, levels 58-59) walk among the demons: pull carefully."] = "Cradle'ın kuzeyindeki {area:16866}'a gir: artık iblislerin tuttuğu bir Horde üssünün harabeleri. {npc:263406} ve {npc:249052} batı kenarında kamp kurmuş; bir kılıç ustası olan {npc:267121} onların biraz doğusunda bekler. İblislerin arasında Doomguards (elitler, 58-59. seviye) dolaşır: dikkatli çek.",

	-- Step 129: Maerion Thaelemaches
	-- {npc:267097} Maerion Thaelemaches · {area:16866} Dae'gun · {quest:97009} Maerion's Misery · {npc:267439} Doomguard Xarkul
	-- plural, as words: Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	["North-east to {npc:267097} at the northern ruins of {area:16866}: take {quest:97009} so the Defiling Hounds drop their spikes while you work the other errands here.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps, and {npc:267439}, an elite (level 61), walks this corner: give them room."] = "Kuzeydoğuya, {area:16866}'un kuzey harabelerindeki {npc:267097} ile konuşmaya git: buradaki diğer işleri yaparken Defiling Hounds dikenlerini düşürsün diye {quest:97009} görevini al.\nDikkat: Legion Hulks (60, nadir elitler) {area:16866} kamplarında ağır adımlarla dolaşır, elit (61. seviye) {npc:267439} de bu köşede geziniyor: onlardan uzak dur.",

	-- Step 130: Renalard
	-- {area:16866} Dae'gun · {npc:259695} Renalard
	["South-east across {area:16866} to {npc:259695}, the wild god, indoors at its south-eastern edge."] = "{area:16866}'u geçerek güneydoğuya, güneydoğu kenarında bir binanın içindeki vahşi tanrı {npc:259695}'a git.",
	-- {quest:92335} Ashes of the Legion Ascent · {npc:256222} Ketharas
	["{quest:92335}: for {npc:256222}, later in this guide"] = "{quest:92335}: bu rehberde daha sonra {npc:256222} için",

	-- Step 131: Dae'gun
	-- {area:16866} Dae'gun · {npc:259695} Renalard · {npc:265788} Kal'tinzan · {item:253249} Horde Flag · {object:656786} Troll Remains · {quest:96998} Tribal Colors · {npc:255183} Jezerelle the Swaying · {npc:267439} Doomguard Xarkul
	-- plural, as words: Felguard Sentinels = {npc:249229} Felguard Sentinel · Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	-- was: ["Work west back through {area:16866}: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it. Light the two bonfires on your way, scout the Horde tower in the middle, take Azgalor's ashes west of the tower, and pick up the abandoned supplies, a few just north-west of {npc:259695} and the rest in the western half: {npc:259695}'s tuft of fur, used on a demon, distracts it while you take them.\nHorde: the demons here also drop the Scraps of Horde Heraldry for {npc:265788}, the old {item:253249} stands in the camp north of the south bonfire, and the {object:656786} at the camp's eastern edge start {quest:96998}.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps: give them room. {npc:255183} (61, rare) walks the camp north of the south bonfire: keep away from her.\nCareful: Doomguards (elites, 58-59) stand among the demons, and {npc:267439} (elite, 61) walks the camp: pull the hounds and sentinels to you, away from them."] = "{area:16866} içinden geri, batıya doğru ilerle: Felguard Sentinels ve Defiling Hounds her yerde; özü tazılar taşır, Horde üssünün molozları (tel, hurda ve gübre) ise her yere dağılmış. Yol üstünde iki şenlik ateşini yak, ortadaki Horde kulesini keşfet, kulenin batısında Azgalor'un küllerini al ve terk edilmiş malzemeleri topla: birkaçı {npc:259695}'ın hemen kuzeybatısında, gerisi batı yarısında. {npc:259695}'ın tutam kürkünü bir iblis üzerinde kullanırsan, sen malzemeleri alırken onun dikkatini dağıtır.\nHorde: buradaki iblisler {npc:265788} için Scraps of Horde Heraldry de düşürür; eski {item:253249} güney şenlik ateşinin kuzeyindeki kampta durur ve kampın doğu kenarındaki {object:656786} {quest:96998} görevini başlatır.\nDikkat: Legion Hulks (60, nadir elitler) {area:16866} kamplarında ağır adımlarla dolaşır: onlardan uzak dur. {npc:255183} (61, nadir) güney şenlik ateşinin kuzeyindeki kampta dolaşır: ondan uzak dur.\nDikkat: iblislerin arasında Doomguards (elitler, 58-59) durur ve {npc:267439} (elit, 61) kampta dolaşır: tazıları ve nöbetçileri onlardan uzağa, kendine çek."
	["Work west back through {area:16866}: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it. Light the two bonfires on your way, scout the Horde tower in the middle, take Azgalor's ashes west of the tower, and pick up the abandoned supplies, a few just north-west of {npc:259695} and the rest in the western half: {npc:259695}'s tuft of fur, used on a demon, distracts it while you take them.\nHorde: the demons here also drop the Scraps of Horde Heraldry for {npc:265788}, the old {item:253249} stands in the camp north of the south bonfire (pull the Felguard Sentinels around it one at a time), and the {object:656786} at the camp's eastern edge start {quest:96998}.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps: give them room. {npc:255183} (61, rare) walks the camp north of the south bonfire: keep away from her.\nCareful: Doomguards (elites, 58-59) stand among the demons, and {npc:267439} (elite, 61) walks the camp: pull the hounds and sentinels to you, away from them."] = "",
	["light it"] = "yak",
	["scout the Horde tower"] = "Horde kulesini keşfet",
	-- {object:656786} Troll Remains · {quest:96998} Tribal Colors · {npc:244511} Zet'gan · {area:16848} Elderwild
	["{object:656786}: {quest:96998}, for {npc:244511} in {area:16848}; keep it"] = "{object:656786}: {quest:96998}, {area:16848} bölgesindeki {npc:244511} için; elinde tut",

	-- Step 133: Drawing Down the Malevolent
	-- {npc:263394} Bethra'zel the Feeble · {npc:252457} Mazzogore · {npc:263406} Elaena Moonwhisper
	["{npc:263394} and {npc:252457} are level 60 elites until {npc:263406}'s eye drains them: drain each one first, then fight it. Drained, they are no longer elite and you can take them alone; players in our recordings killed both once drained."] = "{npc:263394} ve {npc:252457}, {npc:263406}'ın gözü güçlerini emene kadar 60. seviye elittir: önce her birinin gücünü em, sonra onunla savaş. Gücü emildiğinde artık elit değildir ve tek başına alt edebilirsin; kayıtlarımızdaki oyuncular güçleri emildikten sonra ikisini de öldürdü.",

	-- Step 135: Bethra'zel the Feeble
	-- {npc:263394} Bethra'zel the Feeble · {npc:252457} Mazzogore · {npc:267439} Doomguard Xarkul · {area:16866} Dae'gun
	-- plural, as words: Legion Hulks = {npc:249238} Legion Hulk
	["{npc:263394} and {npc:252457} are level 60 elites until {npc:263394} is drained. {npc:267439}, a level 61 elite, patrols this corner of {area:16866}.\nLegion Hulks (level 60 rare elites) roam {area:16866}'s camps."] = "{npc:263394} ve {npc:252457}, {npc:263394}'ın gücü emilene kadar 60. seviye elittir. {area:16866}'un bu köşesinde 61. seviye elit {npc:267439} devriye gezer.\nLegion Hulk'lar (60. seviye nadir elitler) {area:16866} kamplarında dolaşır.",

	-- Step 136: Maerion Thaelemaches
	-- {npc:267097} Maerion Thaelemaches · {area:16866} Dae'gun · {npc:263394} Bethra'zel the Feeble · {npc:267439} Doomguard Xarkul
	-- plural, as words: Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	["North-east back to {npc:267097}, in the corner of {area:16866} where {npc:263394} stands: the Defiling Hounds around him drop any spikes you still need.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps, and {npc:267439}, an elite (level 61), walks this corner: give them room."] = "Kuzeydoğuya geri dön: {npc:267097}, {area:16866}'un {npc:263394}'ın durduğu köşesinde bekliyor; çevredeki Defiling Hounds hâlâ ihtiyacın olan dikenleri düşürür.\nDikkat: Legion Hulks (60, nadir elitler) {area:16866} kamplarında ağır adımlarla dolaşır, elit (61. seviye) {npc:267439} de bu köşede geziniyor: onlardan uzak dur.",

	-- Step 137: Blind Vengeance
	-- {npc:252457} Mazzogore
	["South-west to the Horde Mage Tower, on the way to {npc:252457}: climb to the top floor to signal the attack.\nCareful: Doomguards (elites, 58-59) patrol the ground around the tower's base: slip inside cleanly."] = "",
	-- plural, as words: Explosive Runeshards = {item:276145} Explosive Runeshard
	["Explosive Runeshards detonated"] = "",

	-- Step 138: Mazzogore
	-- {npc:252457} Mazzogore · {area:16866} Dae'gun · {npc:263394} Bethra'zel the Feeble
	["South-west to {npc:252457}, in the middle of {area:16866}: drain him with the eye first, as {npc:263394}, then kill him. Undrained, he is a level 60 elite.\nCareful: Doomguards (elites, 58-59) stand around him: pull him out to you."] = "Güneybatıya, {area:16866}'un ortasındaki {npc:252457}'e git: {npc:263394}'da olduğu gibi önce gözle gücünü em, sonra onu öldür. Gücü emilmemişken 60. seviye elittir.\nDikkat: çevresinde Doomguards (elitler, 58-59) durur: onu dışarıya, kendine çek.",
	["Weaken him first"] = "Önce onu zayıflat",

	-- Step 139: Elaena Moonwhisper
	-- {quest:96025} As the Crow Flies · {npc:254915} Thisalee Crow
	["{quest:96025}: for {npc:254915} at the Summit"] = "{quest:96025}: Summit'teki {npc:254915} için",

	-- Step 140: Maerion Thaelemaches
	-- {area:16866} Dae'gun · {npc:267097} Maerion Thaelemaches · {npc:259695} Renalard
	["East back across {area:16866} to {npc:267097} before heading south to {npc:259695}."] = "",

	-- Step 141: Renalard
	-- {npc:259695} Renalard
	["South-east to {npc:259695}."] = "Güneydoğuya, {npc:259695}'a git.",

	-- Step 142: The Summit of Eternity
	-- {area:16849} Summit of Eternity
	["The {area:16849}"] = "{area:16849}",
	-- {area:16849} Summit of Eternity · {npc:41861} Fayran Elthas · {npc:264795} Marn Euhorn · {npc:243855} Toron Rockhoof · {npc:254915} Thisalee Crow · {npc:40833} Tiala Whitemane · {npc:243815} Sebelia
	["East up to the {area:16849}, the druids' camp. {npc:41861}, the flight master, stands at its north end; {npc:264795}, {npc:243855} and {npc:254915} along the path south; {npc:40833} indoors next to Thisalee; {npc:243815}, the innkeeper, at the south-east end."] = "Doğuya, Druid'lerin kampı olan {area:16849}'ye çık. Uçuş ustası {npc:41861} kuzey ucunda durur; {npc:264795}, {npc:243855} ve {npc:254915} güneye giden patika boyunca; {npc:40833} içeride, Thisalee'nin yanında; hancı {npc:243815} ise güneydoğu ucunda.",
	-- {npc:41861} Fayran Elthas
	["{npc:41861}, at the flight point"] = "{npc:41861}, uçuş noktasında",
	-- {npc:243815} Sebelia · {quest:93197} Mending Communications · {npc:11118} Innkeeper Vizzie · {area:2255} Everlook
	["{npc:243815}: {quest:93197}: for {npc:11118} in {area:2255}, at the end"] = "{npc:243815}: {quest:93197}: sonda, {area:2255}'taki {npc:11118} için",

	-- Step 144: As the Crow Flies
	-- {npc:254915} Thisalee Crow · {npc:263406} Elaena Moonwhisper
	["{npc:254915}, at the Summit, for {npc:263406}'s message."] = "{npc:263406}'ın mesajı için Summit'teki {npc:254915}.",

	-- Step 145: The Summit's Blackthorne quests
	["The Summit's Blackthorne quests"] = "Summit'in Blackthorne görevleri",
	-- {npc:260674} Ve'han Talongrasp
	["A group stop: the Blackthorne camps north-east of the Summit hold elite Outrunners, Priests and a Courier (60) as often as the Cultists and Adepts, with {npc:260674} (60, elite) in the middle and Ghansurok (61, elite) on the ridge. Grouping up is encouraged, look for people to do it with. Skip these if you are alone."] = "Grupla yapılacak bir durak: Summit'in kuzeydoğusundaki Blackthorne kamplarında Cultists ve Adepts kadar sık elit Outrunners, Priests ve bir Courier (60) bulunur; ortada {npc:260674} (60, elit), sırtta da Ghansurok (61, elit) var. Grup kurman önerilir; birlikte yapacak oyuncu ara. Yalnızsan bunları atla.",

	-- Step 146: Fly to the Tainted Foothills
	-- {npc:260626} Bluebell · {npc:249235} Kaylaena Springwhisper · {npc:256222} Ketharas
	["Fly down to {npc:260626} for {npc:249235} and {npc:256222}."] = "{npc:249235} ve {npc:256222} için aşağıya, {npc:260626}'e uç.",

	-- Step 147: Kaylaena Springwhisper's workshop
	["North to the workshop. Turn the two gears and connect the two battery terminals on both sides of her glaive thrower. Ghansurok, the elite chimaera (level 61), prowls around the workshop: watch for him while you work."] = "Kuzeye, atölyeye git. Glaive fırlatıcısının iki yanındaki iki dişliyi çevir ve iki akü kutbunu bağla. Elit kimera Ghansurok (61. seviye) atölyenin çevresinde dolaşır: çalışırken ona dikkat et.",

	-- Step 148: Ketharas
	["South-east to the Hermit's Abode with what the wild gods and Omnuron gave you."] = "Vahşi tanrıların ve Omnuron'un sana verdikleriyle güneydoğuya, Hermit's Abode'a git.",

	-- Step 152: Final Death, still not done
	-- {quest:92591} Final Death
	["{quest:92591}, still not done"] = "{quest:92591}, hâlâ bitmedi",
	-- {area:16868} Mourning's Rest · {quest:92591} Final Death
	["Still under 58 after the second pass through {area:16868}? Abandon {quest:92591}: the route doesn't come back for it."] = "{area:16868}'ten ikinci kez geçtikten sonra hâlâ 58. seviyenin altında mısın? {quest:92591} görevini iptal et: rota onun için geri dönmüyor.",

	-- Step 153: Final Death, still not done
	-- {quest:92592} Final Death
	["{quest:92592}, still not done"] = "{quest:92592}, hâlâ bitmedi",
	-- {area:16868} Mourning's Rest · {quest:92592} Final Death
	["Still under 58 after the second pass through {area:16868}? Abandon {quest:92592}: the route doesn't come back for it."] = "{area:16868}'ten ikinci kez geçtikten sonra hâlâ 58. seviyenin altında mısın? {quest:92592} görevini iptal et: rota onun için geri dönmüyor.",

	-- Step 154: Back to Elderwild
	-- {area:16848} Elderwild
	["Back to {area:16848}"] = "{area:16848} bölgesine geri dön",
	-- {area:16848} Elderwild · {npc:265788} Kal'tinzan · {npc:244511} Zet'gan
	["Horde: ride west across the foothills and north up the valley to {area:16848}, about four minutes, for {npc:265788}'s flags, {npc:244511}'s amulet and his war paint wrap, then back up to the Summit."] = "Horde: {npc:265788}'ın bayrakları, {npc:244511}'ın tılsımı ve savaş boyası sargısı için dağ eteklerini geçerek batıya, sonra vadiden kuzeye, {area:16848} bölgesine git (yaklaşık dört dakika), ardından Summit'e geri çık.",
	-- {npc:244511} Zet'gan · {quest:96999} Wrap Return · {npc:3187} Tai'tasi · {area:367} Sen'jin Village · {zone:1411} Durotar
	["{npc:244511}: {quest:96999}, for {npc:3187} in {area:367}, {zone:1411}; take it only if you'll pass by"] = "{npc:244511}: {quest:96999}, {zone:1411} bölgesinde, {area:367}'deki {npc:3187} için; yalnızca oradan geçeceksen al",

	-- Step 155: Back to Elderwild
	-- {npc:244517} Sefira Everbright · {area:16848} Elderwild
	["Alliance: the amulet from the second pass goes to {npc:244517}: ride west across the foothills and north up the valley to {area:16848}, about four minutes, then back up to the Summit."] = "Alliance: ikinci geçişten gelen tılsım {npc:244517}'a gider: dağ eteklerini geçerek batıya, sonra vadiden kuzeye, {area:16848} bölgesine git (yaklaşık dört dakika), ardından Summit'e geri çık.",

	-- Step 157: To the Summit of Eternity
	-- {npc:244517} Sefira Everbright · {npc:254915} Thisalee Crow
	["{npc:244517}: for {npc:254915} at the Summit, next"] = "{npc:244517}: sırada, Summit'teki {npc:254915} için",

	-- Step 158: To the Summit of Eternity
	-- {npc:244511} Zet'gan · {npc:254915} Thisalee Crow
	["{npc:244511}: for {npc:254915} at the Summit, next"] = "{npc:244511}: sırada, Summit'teki {npc:254915} için",

	-- Step 159: Zet'gan
	-- {quest:92446} Head Scratcher
	["{quest:92446}'s claws"] = "{quest:92446}'ın pençeleri",

	-- Step 160: Tiala Whitemane
	-- {area:16849} Summit of Eternity · {npc:40833} Tiala Whitemane · {npc:254915} Thisalee Crow
	["Back up to the {area:16849}: {npc:40833} waits indoors next to {npc:254915}."] = "",

	-- Step 161: Thisalee Crow
	-- {npc:254915} Thisalee Crow · {npc:40833} Tiala Whitemane
	["{npc:254915}, next to {npc:40833} at the Summit."] = "Summit'te, {npc:40833}'in yanındaki {npc:254915}.",

	-- Step 162: Cleansing Winds
	-- plural, as words: Mountain Squallclimbers = {npc:249491} Mountain Squallclimber · Wildbreath Chimaeroks = {npc:249490} Wildbreath Chimaerok
	["Hunt Mountain Squallclimbers (level 58) on the slopes east of the Summit camp and Wildbreath Chimaeroks (level 58) west and south-west of the Blackthorne camps, staying clear of the Blackthorne cultists and their elites to the north."] = "",

	-- Step 164: Arch Absolution
	-- {npc:264795} Marn Euhorn
	["Ride north-east to Archimonde's remains and let {npc:264795}'s incense ward the air around them, keeping west of the Blackthorne elites."] = "",

	-- Step 167: The Blackthorne camps
	["The Blackthorne camps"] = "Blackthorne kampları",
	-- {npc:260674} Ve'han Talongrasp · {npc:40833} Tiala Whitemane
	-- was: ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\n{npc:40833}'s staff strips a Pact member's ward, and Cultists and Adepts count for Thisalee too. The Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Blackthorne tarikatçıları Summit'in kuzeydoğusundaki yamaçlarda kamp kurmuştur (60. seviye; aralarında elit Outrunners, Priests ve bir Courier de var: dikkatli çek). Onlara liderlik eden elit (60. seviye) {npc:260674} aralarında durur: ona dokunma. Elit bir kimera (61. seviye) olan Ghansurok da kampların kuzeyindeki sırtta dolaşır.\n{npc:40833}'in asası bir Pact üyesinin korumasını kaldırır; Cultists ve Adepts de Thisalee için sayılır. Kris hançerini Cultists, asayı Adepts taşır; diken tohumları oradaki ormanda bulunur, hipogriflerle kimeralar da çevredeki bütün yamaçlarda dolaşır. Kayıtlarımızda henüz tamamlanmadı: burada bir şey yanlışsa bize bildir."
	["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\n{npc:40833}'s staff strips a Pact member's ward, and Cultists and Adepts count for Thisalee too. The Cultists carry the kris and the Adepts the staff, and the thorn seeds lie in the woods there."] = "",

	-- Step 168: The Blackthorne camps
	-- {npc:260674} Ve'han Talongrasp
	-- was: ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\nThe Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Blackthorne tarikatçıları Summit'in kuzeydoğusundaki yamaçlarda kamp kurmuştur (60. seviye; aralarında elit Outrunners, Priests ve bir Courier de var: dikkatli çek). Onlara liderlik eden elit (60. seviye) {npc:260674} aralarında durur: ona dokunma. Elit bir kimera (61. seviye) olan Ghansurok da kampların kuzeyindeki sırtta dolaşır.\nKris hançerini Cultists, asayı Adepts taşır; diken tohumları oradaki ormanda bulunur, hipogriflerle kimeralar da çevredeki bütün yamaçlarda dolaşır. Kayıtlarımızda henüz tamamlanmadı: burada bir şey yanlışsa bize bildir."
	["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\nThe Cultists carry the kris and the Adepts the staff, and the thorn seeds lie in the woods there."] = "",

	-- Step 171: Fly to Everlook
	-- {npc:41861} Fayran Elthas · {area:2255} Everlook
	["{npc:41861} flies you to {area:2255}."] = "{npc:41861} seni {area:2255}'a uçurur.",

	-- Step 172: Innkeeper Vizzie
	-- {npc:11118} Innkeeper Vizzie · {area:2255} Everlook · {zone:1452} Winterspring
	["{npc:11118} is in {area:2255}'s inn. She has more mail for you in {zone:1452}, outside this guide."] = "{npc:11118}, {area:2255} hanında. {zone:1452} bölgesinde senin için başka postaları da var, bu rehberin dışında.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back up to the {area:16849}: {npc:260626}, at the ancients' outpost, flies there, and your Hearthstone is bound there."] = "{area:16849}'ye geri çık: kadimlerin karakolundaki {npc:260626} oraya uçurur, Hearthstone'un da oraya bağlı.",
	-- ["His pack fell just north of the tree. Its safety lock takes half a minute to discharge between the two hand-ins."] = "Çantası ağacın hemen kuzeyine düştü. İki teslim arasında güvenlik kilidinin boşalması yarım dakika sürer.",
	-- ["Indoors at the Summit, next to {npc:254915}."] = "Summit'te, içeride, {npc:254915}'nun yanında.",
	-- ["Into the burrow for the elders, {npc:260661} and {npc:256660}."] = "Yaşlılar {npc:260661} ve {npc:256660} için ine gir.",
	-- ["New in Forever: this guide follows what players did on {area:616}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{area:616} lies south of {zone:1452}. Fly to {area:2255} (from Theramore on the Alliance route; the Horde route already ends there), bind your Hearthstone at the inn (partway through this guide {npc:256222} sends you to {area:493}, and the way there starts in {area:2255}), then ride south down the road through {area:2249} and on through {area:2256}, which leads up into {area:616}.\nCareful: elites stand along the whole way in. Frostmaul Giants and Preservers (59-60) flank the road through {area:2249}, and Hederine Slayers, Initiates and Manastalkers (57-58) line {area:2256} from its mouth to the zone line, with {npc:10201} (61) on its east side. Follow the arrows' line at full speed, never stop or fight on the way, and don't turn off it."] = "Forever'da yeni: bu rehber, oyuncuların {area:616}'da yaptıklarını izler. Bir adım yanlışsa Polestar'ın Discord'unda ya da GitHub'ında bize bildir ve hangi adım olduğunu yaz.\n{area:616}, {zone:1452}'in güneyindedir. {area:2255}'a uç (Alliance rotasında Theramore'dan; Horde rotası zaten orada biter), handa Hearthstone'unu buraya bağla (bu rehberin ortalarında {npc:256222} seni {area:493}'e gönderir ve oraya giden yol {area:2255}'ta başlar), sonra yolda güneye, {area:2249}'dan geçerek ilerle ve {area:616}'a tırmanan {area:2256}'dan geçerek devam et.\nDikkat: giriş yolunun tamamı boyunca elitler durur. {area:2249}'dan geçen yolun iki yanında Frostmaul Giants ve Preservers (59-60) var; {area:2256} boyunca, ağzından bölge sınırına kadar Hederine Slayers, Initiates ve Manastalkers (57-58) dizilir, doğu tarafında da {npc:10201} (61) bekler. Okların çizdiği hattı tam hızla izle, yolda asla durma ya da savaşma ve bu hattan sapma.",
	-- ["South-west to {npc:263426}, in the middle of {area:16866}: drain him with the eye first, as {npc:263394}, then kill him. Undrained, he is a level 60 elite.\nCareful: Doomguards (elites, 58-59) stand around him: pull him out to you."] = "Güneybatıya, {area:16866}'un ortasındaki {npc:263426}'e git: {npc:263394}'da olduğu gibi önce gözle gücünü em, sonra onu öldür. Gücü emilmemişken 60. seviye elittir.\nDikkat: çevresinde Doomguards (elitler, 58-59) durur: onu dışarıya, kendine çek.",
	-- ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\nThe Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Blackthorne tarikatçıları Summit'in kuzeydoğusundaki yamaçlarda kamp kurmuştur (60. seviye; aralarında elit Outrunners, Priests ve bir Courier de var: dikkatli çek). Onlara liderlik eden elit (60. seviye) {npc:260674} aralarında durur: ona dokunma. Elit bir kimera (61. seviye) olan Ghansurok da kampların kuzeyindeki sırtta dolaşır.\nKris hançerini Cultists, asayı Adepts taşır; diken tohumları oradaki ormanda bulunur, hipogriflerle kimeralar da çevredeki bütün yamaçlarda dolaşır. Kayıtlarımızda henüz tamamlanmadı: burada bir şey yanlışsa bize bildir.",
	-- ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\n{npc:40833}'s staff strips a Pact member's ward, and Cultists and Adepts count for Thisalee too. The Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Blackthorne tarikatçıları Summit'in kuzeydoğusundaki yamaçlarda kamp kurmuştur (60. seviye; aralarında elit Outrunners, Priests ve bir Courier de var: dikkatli çek). Onlara liderlik eden elit (60. seviye) {npc:260674} aralarında durur: ona dokunma. Elit bir kimera (61. seviye) olan Ghansurok da kampların kuzeyindeki sırtta dolaşır.\n{npc:40833}'in asası bir Pact üyesinin korumasını kaldırır; Cultists ve Adepts de Thisalee için sayılır. Kris hançerini Cultists, asayı Adepts taşır; diken tohumları oradaki ormanda bulunur, hipogriflerle kimeralar da çevredeki bütün yamaçlarda dolaşır. Kayıtlarımızda henüz tamamlanmadı: burada bir şey yanlışsa bize bildir.",
	-- ["The Scourge hold the ruins of {area:16868}, east of {area:16848}: Fleshflay Raveners and Forgotten Soldiers everywhere, Eternal Sentries among them.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way.\nCareful: Grimroot, the elite treant (level 60), walks the slopes on the way in. He leaves you alone unless you hit him: give him room."] = "{area:16848} bölgesinin doğusundaki {area:16868} harabelerini Scourge tutar: her yerde Fleshflay Raveners ve Forgotten Soldiers, aralarında da Eternal Sentries var.\nDikkat: Death Wailers (61, nadir elitler) {area:16868} üzerinde süzülür: yollarından çekil.\nDikkat: elit treant Grimroot (60. seviye) giriş yolundaki yamaçlarda dolaşır. Ona vurmadıkça sana dokunmaz: ondan uzak dur.",
	-- ["The pinecones lie under the healthy trees just south of the bone pile, on the scar's south-western rim, and a few east of the Crow."] = "Kozalaklar, kemik yığınının hemen güneyinde, yarığın güneybatı kenarındaki sağlıklı ağaçların altında durur; birkaçı da Crow'nun doğusunda.",
	-- ["The slimes are thickest in the scar's south-western corner."] = "Balçıklar en çok yarığın güneybatı köşesinde.",
	-- ["The sun-bleached bones lie all over {area:16868}; the Fleshflay Raveners there carry the drop of stolen life.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way. Spectral Frostwyrms (61, elites) circle over the meadows around it: keep out from under them."] = "Güneşte ağarmış kemikler {area:16868}'in her yerinde; oradaki Fleshflay Raveners çalınmış yaşam damlasını taşır.\nDikkat: Death Wailers (61, nadir elitler) {area:16868} üzerinde süzülür: yollarından çekil. Spectral Frostwyrms (61, elitler) çevresindeki çayırların üzerinde daireler çizer: altlarına girme.",
	-- ["Up to the {area:16849}"] = "{area:16849}'ye çık",
	-- ["West across the slope from the scar: {npc:278305} waits alone."] = "Yarıktan yamacı aşarak batıya git: {npc:278305} orada tek başına bekliyor.",
	-- ["West along the southern slopes to {area:17144}: {npc:249549}, a gnome test pilot, hangs tangled up in a tree. A sturdy branch lies just south of him."] = "Güney yamaçları boyunca batıya, {area:17144}'e git: Gnome bir test pilotu olan {npc:249549}, bir ağaca dolanmış halde asılı duruyor. Hemen güneyinde sağlam bir dal var.",
	-- ["Work west back through {area:16866}: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it. Light the two bonfires on your way, scout the Horde tower in the middle, take Azgalor's ashes west of the tower, and pick up the abandoned supplies, a few just north-west of {npc:259695} and the rest in the western half: {npc:259695}'s tuft of fur, used on a demon, distracts it while you take them.\nHorde: the demons here also drop the Scraps of Horde Heraldry for {npc:265788}, the old {item:253249} stands in the camp north of the south bonfire, and the {object:656786} at the camp's eastern edge start {quest:96998}.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps: give them room. {npc:255183} (61, rare) walks the camp north of the south bonfire: keep away from her.\nCareful: Doomguards (elites, 58-59) stand among the demons, and {npc:267439} (elite, 61) walks the camp: pull the hounds and sentinels to you, away from them."] = "{area:16866} içinden geri, batıya doğru ilerle: Felguard Sentinels ve Defiling Hounds her yerde; özü tazılar taşır, Horde üssünün molozları (tel, hurda ve gübre) ise her yere dağılmış. Yol üstünde iki şenlik ateşini yak, ortadaki Horde kulesini keşfet, kulenin batısında Azgalor'un küllerini al ve terk edilmiş malzemeleri topla: birkaçı {npc:259695}'ın hemen kuzeybatısında, gerisi batı yarısında. {npc:259695}'ın tutam kürkünü bir iblis üzerinde kullanırsan, sen malzemeleri alırken onun dikkatini dağıtır.\nHorde: buradaki iblisler {npc:265788} için Scraps of Horde Heraldry de düşürür; eski {item:253249} güney şenlik ateşinin kuzeyindeki kampta durur ve kampın doğu kenarındaki {object:656786} {quest:96998} görevini başlatır.\nDikkat: Legion Hulks (60, nadir elitler) {area:16866} kamplarında ağır adımlarla dolaşır: onlardan uzak dur. {npc:255183} (61, nadir) güney şenlik ateşinin kuzeyindeki kampta dolaşır: ondan uzak dur.\nDikkat: iblislerin arasında Doomguards (elitler, 58-59) durur ve {npc:267439} (elit, 61) kampta dolaşır: tazıları ve nöbetçileri onlardan uzağa, kendine çek.",
}
