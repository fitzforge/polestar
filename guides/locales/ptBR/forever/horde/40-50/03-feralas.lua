-- Portuguese (Brazil) (ptBR): the guide forever/horde/40-50/03-feralas (forever/horde/40-50/03-feralas.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1454} Orgrimmar · {area:1099} Camp Mojache · {area:511} Wyrmbog · {area:496} Brackenwall Village
	["{zone:1454}'s hand-ins, {area:1099}'s Muisek vessel, then Dustwallow's {area:511} and {area:496}."] = "As entregas de {zone:1454}, o recipiente Muisek de {area:1099}, depois {area:511} e {area:496} no Pântano Vadeoso.",
	["Takes you to level 47"] = "Leva você ao nível 47",
	-- {zone:1446} Tanaris
	["Then on to {zone:1446}"] = "Depois, rumo a {zone:1446}",
	["Stays on the main route"] = "Fica na rota principal",
	-- {zone:2652} Shen'dralas · {zone:1446} Tanaris
	["Skips {zone:2652}: about a dozen fewer quests, a third of a level lower into {zone:1446}"] = "Pula {zone:2652}: cerca de uma dúzia de missões a menos, um terço de nível mais baixo ao entrar em {zone:1446}",

	-- Step 1: Orgrimmar
	-- {object:172960} Cleft of Shadow (no name in this language: may be words) · {object:172958} Valley of Honor (no name in this language: may be words)
	["From the flight master: the {object:172960}, then the Drag, then the {object:172958}."] = "A partir do mestre de voo: {object:172960}, depois a Ruela, depois {object:172958}.",
	-- {npc:6986} Dran Droffers
	["{npc:6986}, the Drag"] = "{npc:6986}, no Drag",
	-- {zone:1425} Hinterlands
	-- was: ["for the {zone:1425}, around level 50"] = "para {zone:1425}, por volta do nível 50"
	["for the {zone:1425}, around level 49"] = "",

	-- Step 2: Zilzibin Drumlore
	-- {npc:7010} Zilzibin Drumlore · {quest:7731} Stinglasher
	["{npc:7010}, the Drag (catch-up if you already finished {quest:7731})"] = "",

	-- Step 4: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Voe para {area:1638}",
	-- {area:1638} Thunder Bluff · {area:1099} Camp Mojache
	["Your trainer is in {area:1638}, on the way to {area:1099}."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Mestre de voo de {zone:1454}",

	-- Step 6: Fly to Brackenwall Village
	-- {area:496} Brackenwall Village
	["Fly to {area:496}"] = "Voe para {area:496}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Mestre de voo de {zone:1456}",

	-- Step 8: Brackenwall Village
	-- {npc:4500} Overlord Mok'Morokk · {npc:4502} Tharg · {npc:4883} Krak · {npc:4501} Draz'Zilb · {area:511} Wyrmbog
	-- was: ["{npc:4500}, {npc:4502} and {npc:4501} (below ground) are in the village; their quests are for the {area:511} on this trip."] = "{npc:4500}, {npc:4502} e {npc:4501} (no subterrâneo) ficam na vila; as missões deles são para {area:511}, nesta ida."
	["{npc:4500}, {npc:4502}, {npc:4883} and {npc:4501} (below ground) are in the village; their quests are for the Bloodfen raptors and {area:511} on this trip."] = "",
	-- {npc:4883} Krak · {quest:98192} Skin Careful, Skin Sharp
	["{npc:4883}: {quest:98192}, Bloodfen raptors on the way south to Mudsprocket"] = "",
	-- {npc:4501} Draz'Zilb
	["{npc:4501}, below ground"] = "{npc:4501}, no subterrâneo",

	-- Step 9: Bloodfen raptors
	["Bloodfen raptors"] = "",
	-- {object:2555} Musty Scroll · {area:498} Bloodfen Burrow
	-- plural, as words: Bloodfen Razormaws = {npc:4356} Bloodfen Razormaw
	["Ride south-west toward the {object:2555} and Mudsprocket: Bloodfen Razormaws and Lashtails (39-40) roam the marsh around {area:498}."] = "",
	-- {item:279601} Intact Raptor Hide
	-- plural, as words: Bloodfen Razormaws = {npc:4356} Bloodfen Razormaw
	["{item:279601}, from Bloodfen Razormaws and Lashtails"] = "",

	-- Step 10: Dustwallow Marsh
	-- {object:2555} Musty Scroll
	["The {object:2555}"] = "O {object:2555}",

	-- Step 11: The Musty Scroll
	-- {object:2555} Musty Scroll
	["Ride south-west to the {object:2555}."] = "Cavalgue para o sudoeste até o {object:2555}.",
	-- {object:2555} Musty Scroll
	["the {object:2555}"] = "{object:2555}",
	-- {area:498} Bloodfen Burrow
	["Inside {area:498}"] = "Dentro de {area:498}",

	-- Step 12: The Musty Scroll
	-- {object:2555} Musty Scroll
	["The {object:2555} lies to the south-west."] = "{object:2555} fica a sudoeste.",

	-- Step 13: Mudsprocket
	["Mudsprocket"] = "Lamaroda",
	-- {object:2555} Musty Scroll · {area:511} Wyrmbog · {npc:270723} Drazzit Dripvalve · {npc:270727} Gizzix Grimegurgle · {item:280092} Wyrmtail
	["South-east from the {object:2555} to Mudsprocket, the goblin camp at the {area:511}'s western edge: {npc:270723} and {npc:270727} stand together in the camp. Their whelps, scales and {item:280092} come on the same {area:511} loop as Brackenwall's quests."] = "Para sudeste a partir de {object:2555} até Lamaroda, o acampamento goblin na borda oeste de {area:511}: {npc:270723} e {npc:270727} ficam juntos no acampamento. Os dragonetes, escamas e {item:280092} deles vêm na mesma volta por {area:511} que as missões da Aldeia Muralha Verde.",

	-- Step 14: The Dragonmurk: kill these as you meet them
	-- {area:510} The Dragonmurk
	["{area:510}: kill these as you meet them"] = "{area:510}: vá matando estes pelo caminho",
	-- {area:511} Wyrmbog · {item:280092} Wyrmtail
	["East through the {area:511}: the Firemane scouts and ash tails roam its northern edge with the Searing hatchlings and whelps; the scalebanes guard the dragon caves further south-east. Mok'Morokk's snuff, grog and strongbox lie in the dragonkin camps. The {item:280092} grows in the bog just east of Mudsprocket."] = "Para leste por {area:511}: os batedores Juba-de-fogo e caudas-de-cinza rondam a borda norte com os filhotes e dragonetes abrasadores; os quebra-escamas guardam as cavernas dos dragões mais a sudeste. O rapé, o grogue e o cofre de Mok'Morokk ficam nos acampamentos dos draconianos. {item:280092} cresce no brejo logo a leste de Lamaroda.",
	-- {npc:4329} Firemane Scout · {area:510} The Dragonmurk
	["{npc:4329} walks around {area:510}: look inside the circle on the map"] = "{npc:4329} anda por {area:510}: procure dentro do círculo no mapa",
	["Below ground"] = "No subterrâneo",

	-- Step 15: Mudsprocket
	["Back to Mudsprocket before you ride north."] = "Volte a Lamaroda antes de cavalgar para o norte.",

	-- Step 16: Brackenwall Village
	["Ride back north to Brackenwall."] = "Volte para o norte até Muralha Verde.",

	-- Step 17: Onyxia's eggs
	["Onyxia's eggs"] = "Ovos de Onyxia",
	-- {area:511} Wyrmbog
	["The Eggs of Onyxia lie in the dragon caves in the {area:511}'s south-east, guarded by the scalebanes; smash five."] = "Os Ovos de Onyxia ficam nas cavernas dos dragões no sudeste de {area:511}, guardados pelos Escamortes; esmague cinco.",

	-- Step 18: Muckshell crabs
	["Muckshell crabs"] = "",
	-- plural, as words: Muckshell Razorclaws = {npc:4405} Muckshell Razorclaw
	["On the way back north from the dragon caves, the Muckshell Razorclaws and Pincers (41-44) crowd the shallows just north of the caves; about one in twenty carries the Jeweled Pendant Marg Speaks asks for."] = "",

	-- Step 19: Gizmorium Shipping Crate
	-- {item:5862} Seaforium Booster · {object:20727} Gizmorium Shipping Crate · {area:2240} Mirage Raceway
	["Just north of the Muckshell shore, loot the {item:5862} from the {object:20727} for Razzeric at {area:2240} (handed in on the next guide)."] = "",

	-- Step 20: Deadmire
	-- {area:496} Brackenwall Village · {quest:1205} Deadmire · {npc:3441} Melor Stonehoof · {zone:1456} Thunder Bluff
	["On the ride back north-west to {area:496}, kill {quest:1205} (45) in the central marsh for {npc:3441} (handed in at {zone:1456} on 40-50/06)."] = "",

	-- Step 21: Brackenwall Village
	-- {npc:4791} Nazeer Bloodpike · {item:5942} Jeweled Pendant
	["{npc:4791}: the {item:5942}"] = "",
	-- {npc:4047} Zor Lonetree · {zone:1454} Orgrimmar · {zone:1447} Azshara
	["for {npc:4047} in {zone:1454}, on the {zone:1447} guide's {zone:1454} stop"] = "",
	-- {quest:3128} Natural Materials · {zone:1444} Feralas
	["Keep {quest:3128} and Improved Quality: {zone:1444}' sprites, hippogryphs, Zorbin's coast and the Rage Scar yetis come on your {zone:1444} loop at about 51, with the Muisek chain."] = "",

	-- Step 22: Challenge Overlord Mok'Morokk
	-- {quest:1173} Challenge Overlord Mok'Morokk · {npc:4500} Overlord Mok'Morokk · {npc:4501} Draz'Zilb
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:1173} needs a group of 3. Skip it if you are alone: the route has you grind the XP back.\n{npc:4500} is elite: grouping up is advised. Beat him down until he gives up, then report to {npc:4501}."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {quest:1173} pede um grupo de 3. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.\n{npc:4500} é elite: melhor ir em grupo. Bata nele até ele pedir arrego e depois fale com {npc:4501}.",

	-- Step 23: Camp Mojache
	-- {area:1099} Camp Mojache · {zone:1444} Feralas · {zone:1446} Tanaris · {area:496} Brackenwall Village · {npc:8115} Witch Doctor Uzer'i · {area:1101} The Writhing Deep · {area:976} Gadgetzan
	["Hearth back to {area:1099} (your Hearthstone is still bound there from the {zone:1444} & {zone:1446} guide), or fly from {area:496} if it is cooling down: {npc:8115} takes his delivery, then clear {area:1101} just south-east of camp before the {zone:1446} guide flies straight to {area:976}."] = "",
	-- {zone:1425} Hinterlands
	-- was: ["for the {zone:1425} owlbeasts, around level 48"] = "para os corujaursos de {zone:1425}, por volta do nível 48"
	["for the {zone:1425} owlbeasts, around level 49"] = "",

	-- Step 24: The Writhing Deep
	-- {area:1099} Camp Mojache · {quest:7731} Stinglasher
	["The Zukk'ash hive burrows into the hills just south-east of {area:1099}; {quest:7731} (47) waits in its deepest chamber. Clear the hive around him and pull him alone at full health."] = "",

	-- Step 26: Hadoken Swiftstrider: Zukk'ash Report
	-- {npc:7875} Hadoken Swiftstrider · {npc:7010} Zilzibin Drumlore · {zone:1454} Orgrimmar
	["{npc:7875}: for {npc:7010} in {zone:1454} on 40-50/06"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east past {area:75}: the Atal'ai artifacts lie in the water and on the banks of the {quest:1424}."] = "De volta ao leste, passando por {area:75}: os Artefatos Atal'ai ficam na água e nas margens de {quest:1424}.",
	-- ["Back to {npc:14637} on the dock."] = "Volte até {npc:14637} no cais.",
	-- ["Coming from Stranglethorn, you carry these already. Starting here: {npc:5591} stands inside {area:75}'s great hall and {npc:1443} on its top floor."] = "Se você vem da Selva do Espinhaço, já tem estas. Começando aqui: {npc:5591} fica dentro do grande salão de {area:75} e {npc:1443}, no último andar.",
	-- ["Dragon caves"] = "Cavernas dos dragões",
	-- ["East through the {area:511}: the Firemane scouts and ash tails roam its northern edge with the Searing hatchlings and whelps; the scalebanes guard the dragon caves further south-east. Mok'Morokk's snuff, grog and strongbox lie in the dragonkin camps."] = "Para o leste por {area:511}: os Batedores e Caudas Cinza Flamigrenha vagam pela borda norte com os Dragonetes Calcinantes e Carbonizantes; os Escamortes guardam as cavernas dos dragões mais a sudeste. O rapé, o grogue e o cofre de Mok'Morokk ficam nos acampamentos dos dracônicos.",
	-- ["Fly to {area:1099}"] = "Voe para {area:1099}",
	-- ["Fly to {area:75}"] = "Voe para {area:75}",
	-- ["Fly to {object:3202}"] = "Voe para {object:3202}",
	-- ["Follow the road south-east to the small Horde post on the shore. {npc:5592} takes the crocolisk flanks from the last swamp visit."] = "Siga a estrada para o sudeste até o pequeno posto da Horda na margem. {npc:5592} pega os flancos de crocolisco da última visita ao pântano.",
	-- ["Forest walkers"] = "Andarilhos da Floresta",
	-- ["Frayfeather hippogryphs"] = "Hipogrifos Esfiapluma",
	-- ["Hearth to {area:1099}: your hearthstone is still bound there from the {zone:1444} & {zone:1446} guide."] = "Use a Pedra de Regresso para {area:1099}: ela ainda está vinculada lá desde o guia de {zone:1444} e {zone:1446}.",
	-- ["If you skipped {quest:1173}, grind here to level 45.41 to stay on the route's plan. Or, with a group, run the {area:978} dungeon or the {area:1517} dungeon instead."] = "Se você pulou {quest:1173}, mate monstros aqui até o nível 45.41 para seguir o plano da rota. Ou, em grupo, faça a masmorra {area:978} ou a masmorra {area:1517}.",
	-- ["Level 45.37"] = "Nível 45.37",
	-- ["Level 45.41"] = "Nível 45.41",
	-- ["Monstrous Crawlers"] = "Rastejantes Monstruosos",
	-- ["Murlocs of the Misty Reed"] = "Murlocs de Brumalga",
	-- ["No flight path to {area:75} yet (the {zone:2548} skip the {zone:1435}): ride north-east from {object:3202} through {zone:1431} and {zone:1430} into the swamp, then east along the road to {area:75}, and learn its flight path."] = "Ainda sem rota de voo para {area:75} (os guias de {zone:2548} pulam {zone:1435}): cavalgue para nordeste a partir de {object:3202}, por {zone:1431} e {zone:1430}, até o pântano, depois para leste pela estrada até {area:75}, e aprenda a rota de voo de lá.",
	-- ["North-west along the road, the Rage Scar yetis live around the caves in the hills. Any of them can also drop a {quest:7738}, which starts a quest of its own."] = "A noroeste pela estrada, os Yetis Cortifúria vivem em volta das cavernas nas colinas. Qualquer um deles também pode deixar cair {quest:7738}, que inicia uma missão própria.",
	-- ["Northspring harpies"] = "Harpias da Nascente Norte",
	-- ["On the way back south-east from the coast, the Rage Scar yetis live around the caves in the hills by the road. Any of them can also drop a {quest:7738}, which starts a quest of its own."] = "No caminho de volta para o sudeste, saindo da costa, os yetis Cicatriz da Fúria vivem em volta das cavernas nas colinas junto à estrada. Qualquer um deles também pode deixar cair {quest:7738}, que inicia uma missão própria.",
	-- ["On the way back south-east from the harpies, the Rage Scar yetis live around the caves in the hills by the road. Any of them can also drop a {quest:7738}, which starts a quest of its own."] = "No caminho de volta para o sudeste, saindo das harpias, os yetis Cicatriz da Fúria vivem em volta das cavernas nas colinas junto à estrada. Qualquer um deles também pode soltar um {quest:7738}, que inicia uma missão própria.",
	-- ["Rage Scar yetis"] = "Yetis Cortifúria",
	-- ["Ride back east to the camp. Stay here: the next guide starts with the flight to {area:976}."] = "Volte para o leste até o acampamento. Fique aqui: o próximo guia começa com o voo para {area:976}.",
	-- ["Ride north-west to the {area:1108}; {npc:14637} waits on the dock."] = "Siga para o noroeste até {area:1108}; {npc:14637} espera no cais.",
	-- ["Ride west along the road; the scroll lies at the water's edge in the swamp's far west."] = "Siga a estrada para o oeste; o pergaminho fica à beira da água, no extremo oeste do pântano.",
	-- ["Riding at 40"] = "Montaria no nível 40",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (20 gold each) beside her. Ride back to the towers for the {object:3202} zeppelin."] = "Equitação exige nível 40 e custa 100 ouros; aprendê-la dá a você uma montaria. Cada raça aprende com o instrutor da própria raça: o seu é {npc:4773} em {area:159}, a uma curta cavalgada ao norte das torres dos zepelins, com os cavalos esqueléticos de {npc:4731} (20 ouros cada) ao lado dela. Volte a cavalo até as torres para o zepelim de {object:3202}.",
	-- ["Rogue Vale opens just north of {npc:14637}'s dock. Kill a {npc:5308}, use {item:10699} on its body before you loot it, then talk to the spirit that rises: it is friendly. Three spirits in all."] = "O Vale Errante abre logo ao norte do cais de {npc:14637}. Mate um {npc:5308}, use {item:10699} no corpo dele antes de saqueá-lo e depois fale com o espírito que se levantar: ele é amistoso. São três espíritos ao todo.",
	-- ["Rogue Vale screechers"] = "Guinchadores Errantes do Vale",
	-- ["Sawtooth crocolisks"] = "Crocoliscos Dentesserra",
	-- ["Sea elementals and sea sprays wash along the shore around the dock. Zap the giants with {item:18904} first: shrunken, they lose their elite strength. Shore striders wade in the water; the land walkers and cliff giants roam the hills further north."] = "Elementais do Mar e Borrifos do Mar percorrem a margem em volta do cais. Primeiro atinja os gigantes com {item:18904}: encolhidos, eles perdem a força de elite. Costívagos andam na água; os Terrâmbulos e Gigantes do Penhasco vagam pelas colinas mais ao norte.",
	-- ["Skeletal horses: {npc:4731}, beside {npc:4773} in {area:159}."] = "Cavalos esqueléticos: {npc:4731}, ao lado de {npc:4773} em {area:159}.",
	-- ["South of the vale the Frayfeather hippogryphs roost on the slopes; nearly every one drops sinew and metallic fragments."] = "Ao sul do vale, os Hipogrifos Esfiapluma pousam nas encostas; quase todos deixam cair tendões e fragmentos metálicos.",
	-- ["South-west, the yetis den in {area:1105}; every yeti there can drop a thick hide."] = "A sudoeste, os yetis vivem em {area:1105}; todo yeti ali pode deixar cair um couro grosso.",
	-- ["Sprite darters and forest walkers"] = "Dardejantes e Andarilhos da Floresta",
	-- ["The Marsh Murlocs live on the strand south of the post; the Inkspewers are along the shore east of it and the Flesheaters further west, around the huts on the western shore."] = "Os Murlocs do Pântano vivem na praia ao sul do posto; os Jogatintas ficam pela margem a leste dele e os Comecarnes mais a oeste, em volta das cabanas na margem oeste.",
	-- ["The Monstrous Crawlers walk the beaches of the east coast, few and far between: kill every one you see on the way south."] = "Os Rastejantes Monstruosos andam pelas praias da costa leste, poucos e espalhados: mate cada um que vir no caminho para o sul.",
	-- ["The Northspring harpies nest on the ridges in the far north-west. They are 48-50, a few levels above you: the Windcallers heal, so kill them first and pull one at a time."] = "As Harpias da Nascente Norte fazem ninho nas serras do extremo noroeste. São 48-50, alguns níveis acima de você: os Arautos do Vento curam, então mate-os primeiro e puxe uma por vez.",
	-- ["The Sea Sprays (47-48) wash along the shore just south of the dock: they drop the Water Elemental Cores as well as the Sea Elementals (48-49) do. The Wave and Deep Striders (47-49) wade in the water off the same beach: zap them with {item:18904} first, and shrunken they lose their elite strength. Leave the Land Walkers and Cliff Giants (48-50) of the northern hills for your next {zone:1444} visit.\nThe Ultra-Shrinker lasts two hours: hand both quests back to {npc:14637} before you leave the coast."] = "Os Borrifos do Mar (47-48) vagam pela praia logo ao sul do cais: deixam cair Âmagos do Elemental de Água tanto quanto os Elementais do Mar (48-49). Os Andarilhos das Ondas e Fundívagos (47-49) ficam na água em frente à mesma praia: acerte-os primeiro com o {item:18904}, e encolhidos perdem a força de elite. Deixe os Terrâmbulos e Gigantes do Penhasco (48-50) das colinas do norte para a próxima visita a {zone:1444}.\nO Ultra-encolhedor dura duas horas: entregue as duas missões a {npc:14637} antes de sair da costa.",
	-- ["The crocolisks wallow in the pools around Galen's old camp, just north of {area:75}, on the way back east; about one in four drops a flank."] = "Os crocoliscos chafurdam nas poças em volta do antigo acampamento de Galen, logo ao norte de {area:75}, na volta para o leste; cerca de um em quatro deixa cair um flanco.",
	-- ["The same murloc shore again: Inkspewers east of the post, Flesheaters around the western huts, and the Oracles among both."] = "A mesma costa de murlocs de novo: os Jogatintas a leste do posto, os Comecarnes em volta das cabanas do oeste, e os Oráculos entre os dois.",
	-- ["The same murlocs again, plus the Oracles, who stay near the huts on the western shore."] = "Os mesmos murlocs de novo, mais os Oráculos, que ficam perto das cabanas na margem oeste.",
	-- ["The small Horde post on the southern shore."] = "O pequeno posto da Horda na margem sul.",
	-- ["The snappers line the strand south of the post.\nThe Monstrous Crawlers walk the beaches of the east coast, few and far between: kill every one you see, the ones on the ride down from the pool too.\nCareful: a {npc:272377} (level 60) walks the south-east strand: give it a wide berth."] = "As tartaliscas tomam a praia ao sul do posto.\nOs Rastejantes Monstruosos andam pelas praias da costa leste, poucos e espalhados: mate todos que vir, inclusive os da descida desde o poço.\nCuidado: um {npc:272377} (nível 60) anda pela praia sudeste: passe bem longe dele.",
	-- ["The sprite darters flit over the grove just west of the camp and carry the {item:9589}; the Wandering Forest Walkers, a little further west, carry the Splintered Logs.\nCareful: a {npc:272401} (level 60) flies over the forest west of the camp: keep clear of it."] = "Os Dardejantes voejam sobre o bosque logo a oeste do acampamento e carregam {item:9589}; os Andarilhos Errantes da Floresta, um pouco mais a oeste, carregam os Pedaços de Lenha.\nCuidado: um {npc:272401} (nível 60) voa sobre a floresta a oeste do acampamento: fique longe dele.",
	-- ["The zeppelin lands at {object:3202}: Stranglethorn's errands are done (40-50/02), so fly straight on to {area:75}."] = "O zepelim pousa em {object:3202}: as tarefas de Selva do Espinhaço já foram feitas (40-50/02), então voe direto para {area:75}.",
	-- ["The zeppelin to {zone:1454} leaves from the tower beside {object:3202}; it lands just north-east of {zone:1454}'s main gate."] = "O zepelim para {zone:1454} sai da torre ao lado de {object:3202}; ele pousa logo a nordeste do portão principal de {zone:1454}.",
	-- ["The {area:1108}"] = "{area:1108}",
	-- ["The {area:511}"] = "{area:511}",
	-- ["Three zones, lots of travel"] = "Três zonas, muita viagem",
	-- ["To {area:1099}"] = "Para {area:1099}",
	-- ["To {area:75}"] = "Para {area:75}",
	-- ["Underwater"] = "Debaixo d'água",
	-- ["You start in {area:75}. Bind here: you hearth back after the coast."] = "Você começa em {area:75}. Vincule sua Pedra de Regresso aqui: você regressa depois da costa.",
	-- ["Your trainer is in {area:1638}: fly there (no flight path there yet? fly to {area:378} and ride west through {zone:1412}), then on to {area:496}."] = "Seu instrutor fica em {area:1638}: voe para lá (ainda sem rota de voo lá? voe para {area:378} e siga para o oeste por {zone:1412}), depois siga para {area:496}.",
	-- ["Zeppelin to {object:3202}"] = "Zepelim para {object:3202}",
	-- ["Zeppelin to {zone:1454}"] = "Zepelim para {zone:1454}",
	-- ["Zeppelin to {zone:1458}"] = "Zepelim para {zone:1458}",
	-- ["Zeppelin tower"] = "Torre do zepelim",
	-- ["for the {npc:5598} in the {zone:1425}, around level 48"] = "para {npc:5598} em {zone:1425}, por volta do nível 48",
	-- ["for the {object:2555} in {area:15}, later in this guide"] = "para {object:2555} em {area:15}, mais adiante neste guia",
	-- ["for the {object:2555} in {zone:1445}, later in this guide"] = "para {object:2555} em {zone:1445}, mais adiante neste guia",
	-- ["for the {zone:1425} owlbeasts, around level 48"] = "para os corujaursos de {zone:1425}, por volta do nível 48",
	-- ["for the {zone:1425}, around level 50"] = "para {zone:1425}, por volta do nível 50",
	-- ["grind on {npc:4329}"] = "mate {npc:4329} até subir",
	-- ["the {item:8523} from these errands: keep it, Tanaris Field Sampling hands it back in {area:976}"] = "{item:8523} dessas tarefas: guarde-o, a missão Amostras de campo de Tanaris o devolve em {area:976}",
	-- ["{area:1099} flight master"] = "Mestre de voo de {area:1099}",
	-- ["{area:1108}: kill these as you meet them"] = "{area:1108}: vá matando estes pelo caminho",
	-- ["{area:2403}: kill these as you meet them"] = "{area:2403}: vá matando estes pelo caminho",
	-- ["{area:496} flight master"] = "Mestre de voo de {area:496}",
	-- ["{item:18904}, on the Wave and Deep Striders in the water"] = "{item:18904}, nos Andarilhos das Ondas e Fundívagos na água",
	-- ["{item:18958}, from the Sea Sprays"] = "{item:18958}, dos Borrifos do Mar",
	-- ["{npc:1443}, on the top floor"] = "{npc:1443}, no último andar",
	-- ["{npc:2934}, on the way back to Zinge"] = "{npc:2934}, no caminho de volta para Zinge",
	-- ["{npc:4500} is elite: grouping up is advised. Beat him down until he gives up, then report to {npc:4501}."] = "{npc:4500} é elite: é recomendado formar um grupo. Bata nele até ele se render e depois fale com {npc:4501}.",
	-- ["{npc:4500}'s challenge, back in Brackenwall, needs a group of three. Alone, grind the Firemane scouts here on the {area:511}'s northern edge to level 45.37 before you ride back north, so you don't come back down for it. Or, with a group, run the {area:978} dungeon instead."] = "O desafio de {npc:4500}, de volta em Muralha Verde, pede um grupo de três. Sozinho, mate os Batedores Flamigrenha aqui na borda norte de {area:511} até o nível 45.37 antes de voltar para o norte, para não precisar descer de novo. Ou, em grupo, faça a masmorra {area:978}.",
	-- ["{npc:4500}, {npc:4502} and {npc:4501} (below ground) are in the village; their quests are for the {area:511} on this trip."] = "{npc:4500}, {npc:4502} e {npc:4501} (no subterrâneo) ficam na vila; as missões deles são para {area:511}, nesta ida.",
	-- ["{npc:4773}, riding trainer"] = "{npc:4773}, instrutora de montaria",
	-- ["{npc:5591}, inside"] = "{npc:5591}, lá dentro",
	-- ["{npc:7010}, the Drag"] = "{npc:7010}, no Drag",
	-- ["{npc:7776}'s Northspring harpies (48-50) wait for your {zone:1444} visit at about 51: keep the quest."] = "As harpias Fontenorte (48-50) de {npc:7776} esperam sua visita a {zone:1444} por volta do nível 51: guarde a missão.",
	-- ["{npc:7825}, the {object:36126}"] = "{npc:7825}, {object:36126}",
	-- ["{npc:7854}, inside"] = "{npc:7854}, lá dentro",
	-- ["{npc:7875}: for {npc:7010} in {zone:1454}, around level 50"] = "{npc:7875}: para {npc:7010} em {zone:1454}, por volta do nível 50",
	-- ["{object:172958}, then the {object:172960} and the {object:172961}."] = "{object:172958}, depois {object:172960} e {object:172961}.",
	-- ["{object:3202} flight master"] = "Mestre de voo de {object:3202}",
	-- ["{quest:7738}, a rare drop"] = "{quest:7738}, um saque raro",
	-- ["{zone:1435} and Dustwallow first, then {zone:1444}."] = "Primeiro {zone:1435} e Vadeiolama, depois {zone:1444}.",
}
