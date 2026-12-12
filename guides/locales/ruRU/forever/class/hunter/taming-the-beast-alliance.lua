-- Russian (ruRU): the guide forever/class/hunter/taming-the-beast-alliance (forever/class/hunter/taming-the-beast-alliance.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:6063} Taming the Beast
	["{quest:6063} (Alliance)"] = "{quest:6063} (Альянс)",
	-- {item:15911} Taming Rod · {spell:1515} Tame Beast · {spell:5149} Beast Training
	["Your own pet at 10: three practice tames with a {item:15911} teach {spell:1515}, then {spell:5149}."] = "Свой питомец на 10-м уровне: три тренировочных приручения с предметом {item:15911} научат {spell:1515}, затем {spell:5149}.",

	-- Step 1: Elayaa Easewind
	-- {npc:254084} Elayaa Easewind · {zone:2521} Zephras Isle · {area:16638} Valanaar · {quest:94007} Taming the Beast
	["At 10, {npc:254084}, a hunter trainer on {zone:2521}, may send you on to {area:16638} with {quest:94007}. It is only a pointer: skip it if you are already in {area:16638}."] = "На 10-м уровне {npc:254084}, наставник охотников на острове {zone:2521}, может отправить вас в {area:16638} с заданием {quest:94007}. Это лишь указатель: пропустите его, если вы уже в {area:16638}.",

	-- Step 2: Quel'ana Quickgale in Valanaar
	-- {npc:252389} Quel'ana Quickgale · {area:16638} Valanaar
	["{npc:252389} in {area:16638}"] = "{npc:252389} ({area:16638})",
	-- {npc:252389} Quel'ana Quickgale · {area:16638} Valanaar · {npc:254411} Quel'dora Quickgale
	["{npc:252389} stands with the trainers by {area:16638}'s west gate, {npc:254411} beside her."] = "{npc:252389} стоит с наставниками у западных ворот ({area:16638}), рядом с ней – {npc:254411}.",
	-- {npc:252389} Quel'ana Quickgale · {item:15911} Taming Rod
	["{npc:252389}: the first {item:15911}"] = "{npc:252389}: первый предмет {item:15911}",

	-- Step 3: Windsong Crawler
	-- {area:16638} Valanaar · {npc:252389} Quel'ana Quickgale
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["Windsong Crawlers live only by water: the nearest scuttle along the shore south-west of {area:16638}, among the crabs. The rod's channel only works on a living crawler, standing still while it hits you; moving, fighting back or anyone else's help breaks it and costs one of the rod's few charges. Killing one does not count. Each rod goes back to {npc:252389}."] = "Ветропесенные ползуны живут только у воды: ближайшие снуют по берегу к юго-западу от {area:16638}, среди крабов. Канал жезла действует только на живого ползуна, и стоять нужно на месте, пока он вас бьёт; движение, ответные удары или чужая помощь прерывают его и тратят один из немногих зарядов жезла. Убийство не засчитывается. Каждый жезл возвращается к {npc:252389}.",
	-- {item:267272} Taming Rod
	["Use the {item:267272} on a living crawler"] = "Используйте {item:267272} на живом ползуне",
	-- {npc:254588} Windsong Crawler
	["Tame {npc:254588}"] = "Приручите: {npc:254588}",

	-- Step 4: Ornery Galestrider
	-- {spell:2641} Dismiss Pet · {area:16626} Gustberry Lowlands · {area:16638} Valanaar
	-- plural, as words: Ornery Galestriders = {npc:251707} Ornery Galestrider
	["Dismiss the crawler first (right-click the pet portrait, {spell:2641}). Ornery Galestriders graze in the {area:16626}, the fields a short walk west and south-west of {area:16638}."] = "Сначала отпустите ползуна (щёлкните правой кнопкой по портрету питомца, {spell:2641}). Сварливые бегуны бурь пасутся в местности {area:16626} – на полях недалеко к западу и юго-западу от {area:16638}.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living galestrider"] = "Используйте {item:15911} на живом бегуне бурь",
	-- {npc:251707} Ornery Galestrider
	["Tame {npc:251707}"] = "Приручить: {npc:251707}",

	-- Step 5: Vuldren Alpha
	-- {area:16626} Gustberry Lowlands
	-- plural, as words: Vuldren Alphas = {npc:250874} Vuldren Alpha
	["Dismiss the galestrider. Vuldren Alphas hunt in the same {area:16626}, a little further south."] = "Отпустите бегуна бурь. Вожаки вулдренов охотятся там же ({area:16626}), чуть дальше к югу.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living alpha"] = "Используйте {item:15911} на живом вожаке",
	-- {npc:250874} Vuldren Alpha
	["Tame {npc:250874}"] = "Приручить: {npc:250874}",
	-- {npc:254411} Quel'dora Quickgale · {spell:5149} Beast Training
	["{npc:254411}, beside her: {spell:5149}"] = "{npc:254411}, рядом с ней: {spell:5149}",

	-- Step 6: Grif Wildheart in Kharanos
	-- {npc:1231} Grif Wildheart · {area:131} Kharanos
	["{npc:1231} in {area:131}"] = "{npc:1231} ({area:131})",
	-- {npc:1231} Grif Wildheart · {area:131} Kharanos · {quest:6074} The Hunter's Path · {npc:5116} Olmin Burningbeard · {zone:1455} Ironforge · {npc:11807} Tristane Shadowstone · {npc:5515} Einris Brightspear · {zone:1453} Stormwind · {npc:251507} Josephine Carson · {area:87} Goldshire
	["At 10 go to {npc:1231}, the hunter trainer at the smithy in {area:131}. {quest:6074} from {npc:5116} in {zone:1455}, {npc:11807} north-west of {area:131} or {npc:5515} in {zone:1453} also leads here, for a little experience; it is only a pointer. In Elwynn at 10 instead? {npc:251507}'s chain in {area:87} teaches the same."] = "На 10-м уровне идите к наставнику охотников {npc:1231} у кузницы ({area:131}). Задание {quest:6074} от {npc:5116} ({zone:1455}), {npc:11807} к северо-западу от {area:131} или {npc:5515} ({zone:1453}) тоже ведёт сюда и даёт немного опыта; это лишь указатель. Вы в Элвиннском лесу на 10-м уровне? Цепочка заданий {npc:251507} ({area:87}) учит тому же.",
	-- {npc:1231} Grif Wildheart · {item:15911} Taming Rod
	["{npc:1231}: the first {item:15911}"] = "{npc:1231}: первый предмет {item:15911}",

	-- Step 7: Large Crag Boar
	-- {area:131} Kharanos · {npc:1231} Grif Wildheart · {spell:6268} Rushing Charge · {spell:75} Auto Shot
	-- plural, as words: Large Crag Boars = {npc:1126} Large Crag Boar
	["Large Crag Boars (level 6-7) root around the fields west, south and north-west of {area:131} and respawn every 3 minutes. The rod's channel only works on a living beast, standing still while it hits you. Moving, fighting back, being out of range or anyone else's help breaks it and costs one of the rod's few charges; with none left, the quest has to be taken again from {npc:1231}. The boars use {spell:6268} from 25 yards, so the rod comes before {spell:75}. Each rod goes back to {npc:1231}."] = "Крупные скальные кабаны (6–7-й уровень) роются на полях к западу, югу и северо-западу от {area:131} и появляются вновь каждые 3 минуты. Канал жезла действует только на живого зверя, и стоять нужно на месте, пока он вас бьёт. Движение, ответные удары, слишком большое расстояние или чужая помощь прерывают его и тратят один из немногих зарядов жезла; если зарядов не осталось, задание придётся взять у {npc:1231} заново. Кабаны применяют {spell:6268} с 25 метров, поэтому жезл – раньше, чем {spell:75}. Каждый жезл возвращается к {npc:1231}.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living boar"] = "Используйте {item:15911} на живом кабане",

	-- Step 8: Snow Leopard
	-- {spell:2641} Dismiss Pet · {area:131} Kharanos
	-- plural, as words: Snow Leopards = {npc:1201} Snow Leopard · Juvenile Snow Leopards = {npc:1199} Juvenile Snow Leopard
	["Dismiss the boar first (right-click the pet portrait, {spell:2641}): a released practice pet can turn on you. Snow Leopards (level 7-8) prowl the slopes south-east of {area:131}, more north-west and west of it; the smaller Juvenile Snow Leopards do not count."] = "Сначала отпустите кабана (щёлкните правой кнопкой по портрету питомца, {spell:2641}): отпущенный тренировочный питомец может напасть на вас. Снежные барсы (7–8-й уровень) бродят по склонам к юго-востоку от {area:131}, ещё больше – к северо-западу и западу; маленькие молодые снежные барсы не засчитываются.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living leopard"] = "Используйте {item:15911} на живом барсе",

	-- Step 9: Ice Claw Bear
	-- {area:131} Kharanos · {area:77} Anvilmar · {spell:3130} Ice Claw
	-- plural, as words: Ice Claw Bears = {npc:1196} Ice Claw Bear
	["Dismiss the leopard. Ice Claw Bears (level 7-8) roam the hills around {area:131}, many south-east of it and more north-west toward {area:77}; their {spell:3130} hits hard, so start at full health."] = "Отпустите барса. Ледяные когтистые медведи (7–8-й уровень) бродят по холмам вокруг {area:131}, многие – к юго-востоку, ещё больше – к северо-западу, в сторону {area:77}; их {spell:3130} бьёт сильно, так что начинайте с полным здоровьем.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living bear"] = "Используйте {item:15911} на живом медведе",

	-- Step 10: Belia Thundergranite in Ironforge
	-- {npc:10090} Belia Thundergranite · {zone:1455} Ironforge
	["{npc:10090} in {zone:1455}"] = "{npc:10090} ({zone:1455})",
	-- {npc:10090} Belia Thundergranite · {object:32390} Hall of Arms · {zone:1455} Ironforge · {object:32359} Military Ward
	["{npc:10090}, the pet trainer, stands in the {object:32390} in {zone:1455}'s {object:32359}, by the hunter trainers."] = "{npc:10090}, укротительница питомцев, стоит в здании {object:32390} в районе {object:32359} ({zone:1455}), рядом с наставниками охотников.",

	-- Step 11: Dazalar in Dolanaar
	-- {npc:3601} Dazalar · {area:186} Dolanaar
	["{npc:3601} in {area:186}"] = "{npc:3601} ({area:186})",
	-- {npc:3601} Dazalar · {area:186} Dolanaar · {quest:6071} The Hunter's Path · {npc:3596} Ayanna Everstride · {area:256} Aldrassil · {npc:4146} Jocaste · {zone:1457} Darnassus · {npc:5515} Einris Brightspear · {zone:1453} Stormwind · {npc:5116} Olmin Burningbeard · {zone:1455} Ironforge · {npc:1231} Grif Wildheart · {area:131} Kharanos · {npc:251507} Josephine Carson · {area:87} Goldshire
	["At 10 go to {npc:3601}, the hunter trainer in {area:186}. {quest:6071} from {npc:3596} at {area:256}, {npc:4146} in {zone:1457}, {npc:5515} in {zone:1453}, {npc:5116} in {zone:1455} or {npc:1231} in {area:131} also leads here, for a little experience; it is only a pointer. In Elwynn at 10 instead? {npc:251507}'s chain in {area:87} teaches the same."] = "На 10-м уровне идите к наставнику охотников {npc:3601} ({area:186}). Задание {quest:6071} от {npc:3596} ({area:256}), {npc:4146} ({zone:1457}), {npc:5515} ({zone:1453}), {npc:5116} ({zone:1455}) или {npc:1231} ({area:131}) тоже ведёт сюда и даёт немного опыта; это лишь указатель. Вы в Элвиннском лесу на 10-м уровне? Цепочка заданий {npc:251507} ({area:87}) учит тому же.",
	-- {npc:3601} Dazalar · {item:15911} Taming Rod
	["{npc:3601}: the first {item:15911}"] = "{npc:3601}: первый предмет {item:15911}",

	-- Step 12: Webwood Lurker
	-- {area:186} Dolanaar · {npc:3601} Dazalar
	-- plural, as words: Webwood Lurkers = {npc:1998} Webwood Lurker
	-- was: ["Webwood Lurkers (level 5-6) creep through the woods just north-east, south-west and east of {area:186}. The rod's channel only works on a living beast, standing still while it hits you; moving, attacking it or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. Their {spell:1265843} roots you but does not break the channel. Each rod goes back to {npc:3601}."] = "Скрытни Паучьего леса (5–6-й уровень) ползают по лесу сразу к северо-востоку, юго-западу и востоку от {area:186}. Канал жезла действует только на живого зверя, и стоять нужно на месте, пока он вас бьёт; движение, атака или чужая помощь прерывают его и тратят один из немногих зарядов жезла, а если зарядов не осталось, задание придётся взять заново. Их {spell:1265843} обездвиживает вас, но канал не прерывает. Каждый жезл возвращается к {npc:3601}."
	["Webwood Lurkers (level 5-6) creep through the woods just north-east, south-west and east of {area:186}. The rod's channel only works on a living beast, standing still while it hits you; moving, attacking it or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. Their Web roots you but does not break the channel. Each rod goes back to {npc:3601}."] = "",
	-- {item:15921} Taming Rod
	["Use the {item:15921} on a living spider"] = "Используйте {item:15921} на живом пауке",

	-- Step 13: Nightsaber Stalker
	-- {spell:2641} Dismiss Pet · {area:259} Lake Al'Ameth · {area:186} Dolanaar
	-- plural, as words: Nightsaber Stalkers = {npc:2043} Nightsaber Stalker
	["Dismiss the spider first (right-click the pet portrait, {spell:2641}): a released practice pet can turn on you. Nightsaber Stalkers (level 7-8) lie on the hillside south of {area:259}, south of {area:186}; the plain Nightsabers by the village do not count."] = "Сначала отпустите паука (щёлкните правой кнопкой по портрету питомца, {spell:2641}): отпущенный тренировочный питомец может напасть на вас. Ночные саблезубы-охотники (7–8-й уровень) лежат на склоне к югу от {area:259}, южнее {area:186}; обычные ночные саблезубы у деревни не засчитываются.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living stalker"] = "Используйте {item:15911} на живом саблезубе",

	-- Step 14: Strigid Screecher
	-- {area:186} Dolanaar
	-- plural, as words: Strigid Screechers = {npc:1996} Strigid Screecher
	["Dismiss the cat. Strigid Screechers (level 7-8), owls, perch in the woods south, south-west and west of {area:186}."] = "Отпустите кошку. Пронзительные совы (7–8-й уровень) сидят в лесу к югу, юго-западу и западу от {area:186}.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living owl"] = "Используйте {item:15911} на живой сове",

	-- Step 15: Jocaste in Darnassus
	-- {npc:4146} Jocaste · {zone:1457} Darnassus
	["{npc:4146} in {zone:1457}"] = "{npc:4146} ({zone:1457})",
	-- {area:186} Dolanaar · {zone:1457} Darnassus · {npc:4146} Jocaste · {area:1658} Cenarion Enclave
	["Take the road west from {area:186} to {zone:1457}. {npc:4146} stands inside the {area:1658} with the hunter trainers; Silvaria, the pet trainer, is up the ramp next to her."] = "Идите по дороге на запад от {area:186} в {zone:1457}. {npc:4146} стоит в здании {area:1658} с наставниками охотников; Сильвария, укротительница питомцев, – вверх по пандусу рядом с ней.",

	-- Step 16: Josephine Carson in Goldshire
	-- {npc:251507} Josephine Carson · {area:87} Goldshire
	["{npc:251507} in {area:87}"] = "{npc:251507} ({area:87})",
	-- {npc:251507} Josephine Carson · {area:87} Goldshire · {npc:258930} Isaac Chan · {zone:2521} Zephras Isle
	["At 10 go to {npc:251507}, the hunter trainer who stands with the other trainers by the Lion's Pride Inn in {area:87}; {npc:258930}, the pet trainer, is beside her. Skyborne: this is for one who left {zone:2521} without taming; it teaches the same."] = "На 10-м уровне идите к наставнице охотников {npc:251507}, которая стоит с другими наставниками у таверны «Гордость льва» ({area:87}); {npc:258930}, укротитель питомцев, рядом с ней. Неборождённые: это для тех, кто покинул {zone:2521}, никого не приручив; учит тому же.",
	-- {npc:251507} Josephine Carson · {item:15911} Taming Rod
	["{npc:251507}: the first {item:15911}"] = "{npc:251507}: первый предмет {item:15911}",

	-- Step 17: Rockhide Boar
	-- {area:87} Goldshire · {area:64} Maclure Vineyards · {spell:6268} Rushing Charge · {spell:75} Auto Shot
	-- plural, as words: Rockhide Boars = {npc:524} Rockhide Boar
	["Rockhide Boars (level 7-8) graze in three herds south and south-east of {area:87}, toward the {area:64}. The rod's channel only works on a living beast, standing still while it hits you. Moving, fighting back, a heal from someone else or anyone else hitting the beast breaks it and costs one of the rod's few charges; with none left, the quest has to be taken again. The boars use {spell:6268}, so the rod comes before {spell:75}, and killing a boar does not count. Each rod goes back to Josephine. A Dwarf or Night Elf who took Josephine's rod instead of their home trainer's is led through {area:87} from here."] = "Каменношкурые кабаны (7–8-й уровень) пасутся тремя стадами к югу и юго-востоку от {area:87}, в сторону местности {area:64}. Канал жезла действует только на живого зверя, и стоять нужно на месте, пока он вас бьёт. Движение, ответные удары, чужое лечение или чужие удары по зверю прерывают его и тратят один из немногих зарядов жезла; если зарядов не осталось, задание придётся взять заново. Кабаны применяют {spell:6268}, поэтому жезл – раньше, чем {spell:75}, а убийство кабана не засчитывается. Каждый жезл возвращается к Джозефине. Дворф или ночной эльф, взявший жезл у Джозефины, а не у своего наставника, проходит отсюда через {area:87}.",
	-- {item:266158} Taming Rod
	["Use the {item:266158} on a living boar"] = "Используйте {item:266158} на живом кабане",
	-- {npc:524} Rockhide Boar
	["Tame {npc:524}"] = "Приручить: {npc:524}",

	-- Step 18: Gray Forest Wolf
	-- {spell:2641} Dismiss Pet · {area:87} Goldshire · {area:18} Crystal Lake
	["Dismiss the boar first (right-click the pet portrait, {spell:2641}): a released practice pet can turn on you. Gray Forest Wolves (level 7-8) run in the woods east of {area:87}, east of {area:18}."] = "Сначала отпустите кабана (щёлкните правой кнопкой по портрету питомца, {spell:2641}): отпущенный тренировочный питомец может напасть на вас. Серые лесные волки (7–8-й уровень) бегают в лесу к востоку от {area:87}, восточнее {area:18}.",
	-- {item:15911} Taming Rod
	["Use the {item:15911} on a living wolf"] = "Используйте {item:15911} на живом волке",
	-- {npc:1922} Gray Forest Wolf
	["Tame {npc:1922}"] = "Приручить: {npc:1922}",

	-- Step 19: Young Forest Bear
	-- {area:87} Goldshire
	-- plural, as words: Young Forest Bears = {npc:822} Young Forest Bear
	["Dismiss the wolf. Young Forest Bears (level 8-9) roam the woods just south of {area:87}, with more south-west and south-east of town."] = "Отпустите волка. Молодые лесные медведи (8–9-й уровень) бродят по лесу сразу к югу от {area:87}, ещё больше – к юго-западу и юго-востоку от города.",
	-- {npc:822} Young Forest Bear
	["Tame {npc:822}"] = "Приручить: {npc:822}",
	-- {npc:258930} Isaac Chan · {spell:5149} Beast Training
	["{npc:258930}, beside her: {spell:5149}"] = "{npc:258930}, рядом с ней: {spell:5149}",

	-- Step 20: Your first pet
	["Your first pet"] = "Ваш первый питомец",
	-- {spell:1515} Tame Beast · {spell:17253} Bite
	["{spell:1515} works like the rod: a beast of your level or lower, a channel you must not move during, the beast hitting you all the while. A pet keeps the level you tame it at and levels up with you; it can never be above your level, so tame one close to yours. Each family has its own ability on Forever (a boar's Charge, for example). For levelling, a cat hits hardest (Claw and {spell:17253}) and a boar takes more punishment."] = "{spell:1515} работает как жезл: зверь вашего уровня или ниже, канал, во время которого нельзя двигаться, а зверь всё это время бьёт вас. Питомец сохраняет уровень, на котором его приручили, и растёт вместе с вами; выше вашего уровня он быть не может, так что приручайте зверя близкого уровня. У каждого семейства на Forever своя способность (например, «Рывок» у кабана). Для прокачки сильнее всех бьёт кошка («Цапнуть» и {spell:17253}), а кабан выдерживает больше урона.",
	["Tame a beast of your level to keep"] = "Приручите зверя своего уровня, чтобы оставить его",
	-- {area:87} Goldshire · {zone:1436} Westfall
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["Near {area:87} there are no cats: Prowlers (wolves, level 9-10) roam eastern Elwynn, Longsnouts (boars, 10-11) its far south-west by the {zone:1436} border; at 12-13, Young Goretusks (boars) graze the fields of northern {zone:1436}."] = "Рядом с {area:87} кошек нет: бродячие волки (волки, 9–10-й уровень) рыщут на востоке Элвиннского леса, длиннорылы (кабаны, 10–11) — на дальнем юго-западе у границы с {zone:1436}; на 12–13-м уровне молодые кабаны-клыкачи (кабаны) пасутся на полях северной части зоны {zone:1436}.",
	-- {area:131} Kharanos · {zone:1426} Dun Morogh · {zone:1432} Loch Modan
	-- plural, as words: Snow Leopards = {npc:1201} Snow Leopard · Scarred Crag Boars = {npc:1689} Scarred Crag Boar · Mountain Boars = {npc:1190} Mountain Boar
	["Near {area:131}: Snow Leopards (cats, level 7-8) prowl all over {zone:1426}, Scarred Crag Boars (9-10) its east toward {zone:1432}; at 10-11, Mountain Boars roam western {zone:1432}."] = "Рядом с {area:131}: снежные барсы (кошки, 7–8-й уровень) водятся по всей зоне {zone:1426}, покрытые шрамами скальные кабаны (9–10) — на её востоке, ближе к {zone:1432}; на 10–11-м уровне горные кабаны бродят на западе зоны {zone:1432}.",
	-- {area:186} Dolanaar · {zone:1438} Teldrassil
	-- plural, as words: Elder Nightsabers = {npc:2033} Elder Nightsaber · Feral Nightsabers = {npc:2034} Feral Nightsaber
	["Near {area:186}: Elder Nightsabers (cats, level 8-9) and Feral Nightsabers (cats, 10-11) prowl the woods of north-western {zone:1438}."] = "Рядом с {area:186}: старые ночные саблезубы (кошки, 8–9-й уровень) и дикие ночные саблезубы (кошки, 10–11) рыщут в лесах на северо-западе зоны {zone:1438}.",
	-- {area:16638} Valanaar · {area:16626} Gustberry Lowlands · {zone:2521} Zephras Isle
	-- plural, as words: Vuldren Alphas = {npc:250874} Vuldren Alpha · Shriekling Matriarchs = {npc:253283} Shriekling Matriarch · Shadowgale Urseras = {npc:250927} Shadowgale Ursera
	["Near {area:16638}: Vuldren Alphas (level 10), the beast of your last practice tame, hunt the {area:16626}; Shriekling Matriarchs (raptors, level 9) nest just west of {area:16638}; Shadowgale Urseras (bears, 10-11) roam the north of {zone:2521}."] = "Рядом с {area:16638}: вожаки вульдренов (10-й уровень) — зверь вашего последнего тренировочного приручения — охотятся в местности {area:16626}; матриархи визгунов (ящеры, 9-й уровень) гнездятся сразу к западу от {area:16638}; урсеры Теневого Шквала (медведи, 10–11) бродят на севере зоны {zone:2521}.",
	-- {spell:1584} Feed Pet · {area:87} Goldshire · {zone:1457} Darnassus · {zone:2521} Zephras Isle · {area:131} Kharanos · {area:186} Dolanaar
	["{spell:1584}: open your spellbook, cast {spell:1584} and click a food your pet's family eats (the pet's tooltip lists them: cats eat meat and fish, boars almost anything). Raw meat looted from beasts counts. To buy: Toddrick the butcher in {area:87}, Jaeana in {zone:1457} and the innkeepers on {zone:2521} sell meat; the innkeepers of {area:131} and {area:186} sell bread. Food near the pet's level makes it happiest; much lower food gives about half. You cannot feed in combat."] = "{spell:1584}: откройте книгу заклинаний, примените {spell:1584} и щелкните по еде, которую ест семейство вашего питомца (она указана в подсказке питомца: кошки едят мясо и рыбу, кабаны — почти всё). Подходит и сырое мясо, добытое со зверей. Где купить: мясо продают мясник Тоддрик ({area:87}), Джаэна ({zone:1457}) и трактирщики на острове {zone:2521}; трактирщики в {area:131} и {area:186} продают хлеб. Еда, близкая к уровню питомца, радует его больше всего; гораздо более низкая дает примерно половину. Кормить питомца в бою нельзя.",
	["Happiness: the face on the pet frame. An unhappy pet does three quarters of its damage, a happy one a quarter more. Happiness drains slowly, faster when the pet dies; a pet left unhappy too long can run away."] = "Настроение: лицо на рамке питомца. Недовольный питомец наносит три четверти урона, довольный — на четверть больше. Настроение медленно падает, а при смерти питомца — быстрее; питомец, слишком долго остающийся недовольным, может сбежать.",
	-- {spell:5149} Beast Training
	["Loyalty grows with time and kills. Each loyalty rank raises the training points you spend in {spell:5149} (pet level times loyalty rank minus one)."] = "Преданность растет со временем и с убийствами. Каждый ранг преданности увеличивает очки обучения, которые вы тратите в {spell:5149} (уровень питомца, умноженный на ранг преданности минус один).",
	-- {spell:5149} Beast Training · {area:87} Goldshire · {npc:9980} Shelby Stoneflint · {area:131} Kharanos · {area:186} Dolanaar · {npc:265756} Genn Fairweather · {zone:2521} Zephras Isle
	["{spell:5149} (spellbook, General tab) teaches your current pet the abilities you know. To learn a new ability or rank: leave your pet with a stable master (Erma in {area:87}, {npc:9980} in {area:131}, Seriadne in {area:186}, {npc:265756} on {zone:2521}), tame a beast that has it (its pet spellbook tab shows what it knows), use the ability in fights until the game says you learned it, then take your own pet back and teach it with {spell:5149}. A pet holds four active abilities at most."] = "{spell:5149} (книга заклинаний, вкладка «Общее») обучает текущего питомца известным вам способностям. Чтобы узнать новую способность или ранг: оставьте питомца у смотрителя стойл (Эрма в {area:87}, {npc:9980} в {area:131}, Сериадна в {area:186}, {npc:265756} на острове {zone:2521}), приручите зверя, у которого она есть (вкладка его книги заклинаний показывает, что он знает), используйте способность в боях, пока игра не сообщит, что вы ее изучили, затем заберите своего питомца и обучите его через {spell:5149}. У питомца может быть не более четырех активных способностей.",
	-- {spell:1853} Growl · {npc:258930} Isaac Chan · {area:87} Goldshire · {npc:2879} Karrina Mekenda · {zone:1453} Stormwind · {object:28027} Dwarven District · {npc:2878} Peria Lamenur · {area:131} Kharanos · {npc:10090} Belia Thundergranite · {zone:1455} Ironforge · {object:32390} Hall of Arms · {area:186} Dolanaar · {zone:1457} Darnassus · {npc:254411} Quel'dora Quickgale · {area:16638} Valanaar
	["Pet trainers sell {spell:1853} ranks and resistances. Alliance: {npc:258930} in {area:87}, {npc:2879} by the hunter trainers in {zone:1453}'s {object:28027}, {npc:2878} in {area:131}, {npc:10090} in {zone:1455}'s {object:32390}, Keldas in {area:186}, Silvaria in {zone:1457}' Cenarion Enclave, {npc:254411} in {area:16638}."] = "Учителя питомцев продают ранги {spell:1853} и сопротивления. Альянс: {npc:258930} ({area:87}), {npc:2879} возле учителей охотников ({zone:1453}, {object:28027}), {npc:2878} ({area:131}), {npc:10090} ({zone:1455}, {object:32390}), Келдас ({area:186}), Сильвария (Анклав Ценариона, {zone:1457}), {npc:254411} ({area:16638}).",
	-- {spell:883} Call Pet · {spell:2641} Dismiss Pet · {spell:982} Revive Pet · {spell:136} Mend Pet
	["{spell:883}, {spell:2641} and {spell:982} are in your spellbook now; {spell:136} comes from your trainer at 12. A dead pet needs {spell:982}; one that is away more than about 100 yards is dismissed and comes back with {spell:883}."] = "{spell:883}, {spell:2641} и {spell:982} теперь есть в вашей книге заклинаний; {spell:136} можно получить у учителя на 12-м уровне. Погибшему питомцу нужно {spell:982}; питомец, удалившийся более чем примерно на 100 метров, отзывается и возвращается через {spell:883}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Webwood Lurkers (level 5-6) creep through the woods just north-east, south-west and east of {area:186}. The rod's channel only works on a living beast, standing still while it hits you; moving, attacking it or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. Their {spell:1265843} roots you but does not break the channel. Each rod goes back to {npc:3601}."] = "Скрытни Паучьего леса (5–6-й уровень) ползают по лесу сразу к северо-востоку, юго-западу и востоку от {area:186}. Канал жезла действует только на живого зверя, и стоять нужно на месте, пока он вас бьёт; движение, атака или чужая помощь прерывают его и тратят один из немногих зарядов жезла, а если зарядов не осталось, задание придётся взять заново. Их {spell:1265843} обездвиживает вас, но канал не прерывает. Каждый жезл возвращается к {npc:3601}.",
	-- ["Your own pet at 10: three practice tames with a {item:15908} teach {spell:1515}, then {spell:5149}."] = "Свой питомец на 10-м уровне: три тренировочных приручения с предметом {item:15908} научат {spell:1515}, затем {spell:5149}.",
}
