-- Turkish (trTR): the guide forever/alliance/30-40/05-arathi-highlands (forever/alliance/30-40/05-arathi-highlands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1435} Swamp of Sorrows · {area:271} Southshore
	["{zone:1435} first, then north to {area:271}, Alterac and Arathi. For characters of 37 to 39."] = "",

	-- Step 1: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "{area:42}'a uç",
	-- {npc:6790} Innkeeper Trelayne · {zone:1435} Swamp of Sorrows
	["{npc:6790}, Scarlet Raven Tavern: the way back from the {zone:1435}"] = "",

	-- Step 3: Watcher Biggs
	-- {npc:5476} Watcher Biggs · {npc:217412} Amaryllis Webb · {quest:93176} My Little Friends
	["{npc:5476} guards the road junction in the west of the swamp. {npc:217412} stands a short way north of him.\n{npc:217412} may not be here on Forever: if {npc:217412} doesn't offer {quest:93176}, skip it."] = "{npc:5476} bataklığın batısındaki yol kavşağını korur. {npc:217412} onun biraz kuzeyinde durur.\n{npc:217412} Forever'da burada olmayabilir: {npc:217412} sana {quest:93176} görevini sunmazsa atla.",
	-- {npc:217412} Amaryllis Webb · {zone:1443} Desolace
	["{npc:217412}: three critters to catch in Arathi, {zone:1443} and Stranglethorn"] = "{npc:217412}: Arathi, {zone:1443} ve Stranglethorn'da yakalanacak üç küçük hayvan",

	-- Step 4: The western swamp
	["The western swamp"] = "Bataklığın batısı",
	-- plural, as words: Sorrow Spinners = {npc:858} Sorrow Spinner · Swamp Jaguars = {npc:767} Swamp Jaguar
	["Young crocolisks, Sorrow Spinners and Swamp Jaguars all roam the swamp around the road."] = "Genç crocolisk'ler, Sorrow Spinners ve Swamp Jaguars yolun çevresindeki bataklıkta dolaşır.",
	-- {npc:767} Swamp Jaguar · {npc:5476} Watcher Biggs · {npc:14448} Molt Thorn
	["{npc:767}, around {npc:5476} away from {npc:14448} (42)"] = "",

	-- Step 6: Father Tuttle
	-- {npc:255597} Father Tuttle · {area:657} Harborage
	["North-west of Watcher Biggs, {npc:255597} (level 34) waits by the road: lead him north to the {area:657}, on your way there. Stay close to him and clear what attacks him; if he falls, abandon the quest and go on."] = "Watcher Biggs'in kuzeybatısında {npc:255597} (34. seviye) yol kenarında bekliyor: oraya giderken onu kuzeye, {area:657}'a götür. Ona yakın dur ve ona saldıranları temizle; ölürse görevi iptal et ve yoluna devam et.",

	-- Step 7: Harborage
	-- {area:657} Harborage · {npc:254775} Karana · {npc:254770} Pelluk · {npc:1776} Magtoor · {area:76} Fallow Sanctuary
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["Follow the road north to the draenei of the {area:657}. {npc:254775} and {npc:254770} stand beside {npc:1776}: their Lost Ones are the ones you meet in the {area:76} anyway."] = "Yolu izleyerek kuzeye, {area:657}'daki draenei'lere git. {npc:254775} ve {npc:254770}, {npc:1776}'un yanında duruyor: istedikleri Lost Ones zaten {area:76}'de karşılaşacağın yaratıklar.",
	-- {npc:1776} Magtoor · {npc:255597} Father Tuttle
	["{npc:1776}: {npc:255597}'s escort"] = "{npc:1776}: {npc:255597}'ın eskortu",

	-- Step 8: Fallow Sanctuary
	-- {area:76} Fallow Sanctuary · {quest:1389} Draenethyst Crystals · {npc:254797} Lost One · {npc:254775} Karana · {npc:254770} Pelluk · {item:258530} Lucky Lure · {quest:1392} Noboru the Cudgel · {npc:1776} Magtoor
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["East along the road to the {area:76}. The {quest:1389} are the glowing blue crystals among the Lost Ones' tents: click them. Any {npc:254797} counts for {npc:254775}, and the Lost One Fishermen on the sanctuary's west side carry {npc:254770}'s {item:258530}. {quest:1392} walks a long path through the ruins; his cudgel starts a quest for {npc:1776}. Don't wait for him.\nCareful: Noboru is level 39, two over you here: fight him only with a friend or from level 38; otherwise let him pass."] = "Yol boyunca doğuya, {area:76}'ye git. {quest:1389}, Lost One çadırlarının arasındaki parlayan mavi kristallerdir: onlara tıkla. Her {npc:254797}, {npc:254775} için sayılır; sığınağın batı tarafındaki Lost One Fishermen de {npc:254770}'un istediği {item:258530} eşyasını taşır. {quest:1392} harabelerin içinden uzun bir yol izler; sopası {npc:1776} için bir görev başlatır. Onu bekleme.\nDikkat: Noboru 39. seviye, buradaki seviyenin iki üstünde: onunla yalnızca bir arkadaşınla ya da 38. seviyeden itibaren dövüş; yoksa geçip gitmesine izin ver.",
	-- {quest:1392} Noboru the Cudgel
	["from {quest:1392}: he walks a path through the ruins"] = "{quest:1392}'dan: harabelerin içinde bir yol boyunca yürür",
	-- {item:6071} Draenethyst Crystal
	["{item:6071}, the blue crystals by the tents"] = "{item:6071}, çadırların yanındaki mavi kristaller",
	-- {item:258530} Lucky Lure · {npc:757} Lost One Fisherman
	["{item:258530}, from a {npc:757}"] = "{item:258530}, bir {npc:757}'dan",
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["Lost Ones: Hunters, Muckdwellers, Seers and Riftseekers all count"] = "Lost Ones: Hunters, Muckdwellers, Seers ve Riftseekers, hepsi sayılır",

	-- Step 9: The Lost Caravan
	-- {area:76} Fallow Sanctuary · {npc:5391} Galen Goodward
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["The wrecked caravan's chest lies at the north end of the {area:76}, beside {npc:5391}'s cage.\nCareful: The camp is full of Lost Ones around level 38. They stand in linked groups of 2-3, many are casters, and they respawn quickly."] = "Parçalanmış kervanın sandığı {area:76}'nin kuzey ucunda, {npc:5391}'ın kafesinin yanında.\nDikkat: Kamp 38. seviye civarındaki Lost Ones ile dolu. Birbirine bağlı 2-3'lük gruplar halinde dururlar, çoğu büyücüdür ve hızla yeniden doğarlar.",

	-- Step 10: Galen Goodward
	-- {npc:5391} Galen Goodward
	-- plural, as words: Lost One Riftseekers = {npc:762} Lost One Riftseeker · Lost Ones = {npc:254797} Lost One
	["{npc:5391} is caged at the north end of the sanctuary. Free him and keep him alive on the walk out; his strongbox waits by the road afterwards. Careful: on the walk out the camp's Lost One Riftseekers (37-38) and their pets, with the Lost Ones around them, turn on {npc:5391}: clear the cage and the start of his path first, stay beside him and pull every attacker onto yourself. Many players lose him the first time; if he dies, abandon the quest and take it again at his cage."] = "{npc:5391} sığınağın kuzey ucunda kafeste. Onu serbest bırak ve çıkış yolunda hayatta tut; ardından kasası yol kenarında bekliyor. Dikkat: çıkış yolunda kampın Lost One Riftseekers yaratıkları (37-38) ve petleri, çevrelerindeki Lost Ones ile birlikte {npc:5391}'a saldırır: önce kafesi ve yolunun başını temizle, yanında kal ve her saldıranı kendi üzerine çek. Birçok oyuncu onu ilk seferde kaybeder; ölürse görevi iptal et ve kafesinin başında yeniden al.",

	-- Step 11: Harborage
	-- {npc:5391} Galen Goodward · {area:657} Harborage
	["West along the road from {npc:5391}'s strongbox to the {area:657}."] = "{npc:5391}'ın kasasından yol boyunca batıya, {area:657}'a git.",
	-- {npc:1776} Magtoor
	["{npc:1776}: Noboru's cudgel"] = "{npc:1776}: Noboru'nun sopası",
	-- {npc:1776} Magtoor · {quest:93464} The Visiting Mage · {npc:11863} Azore Aldamort · {zone:1443} Desolace
	["{npc:1776}: {quest:93464}, for {npc:11863} in {zone:1443}, on the {zone:1443} guide at the end of 30-40"] = "{npc:1776}: {quest:93464}, {zone:1443}'teki {npc:11863} için, 30-40 aralığının sonundaki {zone:1443} rehberinde",

	-- Step 12: Watcher Biggs
	-- {npc:5476} Watcher Biggs
	["South down the road to {npc:5476}, on the way west out of the swamp."] = "Bataklıktan batıya çıkarken yol boyunca güneye, {npc:5476}'e git.",

	-- Step 13: Duskwood
	-- {zone:1430} Deadwind Pass · {area:42} Darkshire
	["Back west through {zone:1430} to {area:42}."] = "{zone:1430} üzerinden batıya, {area:42}'a geri dön.",

	-- Step 14: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "{zone:1453}'e uç",

	-- Step 15: Stormwind
	-- {npc:1141} Angus Stern · {area:17203} Stormwind Harbor
	["{npc:1141}, {area:17203} road"] = "{npc:1141}, {area:17203} yolu",

	-- Step 16: Gakin the Darkbinder
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter
	["{npc:6122} waits in the {object:2164}'s cellar, in the {object:2101}."] = "{npc:6122}, {object:2101}'daki {object:2164}'in mahzeninde bekliyor.",

	-- Step 17: The Binding
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {zone:1453} Stormwind · {object:2101} Mage Quarter
	["{npc:6122} is in the cellar of the {object:2164}, in {zone:1453}'s {object:2101}."] = "{npc:6122}, {zone:1453}'deki {object:2101} içinde, {object:2164}'in mahzenindedir.",
	-- {npc:5677} Summoned Succubus
	["{npc:5677}, at the summoning circle"] = "{npc:5677}, çağırma çemberinde",
	-- {quest:65602} What Is Love?
	["{quest:65602}, if you took it"] = "{quest:65602}, aldıysan",
	-- {npc:185335} Summoned Incubus
	["{npc:185335}, at the same circle"] = "{npc:185335}, aynı çemberde",
	-- {npc:6122} Gakin the Darkbinder
	["{npc:6122} binds the incubus to you"] = "{npc:6122} incubus'u sana bağlar",

	-- Step 18: Stormwind
	-- {npc:12336} Brother Crowley
	["{npc:12336}, Cathedral of Light"] = "{npc:12336}, Cathedral of Light",

	-- Step 20: Stormwind
	-- {npc:1440} Milton Sheaf
	["{npc:1440}, the Royal Library in the keep"] = "{npc:1440}, kaledeki Royal Library",

	-- Step 21: Grimand Elmore
	-- {npc:1416} Grimand Elmore · {object:28027} Dwarven District · {area:2257} Deeprun Tram
	["{npc:1416} works at the forge in the {object:28027}, right beside the {area:2257}."] = "",

	-- Step 22: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "{zone:1455}'a giden tram",

	-- Step 23: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "{area:271}'a uç",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "{zone:1455} uçuş ustası",

	-- Step 24: Southshore
	-- {npc:2276} Magistrate Henry Maleb · {zone:1424} Hillsbrad Foothills
	["{npc:2276}, inside, if the {zone:1424} guide didn't take it: the Syndicate camp is on the way to Arathi"] = "{npc:2276}, içeride, {zone:1424} rehberinde almadıysan: Syndicate kampı Arathi yolunun üzerinde",

	-- Step 25: Shadowy Assassin
	-- {npc:2434} Shadowy Assassin · {area:271} Southshore · {npc:2276} Magistrate Henry Maleb
	["A {npc:2434} (37-38) lurks stealthed on the edge of {area:271}, and few players find him. Careful: he is a level or two over you; fight him only at full health, or leave him. His contract goes to {npc:2276}. Don't wait for him: the rest of this step doesn't need him."] = "{area:271}'un kenarında gizlenmiş bir {npc:2434} (37-38) pusuda bekler ve onu çok az oyuncu bulur. Dikkat: senden bir iki seviye yüksek; onunla yalnızca canın tamken dövüş ya da onu bırak. Taşıdığı sözleşme {npc:2276}'e gider. Onu bekleme: bu adımın geri kalanı için ona gerek yok.",
	-- {npc:2434} Shadowy Assassin
	["{npc:2434}, if you spot him"] = "{npc:2434}, görürsen",
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}, inside"] = "{npc:2276}, içeride",

	-- Step 27: Alterac Mountains
	["Syndicate camp"] = "Syndicate kampı",

	-- Step 28: Syndicate camp
	-- {area:271} Southshore · {area:272} Tarren Mill · {area:280} Strahnbrad · {zone:1416} Alterac Mountains
	-- plural, as words: Syndicate Wizards = {npc:2319} Syndicate Wizard
	["North out of {area:271} to the Syndicate camp on the Alterac border, west of {area:272} (Horde): its Footpads and Thieves are the Syndicate Maleb wants, and the documents lie in the camp. Then head back down to {area:271} to hand them in and pick up the {area:280} signet rings before sweeping {zone:1416}.\nCareful: a few Syndicate Wizards (34-35) stand among the tents and cast from range: pull them one at a time."] = "",

	-- Step 29: Southshore: Syndicate hand-in
	-- {area:271} Southshore
	["{area:271}: Syndicate hand-in"] = "",
	-- {area:271} Southshore · {npc:2276} Magistrate Henry Maleb · {npc:2277} Loremaster Dibbs · {zone:1416} Alterac Mountains
	["Back south to {area:271}: {npc:2276} and {npc:2277} in the town hall take the Syndicate camp's quests and send you north into {zone:1416}."] = "",
	-- {npc:2276} Magistrate Henry Maleb · {area:280} Strahnbrad
	["{npc:2276}: the signet rings are in {area:280}"] = "{npc:2276}: mühür yüzükleri {area:280} köyünde",
	-- {npc:1356} Prospector Stormpike · {zone:1455} Ironforge
	["For {npc:1356} in {zone:1455}, at the end of this guide"] = "Bu rehberin sonunda, {zone:1455}'daki {npc:1356} için",

	-- Step 31: Alterac Granite
	-- {area:1677} Gavin's Naze · {area:271} Southshore · {object:2714} Alterac Granite · {npc:2790} Grand Mason Marblesten · {zone:1455} Ironforge
	["Just south-west of {area:1677}, on the way up from {area:271}: gather five slabs of {object:2714} for {npc:2790} in {zone:1455}."] = "",

	-- Step 32: Gavin's Naze
	-- {area:271} Southshore · {area:280} Strahnbrad
	["Follow the road north out of {area:271} into the mountains. Mountain lions roam the slopes; the Syndicate in {area:280} wear the signet rings."] = "Yolu izleyerek {area:271}'dan kuzeye, dağlara çık. Yamaçlarda dağ aslanları dolaşır; mühür yüzükleri {area:280} köyündeki Syndicate üyelerinde.",

	-- Step 33: Ruins of Alterac: kill these as you meet them
	-- {area:281} Ruins of Alterac
	["{area:281}: kill these as you meet them"] = "{area:281}: karşına çıktıkça bunları öldür",
	-- {area:280} Strahnbrad
	-- plural, as words: Argus Shadow Mages = {npc:2318} Argus Shadow Mage · Crushridge Warmongers = {npc:2287} Crushridge Warmonger · Crushridge Maulers = {npc:2254} Crushridge Mauler · Crushridge Ogres = {npc:2252} Crushridge Ogre
	["The tomes lie in the ruined keep west of {area:280}; Argus Shadow Mages hold the ruins.\nCareful: Crushridge Warmongers call nearby allies within 15 yd once they fall below half health.\nThe Crushridge Maulers, Mages, Enforcers and Warmongers (36-39) are elite; the Crushridge Ogres and Brutes (34-35) are not and carry the tomes too: pull one at a time, or group up."] = "Kitaplar {area:280} köyünün batısındaki yıkık kalede; harabeleri Argus Shadow Mages tutar.\nDikkat: Crushridge Warmongers canları yarının altına düşünce 15 yarda içindeki müttefiklerini yardıma çağırır.\nCrushridge Maulers, Mages, Enforcers ve Warmongers (36-39) elit; Crushridge Ogres ve Brutes (34-35) elit değil ve kitapları onlar da taşır: tek tek çek ya da grup kur.",
	-- {item:3658} Recovered Tome
	["{item:3658}: Crushridge ogres"] = "{item:3658}: Crushridge ogre'ları",
	-- {item:3659} Worn Leather Book · {object:1760} Weathered Bookcase · {quest:540} Preserving Knowledge
	["{item:3659}: the {object:1760}, beside Muckrake (40, elite): get it with a group, or abandon {quest:540}; inside"] = "{item:3659}: Muckrake'in (40, elit) yanındaki {object:1760}: grupla al ya da {quest:540} görevini iptal et; içeride",

	-- Step 34: Ruins of Alterac: kill these as you meet them
	-- {npc:2417} Grel'borg the Miser
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:2417} is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:2417} walks from the arrow north-east through the ruins to about 40,47 and back: if he isn't at the arrow, follow his path."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:2417} 40. seviye bir elit: çoğu sınıf onu 42. seviyede tek başına keser, ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi sana yaratık keserek geri kazandırır.\n{npc:2417} okun olduğu yerden harabelerin içinden kuzeydoğuya, yaklaşık 40,47'ye kadar yürür ve geri döner: okun olduğu yerde değilse yolunu takip et.",

	-- Step 35: Strahnbrad: kill these as you meet them
	-- {area:280} Strahnbrad
	["{area:280}: kill these as you meet them"] = "{area:280}: karşına çıktıkça bunları öldür",
	-- {npc:2306} Baron Vardus · {area:280} Strahnbrad
	["Careful: Syndicate Spies and Assassins can be stealthed. Assassins also poison you.\nCareful: {npc:2306} (40) turns up in one spot at a time: the cellar of {area:280}'s inn, or one of the Syndicate tent camps north of the village. Leave him be."] = "Dikkat: Syndicate Spies ve Assassins gizlenmiş olabilir. Assassins ayrıca seni zehirler.\nDikkat: {npc:2306} (40) her seferinde tek bir yerde ortaya çıkar: {area:280} hanının mahzeninde ya da köyün kuzeyindeki Syndicate çadır kamplarından birinde. Ona bulaşma.",
	-- {item:3505} Alterac Signet Ring · {area:280} Strahnbrad
	["{item:3505}, from Syndicate Sentries in {area:280} away from Narillasanz (44)"] = "",

	-- Step 36: Crushridge ogres
	["Crushridge ogres"] = "Crushridge ogre'ları",
	-- {area:280} Strahnbrad
	-- plural, as words: Crushridge Maulers = {npc:2254} Crushridge Mauler · Crushridge Ogres = {npc:2252} Crushridge Ogre
	["The Crushridge ogres hold the hills north of {area:280}. Careful: Nagaz (40) stands far to the north-west by a worn wooden chest, with Syndicate guards: stay with the ogres.\nThe Crushridge Maulers, Mages, Enforcers and Warmongers (36-39) are elite; the Crushridge Ogres and Brutes (34-35) are not and drop the knucklebones too: pull one at a time, or group up."] = "Crushridge ogre'ları {area:280} köyünün kuzeyindeki tepeleri tutuyor. Dikkat: Nagaz (40), Syndicate muhafızlarıyla birlikte uzak kuzeybatıda, eskimiş bir tahta sandığın yanında durur: ogre'lardan ayrılma.\nCrushridge Maulers, Mages, Enforcers ve Warmongers (36-39) elit; Crushridge Ogres ve Brutes (34-35) elit değil ve boğum kemiklerini onlar da düşürür: tek tek çek ya da grup kur.",

	-- Step 38: Dalaran
	-- {area:279} Dalaran · {zone:1421} Silverpine Forest · {npc:269127} Image of Archmage Modera
	["South-west to the Kirin Tor camp on the lake shore west of {area:279}, just over the border into {zone:1421}: the {npc:269127} stands there. Archmage Ansirem stands south-east of it, by the dome."] = "Güneybatıya, {area:279}'ın batısında göl kıyısındaki Kirin Tor kampına git; sınırı geçince hemen {zone:1421} bölgesinde: {npc:269127} orada duruyor. Archmage Ansirem onun güneydoğusunda, kubbenin yanında durur.",
	-- {npc:2542} Catelyn the Blade · {area:35} Booty Bay
	["For {npc:2542} in {area:35}: keep it"] = "{area:35}'deki {npc:2542} için: görevi elinde tut",

	-- Step 39: Image of Archmage Modera
	-- {npc:269127} Image of Archmage Modera · {quest:92458} Heart of Disruption · {item:277507} Dalaran Sewer Key
	["For your City of Dalaran run, next: the {npc:269127} wants the arcane remnants in the city thinned out and a mote from the heart of the disruption. {quest:92458} brings the {item:277507}, which opens the grate."] = "Sıradaki City of Dalaran zindan turun için: {npc:269127} şehirdeki arcane kalıntılarının azaltılmasını ve bozulmanın kalbinden bir zerre istiyor. {quest:92458} görevi, ızgarayı açan {item:277507}'i verir.",

	-- Step 40: City of Dalaran
	["City of Dalaran"] = "City of Dalaran",
	-- {quest:92457} Starving Arcane · {item:251961} Arcane Mote · {quest:92458} Heart of Disruption
	-- plural, as words: Seeking Remnants = {npc:247003} Seeking Remnant · Saturated Remnants = {npc:247001} Saturated Remnant
	["The City of Dalaran is a dungeon for a group of five at about level 28 to 33: at your level it goes quickly. Its way in is the sewer grate in the city's western wall, by the lake, 30 yards from Modera's camp.\nInside: the Seeking Remnants, Saturated Remnants and Mana Echoes are Modera's {quest:92457}; the {item:251961} for {quest:92458} drops inside too."] = "City of Dalaran, yaklaşık 28-33. seviyedeki beş kişilik bir grup için bir zindan: senin seviyende hızlı geçer. Girişi, şehrin batı duvarındaki, göl kenarında, Modera'nın kampına 30 yarda uzaklıktaki kanalizasyon ızgarası.\nİçeride: Seeking Remnants, Saturated Remnants ve Mana Echoes, Modera'nın {quest:92457} görevi için; {quest:92458} için gereken {item:251961} de içeride düşer.",
	-- {quest:92457} Starving Arcane
	["{quest:92457}: the remnants and echoes, inside"] = "{quest:92457}: kalıntılar ve yankılar, içeride",
	-- {quest:92458} Heart of Disruption · {item:251961} Arcane Mote
	["{quest:92458}: the {item:251961}, inside"] = "{quest:92458}: {item:251961}, içeride",

	-- Step 41: Image of Archmage Modera
	["Back out of the grate to Modera's camp on the lake shore."] = "Izgaradan çıkıp göl kıyısındaki Modera'nın kampına geri dön.",

	-- Step 44: Southshore: Alterac hand-in
	-- {area:271} Southshore
	["{area:271}: Alterac hand-in"] = "",
	-- {npc:1440} Milton Sheaf · {zone:1453} Stormwind
	["For {npc:1440} in {zone:1453}: keep it"] = "{zone:1453}'deki {npc:1440} için: görevi elinde tut",

	-- Step 45: Bartolo Ginsetti
	-- {npc:2438} Bartolo Ginsetti · {npc:2381} Micha Yance · {item:2321} Fine Thread
	["{npc:2438} stands between the flight master and the inn; {npc:2381} beside him sells {item:2321} if you have none."] = "{npc:2438} uçuş ustası ile hanın arasında durur; hiç {item:2321} yoksa yanındaki {npc:2381} satar.",
	-- {item:2321} Fine Thread · {npc:2381} Micha Yance
	["{item:2321}, from {npc:2381}"] = "{item:2321}, {npc:2381} adlı satıcıdan",

	-- Step 46: Arathi Highlands
	-- {area:271} Southshore · {area:1057} Thoradin's Wall · {zone:1417} Arathi Highlands · {area:320} Refuge Pointe
	["Follow the road east from {area:271} over {area:1057} into the {zone:1417} to {area:320}."] = "",

	-- Step 47: Refuge Pointe
	-- {area:1057} Thoradin's Wall · {area:320} Refuge Pointe
	["From {area:1057}, follow the road east to {area:320}."] = "",
	-- {npc:2700} Captain Nials · {npc:1075} Rhag Garmason · {zone:1437} Wetlands
	["{npc:2700}: {npc:1075}'s plea, from the {zone:1437}"] = "{npc:2700}: {zone:1437} bölgesinden gelen {npc:1075}'un ricası",
	-- {npc:2700} Captain Nials · {quest:95315} The Riverglades Report · {npc:257558} Demar Brant · {zone:2548} Riverglades
	["{npc:2700}: {quest:95315}, for {npc:257558} in {zone:2548} (keep it)"] = "",

	-- Step 48: Northfold Manor
	-- {area:320} Refuge Pointe
	["The Syndicate hold the farm north-west of {area:320}.\nCareful: Syndicate Highwaymen are level 30-31 and can cast Sneak while out of combat, so they are often stealthed and hard to spot."] = "Syndicate, {area:320}'in kuzeybatısındaki çiftliği tutuyor.\nDikkat: Syndicate Highwaymen 30-31. seviye ve savaş dışındayken Sneak kullanabilirler; bu yüzden çoğu zaman gizlenmiş ve fark edilmesi zor olurlar.",

	-- Step 49: Hay Weevil
	-- {quest:681} Northfold Manor · {npc:217412} Amaryllis Webb · {item:213565} Entomology Starter Kit · {item:213562} Bug Catching Net
	-- plural, as words: Hay Weevils = {npc:217589} Hay Weevil
	["Hay Weevils crawl about the north end of {quest:681}'s farm: open {npc:217412}'s {item:213565} and use its {item:213562} on one. Don't kill it."] = "Hay Weevils, {quest:681} çiftliğinin kuzey ucunda dolaşır: {npc:217412}'in verdiği {item:213565}'i aç ve içindeki {item:213562}'i birinin üzerinde kullan. Onu öldürme.",
	-- {item:213562} Bug Catching Net · {npc:217589} Hay Weevil · {item:213568} Hay Weevil Specimen
	["{item:213562}, on a {npc:217589}: the {item:213568}"] = "{item:213562}, bir {npc:217589} üzerinde: {item:213568}",

	-- Step 50: Shards of Myzrael
	-- {quest:681} Northfold Manor · {area:333} Circle of East Binding · {area:314} Go'Shek Farm
	["East from {quest:681} across the north of the Highlands; the shards glitter on the hill by the {area:333}, north of {area:314}."] = "{quest:681} çiftliğinden doğuya, Highlands'ın kuzeyinden geç; parçalar {area:314}'ın kuzeyinde, {area:333} yanındaki tepede parıldıyor.",
	["Only if Gluggle gave you the pendant in Stranglethorn"] = "Yalnızca Gluggle sana Stranglethorn'da kolyeyi verdiyse",

	-- Step 51: Drywhisker Gorge: kill these as you meet them
	-- {area:318} Drywhisker Gorge
	["{area:318}: kill these as you meet them"] = "{area:318}: karşına çıktıkça bunları öldür",
	-- {area:321} Hammerfall · {skill:186} Mining
	-- plural, as words: Lesser Bloodstone Deposits = {object:2653} Lesser Bloodstone Deposit
	["The Drywhisker kobolds dig in the gorge east of {area:321} (Horde); skirt the town to the north. They drop the Motes of Myzrael, not Krazek's ore. Lesser Bloodstone Deposits need {skill:186} 75: mine four ore, buy them at the Auction House, or ask a miner friend. The ore goal is optional; continue with Myzrael if you cannot get it. Careful: Every kobold type runs off for help when low on health (Kobolds at 30%, Surveyors and Diggers at 15%), which can pull more of them."] = "Drywhisker kobold'ları {area:321}'un (Horde) doğusundaki vadide kazı yapar; kasabanın kuzeyinden dolaş. Krazek'in cevherini değil, Motes of Myzrael'i düşürürler. Lesser Bloodstone Deposits için {skill:186} 75 gerekir: dört cevher kaz, Auction House'tan satın al ya da madenci bir arkadaşından iste. Cevher hedefi isteğe bağlı; bulamazsan Myzrael ile devam et. Dikkat: Her kobold türü canı azalınca yardım çağırmak için kaçar (Kobolds %30'da, Surveyors ve Diggers %15'te), bu da daha fazlasını üzerine çekebilir.",
	-- {item:4435} Mote of Myzrael · {npc:2572} Drywhisker Kobold · {npc:2573} Drywhisker Surveyor · {npc:2574} Drywhisker Digger
	["{item:4435} from {npc:2572}, {npc:2573} and {npc:2574}, by this stop"] = "{item:4435}, bu durakta {npc:2572}, {npc:2573} ve {npc:2574} yaratıklarından",

	-- Step 52: Iridescent Shards
	-- {area:318} Drywhisker Gorge
	["The shards lie at the far end of {area:318}."] = "Parçalar {area:318}'un en uç kısmında.",
	["Below ground"] = "Yer altında",
	-- {quest:651} Stones of Binding
	["{quest:651}: three elemental keys across the Highlands"] = "",

	-- Step 53: Witherbark Village
	-- {area:318} Drywhisker Gorge · {area:314} Go'Shek Farm · {area:317} Witherbark Village · {item:5040} Shadow Hunter Knife · {npc:2605} Zalas Witherbark
	-- plural, as words: Witherbark Goliaths = {npc:218032} Witherbark Goliath
	["South from {area:318}, past {area:314}, into the northern huts of {area:317} first for the Axe Throwers and Witch Doctors (32-34, high tusk and pouch drop rates), then south into the cave for the {item:5040}. Careful: Witherbark Goliaths (35, elite) and {npc:2605} (40, rare) walk the southern end: pull Shadow Hunters out one at a time."] = "",
	-- {item:4503} Witherbark Tusk
	["{item:4503}, from the northern village"] = "",
	-- {item:5040} Shadow Hunter Knife
	["{item:5040}; below ground"] = "{item:5040}; yer altında",

	-- Step 54: Quae
	-- {npc:2712} Quae · {npc:2713} Kinelory · {area:314} Go'Shek Farm
	["North-west out of the Witherbark valley; {npc:2712} and {npc:2713} camp in the hills just north of {area:314}."] = "Witherbark vadisinden kuzeybatıya çık; {npc:2712} ve {npc:2713}, {area:314}'ın hemen kuzeyindeki tepelerde kamp kurmuş.",

	-- Step 55: Forsaken Courier
	-- {area:314} Go'Shek Farm
	["The courier walks the road from {area:314} west across the Highlands, as far as about 24,45, and back, with two guards: the arrow follows the road west until you meet him. Pull them off the road."] = "Kurye iki muhafızla birlikte {area:314}'dan batıya, Highlands boyunca yaklaşık 24,45'e kadar yolda yürür ve geri döner: ok, onunla karşılaşana kadar yolu batıya doğru izler. Onları yoldan uzağa çek.",

	-- Step 56: Circle of Outer Binding
	-- plural, as words: Thundering Exiles = {npc:2762} Thundering Exile
	["Pull the Thundering Exiles (38-39) one at a time away from the center stone before clicking it."] = "",

	-- Step 57: Quae and Kinelory
	-- {npc:2712} Quae · {npc:2713} Kinelory
	["{npc:2712} and {npc:2713}"] = "{npc:2712} ve {npc:2713}",

	-- Step 58: Kinelory's errand
	-- {npc:2713} Kinelory
	["{npc:2713}'s errand"] = "{npc:2713}'nin işi",
	-- {npc:2713} Kinelory · {area:314} Go'Shek Farm
	["Stay with {npc:2713} while she sneaks into {area:314} and back; Horde orcs jump you on the way.\nCareful: Orcs that drop to low health run away. {npc:2713} follows them and can pull more mobs, so kill or slow runners fast."] = "{npc:2713} gizlice {area:314}'a girip geri dönerken yanında kal; yolda Horde orc'ları sana saldırır.\nDikkat: Canı azalan orc'lar kaçar. {npc:2713} onları takip eder ve daha fazla yaratık çekebilir, bu yüzden kaçanları hızlıca öldür ya da yavaşlat.",

	-- Step 59: Quae
	-- {npc:2711} Phin Odelic · {area:271} Southshore
	["For {npc:2711} in {area:271}"] = "{area:271}'daki {npc:2711} için",

	-- Step 60: Stones of Binding
	-- {npc:2712} Quae · {object:2691} Stone of East Binding · {area:314} Go'Shek Farm
	-- plural, as words: Cresting Exiles = {npc:2761} Cresting Exile
	["From {npc:2712}'s camp, a short way north-east to the {object:2691}, by the shards' hill north of {area:314}. Clear the Cresting Exiles (38-39) around the center stone one at a time before clicking it."] = "",

	-- Step 61: Refuge Pointe
	-- {area:320} Refuge Pointe
	["West along the road to {area:320}."] = "Yol boyunca batıya, {area:320}'e git.",
	-- {npc:2789} Skuerto · {npc:2793} Kor'gresh Coldrage · {object:2689} Stone of West Binding
	["{npc:2789}: {npc:2793}'s cave, west past the {object:2689}"] = "{npc:2789}: {npc:2793}'in mağarası, {object:2689}'i geçince batıda",

	-- Step 62: Circle of West Binding
	-- {object:2689} Stone of West Binding · {object:2702} Stone of Inner Binding · {area:320} Refuge Pointe
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile
	["Clear the Burning Exiles (38-39) around the {object:2689} one at a time, then hand all three keys in at the {object:2702} west of {area:320}."] = "",

	-- Step 63: Kor'gresh Coldrage
	-- {npc:2793} Kor'gresh Coldrage
	-- was: ["South-east through the hills: {npc:2793}, an ogre mage, holds the cave at the southern end of the Witherbark valley.\nCareful: {npc:2793} is level 39, a caster, one or two over you here: clear the cave mouth first, then pull him alone at full health."] = "Tepelerin arasından güneydoğuya: bir ogre büyücüsü olan {npc:2793}, Witherbark vadisinin güney ucundaki mağarayı tutuyor.\nDikkat: {npc:2793} 39. seviye bir büyücü, burada senden bir iki seviye yüksek: önce mağara ağzını temizle, sonra canın tamken onu tek başına çek."
	["South-east through the hills: {npc:2793}, an ogre mage, holds the cave at the southern end of the Witherbark valley.\nCareful: {npc:2793} is level 39, a caster: clear the cave mouth first, then pull him alone at full health."] = "",
	-- {item:4525} Trelane's Wand of Invocation
	["{item:4525}; below ground"] = "{item:4525}; yer altında",

	-- Step 64: Foggy MacKreel
	-- {npc:2793} Kor'gresh Coldrage · {area:880} Thandol Span · {npc:2696} Foggy MacKreel · {spell:783} Travel Form · {spell:5118} Aspect of the Cheetah · {spell:519} Ghost Wolf · {item:2459} Swiftness Potion · {quest:647} MacKreel's Moonshine · {npc:2705} Brewmeister Bilger · {area:271} Southshore · {area:320} Refuge Pointe · {npc:2789} Skuerto
	["South-west from {npc:2793}'s cave to the {area:880}: {npc:2696} stands on a broken section of the bridge. The jump down to him from its north end needs a speed boost: Sprint, {spell:783}, {spell:5118}, {spell:519}, or a {item:2459} for any class. Without one, skip this step: a missed jump costs 5 to 10 minutes. {quest:647} must reach {npc:2705} in {area:271} within 15 minutes: go straight back to {area:320}, hand {npc:2793}'s wand to {npc:2789} on the way to the flight master, and fly to {area:271}."] = "",

	-- Step 66: Fly to Southshore
	-- {area:320} Refuge Pointe
	["{area:320} flight master"] = "{area:320} uçuş ustası",

	-- Step 67: Southshore
	-- {area:271} Southshore · {npc:2711} Phin Odelic
	["Off the flight, straight to the {area:271} inn for Bilger, then {npc:2711} outside."] = "",
	-- {npc:2705} Brewmeister Bilger
	["{npc:2705}, below ground"] = "{npc:2705}, yer altında",

	-- Step 69: Ironforge
	-- {npc:1356} Prospector Stormpike · {quest:525} Further Mysteries · {npc:2276} Magistrate Henry Maleb · {area:271} Southshore
	["{npc:1356}: {quest:525}, for {npc:2276} in {area:271} (40-50/02-badlands, keep it)"] = "",
	-- {npc:1356} Prospector Stormpike · {npc:1344} Prospector Ironband · {zone:1432} Loch Modan
	["{npc:1356}: for {npc:1344} in {zone:1432} (30-40/06-badlands)"] = "",

	-- Step 70: Grand Mason Marblesten
	-- {npc:2790} Grand Mason Marblesten · {object:32362} Mystic Ward
	["{npc:2790} stands in the Commons, near the {object:32362} entrance."] = "",
	-- {npc:2784} King Magni Bronzebeard · {object:171709} High Seat
	["For {npc:2784}, next door in the {object:171709}"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A group stop: two level 40 water elementals ambush {npc:2768}'s escort, and the Daggerspine naga in the reef are 38-40, with Sorceresses among them. Grouping up is encouraged, look for people to do it with. Skip it if you are alone.\nSouth along the west coast to the goblins' cove; Lolo keeps watch on the rocks above it."] = "Bir grup durağı: {npc:2768}'un eskortunda iki 40. seviye su elementali pusu kurar; resifteki Daggerspine naga'ları da 38-40 ve aralarında Sorceresses var. Grup kurman önerilir, birlikte yapacak oyuncular ara. Yalnızsan atla.\nBatı kıyısı boyunca güneye, goblinlerin koyuna git; Lolo koyun üstündeki kayalarda nöbet tutar.",
	-- ["Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming."] = "Profesöre tepeden yukarı, koyun üstündeki mağaraya kadar eşlik et ve o çalışırken onu koru. Orada iki 40. seviye su elementali ona pusu kurar ve Frost hasarına bağışıklar. Onları ondan uzakta, mağara ağzında tut: dövüş mağaranın içinde olursa çalışmak yerine savaşa katılır ve daha fazla elemental gelmeye devam eder.",
	-- ["Fly to {area:144}"] = "{area:144}'a uç",
	-- ["For {npc:2487} in {area:35}: keep it"] = "{area:35}'deki {npc:2487} için: görevi elinde tut",
	-- ["From the Syndicate camp, follow the road east over {area:1057} to {area:320}."] = "Syndicate kampından yolu izleyerek doğuya, {area:1057} üzerinden {area:320}'e git.",
	-- ["From {npc:2712}'s camp, a short way north-east to the {object:2691}, by the shards' hill north of {area:314}. The {object:2702}, where the three keys go, stands west of {area:320}.\nCareful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East."] = "{npc:2712}'nin kampından kısa bir mesafe kuzeydoğuya, {area:314}'ın kuzeyinde, parçaların bulunduğu tepenin yanındaki {object:2691}'e git. Üç anahtarın gideceği {object:2702}, {area:320}'in batısında durur.\nDikkat: Her merkez taşını 39. seviye civarında yaklaşık üç elemental korur; onları temizlemeden taşa tıklarsan birlikte saldırırlar: West Binding'de Burning Exiles, Outer Binding'de Thundering Exiles, East Binding'de Cresting Exiles.",
	-- ["From {zone:1455} take the tunnel east through {zone:1426} into {zone:1432} and follow the road to {area:144}."] = "{zone:1455}'dan doğuya giden tünelden {zone:1426} üzerinden {zone:1432} bölgesine geç ve yolu izleyerek {area:144}'a git.",
	-- ["His next errand goes to {zone:1457}, off this route: leave it."] = "Sonraki görevi rotanın dışına, {zone:1457}'a gidiyor: onu alma.",
	-- ["Leave the {zone:2548} for about level 41: its Western Front has elite patrols. After Stranglethorn, the {zone:2548} guide takes you from {zone:1455} to {area:69}, then through {area:2417}."] = "{zone:2548} bölgesini 41. seviye civarına bırak: Western Front kısmında elit devriyeler var. Stranglethorn'dan sonra {zone:2548} rehberi seni {zone:1455}'dan {area:69}'a, sonra da {area:2417} üzerinden götürür.",
	-- ["North out of {area:271} to the Syndicate camp on the Alterac border, west of {area:272} (Horde): its Footpads and Thieves are the Syndicate Maleb wants, and the documents lie in the camp. Then back to the road and east to Arathi.\nCareful: a few Syndicate Wizards (34-35) stand among the tents and cast from range: pull them one at a time."] = "{area:271}'dan kuzeye, Alterac sınırında, {area:272}'in (Horde) batısındaki Syndicate kampına git: oradaki Footpads ve Thieves, Maleb'in istediği Syndicate üyeleri; belgeler de kampta. Sonra yola dön ve doğuya, Arathi'ye git.\nDikkat: çadırların arasında birkaç Syndicate Wizard (34-35) durur ve uzaktan büyü yapar: onları tek tek çek.",
	-- ["Off the flight, straight to the {area:271} inn. Then {npc:2276} and {npc:2277}, in the town hall, take the Syndicate camp's quests and send you north to {area:280}."] = "Uçuştan inince doğruca {area:271} hanına git. Sonra belediye binasındaki {npc:2276} ve {npc:2277}, Syndicate kampı görevlerini teslim alır ve seni kuzeye, {area:280} köyüne gönderir.",
	-- ["Phizzlethorpe"] = "Phizzlethorpe",
	-- ["South from {area:318}, past {area:314}, through {area:317} to the far end of the valley: the Shadow Hunters there drop the knife, and the trolls packed around them give most of the tusks. Then the Witch Doctors among the huts for the pouches, on the way back out towards {npc:2712}. Careful: Witherbark Goliaths (35, elite) walk the far end with the Shadow Hunters: pull the Hunters out to you one at a time, away from the Goliaths."] = "{area:318}'dan güneye, {area:314}'ın yanından geçip {area:317} köyünün içinden vadinin en ucuna git: oradaki Shadow Hunters bıçağı düşürür, çevrelerine toplanmış troller de dişlerin çoğunu verir. Sonra {npc:2712} tarafına geri çıkarken kulübelerin arasındaki Witch Doctors'tan keseleri topla. Dikkat: Witherbark Goliaths (35, elit) vadinin ucunda Shadow Hunters ile birlikte dolaşır: Hunter'ları Goliath'lardan uzakta, tek tek kendine çek.",
	-- ["South from {area:42} to the {area:121}, on the way to {zone:1430}: the mound of dirt by the Nightbane worgen (29-31) holds the evidence {npc:661} wants."] = "{zone:1430} yolunda {area:42}'dan güneye, {area:121}'ye git: Nightbane worgen'larının (29-31) yanındaki toprak yığını {npc:661}'in istediği kanıtı saklıyor.",
	-- ["South-east along the loch to the dig site."] = "Göl boyunca güneydoğuya, kazı alanına git.",
	-- ["South-east through the hills: {npc:2793}, an ogre mage, holds the cave at the southern end of the Witherbark valley.\nCareful: {npc:2793} is level 39, a caster, one or two over you here: clear the cave mouth first, then pull him alone at full health."] = "Tepelerin arasından güneydoğuya: bir ogre büyücüsü olan {npc:2793}, Witherbark vadisinin güney ucundaki mağarayı tutuyor.\nDikkat: {npc:2793} 39. seviye bir büyücü, burada senden bir iki seviye yüksek: önce mağara ağzını temizle, sonra canın tamken onu tek başına çek.",
	-- ["South-west from {npc:2793}'s cave to the {area:880}: {npc:2696} stands on a broken section of the bridge; jump down to him from its north end. {quest:647} must reach {npc:2705} in {area:271} within 15 minutes: go straight back to {area:320} and fly to {area:271}."] = "{npc:2793}'in mağarasından güneybatıya, {area:880}'e git: {npc:2696} köprünün yıkık bir bölümünde duruyor; köprünün kuzey ucundan onun yanına aşağı zıpla. {quest:647} görevini 15 dakika içinde {area:271}'daki {npc:2705}'a ulaştırmalısın: doğruca {area:320}'e dön ve {area:271}'a uç.",
	-- ["The two wrecks lie in the bay west of the cove. The charts and logs are inside them; the gems lie on the sea floor around them. Daggerspine naga swim the whole bay.\nCareful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy."] = "İki batık, koyun batısındaki körfezde. Haritalar ve seyir defterleri batıkların içinde; mücevherler çevrelerindeki deniz tabanında. Daggerspine naga'ları bütün körfezde yüzer.\nDikkat: haritalar ve seyir defterleri batıkların derinliklerinde: nefes çubuğunu takip et ve aralarında yüzeye çık; bir su altında nefes alma iksiri işini kolaylaştırır.",
	-- ["To {area:144}"] = "{area:144}'a",
	-- ["the {object:19030}"] = "{object:19030}",
	-- ["{area:328}: kill these as you meet them"] = "{area:328}: karşına çıktıkça bunları öldür",
	-- ["{item:4492}; underwater"] = "{item:4492}; su altında",
	-- ["{npc:1356}: for {npc:1344} in {zone:1432}, next"] = "{npc:1356}: sıradaki durak olan {zone:1432}'daki {npc:1344} için",
	-- ["{npc:1470}, below ground"] = "{npc:1470}, yer altında",
	-- ["{npc:2595}, underwater"] = "{npc:2595}, su altında",
	-- ["{npc:2596}, underwater"] = "{npc:2596}, su altında",
	-- ["{npc:661}, in {area:42}"] = "{npc:661}, {area:42}'da",
	-- ["{object:2707}; underwater"] = "{object:2707}; su altında",
	-- ["{object:2708}; underwater"] = "{object:2708}; su altında",
	-- ["{object:2709}; underwater"] = "{object:2709}; su altında",
	-- ["{object:2710}; underwater"] = "{object:2710}; su altında",
	-- ["{quest:651} is a group quest at this level: three Cresting Exiles (38-39) guard the {object:2691} and attack together. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:651} bu seviyede bir grup görevi: üç Cresting Exile (38-39) {object:2691}'i korur ve birlikte saldırır. Grup kurman önerilir, birlikte yapacak oyuncular ara. Yalnızsan atla.",
	-- ["{zone:1435} first, then north to {area:271}, Alterac and Arathi. For characters of 36 to 38. {area:327}, where the naga and the professor's water elementals are 38-40, is a group stop: skip it if you are alone."] = "Önce {zone:1435}, sonra kuzeye: {area:271}, Alterac ve Arathi. 36-38. seviye karakterler için. Naga'ların ve profesörün su elementallerinin 38-40 olduğu {area:327} bir grup durağı: yalnızsan atla.",
}
