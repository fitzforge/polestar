-- Turkish (trTR): the guide forever/class/hunter/taming-the-beast-alliance (forever/class/hunter/taming-the-beast-alliance.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:6063} Taming the Beast
	["{quest:6063} (Alliance)"] = "{quest:6063} (Alliance)",
	-- {item:15911} Taming Rod · {spell:1515} Tame Beast · {spell:5149} Beast Training
	["Your own pet at 10: three practice tames with a {item:15911} teach {spell:1515}, then {spell:5149}."] = "10. seviyede kendi pet'in: bir {item:15911} ile yapılan üç alıştırma evcilleştirmesi sana {spell:1515}, ardından {spell:5149} öğretir.",

	-- Step 1: Elayaa Easewind
	-- {npc:254084} Elayaa Easewind · {zone:2521} Zephras Isle · {area:16638} Valanaar · {quest:94007} Taming the Beast
	["At 10, {npc:254084}, a hunter trainer on {zone:2521}, may send you on to {area:16638} with {quest:94007}. It is only a pointer: skip it if you are already in {area:16638}."] = "10. seviyede {zone:2521} adasındaki Hunter eğitmeni {npc:254084} seni {quest:94007} göreviyle {area:16638} kasabasına gönderebilir. Bu yalnızca bir yönlendirme: zaten {area:16638} kasabasındaysan atla.",

	-- Step 2: Quel'ana Quickgale in Valanaar
	-- {npc:252389} Quel'ana Quickgale · {area:16638} Valanaar
	["{npc:252389} in {area:16638}"] = "{npc:252389}, {area:16638} kasabasında",
	-- {npc:252389} Quel'ana Quickgale · {area:16638} Valanaar · {npc:254411} Quel'dora Quickgale
	["{npc:252389} stands with the trainers by {area:16638}'s west gate, {npc:254411} beside her."] = "{npc:252389}, {area:16638} kasabasının batı kapısının yanında eğitmenlerle birlikte durur, {npc:254411} de yanında.",
	-- {npc:252389} Quel'ana Quickgale · {item:15911} Taming Rod
	["{npc:252389}: the first {item:15911}"] = "{npc:252389}: ilk {item:15911}",

	-- Step 3: Windsong Crawler
	-- {area:16638} Valanaar · {npc:252389} Quel'ana Quickgale
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["Windsong Crawlers live only by water: the nearest scuttle along the shore south-west of {area:16638}, among the crabs. The rod's channel only works on a living crawler, standing still while it hits you; moving, fighting back or anyone else's help breaks it and costs one of the rod's few charges. Killing one does not count. Each rod goes back to {npc:252389}."] = "Windsong Crawler'lar yalnızca su kenarında yaşar: en yakınları {area:16638} kasabasının güneybatısındaki kıyıda, yengeçlerin arasında koşturur. Çubuğun kanalı yalnızca canlı bir crawler üzerinde, o sana vururken kıpırdamadan durursan işler; hareket etmek, karşılık vermek ya da başka birinin yardımı kanalı bozar ve çubuğun az sayıdaki şarjından birine mal olur. Öldürmek sayılmaz. Her çubuk {npc:252389}'e geri gider.",
	-- {item:267272} Taming Rod
	["Use the {item:267272} on a living crawler"] = "{item:267272} eşyasını canlı bir crawler üzerinde kullan",
	-- {npc:254588} Windsong Crawler
	["Tame {npc:254588}"] = "Bir {npc:254588} evcilleştir",

	-- Step 4: Ornery Galestrider
	-- {spell:2641} Dismiss Pet · {area:16626} Gustberry Lowlands · {area:16638} Valanaar
	-- plural, as words: Ornery Galestriders = {npc:251707} Ornery Galestrider
	["Dismiss the crawler first (right-click the pet portrait, {spell:2641}). Ornery Galestriders graze in the {area:16626}, the fields a short walk west and south-west of {area:16638}."] = "Önce crawler'ı gönder (pet portresine sağ tıkla, {spell:2641}). Ornery Galestrider'lar {area:16638} kasabasından kısa bir yürüyüş batıda ve güneybatıdaki tarlalarda, {area:16626} ovalarında otlar.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living galestrider"] = "{item:15911} eşyasını canlı bir galestrider üzerinde kullan",
	-- {npc:251707} Ornery Galestrider
	["Tame {npc:251707}"] = "Bir {npc:251707} evcilleştir",

	-- Step 5: Vuldren Alpha
	-- {area:16626} Gustberry Lowlands
	-- plural, as words: Vuldren Alphas = {npc:250874} Vuldren Alpha
	["Dismiss the galestrider. Vuldren Alphas hunt in the same {area:16626}, a little further south."] = "Galestrider'ı gönder. Vuldren Alpha'lar aynı {area:16626} ovalarında, biraz daha güneyde avlanır.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living alpha"] = "{item:15911} eşyasını canlı bir alpha üzerinde kullan",
	-- {npc:250874} Vuldren Alpha
	["Tame {npc:250874}"] = "Bir {npc:250874} evcilleştir",
	-- {npc:254411} Quel'dora Quickgale · {spell:5149} Beast Training
	["{npc:254411}, beside her: {spell:5149}"] = "{npc:254411}, onun yanında: {spell:5149}",

	-- Step 6: Grif Wildheart in Kharanos
	-- {npc:1231} Grif Wildheart · {area:131} Kharanos
	["{npc:1231} in {area:131}"] = "{npc:1231}, {area:131} köyünde",
	-- {npc:1231} Grif Wildheart · {area:131} Kharanos · {quest:6074} The Hunter's Path · {npc:5116} Olmin Burningbeard · {zone:1455} Ironforge · {npc:11807} Tristane Shadowstone · {npc:5515} Einris Brightspear · {zone:1453} Stormwind · {npc:251507} Josephine Carson · {area:87} Goldshire
	["At 10 go to {npc:1231}, the hunter trainer at the smithy in {area:131}. {quest:6074} from {npc:5116} in {zone:1455}, {npc:11807} north-west of {area:131} or {npc:5515} in {zone:1453} also leads here, for a little experience; it is only a pointer. In Elwynn at 10 instead? {npc:251507}'s chain in {area:87} teaches the same."] = "10. seviyede {area:131} köyündeki demirhanede duran Hunter eğitmeni {npc:1231} yanına git. {zone:1455} şehrindeki {npc:5116}, {area:131} köyünün kuzeybatısındaki {npc:11807} ya da {zone:1453} şehrindeki {npc:5515} tarafından verilen {quest:6074} görevi de biraz deneyim için buraya yönlendirir; yalnızca bir yönlendirmedir. 10. seviyede Elwynn'de misin? {area:87} kasabasındaki {npc:251507} adlı eğitmenin görev zinciri de aynı şeyi öğretir.",
	-- {npc:1231} Grif Wildheart · {item:15911} Taming Rod
	["{npc:1231}: the first {item:15911}"] = "{npc:1231}: ilk {item:15911}",

	-- Step 7: Large Crag Boar
	-- {area:131} Kharanos · {npc:1231} Grif Wildheart · {spell:6268} Rushing Charge · {spell:75} Auto Shot
	-- plural, as words: Large Crag Boars = {npc:1126} Large Crag Boar
	["Large Crag Boars (level 6-7) root around the fields west, south and north-west of {area:131} and respawn every 3 minutes. The rod's channel only works on a living beast, standing still while it hits you. Moving, fighting back, being out of range or anyone else's help breaks it and costs one of the rod's few charges; with none left, the quest has to be taken again from {npc:1231}. The boars use {spell:6268} from 25 yards, so the rod comes before {spell:75}. Each rod goes back to {npc:1231}."] = "Large Crag Boar'lar (6-7. seviye) {area:131} köyünün batısındaki, güneyindeki ve kuzeybatısındaki tarlalarda eşelenir ve her 3 dakikada bir yeniden doğar. Çubuğun kanalı yalnızca canlı bir hayvan üzerinde, o sana vururken kıpırdamadan durursan işler. Hareket etmek, karşılık vermek, menzil dışında olmak ya da başka birinin yardımı kanalı bozar ve çubuğun az sayıdaki şarjından birine mal olur; şarj kalmazsa görevi {npc:1231}'tan yeniden alman gerekir. Domuzlar 25 yarddan {spell:6268} kullanır, bu yüzden {spell:75}'tan önce çubuğu kullan. Her çubuk {npc:1231}'a geri gider.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living boar"] = "{item:15911} eşyasını canlı bir domuz üzerinde kullan",

	-- Step 8: Snow Leopard
	-- {spell:2641} Dismiss Pet · {area:131} Kharanos
	-- plural, as words: Snow Leopards = {npc:1201} Snow Leopard · Juvenile Snow Leopards = {npc:1199} Juvenile Snow Leopard
	["Dismiss the boar first (right-click the pet portrait, {spell:2641}): a released practice pet can turn on you. Snow Leopards (level 7-8) prowl the slopes south-east of {area:131}, more north-west and west of it; the smaller Juvenile Snow Leopards do not count."] = "Önce domuzu gönder (pet portresine sağ tıkla, {spell:2641}): serbest bırakılan bir alıştırma pet'i sana saldırabilir. Snow Leopard'lar (7-8. seviye) {area:131} köyünün güneydoğusundaki yamaçlarda, daha fazlası kuzeybatısında ve batısında dolaşır; daha küçük Juvenile Snow Leopard'lar sayılmaz.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living leopard"] = "{item:15911} eşyasını canlı bir leopar üzerinde kullan",

	-- Step 9: Ice Claw Bear
	-- {area:131} Kharanos · {area:77} Anvilmar · {spell:3130} Ice Claw
	-- plural, as words: Ice Claw Bears = {npc:1196} Ice Claw Bear
	["Dismiss the leopard. Ice Claw Bears (level 7-8) roam the hills around {area:131}, many south-east of it and more north-west toward {area:77}; their {spell:3130} hits hard, so start at full health."] = "Leoparı gönder. Ice Claw Bear'lar (7-8. seviye) {area:131} köyünün çevresindeki tepelerde dolaşır, çoğu güneydoğusunda, daha fazlası kuzeybatıda {area:77} yönünde; {spell:3130} sert vurur, bu yüzden canın tamken başla.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living bear"] = "{item:15911} eşyasını canlı bir ayı üzerinde kullan",

	-- Step 10: Belia Thundergranite in Ironforge
	-- {npc:10090} Belia Thundergranite · {zone:1455} Ironforge
	["{npc:10090} in {zone:1455}"] = "{npc:10090}, {zone:1455} şehrinde",
	-- {npc:10090} Belia Thundergranite · {object:32390} Hall of Arms · {zone:1455} Ironforge · {object:32359} Military Ward
	["{npc:10090}, the pet trainer, stands in the {object:32390} in {zone:1455}'s {object:32359}, by the hunter trainers."] = "Pet eğitmeni {npc:10090}, {zone:1455} şehrinin {object:32359} bölümündeki {object:32390} salonunda, Hunter eğitmenlerinin yanında durur.",

	-- Step 11: Dazalar in Dolanaar
	-- {npc:3601} Dazalar · {area:186} Dolanaar
	["{npc:3601} in {area:186}"] = "{npc:3601}, {area:186} köyünde",
	-- {npc:3601} Dazalar · {area:186} Dolanaar · {quest:6071} The Hunter's Path · {npc:3596} Ayanna Everstride · {area:256} Aldrassil · {npc:4146} Jocaste · {zone:1457} Darnassus · {npc:5515} Einris Brightspear · {zone:1453} Stormwind · {npc:5116} Olmin Burningbeard · {zone:1455} Ironforge · {npc:1231} Grif Wildheart · {area:131} Kharanos · {npc:251507} Josephine Carson · {area:87} Goldshire
	["At 10 go to {npc:3601}, the hunter trainer in {area:186}. {quest:6071} from {npc:3596} at {area:256}, {npc:4146} in {zone:1457}, {npc:5515} in {zone:1453}, {npc:5116} in {zone:1455} or {npc:1231} in {area:131} also leads here, for a little experience; it is only a pointer. In Elwynn at 10 instead? {npc:251507}'s chain in {area:87} teaches the same."] = "10. seviyede {area:186} köyündeki Hunter eğitmeni {npc:3601} yanına git. {area:256} ağacındaki {npc:3596}, {zone:1457} şehrindeki {npc:4146}, {zone:1453} şehrindeki {npc:5515}, {zone:1455} şehrindeki {npc:5116} ya da {area:131} köyündeki {npc:1231} tarafından verilen {quest:6071} görevi de biraz deneyim için buraya yönlendirir; yalnızca bir yönlendirmedir. 10. seviyede Elwynn'de misin? {area:87} kasabasındaki {npc:251507} adlı eğitmenin görev zinciri de aynı şeyi öğretir.",
	-- {npc:3601} Dazalar · {item:15911} Taming Rod
	["{npc:3601}: the first {item:15911}"] = "{npc:3601}: ilk {item:15911}",

	-- Step 12: Webwood Lurker
	-- {area:186} Dolanaar · {npc:3601} Dazalar
	-- plural, as words: Webwood Lurkers = {npc:1998} Webwood Lurker
	-- was: ["Webwood Lurkers (level 5-6) creep through the woods just north-east, south-west and east of {area:186}. The rod's channel only works on a living beast, standing still while it hits you; moving, attacking it or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. Their {spell:1265843} roots you but does not break the channel. Each rod goes back to {npc:3601}."] = "Webwood Lurker'lar (5-6. seviye) {area:186} köyünün hemen kuzeydoğusundaki, güneybatısındaki ve doğusundaki ormanlarda sürünür. Çubuğun kanalı yalnızca canlı bir hayvan üzerinde, o sana vururken kıpırdamadan durursan işler; hareket etmek, ona saldırmak ya da başka birinin yardımı kanalı bozar ve çubuğun az sayıdaki şarjından birine mal olur, şarj kalmazsa da görevi yeniden alman gerekir. {spell:1265843} seni yerine sabitler ama kanalı bozmaz. Her çubuk {npc:3601}'a geri gider."
	["Webwood Lurkers (level 5-6) creep through the woods just north-east, south-west and east of {area:186}. The rod's channel only works on a living beast, standing still while it hits you; moving, attacking it or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. Their Web roots you but does not break the channel. Each rod goes back to {npc:3601}."] = "",
	-- {item:15921} Taming Rod
	["Use the {item:15921} on a living spider"] = "{item:15921} eşyasını canlı bir örümcek üzerinde kullan",

	-- Step 13: Nightsaber Stalker
	-- {spell:2641} Dismiss Pet · {area:259} Lake Al'Ameth · {area:186} Dolanaar
	-- plural, as words: Nightsaber Stalkers = {npc:2043} Nightsaber Stalker
	["Dismiss the spider first (right-click the pet portrait, {spell:2641}): a released practice pet can turn on you. Nightsaber Stalkers (level 7-8) lie on the hillside south of {area:259}, south of {area:186}; the plain Nightsabers by the village do not count."] = "Önce örümceği gönder (pet portresine sağ tıkla, {spell:2641}): serbest bırakılan bir alıştırma pet'i sana saldırabilir. Nightsaber Stalker'lar (7-8. seviye) {area:186} köyünün güneyinde, {area:259} gölünün güneyindeki yamaçta yatar; köyün yanındaki sıradan Nightsaber'lar sayılmaz.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living stalker"] = "{item:15911} eşyasını canlı bir stalker üzerinde kullan",

	-- Step 14: Strigid Screecher
	-- {area:186} Dolanaar
	-- plural, as words: Strigid Screechers = {npc:1996} Strigid Screecher
	["Dismiss the cat. Strigid Screechers (level 7-8), owls, perch in the woods south, south-west and west of {area:186}."] = "Kediyi gönder. Baykuş olan Strigid Screecher'lar (7-8. seviye) {area:186} köyünün güneyindeki, güneybatısındaki ve batısındaki ormanlarda tüner.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living owl"] = "{item:15911} eşyasını canlı bir baykuş üzerinde kullan",

	-- Step 15: Jocaste in Darnassus
	-- {npc:4146} Jocaste · {zone:1457} Darnassus
	["{npc:4146} in {zone:1457}"] = "{npc:4146}, {zone:1457} şehrinde",
	-- {area:186} Dolanaar · {zone:1457} Darnassus · {npc:4146} Jocaste · {area:1658} Cenarion Enclave
	["Take the road west from {area:186} to {zone:1457}. {npc:4146} stands inside the {area:1658} with the hunter trainers; Silvaria, the pet trainer, is up the ramp next to her."] = "{area:186} köyünden batıya giden yolu izleyip {zone:1457} şehrine git. {npc:4146}, {area:1658} içinde Hunter eğitmenleriyle birlikte durur; pet eğitmeni Silvaria onun yanındaki rampanın yukarısında.",

	-- Step 16: Josephine Carson in Goldshire
	-- {npc:251507} Josephine Carson · {area:87} Goldshire
	["{npc:251507} in {area:87}"] = "{npc:251507}, {area:87} kasabasında",
	-- {npc:251507} Josephine Carson · {area:87} Goldshire · {npc:258930} Isaac Chan · {zone:2521} Zephras Isle
	["At 10 go to {npc:251507}, the hunter trainer who stands with the other trainers by the Lion's Pride Inn in {area:87}; {npc:258930}, the pet trainer, is beside her. Skyborne: this is for one who left {zone:2521} without taming; it teaches the same."] = "10. seviyede, {area:87} kasabasındaki Lion's Pride Inn'in yanında diğer eğitmenlerle birlikte duran Hunter eğitmeni {npc:251507} yanına git; pet eğitmeni {npc:258930} onun yanında. Skyborne: bu, {zone:2521} adasından evcilleştirme yapmadan ayrılanlar içindir; aynı şeyi öğretir.",
	-- {npc:251507} Josephine Carson · {item:15911} Taming Rod
	["{npc:251507}: the first {item:15911}"] = "{npc:251507}: ilk {item:15911}",

	-- Step 17: Rockhide Boar
	-- {area:87} Goldshire · {area:64} Maclure Vineyards · {spell:6268} Rushing Charge · {spell:75} Auto Shot
	-- plural, as words: Rockhide Boars = {npc:524} Rockhide Boar
	["Rockhide Boars (level 7-8) graze in three herds south and south-east of {area:87}, toward the {area:64}. The rod's channel only works on a living beast, standing still while it hits you. Moving, fighting back, a heal from someone else or anyone else hitting the beast breaks it and costs one of the rod's few charges; with none left, the quest has to be taken again. The boars use {spell:6268}, so the rod comes before {spell:75}, and killing a boar does not count. Each rod goes back to Josephine. A Dwarf or Night Elf who took Josephine's rod instead of their home trainer's is led through {area:87} from here."] = "Rockhide Boar'lar (7-8. seviye) {area:87} kasabasının güneyinde ve güneydoğusunda, {area:64} bağlarına doğru üç sürü halinde otlar. Çubuğun kanalı yalnızca canlı bir hayvan üzerinde, o sana vururken kıpırdamadan durursan işler. Hareket etmek, karşılık vermek, başka birinden gelen bir iyileştirme ya da başka birinin hayvana vurması kanalı bozar ve çubuğun az sayıdaki şarjından birine mal olur; şarj kalmazsa görevi yeniden alman gerekir. Domuzlar {spell:6268} kullanır, bu yüzden {spell:75}'tan önce çubuğu kullan; bir domuzu öldürmek de sayılmaz. Her çubuk Josephine'e geri gider. Kendi memleketindeki eğitmenin çubuğu yerine Josephine'in çubuğunu alan bir Dwarf ya da Night Elf buradan itibaren {area:87} üzerinden yönlendirilir.",
	-- {item:266158} Taming Rod
	["Use the {item:266158} on a living boar"] = "{item:266158} eşyasını canlı bir domuz üzerinde kullan",
	-- {npc:524} Rockhide Boar
	["Tame {npc:524}"] = "{npc:524} evcilleştir",

	-- Step 18: Gray Forest Wolf
	-- {spell:2641} Dismiss Pet · {area:87} Goldshire · {area:18} Crystal Lake
	["Dismiss the boar first (right-click the pet portrait, {spell:2641}): a released practice pet can turn on you. Gray Forest Wolves (level 7-8) run in the woods east of {area:87}, east of {area:18}."] = "Önce domuzu gönder (pet portresine sağ tıkla, {spell:2641}): serbest bırakılan bir alıştırma pet'i sana saldırabilir. Gray Forest Wolf'lar (7-8. seviye) {area:87} kasabasının doğusundaki, {area:18} gölünün doğusundaki ormanlarda koşar.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living wolf"] = "{item:15911} eşyasını canlı bir kurt üzerinde kullan",
	-- {npc:1922} Gray Forest Wolf
	["Tame {npc:1922}"] = "{npc:1922} evcilleştir",

	-- Step 19: Young Forest Bear
	-- {area:87} Goldshire
	-- plural, as words: Young Forest Bears = {npc:822} Young Forest Bear
	["Dismiss the wolf. Young Forest Bears (level 8-9) roam the woods just south of {area:87}, with more south-west and south-east of town."] = "Kurdu gönder. Young Forest Bear'lar (8-9. seviye) {area:87} kasabasının hemen güneyindeki ormanlarda, daha fazlası kasabanın güneybatısında ve güneydoğusunda dolaşır.",
	-- {npc:822} Young Forest Bear
	["Tame {npc:822}"] = "{npc:822} evcilleştir",
	-- {npc:258930} Isaac Chan · {spell:5149} Beast Training
	["{npc:258930}, beside her: {spell:5149}"] = "{npc:258930}, onun yanında: {spell:5149}",

	-- Step 20: Your first pet
	["Your first pet"] = "İlk pet'in",
	-- {spell:1515} Tame Beast · {spell:17253} Bite
	["{spell:1515} works like the rod: a beast of your level or lower, a channel you must not move during, the beast hitting you all the while. A pet keeps the level you tame it at and levels up with you; it can never be above your level, so tame one close to yours. Each family has its own ability on Forever (a boar's Charge, for example). For levelling, a cat hits hardest (Claw and {spell:17253}) and a boar takes more punishment."] = "{spell:1515} çubuk gibi çalışır: hayvan senin seviyende ya da daha düşük olmalı, kanal süresince kımıldamamalısın ve hayvan bu sırada sana vurmaya devam eder. Pet, evcilleştirdiğin seviyede kalır ve seninle birlikte seviye atlar; asla senin seviyenin üstüne çıkamaz, bu yüzden seviyene yakın birini evcilleştir. Forever'da her ailenin kendi becerisi vardır (örneğin domuzun Charge'ı). Seviye atlarken en sert kedi vurur (Claw ve {spell:17253}), domuz ise daha çok darbeye dayanır.",
	["Tame a beast of your level to keep"] = "Yanında tutmak için seviyende bir hayvan evcilleştir",
	-- {area:87} Goldshire · {zone:1436} Westfall
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["Near {area:87} there are no cats: Prowlers (wolves, level 9-10) roam eastern Elwynn, Longsnouts (boars, 10-11) its far south-west by the {zone:1436} border; at 12-13, Young Goretusks (boars) graze the fields of northern {zone:1436}."] = "{area:87} yakınında kedi yok: Prowler'lar (kurt, 9-10. seviye) doğu Elwynn'de, Longsnout'lar (domuz, 10-11) bölgenin en güneybatısında, {zone:1436} sınırının yanında dolaşır; 12-13. seviyede Young Goretusk'lar (domuz) kuzey {zone:1436} tarlalarında otlar.",
	-- {area:131} Kharanos · {zone:1426} Dun Morogh · {zone:1432} Loch Modan
	-- plural, as words: Snow Leopards = {npc:1201} Snow Leopard · Scarred Crag Boars = {npc:1689} Scarred Crag Boar · Mountain Boars = {npc:1190} Mountain Boar
	["Near {area:131}: Snow Leopards (cats, level 7-8) prowl all over {zone:1426}, Scarred Crag Boars (9-10) its east toward {zone:1432}; at 10-11, Mountain Boars roam western {zone:1432}."] = "{area:131} yakınında: Snow Leopard'lar (kedi, 7-8. seviye) {zone:1426} bölgesinin her yerinde, Scarred Crag Boar'lar (9-10) bölgenin doğusunda, {zone:1432} yönünde dolaşır; 10-11. seviyede Mountain Boar'lar batı {zone:1432} bölgesinde dolaşır.",
	-- {area:186} Dolanaar · {zone:1438} Teldrassil
	-- plural, as words: Elder Nightsabers = {npc:2033} Elder Nightsaber · Feral Nightsabers = {npc:2034} Feral Nightsaber
	["Near {area:186}: Elder Nightsabers (cats, level 8-9) and Feral Nightsabers (cats, 10-11) prowl the woods of north-western {zone:1438}."] = "{area:186} yakınında: Elder Nightsaber'lar (kedi, 8-9. seviye) ve Feral Nightsaber'lar (kedi, 10-11) kuzeybatı {zone:1438} ormanlarında dolaşır.",
	-- {area:16638} Valanaar · {area:16626} Gustberry Lowlands · {zone:2521} Zephras Isle
	-- plural, as words: Vuldren Alphas = {npc:250874} Vuldren Alpha · Shriekling Matriarchs = {npc:253283} Shriekling Matriarch · Shadowgale Urseras = {npc:250927} Shadowgale Ursera
	["Near {area:16638}: Vuldren Alphas (level 10), the beast of your last practice tame, hunt the {area:16626}; Shriekling Matriarchs (raptors, level 9) nest just west of {area:16638}; Shadowgale Urseras (bears, 10-11) roam the north of {zone:2521}."] = "{area:16638} yakınında: son alıştırma evcilleştirmendeki hayvan olan Vuldren Alpha'lar (10. seviye) {area:16626} ovalarında avlanır; Shriekling Matriarch'lar (raptor, 9. seviye) {area:16638} kasabasının hemen batısında yuva yapar; Shadowgale Ursera'lar (ayı, 10-11) {zone:2521} adasının kuzeyinde dolaşır.",
	-- {spell:1584} Feed Pet · {area:87} Goldshire · {zone:1457} Darnassus · {zone:2521} Zephras Isle · {area:131} Kharanos · {area:186} Dolanaar
	["{spell:1584}: open your spellbook, cast {spell:1584} and click a food your pet's family eats (the pet's tooltip lists them: cats eat meat and fish, boars almost anything). Raw meat looted from beasts counts. To buy: Toddrick the butcher in {area:87}, Jaeana in {zone:1457} and the innkeepers on {zone:2521} sell meat; the innkeepers of {area:131} and {area:186} sell bread. Food near the pet's level makes it happiest; much lower food gives about half. You cannot feed in combat."] = "{spell:1584}: büyü kitabını (Spellbook) aç, {spell:1584} kullan ve pet'inin ailesinin yediği bir yiyeceğe tıkla (pet'in ipucu bunları listeler: kediler et ve balık, domuzlar neredeyse her şeyi yer). Hayvanlardan toplanan çiğ et de sayılır. Satın almak için: {area:87} kasabasındaki kasap Toddrick, {zone:1457} şehrindeki Jaeana ve {zone:2521} adasındaki hancılar et satar; {area:131} ve {area:186} hancıları ekmek satar. Pet'in seviyesine yakın yiyecek onu en mutlu eder; çok daha düşük seviyeli yiyecek yaklaşık yarısı kadar etki eder. Savaştayken besleyemezsin.",
	["Happiness: the face on the pet frame. An unhappy pet does three quarters of its damage, a happy one a quarter more. Happiness drains slowly, faster when the pet dies; a pet left unhappy too long can run away."] = "Mutluluk: pet çerçevesindeki yüz. Mutsuz bir pet hasarının dörtte üçünü, mutlu bir pet dörtte bir fazlasını verir. Mutluluk yavaşça azalır, pet ölünce daha hızlı; çok uzun süre mutsuz kalan bir pet kaçıp gidebilir.",
	-- {spell:5149} Beast Training
	["Loyalty grows with time and kills. Each loyalty rank raises the training points you spend in {spell:5149} (pet level times loyalty rank minus one)."] = "Sadakat zamanla ve öldürdükçe artar. Her sadakat rütbesi {spell:5149} içinde harcayabileceğin eğitim puanlarını artırır (pet'in seviyesi çarpı sadakat rütbesi eksi bir).",
	-- {spell:5149} Beast Training · {area:87} Goldshire · {npc:9980} Shelby Stoneflint · {area:131} Kharanos · {area:186} Dolanaar · {npc:265756} Genn Fairweather · {zone:2521} Zephras Isle
	["{spell:5149} (spellbook, General tab) teaches your current pet the abilities you know. To learn a new ability or rank: leave your pet with a stable master (Erma in {area:87}, {npc:9980} in {area:131}, Seriadne in {area:186}, {npc:265756} on {zone:2521}), tame a beast that has it (its pet spellbook tab shows what it knows), use the ability in fights until the game says you learned it, then take your own pet back and teach it with {spell:5149}. A pet holds four active abilities at most."] = "{spell:5149} (Spellbook, General sekmesi) mevcut pet'ine bildiğin becerileri öğretir. Yeni bir beceri ya da rank öğrenmek için: pet'ini bir ahır ustasına bırak ({area:87} kasabasında Erma, {area:131} köyünde {npc:9980}, {area:186} köyünde Seriadne, {zone:2521} adasında {npc:265756}), o beceriye sahip bir hayvanı evcilleştir (pet büyü kitabı sekmesi ne bildiğini gösterir), oyun öğrendiğini söyleyene kadar bu beceriyi savaşlarda kullan, sonra kendi pet'ini geri al ve ona {spell:5149} ile öğret. Bir pet en fazla dört aktif beceri taşır.",
	-- {spell:1853} Growl · {npc:258930} Isaac Chan · {area:87} Goldshire · {npc:2879} Karrina Mekenda · {zone:1453} Stormwind · {object:28027} Dwarven District · {npc:2878} Peria Lamenur · {area:131} Kharanos · {npc:10090} Belia Thundergranite · {zone:1455} Ironforge · {object:32390} Hall of Arms · {area:186} Dolanaar · {zone:1457} Darnassus · {npc:254411} Quel'dora Quickgale · {area:16638} Valanaar
	["Pet trainers sell {spell:1853} ranks and resistances. Alliance: {npc:258930} in {area:87}, {npc:2879} by the hunter trainers in {zone:1453}'s {object:28027}, {npc:2878} in {area:131}, {npc:10090} in {zone:1455}'s {object:32390}, Keldas in {area:186}, Silvaria in {zone:1457}' Cenarion Enclave, {npc:254411} in {area:16638}."] = "Pet eğitmenleri {spell:1853} rank'larını ve dirençler satar. Alliance: {area:87} kasabasında {npc:258930}, {zone:1453} şehrinin {object:28027} semtinde Hunter eğitmenlerinin yanında {npc:2879}, {area:131} köyünde {npc:2878}, {zone:1455} şehrinin {object:32390} salonunda {npc:10090}, {area:186} köyünde Keldas, {zone:1457} şehrinin Cenarion Enclave'inde Silvaria, {area:16638} kasabasında {npc:254411}.",
	-- {spell:883} Call Pet · {spell:2641} Dismiss Pet · {spell:982} Revive Pet · {spell:136} Mend Pet
	["{spell:883}, {spell:2641} and {spell:982} are in your spellbook now; {spell:136} comes from your trainer at 12. A dead pet needs {spell:982}; one that is away more than about 100 yards is dismissed and comes back with {spell:883}."] = "{spell:883}, {spell:2641} ve {spell:982} artık büyü kitabında; {spell:136} 12. seviyede eğitmeninden gelir. Ölü bir pet için {spell:982} gerekir; yaklaşık 100 yarddan uzaktaki bir pet gönderilir ve {spell:883} ile geri gelir.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Webwood Lurkers (level 5-6) creep through the woods just north-east, south-west and east of {area:186}. The rod's channel only works on a living beast, standing still while it hits you; moving, attacking it or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. Their {spell:1265843} roots you but does not break the channel. Each rod goes back to {npc:3601}."] = "Webwood Lurker'lar (5-6. seviye) {area:186} köyünün hemen kuzeydoğusundaki, güneybatısındaki ve doğusundaki ormanlarda sürünür. Çubuğun kanalı yalnızca canlı bir hayvan üzerinde, o sana vururken kıpırdamadan durursan işler; hareket etmek, ona saldırmak ya da başka birinin yardımı kanalı bozar ve çubuğun az sayıdaki şarjından birine mal olur, şarj kalmazsa da görevi yeniden alman gerekir. {spell:1265843} seni yerine sabitler ama kanalı bozmaz. Her çubuk {npc:3601}'a geri gider.",
}
