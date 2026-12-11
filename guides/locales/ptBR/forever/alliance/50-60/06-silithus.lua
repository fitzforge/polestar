-- Portuguese (Brazil) (ptBR): the guide forever/alliance/50-60/06-silithus (forever/alliance/50-60/06-silithus.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1451} Silithus · {area:3425} Cenarion Hold
	["{zone:1451}: {area:3425}'s quests, to 60."] = "{zone:1451}: as missões de {area:3425}, até o 60.",

	-- Step 1: Innkeeper Vizzie
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook · {npc:11118} Innkeeper Vizzie
	["Back from {zone:2482} in {area:2255}: {npc:11118}'s mail went astray in the hills east of town, where the Ice Thistle yetis carry it off."] = "",

	-- Step 2: Everlook
	-- {quest:6606} A Little Luck · {npc:10307} Witch Doctor Mau'ari · {quest:969} Luck Be With You · {npc:11188} Evie Whirlbrew · {quest:92859} Shroud of the Winter Wilds
	["Take Harlo's {quest:6606} to {npc:10307} for {quest:969}, and {npc:11188}'s {quest:92859} before heading east and south."] = "",
	-- {npc:11188} Evie Whirlbrew
	["{npc:11188}: Chimaera Fur and Owl Feathers"] = "",

	-- Step 3: Missing Mail and Chimaera Fur
	-- {item:258323} Missing Mail
	["{item:258323} and Chimaera Fur"] = "",
	-- {item:258323} Missing Mail · {item:281241} Chillwind Chimaera Fur
	["East of Everlook: loot {item:258323} from the Ice Thistle yetis and {item:281241} from the chimaeras along the hills."] = "",

	-- Step 4: Pristine Yeti Horns
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Pristine Yeti Horns"] = "",
	-- {area:2255} Everlook
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn · Ice Thistle Matriarchs = {npc:7459} Ice Thistle Matriarch
	["Loot two Pristine Yeti Horns from the Ice Thistle Matriarchs and Patriarchs in the same hills east of {area:2255}."] = "",
	-- {item:12367} Pristine Yeti Horn
	-- plural, as words: Ice Thistle Matriarchs = {npc:7459} Ice Thistle Matriarch
	["{item:12367}, from Ice Thistle Matriarchs and Patriarchs"] = "",

	-- Step 5: Winterfall Village
	-- {area:2244} Winterfall Village · {npc:11556} Salfa · {npc:10738} High Chief Winterfall · {item:21383} Winterfall Spirit Beads
	["Clear {area:2244} just east of the yetis for {npc:11556} (55-58), working the western entrance away from {npc:10738}. Keep five {item:21383} if they drop for {npc:11556}."] = "",
	-- {npc:7439} Winterfall Shaman · {npc:10738} High Chief Winterfall
	["{npc:7439}, western entrance away from {npc:10738}"] = "",
	-- {item:21383} Winterfall Spirit Beads · {npc:11556} Salfa
	["{item:21383}, for {npc:11556}"] = "",

	-- Step 6: Jaron's Wagon
	-- {area:2244} Winterfall Village · {npc:10301} Jaron Stoneshaper · {area:2245} Mazthoril · {quest:4863} Enraged Wildkin · {item:12525} Jaron's Supplies · {item:12524} Blue-feathered Amulet
	["Ride south-east from {area:2244} to {npc:10301}'s wrecked wagon at {area:2245}: click the wagon to start {quest:4863}, loot {item:12525} beside it, and kill the owlbeasts (56-59) west of the ruins for the {item:12524}."] = "",
	-- {item:12524} Blue-feathered Amulet · {area:2245} Mazthoril
	["{item:12524}, from the owlbeasts west of {area:2245}"] = "",

	-- Step 7: Ranshalla
	-- {area:2245} Mazthoril · {npc:10300} Ranshalla
	["Just east of {area:2245}: find {npc:10300} by the campfire."] = "",

	-- Step 9: Escort Ranshalla
	-- {npc:10300} Ranshalla
	["Escort {npc:10300}"] = "",
	-- {npc:10300} Ranshalla · {area:2250} Owl Wing Thicket · {object:177404} Altar of Elune (no name in this language: may be words)
	["Escort {npc:10300} into {area:2250} to light the five braziers at the {object:177404}."] = "",
	-- {npc:10300} Ranshalla · {object:177404} Altar of Elune (no name in this language: may be words)
	["Escort {npc:10300} to the {object:177404}"] = "",

	-- Step 10: Frostwhisper Gorge and Darkwhisper Gorge
	-- {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge
	["{area:2249} and {area:2256}"] = "",
	-- {area:2245} Mazthoril · {area:2249} Frostwhisper Gorge · {item:12334} Frostmaul Shards · {area:2256} Darkwhisper Gorge · {quest:4842} Strange Sources
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["Ride south from {area:2245} to the lip of {area:2249} for four {item:12334}, then skirt the road south to {area:2256}'s mouth for {quest:4842}.\nCareful: Frostmaul Giants and Preservers (59-60, elite) patrol {area:2249} and Hederine demons (59-60, elite) hold {area:2256}: stay at the edge and turn back as soon as discovery ticks."] = "",
	-- {item:12334} Frostmaul Shards
	["{item:12334}, northern lip of the gorge"] = "",
	-- {area:2256} Darkwhisper Gorge
	["Discover {area:2256}"] = "",

	-- Step 11: Winterspring Owls
	-- plural, as words: Winterspring Owls = {npc:7455} Winterspring Owl
	["Winterspring Owls"] = "",
	-- {area:2255} Everlook
	-- plural, as words: Winterspring Owls = {npc:7455} Winterspring Owl · Winterspring Owl Feathers = {item:281242} Winterspring Owl Feather
	["On the way back into {area:2255}, kill the Winterspring Owls (54-56) just west of town for five Winterspring Owl Feathers."] = "",

	-- Step 12: Everlook hand-ins
	-- {area:2255} Everlook
	["{area:2255} hand-ins"] = "",

	-- Step 13: Umi Rumplesnicker
	-- {npc:10305} Umi Rumplesnicker
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Hand the Pristine Yeti Horns to {npc:10305}."] = "",
	-- {area:2255} Everlook · {area:976} Gadgetzan · {zone:1451} Silithus
	["Umi's third part (scaring goblins in {area:2255}, {area:976} and Un'Goro) sends you back to {area:2255} after {zone:1451} for one turn-in: skip it."] = "",

	-- Step 14: Starfall Village
	-- {npc:10301} Jaron Stoneshaper · {area:2253} Starfall Village
	["Ride west along the road to {npc:10301} in {area:2253}."] = "",

	-- Step 16: Donova Snowden: Mystery Goo
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:5085} Mystery Goo · {quest:5086} Toxic Horrors
	["Ride west along the road to {npc:9298}'s camp beside {area:2246} to hand in {quest:5085} and pick up {quest:5086}."] = "",
	-- {quest:5086} Toxic Horrors · {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["{quest:5086}: just south of {area:1769}'s {zone:1448} mouth"] = "",

	-- Step 18: Salfa
	-- {npc:11556} Salfa · {area:1769} Timbermaw Hold
	["Ride north to {npc:11556} outside {area:1769}'s tunnel."] = "",

	-- Step 19: Salfa: Beads
	-- {npc:11556} Salfa
	["{npc:11556}: Beads"] = "",

	-- Step 20: Toxic Horrors
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood · {area:1767} Irontree Woods · {quest:5086} Toxic Horrors
	-- plural, as words: Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	["Step through {area:1769} into {zone:1448} to the north-eastern tip of {area:1767}, just south of the tunnel.\nCareful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull."] = "",

	-- Step 21: Donova Snowden: Winterfall Runners
	-- {npc:9298} Donova Snowden · {quest:5087} Winterfall Runners
	["Step back through the tunnel to {npc:9298}: kill {quest:5087} along the road outside her camp and hand the crate straight back.\nCareful: Turning in {quest:5087} spawns three or four level 56-57 Winterfall ambushers: mount up or slip aside as they spawn."] = "",

	-- Step 22: Jadefire Run
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood · {area:2618} Jadefire Run · {npc:10648} Xavaric
	["Ride back through {area:1769} into {zone:1448} and south to {area:2618} for {npc:10648} (55) and his satyrs."] = "",

	-- Step 23: Shadow Hold: Rakaiah and A Final Blow
	-- {area:1770} Shadow Hold · {npc:9518} Rakaiah · {quest:5242} A Final Blow
	["{area:1770}: {npc:9518} and {quest:5242}"] = "",
	-- {area:1770} Shadow Hold · {npc:9518} Rakaiah · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan
	["Ride south into {area:1770}: kill {npc:9518} (56) beside Trey Lightforge's remains, then continue into the deepest chamber for {npc:9861} (52), {npc:9860} (54) and {npc:9517} (57). Clear nearby cultists first."] = "",
	-- {npc:9518} Rakaiah
	-- was: ["{npc:9518}, below ground"] = "{npc:9518}, no subterrâneo"
	["{npc:9518}, below ground"] = "",
	-- {npc:11020} Remains of Trey Lightforge
	-- was: ["{npc:11020}, below ground"] = "{npc:11020}, no subterrâneo"
	["{npc:11020}, below ground"] = "",
	-- {npc:9861} Moora
	-- was: ["{npc:9861}, below ground"] = "{npc:9861}, no subterrâneo"
	["{npc:9861}, below ground"] = "",
	-- {npc:9860} Salia
	-- was: ["{npc:9860}, below ground"] = "{npc:9860}, no subterrâneo"
	["{npc:9860}, below ground"] = "",
	-- {npc:9517} Shadow Lord Fel'dan
	-- was: ["{npc:9517}; below ground"] = "{npc:9517}; no subterrâneo"
	["{npc:9517}; below ground"] = "",

	-- Step 25: The Emerald Sanctuary
	-- {area:2479} Emerald Sanctuary
	-- was: ["The {area:2479}"] = "{area:2479}"
	["The {area:2479}"] = "",
	-- {area:2479} Emerald Sanctuary · {zone:1448} Felwood · {zone:1447} Azshara
	["Back to the {area:2479} to hand in {zone:1448}'s last quests before riding south-east into {zone:1447}."] = "",
	-- {npc:9116} Eridan Bluewind
	-- was: ["{npc:9116}, inside"] = "{npc:9116}, lá dentro"
	["{npc:9116}, inside"] = "",
	-- {npc:9116} Eridan Bluewind · {quest:4261} Ancient Spirit · {npc:3848} Kayneth Stillwind · {area:2358} Forest Song · {zone:1457} Darnassus · {area:2479} Emerald Sanctuary
	["{npc:9116}'s follow-up chain (Felbound Ancients, and his next task, {quest:4261}, escorting Arei to {npc:3848} at {area:2358}) sends you back to {zone:1457} and {area:2479}: skip it."] = "",

	-- Step 26: Into Azshara: Talrendis Point
	-- {zone:1447} Azshara · {area:3137} Talrendis Point
	["Into {zone:1447}: {area:3137}"] = "",
	-- {zone:1448} Felwood · {zone:1440} Ashenvale · {area:3137} Talrendis Point · {zone:1447} Azshara
	["Ride south out of {zone:1448} into {zone:1440} and east along the road to {area:3137} in {zone:1447}."] = "",

	-- Step 27: Ekkal: Report to Rageroar
	-- {area:1225} Ursolan · {npc:235903} Ekkal · {quest:86752} Report to Rageroar
	["On the road north-east toward {area:1225}, stop by {npc:235903} to pick up {quest:86752}."] = "",

	-- Step 28: Ursolan
	-- {area:1225} Ursolan · {quest:86799} Encroaching Corruption · {npc:235909} Furze · {npc:235906} Elder Bramblesnap
	["Ride north-east up the road to the furbolg camp at {area:1225}: take {quest:86799} from {npc:235909} and speak with {npc:235906} just north-west of him."] = "",
	-- {npc:235906} Elder Bramblesnap · {object:506307} Legashi Cauldron (no name in this language: may be words)
	["{npc:235906}: {object:506307} to the east"] = "",

	-- Step 29: Gatekeeper Rageroar
	-- {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["{npc:236573}, beside {npc:235906}"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["{npc:236573}: {npc:236770} at {area:16234}"] = "",

	-- Step 30: Legashi Encampment
	-- {object:506307} Legashi Cauldron (no name in this language: may be words) · {item:235470} Satyrweed · {item:235471} Fel Mote
	["Ride east to the {object:506307} in the satyr camp: kill nearby Legashi satyrs (51-54) for the Firewater Recipe, then gather five {item:235470} and a {item:235471} right around the camp."] = "",
	-- {quest:86927} Running Firewater · {npc:235906} Elder Bramblesnap · {area:1225} Ursolan
	["{quest:86927}: back to {npc:235906} at {area:1225}"] = "",

	-- Step 31: Korsa: Legashi Stronghold
	-- {npc:236770} Korsa · {area:16234} Legashi Stronghold · {quest:86777} Master Feardred · {quest:86792} Thinning Their Forces
	["Step east to {npc:236770} outside {area:16234} for {quest:86777} (53) and {quest:86792} (53-54)."] = "",

	-- Step 32: Elder Bramblesnap: Tincture and Panacea
	-- {npc:235906} Elder Bramblesnap
	["{npc:235906}: Tincture and Panacea"] = "",
	-- {npc:235906} Elder Bramblesnap · {area:1225} Ursolan · {npc:235909} Furze
	["Ride west back to {npc:235906} at {area:1225}: test his tincture on three weakened beasts right beside camp, then deliver the panacea to {npc:235909}."] = "",

	-- Step 33: Saria Fairmoon
	-- {npc:239831} Saria Fairmoon · {area:1228} Shattered Strand · {quest:89038} A Monumental Task
	["Ride south to {npc:239831} overlooking the {area:1228} for {quest:89038}."] = "",
	-- {npc:239831} Saria Fairmoon · {item:238517} Mark of the Queen · {area:1232} Ravencrest Monument
	["{npc:239831}: {item:238517} at {area:1232}"] = "",

	-- Step 34: Ravencrest Monument
	-- {area:1232} Ravencrest Monument · {npc:239822} Commander Truesong · {item:238517} Mark of the Queen
	-- plural, as words: Spitelash Battlemasters = {npc:7885} Spitelash Battlemaster
	["Ride south-east to the ruins of {area:1232}: slay five Spitelash Battlemasters (53-54) and five Enchantresses (54-55), nullify the three Naga Power Stones with {npc:239822}'s ward, and loot the {item:238517}."] = "",

	-- Step 35: Saria Fairmoon: Your Final Reward
	-- {npc:239831} Saria Fairmoon · {quest:89053} Your Final Reward · {npc:239822} Commander Truesong
	["Ride back north-west to {npc:239831}: she springs an ambush on {quest:89053}, then loot her knapsack beside camp for {npc:239822}."] = "",

	-- Step 36: Talrendis Point
	-- {npc:239822} Commander Truesong · {area:3137} Talrendis Point · {area:976} Gadgetzan · {zone:1446} Tanaris
	["Ride west back to {npc:239822} at {area:3137}, then fly south to {area:976} in {zone:1446}."] = "",

	-- Step 38: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	-- was: ["Fly to {area:976}"] = "Voar para {area:976}"
	["Fly to {area:976}"] = "",
	-- {area:3137} Talrendis Point · {area:976} Gadgetzan · {zone:1446} Tanaris
	["Fly south from {area:3137} to {area:976} in {zone:1446}."] = "",

	-- Step 39: Aquementas
	-- {area:976} Gadgetzan · {quest:4005} Aquementas
	["Ride south-east from {area:976} to the stone circle in the desert to summon {quest:4005} (54)."] = "",

	-- Step 40: The Bait for Lar'korwi
	-- {zone:1446} Tanaris · {zone:1449} Un'Goro Crater · {npc:9684} Lar'korwi
	["Ride west from {zone:1446} down the ramp into {zone:1449} and north to {npc:9684}'s lair (56) in the eastern jungle to draw him out and claim his head."] = "",

	-- Step 41: The Mighty U'cha
	-- {area:1943} Ironstone Plateau · {npc:9622} U'cha · {npc:9619} Torwa Pathfinder
	["Ride north-west to {area:1943}'s deepest cave for {npc:9622} (55), then hand his pelt to {npc:9619} by the ramp."] = "",
	["Below ground"] = "No subterrâneo",

	-- Step 43: Marshal's Refuge: Linken's Adventure
	-- {area:541} Marshal's Refuge · {quest:4005} Aquementas · {npc:9117} J.D. Collie · {npc:8737} Linken · {zone:1451} Silithus
	["Ride north-west to {area:541} and hand in {quest:4005} to {npc:9117} in the cave behind {npc:8737}, then ride straight west into {zone:1451}."] = "",
	-- {npc:9117} J.D. Collie
	-- was: ["{npc:9117}, below ground"] = "{npc:9117}, no subterrâneo"
	["{npc:9117}, below ground"] = "",

	-- Step 45: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "Voe para {area:541}",
	-- {area:541} Marshal's Refuge · {zone:1449} Un'Goro Crater · {zone:1451} Silithus
	["Fly to {area:541} in {zone:1449}, the way into {zone:1451}."] = "",
	["Maethrya, the Alliance flight master"] = "",

	-- Step 46: Into Silithus
	-- {zone:1451} Silithus
	["Into {zone:1451}"] = "Rumo a {zone:1451}",
	-- {area:541} Marshal's Refuge · {zone:1451} Silithus
	["Ride west from {area:541} to the crater's north-western pass into {zone:1451}."] = "",

	-- Step 47: Layo Starstrike
	-- {npc:13220} Layo Starstrike · {area:3077} Valor's Rest
	["{npc:13220} stands at {area:3077}, where the pass comes out."] = "",

	-- Step 50: Cenarion Hold
	-- {area:3425} Cenarion Hold · {npc:15189} Beetix Ficklespragg
	["Ride on west to {area:3425}. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Siga adiante para oeste até {area:3425}. {npc:15189} fica no andar de cima do prédio dele: suba por dentro, a seta não diferencia os andares.",
	-- {npc:15183} Geologist Larksbane
	["{npc:15183}: the tablet fragments come from the Twilight dig"] = "{npc:15183}: os fragmentos de tábua vêm da escavação do Crepúsculo",
	-- {npc:15306} Bor Wildmane
	["{npc:15306}: his Twilight texts come from the dig"] = "",

	-- Step 51: Silithus: kill these as you meet them
	-- {zone:1451} Silithus
	["{zone:1451}: kill these as you meet them"] = "{zone:1451}: vá matando estes pelo caminho",
	-- {npc:15185} Brood of Nozdormu · {area:2300} Caverns of Time
	-- plural, as words: Dredge Strikers = {npc:11740} Dredge Striker · Stonelash Scorpids = {npc:11735} Stonelash Scorpid · Sand Skitterers = {npc:11738} Sand Skitterer
	["Dredge Strikers dig in the dunes north-west of the hold; Stonelash Scorpids and Sand Skitterers roam all around.\nCareful: {npc:15185} (62, elite) guard the {area:2300}'s mouth in the south-west, around 21,82: stay out of there."] = "",

	-- Step 52: Cenarion Hold
	-- {area:3425} Cenarion Hold · {npc:15189} Beetix Ficklespragg
	["Back to {area:3425}. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "",
	-- {npc:15189} Beetix Ficklespragg
	["{npc:15189}, upstairs"] = "{npc:15189}, no andar de cima",

	-- Step 53: Silithus: kill these as you meet them
	-- plural, as words: Dredge Crushers = {npc:11741} Dredge Crusher · Stonelash Pincers = {npc:11736} Stonelash Pincer · Rock Stalkers = {npc:11739} Rock Stalker
	["From the hold, west into the sands: Dredge Crushers dig there; Stonelash Pincers, Flayers and Rock Stalkers hunt the same sands."] = "Do forte, siga para o oeste pelas areias: os Dragasmagas cavam ali; Tenazes Petraçoites, Esfoladores e Espreitadoras de Rocha caçam nas mesmas areias.",
	-- {npc:11741} Dredge Crusher
	["{npc:11741} walks around here: look inside the circle on the map"] = "{npc:11741} anda por aqui: procure dentro do círculo no mapa",

	-- Step 54: Cenarion Hold
	-- {npc:15189} Beetix Ficklespragg
	["{npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15189} fica no andar de cima do prédio dele: suba por dentro, a seta não diferencia os andares.",
	-- {npc:15190} Noggle Ficklespragg · {npc:15189} Beetix Ficklespragg
	["{npc:15190}, upstairs beside {npc:15189}"] = "{npc:15190}, no andar de cima, ao lado de {npc:15189}",
	-- {npc:15181} Commander Mar'alith
	["{npc:15181} (from level 58): Bronzebeard's Encampment comes later, on the way south"] = "",

	-- Step 55: Hive'Ashi: kill these as you meet them
	-- {area:2742} Hive'Ashi
	["{area:2742}: kill these as you meet them"] = "{area:2742}: vá matando estes pelo caminho",
	-- {item:20404} Encrypted Twilight Text · {npc:15306} Bor Wildmane · {npc:15194} Hermit Ortell · {area:2742} Hive'Ashi · {quest:8308} Brann Bronzebeard's Lost Letter
	-- plural, as words: Dust Stormers = {npc:11744} Dust Stormer · Desert Rumblers = {npc:11746} Desert Rumbler · Twilight Avengers = {npc:11880} Twilight Avenger · Twilight Flamereavers = {npc:15201} Twilight Flamereaver
	-- was: ["The Twilight's Hammer dig fills the north-west corner: tablet fragments lie on the ground and the Dust Stormers and Desert Rumblers carry them too. Every cultist can drop an {item:20404}: keep twenty, ten for {npc:15306} and ten for {npc:15194} later.\nCareful: take the texts from the Twilight Avengers and Geolords; leave the Twilight Flamereavers (60) and stay out of the hive's mouth, where the {area:2742} elites (59-60) wait."] = "A escavação do Martelo do Crepúsculo ocupa o canto noroeste: há fragmentos de tábua no chão, e as Tempestades de Poeira e os Estrondores do Deserto também os carregam. Todo sectário pode deixar cair um {item:20404}: guarde vinte, dez para {npc:15306} e dez para {npc:15194} depois.\nCuidado: pegue os textos dos Vingadores do Crepúsculo e dos Geolordes; deixe os Latroflamas do Crepúsculo (60) em paz e fique longe da entrada da colmeia, onde esperam os Elites de {area:2742} (59-60)."
	["The Twilight's Hammer dig fills the north-west corner: tablet fragments lie on the ground and the Dust Stormers and Desert Rumblers carry them too. Every cultist can drop an {item:20404}: keep twenty, ten for {npc:15306} and ten for {npc:15194} later.\nCareful: take the texts from the Twilight Avengers and Geolords; leave the Twilight Flamereavers (60) and stay out of the hive's mouth, where the {area:2742} elites (59-60) wait.\nThe {area:2742} silithids sometimes drop {quest:8308}: keep it for Bronzebeard's Encampment in the south."] = "",
	["Twilight's Hammer cultists"] = "Sectários do Martelo do Crepúsculo",
	-- plural, as words: Twilight Tablet Fragments = {item:20378} Twilight Tablet Fragment
	["Twilight Tablet Fragments"] = "Fragmentos de Tabuleta do Crepúsculo",
	-- {quest:8323} True Believers
	["Ten more for {quest:8323}"] = "Mais dez para {quest:8323}",

	-- Step 57: Southwind Village
	["The tortured druids and sentinels haunt the ruined village east of the hold."] = "",

	-- Step 58: Layo Starstrike
	-- {npc:13220} Layo Starstrike · {area:3077} Valor's Rest
	["Ride north-east to {npc:13220} at {area:3077}."] = "",

	-- Step 59: The Hive'Ashi tower
	-- {area:2742} Hive'Ashi
	["The {area:2742} tower"] = "A torre de {area:2742}",
	-- {area:2742} Hive'Ashi · {area:2738} Southwind Village
	["Ride back south-west to the {area:2742} tower in {area:2738}; climb it and kill the ambushers that rise for the encrusted object."] = "Volte para o sudoeste até a torre de {area:2742} em {area:2738}; suba nela e mate os emboscadores que surgem pelo objeto incrustado.",

	-- Step 60: Layo Starstrike
	-- {quest:6844} Umber, Archivist · {area:2361} Nighthaven · {area:493} Moonglade
	["{quest:6844}: for {area:2361}, {area:493} at the end of this guide"] = "",

	-- Step 61: Hermit Ortell
	-- {area:2738} Southwind Village
	["The hermit hides among the rocks south-east of {area:2738}."] = "O eremita se esconde entre as rochas a sudeste de {area:2738}.",

	-- Step 62: Bronzebeard's Encampment
	["Bronzebeard's Encampment"] = "Acampamento Barbabronze",
	-- {npc:15171} Frankal Stonebridge · {npc:15170} Rutgar Glyphshaper · {npc:15190} Noggle Ficklespragg
	["Ride south-west to the dwarves' camp near the southern mountains and question {npc:15171} and {npc:15170}. {npc:15190}'s satchel lies in the sand south-east of the camp, where Deathclasp, an elite scorpid, patrols: grab it while he is away."] = "Siga para o sudoeste até o acampamento dos anões perto das montanhas do sul e interrogue {npc:15171} e {npc:15170}. A Algibeira do {npc:15190} está na areia a sudeste do acampamento, onde Agarramata, um escorpídeo de elite, patrulha: pegue-a enquanto ele estiver longe.",

	-- Step 63: Brann Bronzebeard's Lost Letter
	-- {area:2742} Hive'Ashi · {npc:15170} Rutgar Glyphshaper
	["From a {area:2742} silithid: for {npc:15170} at Bronzebeard's Encampment"] = "",

	-- Step 65: The Twilight Post
	-- {area:3098} Twilight Post
	["The {area:3098}"] = "{area:3098}",
	-- {npc:11803} Twilight Keeper Exeter
	-- was: ["Careful: the Twilight Keepers are level 60, a level or two over you: clear the cultists around each one first and fight the keeper at full health.\n{npc:11803} holds the cultists' camp in the far south-west."] = "Cuidado: os Guardiões do Crepúsculo são nível 60, um ou dois níveis acima de você: limpe os sectários em volta de cada um primeiro e enfrente o guardião com a vida cheia.\n{npc:11803} ocupa o acampamento dos sectários no extremo sudoeste."
	["Careful: the Twilight Keepers are level 60: clear the cultists around each one first and fight the keeper at full health.\n{npc:11803} holds the cultists' camp in the far south-west."] = "",

	-- Step 66: Twilight Keeper Mayna
	["Ride north along the west side to Mayna's small camp.\nCareful: Mayna is level 60: clear her camp first and fight her at full health."] = "Siga para o norte pelo lado oeste até o pequeno acampamento de Mayna.\nCuidado: Mayna é nível 60: limpe o acampamento dela primeiro e enfrente-a com a vida cheia.",

	-- Step 67: Twilight Keeper Havunth
	-- {area:3425} Cenarion Hold
	["Havunth's camp sits just west of {area:3425}.\nCareful: Havunth is level 60: clear his camp first and fight him at full health."] = "O acampamento de Havunth fica logo a oeste de {area:3425}.\nCuidado: Havunth é nível 60: limpe o acampamento dele primeiro e enfrente-o com a vida cheia.",

	-- Step 68: Hermit Ortell
	["Ride back south-east to the hermit."] = "Volte para o sudeste até o eremita.",
	["Hand him the ten texts you kept"] = "Entregue a ele os dez textos que você guardou",

	-- Step 69: Cenarion Hold
	-- {npc:15190} Noggle Ficklespragg
	["{npc:15190} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15190} fica no andar de cima do prédio dele: suba por dentro, a seta não diferencia os andares.",

	-- Step 70: Fly to Moonglade
	-- {area:493} Moonglade
	["Fly to {area:493}"] = "",
	-- {area:3425} Cenarion Hold · {area:493} Moonglade · {zone:1457} Darnassus
	["Fly north from {area:3425} to {area:493}, then hop to {zone:1457} for your final deliveries to hit 60."] = "",

	-- Step 71: Nighthaven
	-- {npc:11939} Umber · {area:2361} Nighthaven · {npc:11801} Rabine Saturna
	["{npc:11939} stands near the south side of {area:2361} and {npc:11801} stands in the village to the east."] = "",

	-- Step 72: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	-- was: ["Fly to {area:702}"] = "Voe para {area:702}"
	["Fly to {area:702}"] = "",

	-- Step 73: Erelas Ambersky
	-- {quest:4902} Wildkin of Elune · {npc:3516} Arch Druid Fandral Staghelm · {zone:1457} Darnassus
	["{quest:4902}: for {npc:3516} in {zone:1457}"] = "",

	-- Step 76: Arch Druid Fandral Staghelm
	-- {npc:3516} Arch Druid Fandral Staghelm
	["{npc:3516}, upstairs"] = "",

	-- Step 78: Mathrengyl Bearwalker
	-- {npc:4217} Mathrengyl Bearwalker
	["{npc:4217}, upstairs"] = "",

	-- Step 79: Level 60
	["Level 60"] = "Nível 60",
	-- {area:3425} Cenarion Hold · {area:2057} Scholomance · {area:2279} Stratholme · {area:3197} Chillwind Camp · {area:2268} Light's Hope Chapel · {zone:1451} Silithus
	-- plural, as words: Twilight Avengers = {npc:11880} Twilight Avenger · Stonelash Flayers = {npc:11737} Stonelash Flayer · Rock Stalkers = {npc:11739} Rock Stalker
	["{area:3425}'s last hand-ins can leave a player who followed only this route short of 60 (up to about a level for the slowest; most players less).\nWith a group: run the {area:2057} dungeon or the {area:2279} dungeon, in the Plaguelands by {area:3197} and {area:2268}.\nAlone: the Twilight's Hammer camps of {zone:1451}'s north-west (Twilight Avengers 57-59 and Geolords 58-60; leave the Flamereavers, 60) and the Stonelash Flayers and Rock Stalkers (57-59) around {area:3425} are at your level. {area:3425}'s repeatable quests open only at 60."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Andorhal"] = "Ruínas de Andorhal",
	-- ["Angerclaw bears and Felpaw wolves"] = "Ursos Garraivosos e Lobos Patavil",
	-- ["Araj is elite: grouping up is advised."] = "Araj, o Evocador, é elite: recomenda-se formar um grupo.",
	-- ["Back into {area:1770}: {npc:9861} and {npc:9860} guard {npc:9517} in its deepest chamber."] = "De volta a {area:1770}: {npc:9861} e {npc:9860} protegem {npc:9517} na câmara mais profunda.",
	-- ["Back into {area:1770}: {npc:9861} and {npc:9860} guard {npc:9517} in its deepest chamber. The succubus {npc:9518} waits on the way, with Trey Lightforge's remains beside her.\nCareful: The three bosses fight as a group. Kill the nearby mobs first so you don't pull extra enemies."] = "De volta a {area:1770}: {npc:9861} e {npc:9860} guardam {npc:9517} na câmara mais funda. A súcubo {npc:9518} espera no caminho, com os restos mortais de Trey Forjaleve ao lado dela.\nCuidado: os três chefes lutam juntos. Mate os monstros por perto antes para não puxar inimigo a mais.",
	-- ["Boat to {area:150}"] = "Navio para {area:150}",
	-- ["Careful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull."] = "Cuidado: Andarilhos Ancestrais de Ferrárbol, elites de nível 59, ficam entre os {quest:5086}: pegue os Horrores na ponta nordeste do acampamento (por volta de 50.6,22.4), um de cada vez, e procure um andarilho antes de cada puxada.",
	-- ["Careful: the Twilight Keepers are level 60, a level or two over you: clear the cultists around each one first and fight the keeper at full health.\n{npc:11803} holds the cultists' camp in the far south-west."] = "Cuidado: os Guardiões do Crepúsculo são nível 60, um ou dois níveis acima de você: limpe os sectários em volta de cada um primeiro e enfrente o guardião com a vida cheia.\n{npc:11803} ocupa o acampamento dos sectários no extremo sudoeste.",
	-- ["Climb the hill west of {area:190} to look down on the town.\nCareful: Sentinels posted at the gate can detect stealthed players. Additional sentinels are found within the town, and an elite walks a patrol route nearby."] = "Suba o morro a oeste de {area:190} para olhar a cidade lá de cima.\nCuidado: as sentinelas do portão detectam jogadores furtivos. Há mais sentinelas dentro da cidade, e um elite faz patrulha ali perto.",
	-- ["Climb {area:537} in the middle of the crater and use the {item:14644} by the lava lake at the top, with two Thorium Bars in your bags. Fill {npc:9616}'s Empty Pure Sample Jars on the Primal Oozes in the pools around the ridge."] = "Suba {area:537}, no meio da cratera, e use o {item:14644} junto ao lago de lava no topo, com duas Barras de Tório nas bolsas. Encha as Jarras de Amostra Pura Vazias de {npc:9616} nas Gosmas Primevas das poças ao redor da serra.",
	-- ["Cross the river east of {npc:1855} into {area:2627}. The Terrordale Spirits haunt the woods there."] = "Atravesse o rio a leste de {npc:1855} até {area:2627}. Os Espíritos da Várzea do Medo assombram o bosque ali.",
	-- ["Cross the river east of {npc:1855} into {area:2627}. The Terrordale Spirits haunt the woods there. Or, with a group, run the {area:2057} dungeon or the {area:2279} dungeon instead."] = "Atravesse o rio a leste de {npc:1855} até {area:2627}. Os Espíritos da Várzea do Medo assombram os bosques de lá. Ou, com um grupo, faça a masmorra {area:2057} ou a masmorra {area:2279}.",
	-- ["Cross the river east of {npc:1855}'s hut into {area:2627}: {npc:11140} stands by Augustus' ruined hut."] = "Atravesse o rio a leste da cabana de {npc:1855} até {area:2627}: {npc:11140} fica junto à cabana em ruínas de Augustus.",
	-- ["Dredge Crushers roam the dunes between {area:2743} and {area:3425}, on your way back. {npc:15181} only offers {quest:8304} from level 58."] = "Os Dragasmagas vagueiam pelas dunas entre {area:2743} e {area:3425}, no caminho de volta. {npc:15181} só oferece {quest:8304} a partir do nível 58.",
	-- ["Flint's next task goes to {zone:1453}: you are level 60 now, skip it."] = "A próxima tarefa de Flint vai para {zone:1453}: você já está no nível 60, pule-a.",
	-- ["Fly from {area:541} to {area:392}."] = "Voe de {area:541} para {area:392}.",
	-- ["Fly to {area:150}"] = "Voe para {area:150}",
	-- ["Fly to {area:1537}"] = "Voe para {area:1537}",
	-- ["Fly to {area:2255}"] = "Voe para {area:2255}",
	-- ["Fly to {area:271}"] = "Voar para {area:271}",
	-- ["Fly to {area:3137}"] = "Voe para {area:3137}",
	-- ["Fly to {area:3137} in {area:16} and ride west along the road to {area:2358}, just over the {zone:1440} border."] = "Voe para {area:3137} em {area:16} e siga para o oeste pela estrada até {area:2358}, logo depois da fronteira de {zone:1440}.",
	-- ["Fly to {area:3137} in {zone:1447} and ride west along the road to {area:2358}, just over the {zone:1440} border."] = "Voe para {area:3137} em {zone:1447} e siga para o oeste pela estrada até {area:2358}, logo depois da fronteira de {zone:1440}.",
	-- ["Fly to {area:3425}"] = "Voe para {area:3425}",
	-- ["Fly to {area:442}"] = "Voe para {area:442}",
	-- ["Fly to {area:702}"] = "Voe para {area:702}",
	-- ["Fly to {area:976}"] = "Voar para {area:976}",
	-- ["Fly to {area:976}."] = "Voe para {area:976}.",
	-- ["Fly to {area:976}. Buy two Thorium Bars at the Auction House here for {quest:5801}."] = "Voe para {area:976}. Compre duas Barras de Tório na Casa de Leilões daqui para {quest:5801}.",
	-- ["Fly to {zone:1453}"] = "Voe para {zone:1453}",
	-- ["Follow the road north to {area:1767}. The Irontree Stompers carry the heart; finish the claws on the Angerclaw Grizzlies and Felpaw Ravagers of the north.\nCareful: Ancient Irontree Walkers, level 59 elites, stand among the treants in the middle of {area:1767}: take the Stompers on the north side (about 48,21)."] = "Siga a estrada para o norte até {area:1767}. Os Pisoteadores de Ferrárbol carregam o coração; termine as garras nos Ursos-cinzentos Garraivosos e nos Assoladores Patavil do norte.\nCuidado: Andarilhos Ancestrais de Ferrárbol, elites de nível 59, ficam entre os arvorecidos no meio de {area:1767}: pegue os Pisoteadores no lado norte (por volta de 48,21).",
	-- ["Follow the road south-west out of the pass to {area:3425}."] = "Siga a estrada para o sudoeste, saindo do desfiladeiro, até {area:3425}.",
	-- ["Follow {npc:9298}'s directions to the mouth of {area:2256}, past the Frostmaul giants: pass them one at a time."] = "Siga as instruções de {npc:9298} até a entrada do {area:2256}, passando pelos gigantes Friomalho: passe por eles um de cada vez.",
	-- ["For {npc:10778}: keep it"] = "Para {npc:10778}: guarde-a",
	-- ["For {npc:11053} at {area:3197}, at the end of this guide"] = "Para a {npc:11053} em {area:3197}, no fim deste Guia",
	-- ["From {area:3137} ride into {zone:1448}: the {area:2479} is the druids' camp on the road just past the {zone:1440} border."] = "De {area:3137}, siga para {zone:1448}: {area:2479} é o acampamento dos druidas na estrada, logo depois da divisa com {zone:1440}.",
	-- ["Go back down to {area:702}, take the boat to {area:442} and the boat on to {area:17203}. Bring sixty Silk, sixty Mageweave and sixty {item:14047} for {npc:14722}: buy what you lack at the Auction House."] = "Desça de volta até {area:702}, pegue o barco para {area:442} e depois o barco até {area:17203}. Leve sessenta Sedas, sessenta Magitramas e sessenta {item:14047} para {npc:14722}: compre o que faltar na Casa de Leilões.",
	-- ["Grind to 58"] = "Upe até o 58",
	-- ["Grind to 59"] = "Upe até o 59",
	-- ["Grind to 60"] = "Upe até o 60",
	-- ["Havunth's camp sits just west of {area:3425}."] = "O acampamento do Guardião do Crepúsculo Havunth fica logo a oeste de {area:3425}.",
	-- ["Hearth to {area:1519} and train your level 60 spells. This is the end of the leveling route: look at the reputation and dungeon guides next."] = "Regresse para {area:1519} e treine seus feitiços de nível 60. Este é o fim da rota de evolução: veja depois os guias de reputação e de masmorras.",
	-- ["Inside"] = "Lá dentro",
	-- ["Irontree Stompers"] = "Pisoteadores de Ferrárbol",
	-- ["Its jars are filled on the Un'Goro visit"] = "As jarras dela são enchidas na visita à Cratera Un'Goro",
	-- ["Keep the {item:11169}, the claws and the heart he hands back"] = "Guarde o {item:11169}, as garras e o coração que ele devolve",
	-- ["Keep west on the road to {npc:9298}'s camp beside the hot springs."] = "Continue para o oeste pela estrada até o acampamento de {npc:9298}, ao lado das fontes termais.",
	-- ["Lead her out of {area:1770} and keep her alive until she is outside the cave: clear the way back first."] = "Leve-a para fora de {area:1770} e mantenha-a viva até ela estar fora da caverna: limpe antes o caminho de volta.",
	-- ["Learn the flight path in {area:2361}."] = "Aprenda a rota de voo em {area:2361}.",
	-- ["Level 59.85"] = "Nível 59.85",
	-- ["Lots of flying between zones"] = "Muito voo entre zonas",
	-- ["Pick up the supplies around the wagon and take {npc:10301}'s amulet back from the owlbeasts nearby."] = "Pegue os suprimentos em volta da carroça e tome de volta o amuleto de {npc:10301} dos corujursos próximos.",
	-- ["Portal to {zone:1438}"] = "Portal para {zone:1438}",
	-- ["Radley and Durgen"] = "Eiras e Durgen",
	-- ["Ride back east past {area:2255} and south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "Volte para leste, passando por {area:2255}, e desça o vale para sudeste até o caixote danificado de {npc:10301} na neve, em {area:2245}, com a carroça destruída dele logo a leste.",
	-- ["Ride back north to {area:2255} and west along the road to the night elf village."] = "Volte para o norte até {area:2255} e siga para o oeste pela estrada até a aldeia dos elfos noturnos.",
	-- ["Ride back south along the road to the Sanctuary."] = "Volte para o sul pela estrada até o Santuário.",
	-- ["Ride back south-west to {area:3197}."] = "Volte para o sudoeste até {area:3197}.",
	-- ["Ride back to {area:3137} and fly to {area:2255}."] = "Volte para {area:3137} e voe para {area:2255}.",
	-- ["Ride east into the hills. Use the {item:11169} to summon {quest:4005}, then defeat him for the totem."] = "Siga para o leste até as colinas. Use o {item:11169} para invocar {quest:4005} e derrote-o para obter o totem.",
	-- ["Ride east to the ruins of {area:2738}. The {object:179565} lies among the ruined buildings, watched by Tortured Sentinels."] = "Siga para o leste até as ruínas de {area:2738}. {object:179565} está entre os edifícios em ruínas, vigiado por Sentinelas Torturadas.",
	-- ["Ride north along the west side to Mayna's small camp."] = "Siga para o norte pelo lado oeste até o pequeno acampamento da Tutora do Crepúsculo Mayna.",
	-- ["Ride north out of {area:415} into {zone:1448} to the druids' camp on the road just past the border."] = "Siga para o norte saindo de {area:415} até {zone:1448}, até o acampamento dos druidas na estrada, logo depois da fronteira.",
	-- ["Ride north to the Deadwood furbolgs' village by the {area:1769} cave mouth."] = "Siga para o norte até a aldeia dos furbolgs de Lenha Morta, perto da entrada da caverna de {area:1769}.",
	-- ["Ride north to the {area:2277}'s north-eastern edge.\nCareful: The trolls along the path to {area:2273} are level 57-59. They run away at low health and call for help, so they often bring adds with them."] = "Cavalgue para o norte até a borda nordeste de {area:2277}.\nCuidado: os trolls do caminho até {area:2273} são nível 57-59. Fogem com pouca vida e chamam ajuda, então costumam trazer reforço.",
	-- ["Ride north to {area:541}. Use {npc:10980} beside {npc:10977}."] = "Siga para o norte até {area:541}. Use {npc:10980} ao lado de {npc:10977}.",
	-- ["Ride north up the road to the lumber mill and set the termite barrel down in the middle of it."] = "Siga a estrada para o norte até a serraria e coloque o barril de cupins no meio dela.",
	-- ["Ride north up the valley, past {area:2255}, to {area:2253}."] = "Siga para o norte pelo vale, passando por {area:2255}, até {area:2253}.",
	-- ["Ride north-west up the road to {area:2253}."] = "Siga para noroeste pela estrada até {area:2253}.",
	-- ["Ride south out of {zone:1448} toward {area:3137}: {npc:3848}'s camp at {area:2358} is just over the {zone:1440} border, on the way."] = "Cavalgue para o sul, saindo de {zone:1448} rumo a {area:3137}: o acampamento de {npc:3848} em {area:2358} fica logo depois da divisa de {zone:1440}, no caminho.",
	-- ["Ride south to the {area:2260}, the farm north-west of {area:2262}. The three agents' remains are bone outlines on the ground: one by the road south of the farm, one on the hill east of the house, one on the mound in front of it. Coming close enough to see the Blightcaller in front of the house completes the scouting.\nCareful: {npc:11878} (level 62 elite) and his elite hounds stand in front of the house: take the remains on the mound from the side and do not pull him. You don't have to fight him."] = "Cavalgue para o sul até {area:2260}, a fazenda a noroeste de {area:2262}. Os restos dos três agentes são contornos de ossos no chão: um junto à estrada ao sul da fazenda, um na colina a leste da casa, um no montículo na frente dela. Chegar perto o bastante para ver o Arauto da Praga na frente da casa completa o reconhecimento.\nCuidado: {npc:11878} (elite de nível 62) e seus cães de elite ficam na frente da casa: pegue os restos do montículo pelo lado e não o puxe. Você não precisa lutar contra ele.",
	-- ["Ride south to {area:2250}. Protect {npc:10300} while she lights the torches on the way to the {object:177404}."] = "Siga para o sul até {area:2250}. Proteja {npc:10300} enquanto ela acende as tochas a caminho de {object:177404}.",
	-- ["Ride south-east from the lake to the chapel."] = "Cavalgue para sudeste, do lago até a capela.",
	-- ["Ride south-east to {area:201}: {npc:11078} guards the cauldron, and {item:12955} lies east of the barn."] = "Siga para o sudeste até {area:201}: {npc:11078} guarda o caldeirão, e o {item:12955} fica a leste do celeiro.",
	-- ["Ride south-west to the {area:2261}. The mound of dirt lies inside. {npc:11886} is elite: grouping up is advised.\nCareful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "Cavalgue para sudoeste até {area:2261}. O monturo de terra fica lá dentro. {npc:11886} é elite: melhor ir em grupo.\nCuidado: uns quatro capangas não elite vêm com o Mercutio. Eles caminham até o túmulo em vez de aparecer ali na hora.",
	-- ["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "Siga para o sudoeste até o acampamento de {npc:7771} em {area:1938}.",
	-- ["Ride west along the crater's northern wall to the pass in the north-west corner that climbs into {zone:1451}."] = "Siga para o oeste ao longo da parede norte da cratera até o desfiladeiro no canto noroeste, que sobe para {zone:1451}.",
	-- ["Running {area:2057} ({area:2298}, south-east {area:28}) or {area:2279} instead of grinding gets you there faster in a group. Skip this step to grind solo."] = "Fazer {area:2057} ({area:2298}, sudeste de {area:28}) ou {area:2279} em vez de farmar leva você lá mais rápido em grupo. Pule esta etapa para farmar sozinho.",
	-- ["Running {area:2057} ({area:2298}, south-east {zone:1422}) or {area:2279} instead of grinding gets you there faster in a group. Skip this step to grind solo."] = "Fazer {area:2057} ({area:2298}, sudeste de {zone:1422}) ou {area:2279} em vez de farmar leva você lá mais rápido em grupo. Pule esta etapa para farmar sozinho.",
	-- ["Running {area:2577} in {zone:1444} instead of grinding gets you there faster in a group. Skip this step to grind solo."] = "Fazer {area:2577} em {zone:1444} em vez de farmar leva você lá mais rápido em grupo. Pule esta etapa para farmar sozinho.",
	-- ["Scare {npc:10977} with {npc:10980}"] = "Assuste {npc:10977} com o {npc:10980}",
	-- ["Scourge Champions"] = "Campeões do Flagelo",
	-- ["Scourge Champions (59) roam the {area:2270}, north of {area:2268}. Pass {npc:11063}'s {item:13156} over each one you kill: the skulls that resonate are the ones he wants. Pull them one at a time."] = "Os Campeões do Flagelo (59) vagueiam por {area:2270}, ao norte de {area:2268}. Passe o {item:13156} de {npc:11063} sobre cada um que você matar: os crânios que ressoam são os que ele quer. Puxe-os um de cada vez.",
	-- ["Shaman training"] = "Treinamento de xamã",
	-- ["Stays on the main route"] = "Fica na rota principal",
	-- ["Take the boat from {area:442} to {area:702}."] = "Pegue o barco de {area:442} para {area:702}.",
	-- ["Take the flight path in {area:2361} and fly to {area:442}."] = "Pegue a rota de voo em {area:2361} e voe para {area:442}.",
	-- ["Take the portal up to {zone:1457}."] = "Pegue o portal para subir até {zone:1457}.",
	-- ["Take the road west down into the crater and ride to the {area:540}, the silithid cave in the south. The {npc:10041} waits in its deepest chamber."] = "Pegue a estrada para o oeste, desça até a cratera e siga até a {area:540}, a caverna dos silitídeos no sul. {npc:10041} espera na câmara mais profunda.",
	-- ["Take the {area:1769} tunnel from its {area:618} mouth, west of {npc:9298}, and follow the {area:493} branch to {area:2361}. {npc:11939} studies by the lake shore."] = "Pegue o túnel de {area:1769} pela entrada de {area:618}, a oeste de {npc:9298}, e siga o ramal de {area:493} até {area:2361}. {npc:11939} estuda à beira do lago.",
	-- ["Take the {area:1769} tunnel from its {zone:1452} mouth, west of {npc:9298}, and follow the {area:493} branch to {area:2361}. {npc:11939} studies by the lake shore."] = "Pegue o túnel de {area:1769} pela entrada de {zone:1452}, a oeste de {npc:9298}, e siga o ramal de {area:493} até {area:2361}. {npc:11939} estuda à beira do lago.",
	-- ["Take the {area:2257} to {zone:1455}. {npc:14724} and {npc:14723} each take sixty Wool, sixty Silk and sixty Mageweave, then sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "Pegue o {area:2257} até {zone:1455}. {npc:14724} e {npc:14723} aceitam sessenta de Lã, sessenta de Seda e sessenta de Magitrama cada, depois sessenta {item:14047}: entregue o que você carrega (ou compre na Casa de Leilões) e pule o resto.",
	-- ["Take the {area:2257} to {zone:1455}. {npc:14724} and {npc:14723} each want sixty Wool, sixty Silk and sixty Mageweave, then sixty {item:14047}: 120 of each in all, from your bags or the Auction House."] = "Pegue o {area:2257} para {zone:1455}. {npc:14724} e {npc:14723} querem, cada um, sessenta Lãs, sessenta Sedas e sessenta Magitramas, e depois sessenta {item:14047}: 120 de cada no total, das suas bolsas ou da Casa de Leilões.",
	-- ["Takes you all the way to 60"] = "Leva você até o nível 60",
	-- ["The Deadwood totem from {area:1762}, if {npc:11558} didn't take it then."] = "O totem de Lenha Morta de {area:1762}, se {npc:11558} não o aceitou antes.",
	-- ["The Terrordale Spirits haunt the woods around {npc:11140}. Top up here to level 59.85 while you stand in {area:2627}: the hand-ins still to come (the {area:2261}, {area:2298}, {npc:10667} and {area:3197}) take you to level 60. Or, with a group, run the {area:2057} dungeon or the {area:2279} dungeon instead."] = "Os Espíritos da Várzea do Medo assombram a mata em volta de {npc:11140}. Complete aqui até o nível 59.85 enquanto está em {area:2627}: as entregas que ainda faltam ({area:2261}, {area:2298}, {npc:10667} e {area:3197}) levam você ao nível 60. Ou, com um grupo, faça a masmorra {area:2057} ou a masmorra {area:2279}.",
	-- ["The Twilight's Hammer dig fills the north-west corner: tablet fragments lie on the ground and the Dust Stormers and Desert Rumblers carry them too. Every cultist can drop an {item:20404}: keep twenty, ten for {npc:15306} and ten for {npc:15194} later."] = "A escavação do Martelo do Crepúsculo ocupa o canto noroeste: há fragmentos de tábua no chão, e as Tempestades de Poeira e os Estrondores do Deserto também os carregam. Todo sectário pode deixar cair um {item:20404}: guarde vinte, dez para {npc:15306} e dez para {npc:15194} depois.",
	-- ["The Twilight's Hammer dig fills the north-west corner: tablet fragments lie on the ground and the Dust Stormers and Desert Rumblers carry them too. Every cultist can drop an {item:20404}: keep twenty, ten for {npc:15306} and ten for {npc:15194} later.\nCareful: take the texts from the Twilight Avengers and Geolords; leave the Twilight Flamereavers (60) and stay out of the hive's mouth, where the {area:2742} elites (59-60) wait."] = "A escavação do Martelo do Crepúsculo ocupa o canto noroeste: há fragmentos de tábua no chão, e as Tempestades de Poeira e os Estrondores do Deserto também os carregam. Todo sectário pode deixar cair um {item:20404}: guarde vinte, dez para {npc:15306} e dez para {npc:15194} depois.\nCuidado: pegue os textos dos Vingadores do Crepúsculo e dos Geolordes; deixe os Latroflamas do Crepúsculo (60) em paz e fique longe da entrada da colmeia, onde esperam os Elites de {area:2742} (59-60).",
	-- ["The flight lands in {area:702}. {npc:7916} stands a short walk north-west of the flight master."] = "O voo pousa em {area:702}. {npc:7916} fica a uma curta caminhada a noroeste do mestre de voo.",
	-- ["The lake for {quest:5845}"] = "O lago para {quest:5845}",
	-- ["The main route to 60: {zone:1451}, {zone:1448}, {zone:1452} and the Plaguelands, with the hand-ins in {zone:1453}, {zone:1455} and {spell:437801} on the way."] = "A rota principal até o 60: {zone:1451}, {zone:1448}, {zone:1452} e as Terras Pestilentas, com as entregas em {zone:1453}, {zone:1455} e {spell:437801} pelo caminho.",
	-- ["The western Winterfall furbolgs drop the beads.\nCareful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with {spell:5384}, and they then gather by the lake so you can take the next quest."] = "Os furbolgs Invernosos do oeste deixam cair as contas.\nCuidado: a entrega faz surgir três ou quatro emboscadores Invernosos de nível 56-57 que atacam você; dá para escapar montado, furtivo ou com {spell:5384}, e depois eles se juntam perto do lago, liberando a próxima missão.",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["The {area:2739}"] = "{area:2739}",
	-- ["The {npc:7446} bears roam the snowy valley south of {area:2250}."] = "Os ursos {npc:7446} vagueiam pelo vale nevado ao sul de {area:2250}.",
	-- ["The {quest:5086}"] = "{quest:5086}",
	-- ["Theramore flight master"] = "Mestre de voo de Theramore",
	-- ["To {area:392}"] = "Para {area:392}",
	-- ["Toward the north-west pass"] = "Rumo ao desfiladeiro noroeste",
	-- ["Tram to {zone:1455}"] = "Metrô para {zone:1455}",
	-- ["Underwater"] = "Debaixo d'água",
	-- ["Upstairs"] = "No andar de cima",
	-- ["Use the jars on slain oozes"] = "Use as jarras nas gosmas mortas",
	-- ["Wait a moment for {npc:9116}"] = "Espere um pouco por {npc:9116}",
	-- ["You start in {area:392}, where the previous guide hearthed you. Fly to {area:415}."] = "Você começa em {area:392}, para onde o guia anterior mandou você regressar. Voe para {area:415}.",
	-- ["grind on {npc:11741} at the dunes east of {area:2743}, {zone:1451}"] = "farme {npc:11741} nas dunas a leste de {area:2743}, {zone:1451}",
	-- ["grind on {npc:14564} at {area:2627}, {area:139}"] = "farme {npc:14564} em {area:2627}, {area:139}",
	-- ["grind on {npc:14564} at {area:2627}, {zone:1423}"] = "farme {npc:14564} em {area:2627}, {zone:1423}",
	-- ["grind on {npc:7446} at the valley south of {area:2250}, {zone:1452}"] = "farme {npc:7446} no vale ao sul de {area:2250}, {zone:1452}",
	-- ["{area:150} flight master"] = "Mestre de voo de {area:150}",
	-- ["{area:1770} braziers"] = "Braseiros de {area:1770}",
	-- ["{area:1770} is the cave at the back of {area:1763}, west of the road. Use the {item:12906} on the four braziers inside. Kill the Angerclaw bears and Felpaw wolves you pass for the {item:11172}."] = "{area:1770} é a caverna no fundo de {area:1763}, a oeste da estrada. Use o {item:12906} nos quatro braseiros lá dentro. Mate os Ursos Garraivosos e os Lobos Patavil pelo caminho para obter {item:11172}.",
	-- ["{area:1770} is the cave at the back of {area:1763}, west of the road. Use the {item:12906} on the four braziers inside. Kill the Angerclaw bears and Felpaw wolves you pass for the {item:11172}.\nCareful: Shadow Council mobs of level 53-55 fill the cave and often come in large linked groups, many with stuns. A group of 2-3 players is recommended."] = "{area:1770} é a caverna no fundo de {area:1763}, a oeste da estrada. Use a {item:12906} nos quatro braseiros lá dentro. Mate os ursos Garraivoso e os lobos Patavil que encontrar pelas {item:11172}.\nCuidado: monstros do Concílio das Sombras de nível 53-55 lotam a caverna e costumam vir em grupos grandes e ligados, muitos com atordoamento. Melhor ir num grupo de 2 ou 3 jogadores.",
	-- ["{area:1770} is the cave at the back of {area:1763}, west of the road. Use the {item:12906} on the four braziers inside. Kill the Angerclaw bears and Felpaw wolves you pass for the {item:11172}.\nCareful: Shadow Council mobs of level 53-55 fill the cave and often come in large linked groups, many with stuns. A group of 2-3 players is recommended.\nThe Jaedenar Darkweavers, Warlocks and Enforcers in here drop a {item:13140}, about one kill in thirty: keep killing them until it drops. It opens the cell of {npc:11018}, the night elf held in the cave."] = "{area:1770} é a caverna no fundo de {area:1763}, a oeste da estrada. Use {item:12906} nos quatro braseiros lá dentro. Mate os ursos Garraivosos e os lobos Patavil que encontrar pelo caminho para pegar {item:11172}.\nCuidado: monstros do Conselho das Sombras de nível 53-55 enchem a caverna e costumam vir em grandes grupos ligados, muitos com atordoamentos. Recomenda-se um grupo de 2-3 jogadores.\nOs Tecetrevas, Bruxos e Impositores de Jaedenar daqui soltam {item:13140}, cerca de uma morte em trinta: continue matando-os até soltar. Ela abre a cela de {npc:11018}, o elfo da noite preso na caverna.",
	-- ["{area:190} overlook"] = "Mirante de {area:190}",
	-- ["{area:2057} (optional)"] = "{area:2057} (opcional)",
	-- ["{area:2057} fits levels 58 to 60; {quest:5505} is handed in at {area:3197} below."] = "{area:2057} é para os níveis 58 a 60; {quest:5505} é entregue em {area:3197}, abaixo.",
	-- ["{area:2255} flight master"] = "Mestre de voo de {area:2255}",
	-- ["{area:2577} (optional)"] = "{area:2577} (opcional)",
	-- ["{area:2577} fits levels 55 to 60; alone, the {area:2627} grind at the end of this guide gets you to 60."] = "{area:2577} serve para os níveis 55 a 60; sozinho, matar monstros em {area:2627} no fim deste guia leva você ao nível 60.",
	-- ["{area:2577} fits levels 55 to 60; the {npc:7446} grind below gets you to 59 alone."] = "{area:2577} é para os níveis 55 a 60; farmar {npc:7446}, abaixo, leva você ao 59 sozinho.",
	-- ["{area:3137} flight master"] = "Mestre de voo de {area:3137}",
	-- ["{area:392} flight master"] = "Mestre de voo de {area:392}",
	-- ["{area:493} flight path on the way"] = "Rota de voo de {area:493} no caminho",
	-- ["{area:541} flight master"] = "Mestre de voo de {area:541}",
	-- ["{area:702} flight master"] = "Mestre de voo de {area:702}",
	-- ["{area:976} flight master"] = "Mestre de voo de {area:976}",
	-- ["{item:12954}; inside"] = "{item:12954}; lá dentro",
	-- ["{item:13155}, from the Scourge Champions"] = "{item:13155}, dos Campeões do Flagelo",
	-- ["{item:14047}, from your bags"] = "{item:14047}, das suas bolsas",
	-- ["{item:2592}, from your bags"] = "{item:2592}, das suas bolsas",
	-- ["{item:4306}, from your bags"] = "{item:4306}, das suas bolsas",
	-- ["{item:4338}, from your bags"] = "{item:4338}, das suas bolsas",
	-- ["{npc:10300} waits at {area:2250}, south of {area:2255}.\nProtect {npc:10300} while she lights the torches on the way to the {object:177404}."] = "{npc:10300} espera em {area:2250}, ao sul de {area:2255}.\nProteja {npc:10300} enquanto ela acende as tochas no caminho até {object:177404}.",
	-- ["{npc:10301}'s camp"] = "Acampamento de {npc:10301}",
	-- ["{npc:10301}'s supplies"] = "Suprimentos de {npc:10301}",
	-- ["{npc:10667} in Andorhal: keep it"] = "{npc:10667} nas Ruínas de Andorhal: guarde-a",
	-- ["{npc:10667} waits in the ruined inn on the west side of Andorhal, the ruined city north of the camp. {npc:1852} guards his phylactery in the middle of the town."] = "{npc:10667} espera na estalagem em ruínas no lado oeste das Ruínas de Andorhal, a cidade em ruínas ao norte do acampamento. {npc:1852} protege o filactério dele no meio da cidade.",
	-- ["{npc:10667} waits upstairs in the ruined inn on the west side of Andorhal, on the way back to {area:3197}."] = "{npc:10667} espera no andar de cima da estalagem em ruínas no lado oeste de Andorhal, no caminho de volta para {area:3197}.",
	-- ["{npc:10667}, upstairs"] = "{npc:10667}, no andar de cima",
	-- ["{npc:10778}'s ghost wanders by the farmhouse of {area:199}, west of Andorhal. The Jabbering Ghouls in the field carry the other half of the charm: combine the two halves."] = "O fantasma de {npc:10778} vagueia perto da casa da fazenda de {area:199}, a oeste das Ruínas de Andorhal. Os Carniçais Grasnantes do campo carregam a outra metade do amuleto: junte as duas metades.",
	-- ["{npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn."] = "{npc:10897}, o Mestre de voo de {area:493}, fica ao sul do lago, fora de {area:2361}: aprenda a Rota de voo com ele. A Mestre de voo dentro de {area:2361} só transporta Druidas, pelo diálogo, e não tem Rota de voo para aprender.",
	-- ["{npc:10924}: ends in {zone:1452}, keep it"] = "{npc:10924}: termina em {zone:1452}, guarde-a",
	-- ["{npc:11016}, in her cell; below ground"] = "{npc:11016}, na cela dela; no subterrâneo",
	-- ["{npc:11020}, below ground"] = "{npc:11020}, no subterrâneo",
	-- ["{npc:11038}, by the graves south of the chapel: {npc:11140} is in {area:2627}, keep it"] = "{npc:11038}, junto aos túmulos ao sul da capela: {npc:11140} está em {area:2627}, guarde-o",
	-- ["{npc:11053}: {area:201}'s cauldron, on this loop"] = "{npc:11053}: o caldeirão de {area:201}, nesta volta",
	-- ["{npc:11556}'s {quest:8464} waited for this visit: the furbolg village lies just east of {area:2255}, with Shaman (56-57), Den Watchers (55-56) and Ursa (57-58). Kill the Shaman first, they heal. {npc:10738} in the cave at the back is elite: stay out."] = "A {quest:8464} de {npc:11556} esperava por esta visita: a aldeia dos furbolgs fica logo a leste de {area:2255}, com Xamãs (56-57), Vigias da Toca (55-56) e Ursa (57-58). Mate os Xamãs primeiro, eles curam. {npc:10738}, na caverna dos fundos, é Elite: fique longe.",
	-- ["{npc:11557}, if you have thirty {quest:6031}"] = "{npc:11557}, se você tiver trinta {quest:6031}",
	-- ["{npc:11557}, if you have thirty {quest:6031}; below ground"] = "{npc:11557}, se você tiver trinta {quest:6031}; no subterrâneo",
	-- ["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} from Friendly with the Timbermaw: the {zone:1452} top-up on the Winterfall furbolgs gets you both."] = "{npc:11557}, logo dentro da caverna, ao lado de {npc:11558}, recebe trinta {quest:6031} a partir de Amigável com os Presamatos: a rodada para completar o nível em {zone:1452}, nos furbolgs Invernosos, rende as duas coisas.",
	-- ["{npc:11557}; below ground"] = "{npc:11557}; no subterrâneo",
	-- ["{npc:11558} stands just inside the {area:1769} cave: she speaks to you from Neutral with the Timbermaw, which the Winterfall furbolgs you ground in {zone:1452} brought you to."] = "{npc:11558} fica logo dentro da caverna de {area:1769}: ela fala com você a partir de Neutro com os Presamatos, nível que os furbolgs Invernosos que você matou em {zone:1452} deram a você.",
	-- ["{npc:11558}, just inside the cave: only from Neutral with the Timbermaw"] = "{npc:11558}, logo na entrada da caverna: só a partir de Neutro com os Presamatos",
	-- ["{npc:11558}, just inside the cave: only from Neutral with the Timbermaw; walks around here: look inside the circle on the map"] = "{npc:11558}, logo na entrada da caverna: só a partir de Neutro com os Presamatos; anda por aqui: procure dentro do círculo no mapa",
	-- ["{npc:11558}, just inside the cave: walks around here: look inside the circle on the map"] = "{npc:11558}, logo dentro da caverna: anda por aqui: procure dentro do círculo no mapa",
	-- ["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: anda por aqui: procure dentro do círculo no mapa",
	-- ["{npc:11610} hides at the Northridge lumber camp's edge."] = "{npc:11610} se esconde na borda do acampamento madeireiro de Serra Norte.",
	-- ["{npc:11610} hides at the lumber camp's edge."] = "{npc:11610} se esconde na borda do acampamento madeireiro.",
	-- ["{npc:11613} walks the Northridge camp east of {npc:11610}; {npc:11611} guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613} anda pelo acampamento de Beiranorte, a leste de {npc:11610}; {npc:11611} guarda a torre na entrada sul de {area:190}.\nCuidado: há guardas na base da torre e mais um patrulhando em volta dela. Limpe-os antes de encarar o Durgen, para eles não entrarem na briga.",
	-- ["{npc:11801}'s house stands in {area:2361}, east of {npc:11939}."] = "A casa de {npc:11801} fica em {area:2361}, a leste de {npc:11939}.",
	-- ["{npc:11803} holds the cultists' camp in the far south-west."] = "{npc:11803} comanda o acampamento dos sectários no extremo sudoeste.",
	-- ["{npc:11939} walks around {area:2361}: look inside the circle on the map"] = "{npc:11939} anda por {area:2361}: procure dentro do círculo no mapa",
	-- ["{npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "{npc:14722} recebe sessenta Sedas, sessenta Magitramas e sessenta {item:14047}: entregue o que estiver carregando (ou compre na Casa de Leilões) e pule o resto.",
	-- ["{npc:14722}, in the {object:2096}"] = "{npc:14722}, em {object:2096}",
	-- ["{npc:15174}, the innkeeper"] = "{npc:15174}, o estalajadeiro",
	-- ["{npc:15181}: Bronzebeard's Encampment comes later, on the way south"] = "{npc:15181}: o Acampamento Barbabronze fica para depois, a caminho do sul",
	-- ["{npc:15306}: his Twilight texts come from the dig after the next stop here"] = "{npc:15306}: os textos do Crepúsculo dele vêm da escavação, depois da próxima parada aqui",
	-- ["{npc:17080} camps outside {area:2743}, the western hive. Pick up a Silithyst at one of the red geysers nearby and carry it to the Alliance extractor at his camp."] = "{npc:17080} acampa fora de {area:2743}, a colmeia do oeste. Pegue um Silitista em um dos gêiseres vermelhos próximos e leve-o ao extrator da Aliança no acampamento dele.",
	-- ["{npc:17080} camps outside {area:2743}, the western hive. Pick up a Silithyst at one of the red geysers nearby and carry it to the Alliance extractor at his camp.\nCareful: You lose the Silithyst if you mount, stealth, use {spell:642}, {spell:5384} or Vanish. Blink and {spell:17} do not drop it."] = "{npc:17080} acampa do lado de fora de {area:2743}, a colmeia do oeste. Pegue um Silitista num dos gêiseres vermelhos ali perto e leve até o extrator da Aliança no acampamento dele.\nCuidado: você perde o Silitista se montar, ficar furtivo, usar {spell:642}, {spell:5384} ou Sumir. Lampejo e {spell:17} não derrubam.",
	-- ["{npc:17082}, at the Alliance tents"] = "{npc:17082}, nas tendas da Aliança",
	-- ["{npc:17082}, at the Alliance tents: for {npc:17080} at {area:2743}"] = "{npc:17082}, nas tendas da Aliança: para o {npc:17080} em {area:2743}",
	-- ["{npc:1852} is a level 61 elite"] = "{npc:1852} é um elite de nível 61",
	-- ["{npc:1855} (optional)"] = "{npc:1855} (opcional)",
	-- ["{npc:1855} lives in a small hut on the border river, north-east of the lumber camp. Hand in {quest:5781} if you finished it."] = "{npc:1855} Fordring vive numa pequena cabana à beira do rio da fronteira, a nordeste da madeireira. Entregue {quest:5781} se você a concluiu.",
	-- ["{npc:332}, in SI:7"] = "{npc:332}, na AVIN",
	-- ["{npc:3516}, atop the {area:1658}"] = "{npc:3516}, no alto de {area:1658}",
	-- ["{npc:3520}, who walks the canals"] = "{npc:3520}, que anda pelos canais",
	-- ["{npc:4155}, in the bank"] = "{npc:4155}, no banco",
	-- ["{npc:5594}, inside"] = "{npc:5594}, lá dentro",
	-- ["{npc:6791}: the last guide hearths you here, so this usually ticks at once"] = "{npc:6791}: o guia anterior leva você até aqui com a pedra de regresso, então isto costuma ser marcado na hora",
	-- ["{npc:7740} in {zone:1457}: keep it"] = "{npc:7740} em {zone:1457}: guarde-a",
	-- ["{npc:7740}, in the Temple of the Moon"] = "{npc:7740}, no Templo da Lua",
	-- ["{npc:8496}, inside"] = "{npc:8496}, lá dentro",
	-- ["{npc:8737}, at the back of the refuge"] = "{npc:8737}, no fundo do refúgio",
	-- ["{npc:9116}, inside"] = "{npc:9116}, lá dentro",
	-- ["{npc:9117}, below ground"] = "{npc:9117}, no subterrâneo",
	-- ["{npc:9517}; below ground"] = "{npc:9517}; no subterrâneo",
	-- ["{npc:9518}, below ground"] = "{npc:9518}, no subterrâneo",
	-- ["{npc:9598} waits in {area:1767}. Escort her out of the woods and keep her alive."] = "{npc:9598} espera em {area:1767}. Escolte-a para fora do bosque e mantenha-a viva.",
	-- ["{npc:9598} waits in {area:1767}. Escort her out of the woods and keep her alive.\nCareful: Three {quest:5086} ambush you soon after the escort starts."] = "{npc:9598} espera em {area:1767}. Escolte-a para fora da mata e mantenha-a viva.\nCuidado: três {quest:5086} emboscam vocês logo depois que a escolta começa.",
	-- ["{npc:9616}'s jars went to {zone:1455} on the {zone:1452} guide's {zone:1455} stop: fly straight to {area:976}."] = "Os jarros de {npc:9616} foram para {zone:1455} na parada em {zone:1455} do guia de {zone:1452}: voe direto para {area:976}.",
	-- ["{npc:9860}, below ground"] = "{npc:9860}, no subterrâneo",
	-- ["{npc:9861}, below ground"] = "{npc:9861}, no subterrâneo",
	-- ["{object:176091}, if you found the Firewater flask in {area:618}"] = "{object:176091}, se você encontrou o Frasco Vazio de Aguardente em {area:618}",
	-- ["{object:176158}, below ground"] = "{object:176158}, no subterrâneo",
	-- ["{object:176159}, below ground"] = "{object:176159}, no subterrâneo",
	-- ["{object:176160}, below ground"] = "{object:176160}, no subterrâneo",
	-- ["{object:176161}, below ground"] = "{object:176161}, no subterrâneo",
	-- ["{object:179565}; inside"] = "{object:179565}; lá dentro",
	-- ["{quest:5085}: {npc:9298} in {area:618}, keep it"] = "{quest:5085}: {npc:9298} em {area:618}, guarde-a",
	-- ["{quest:5085}: {npc:9298} in {zone:1452}, keep it"] = "{quest:5085}: {npc:9298} em {zone:1452}, guarde-a",
	-- ["{quest:5845}: the route takes it and fetches the Symbol, so its hand-in holds"] = "{quest:5845}: a rota a pega e busca o Símbolo, então a entrega dela continua de pé",
	-- ["{quest:6184} at {area:3197}: keep it"] = "{quest:6184} em {area:3197}: guarde-a",
	-- ["{quest:6184}: the agents' remains lie at the {area:2260} in the {zone:1423}"] = "{quest:6184}: os restos dos agentes ficam em {area:2260}, em {zone:1423}",
	-- ["{zone:1451}, {area:361}, {area:618} & the Plaguelands"] = "{zone:1451}, {area:361}, {area:618} e as Terras Pestilentas",
	-- ["{zone:1451}, {zone:1448}, {zone:1452} & the Plaguelands"] = "{zone:1451}, {zone:1448}, {zone:1452} e as Terras Pestilentas",
	-- ["{zone:1451}, {zone:1448}, {zone:1452} and the Plaguelands."] = "{zone:1451}, {zone:1448}, {zone:1452} e as Terras Pestilentas.",
	-- ["{zone:1452}: kill these as you meet them"] = "{zone:1452}: vá matando estes pelo caminho",
	-- ["{zone:1453} has no shaman trainer"] = "{zone:1453} não tem instrutor de xamã",
	-- ["{zone:1453} has no shaman trainer: take the {area:2257} from the {object:28027} to {zone:1455} and train your level 60 spells with {npc:258098}."] = "{zone:1453} não tem instrutor de xamã: pegue o {area:2257} de {object:28027} para {zone:1455} e treine seus feitiços de nível 60 com {npc:258098}.",
	-- ["{zone:1455} flight master"] = "Mestre de voo de {zone:1455}",
}
