-- French (frFR): the guide forever/horde/03-silverpine-forest (forever/horde/03-silverpine-forest.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Orgrimmar
	-- {npc:3310} Doras · {object:172982} Valley of Strength · {npc:6929} Innkeeper Gryshka · {npc:268701} Thatog · {zone:1421} Silverpine Forest · {zone:1413} Barrens
	["Walk in by the main gate. {npc:3310}, the wind rider master, stands on the tower in the {object:172982}; {npc:6929} keeps the inn below it, {npc:268701} stands by the bank. Bind here: the Hearthstone brings you back from {zone:1421} beside the zeppelin towers and the road to the {zone:1413}."] = "Entrez par la grande porte. {npc:3310}, le maître des coursiers du vent, se tient sur la tour dans la {object:172982} ; {npc:6929} tient l'auberge en dessous, {npc:268701} se tient près de la banque. Liez-vous ici : la Pierre de foyer vous ramène de {zone:1421} à côté des tours des zeppelins et de la route des {zone:1413}.",

	-- Step 2: Borstan
	-- {object:173016} Borstan's Firepit
	["{object:173016} is a few steps north."] = "{object:173016} est à quelques pas au nord.",

	-- Step 3: Neeru Fireblade
	-- {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {quest:829} Neeru Fireblade
	["The {object:172960} is the canyon under the {object:172982}; {quest:829} stands at its far end."] = "{object:172960} est le canyon sous {object:172982} ; {quest:829} se tient tout au fond.",
	-- {quest:829} Neeru Fireblade · {quest:809} Ak'Zeloth · {area:379} Far Watch Post
	["{quest:829}: {quest:809} stands at {area:379}, on the next guide's road to the Crossroads"] = "{quest:829} : {quest:809} se tient au {area:379}, sur la route de la Croisée du prochain guide",
	-- {quest:829} Neeru Fireblade · {quest:832} Burning Shadows · {item:4903} Eye of Burning Shadow · {zone:1411} Durotar
	["{quest:829}: {quest:832}, from the {item:4903} in {zone:1411}"] = "{quest:829} : {quest:832}, grâce à l'{item:4903} de {zone:1411}",

	-- Step 4: Neeru Fireblade
	-- {quest:829} Neeru Fireblade · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength
	["{quest:829} stands at the far end of the {object:172960}, the canyon under the {object:172982}."] = "{quest:829} se tient au fond de {object:172960}, le canyon sous {object:172982}.",

	-- Step 5: The Drag
	-- {npc:3348} Kor'geld · {npc:3347} Yelmak · {npc:11046} Whuut
	["{npc:3348} and {npc:3347} run the alchemy shop in the Drag; {npc:11046} is next door."] = "{npc:3348} et {npc:3347} tiennent la boutique d'alchimie de la Herse ; {npc:11046} est juste à côté.",

	-- Step 6: Jandi
	-- {npc:3404} Jandi
	["{npc:3404}, the herbalism trainer, keeps her shop in the Drag."] = "{npc:3404}, la maîtresse des herboristes, tient sa boutique dans la Herse.",
	-- {npc:3404} Jandi · {zone:1411} Durotar
	["{npc:3404}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:3404} : Camping 101, au feu de camp de Brakk en {zone:1411}",

	-- Step 7: Jhag
	-- {npc:11066} Jhag
	["{npc:11066}, the enchanting trainer, works in the Drag."] = "{npc:11066}, le maître des enchanteurs, travaille dans la Herse.",
	-- {npc:11066} Jhag · {zone:1411} Durotar
	["{npc:11066}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:11066} : Camping 101, au feu de camp de Brakk en {zone:1411}",

	-- Step 8: Valley of Honor
	-- {object:172958} Valley of Honor
	["The cattails and speargrass grow along the water in the {object:172958}, east of the Drag."] = "Les massettes et les herbes-lances poussent au bord de l'eau dans {object:172958}, à l'est de la Herse.",

	-- Step 9: Thuwd
	-- {npc:7088} Thuwd · {object:172958} Valley of Honor
	["{npc:7088}, the skinning trainer, stands in the {object:172958}."] = "{npc:7088}, le maître des dépeceurs, se tient dans {object:172958}.",
	-- {npc:7088} Thuwd · {zone:1411} Durotar
	["{npc:7088}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:7088} : Camping 101, au feu de camp de Brakk en {zone:1411}",

	-- Step 10: Karolek
	-- {npc:3365} Karolek · {object:172958} Valley of Honor
	["{npc:3365}, the leatherworking trainer, works in the {object:172958}."] = "{npc:3365}, le maître des travailleurs du cuir, travaille dans {object:172958}.",
	-- {npc:3365} Karolek · {zone:1411} Durotar
	["{npc:3365}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:3365} : Camping 101, au feu de camp de Brakk en {zone:1411}",

	-- Step 11: Snang
	-- {npc:2855} Snang · {object:172958} Valley of Honor
	["{npc:2855}, the tailoring trainer, is in the {object:172958}."] = "{npc:2855}, le maître des tailleurs, se trouve dans {object:172958}.",
	-- {npc:2855} Snang · {zone:1411} Durotar
	["{npc:2855}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:2855} : Camping 101, au feu de camp de Brakk en {zone:1411}",

	-- Step 12: Class trainer
	["Class trainer"] = "Maître de classe",
	-- {npc:6018} Ur'kyo · {object:172961} Valley of Spirits · {quest:5654} Hex of Weakness
	["Train while you are in the city: Druids and Paladins have no trainer here. Troll Priests: train with {npc:6018} in the {object:172961}, who takes {quest:5654}."] = "Entraînez-vous pendant que vous êtes en ville : les Druides et les Paladins n'ont pas de maître ici. Prêtres trolls : entraînez-vous auprès de {npc:6018}, dans la {object:172961}, qui prend {quest:5654}.",

	-- Step 13: Sayoc
	-- {spell:197} Two-Handed Axes · {npc:11868} Sayoc · {object:172958} Valley of Honor
	["While you're here: learn {spell:197} from {npc:11868} ({object:172958}, 10 silver); two-handers level a Warrior fastest."] = "Pendant que vous y êtes : apprenez {spell:197} auprès de {npc:11868} ({object:172958}, 10 pièces d'argent) ; les armes à deux mains font progresser un Guerrier le plus vite.",

	-- Step 14: Hanashi
	-- {npc:2704} Hanashi · {object:172958} Valley of Honor
	["While you're here: learn Staves from {npc:2704} ({object:172958}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Pendant que vous y êtes : apprenez le maniement des bâtons auprès de {npc:2704} ({object:172958}, 10 pièces d'argent) ; l'arme de mêlée d'un Chasseur vaut surtout par ses caractéristiques, et les armes à deux mains en portent le plus.",

	-- Step 15: Hanashi
	-- {npc:2704} Hanashi · {object:172958} Valley of Honor
	["While you're here: learn Staves from {npc:2704} ({object:172958}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Pendant que vous y êtes : apprenez le maniement des bâtons auprès de {npc:2704} ({object:172958}, 10 pièces d'argent) ; un bâton apporte plus de caractéristiques de sorts qu'une arme à une main pendant la progression.",

	-- Step 18: Whuut
	-- {npc:11046} Whuut · {npc:3348} Kor'geld
	["{npc:11046}, the alchemy trainer, stands next door to {npc:3348}."] = "{npc:11046}, le maître des alchimistes, se tient juste à côté de {npc:3348}.",
	-- {npc:11046} Whuut · {zone:1411} Durotar
	["{npc:11046}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:11046} : Camping 101, au feu de camp de Brakk en {zone:1411}",

	-- Step 19: Valley of Wisdom
	-- {npc:268684} Thra · {npc:268682} Migi · {object:172957} Valley of Wisdom
	-- plural, as words: Smooth Boulders = {item:277952} Smooth Boulder
	["{npc:268684} and {npc:268682} sit behind Grommash Hold in the {object:172957}; the Smooth Boulders lie around them."] = "{npc:268684} et {npc:268682} sont assis derrière le fort Grommash, dans la {object:172957} ; les Rochers lisses se trouvent autour d'eux.",

	-- Step 20: Thrall
	-- {npc:4949} Thrall · {quest:98024} Journey to the Crossroads · {quest:93739} Exploring the Horde · {quest:95350} Welcome to Azeroth
	["{npc:4949} stands in Grommash Hold. He offers {quest:98024} and {quest:93739} once {quest:95350} is handed in."] = "{npc:4949} se tient dans le fort Grommash. Il propose {quest:98024} et {quest:93739} une fois {quest:95350} rendue.",
	-- {npc:4949} Thrall
	["{npc:4949}, inside Grommash Hold"] = "{npc:4949}, dans le fort Grommash",
	-- {npc:4949} Thrall · {zone:1413} Barrens
	["{npc:4949}: keep it, Thork at the Crossroads in the {zone:1413} guide"] = "{npc:4949} : gardez-la, Thork à la Croisée dans le guide des {zone:1413}",
	-- {npc:4949} Thrall · {quest:93739} Exploring the Horde
	["{npc:4949}: {quest:93739}, a tour of the Horde's leaders"] = "{npc:4949} : {quest:93739}, une tournée des chefs de la Horde",
	-- {npc:3230} Nazgrel
	["Speak with {npc:3230}, in Grommash Hold"] = "Parlez à {npc:3230}, dans le fort Grommash",
	-- {npc:3230} Nazgrel
	["Talk to {npc:3230}"] = "Parlez à {npc:3230}",
	-- {npc:10540} Vol'jin
	["Speak with {npc:10540}, in Grommash Hold"] = "Parlez à {npc:10540}, dans le fort Grommash",
	-- {npc:10540} Vol'jin
	["Talk to {npc:10540}"] = "Parlez à {npc:10540}",

	-- Step 21: Nazgrel
	-- {npc:3230} Nazgrel
	["{npc:3230}, in Grommash Hold"] = "{npc:3230}, dans le fort Grommash",

	-- Step 22: Thrall
	-- {npc:4949} Thrall · {item:14544} Lieutenant's Insignia · {area:817} Skull Rock · {quest:829} Neeru Fireblade · {zone:1454} Orgrimmar
	["{npc:4949}, on his throne in Grommash Hold, takes the {item:14544} from {area:817}. His next errand is only a word with {quest:829}, on this guide's last {zone:1454} walk."] = "{npc:4949}, sur son trône dans le fort Grommash, prend {item:14544} de {area:817}. Sa prochaine course n'est qu'un mot avec {quest:829}, lors du dernier passage de ce guide à {zone:1454}.",

	-- Step 23: Thrall
	-- {npc:4949} Thrall · {npc:3216} Neeru Fireblade · {zone:1454} Orgrimmar
	["{npc:4949} sits on his throne in Grommash Hold. His next errand is only a word with {npc:3216}, on this guide's last {zone:1454} walk."] = "{npc:4949} siège sur son trône dans le fort Grommash. Sa prochaine course n'est qu'un mot avec {npc:3216}, lors du dernier passage de ce guide à {zone:1454}.",

	-- Step 24: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "Zeppelin pour {zone:1458}",

	-- Step 25: Brill
	-- {area:159} Brill · {npc:1738} Deathguard Terrence · {npc:1518} Apothecary Johaan · {npc:246152} Shari Stilwell
	["{area:159} is a short walk north up the road from the zeppelin towers: {npc:1738} stands by the road into town, {npc:1518} in the apothecary's house on the west side of the square; Paladins: {npc:246152} trains you in town."] = "{area:159} est à quelques pas au nord en remontant la route depuis les tours du zeppelin : {npc:1738} se tient au bord de la route qui entre en ville, {npc:1518} dans la maison de l'apothicaire, côté ouest de la place ; Paladins : {npc:246152} vous entraîne en ville.",
	-- {npc:1518} Apothecary Johaan
	["{npc:1518}, inside"] = "{npc:1518}, à l'intérieur",
	-- {npc:246152} Shari Stilwell · {area:159} Brill
	["{npc:246152}, in {area:159}"] = "{npc:246152}, à {area:159}",

	-- Step 26: Hadric Harlson
	-- {npc:1495} Deathguard Linnea · {npc:267009} Hadric Harlson
	["Back down the road past the zeppelin towers and east to {npc:1495}'s camp: {npc:267009} stands beside her."] = "Redescendez la route en passant les tours du zeppelin, puis à l'est jusqu'au camp de {npc:1495} : {npc:267009} se tient à côté d'elle.",

	-- Step 27: The Cult of the Damned
	-- {npc:267009} Hadric Harlson
	-- plural, as words: Dark Neophytes = {npc:267006} Dark Neophyte · Dark Enforcers = {npc:275437} Dark Enforcer · Necrotic Crystal Fragments = {item:275851} Necrotic Crystal Fragment
	["The cultists camp a short walk south-east of {npc:267009}. Dark Neophytes and Dark Enforcers drop the Necrotic Crystal Fragments; more fragments, black crystals, lie on the ground among the tents."] = "Les cultistes campent à quelques pas au sud-est de {npc:267009}. Les Néophytes et les Massacreurs sombres lâchent les Fragments de cristal nécrotique ; d'autres fragments, des cristaux noirs, sont au sol parmi les tentes.",

	-- Step 30: The Sepulcher
	-- {area:228} The Sepulcher · {npc:2226} Karos Razok
	["{area:228} is the Forsaken crypt-town in the middle of the forest. Everyone you need stands around the crypt entrance; {npc:2226}, the bat handler, is just east of it."] = "{area:228} est la ville-crypte des Réprouvés, au milieu de la forêt. Tous ceux dont vous avez besoin se tiennent autour de l'entrée de la crypte ; {npc:2226}, le maître des chauves-souris, est juste à l'est.",
	-- {npc:2226} Karos Razok · {npc:4556} Gordon Wendham · {zone:1458} Undercity
	["{npc:2226}: {npc:4556} in the {zone:1458}, at the end of this guide; no need to buy the flight"] = "{npc:2226} : {npc:4556} à {zone:1458}, à la fin de ce guide ; inutile de payer le vol",
	-- {npc:1952} High Executor Hadrec
	["{npc:1952}, below ground"] = "{npc:1952}, sous terre",
	-- {npc:1937} Apothecary Renferrel
	["{npc:1937}: bear hearts from the Grizzled Bears all over the forest, the spiders' blood in the north-west hills later"] = "",

	-- Step 31: The Sepulcher
	-- {quest:264} Until Death Do Us Part · {object:24776} Yuriv's Tombstone
	["{quest:264} is handed in at {object:24776}, a grave a few steps south of the crypt entrance, not to a person."] = "{quest:264} se rend à {object:24776}, une tombe à quelques pas au sud de l'entrée de la crypte, et non à un personnage.",

	-- Step 32: Border Crossings
	-- {object:1627} Dalaran Crate
	-- plural, as words: Dalaran Apprentices = {npc:1867} Dalaran Apprentice
	["Follow the road south. The {object:1627} sits beside it, north of Pyrewood. Careful: Dalaran Apprentices (13) stand around the crate: pull them one at a time before you open it."] = "Suivez la route vers le sud. {object:1627} se trouve au bord, au nord de Bois-du-Bûcher. Attention : des Apprentis de Dalaran (13) se tiennent autour de la caisse : attirez-les un par un avant de l'ouvrir.",

	-- Step 33: The Dead Field
	-- {area:228} The Sepulcher · {npc:1983} Nightlash · {area:240} The Dead Field
	["North of the {area:228}. {npc:1983} haunts the {area:240}: kill it, then walk across the field. Careful: {npc:1983} (14) rises once you have killed rot hide gnolls in the field: fight her with full health."] = "Au nord de {area:228}. {npc:1983} hante le {area:240} : tuez-le, puis traversez le champ. Attention : {npc:1983} (14) apparaît une fois que vous avez tué des gnolls Poil-Putride dans le champ : affrontez-la avec toute votre vie.",

	-- Step 34: Malden's Orchard
	-- {area:238} Malden's Orchard
	["Follow the road north-east to the Yoricks' house at {area:238}."] = "Suivez la route vers le nord-est jusqu'à la maison des Yorick, à {area:238}.",

	-- Step 35: Mottled Worgs
	-- plural, as words: Mottled Worgs = {npc:1766} Mottled Worg
	["Mottled Worgs"] = "Worgs chamarrés",
	-- plural, as words: Mottled Worgs = {npc:1766} Mottled Worg
	["Mottled Worgs prowl the hills around the house."] = "Les Worgs chamarrés rôdent sur les collines autour de la maison.",

	-- Step 36: Escorting Erland
	-- {npc:1978} Deathstalker Erland · {npc:1950} Rane Yorick
	["{npc:1978} waits north-east of the house. Escort him back to {npc:1950}; worgs attack on the way."] = "{npc:1978} attend au nord-est de la maison. Escortez-le jusqu'à {npc:1950} ; des worgs attaquent en chemin.",
	-- {npc:1978} Deathstalker Erland
	["{npc:1978}, inside"] = "{npc:1978}, à l'intérieur",

	-- Step 39: The Sepulcher
	-- {npc:1938} Dalar Dawnweaver · {area:227} Valgan's Field
	["{npc:1938}: his books lie in the {area:227} farmhouse, on the walk north"] = "{npc:1938} : ses livres sont dans la ferme du {area:227}, sur le trajet vers le nord",
	-- {npc:1937} Apothecary Renferrel · {zone:1458} Undercity
	["{npc:1937}: Zinge in the {zone:1458}, on the way to the zeppelin at the end"] = "{npc:1937} : Zinge à {zone:1458}, sur le chemin du zeppelin à la fin",
	["Allister's Ambermill Investigations is for the ride through Silverpine at 22; leave it."] = "Les enquêtes d'Allister sur Moulambre sont pour la traversée de la forêt des Pins-Argentés au niveau 22 ; laissez-les.",

	-- Step 40: Valgan's Field farmhouse
	-- {area:227} Valgan's Field
	["{area:227} farmhouse"] = "Ferme du {area:227}",
	-- {area:227} Valgan's Field · {object:1571} Dusty Spellbooks · {npc:1770} Moonrage Darkrunner
	["On the road north, the farmhouse at {area:227}: go upstairs, the {object:1571} lie on the floor in the back room. Looting them brings a {npc:1770}."] = "Sur la route du nord, la ferme du {area:227} : montez à l'étage, les {object:1571} sont par terre dans la pièce du fond. Les ramasser fait venir un {npc:1770}.",
	-- {object:1571} Dusty Spellbooks
	["{object:1571}; upstairs"] = "{object:1571} ; à l'étage",

	-- Step 41: Quinn Yorick
	["North again to the Yoricks' house."] = "Retournez au nord jusqu'à la maison des Yorick.",
	-- {npc:1951} Quinn Yorick
	["{npc:1951}, inside"] = "{npc:1951}, à l'intérieur",

	-- Step 42: Vile Fin murlocs
	["Vile Fin murlocs"] = "Murlocs Aileron noir",
	-- plural, as words: Vile Fin Shredders = {npc:1767} Vile Fin Shredder
	["Follow the lake shore south-east from the Yoricks' house: the Vile Fin Shredders and Tidehunters along it drop the murloc eyes."] = "Suivez la rive du lac vers le sud-est depuis la maison des Yorick : les Déchiqueteurs Aileron noir et les Chasse-marée Aileron noir qui la longent lâchent les yeux de murloc.",

	-- Step 43: The Decrepit Ferry
	-- {object:1593} Corpse Laden Boat
	["Follow the lake shore south from the murlocs: the {object:1593} lies at the ferry landing."] = "Suivez la rive du lac vers le sud depuis les murlocs : le {object:1593} se trouve à l'embarcadère du bac.",

	-- Step 44: The Sepulcher
	-- {area:228} The Sepulcher
	["From the ferry back west up the road to the {area:228}."] = "Depuis le bac, remontez la route vers l'ouest jusqu'à {area:228}.",
	-- {npc:1937} Apothecary Renferrel
	["{npc:1937}: for Quinn, on the road north at the end"] = "{npc:1937} : pour Quinn, sur la route du nord à la fin",
	-- {npc:1938} Dalar Dawnweaver
	["{npc:1938}, just north of Allister"] = "{npc:1938}, juste au nord d'Allister",
	-- {npc:1952} High Executor Hadrec · {npc:1499} Magistrate Sevren · {area:159} Brill
	-- was: ["{npc:1499} in {area:159}, on the way to the zeppelin at the end"] = "{npc:1499} à {area:159}, sur le chemin du zeppelin à la fin"
	["{npc:1952}, below ground: for {npc:1499} in {area:159}, on the way to the zeppelin at the end"] = "",

	-- Step 45: North-west hills
	["North-west hills"] = "",
	-- {area:228} The Sepulcher · {item:3254} Skittering Blood
	-- plural, as words: Moonrage Gluttons = {npc:1779} Moonrage Glutton · Moss Stalkers = {npc:1780} Moss Stalker · Mist Creepers = {npc:1781} Mist Creeper · Giant Grizzled Bears = {npc:1797} Giant Grizzled Bear
	["North-west of the {area:228} the Moonrage Gluttons and Darksouls roam the hills between the road and the lake; their shackles drop from them. Past them, farther north-west, Moss Stalkers and Mist Creepers bleed the {item:3254}, and Giant Grizzled Bears roam among them for the hearts (any Grizzled Bear in the forest drops one)."] = "",
	-- {item:3156} Glutton Shackle
	-- plural, as words: Moonrage Gluttons = {npc:1779} Moonrage Glutton
	["{item:3156}, from the Moonrage Gluttons"] = "",
	-- {item:3157} Darksoul Shackle
	-- plural, as words: Moonrage Darksouls = {npc:1782} Moonrage Darksoul
	["{item:3157}, from the Moonrage Darksouls"] = "",
	-- {item:3254} Skittering Blood
	-- plural, as words: Moss Stalkers = {npc:1780} Moss Stalker · Mist Creepers = {npc:1781} Mist Creeper
	["{item:3254}, from the Moss Stalkers and Mist Creepers"] = "",

	-- Step 46: The Sepulcher
	-- {area:228} The Sepulcher
	["Back south-east to the {area:228}."] = "",

	-- Step 47: The Ivar Patch
	-- {zone:1420} Tirisfal Glades · {area:238} Malden's Orchard · {quest:425} Ivar the Foul
	["Take the road north toward {zone:1420}: the Yoricks' house at {area:238} is on the way. {quest:425} lurks a short walk west of it."] = "Prenez la route du nord vers {zone:1420} : la maison des Yorick, à {area:238}, est sur le chemin. {quest:425} rôde à courte distance à l'ouest.",
	["Inside"] = "À l'intérieur",

	-- Step 49: Magistrate Sevren
	-- {area:159} Brill · {npc:1499} Magistrate Sevren
	["{area:159} is a short walk north up the road from the zeppelin towers; {npc:1499} is in the town hall."] = "{area:159} est à quelques pas au nord en remontant la route depuis les tours du zeppelin ; {npc:1499} est dans l'hôtel de ville.",

	-- Step 51: The Undercity
	-- {object:1661} The Undercity · {area:153} Ruins of Lordaeron · {npc:2050} Raleigh Andrean · {npc:7683} Alessandro Luca · {npc:11044} Doctor Martin Felben · {npc:5204} Apothecary Zinge · {npc:2055} Master Apothecary Faranell
	["{object:1661} lies under the {area:153}, beside the zeppelin towers. {npc:2050} stands at the inn by the way down; {npc:7683} on the way down to the Apothecarium, where {npc:11044} and {npc:5204} stand beside {npc:2055}."] = "{object:1661} se trouve sous les {area:153}, à côté des tours du zeppelin. {npc:2050} se tient à l'auberge en descendant ; {npc:7683} sur le chemin de l'Apothicarium, où {npc:11044} et {npc:5204} se tiennent à côté de {npc:2055}.",
	-- {npc:4556} Gordon Wendham
	["{npc:4556}, the weapon merchant beside the bat handler"] = "{npc:4556}, le marchand d'armes à côté du maître des chauves-souris",
	-- {npc:4551} Michael Garrett
	["{npc:4551}, the bat handler"] = "{npc:4551}, le maître des chauves-souris",
	-- {npc:4551} Michael Garrett · {item:16210} Gordon's Crate · {area:228} The Sepulcher
	["{npc:4551}: keep {item:16210}, Podrig takes it on the next stop at the {area:228}, at 22"] = "{npc:4551} : gardez {item:16210}, Podrig le prendra à la prochaine étape, à {area:228}, au niveau 22",
	-- {npc:11044} Doctor Martin Felben
	["{npc:11044}, in the Apothecarium"] = "{npc:11044}, dans l'Apothicarium",
	-- {npc:5204} Apothecary Zinge
	["{npc:5204}, in the Apothecarium"] = "{npc:5204}, dans l'Apothicarium",
	-- {npc:2055} Master Apothecary Faranell
	["{npc:2055}, beside Zinge"] = "",
	-- {npc:5204} Apothecary Zinge
	["{npc:5204}: Helbrim at the Crossroads, in the next guide"] = "{npc:5204} : Helbrim à la Croisée, au guide suivant",
	-- {npc:260093} Garen Largo · {area:1497} Undercity
	["{npc:260093}, the {area:1497}'s paladin trainer"] = "{npc:260093}, le maître des paladins de {area:1497}",

	-- Step 52: Brom Killian
	-- {npc:4598} Brom Killian · {zone:1458} Undercity
	["{npc:4598}, the mining trainer, works in the {zone:1458}."] = "{npc:4598}, le maître des mineurs, travaille à {zone:1458}.",
	-- {npc:4598} Brom Killian · {npc:265812} Eleanor Shackleton
	["{npc:4598}: Camping 101, from {npc:265812}'s campfire in Tirisfal"] = "{npc:4598} : Camping 101, au feu de camp de {npc:265812} à Tirisfal",

	-- Step 53: Basil Frye
	-- {npc:4605} Basil Frye · {zone:1458} Undercity
	["{npc:4605}, the blacksmithing trainer, works in the {zone:1458}."] = "{npc:4605}, le maître des forgerons, travaille à {zone:1458}.",
	-- {npc:4605} Basil Frye · {npc:265812} Eleanor Shackleton
	["{npc:4605}: Camping 101, from {npc:265812}'s campfire in Tirisfal"] = "{npc:4605} : Camping 101, au feu de camp de {npc:265812} à Tirisfal",

	-- Step 54: Graham Van Talen
	-- {npc:4586} Graham Van Talen · {zone:1458} Undercity
	["{npc:4586}, the engineering trainer, works in the {zone:1458}."] = "{npc:4586}, le maître des ingénieurs, travaille à {zone:1458}.",
	-- {npc:4586} Graham Van Talen · {npc:265812} Eleanor Shackleton
	["{npc:4586}: Camping 101, from {npc:265812}'s campfire in Tirisfal"] = "{npc:4586} : Camping 101, au feu de camp de {npc:265812} à Tirisfal",

	-- Step 55: Lady Sylvanas Windrunner
	-- {npc:10181} Lady Sylvanas Windrunner · {object:36126} Royal Quarter
	["{npc:10181} holds court in the {object:36126}."] = "{npc:10181} tient sa cour dans le {object:36126}.",
	-- {npc:10181} Lady Sylvanas Windrunner · {object:36126} Royal Quarter · {quest:93739} Exploring the Horde
	["Speak with {npc:10181}, in the {object:36126}: {quest:93739}"] = "Parlez à {npc:10181}, dans {object:36126} : {quest:93739}",
	-- {npc:10181} Lady Sylvanas Windrunner
	["Talk to {npc:10181}"] = "Parlez à {npc:10181}",

	-- Step 56: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "Zeppelin pour {zone:1454}",

	-- Step 57: Orgrimmar
	-- {zone:1454} Orgrimmar · {object:172982} Valley of Strength
	["{zone:1454}'s {object:172982}"] = "{object:172982} d'{zone:1454}",

	-- Step 58: Valley of Strength
	-- {npc:268701} Thatog · {object:172982} Valley of Strength
	["Walk in through the main gate. {npc:268701} stands in the {object:172982}."] = "Entrez par la grande porte. {npc:268701} se tient dans la {object:172982}.",

	-- Step 61: Neeru Fireblade
	-- {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {npc:3216} Neeru Fireblade · {npc:4949} Thrall
	-- was: ["{area:263} of Shadow is the canyon under the {object:172982}; {npc:3216} stands at its far end."] = "{area:263} de l'ombre est le canyon sous {object:172982} ; {npc:3216} se tient tout au bout."
	["The {object:172960} is the canyon under the {object:172982}; {npc:3216} stands at its far end. Tell him what {npc:4949} found."] = "",

	-- Step 62: Neeru Fireblade
	-- {area:2437} Ragefire Chasm · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {npc:3216} Neeru Fireblade
	["For your {area:2437} run: the {object:172960} is the canyon under the {object:172982}; {npc:3216} stands at its far end, next to the {area:2437} portal."] = "Pour votre expédition dans {area:2437} : {object:172960} est le canyon sous {object:172982} ; {npc:3216} se tient tout au fond, à côté du portail de {area:2437}.",

	-- Step 63: Ragefire Chasm
	-- {area:2437} Ragefire Chasm · {object:172960} Cleft of Shadow · {npc:3216} Neeru Fireblade · {npc:11520} Taragaman the Hungerer · {npc:11518} Jergosh the Invoker · {quest:5726} Hidden Enemies
	-- was: ["{area:2437} is a dungeon for a group of five, about levels 13 to 18, and a full run takes 30 to 45 minutes. Its portal is in the {object:172960}, beside {npc:3216}.\nInside: past Oggleflint and his troggs, {npc:11520} waits in the lava cave and drops his heart. {npc:11518} and Bazzalan, further in, are for {npc:4949}'s Hidden Enemies, which this route leaves out."] = "{area:2437} est un donjon pour un groupe de cinq, vers les niveaux 13 à 18, et une expédition complète prend de 30 à 45 minutes. Son portail se trouve dans {object:172960}, à côté de {npc:3216}.\nÀ l'intérieur : après Oggleflint et ses troggs, {npc:11520} attend dans la grotte de lave et lâche son cœur. {npc:11518} et Bazzalan, plus loin, sont pour la quête Ennemis cachés de {npc:4949}, que cet itinéraire laisse de côté."
	["{area:2437} is a dungeon for a group of five, about levels 13 to 18, and a full run takes 30 to 45 minutes. Its portal is in the {object:172960}, beside {npc:3216}.\nInside: past Oggleflint and his troggs, {npc:11520} waits in the lava cave and drops his heart. {npc:11518} and Bazzalan, further in, are for {quest:5726}' Ragefire part, which this route leaves out."] = "",

	-- Step 64: Neeru Fireblade
	-- {npc:3216} Neeru Fireblade
	["Back out through the portal: {npc:3216} stands beside it."] = "Ressortez par le portail : {npc:3216} se tient à côté.",

	-- Step 68: Sayoc
	-- {spell:197} Two-Handed Axes · {npc:11868} Sayoc · {object:172958} Valley of Honor
	["While you're here: learn {spell:197} from {npc:11868} ({object:172958}, 10 silver); two-handers level a Paladin fastest."] = "Pendant que vous y êtes : apprenez {spell:197} auprès de {npc:11868} ({object:172958}, 10 pièces d'argent) ; les armes à deux mains font progresser un Paladin le plus vite.",

	-- Step 70: Valley of Wisdom
	-- {npc:268684} Thra · {npc:268682} Migi · {object:172957} Valley of Wisdom · {area:362} Razor Hill · {area:379} Far Watch Post
	-- plural, as words: Smooth Boulders = {item:277952} Smooth Boulder
	-- was: ["{npc:268684} and {npc:268682} sit behind Grommash Hold in the {object:172957}; the Smooth Boulders lie around them. The next guide walks from here to {area:379} and the Crossroads."] = "{npc:268684} et {npc:268682} sont assis derrière le fort Grommash, dans la {object:172957} ; les Rochers lisses se trouvent autour d'eux. Le prochain guide va d'ici à pied jusqu'au {area:379} et à la Croisée."
	["{npc:268684} and {npc:268682} sit behind Grommash Hold in the {object:172957}; the Smooth Boulders lie around them. The next guide walks from here to {area:362}, then {area:379} and the Crossroads."] = "",

	-- Step 71: Thrall
	-- {npc:4949} Thrall · {npc:268684} Thra · {npc:268682} Migi
	["{npc:4949} waits in Grommash Hold, beside {npc:268684} and {npc:268682}."] = "",

	-- Step 72: Zor Lonetree
	-- {npc:4047} Zor Lonetree · {npc:4049} Seereth Stonebreak
	["{npc:4047}: {npc:4049}, on the road into Stonetalon in the next guide"] = "{npc:4047} : {npc:4049}, sur la route qui entre dans les Serres-Rocheuses, au guide suivant",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At the {area:2362}"] = "À {area:2362}",
	-- ["Back north-west up the road to the {area:228}."] = "Remontez la route vers le nord-ouest jusqu'à {area:228}.",
	-- ["Back to {area:130}"] = "Retour à la {area:130}",
	-- ["Below ground"] = "Sous terre",
	-- ["Cast Teleport: {zone:1450}; {npc:11802} is in {area:2361}. The Shrine Baubles lie on the bed of {area:656} and fade within minutes: swim one straight to the {area:2362} on the north-west shore, use it there and speak to {npc:11799}."] = "Lancez Téléportation : {zone:1450} ; {npc:11802} est à {area:2361}. Les Colifichets du sanctuaire reposent au fond de {area:656} et disparaissent en quelques minutes : nagez avec l'un d'eux directement jusqu'à {area:2362}, sur la rive nord-ouest, utilisez-le là-bas et parlez à {npc:11799}.",
	-- ["Cast {spell:18960}"] = "Lancez {spell:18960}",
	-- ["Cast {spell:18960}; {npc:11802} is in {area:2361}. The Shrine Baubles lie on the bed of {area:656} and fade within minutes: swim one straight to the {area:2362} on the north-west shore, use it there and speak to {npc:11799}."] = "Lancez {spell:18960} ; {npc:11802} est à {area:2361}. Les Colifichets du sanctuaire reposent au fond du {area:656} et disparaissent en quelques minutes : nagez avec l'un d'eux directement jusqu'au {area:2362}, sur la rive nord-ouest, utilisez-le là-bas et parlez à {npc:11799}.",
	-- ["Druid trainer"] = "Maître des druides",
	-- ["Fly to {area:1638}"] = "Prendre un vol pour {area:1638}",
	-- ["Fly to {area:1638}: {npc:3033} trains you on {area:1639}. Skyborne: fly back to {zone:1454} for the zeppelin afterwards."] = "Volez jusqu'à {area:1638} : {npc:3033} vous entraîne sur {area:1639}. Éolides : revolez ensuite à {zone:1454} pour le zeppelin.",
	-- ["Fly to {area:392}"] = "Prendre un vol pour {area:392}",
	-- ["Follow the lake shore south from the murlocs: the {object:1593} lies at the ferry landing, on the way to {area:233}."] = "Suivez la rive du lac vers le sud depuis les murlocs : le {object:1593} se trouve à l'embarcadère du bac, sur le chemin d'{area:233}.",
	-- ["Follow the lake shore south-east and swim out to {area:172}. Rot Hide gnolls cover the island; every type drops ichor. Stay out of {area:235} on its north side unless you go for the optional niche: the gnolls there are level 18-22."] = "Longez la rive du lac vers le sud-est et nagez jusqu'à l'{area:172}. Les gnolls Poil-Putride couvrent l'île ; chaque type lâche de l'ichor. N'entrez pas dans le {area:235} au nord, sauf pour la niche facultative : les gnolls y sont de niveau 18-22.",
	-- ["Follow the lake shore south-east and swim out to {area:172}. {npc:14235} Hide gnolls cover the island; every type drops ichor. Stay out of {area:235} on its north side unless you go for the optional niche: the gnolls there are level 18-22."] = "Suivez la rive du lac vers le sud-est et nagez jusqu'à {area:172}. Les gnolls Poil-Putride ({npc:14235}) couvrent l'île ; chaque type lâche de l'ichor. Évitez {area:235}, au nord de l'île, sauf pour l'objectif optionnel : les gnolls y sont de niveau 18-22.",
	-- ["Follow the road north out of Silverpine into {zone:1420} and east to the zeppelin towers outside the {area:153}. Take the zeppelin to {zone:1454}."] = "Suivez la route vers le nord hors de la forêt des Pins argentés, dans {zone:1420}, puis vers l'est jusqu'aux tours des zeppelins devant {area:153}. Prenez le zeppelin pour {zone:1454}.",
	-- ["Follow the road north out of Silverpine into {zone:1420} and on to {area:159}: {npc:246152} trains Paladins there. The zeppelin towers are a short walk south down the road."] = "Suivez la route vers le nord hors de la forêt des Pins argentés, dans {zone:1420}, jusqu'à {area:159} : {npc:246152} y entraîne les paladins. Les tours des zeppelins sont à courte distance au sud par la route.",
	-- ["From the {area:380}, follow the road north-east to {area:1637} and walk in by the main gate. {npc:3310}, the wind rider master, stands on the tower in the {object:172982}."] = "Depuis {area:380}, suivez la route vers le nord-est jusqu'à {area:1637} et entrez par la porte principale. {npc:3310}, le maître des coursiers du vent, se tient sur la tour de {object:172982}.",
	-- ["From the {area:380}, follow the road north-east to {zone:1454} and walk in by the main gate. {npc:3310}, the wind rider master, stands on the tower in the {object:172982}."] = "Depuis la {area:380}, suivez la route vers le nord-est jusqu'à {zone:1454} et entrez par la grande porte. {npc:3310}, le maître des coursiers du vent, se tient sur la tour, dans la {object:172982}.",
	-- ["Hearth to the {area:228}"] = "Pierre de foyer vers {area:228}",
	-- ["Hearth to {area:228}"] = "Pierre de foyer vers le {area:228}",
	-- ["Into Silverpine"] = "Vers la forêt des Pins argentés",
	-- ["Keep it: {npc:2216} in {area:272}, a later guide"] = "Gardez-la : {npc:2216} à {area:272}, dans un guide ultérieur",
	-- ["Keep south along the shore from the ferry to {area:233}. Protectors guard the outskirts and Mages the town; both drop pendants. Careful: each Mage (15) fights with a {npc:2540} (15) beside it: pull one Mage at a time from the outskirts. Stay out of the middle, where {npc:2120} (22) stands."] = "Continuez vers le sud le long de la rive depuis le bac jusqu'à {area:233}. Des Protecteurs gardent les abords et des Mages la ville ; les deux lâchent des pendentifs. Attention : chaque Mage (15) combat avec un {npc:2540} (15) à ses côtés : attirez un Mage à la fois depuis les abords. Restez hors du centre, où se tient {npc:2120} (22).",
	-- ["Level 16.51"] = "Niveau 16.51",
	-- ["Moonrage Bloodhowlers"] = "Hurle-sang Ragelune",
	-- ["Mottled Worgs prowl the hills around the house. Then walk south along the lake shore: the Vile Fin Shredders and Tidehunters there drop the murloc eyes."] = "Les Worgs chamarrés rôdent sur les collines autour de la maison. Marchez ensuite vers le sud le long de la rive du lac : les Déchiqueteurs et les Chasse-marée Aileron noir y lâchent les yeux de murloc.",
	-- ["North again to the Yoricks' house. {quest:425} lurks a short walk west of it."] = "Retournez au nord jusqu'à la maison des Yorick. {quest:425} rôde à courte distance à l'ouest.",
	-- ["North of the {area:228}. Nightlash haunts the {area:240}: kill it, then walk across the field."] = "Au nord de {area:228}. Cinglenuit hante {area:240} : tuez-le, puis traversez le champ.",
	-- ["North-east of the refugees, the Ravenclaw Drudgers and Guardians haunt the ruins of {quest:516} in the south-east of the forest."] = "Au nord-est des réfugiés, les Manouvriers et les Gardiens Ravenclaw hantent les ruines de {quest:516}, au sud-est de la forêt.",
	-- ["Only if {npc:1938} gave you {quest:98298}: the Bloodhowlers prowl the woods south-west of {area:233}, east of Pyrewood; they drop the {item:280375}."] = "Seulement si {npc:1938} vous a donné {quest:98298} : les Hurle-sang rôdent dans les bois au sud-ouest de {area:233}, à l'est de Bois-du-Bûcher ; ils lâchent {item:280375}.",
	-- ["Paladin trainer"] = "Maître des paladins",
	-- ["Road to Silverpine"] = "Route de la forêt des Pins argentés",
	-- ["South-east down the road to {area:233}. Protectors guard the outskirts and Mages the town; both drop pendants. Wizards and Watchers patrol the roads around it. Stay out of the middle, where {npc:2120} stands."] = "Descendez la route vers le sud-est jusqu'à {area:233}. Les Protecteurs de Dalaran gardent les abords et les Mages de Dalaran la ville ; les deux lâchent des pendentifs. Des Sorciers et des Gardiens de Dalaran patrouillent sur les routes alentour. Évitez le centre, où se tient {npc:2120}.",
	-- ["South-west of Ambermill, the Ravenclaw Drudgers and Guardians haunt the ruins of {quest:516} in the south-east of the forest."] = "Au sud-ouest de Moulin-de-l'Ambre, les manouvriers et gardiens Ravenclaw hantent les ruines de {quest:516}, au sud-est de la forêt.",
	-- ["South-west of Ambermill, the Ravenclaw Drudgers and Guardians haunt the ruins of {quest:516} in the south-east of the forest.\nCareful: The cave passages are narrow, so it is easy to pull extra mobs. Three mobs guard the entrance, and one of them walks a short patrol away from the other two."] = "Au sud-ouest de Moulin-de-l'Ambre, les Manouvriers et les Gardiens Ravenclaw hantent les ruines de {quest:516}, au sud-est de la forêt.\nAttention : les passages de la grotte sont étroits, il est facile d'attirer des monstres en plus. Trois monstres gardent l'entrée, et l'un d'eux fait une courte patrouille à l'écart des deux autres.",
	-- ["Take the road north toward {area:85}: the Yoricks' house at {area:238} is on the way. {quest:425} lurks a short walk west of it."] = "Prenez la route vers le nord en direction des {area:85} : la maison des Yorick, à {area:238}, est sur le chemin. {quest:425} rôde à quelques pas à l'ouest.",
	-- ["The Sickly and Haggard Refugees shamble along the road south of Pyrewood toward the {area:230}."] = "Les Réfugiés malades et hagards errent sur la route au sud de Bois-du-Bûcher, vers {area:230}.",
	-- ["The Vile Fin Lakestalkers and Oracles sit on the lake shore south of the {area:237}, east of the {area:228}."] = "Les Rôdeurs lacustres et les Oracles Aileron noir se trouvent sur la rive du lac au sud de {area:237}, à l'est de {area:228}.",
	-- ["The cattails and speargrass grow along the water in the {object:172958}, east of the {object:172959}."] = "Les quenouilles et les herbes-lances poussent au bord de l'eau dans {object:172958}, à l'est de {object:172959}.",
	-- ["The refugees"] = "Les réfugiés",
	-- ["The zeppelin lands at the towers outside the {area:153}. Walk west along the road past the ruins and south into {zone:1421}; follow the road to the {area:228}."] = "Le zeppelin se pose aux tours devant {area:153}. Marchez vers l'ouest le long de la route au-delà des ruines, puis vers le sud dans {zone:1421} ; suivez la route jusqu'à {area:228}.",
	-- ["The zeppelin towers stand just outside {zone:1454}'s main gate. Take the zeppelin to {zone:1420} (the other one goes to {object:3202})."] = "Les tours des zeppelins se dressent juste devant la porte principale d'{zone:1454}. Prenez le zeppelin pour {zone:1420} (l'autre va à {object:3202}).",
	-- ["The {area:228}"] = "{area:228}",
	-- ["The {object:1593} lies at the ferry landing on the lake shore east of the {area:228}."] = "{object:1593} se trouve à l'embarcadère du bac, sur la rive du lac à l'est de {area:228}.",
	-- ["The {object:177790} lies on the coast west of the {area:240}. It holds the {item:15882} for Trial of the Sea Lion."] = "{object:177790} se trouve sur la côte à l'ouest du {area:240}. Il contient {item:15882} pour L'épreuve du lion de mer.",
	-- ["To {area:1637}"] = "Vers {area:1637}",
	-- ["To {zone:1454}"] = "Vers {zone:1454}",
	-- ["Top up here to level 16.51 before the hand-ins at {area:239}: they take you to level 17."] = "Montez ici jusqu'au niveau 16.51 avant de rendre les quêtes ({area:239}) : elles vous font passer au niveau 17.",
	-- ["Walk in through the main gate. {npc:268701} stands in the {object:172982}; {object:173016} is a few steps north."] = "Entrez par la porte principale. {npc:268701} se tient dans {object:172982} ; {object:173016} est à quelques pas au nord.",
	-- ["Worgs and murlocs"] = "Worgs et murlocs",
	-- ["Zeppelin to {zone:1420}"] = "Zeppelin pour {zone:1420}",
	-- ["Zeppelin tower"] = "Tour du zeppelin",
	-- ["grind on {npc:1888}"] = "tuez en boucle : {npc:1888}",
	-- ["grind on {npc:1909} at {area:1338}, {area:130}"] = "tuez en boucle : {npc:1909} à {area:1338}, {area:130}",
	-- ["grind on {npc:1909} at {area:1338}, {zone:1421}"] = "tuez des {npc:1909} à {area:1338}, {zone:1421}",
	-- ["grind on {npc:1914}"] = "tuez en boucle : {npc:1914}",
	-- ["grind on {npc:1940}"] = "tuez en boucle : {npc:1940}",
	-- ["grind on {npc:1983}"] = "tuez en boucle : {npc:1983}",
	-- ["the {area:228}"] = "le {area:228}",
	-- ["{area:130}: kill these as you meet them"] = "{area:130} : tuez-les au passage",
	-- ["{area:1338} shore"] = "Rive de {area:1338}",
	-- ["{area:228} is the Forsaken crypt-town in the middle of the forest. Everyone you need stands around the crypt entrance; {npc:2226}, the bat handler, is just east of it.\nSwim back and follow the road west to the {area:228}."] = "Le {area:228} est la ville-crypte des Réprouvés, au milieu de la forêt. Tous ceux dont vous avez besoin se tiennent autour de l'entrée de la crypte ; {npc:2226}, le dresseur de chauves-souris, est juste à l'est.\nRetournez à la nage et suivez la route vers l'ouest jusqu'au {area:228}.",
	-- ["{area:233} comes later, down the lake shore"] = "{area:233} viendra plus tard, en descendant la rive du lac",
	-- ["{area:2437} is a dungeon for a group of five, about levels 13 to 18, and a full run takes 30 to 45 minutes. Its portal is in the {object:172960}, beside {npc:3216}.\nInside: past Oggleflint and his troggs, {npc:11520} waits in the lava cave and drops his heart. {npc:11518} and Bazzalan, further in, are for {npc:4949}'s Hidden Enemies, which this route leaves out."] = "{area:2437} est un donjon pour un groupe de cinq, vers les niveaux 13 à 18, et une expédition complète prend de 30 à 45 minutes. Son portail se trouve dans {object:172960}, à côté de {npc:3216}.\nÀ l'intérieur : après Oggleflint et ses troggs, {npc:11520} attend dans la grotte de lave et lâche son cœur. {npc:11518} et Bazzalan, plus loin, sont pour la quête Ennemis cachés de {npc:4949}, que cet itinéraire laisse de côté.",
	-- ["{area:263} of Shadow is the canyon under the {object:172982}; {npc:3216} stands at its far end."] = "{area:263} de l'ombre est le canyon sous {object:172982} ; {npc:3216} se tient tout au bout.",
	-- ["{area:392} flight master"] = "Maître de vol de {area:392}",
	-- ["{item:15877}, from a {object:177785} in the lake"] = "{item:15877}, dans un {object:177785} au fond du lac",
	-- ["{item:3317}: a rare drop from the gnolls"] = "{item:3317} : butin rare des gnolls",
	-- ["{item:3354} along the way to the {area:228}"] = "{item:3354} sur le chemin du {area:228}",
	-- ["{item:3354} on the way"] = "{item:3354} en chemin",
	-- ["{npc:11066}, the enchanting trainer, works in the Drag."] = "{npc:11066}, le maître des enchanteurs, travaille dans la Herse.",
	-- ["{npc:11798} in {area:2361} flies druids there; then fly on to {zone:1454} for the zeppelin"] = "{npc:11798}, à {area:2361}, y emmène les druides ; volez ensuite jusqu'à {zone:1454} pour le zeppelin",
	-- ["{npc:11799}, at the {area:2362}"] = "{npc:11799}, à {area:2362}",
	-- ["{npc:1499} in {area:159}, on the way to the zeppelin at the end"] = "{npc:1499} à {area:159}, sur le chemin du zeppelin à la fin",
	-- ["{npc:1769} on the way"] = "{npc:1769} en chemin",
	-- ["{npc:1938}: take it if he offers it; it may follow his {quest:98298} series, which the route does not run"] = "{npc:1938} : prenez-la s'il la propose ; elle peut faire suite à sa série {quest:98298}, que l'itinéraire ne suit pas",
	-- ["{npc:2121}: {quest:516}, on the south loop"] = "{npc:2121} : {quest:516}, sur la boucle sud",
	-- ["{npc:246152} trains Paladins in {area:159}, a short walk north up the road from the zeppelin towers. Come back down the same road for Silverpine."] = "{npc:246152} entraîne les paladins à {area:159}, à courte distance au nord par la route depuis les tours des zeppelins. Redescendez la même route pour la forêt des Pins argentés.",
	-- ["{npc:246344} in {zone:1456}; {zone:1454} has no paladin trainer"] = "{npc:246344} aux {zone:1456} ; {zone:1454} n'a pas de maître des paladins",
	-- ["{npc:268684} and {npc:268682} sit behind Grommash Hold in the {object:172957}; the Smooth Boulders lie around them. The next guide walks from here to {area:379} and the Crossroads."] = "{npc:268684} et {npc:268682} sont assis derrière le fort Grommash, dans la {object:172957} ; les Rochers lisses se trouvent autour d'eux. Le prochain guide va d'ici à pied jusqu'au {area:379} et à la Croisée.",
	-- ["{npc:3034} in {zone:1412}; {zone:1454} has no druid trainer"] = "{npc:3034} en {zone:1412} ; {zone:1454} n'a pas de maître des druides",
	-- ["{npc:3348} and {npc:3347} run the alchemy shop in the {object:172959}; {npc:11046} is next door."] = "{npc:3348} et {npc:3347} tiennent la boutique d'alchimie dans {object:172959} ; {npc:11046} est juste à côté.",
	-- ["{npc:3365}, the leatherworking trainer, works in the {object:172958}."] = "{npc:3365}, le maître des travailleurs du cuir, travaille dans {object:172958}.",
	-- ["{npc:3404}, the herbalism trainer, keeps her shop in the Drag."] = "{npc:3404}, la maîtresse des herboristes, tient sa boutique dans la Herse.",
	-- ["{npc:4551}: keep {item:16210}, Podrig takes it on the ride through the {area:228} at 22"] = "{npc:4551} : gardez {item:16210}, Podrig le prendra lors du trajet par {area:228} au niveau 22",
	-- ["{npc:6018} stands in the {object:172961} on the city's west side."] = "{npc:6018} se tient dans {object:172961}, à l'ouest de la ville.",
	-- ["{npc:7088}, the skinning trainer, stands in the {object:172958}."] = "{npc:7088}, le maître des dépeceurs, se tient dans {object:172958}.",
	-- ["{object:112888}, inside the keep"] = "{object:112888}, dans le donjon",
	-- ["{object:112888}, inside the keep; upstairs"] = "{object:112888}, dans le fort ; à l'étage",
	-- ["{object:1599}, just east of the keep"] = "{object:1599}, juste à l'est du donjon",
	-- ["{object:173016} is a few steps north.\nThe {object:172960} is the canyon under the {object:172982}; {quest:829} stands at its far end."] = "La {object:173016} est à quelques pas au nord.\n{object:172960} est le canyon sous la {object:172982} ; {quest:829} se tient tout au fond.",
	-- ["{quest:6127}: {area:384}, next guide"] = "{quest:6127} : {area:384}, guide suivant",
	-- ["{zone:1454} class quests"] = "Quêtes de classe à {zone:1454}",
}
