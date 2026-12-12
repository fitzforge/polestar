-- Portuguese (Brazil) (ptBR): the guide forever/alliance/40-50/02-badlands (forever/alliance/40-50/02-badlands.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1418} Badlands · {zone:1432} Loch Modan
	["{zone:1418}, {zone:1432}, Arathi and Alterac clean-up, then Theramore."] = "",

	-- Step 1: Thelsamar
	-- {npc:1470} Ghak Healtouch · {area:144} Thelsamar · {area:1517} Uldaman · {zone:1418} Badlands
	["{npc:1470} is below ground in {area:144}, by the inn, where the flight lands. His mushrooms grow in the {area:1517} dig at the {zone:1418}' northern edge, on this guide's loop back north."] = "{npc:1470} fica no subsolo de {area:144}, junto à estalagem, onde o voo pousa. Os cogumelos dele crescem na escavação de {area:1517}, na borda norte de {zone:1418}, no retorno deste guia para o norte.",
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}, no subterrâneo",

	-- Step 3: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2860} Sigrun Ironhew
	["Ride south out of {zone:1432} through the pass into the {zone:1418}; {npc:2860} camps at the dig."] = "Cavalgue para o sul, saindo de {zone:1432} pelo desfiladeiro até {zone:1418}; {npc:2860} acampa na escavação.",
	-- {quest:706} Fiery Blaze Enchantments · {item:4612} Black Drake's Heart
	["{quest:706}: its {item:4612} is a rare drop, so the work and hand-in are optional too"] = "{quest:706}: o {item:4612} é um saque raro, então o trabalho e a entrega também são opcionais",

	-- Step 4: Garek
	-- {npc:2888} Garek · {area:1898} Dustwind Gulch
	["{npc:2888} camps by himself in {area:1898}, south-east of the digsite."] = "{npc:2888} acampa sozinho em {area:1898}, a sudeste da escavação.",

	-- Step 5: Agmond's End
	-- {npc:269577} Dorgaron · {item:278404} Pristine Mattock · {quest:739} Murdaloc · {npc:4618} Martek the Exiled · {area:345} Agmond's End
	-- plural, as words: Indurium Flakes = {item:5797} Indurium Flake · Unstudied Artifacts = {item:278402} Unstudied Artifact
	["{npc:269577}'s {item:278404} lies in the middle of the Stonevault trogg camp, where {quest:739} walks; the Stonevault troggs here also drop Indurium Flakes for {npc:4618} and any remaining Unstudied Artifacts for {npc:269577}.\nCareful: Zaricotl (level 55-56, rare) patrols the southern ridge above {area:345}: work the northern excavation entrance first and pull troggs one at a time away from the ridge."] = "",

	-- Step 6: Martek the Exiled
	-- {npc:4618} Martek the Exiled · {area:1877} Valley of Fangs
	["{npc:4618} camps right beside Rigglefuzz in the {area:1877}."] = "",

	-- Step 7: Martek the Exiled
	-- {quest:1137} News for Fizzle · {npc:4454} Fizzle Brassbolts · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["{quest:1137}: for {npc:4454} at the {area:2240} in {zone:1446}, keep it"] = "",

	-- Step 8: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {area:1877} Valley of Fangs · {npc:2944} Boss Tho'grun
	["{npc:2921} camps north-west of the {area:1877}, on the way to {npc:2944}'s western loop."] = "",

	-- Step 9: Greater Rock Elementals
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Greater Rock Elementals"] = "Elementais Maiores da Rocha",
	-- {zone:1418} Badlands · {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["The Greater Rock Elementals (42-44) roam the rocky hills in the south-west of the {zone:1418}, beside {npc:2944}'s patrol path."] = "",

	-- Step 10: Boss Tho'grun
	-- {npc:2944} Boss Tho'grun · {area:342} Camp Boff · {zone:1418} Badlands
	["{npc:2944} does not stay at {area:342}: he walks a long loop around the {zone:1418} with his guards, from the camp in the west along the south of the zone to about 61,69, north to about 49,49 and back west to the camp. The arrow follows his loop west from here until you meet him."] = "{npc:2944} não fica em {area:342}: ele percorre um longo circuito por {zone:1418} com seus guardas, do acampamento no oeste ao longo do sul da zona até mais ou menos 61,69, depois para o norte até mais ou menos 49,49 e de volta para o oeste até o acampamento. A seta segue o circuito dele para o oeste a partir daqui até você encontrá-lo.",

	-- Step 11: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {npc:2888} Garek
	["Hand the bracers back to {npc:2921} on the ride east to {npc:2888}."] = "",

	-- Step 12: Garek
	-- {area:1898} Dustwind Gulch
	["Ride back east to {area:1898}."] = "Volte a leste até {area:1898}.",
	-- {npc:2888} Garek
	["{npc:2888}'s next task is an elite hunt: skip it."] = "A próxima tarefa de {npc:2888} é uma caçada elite: pule.",

	-- Step 13: Lethlor Ravine
	-- {npc:2888} Garek · {item:4612} Black Drake's Heart
	-- plural, as words: Scalding Whelps = {npc:2725} Scalding Whelp · Scorched Guardians = {npc:2726} Scorched Guardian
	["The Scalding Whelps nest in the ravine east of {npc:2888}; leave the Scorched Guardians (elite) alone. The {item:4612} drops rarely: take it if it comes while you grind."] = "Os Dragonetes Escaldantes fazem ninho na ravina a leste de {npc:2888}; deixe os Guardiões Flâmeos (elite) em paz. {item:4612} cai raramente: pegue se aparecer enquanto você farma.",

	-- Step 15: Dorgaron
	-- {npc:269577} Dorgaron · {zone:1432} Loch Modan
	["{npc:269577} camps at the foot of the pass into {zone:1432}, on the way north."] = "{npc:269577} acampa ao pé da passagem para {zone:1432}, no caminho para o norte.",

	-- Step 16: Into Loch Modan
	-- {zone:1432} Loch Modan
	["Into {zone:1432}"] = "Rumo a {zone:1432}",

	-- Step 17: Ironband's Excavation Site
	-- {zone:1432} Loch Modan
	["Ride north through the pass into {zone:1432} and east along the south shore to Ironband's camp."] = "Cavalgue para o norte pelo desfiladeiro até {zone:1432} e para leste pela margem sul até o acampamento de Bandaferro.",

	-- Step 18: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "Rumo a {zone:1418}",

	-- Step 19: Badlands
	-- {area:1517} Uldaman
	["The {area:1517} dig"] = "A escavação de {area:1517}",

	-- Step 20: The Uldaman dig
	-- {area:1517} Uldaman · {zone:1418} Badlands
	["Back through the pass: the Stonevault troggs dig outside {area:1517} at the {zone:1418}' northern edge. The carved urns and the magenta mushroom clusters sit in their caves and tunnels, outside the dungeon itself."] = "De volta pelo desfiladeiro: os Troggs da Abóbada de Pedra escavam fora de {area:1517}, na borda norte de {zone:1418}. As urnas entalhadas e os aglomerados de cogumelos magenta ficam nas cavernas e túneis deles, fora da masmorra.",
	-- {item:8047} Magenta Fungus Cap
	["{item:8047}; below ground"] = "{item:8047}; no subterrâneo",
	-- {object:2743} Carved Stone Urn
	["{object:2743}; below ground"] = "{object:2743}; no subterrâneo",

	-- Step 21: Back to Loch Modan
	-- {zone:1432} Loch Modan
	["Back to {zone:1432}"] = "De volta a {zone:1432}",

	-- Step 22: Ironband's Excavation Site
	["Ride back north to Ironband's camp."] = "Cavalgue de volta para o norte até o acampamento de Bandaferro.",

	-- Step 23: Thelsamar
	-- {area:144} Thelsamar
	["Ride west along the loch to {area:144}."] = "Cavalgue para oeste ao longo do lago até {area:144}.",

	-- Step 24: Fly to Refuge Pointe
	-- {area:320} Refuge Pointe
	["Fly to {area:320}"] = "",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "Mestre de voo de {area:144}",

	-- Step 25: Faldir's Cove: Death From Below
	-- {area:320} Refuge Pointe · {area:327} Faldir's Cove · {npc:2610} Shakes O'Breen
	["Ride south-west from {area:320} to {area:327}: {npc:2610} takes Seahorn's letter and sends waves of level 40-41 Daggerspine naga at the cove. Hold them off beside him, then hand it in."] = "",
	-- {npc:2610} Shakes O'Breen
	["Defend {npc:2610}"] = "",

	-- Step 26: Faldir's Cove: Death From Below (catch-up)
	-- {area:327} Faldir's Cove · {quest:667} Death From Below
	["{area:327}: {quest:667} (catch-up)"] = "",
	-- {npc:2610} Shakes O'Breen
	["{npc:2610}: catch-up if 670 was handed in before this guide"] = "",

	-- Step 27: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "Voar para {area:271}",
	-- {area:271} Southshore · {npc:1356} Prospector Stormpike · {npc:2276} Magistrate Henry Maleb
	["Fly to {area:271} for {npc:1356}'s errand to {npc:2276}."] = "",

	-- Step 28: Southshore: Dark Council
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}, inside the town hall"] = "",
	-- {quest:537} Dark Council · {npc:2320} Nagaz · {area:280} Strahnbrad
	-- plural, as words: Argus Shadow Mages = {npc:2318} Argus Shadow Mage
	["{quest:537}: Argus Shadow Mages and {npc:2320} north of {area:280}"] = "",

	-- Step 29: Southshore: Dark Council (catch-up)
	-- {area:271} Southshore · {quest:537} Dark Council
	["{area:271}: {quest:537} (catch-up)"] = "",
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}: catch-up if 525 was handed in before this guide"] = "",

	-- Step 30: Dark Council
	-- {area:271} Southshore · {area:280} Strahnbrad · {npc:2320} Nagaz · {object:1765} Worn Wooden Chest · {item:3706} Ensorcelled Parchment
	-- plural, as words: Argus Shadow Mages = {npc:2318} Argus Shadow Mage
	["Ride north from {area:271} past {area:280}: Argus Shadow Mages (35-36) hold the ridge north-east of the ruins, and {npc:2320} (40) waits at the Syndicate house further north-west. Loot the {object:1765} right beside him for the {item:3706} and right-click it."] = "",
	-- {object:1765} Worn Wooden Chest · {npc:2320} Nagaz · {item:3706} Ensorcelled Parchment
	["{object:1765} beside {npc:2320}: {item:3706}"] = "",

	-- Step 31: Southshore turn-ins
	-- {area:271} Southshore
	["{area:271} turn-ins"] = "",
	-- {area:271} Southshore · {npc:2276} Magistrate Henry Maleb · {npc:2277} Loremaster Dibbs
	["Ride back south to {area:271}: {npc:2276} and {npc:2277} both wait inside the town hall."] = "",
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}, inside"] = "{npc:2276}, lá dentro",
	-- {npc:2277} Loremaster Dibbs
	["{npc:2277}, inside"] = "",
	-- {quest:554} Stormpike's Deciphering · {npc:1356} Prospector Stormpike · {zone:1455} Ironforge
	["{quest:554}: for {npc:1356} in {zone:1455}"] = "",

	-- Step 32: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Voe para {area:1537}",

	-- Step 33: Prospector Stormpike
	-- {object:32356} Hall of Explorers (no name in this language: may be words) · {npc:1356} Prospector Stormpike
	["Ride into the {object:32356} to hand the deciphered parchment to {npc:1356}."] = "",

	-- Step 34: Gerrig Bonegrip
	-- {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["{npc:2786} stands in the {object:32383}."] = "",

	-- Step 35: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "Voe para {area:150}",

	-- Step 37: Theramore
	["Theramore"] = "Ilha Theramore",
	-- {npc:4944} Captain Garran Vimes
	["{npc:4944}, on the top floor"] = "{npc:4944}, no último andar",

	-- Step 38: Morgan Stern
	-- {npc:4794} Morgan Stern
	["{npc:4794}, inside"] = "{npc:4794}, lá dentro",

	-- Step 39: Mudsprocket
	["Mudsprocket"] = "Lamaroda",
	-- {area:511} Wyrmbog · {npc:270723} Drazzit Dripvalve · {npc:270727} Gizzix Grimegurgle
	["Take the road south-west out of Theramore to Mudsprocket, the goblin camp at the edge of the {area:511}. {npc:270723} and {npc:270727} stand together in the camp."] = "Pegue a estrada a sudoeste de Theramore até Lamaroda, o acampamento goblin na borda de {area:511}. {npc:270723} e {npc:270727} ficam juntos no acampamento.",

	-- Step 40: The Wyrmbog
	-- {area:511} Wyrmbog
	["The {area:511}"] = "{area:511}",
	-- {item:280092} Wyrmtail
	-- plural, as words: Searing Hatchlings = {npc:4323} Searing Hatchling · Firemane Scalebanes = {npc:4328} Firemane Scalebane
	["The {item:280092} grows in the bog east of the camp: gather it first. Then the Searing Hatchlings and Whelps (41-43) and the Firemane dragonkin nest in the bog north and west of Mudsprocket, on the way back; all of them drop the shed scales.\nCareful: the Firemane Scalebanes and Flamecallers are 43-44 and cast fire: pull them one at a time."] = "O {item:280092} cresce no pântano a leste do acampamento: colete-o primeiro. Depois, os Dragonetes Calcinantes e Filhotes (41-43) e os dragonetes Flamigrenha fazem ninho no pântano ao norte e a oeste de Lamaroda, no caminho de volta; todos derrubam as escamas soltas.\nCuidado: os Escamortes Flamigrenha e Invocadores de Chamas são 43-44 e lançam fogo: puxe um de cada vez.",

	-- Step 41: Mudsprocket
	["Then ride back north-east to Theramore's flight master."] = "Depois volte a nordeste até o mestre de voo de Theramore.",

	-- Step 42: Theramore flight master
	["Theramore flight master"] = "Mestre de voo de Theramore",

	-- Step 44: Warlock: Summon Felsteed
	-- {quest:3631} Summon Felsteed
	["Warlock: {quest:3631}"] = "Bruxo: {quest:3631}",
	-- {zone:1413} Barrens · {area:392} Ratchet · {npc:6251} Strahad Farsan
	["From Theramore, ride north into the {zone:1413} to {area:392}, or fly if you know its flight path. {npc:6251} teaches in the house by the bank."] = "De Theramore, siga para o norte por {zone:1413} até {area:392}, ou voe, se você conhece a rota de voo de lá. {npc:6251} ensina na casa ao lado do banco.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Blue Pearls from Stranglethorn"] = "Pérolas Azuis da Selva do Espinhaço",
	-- ["Fly to {area:392}; {npc:6251} teaches in the house by the bank. Fly back to Theramore afterwards."] = "Voe para {area:392}; {npc:6251} ensina na casa junto ao banco. Depois volte voando para a Ilha Theramore.",
	-- ["Fly to {area:608}, ride south through {zone:1443} into {zone:1444} and follow the road to the dock on the {area:1108}; the boat crosses to {area:1116}, where the next guide starts."] = "Voe para {area:608}, cavalgue para o sul por {zone:1443} até {zone:1444} e siga a estrada até o cais em {area:1108}; o barco atravessa até {area:1116}, onde começa o próximo guia.",
	-- ["Inside {area:498}"] = "Dentro de {area:498}",
	-- ["Into {area:38}"] = "Rumo a {area:38}",
	-- ["On to Feathermoon"] = "Rumo a Plumaluna",
	-- ["Raleigh's next errand is in the {area:796}: skip it."] = "A próxima tarefa de Raul é em {area:796}: pule.",
	-- ["Ride north to {area:144} and fly to {area:271}. {npc:3980} preaches by the inn."] = "Cavalgue para o norte até {area:144} e voe para {area:271}. {npc:3980} prega junto à estalagem.",
	-- ["Ride north-east out of {area:271} on the road into the {area:47}; {area:348} sits just past the border. {npc:5635} holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "Saia de {area:271} para o nordeste pela estrada até as {area:47}; {area:348} fica logo depois da divisa. {npc:5635} recebe a corte no alto, {quest:1450} cuida do aviário e {npc:7884} fica junto à estalagem.",
	-- ["Ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border. {npc:5635} holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "Saia de {area:271} para o nordeste pela estrada até as {zone:1425}; {area:348} fica logo depois da divisa. {npc:5635} recebe a corte no alto, {quest:1450} cuida do aviário e {npc:7884} fica junto à estalagem.",
	-- ["Ride south out of {zone:1432} through the pass into the {zone:1418}; {npc:2860} camps at the dig."] = "Cavalgue para o sul, saindo de {zone:1432} pelo desfiladeiro até {zone:1418}; {npc:2860} acampa na escavação.",
	-- ["Ride west across the {area:3} to the Dustbelcher camp at {area:342}. {npc:2944} stands in its middle with Wyrmhunters and Maulers around him."] = "Cavalgue para o oeste por {area:3} até o acampamento Arrota-pó em {area:342}. {npc:2944} fica no meio, cercado de Caçadores de Serpes e Espancadores.",
	-- ["Ride west across the {zone:1418} to the Dustbelcher camp at {area:342}. {npc:2944} stands in its middle with Wyrmhunters and Maulers around him."] = "Cavalgue para o oeste por {zone:1418} até o acampamento Arrota-pó em {area:342}. {npc:2944} fica no meio, cercado de Caçadores de Serpes e Espancadores.",
	-- ["Ride west to the {area:1877} in the middle of the {zone:1418}; {npc:2817} camps beside Martek."] = "Cavalgue para o oeste até {area:1877}, no meio de {zone:1418}; {npc:2817} acampa ao lado de Martek.",
	-- ["Take the boat to Theramore from the far pier."] = "Pegue o barco para a Ilha Theramore no píer mais distante.",
	-- ["Talonaxe's next task waits for a later {area:47} guide."] = "A próxima tarefa de Garra-de-acha fica para um guia posterior das {area:47}.",
	-- ["Talonaxe's next task waits for a later {zone:1425} guide."] = "A próxima tarefa de Garra-de-acha fica para um guia posterior das {zone:1425}.",
	-- ["The battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers."] = "O esqueleto danificado fica na beira do acampamento dos troggs da Abóbada de Pedra; {quest:739}, o assassino de Agmundo, anda entre os Quebraossos.",
	-- ["The first two cages stand together in the Witherbark village south of {npc:5634}; the third is in the next village to the east. Every Witherbark troll can drop a necklace.\nCareful: {npc:270772} (49) and his Hexed Larvae (45) keep to the huts of the western village, around 25,64: take the necklaces from the trolls outside."] = "As duas primeiras jaulas ficam juntas na aldeia Cascasseca ao sul de {npc:5634}; a terceira está na aldeia seguinte, a leste. Qualquer troll Cascasseca pode soltar um colar.\nCuidado: {npc:270772} (49) e suas Larvas Enfeitiçadas (45) ficam nas cabanas da aldeia oeste, por volta de 25,64: pegue os colares dos trolls de fora.",
	-- ["Witherbark villages"] = "Aldeias Cascasseca",
	-- ["grind on {npc:2725} at {area:339}, {zone:1418}"] = "farme {npc:2725} em {area:339}, {zone:1418}",
	-- ["{area:348} flight master"] = "Mestre de voo de {area:348}",
	-- ["{npc:1573}, the {object:32372}"] = "{npc:1573}, {object:32372}",
	-- ["{npc:2277} stands in {area:271}, by the inn."] = "{npc:2277} fica em {area:271}, junto à estalagem.",
	-- ["{npc:2616} stands on the docks where the boat lands."] = "{npc:2616} fica nas docas onde o barco atraca.",
	-- ["{npc:269577}'s {item:278404} lies in the middle of the Stonevault trogg camp, where {quest:739} walks."] = "O {item:278404} de {npc:269577} está no meio do acampamento dos troggs Cofrepétreo, onde {quest:739} anda.",
	-- ["{npc:2817}'s next quest pays no experience: skip it."] = "A próxima missão de {npc:2817} não dá experiência: pule.",
	-- ["{npc:2817}: Blue Pearls from Stranglethorn"] = "{npc:2817}: Pérolas Azuis da Selva do Espinhaço",
	-- ["{npc:2888} camps by himself in {area:1898}, south-east of the digsite."] = "{npc:2888} acampa sozinho em {area:1898}, a sudeste da escavação.",
	-- ["{npc:3980} preaches by the inn."] = "{npc:3980} prega junto à estalagem.",
	-- ["{npc:3980}, upstairs"] = "{npc:3980}, no andar de cima",
	-- ["{npc:4968}, on the top floor"] = "{npc:4968}, no último andar",
	-- ["{npc:5634} camps on the road east of {area:348}."] = "{npc:5634} acampa na estrada a leste de {area:348}.",
	-- ["{npc:5634}'s cocktail needs parts from Kalimdor: skip it."] = "O coquetel de {npc:5634} precisa de ingredientes de Kalimdor: pule.",
	-- ["{npc:5636}, beside the flight master at the top"] = "{npc:5636}, ao lado do mestre de voo, no alto",
	-- ["{npc:5636}, beside the flight master at the top; inside"] = "{npc:5636}, ao lado do mestre de voo, lá no topo; lá dentro",
	-- ["{npc:7744}: the last guide binds here, so this usually ticks at once; below ground"] = "{npc:7744}: o guia anterior vincula a Pedra de Regresso aqui, então isso costuma marcar na hora; no subterrâneo",
	-- ["{npc:7744}; below ground"] = "{npc:7744}; no subsolo",
	-- ["{npc:7884} keeps paying for necklaces: hand in any extras"] = "{npc:7884} continua pagando pelos colares: entregue os que sobrarem",
	-- ["{npc:7884}, inside"] = "{npc:7884}, lá dentro",
	-- ["{quest:1450}, inside"] = "{quest:1450}, lá dentro",
}
