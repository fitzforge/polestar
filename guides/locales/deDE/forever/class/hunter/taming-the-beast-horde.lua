-- German (deDE): the guide forever/class/hunter/taming-the-beast-horde (forever/class/hunter/taming-the-beast-horde.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:6061} Taming the Beast
	["{quest:6061} (Horde)"] = "{quest:6061} (Horde)",
	-- {item:15914} Taming Rod · {spell:1515} Tame Beast · {spell:5149} Beast Training
	-- was: ["Your own pet at 10: three practice tames with a {item:15908} teach {spell:1515}, then {spell:5149}."] = "Dein eigener Begleiter mit Stufe 10: Drei Übungszähmungen mit {item:15908} bringen dir {spell:1515} bei, dann {spell:5149}."
	["Your own pet at 10: three practice tames with a {item:15914} teach {spell:1515}, then {spell:5149}."] = "Dein eigener Begleiter mit Stufe 10: Drei Übungszähmungen mit {item:15914} bringen dir {spell:1515} bei, dann {spell:5149}.",

	-- Step 1: Thotar in Razor Hill
	-- {npc:3171} Thotar · {area:362} Razor Hill
	["{npc:3171} in {area:362}"] = "{npc:3171} in {area:362}",
	-- {npc:3171} Thotar · {area:362} Razor Hill · {npc:3407} Sian'dur · {zone:1454} Orgrimmar · {npc:11814} Kali Remik · {area:367} Sen'jin Village · {npc:3038} Kary Thunderhorn · {zone:1456} Thunder Bluff · {quest:6068} The Hunter's Path
	["At 10 go to {npc:3171}, the hunter trainer inside the barracks in {area:362}. If {npc:3407} in {zone:1454}, {npc:11814} in {area:367} or {npc:3038} in {zone:1456} hands you {quest:6068}, take it and hand it to {npc:3171} for a little experience; it is only a pointer, and you can take the first rod without it."] = "Geh mit Stufe 10 zu {npc:3171}, dem Jägerlehrer in der Kaserne in {area:362}. Wenn dir {npc:3407} in {zone:1454}, {npc:11814} in {area:367} oder {npc:3038} in {zone:1456} {quest:6068} gibt, nimm die Quest an und gib sie für ein wenig Erfahrung bei {npc:3171} ab; es ist nur ein Hinweis, und den ersten Stab bekommst du auch ohne sie.",
	-- {npc:3171} Thotar · {item:15914} Taming Rod
	["{npc:3171}: the first {item:15914}"] = "{npc:3171}: der erste {item:15914}",

	-- Step 2: Dire Mottled Boar
	-- {area:362} Razor Hill · {npc:3171} Thotar · {spell:75} Auto Shot
	-- plural, as words: Dire Mottled Boars = {npc:3099} Dire Mottled Boar
	["Dire Mottled Boars (level 6-7) roam just north and west of {area:362}. The rod's channel only works on a living beast from inside its range, standing still while the beast hits you. Moving, fighting back, a heal from someone else or anyone else hitting the beast breaks it and costs one of the rod's few charges; with none left, the quest has to be taken again from {npc:3171}. The boars charge from 20 yards, so the rod comes before {spell:75}. The tamed boar becomes your pet for practice. Each rod goes back to {npc:3171}."] = "Scheckige Terroreber (Stufe 6-7) streifen direkt nördlich und westlich von {area:362} umher. Das Kanalisieren des Stabs wirkt nur auf ein lebendes Tier aus seiner Reichweite, du musst stillstehen, während das Tier dich schlägt. Bewegen, Zurückschlagen, eine Heilung von jemand anderem oder fremde Treffer auf das Tier unterbrechen es und kosten eine der wenigen Ladungen des Stabs; wenn sie aufgebraucht sind, musst du die Quest bei {npc:3171} erneut annehmen. Die Eber stürmen aus 20 Metern los, also fang mit dem Stab an, nicht mit {spell:75}. Der gezähmte Eber wird zur Übung dein Begleiter. Behalte jeden Stab: Er geht zurück an {npc:3171}.",
	-- {item:15917} Taming Rod
	["Use the {item:15917} on a living boar"] = "Benutze {item:15917} an einem lebenden Eber",

	-- Step 3: Surf Crawler
	-- {spell:2641} Dismiss Pet · {area:367} Sen'jin Village · {area:368} Echo Isles
	-- plural, as words: Surf Crawlers = {npc:3107} Surf Crawler · Pygmy Surf Crawlers = {npc:3106} Pygmy Surf Crawler
	["First dismiss the boar (right-click your pet's portrait, {spell:2641}): a released practice pet can turn on you. Surf Crawlers (level 7-8) walk the beaches around {area:367} and the {area:368}; the small Pygmy Surf Crawlers do not count. A crawler runs for help at 15% health, so do not hurt it."] = "Entlasse zuerst den Eber (Rechtsklick auf das Portrait deines Begleiters, {spell:2641}): Ein freigelassener Übungsbegleiter kann sich gegen dich wenden. Brandungskriecher (Stufe 7-8) laufen an den Stränden um {area:367} und die {area:368}; die kleinen Zwergbrandungskriecher zählen nicht. Ein Brandungskriecher holt bei 15% Gesundheit Hilfe, also verletze ihn nicht.",
	-- {item:15914} Taming Rod · {npc:3107} Surf Crawler
	["Use the {item:15914} on a living {npc:3107}"] = "Benutze {item:15914} an einem lebenden {npc:3107}",

	-- Step 4: Armored Scorpid
	-- {area:362} Razor Hill · {spell:1494} Track Beasts
	-- plural, as words: Armored Scorpids = {npc:3126} Armored Scorpid
	["Dismiss the crawler. Armored Scorpids (level 7-8) crawl the dry plains west and south-west of {area:362}, some just south of the road west out of town; {spell:1494} shows them. Their hits can break the channel: start at full health and keep still."] = "Entlasse den Brandungskriecher. Gepanzerte Skorpide (Stufe 7-8) kriechen über die trockenen Ebenen westlich und südwestlich von {area:362}, einige direkt südlich der Straße, die westlich aus der Stadt führt; {spell:1494} zeigt sie an. Ihre Treffer können das Kanalisieren unterbrechen: Fang mit voller Gesundheit an und steh still.",
	-- {item:15914} Taming Rod
	["Use the {item:15914} on a living scorpid"] = "Benutze {item:15914} an einem lebenden Skorpiden",

	-- Step 5: Ormak Grimshot in Orgrimmar
	-- {npc:3352} Ormak Grimshot · {zone:1454} Orgrimmar
	["{npc:3352} in {zone:1454}"] = "{npc:3352} in {zone:1454}",
	-- {zone:1454} Orgrimmar · {npc:3352} Ormak Grimshot · {object:172958} Valley of Honor · {npc:10088} Xao'tsu
	["Follow the road north to {zone:1454}'s gate. {npc:3352} stands with the hunter trainers in the {object:172958}, up the ramp at the city's east side; {npc:10088}, the pet trainer, is a few steps north of him."] = "Folge der Straße nach Norden bis zum Tor von {zone:1454}. {npc:3352} steht bei den Jägerlehrern im {object:172958}, die Rampe hinauf auf der Ostseite der Stadt; {npc:10088}, der Begleiterlehrer, ist ein paar Schritte nördlich von ihm.",

	-- Step 6: Yaw Sharpmane at Bloodhoof
	-- {npc:3065} Yaw Sharpmane
	["{npc:3065} at Bloodhoof"] = "{npc:3065} in Bloodhoof",
	-- {npc:3065} Yaw Sharpmane · {area:222} Bloodhoof Village · {quest:6065} The Hunter's Path · {npc:3038} Kary Thunderhorn · {zone:1456} Thunder Bluff · {npc:3407} Sian'dur · {zone:1454} Orgrimmar · {npc:3171} Thotar · {area:362} Razor Hill
	["At 10 go to {npc:3065}, who stands at the north edge of {area:222}. {quest:6065} from {npc:3038} in {zone:1456}, {npc:3407} in {zone:1454} or {npc:3171} in {area:362} also leads here, for a little experience; it is only a pointer."] = "Geh mit Stufe 10 zu {npc:3065}, der am Nordrand von {area:222} steht. Auch {quest:6065} von {npc:3038} in {zone:1456}, {npc:3407} in {zone:1454} oder {npc:3171} in {area:362} führt hierher, für ein wenig Erfahrung; es ist nur ein Hinweis.",
	-- {npc:3065} Yaw Sharpmane · {item:15914} Taming Rod
	["{npc:3065}: the first {item:15914}"] = "{npc:3065}: der erste {item:15914}",

	-- Step 7: Adult Plainstrider
	-- {area:222} Bloodhoof Village
	-- plural, as words: Adult Plainstriders = {npc:2956} Adult Plainstrider
	["Adult Plainstriders (level 6-7) walk the plains south-west and north-west of {area:222}. The rod's channel only works on a living beast, standing still while it hits you; moving, fighting back or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. A plainstrider flees at 25% health, so damaging it first loses it. Each rod goes back to Yaw."] = "Erwachsene Ebenenschreiter (Stufe 6-7) laufen über die Ebenen südwestlich und nordwestlich von {area:222}. Das Kanalisieren des Stabs wirkt nur auf ein lebendes Tier, du musst stillstehen, während es dich schlägt; Bewegen, Zurückschlagen oder fremde Hilfe unterbrechen es und kosten eine der wenigen Ladungen des Stabs; wenn keine übrig sind, musst du die Quest erneut annehmen. Ein Ebenenschreiter flieht bei 25 % Gesundheit, also beschädige ihn vorher nicht. Behalte jeden Stab: Er geht zurück an Yaw.",
	-- {item:15914} Taming Rod
	["Use the {item:15914} on a living plainstrider"] = "Benutze {item:15914} an einem lebenden Ebenenschreiter",

	-- Step 8: Prairie Stalker
	-- {spell:2641} Dismiss Pet · {area:222} Bloodhoof Village
	-- plural, as words: Prairie Stalkers = {npc:2959} Prairie Stalker
	["Dismiss the plainstrider first (right-click the pet portrait, {spell:2641}): a released practice pet may attack you. Prairie Stalkers (level 7-8) roam the grass north of {area:222}."] = "Entlasse zuerst den Ebenenschreiter (Rechtsklick auf das Begleiterportrait, {spell:2641}): Ein freigelassener Übungsbegleiter kann dich angreifen. Präriepirscher (Stufe 7-8) streifen durch das Gras nördlich von {area:222}.",
	-- {item:15914} Taming Rod
	["Use the {item:15914} on a living stalker"] = "Benutze {item:15914} an einem lebenden Stalker",

	-- Step 9: Swoop
	-- {npc:2970} Swoop
	-- plural, as words: Swoops = {npc:2970} Swoop · Taloned Swoops = {npc:2971} Taloned Swoop
	["Dismiss the stalker. Swoops (level 7-9) glide over the plains north-west and north-east of Bloodhoof; the Taloned Swoops do not count. A {npc:2970}'s knockdown breaks the channel, but it lands only once per channel: start the rod just after it has used it."] = "Entlasse den Pirscher. Sturzflieger (Stufe 7-9) gleiten über die Ebenen nordwestlich und nordöstlich von Bloodhoof; die kralligen Sturzflieger zählen nicht. Der Niederschlag eines {npc:2970} unterbricht das Kanalisieren, trifft aber nur einmal pro Kanalisierung: Starte den Stab direkt, nachdem er ihn eingesetzt hat.",
	-- {item:15914} Taming Rod · {npc:2970} Swoop
	["Use the {item:15914} on a living {npc:2970}"] = "Benutze {item:15914} an einem lebenden {npc:2970}",

	-- Step 10: Holt Thunderhorn in Thunder Bluff
	-- {npc:3039} Holt Thunderhorn · {zone:1456} Thunder Bluff
	["{npc:3039} in {zone:1456}"] = "{npc:3039} in {zone:1456}",
	-- {zone:1456} Thunder Bluff · {npc:3039} Holt Thunderhorn · {area:1641} Hunter Rise · {npc:10086} Hesuwa Thunderhorn
	["Head north to {zone:1456} and take a lift up. {npc:3039} stands with the hunter trainers on {area:1641}; {npc:10086}, the pet trainer, is nearby."] = "Geh nach Norden bis {zone:1456} und nimm einen Aufzug nach oben. {npc:3039} steht bei den Jägerlehrern auf {area:1641}; {npc:10086}, der Begleiterlehrer, ist in der Nähe.",

	-- Step 11: Elayaa Easewind
	-- {npc:254084} Elayaa Easewind · {zone:2521} Zephras Isle · {area:16638} Valanaar · {quest:94007} Taming the Beast
	["At 10, {npc:254084}, a hunter trainer on {zone:2521}, may send you on to {area:16638} with {quest:94007}. It is only a pointer: skip it if you are already in {area:16638}."] = "Mit Stufe 10 schickt dich {npc:254084}, eine Jägerlehrerin auf {zone:2521}, womöglich mit {quest:94007} weiter nach {area:16638}. Es ist nur ein Hinweis: Überspring ihn, wenn du schon in {area:16638} bist.",

	-- Step 12: Quel'ana Quickgale in Valanaar
	-- {npc:252389} Quel'ana Quickgale · {area:16638} Valanaar
	["{npc:252389} in {area:16638}"] = "{npc:252389} in {area:16638}",
	-- {npc:252389} Quel'ana Quickgale · {area:16638} Valanaar · {npc:254411} Quel'dora Quickgale
	["{npc:252389} stands with the trainers by {area:16638}'s west gate, {npc:254411} beside her."] = "{npc:252389} steht bei den Lehrern am Westtor von {area:16638}, {npc:254411} neben ihr.",
	-- {npc:252389} Quel'ana Quickgale · {item:15914} Taming Rod
	["{npc:252389}: the first {item:15914}"] = "{npc:252389}: der erste {item:15914}",

	-- Step 13: Windsong Crawler
	-- {area:16638} Valanaar
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["Windsong Crawlers live only by water: the nearest scuttle along the shore south-west of {area:16638}, among the crabs. The rod's channel only works on a living crawler, standing still while it hits you; moving, fighting back or anyone else's help breaks it and costs a charge. Killing one does not count."] = "Windweisenkriecher leben nur am Wasser: Die nächsten huschen am Ufer südwestlich von {area:16638} entlang, zwischen den Krabben. Das Kanalisieren des Stabs wirkt nur auf einen lebenden Kriecher, du musst stillstehen, während er dich schlägt; Bewegen, Zurückschlagen oder fremde Hilfe unterbrechen es und kosten eine Ladung. Ihn zu töten zählt nicht.",
	-- {item:267272} Taming Rod
	["Use the {item:267272} on a living crawler"] = "Benutze {item:267272} an einem lebenden Kriecher",
	-- {npc:254588} Windsong Crawler
	["Tame {npc:254588}"] = "Zähme {npc:254588}",

	-- Step 14: Ornery Galestrider
	-- {spell:2641} Dismiss Pet · {area:16626} Gustberry Lowlands · {area:16638} Valanaar
	-- plural, as words: Ornery Galestriders = {npc:251707} Ornery Galestrider
	["Dismiss the crawler first (right-click the pet portrait, {spell:2641}). Ornery Galestriders graze in the {area:16626}, the fields a short walk west and south-west of {area:16638}."] = "Entlasse zuerst den Crawler (Rechtsklick auf das Begleiterportrait, {spell:2641}). Störrische Windschreiter grasen in {area:16626}, den Feldern ein Stück westlich und südwestlich von {area:16638}.",
	-- {item:15914} Taming Rod
	["Use the {item:15914} on a living galestrider"] = "Benutze {item:15914} an einem lebenden Galestrider",
	-- {npc:251707} Ornery Galestrider
	["Tame {npc:251707}"] = "Zähme {npc:251707}",

	-- Step 15: Vuldren Alpha
	-- {area:16626} Gustberry Lowlands
	-- plural, as words: Vuldren Alphas = {npc:250874} Vuldren Alpha
	["Dismiss the galestrider. Vuldren Alphas hunt in the same {area:16626}, a little further south."] = "Entlasse den Windschreiter. Vuldrenalphas jagen im selben {area:16626}, ein Stück weiter südlich.",
	-- {item:15914} Taming Rod
	["Use the {item:15914} on a living alpha"] = "Benutze {item:15914} an einem lebenden Alpha",
	-- {npc:250874} Vuldren Alpha
	["Tame {npc:250874}"] = "Zähme {npc:250874}",
	-- {npc:254411} Quel'dora Quickgale · {spell:5149} Beast Training
	["{npc:254411}, beside her: {spell:5149}"] = "{npc:254411}, neben ihr: {spell:5149}",

	-- Step 16: Your first pet
	["Your first pet"] = "Dein erster Begleiter",
	-- {spell:1515} Tame Beast · {spell:17253} Bite
	["{spell:1515} works like the rod: a beast of your level or lower, a channel you must not move during, the beast hitting you all the while. A pet keeps the level you tame it at and levels up with you; it can never be above your level, so tame one close to yours. Each family has its own ability on Forever (a boar's Charge, for example). For levelling, a cat hits hardest (Claw and {spell:17253}) and a boar takes more punishment."] = "{spell:1515} funktioniert wie der Stab: ein Tier deiner Stufe oder niedriger, ein Kanalisieren, bei dem du dich nicht bewegen darfst, und das Tier schlägt dich die ganze Zeit. Ein Begleiter behält die Stufe, auf der du ihn gezähmt hast, und steigt mit dir auf; er kann nie über deiner Stufe liegen, also zähme einen nahe an deiner. Jede Familie hat auf Forever ihre eigene Fähigkeit (zum Beispiel den Sturmangriff eines Ebers). Zum Leveln schlägt eine Katze am härtesten zu (Klaue und {spell:17253}), und ein Eber hält mehr aus.",
	["Tame a beast of your level to keep"] = "Zähme ein Tier deiner Stufe, das du behältst",
	-- {area:362} Razor Hill · {zone:1411} Durotar · {area:367} Sen'jin Village · {zone:1454} Orgrimmar · {zone:1413} Barrens
	-- plural, as words: Durotar Tigers = {npc:3121} Durotar Tiger · Venomtail Scorpids = {npc:3127} Venomtail Scorpid
	["Near {area:362}: Durotar Tigers (cats, level 7-8) roam the south of {zone:1411}, from {area:367} down the coast; Venomtail Scorpids (9-10) the north-west toward {zone:1454}; at 11-12, Savannah Huntresses (cats) prowl the plains around the Crossroads in the {zone:1413}."] = "In der Nähe von {area:362}: Durotar-Tiger (Katzen, Stufe 7-8) streifen durch den Süden von {zone:1411}, von {area:367} die Küste hinunter; Siechstachelskorpide (9-10) durch den Nordwesten Richtung {zone:1454}; mit 11-12 streifen Savannah Huntresses (Katzen) über die Ebenen um die Crossroads im {zone:1413}.",
	-- {zone:1412} Mulgore · {zone:1413} Barrens
	-- plural, as words: Flatland Prowlers = {npc:3566} Flatland Prowler · Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["Near Bloodhoof: Flatland Prowlers (cats, level 9) and Prairie Wolf Alphas (wolves, 9-10) roam the plains of northern {zone:1412}; at 11-12, Savannah Huntresses (cats) prowl around the Crossroads in the {zone:1413}."] = "In der Nähe von Bloodhoof: Flachlandstreuner (Katzen, Stufe 9) und Präriewolf-Alphas (Wölfe, 9-10) streifen durch die Ebenen im Norden von {zone:1412}; mit 11-12 streifen Savannah Huntresses (Katzen) um die Crossroads im {zone:1413}.",
	-- {area:16638} Valanaar · {area:16626} Gustberry Lowlands · {zone:2521} Zephras Isle
	-- plural, as words: Vuldren Alphas = {npc:250874} Vuldren Alpha · Shriekling Matriarchs = {npc:253283} Shriekling Matriarch · Shadowgale Urseras = {npc:250927} Shadowgale Ursera
	["Near {area:16638}: Vuldren Alphas (level 10), the beast of your last practice tame, hunt the {area:16626}; Shriekling Matriarchs (raptors, level 9) nest just west of {area:16638}; Shadowgale Urseras (bears, 10-11) roam the north of {zone:2521}."] = "In der Nähe von {area:16638}: Vuldrenalphas (Stufe 10), das Tier deiner letzten Übungszähmung, jagen in {area:16626}; Kreischlingmatriarchinnen (Raptoren, Stufe 9) nisten direkt westlich von {area:16638}; Schattenwindurseras (Bären, 10-11) streifen durch den Norden von {zone:2521}.",
	-- {spell:1584} Feed Pet · {npc:6928} Innkeeper Grosk · {area:362} Razor Hill · {npc:3025} Kaga Mistrunner · {zone:1456} Thunder Bluff · {zone:2521} Zephras Isle
	["{spell:1584}: open your spellbook, cast {spell:1584} and click a food your pet's family eats (the pet's tooltip lists them: cats eat meat and fish, boars almost anything). Raw meat looted from beasts counts. To buy: Grimtak the butcher and {npc:6928} in {area:362} sell meat, {npc:3025} in {zone:1456} and the innkeepers on {zone:2521} too; Bloodhoof's innkeeper and bakers sell bread. Food near the pet's level makes it happiest; much lower food gives about half. You cannot feed in combat."] = "{spell:1584}: Öffne dein Zauberbuch, wirke {spell:1584} und klicke auf ein Futter, das die Familie deines Begleiters frisst (der Tooltip des Begleiters listet sie auf: Katzen fressen Fleisch und Fisch, Eber fast alles). Rohes Fleisch, das du von Tieren plünderst, zählt. Zum Kaufen: Der Fleischer Grimtak und {npc:6928} in {area:362} verkaufen Fleisch, ebenso {npc:3025} in {zone:1456} und die Gastwirte auf {zone:2521}; der Gastwirt und die Bäcker von Bloodhoof verkaufen Brot. Futter nahe der Stufe des Begleiters macht ihn am glücklichsten; deutlich niedrigeres gibt etwa die Hälfte. Im Kampf kannst du nicht füttern.",
	["Happiness: the face on the pet frame. An unhappy pet does three quarters of its damage, a happy one a quarter more. Happiness drains slowly, faster when the pet dies; a pet left unhappy too long can run away."] = "Zufriedenheit: das Gesicht im Begleiterfenster. Ein unzufriedener Begleiter richtet drei Viertel seines Schadens an, ein zufriedener ein Viertel mehr. Die Zufriedenheit sinkt langsam, schneller, wenn der Begleiter stirbt; ein zu lange unzufriedener Begleiter kann weglaufen.",
	-- {spell:5149} Beast Training
	["Loyalty grows with time and kills. Each loyalty rank raises the training points you spend in {spell:5149} (pet level times loyalty rank minus one)."] = "Die Loyalität wächst mit der Zeit und mit Kills. Jeder Loyalitätsrang erhöht die Trainingspunkte, die du in {spell:5149} ausgibst (Begleiterstufe mal Loyalitätsrang minus eins).",
	-- {spell:5149} Beast Training · {npc:9987} Shoja'my · {area:362} Razor Hill · {npc:265756} Genn Fairweather · {zone:2521} Zephras Isle · {npc:9988} Xon'cha · {zone:1454} Orgrimmar
	["{spell:5149} (spellbook, General tab) teaches your current pet the abilities you know. To learn a new ability or rank: leave your pet with a stable master ({npc:9987} in {area:362}, Seikwa at Bloodhoof, {npc:265756} on {zone:2521}, {npc:9988} in {zone:1454}), tame a beast that has it (its pet spellbook tab shows what it knows), use the ability in fights until the game says you learned it, then take your own pet back and teach it with {spell:5149}. A pet holds four active abilities at most."] = "{spell:5149} (Zauberbuch, Reiter Allgemein) bringt deinem aktuellen Begleiter die Fähigkeiten bei, die du kennst. Um eine neue Fähigkeit oder einen neuen Rang zu lernen: Lass deinen Begleiter bei einem Stallmeister ({npc:9987} in {area:362}, Seikwa in Bloodhoof, {npc:265756} auf {zone:2521}, {npc:9988} in {zone:1454}), zähme ein Tier, das sie beherrscht (im Begleiter-Zauberbuch-Reiter siehst du, was es kann), benutze die Fähigkeit in Kämpfen, bis das Spiel meldet, dass du sie gelernt hast, hol dann deinen eigenen Begleiter zurück und bring sie ihm mit {spell:5149} bei. Ein Begleiter hat höchstens vier aktive Fähigkeiten.",
	-- {spell:1853} Growl · {area:362} Razor Hill · {npc:3688} Reban Freerunner · {npc:10088} Xao'tsu · {zone:1454} Orgrimmar · {object:172958} Valley of Honor · {npc:10086} Hesuwa Thunderhorn · {zone:1456} Thunder Bluff · {area:1641} Hunter Rise · {npc:254411} Quel'dora Quickgale · {area:16638} Valanaar · {area:75} Stonard · {object:3202} Grom'gol (no name in this language: may be words)
	["Pet trainers sell {spell:1853} ranks and resistances. Horde: Harruk in {area:362}, {npc:3688} at Bloodhoof, {npc:10088} in {zone:1454}'s {object:172958}, {npc:10086} on {zone:1456}'s {area:1641}, {npc:254411} in {area:16638}, later Grokor in {area:75} and Zudd at {object:3202}."] = "Begleiterlehrer verkaufen Ränge von {spell:1853} und Widerstände. Horde: Harruk in {area:362}, {npc:3688} in Bloodhoof, {npc:10088} im {object:172958} von {zone:1454}, {npc:10086} auf {area:1641} in {zone:1456}, {npc:254411} in {area:16638}, später Grokor in {area:75} und Zudd in {object:3202}.",
	-- {spell:883} Call Pet · {spell:2641} Dismiss Pet · {spell:982} Revive Pet · {spell:136} Mend Pet
	["{spell:883}, {spell:2641} and {spell:982} are in your spellbook now; {spell:136} comes from your trainer at 12. A dead pet needs {spell:982}; one that is away more than about 100 yards is dismissed and comes back with {spell:883}."] = "{spell:883}, {spell:2641} und {spell:982} sind jetzt in deinem Zauberbuch; {spell:136} bekommst du mit Stufe 12 von deinem Lehrer. Ein toter Begleiter braucht {spell:982}; einer, der mehr als etwa 100 Meter entfernt ist, wird entlassen und kommt mit {spell:883} zurück.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Adult Plainstriders (level 6-7) walk the plains south-west and north-west of {area:222}. How the rod works: target a living beast, use the {item:15908} and stand still for the whole channel while it hits you; moving, fighting back or anyone else's help breaks it and costs one of the rod's few charges (out of charges: destroy the rod, abandon the quest, take it again). A plainstrider flees at 25% health, so do not damage it first. Keep each rod: it goes back to Yaw."] = "Erwachsene Ebenenschreiter (Stufe 6-7) laufen über die Ebenen südwestlich und nordwestlich von {area:222}. So funktioniert der Stab: Wähle ein lebendes Tier als Ziel, benutze {item:15908} und steh während des gesamten Kanalisierens still, während es dich schlägt; Bewegen, Zurückschlagen oder fremde Hilfe unterbricht es und kostet eine der wenigen Ladungen des Stabs (keine Ladungen mehr: zerstöre den Stab, brich die Quest ab, nimm sie noch einmal an). Ein Plainstrider flieht bei 25% Gesundheit, also beschädige ihn vorher nicht. Behalte jeden Stab: Er geht zurück an Yaw.",
	-- ["Call Pet, Dismiss Pet and Revive Pet are in your spellbook now; Mend Pet comes from your trainer at 12. A dead pet needs Revive Pet; one that is away more than about 100 yards is dismissed and comes back with Call Pet."] = "Tier rufen, Tier freigeben und Tier wiederbeleben stehen jetzt in deinem Zauberbuch; Tier heilen bekommst du mit Stufe 12 von deinem Lehrer. Ein totes Tier braucht Tier wiederbeleben; eines, das sich mehr als etwa 100 Meter entfernt, wird freigegeben und kommt mit Tier rufen zurück.",
	-- ["Dire Mottled Boars (level 6-7) roam just north and west of {area:362}. How the rod works: target a living beast, use the {item:15908} from inside its range and stand still for the whole channel while the beast hits you. Moving, fighting back, a heal from someone else or anyone else hitting the beast breaks it and costs one of the rod's few charges; if they run out, destroy the rod, abandon the quest and take it again from {npc:3171}. The boars charge from 20 yards, so start with the rod, not Auto Shot. The tamed boar becomes your pet for practice. Keep each rod: it goes back to {npc:3171}."] = "Dire Mottled Boars (Stufe 6-7) streifen direkt nördlich und westlich von {area:362}. So funktioniert der Stab: Wähl ein lebendes Tier an, benutze {item:15908} aus seiner Reichweite und steh während des gesamten Kanalisierens still, während das Tier dich schlägt. Bewegen, zurückschlagen, eine Heilung von jemand anderem oder fremde Treffer auf das Tier unterbrechen es und kosten eine der wenigen Ladungen des Stabs; sind sie aufgebraucht, zerstöre den Stab, brich die Quest ab und nimm sie bei {npc:3171} erneut an. Die Eber greifen aus 20 Metern an, also fang mit dem Stab an, nicht mit Automatischer Schuss. Der gezähmte Eber wird dein Übungstier. Behalte jeden Stab: Er geht zurück an {npc:3171}.",
	-- ["Dire Mottled Boars (level 6-7) roam just north and west of {area:362}. How the rod works: target a living beast, use the {item:15908} from inside its range and stand still for the whole channel while the beast hits you. Moving, fighting back, a heal from someone else or anyone else hitting the beast breaks it and costs one of the rod's few charges; if they run out, destroy the rod, abandon the quest and take it again from {npc:3171}. The boars charge from 20 yards, so start with the rod, not {spell:75}. The tamed boar becomes your pet for practice. Keep each rod: it goes back to {npc:3171}."] = "Scheckige Terroreber (Stufe 6-7) streifen direkt nördlich und westlich von {area:362} umher. So funktioniert der Stab: Wähle ein lebendes Tier als Ziel, benutze {item:15908} in dessen Reichweite und steh während des gesamten Kanalisierens still, während das Tier dich schlägt. Bewegen, Zurückschlagen, eine Heilung von jemand anderem oder fremde Treffer auf das Tier unterbrechen es und kosten eine der wenigen Ladungen des Stabs; wenn sie aufgebraucht sind, zerstöre den Stab, brich die Quest ab und nimm sie bei {npc:3171} noch einmal an. Die Eber stürmen aus 20 Metern los, also fang mit dem Stab an, nicht mit {spell:75}. Der gezähmte Eber wird zur Übung dein Begleiter. Behalte jeden Stab: Er geht zurück an {npc:3171}.",
	-- ["Dismiss the crawler first (right-click the pet portrait, Dismiss Pet). Ornery Galestriders graze in the {area:16626}, the fields a short walk west and south-west of {area:16638}."] = "Entlasse zuerst den Krebs (Rechtsklick auf das Tierporträt, Tier freigeben). Ornery Galestriders grasen in den {area:16626}, den Feldern ein kurzes Stück westlich und südwestlich von {area:16638}.",
	-- ["Dismiss the crawler. Armored Scorpids (level 7-8) crawl the dry plains west and south-west of {area:362}, some just south of the road west out of town; Track Beasts shows them. Their hits can break the channel: start at full health and keep still."] = "Entlasse den Crawler. Armored Scorpids (Stufe 7-8) kriechen durch die trockenen Ebenen westlich und südwestlich von {area:362}, einige direkt südlich der Straße, die westlich aus der Stadt führt; Wildtiere aufspüren zeigt sie an. Ihre Treffer können das Kanalisieren unterbrechen: Fang mit voller Gesundheit an und steh still.",
	-- ["Dismiss the plainstrider first (right-click the pet portrait, Dismiss Pet): a released practice pet may attack you. Prairie Stalkers (level 7-8) roam the grass north of {area:222}."] = "Entlasse zuerst den Laufvogel (Rechtsklick auf das Tierporträt, Tier freigeben): Ein freigelassenes Übungstier kann dich angreifen. Prairie Stalkers (Stufe 7-8) streifen durch das Gras nördlich von {area:222}.",
	-- ["Feed Pet: open your spellbook, cast Feed Pet and click a food your pet's family eats (the pet's tooltip lists them: cats eat meat and fish, boars almost anything). Raw meat looted from beasts counts. To buy: Grimtak the butcher and {npc:6928} in {area:362} sell meat, {npc:3025} in {zone:1456} and the innkeepers on {zone:2521} too; Bloodhoof's innkeeper and bakers sell bread. Food near the pet's level makes it happiest; much lower food gives about half. You cannot feed in combat."] = "Tier füttern: Öffne dein Zauberbuch, wirke Tier füttern und klick auf ein Futter, das die Familie deines Begleiters frisst (der Tooltip des Tieres listet sie auf: Katzen fressen Fleisch und Fisch, Eber fast alles). Rohes Fleisch, das du von Tieren geplündert hast, zählt. Zum Kaufen: Grimtak der Metzger und {npc:6928} in {area:362} verkaufen Fleisch, {npc:3025} in {zone:1456} und die Gastwirte auf {zone:2521} ebenfalls; der Gastwirt von Bloodhoof und die Bäcker verkaufen Brot. Futter nahe der Stufe des Begleiters macht ihn am glücklichsten; deutlich niedrigeres gibt etwa die Hälfte. Im Kampf kannst du nicht füttern.",
	-- ["First dismiss the boar (right-click your pet's portrait, Dismiss Pet): a released practice pet can turn on you. Surf Crawlers (level 7-8) walk the beaches around {area:367} and the {area:368}; the small Pygmy Surf Crawlers do not count. A crawler runs for help at 15% health, so do not hurt it."] = "Entlasse zuerst den Eber (Rechtsklick auf das Porträt deines Tieres, Tier freigeben): Ein freigelassenes Übungstier kann sich gegen dich wenden. Surf Crawlers (Stufe 7-8) laufen an den Stränden um {area:367} und die {area:368}; die kleinen Pygmy Surf Crawlers zählen nicht. Ein Crawler läuft bei 15 % Gesundheit um Hilfe, also verletze ihn nicht.",
	-- ["Pet trainers sell Growl ranks and resistances. Horde: Harruk in {area:362}, {npc:3688} at Bloodhoof, {npc:10088} in {zone:1454}'s {object:172958}, {npc:10086} on {zone:1456}'s {area:1641}, {npc:254411} in {area:16638}, later Grokor in {area:75} and Zudd at {object:3202}."] = "Tierlehrer verkaufen Knurren-Ränge und Widerstände. Horde: Harruk in {area:362}, {npc:3688} bei Bloodhoof, {npc:10088} im {object:172958} von {zone:1454}, {npc:10086} auf dem {area:1641} von {zone:1456}, {npc:254411} in {area:16638}, später Grokor in {area:75} und Zudd bei {object:3202}.",
	-- ["Tame {npc:2956}"] = "{npc:2956} zähmen",
	-- ["Tame {npc:2959}"] = "{npc:2959} zähmen",
	-- ["Tame {npc:2970}"] = "{npc:2970} zähmen",
	-- ["Tame {npc:3099}"] = "{npc:3099} zähmen",
	-- ["Tame {npc:3107}"] = "{npc:3107} zähmen",
	-- ["Tame {npc:3126}"] = "{npc:3126} zähmen",
	-- ["Use the {item:15908} on a living alpha"] = "Benutze {item:15908} an einem lebenden Alpha",
	-- ["Use the {item:15908} on a living boar"] = "Benutze {item:15908} an einem lebenden Eber",
	-- ["Use the {item:15908} on a living crawler"] = "Benutze {item:15908} an einem lebenden Crawler",
	-- ["Use the {item:15908} on a living galestrider"] = "Benutze {item:15908} an einem lebenden Galestrider",
	-- ["Use the {item:15908} on a living plainstrider"] = "Benutze {item:15908} an einem lebenden Plainstrider",
	-- ["Use the {item:15908} on a living scorpid"] = "Benutze {item:15908} an einem lebenden Skorpiden",
	-- ["Use the {item:15908} on a living stalker"] = "Benutze {item:15908} an einem lebenden Stalker",
	-- ["Use the {item:15908} on a living {npc:2970}"] = "Benutze {item:15908} an einem lebenden {npc:2970}",
	-- ["Use the {item:15908} on a living {npc:3107}"] = "Benutze {item:15908} an einem lebenden {npc:3107}",
	-- ["Windsong Crawlers live only by water: the nearest scuttle along the shore south-west of {area:16638}, among the crabs. How the rod works: target a living crawler, use the {item:15908} and stand still for the whole channel while it hits you; moving, fighting back or anyone else's help breaks it and costs a charge. Killing one does not count."] = "Windweisenkriecher leben nur am Wasser: Die nächsten huschen am Ufer südwestlich von {area:16638} entlang, zwischen den Krabben. So funktioniert der Stab: Wähle einen lebenden Windweisenkriecher als Ziel, benutze {item:15908} und steh während des gesamten Kanalisierens still, während er dich schlägt; Bewegen, Zurückschlagen oder fremde Hilfe unterbricht es und kostet eine Ladung. Ihn zu töten zählt nicht.",
	-- ["Your own pet at 10: three practice tames with a {item:15908} teach {spell:1515}, then {spell:5149}."] = "Dein eigener Begleiter mit Stufe 10: Drei Übungszähmungen mit {item:15908} bringen dir {spell:1515} bei, dann {spell:5149}.",
	-- ["{npc:252389}: the first {item:15908}"] = "{npc:252389}: der erste {item:15908}",
	-- ["{npc:3065}: the first {item:15908}"] = "{npc:3065}: der erste {item:15908}",
	-- ["{npc:3171}: the first {item:15908}"] = "{npc:3171}: der erste {item:15908}",
	-- ["{spell:1515} works like the rod: a beast of your level or lower, a channel you must not move during, the beast hitting you all the while. A pet keeps the level you tame it at and levels up with you; it can never be above your level, so tame one close to yours. Each family has its own ability on Forever (a boar's Charge, for example). For levelling, a cat hits hardest (Claw and Bite) and a boar takes more punishment."] = "{spell:1515} funktioniert wie der Stab: ein Tier deiner Stufe oder niedriger, ein Kanalisieren, bei dem du dich nicht bewegen darfst, und das Tier schlägt dich die ganze Zeit. Ein Begleiter behält die Stufe, auf der du ihn zähmst, und steigt mit dir auf; er kann nie über deiner Stufe liegen, also zähm einen nahe bei deiner. Jede Familie hat auf Forever ihre eigene Fähigkeit (zum Beispiel der Ansturm eines Ebers). Zum Leveln schlägt eine Katze am härtesten zu (Klaue und Biss), und ein Eber hält mehr aus.",
}
