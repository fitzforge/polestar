-- Portuguese (Brazil) (ptBR): the guide forever/horde/40-50/05-the-hinterlands (forever/horde/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {zone:1425} The Hinterlands · {zone:1434} Stranglethorn Vale
	["{area:16727} and {zone:1427} first, then the {zone:1425} and {zone:1434}."] = "",

	-- Step 1: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "Barco para {area:16727}",

	-- Step 2: Powderfuse Port: Overseas Delivery
	-- {npc:255897} Friz Frazzlespark · {quest:95144} Overseas Delivery · {npc:7733} Innkeeper Fizzgrimble · {area:976} Gadgetzan
	["{npc:255897}: {quest:95144}, from {npc:7733} in {area:976}"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95327} All's Well That Ends Well · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95327}, from {npc:3945} in {area:35}"] = "",

	-- Step 3: Powderfuse Port: Eastsea pirates
	-- {area:16727} Powderfuse Port
	["{area:16727}: Eastsea pirates"] = "",
	-- {npc:259961} Wharfmaster Whizzbuzz · {npc:257915} Eastsea Raider · {quest:95124} Admiral Lamora
	["{npc:259961} on the north pier has the level 44-45 {npc:257915} and {quest:95124} finale ready now that you are on-level."] = "",

	-- Step 4: The pirates' second wave
	["The pirates' second wave"] = "A segunda onda dos piratas",
	-- {npc:259758} Gul'gash
	["North along the coast from the port: the Eastsea raiders (44-45) and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 5: Powderfuse Port: Admiral Lamora
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Back to {npc:259961} on the north pier."] = "",

	-- Step 6: The pirates' ships
	["The pirates' ships"] = "Os navios dos piratas",
	-- {quest:95124} Admiral Lamora
	["Three ships lie moored below the pirates' camp, south to north. {quest:95124} (45) walks the middle ship's top deck; her loot chest is below deck."] = "",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the southern ship"] = "Coloque uma {item:268505} no navio do sul",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the middle ship"] = "Coloque uma {item:268505} no navio do meio",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the northern ship"] = "Coloque uma {item:268505} no navio do norte",

	-- Step 8: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "Rumo a {zone:1427}",

	-- Step 9: Searing Gorge
	-- {area:247} Grimesilt Dig Site
	["The {area:247}"] = "O {area:247}",

	-- Step 10: The Grimesilt Dig Site
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {object:173265} Wooden Outhouse · {item:4306} Silk Cloth · {area:976} Gadgetzan
	-- plural, as words: Dark Iron Geologists = {npc:5839} Dark Iron Geologist
	["From {area:16727}, ride into the {zone:1427} by its eastern pass, then west to the dig site. The {object:173265} stands at its southern end; the Dark Iron Geologists dig just north of it. Bring the 15 {item:4306} from {area:976}'s Auction House: the Geologists drop it only now and then."] = "",
	-- {object:173265} Wooden Outhouse
	["the {object:173265}"] = "a {object:173265}",

	-- Step 12: Thorium Point
	-- {area:1446} Thorium Point
	["Ride north-west across the gorge; {area:1446} is the scaffolded camp in the north-west."] = "Cavalgue para noroeste atravessando a garganta; {area:1446} é o acampamento com andaimes no noroeste.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "O quadro {object:179827}",

	-- Step 13: The Cauldron's slavers
	-- {area:246} The Cauldron
	["{area:246}'s slavers"] = "",
	-- {area:1446} Thorium Point · {npc:228721} Lieutenant Skarresh
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster
	["Ride south from {area:1446} into the Cauldron: stay south of {area:1446}'s ramp to keep clear of {npc:228721} (58-60). The Dark Iron Taskmasters and Slavers drive the slaves on the southern paths."] = "",

	-- Step 14: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands alone south of {area:1446}, at the edge of the Cauldron. Listen to his story."] = "{npc:8479} fica sozinho ao sul de {area:1446}, na borda d'O Caldeirão. Ouça a história dele.",

	-- Step 17: Searing Gorge: Heavy War Golems (Cauldron rim)
	-- {zone:1427} Searing Gorge
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["{zone:1427}: Heavy War Golems (Cauldron rim)"] = "",
	-- {npc:8479} Velarok Windblade · {item:10511} Golem Oil · {npc:8283} Slave Master Blackheart · {npc:14621} Overseer Maltorius
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems patrol the upper Cauldron rim below {npc:8479} along this four-point loop and drop {item:10511} too — pull the level 49 golems one at a time and watch for {npc:8283} (rare, 50) patrolling the rim. If the rim is contested, you can optionally ride down the Cauldron ramp for extra golems on the floor, staying clear of {npc:14621}, Dark Iron Sentries, and Scald (rare, 49)."] = "",

	-- Step 18: Searing Gorge: Hearts of Flame
	-- {zone:1427} Searing Gorge
	["{zone:1427}: Hearts of Flame"] = "",
	-- {area:1443} Slag Pit
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental · Infernus Siege Giants = {npc:228722} Infernus Siege Giant
	["Magma and Blazing Elementals roam the open lava floor east of the Cauldron along this loop and drop Hearts of Flame, staying away from the {area:1443} elites and patrolling Infernus Siege Giants."] = "",

	-- Step 19: Searing Gorge: kill these as you meet them
	-- {zone:1427} Searing Gorge
	["{zone:1427}: kill these as you meet them"] = "{zone:1427}: vá matando estes pelo caminho",
	-- {item:11818} Grimesilt Outhouse Key · {area:1443} Slag Pit
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster · Searing Lava Spiders = {npc:5858} Searing Lava Spider · Incendosaurs = {npc:9318} Incendosaur · Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	-- was: ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Golens de Guerra Pesados patrulham o Caldeirão abaixo de {npc:8479} e deixam cair o óleo; os Elementais de Magma e Fulgurantes que flutuam entre eles deixam cair os corações. Os Capatazes e Feitores Ferro Negro tocam os escravos pelas trilhas; um Feitor pode deixar cair a {item:11818}: guarde.\nAs Grandes Aranhas de Lava andam pelos platôs e poças de lava no sudoeste da garganta.\n{area:1443} se abre no norte do Caldeirão. Incendossauros nadam nas poças de lava de lá: puxe-os até a borda. Os planos secretos estão na plataforma de cima do fosso.\nCuidado: os Feitores Ferro Negro (nível 45-46) chamam ajuda de aliados num raio de 15 m quando são puxados, jogam Rede de até 15 m e usam Dilacerar no corpo a corpo. Os maiores Incendossauros e Aranhas de Lava são nível 49: puxe um de cada vez."
	["The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "",
	-- {item:11818} Grimesilt Outhouse Key
	["{item:11818}, a rare drop"] = "{item:11818}, item raro",
	["Below ground"] = "",
	-- {area:1443} Slag Pit
	["Below ground: the plans, on the {area:1443}'s upper ledge"] = "No subterrâneo: as plantas, na saliência superior de {area:1443}",

	-- Step 21: Thorium Point
	-- {area:1446} Thorium Point · {npc:8479} Velarok Windblade
	["Ride back north to {area:1446}, just past {npc:8479}."] = "Cavalgue de volta para o norte até {area:1446}, logo depois de {npc:8479}.",

	-- Step 22: The Steamsmiths' furnaces
	["The Steamsmiths' furnaces"] = "As fornalhas dos Vaporistas",
	-- {area:1446} Thorium Point · {item:10551} Thorium Plated Dagger · {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith
	["The Dark Iron Steamsmiths work the furnaces in the middle of the Cauldron, well south of {area:1446}'s ramp; half of them carry a {item:10551}, one in ten the {item:18959}. Slaves, Slavers and Taskmasters carry daggers too."] = "",

	-- Step 23: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {quest:3452} The Flame's Casing
	["{npc:8479}: {quest:3452}, for your next crossing of the gorge at about 52-54"] = "",
	-- {item:10552} Symbol of Ragnaros
	["His next request needs the {item:10552} from elite cultists: leave it."] = "O próximo pedido dele requer o {item:10552} de sectários de elite: deixe-o.",

	-- Step 24: Dark Iron Lookouts
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["Dark Iron Lookouts"] = "Atalaias Ferro Negro",
	-- {item:18960} Lookout's Spyglass
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["The Dark Iron Lookouts stand on the ridges around the sentry towers south of the Cauldron; about one in ten carries the {item:18960}."] = "Os Atalaias Ferro Negro ficam nas cristas em volta das torres de vigia ao sul d'O Caldeirão; cerca de um em dez leva a {item:18960}.",

	-- Step 25: The Key to Freedom
	-- {item:11818} Grimesilt Outhouse Key · {object:173265} Wooden Outhouse
	["Only with the {item:11818}: back east to the {object:173265} at the dig site."] = "Só com a {item:11818}: de volta a leste até a {object:173265} no sítio de escavação.",

	-- Step 27: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "Voe para {area:272}",

	-- Step 28: Tarren Mill: Alterac errands
	-- {area:272} Tarren Mill
	["{area:272}: Alterac errands"] = "",
	-- {zone:1425} The Hinterlands · {npc:2306} Baron Vardus · {npc:2229} Krusk · {quest:507} Lord Aliden Perenolde · {zone:1416} Alterac Mountains
	["Before riding east into the {zone:1425}, pick up {npc:2306} from the WANTED poster and {npc:2229}'s follow-up for {quest:507} in northern {zone:1416}."] = "",
	-- {npc:2229} Krusk · {quest:507} Lord Aliden Perenolde · {quest:506} Blackmoore's Legacy
	["{npc:2229}: {quest:507} (when {quest:506} is done)"] = "",

	-- Step 29: Northern Alterac Mountains
	-- {zone:1416} Alterac Mountains
	["Northern {zone:1416}"] = "",
	-- {area:281} Ruins of Alterac · {area:280} Strahnbrad · {quest:507} Lord Aliden Perenolde · {npc:2317} Elysa · {npc:2306} Baron Vardus · {area:272} Tarren Mill
	["Ride north past the {area:281} to the small Syndicate camp at {area:280}'s north-western ridge: kill {quest:507} (41), then talk to {npc:2317} beside him before hunting {npc:2306} (40) across the Syndicate camps to the east on your way back to {area:272}."] = "",
	-- {quest:508} Taretha's Gift · {npc:2229} Krusk · {area:272} Tarren Mill
	["{quest:508}, back to {npc:2229} in {area:272}"] = "",

	-- Step 30: Tarren Mill: hand-ins
	-- {area:272} Tarren Mill
	["{area:272}: hand-ins"] = "",

	-- Step 31: The Hinterlands
	-- {npc:7801} Gilveradin Sunchaser
	["{npc:7801}'s camp"] = "O acampamento de {npc:7801}",

	-- Step 32: Gilveradin Sunchaser's camp
	-- {area:272} Tarren Mill · {zone:1425} The Hinterlands · {npc:7801} Gilveradin Sunchaser · {area:350} Quel'Danil Lodge
	["Ride north-east from {area:272} into the {zone:1425} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "Siga para nordeste saindo de {area:272} até as {zone:1425} e para leste pela estrada; {npc:7801} acampa na colina ao sul do {area:350} dos elfos.",

	-- Step 33: Highvale records
	["Highvale records"] = "",
	-- {area:350} Quel'Danil Lodge
	["Burn the report, the notes and the records in the Highvale camps around {area:350}."] = "",

	-- Step 34: Highvale
	["Highvale"] = "Altovale",
	-- {npc:7780} Rin'ji · {area:350} Quel'Danil Lodge
	["{npc:7780} is held inside {area:350}: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "",

	-- Step 35: Violet Tragan
	["East of the village, the violet flower grows in the hills."] = "A leste da aldeia, o Tragão Violeta cresce nas colinas.",
	["Underwater"] = "Debaixo d'água",

	-- Step 36: Revantusk Village
	-- {zone:1425} The Hinterlands
	["Follow the roads east across the {zone:1425} to the troll village on the eastern coast."] = "Siga as estradas para leste pelas {zone:1425} até a aldeia troll na costa leste.",
	-- {npc:270780} Qujo · {quest:98203} Witch Doctor Ti'ik · {area:1885} Hiri'watha
	["{npc:270780}: {quest:98203}, in the cave south of {area:1885}"] = "",

	-- Step 38: Revantusk Village
	-- {quest:7849} Separation Anxiety · {quest:7845} Kidnapped Elder Torntusk! · {quest:7850} Dark Vessels · {area:354} Jintha'Alor · {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{quest:7849}, {quest:7845} and {quest:7850} are group quests: they send you into {area:354}, whose trolls are elite (46-50). Take them with a group of three or more; skip them if you are alone, the route has you grind the experience back.\n{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{quest:7849}, {quest:7845} e {quest:7850} são missões de grupo: elas mandam você a {area:354}, cujos trolls são elite (46-50). Pegue-as com um grupo de três ou mais; pule se estiver sozinho, a rota faz você recuperar a experiência.\n{npc:14736} fica no alto da estalagem, acima de {npc:14731}: suba, a seta não distingue os andares.",

	-- Step 39: The Overlook Cliffs: kill these as you meet them
	-- {area:307} The Overlook Cliffs
	["{area:307}: kill these as you meet them"] = "{area:307}: vá matando estes pelo caminho",
	-- {npc:2491} Whiskey Slim · {area:307} The Overlook Cliffs
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["{npc:2491}'s bottles of port lie on the beaches north of the village, up to the {area:307}: pick them up as you go, and leave the Saltwater Snapjaws (49-50) until after your first Revantusk hand-ins."] = "",
	-- {object:2068} Pupellyverbos Port
	["{object:2068}, on the beaches"] = "{object:2068}, nas praias",
	-- {item:8704} OOX-09/HL Distress Beacon
	["{item:8704}, a rare drop"] = "{item:8704}, item raro",

	-- Step 40: The Overlook Cliffs: kill these as you meet them
	-- {npc:7977} Gammerita · {area:307} The Overlook Cliffs
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {npc:7977} é elite de nível 48: a maioria das classes encara sozinha no nível 50, mas talvez você precise de ajuda. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.\n{npc:7977} anda pela costa abaixo dos {area:307}, da seta para o sul até mais ou menos 75,66 e para o norte até mais ou menos 82,52: se ela não estiver na seta, siga a costa.",

	-- Step 41: Rin'ji's Secret
	-- {area:307} The Overlook Cliffs
	["The secret lies on the {area:307}, above the beach."] = "O segredo está nos {area:307}, acima da praia.",
	-- {npc:7825} Oran Snakewrithe · {zone:1458} Undercity
	["for {npc:7825} in the {zone:1458}, around level 50"] = "para {npc:7825} na {zone:1458}, por volta do nível 50",

	-- Step 43: Shaol'watha: kill these as you meet them
	-- {area:1917} Shaol'watha
	["{area:1917}: kill these as you meet them"] = "{area:1917}: vá matando estes pelo caminho",
	-- {area:1917} Shaol'watha · {area:351} Skulk Rock · {item:9618} Wildkin Muisek Vessel · {npc:14738} Otho Moji'ko · {spell:7367} Infected Bite · {npc:2925} Silvermane Howler
	-- plural, as words: Silvermane Stalkers = {npc:2926} Silvermane Stalker · Savage Owlbeasts = {npc:2929} Savage Owlbeast · Razorbeak Skylords = {npc:2659} Razorbeak Skylord
	["West of the island, the Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between {area:1917} and {area:351}. Slagtree's tools lie at the temple, the {item:9618} works on owlbeasts once they die, and the Skylords' Long Elegant Feathers count for {npc:14738}'s second message (ten).\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "",

	-- Step 44: Shaol'watha: Vilebranch trolls
	-- {area:1917} Shaol'watha
	["{area:1917}: Vilebranch trolls"] = "",
	-- {npc:14739} Mystic Yayo'jin · {area:1917} Shaol'watha · {area:351} Skulk Rock · {area:1884} Agol'watha
	-- plural, as words: Vilebranch Scalpers = {npc:4466} Vilebranch Scalper
	["Clear roughly half of {npc:14739}'s Vilebranch Scalpers and Soothsayers at {area:1917} along this temple loop before riding west to {area:351} (you finish the rest at {area:1884})."] = "",

	-- Step 45: Skulk Rock
	-- {item:8684} Hinterlands Honey Ripple · {area:351} Skulk Rock
	["The crates of {item:8684} lie around the abandoned Horde camp at {area:351}, among the oozes."] = "As caixas de {item:8684} ficam em volta do acampamento abandonado da Horda em {area:351}, entre as gosmas.",

	-- Step 46: Wildkin Muisek
	-- {area:1883} Valorwind Lake
	["Careful: Stealthed wolves and griffons roam the {area:1883} area."] = "Cuidado: lobos e grifos furtivos andam pela área de {area:1883}.",

	-- Step 47: Agol'watha: finish Vilebranch trolls
	-- {area:1884} Agol'watha
	["{area:1884}: finish Vilebranch trolls"] = "",
	-- {area:351} Skulk Rock · {area:1884} Agol'watha · {area:355} Altar of Zul
	-- plural, as words: Vilebranch Scalpers = {npc:4466} Vilebranch Scalper
	["West past {area:351} to {area:1884}: finish the remaining Vilebranch Scalpers and Soothsayers along this northern temple loop without heading down near the {area:355} elites."] = "",

	-- Step 48: Silvermane Howlers
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	-- was: ["Silvermane Howlers"] = "Uivadores Jubaprata"
	["Silvermane Howlers"] = "",
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	-- was: ["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "A sudoeste, os Uivadores Jubaprata vagam pelas colinas a leste das aldeias Cascasseca."
	["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "",

	-- Step 49: OOX-09/HL
	["OOX-09/HL"] = "OOX-09/HL",
	-- {area:351} Skulk Rock · {area:307} The Overlook Cliffs · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	-- was: ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "Só com o sinalizador de socorro: o robô fica na nascente do rio a oeste de {area:351}. Escolte-o para leste até a praia depois de {area:307}; a recompensa fica com Olhatorto, em {area:35}.\nCuidado: há duas emboscadas na escolta: primeiro três ferujas, depois três trolls. Antes de cada uma, o robô para e avisa que sente perigo. Gosmas, lobos furtivos e uma tartaruga grande no caminho podem entrar nas lutas, e renascem mesmo que você limpe antes."
	["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with {npc:7406} in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "",

	-- Step 50: Gilveradin Sunchaser's camp
	-- {npc:6986} Dran Droffers · {zone:1454} Orgrimmar
	["for {npc:6986} in {zone:1454}, around level 50"] = "para {npc:6986} em {zone:1454}, por volta do nível 50",

	-- Step 51: Highvale
	-- {area:350} Quel'Danil Lodge
	["Back west to {area:350}; rangers and marksmen stay near the lodge, scouts and outrunners on the slopes south of it."] = "Volte para oeste até o {area:350}; patrulheiros e atiradores ficam perto do pavilhão, batedores e vanguardeiros nas encostas ao sul dele.",

	-- Step 52: Jintha'Alor
	-- {area:354} Jintha'Alor · {npc:14757} Elder Torntusk
	["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of Tainted Blood sit on the lower terraces, and {npc:14757} is held at the top. The trolls inside are elite: stay with your group and keep to the paths."] = "O crânio do Guarda-caça Malkhor está numa pilha abaixo das ruínas Ramatorpe, e os ossos numa pilha ao pé de {area:354}. Os Recipientes com Sangue Maculado ficam nos terraços de baixo, e {npc:14757} está preso no topo. Os trolls lá dentro são elite: fique com o seu grupo e nas trilhas.",
	-- {npc:14757} Elder Torntusk · {area:354} Jintha'Alor
	["{npc:14757}, at the top of {area:354}"] = "{npc:14757}, no topo de {area:354}",
	-- {area:355} Altar of Zul
	["His next request, going on to the {area:355}, is for a group."] = "O pedido seguinte dele, que leva ao {area:355}, é para grupo.",

	-- Step 54: Saltwater Snapjaws and Lard's lunch
	-- {npc:14731} Lard
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Saltwater Snapjaws and {npc:14731}'s lunch"] = "",
	-- {area:3317} Revantusk Village · {npc:14731} Lard · {npc:14748} Vilebranch Kidnapper
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Now at about 49, clear the Saltwater Snapjaws (49-50) along the shore north of {area:3317}, then swim out to the small island off the northern coast for {npc:14731}'s picnic basket (guarded by a level 49 {npc:14748})."] = "",
	-- {npc:14731} Lard
	["{npc:14731}, inside"] = "{npc:14731}, lá dentro",

	-- Step 55: Revantusk Village
	-- {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{npc:14736} fica lá em cima, no topo da estalagem, acima de {npc:14731}: suba, a seta não distingue os níveis.",

	-- Step 57: The Atal'ai Exile
	-- {area:353} Shadra'Alor
	["South-west again, the exile hides by the ruins of {area:353}."] = "De volta a sudoeste, o exilado se esconde nas ruínas de {area:353}.",
	-- {npc:1443} Fel'zerul · {area:75} Stonard
	["for {npc:1443} in {area:75}, on the 50-60 Eastern Kingdoms sweep"] = "",

	-- Step 58: Grim Message
	-- {item:15002} Nimboya's Pike
	["South of the lodge the Witherbark trolls hold their villages. Every one of them carries a skull: with twenty, use {item:15002} to make the Laden Pike, then plant it inside the village."] = "Ao sul do pavilhão, os trolls Cascasseca ocupam suas aldeias. Cada um deles carrega um crânio: com vinte, use {item:15002} para fazer o Pique de Nimboya Repleto e finque-o dentro da aldeia.",
	-- {area:1885} Hiri'watha
	["inside {area:1885}: it can't be planted outside a village"] = "",

	-- Step 59: Venom Bottles
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1425} The Hinterlands
	["Pick up a {object:142702} from the tables in the western Witherbark village for {npc:2216} in {area:272} on your way out of the {zone:1425}."] = "",

	-- Step 60: Witch Doctor Ti'ik
	-- {quest:98203} Witch Doctor Ti'ik
	["South of Hiri'watha, {quest:98203} (49) holds a small cave west of the ruins; kill him for his head."] = "",

	-- Step 61: Aerie Peak
	-- {area:348} Aerie Peak
	["{area:348}, the Wildhammer town, is all the way west, and the message goes by the well in its centre. The town is full of Alliance guards."] = "",
	-- {area:348} Aerie Peak
	["{area:348} well"] = "Poço de {area:348}",

	-- Step 63: Fly to Tarren Mill
	-- {area:3317} Revantusk Village
	["{area:3317} flight master"] = "Mestre de voo de {area:3317}",

	-- Step 64: Apothecary Lydon
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1458} Undercity · {object:3202} Grom'gol (no name in this language: may be words) · {item:9322} Undamaged Venom Sac
	["Hand the {object:142702} to {npc:2216} in {area:272}, then fly to {zone:1458} for the {object:3202} zeppelin. Leave his timed follow-up ({item:9322}) alone."] = "",

	-- Step 65: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "Voe para {area:1497}",
	-- {area:272} Tarren Mill
	["{area:272} flight master"] = "Mestre de voo de {area:272}",

	-- Step 67: Mirelle Tremayne
	-- {object:36070} War Quarter (no name in this language: may be words) · {area:16723} Sunnyglade · {npc:5819} Mirelle Tremayne · {object:3202} Grom'gol (no name in this language: may be words)
	["In the {object:36070}: turn in the blacksmithing book from {area:16723} to {npc:5819} before taking the {object:3202} zeppelin."] = "",

	-- Step 68: Chemist Fuely
	-- {npc:10136} Chemist Fuely · {zone:1449} Un'Goro Crater · {zone:1448} Felwood · {npc:8390} Chemist Cuely · {zone:1447} Azshara · {zone:1458} Undercity
	["In the Apothecarium: {npc:10136} wants slime samples from {zone:1449} and {zone:1448}, and {npc:8390} beside him wants tide-pool samples from {zone:1447} — all gathered on the Kalimdor loop before your next {zone:1458} stop."] = "",
	-- {npc:10136} Chemist Fuely
	["{npc:10136}: ... and a Batch of Ooze (Un'Goro)"] = "",
	-- {npc:8390} Chemist Cuely · {quest:3568} Seeping Corruption · {zone:1447} Azshara
	["{npc:8390}: {quest:3568} ({zone:1447} tide pools)"] = "",

	-- Step 69: Zeppelin to Grom'gol
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Zeppelin to {object:3202}"] = "Zepelim para {object:3202}",

	-- Step 70: Grom'gol Base Camp
	-- {area:117} Grom'gol Base Camp · {npc:2497} Nimboya · {object:2076} Bubbling Cauldron
	["The zeppelin lands at {area:117}; {npc:2497} stands by the {object:2076}."] = "",

	-- Step 71: Speaking with Gan'zulah
	-- {object:2076} Bubbling Cauldron · {quest:586} Speaking with Gan'zulah · {npc:1059} Ana'thek the Cruel
	["the {object:2076}: {quest:586} ({npc:1059} 45)"] = "",

	-- Step 72: Zul'Mamwe
	["Zul'Mamwe"] = "Ruínas de Zul'Mamwe",
	-- {npc:1059} Ana'thek the Cruel · {npc:1060} Mogh the Undying
	["Ride east to the Skullsplitter ruins east of the Venture Co. mine. {npc:1059} (45) walks the south-western ruins with two guards; pull the guards first. Watch for {npc:1060} (elite, 44) around 47.7,44.3."] = "",

	-- Step 73: Grom'gol Base Camp: Speaking with Gan'zulah
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Back west to {object:3202}."] = "Volte para o oeste até {object:3202}.",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}"] = "o {object:2076}",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}: Yenniku's fate"] = "",
	-- {npc:2519} Kin'weelay · {area:35} Booty Bay
	["{npc:2519}: the basilisks bask beside the road south, on the ride to {area:35}"] = "{npc:2519}: os basiliscos tomam sol ao lado da estrada ao sul, no caminho para {area:35}",

	-- Step 74: Ironjaw Basilisks
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ironjaw Basilisks"] = "Basiliscos Ferroqueixo",
	-- {area:35} Booty Bay
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ride south along the road towards {area:35}; the Ironjaw Basilisks bask on the rocks east of it in the middle of the jungle."] = "",

	-- Step 75: Booty Bay
	-- {area:35} Booty Bay · {npc:7406} Oglethorpe Obnoticus · {npc:2491} Whiskey Slim · {npc:2498} Crank Fizzlebub
	["Continue south into {area:35}. {npc:7406} has his workshop on the upper ring of the bay; {npc:2491} and {npc:2498} sit in the inn."] = "",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}, inside"] = "{npc:7406}, lá dentro",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}: OOX-09/HL"] = "",
	-- {zone:1446} Tanaris
	["\"Sea Wolf\" MacKinley, on the top floor: Stoley's shipment from {zone:1446}"] = "MacKinley \"Lobo do Mar\", no último andar: o carregamento de Stoley de {zone:1446}",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, on the balcony of the same building"] = "{npc:2487}, na varanda do mesmo prédio",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, in the inn"] = "{npc:2491}, na estalagem",

	-- Step 76: Booty Bay: carried errands
	-- {area:35} Booty Bay
	["{area:35}: carried errands"] = "",
	-- {npc:2498} Crank Fizzlebub · {quest:1118} Back to Booty Bay
	["{npc:2498}, inside the inn: {quest:1118}"] = "",

	-- Step 77: The Bloodsail ships
	["The Bloodsail ships"] = "Os navios da Vela Sangrenta",
	-- {area:43} Wild Shore · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon
	["South of Booty Bay, three Bloodsail ships lie off the {area:43}: {npc:2550}, {npc:2548} and {npc:2546} each stand on a deck with their crews. Swim out and work from ship to ship."] = "Ao sul de Angra do Butim, três navios da Vela Sangrenta ficam ao largo de {area:43}: {npc:2550}, {npc:2548} e {npc:2546} ficam cada um num convés, com suas tripulações. Nade até lá e vá de navio em navio.",

	-- Step 79: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone."] = "",

	-- Step 84: King Mukla
	-- {npc:1559} King Mukla · {area:297} Jaguero Isle · {npc:2634} Princess Poobah · {item:4103} Shackle Key
	["{npc:1559} (level 51, elite) sits on {area:297} a short walk south-east of {npc:2634}, with his gorillas around him: grouping up is advised. Clear the gorillas first, then pull him: he carries the {item:4103}."] = "",

	-- Step 85: Fly to Grom'gol
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Fly to {object:3202}"] = "",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "Mestre de voo de {area:35}",

	-- Step 87: Back to Grom'gol
	-- {object:3202} Grom'gol (no name in this language: may be words)
	["Back to {object:3202}"] = "Volte para {object:3202}",

	-- Step 88: The Mind's Eye
	-- {npc:818} Mai'Zoth
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:818} (level 47 elite) needs a group of 2. Skip it if you are alone.\nCareful: Two elite caster guards, around level 45, stand with {npc:818} and join the fight together with him."] = "",

	-- Step 90: Saving Yenniku
	["while he is alive: the gem fills; don't kill him"] = "enquanto ele estiver vivo: a gema enche; não o mate",
	-- {item:3912} Soul Gem
	["Use the {item:3912} on Yenniku"] = "Use {item:3912} em Yennikan",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["East of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south."] = "A leste da estrada, os javalis Jubacinza e os Grunhidos fuçam as encostas ao lado dos basiliscos Itarrubra. Fique longe dos Javiltuscos de nível 52 mais ao sul.",
	-- ["Fly to the {area:1497}"] = "Voe para a {area:1497}",
	-- ["Fly to {area:75}"] = "Voe para {area:75}",
	-- ["Follow the roads east across the {area:47} to the troll village on the eastern coast."] = "Siga as estradas para leste pelas {area:47} até a aldeia troll na costa leste.",
	-- ["From {area:1446}'s flight master."] = "Com o mestre de voo de {area:1446}.",
	-- ["Grind to 48"] = "Evolua até o 48",
	-- ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Golens de Guerra Pesados patrulham o Caldeirão abaixo de {npc:8479} e deixam cair o óleo; os Elementais de Magma e Fulgurantes que flutuam entre eles deixam cair os corações. Os Capatazes e Feitores Ferro Negro tocam os escravos pelas trilhas; um Feitor pode deixar cair a {item:11818}: guarde.\nAs Grandes Aranhas de Lava andam pelos platôs e poças de lava no sudoeste da garganta.\n{area:1443} se abre no norte do Caldeirão. Incendossauros nadam nas poças de lava de lá: puxe-os até a borda. Os planos secretos estão na plataforma de cima do fosso.\nCuidado: os Feitores Ferro Negro (nível 45-46) chamam ajuda de aliados num raio de 15 m quando são puxados, jogam Rede de até 15 m e usam Dilacerar no corpo a corpo. Os maiores Incendossauros e Aranhas de Lava são nível 49: puxe um de cada vez.",
	-- ["If you skipped {quest:7816} or the {area:354} group quests, grind here to level 49.02 to stay on the route's plan."] = "Se você pulou {quest:7816} ou as missões de grupo de {area:354}, mate monstros aqui até o nível 49.02 para seguir o plano da rota.",
	-- ["Level 49.02"] = "Nível 49.02",
	-- ["No flight path to {area:75} yet: the arrow takes the quickest way there (by the {object:3202} flight and the road through {zone:1431} and {zone:1430}). Learn {area:75}'s flight path when you arrive."] = "Ainda sem rota de voo para {area:75}: a seta leva pelo caminho mais rápido (pelo voo para {object:3202} e pela estrada por {zone:1431} e {zone:1430}). Aprenda a rota de voo de {area:75} quando chegar.",
	-- ["North along the coast, {npc:14731}'s picnic basket is on the small island; a {npc:14748} guards it."] = "Seguindo a costa para o norte, a cesta de piquenique de {npc:14731} está na ilhota; um {npc:14748} a vigia.",
	-- ["On the top floor"] = "No último andar",
	-- ["On the way back east, the Vilebranch soothsayers hold the {area:355}, the troll temple south of the central hills. Qiaga and {npc:8636} (elite, 50) stand at its top: take the soothsayers on the lower steps."] = "Na volta para o leste, os Adivinhos Ramatorpe ocupam o {area:355}, o templo troll ao sul das colinas centrais. Qiaga e {npc:8636} (elite, 50) ficam no topo: enfrente os adivinhos dos degraus de baixo.",
	-- ["Only if you are not level 48 yet."] = "Só se você ainda não estiver no nível 48.",
	-- ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}."] = "Só com o sinalizador de socorro: o robô fica na nascente do rio a oeste de {area:351}. Escolte-o para leste até a margem além dos {area:307}; a recompensa espera com Olhatorto em {area:35}.",
	-- ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "Só com o sinalizador de socorro: o robô fica na nascente do rio a oeste de {area:351}. Escolte-o para leste até a praia depois de {area:307}; a recompensa fica com Olhatorto, em {area:35}.\nCuidado: há duas emboscadas na escolta: primeiro três ferujas, depois três trolls. Antes de cada uma, o robô para e avisa que sente perigo. Gosmas, lobos furtivos e uma tartaruga grande no caminho podem entrar nas lutas, e renascem mesmo que você limpe antes.",
	-- ["Ride all the way west to the Wildhammer town of {area:348} and place the message by the well in its centre. The town is full of Alliance guards: get in, place it and get out."] = "Siga até o extremo oeste, até a cidade Martelo Feroz de {area:348}, e coloque a mensagem junto ao poço no centro. A cidade está cheia de guardas da Aliança: entre, coloque-a e saia.",
	-- ["Ride back north through the canyon to {area:75}."] = "Cavalgue de volta para o norte pelo desfiladeiro até {area:75}.",
	-- ["Ride back north to the bloodmages."] = "Volte para o norte até os magos de sangue.",
	-- ["Ride north back to {area:75} and fly to the {area:1497}."] = "Volte para o norte até {area:75} e voe para a {area:1497}.",
	-- ["Ride north-east from {area:272} into the {area:47} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "Siga para nordeste saindo de {area:272} até as {area:47} e para leste pela estrada; {npc:7801} acampa na colina ao sul do {area:350} dos elfos.",
	-- ["Ride west out of {area:75} and south through the canyon into the {zone:1419}; the two bloodmages stand by the road just inside."] = "Siga para oeste saindo de {area:75} e para o sul pelo cânion até as {zone:1419}; os dois magos de sangue ficam junto à estrada, logo na entrada.",
	-- ["Saltwater Snapjaws"] = "Mordeliscas de Água Salgada",
	-- ["Silvermane Howlers"] = "Uivadores Jubaprata",
	-- ["South-west of the lake, the Vilebranch soothsayers hold the {area:355}, the troll temple south of the central hills. Qiaga and {npc:8636} (elite, 50) stand at its top: take the soothsayers on the lower steps.\nSouth-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "A sudoeste do lago, os Adivinhos Ramatorpe ocupam {area:355}, o templo troll ao sul das colinas centrais. Qiaga e {npc:8636} (elite, 50) ficam no topo: pegue os adivinhos nos degraus de baixo.\nA sudoeste, os Uivadores Jubaprata vagam pelas colinas a leste das aldeias Cascasseca.",
	-- ["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "A sudoeste, os Uivadores Jubaprata vagam pelas colinas a leste das aldeias Cascasseca.",
	-- ["The Highvale elves camp around {area:350}. Burn the report, the notes and the records in their camps. {npc:7780} is held inside the lodge: lead him out and fight off the ambush on the way."] = "Os elfos do Altovale acampam em volta do {area:350}. Queime o relatório, as anotações e os registros nos acampamentos deles. {npc:7780} está preso dentro do pavilhão: leve-o para fora e enfrente a emboscada no caminho.",
	-- ["The Highvale elves camp around {area:350}. Burn the report, the notes and the records in their camps. {npc:7780} is held inside the lodge: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "Os elfos do Altovale acampam em volta de {area:350}. Queime o relatório, as cartas e os arquivos nos acampamentos deles. {npc:7780} está preso dentro do pavilhão: leve-o para fora e segure a emboscada no caminho.\nCuidado: grupos de uns três elfos emboscam a escolta, geralmente duas vezes.",
	-- ["The Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. Use the {item:9618} on the owlbeasts you kill. The Skylords also drop Long Elegant Feathers: keep ten for {npc:14738}'s second message."] = "Os Espreitadores Jubaprata, as Ferujas Selvagens e os Senhores Celestes Bicavalha dividem as colinas entre os templos e {area:351}. Use o {item:9618} nas ferujas que matar. Os Senhores Celestes também derrubam Penas Longas Elegantes: guarde dez para a segunda mensagem de {npc:14738}.",
	-- ["The Vilebranch temples"] = "Os templos Ramatorpe",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it."] = "As tartarugas grandes rastejam pelas praias ao norte da aldeia, e as garrafas de vinho do porto de {npc:2491} ficam nas mesmas praias, da aldeia até {area:307}: pegue-as pelo caminho. Uma Mordelisca pode deixar cair, raramente, o Transmissor de Emergência OOX-09/HL: guarde-o.",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it.\nCareful: the biggest Saltwater Snapjaws are 50: pull them one at a time."] = "As tartarugas grandes rastejam pelas praias ao norte da aldeia, e as garrafas de vinho do porto de {npc:2491} ficam nas mesmas praias, da aldeia até {area:307}: pegue-as pelo caminho. Uma Mordelisca pode deixar cair, raramente, o Transmissor de Emergência OOX-09/HL: guarde-o.\nCuidado: as maiores Mordeliscas de Água Salgada são nível 50: puxe uma de cada vez.",
	-- ["The big turtles crawl along the beaches north of the village. {npc:2491}'s port bottles lie on these beaches too, but his quest is not on this route. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it."] = "As tartarugas grandes rastejam pelas praias ao norte da aldeia. As garrafas de vinho do Porto de {npc:2491} também ficam nessas praias, mas a missão dele não está nesta rota. Uma mordelisca pode derrubar, raramente, o sinalizador de socorro do OOX-09/HL: guarde-o.",
	-- ["The bloodmages"] = "Os magos de sangue",
	-- ["The central hills"] = "As colinas centrais",
	-- ["The eastern slopes"] = "As encostas do leste",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills."] = "As cinco missões pedem as mesmas partes: junte tudo de uma vez. A oeste da estrada, os abutres {npc:5982}, as Rasgarrindas Famintas, os Aguilhantes Escorpódes e os basiliscos Olho da Morte dividem as colinas.",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers (50-51) use {spell:5416}; {npc:8301} adds Knockdown. Pull the Stingers one at a time."] = "As cinco missões usam as mesmas partes: junte tudo numa passada só. A oeste da estrada, os abutres {npc:5982}, as Rasgarrindos Famintas, os Aguilhantes Escorpóde e os basiliscos Olho da Morte dividem as colinas.\nA leste da estrada, os javalis Jubacinza e os Grunhidores fuçam as encostas ao lado dos basiliscos Itarrubra. Fique longe dos Javiltuscos de nível 52 mais ao sul.\nCuidado: os Aguilhantes Escorpóde (50-51) usam {spell:5416}; {npc:8301} ainda derruba você. Puxe os Aguilhantes um de cada vez.",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers use {spell:5416}; {npc:8301} adds Knockdown."] = "As cinco missões usam as mesmas partes: junte tudo numa passada só. A oeste da estrada, os abutres {npc:5982}, as Rasgarrindos Famintas, os Aguilhantes Escorpóde e os basiliscos Olho da Morte dividem as colinas.\nA leste da estrada, os javalis Jubacinza e o Grunhido fuçam as encostas ao lado dos basiliscos Itarrubra. Fique longe dos Javiltuscos de nível 52 mais ao sul.\nCuidado: os Aguilhantes Escorpóde usam {spell:5416}; {npc:8301} ainda derruba você.",
	-- ["The ghostly orc stands by the road where the swamp meets the canyon into the {zone:1419}. Listen to his story."] = "O orc fantasmagórico fica ao lado da estrada, onde o pântano encontra o desfiladeiro que leva a {zone:1419}. Ouça a história dele.",
	-- ["The next guide starts here, at {area:3317}."] = "O próximo guia começa aqui, em {area:3317}.",
	-- ["The northern beasts"] = "As feras do norte",
	-- ["Their follow-ups ask for the same parts again for a buff item and pay no experience: leave them."] = "As continuações pedem as mesmas partes de novo por um item de bônus e não dão experiência: ignore-as.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {npc:7977} é elite de nível 48: a maioria das classes encara sozinha no nível 50, mas talvez você precise de ajuda. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.",
	-- ["To {area:75}"] = "Para {area:75}",
	-- ["Vilebranch soothsayers"] = "Adivinhos Ramatorpe",
	-- ["Vulture hills"] = "Colinas dos abutres",
	-- ["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples."] = "A oeste da ilha, os Escalpeladores Ramatorpe ocupam os templos de {area:1884} e {area:1917}. As ferramentas de Escoriárvore estão em um dos templos.",
	-- ["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples.\nThe Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. Use the {item:9618} on the owlbeasts you kill. The Skylords also drop Long Elegant Feathers: keep ten for {npc:14738}'s second message.\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "A oeste da ilha, os escalpeladores Ramatorpe ocupam os templos de {area:1884} e {area:1917}. As ferramentas do Escoriárvore estão num dos templos.\nOs Espreitadores Jubaprata, as Ferujas Selvagens e os Senhores Celestes Bicavalha dividem as colinas entre os templos e {area:351}. Use o {item:9618} nas ferujas que matar. Os Senhores Celestes também deixam cair Penas Longas Elegantes: guarde dez para a segunda mensagem de {npc:14738}.\nCuidado: os Espreitadores Jubaprata são nível 47-48 e ficam furtivos fora de combate. De perto, usam {spell:7367}. Quando um {npc:2925} cai para 50% de vida ou menos, chama ajuda de qualquer coisa num raio de 25 m.",
	-- ["for {npc:7623} in {area:75}, after the {zone:1419}"] = "para {npc:7623} em {area:75}, depois de {zone:1419}",
	-- ["grind on {npc:2505}"] = "mate {npc:2505} até subir",
	-- ["grind on {npc:5982} at the northern hills, {zone:1419}"] = "evolua com {npc:5982} nas colinas do norte, {zone:1419}",
	-- ["{area:1440}: kill these as you meet them"] = "{area:1440}: vá matando estes pelo caminho",
	-- ["{area:1446} flight master"] = "Mestre de voo de {area:1446}",
	-- ["{area:246}'s slavers and golems"] = "Feitores e golens de {area:246}",
	-- ["{area:355}: kill these as you meet them"] = "{area:355}: vá matando estes pelo caminho",
	-- ["{npc:14731}'s lunch"] = "O almoço de {npc:14731}",
	-- ["{npc:6741}: for {zone:1456}, around level 50"] = "{npc:6741}: para {zone:1456}, por volta do nível 50",
	-- ["{npc:7643}'s The {npc:950} is a level 55 quest: leave it."] = "{npc:950}, de {npc:7643}, é uma missão de nível 55: deixe para lá.",
	-- ["{npc:7825}, the {object:36126}"] = "{npc:7825}, {object:36126}",
	-- ["{zone:1425} first, then {area:75} and the {zone:1419}."] = "Primeiro {zone:1425}, depois {area:75} e {zone:1419}.",
}
