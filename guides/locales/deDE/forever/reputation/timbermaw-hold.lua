-- German (deDE): the guide forever/reputation/timbermaw-hold (forever/reputation/timbermaw-hold.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Timbermaw Hold Reputation"] = "Ruf: Holzschlundfeste",
	["Safe passage through the tunnels, agility enchants and furbolg recipes; the trinket at Exalted."] = "Sicherer Durchgang durch die Tunnel, Verzauberungen für Beweglichkeit und Furbolg-Rezepte; das Schmuckstück bei Ehrfürchtig.",
	["Recipes for Leatherworkers, Tailors, Enchanters and Alchemists from Friendly to Revered"] = "Rezepte für Lederer, Schneider, Verzauberer und Alchemisten von Freundlich bis Respektvoll",

	-- Step 1: Grazle
	-- {faction:576} Timbermaw Hold · {npc:11554} Grazle · {npc:15395} Nafien · {npc:11556} Salfa · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["{faction:576} starts at Hostile (2,500 of 3,000), so its furbolgs attack you in their tunnels; {npc:11554}, {npc:15395} and {npc:11556} talk to everyone. {npc:11554} waits by the road in the south of {zone:1448}, near the {area:2479}. Every Deadwood and Winterfall furbolg you kill gives 5 reputation up to the last point of Honored, so the quests below pay twice. The Legacy perk Diplomat adds up to 10% to every gain."] = "{faction:576} beginnt bei Feindselig (2.500 von 3.000), ihre Furbolgs greifen dich also in ihren Tunneln an; {npc:11554}, {npc:15395} und {npc:11556} reden mit jedem. {npc:11554} wartet an der Straße im Süden von {zone:1448}, nahe {area:2479}. Jeder Deadwood- und Winterquell-Furbolg, den du tötest, gibt 5 Ruf bis zum letzten Punkt von Wohlwollend, die Quests unten zahlen also doppelt. Der Vermächtnis-Vorteil „Diplomat“ fügt jedem Gewinn bis zu 10% hinzu.",

	-- Step 2: Deadwood Village
	-- {zone:1448} Felwood · {item:21377} Deadwood Headdress Feather · {npc:9464} Overlord Ror · {npc:14342} Ragepaw
	["The Deadwood furbolgs (level 48-50) hold the village at the south end of {zone:1448}. Keep every {item:21377}: they are worth 10 reputation each later and never stop counting. {npc:9464} (15 reputation) and the rare {npc:14342} (25) live here and count until Exalted. Forever pays quests in full at any level; in Classic grey mobs gave about a fifth, about 1 a kill for these furbolgs at 60. Do it while leveling if you can."] = "Die Deadwood-Furbolgs (Stufe 48-50) halten das Dorf am Südende von {zone:1448}. Behalte jedes {item:21377}: Sie sind später je 10 Ruf wert und hören nie auf zu zählen. {npc:9464} (15 Ruf) und der seltene {npc:14342} (25) leben hier und zählen bis Ehrfürchtig. Forever zahlt Quests auf jeder Stufe voll; in Classic gaben graue Gegner etwa ein Fünftel, bei diesen Furbolgs auf 60 etwa 1 pro Kill. Mach es beim Leveln, wenn du kannst.",
	-- {npc:14342} Ragepaw
	["{npc:14342}, rare"] = "{npc:14342}, selten",

	-- Step 3: Back to Grazle
	-- {npc:11554} Grazle
	["Back to {npc:11554}"] = "Zurück zu {npc:11554}",

	-- Step 4: Nafien
	-- {npc:15395} Nafien · {zone:1448} Felwood
	["{npc:15395} stands at the {zone:1448} mouth of the Timbermaw tunnel, at the top of the road in the north of {zone:1448}."] = "{npc:15395} steht an der Mündung des Holzschlund-Tunnels auf der Seite von {zone:1448}, oben an der Straße im Norden von {zone:1448}.",

	-- Step 5: Felpaw Village
	-- {npc:9462} Chieftain Bloodmaw
	-- plural, as words: Deadwood Avengers = {npc:7157} Deadwood Avenger
	["The northern Deadwood camp just south of the tunnel, its Deadwood Avengers up to level 55. They drop feathers about half the time: the best feather spot. {npc:9462} (up to level 56) gives 15 until Exalted. At 53 pull them one at a time."] = "Das nördliche Totenwald-Lager direkt südlich des Tunnels, seine Totenwald-Rächer bis Stufe 55. Sie lassen etwa in der Hälfte der Fälle Federn fallen: der beste Federplatz. {npc:9462} (bis Stufe 56) gibt 15 bis Ehrfürchtig. Zieh sie auf 53 einzeln.",

	-- Step 6: Back to Nafien
	-- {npc:15395} Nafien
	["Back to {npc:15395}"] = "Zurück zu {npc:15395}",
	-- {quest:8460} Timbermaw Ally
	["These quests and their kills bring you just past Unfriendly (500 from the start). If {quest:8460} paid you less (at level 60 in Classic: 30), kill about 40 more northern Deadwood. From Unfriendly the Timbermaw in the tunnel leave you alone."] = "Diese Quests und ihre Kills bringen dich knapp über Unfreundlich (500 vom Start). Zahlte dir {quest:8460} weniger (auf Stufe 60 in Classic: 30), töte etwa 40 weitere nördliche Deadwood. Ab Unfreundlich lassen dich die Holzschlunds im Tunnel in Ruhe.",

	-- Step 7: Salfa
	-- {zone:1452} Winterspring · {npc:11556} Salfa
	["Walk through the tunnel to its {zone:1452} mouth; {npc:11556} stands just outside. Do not attack any Timbermaw: each one costs 25 reputation."] = "Geh durch den Tunnel zu seiner Mündung bei {zone:1452}; {npc:11556} steht gleich draußen. Greife keinen Holzschlund an: Jeder kostet 25 Ruf.",

	-- Step 8: Unfriendly to Neutral
	["Unfriendly to Neutral"] = "Unfreundlich bis Neutral",
	-- {quest:8464} Winterfall Activity · {zone:1448} Felwood · {area:2246} Frostfire Hot Springs · {area:2243} Timbermaw Post · {npc:11556} Salfa · {area:2244} Winterfall Village · {item:21383} Winterfall Spirit Beads
	-- was: ["Unfriendly to Neutral is 3,000: about 540 more kills after these quests. Three camps: the northern Deadwood by the {zone:1448} mouth of the tunnel; the Winterfall camps around {area:2246} and {area:2243}, just south and south-east of {npc:11556} (Pathfinders give 6 a kill, Den Watchers and Totemics 5, the shortest walk to a turn-in); and {area:2244} in the east. Pick the least crowded. Keep all feathers and beads."] = "Von Unfreundlich bis Neutral sind es 3.000: nach diesen Quests etwa 540 weitere Kills. Drei Lager: das nördliche Deadwood an der Mündung des Tunnels bei {zone:1448}; die Winterquell-Lager um {area:2246} und {area:2243}, knapp südlich und südöstlich von {npc:11556} (Pathfinders geben 6 pro Kill, Den Watchers und Totemics 5, der kürzeste Weg zu einer Abgabe); und {area:2244} im Osten. Such dir das am wenigsten überfüllte aus. Behalte alle Federn und Perlen."
	["Unfriendly to Neutral is 3,000: about 570 more kills after these quests ({quest:8464}'s 150 comes later, at 58). Three camps: the northern Deadwood by the {zone:1448} mouth of the tunnel; the Winterfall camps around {area:2246} and {area:2243}, just south and south-east of {npc:11556} (Pathfinders give 6 a kill, Den Watchers and Totemics 5, the shortest walk to a turn-in); and {area:2244} in the east. Pick the least crowded. Keep all feathers; {item:21383} do not drop until {quest:8464} is handed in."] = "Von Unfreundlich zu Neutral sind es 3.000: etwa 570 weitere Kills nach diesen Quests (die 150 von {quest:8464} kommen später, auf 58). Drei Lager: das nördliche Totenwald-Lager am Eingang des Tunnels in {zone:1448}; die Winterquell-Lager um {area:2246} und {area:2243}, direkt südlich und südöstlich von {npc:11556} (Pathfinders geben 6 pro Kill, Höhlenwächter und Totemics 5, der kürzeste Weg zu einer Abgabe); und {area:2244} im Osten. Such dir das am wenigsten besuchte aus. Behalte alle Federn; {item:21383} fallen erst, wenn {quest:8464} abgegeben ist.",
	-- plural, as words: Deadwood Headdress Feathers = {item:21377} Deadwood Headdress Feather
	["Deadwood Headdress Feathers: keep them"] = "Deadwood Headdress Feathers: behalte sie",
	-- {area:2246} Frostfire Hot Springs
	-- plural, as words: Winterfall Pathfinders = {npc:7442} Winterfall Pathfinder
	["Winterfall Pathfinders, {area:2246}"] = "Winterquell-Pathfinders, {area:2246}",

	-- Step 9: Deadwood Ritual Totem
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {zone:1448} Felwood
	-- plural, as words: Mana Potions = {item:3827} Mana Potion
	["The northern Deadwood rarely drop a {quest:8470} (about 3%). From Neutral, {npc:11558} takes it in the tunnel, on the {zone:1448} side: 150 reputation and two Major Healing and Mana Potions."] = "Das nördliche Deadwood lässt selten eine {quest:8470} fallen (etwa 3%). Ab Neutral nimmt {npc:11558} sie im Tunnel auf der Seite von {zone:1448} an: 150 Ruf und zwei Große Heil- und Manatränke.",

	-- Step 10: Kernda: the Deadwood totem
	-- {npc:11558} Kernda
	["{npc:11558}: the Deadwood totem"] = "{npc:11558}: das Totem der Totenwaldfelle",

	-- Step 11: Winterfall Ritual Totem
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda
	-- plural, as words: Mana Potions = {item:3827} Mana Potion
	["The Winterfall furbolgs rarely drop a {quest:8471} (3-4%). {npc:11558} takes it in the tunnel too: 150 reputation and three Major Healing and Mana Potions."] = "Die Winterquell-Furbolgs lassen selten eine {quest:8471} fallen (3-4%). {npc:11558} nimmt sie ebenfalls im Tunnel an: 150 Ruf und drei Große Heil- und Manatränke.",

	-- Step 12: Kernda: the Winterfall totem
	-- {npc:11558} Kernda
	["{npc:11558}: the Winterfall totem"] = "{npc:11558}: das Totem der Winterfelle",

	-- Step 13: To Azshara
	-- {zone:1447} Azshara
	["To {zone:1447}"] = "Nach {zone:1447}",
	-- {area:1225} Ursolan · {zone:1447} Azshara · {npc:11555} Gorn One Eye · {faction:576} Timbermaw Hold · {area:1237} Valormok · {area:3137} Talrendis Point · {npc:235903} Ekkal
	["Neutral opens {area:1225}, the camp of the Blackmaw furbolgs in northern {zone:1447}: their quests and {npc:11555}'s in {faction:576} are levels 53-55, about 50,000 experience below level 60, all outdoors. Below Neutral the Blackmaw attack you. The nearest flight masters are {area:1237} (Horde) and {area:3137} (Alliance); {npc:235903} camps by the road between them and {area:1225}."] = "Neutral erschließt {area:1225}, das Lager der Schwarzmaul-Furbolgs im Norden von {zone:1447}: ihre Quests und die von {npc:11555} in {faction:576} sind Stufe 53-55, etwa 50.000 Erfahrung unter Stufe 60, alles draußen. Unter Neutral greifen die Schwarzmaul dich an. Die nächsten Flugmeister sind {area:1237} (Horde) und {area:3137} (Allianz); {npc:235903} lagert an der Straße zwischen ihnen und {area:1225}.",
	-- {npc:235903} Ekkal
	["{npc:235903}'s camp"] = "{npc:235903}s Lager",

	-- Step 14: Ekkal
	-- {npc:235903} Ekkal · {zone:1447} Azshara · {area:1219} Legashi Encampment
	-- plural, as words: Legashi Satyrs = {npc:6200} Legashi Satyr
	["{npc:235903} camps by the road in the middle of {zone:1447}. His satyrs come first: the Legashi Satyrs, Rogues and Hellcallers (51-53) of the {area:1219}, north-east of him."] = "{npc:235903} lagert an der Straße in der Mitte von {zone:1447}. Seine Satyrn kommen zuerst: die Satyrn der Legashi, ihre Schurken und Höllenrufer (51-53) vom {area:1219}, nordöstlich von ihm.",

	-- Step 15: The Legashi Encampment
	-- {area:1219} Legashi Encampment
	["The {area:1219}"] = "Das {area:1219}",

	-- Step 18: Ursolan
	-- {area:1225} Ursolan · {npc:235909} Furze · {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["Ride north up the road to {area:1225}. {npc:235909} sits on the camp's south-east side; {npc:236573} and {npc:235906} stand together on its west side."] = "Reite die Straße nach Norden zu {area:1225}. {npc:235909} sitzt an der Südostseite des Lagers; {npc:236573} und {npc:235906} stehen zusammen an seiner Westseite.",

	-- Step 19: The Legashi Cauldron
	-- {object:506307} Legashi Cauldron (no name in this language: may be words)
	["The {object:506307}"] = "Der {object:506307}",
	-- {area:1219} Legashi Encampment
	["Ride east to the {area:1219}: the satyrs' cauldron stands in the middle of their camp."] = "Reite nach Osten zum {area:1219}: Der Kessel der Satyrn steht in der Mitte ihres Lagers.",

	-- Step 20: The Legashi Encampment
	["Any of the encampment's satyrs may carry the recipe."] = "Jeder Satyr im Lager kann das Rezept haben.",

	-- Step 22: Satyrweed
	-- plural, as words: Satyrweed Brambles = {object:507746} Satyrweed Bramble
	["The Satyrweed Brambles grow all around the encampment."] = "Die Satyrkraut-Dornen wachsen rings um das Lager.",

	-- Step 23: Korsa
	-- {area:16234} Legashi Stronghold · {npc:236770} Korsa
	["East to the {area:16234}: {npc:236770}, the missing Blackmaw scout, waits outside it."] = "Nach Osten zum {area:16234}: {npc:236770}, der vermisste Schwarzmaul-Kundschafter, wartet draußen.",

	-- Step 24: Graal
	-- {npc:237007} Graal · {npc:235892} Prince Halanox
	["{npc:237007} is held at the north end of the stronghold: free {npc:237007} and see the breakout through. Careful: {npc:235892} (55, elite) stands just south of there, around 67,19."] = "{npc:237007} wird am Nordende der Festung festgehalten: Befreie {npc:237007} und bleibe bis zum Durchbruch. Vorsicht: {npc:235892} (55, Elite) steht direkt südlich davon, etwa 67,19.",

	-- Step 25: The Legashi Stronghold: kill these as you meet them
	-- {area:16234} Legashi Stronghold
	["The {area:16234}: kill these as you meet them"] = "Die {area:16234}: Töte sie, wie du ihnen begegnest",
	-- {npc:235892} Prince Halanox
	["The Hellraisers, Soulstealers and Blackguards (53-54) hold the stronghold. Careful: {npc:235892} (55, elite) stands at its north-east end, around 67,19: leave him be."] = "Die Höllenstifter, Seelendiebe und Schwarzgewänder (53-54) halten die Festung. Vorsicht: {npc:235892} (55, Elite) steht an ihrem Nordostende, etwa 67,19: Lass ihn in Ruhe.",

	-- Step 26: Master Feardred
	-- {quest:86777} Master Feardred · {item:235471} Fel Mote
	["{quest:86777} (53) walks the stronghold's south side; the {item:235471} floats nearby."] = "{quest:86777} (53) geht auf der Südseite der Festung umher; der {item:235471} schwebt in der Nähe.",

	-- Step 28: The Legashi Cauldron
	["Back west to the cauldron."] = "Zurück nach Westen zum Kessel.",

	-- Step 29: Ursolan
	-- {area:1225} Ursolan
	["Back west to {area:1225}."] = "Zurück nach Westen zu {area:1225}.",
	-- {npc:11555} Gorn One Eye · {faction:576} Timbermaw Hold
	["For {npc:11555} in {faction:576}, at the end of this part"] = "Für {npc:11555} in {faction:576}, am Ende dieses Teils",

	-- Step 30: Mosshoof Coursers
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["Mosshoof Coursers"] = "Mooshufrenner",
	-- {area:1225} Ursolan · {item:235509} Satyrweed Tincture
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser · Thunderhead Skystormers = {npc:6378} Thunderhead Skystormer
	["The Mosshoof Coursers (52-53) and Thunderhead Skystormers (50-52) graze just east of {area:1225}, and the {item:235509} works on one brought low, three times."] = "Die Moosfellrenner (52-53) und Donnerkopf-Himmelsstürmer (50-52) grasen gleich östlich von {area:1225}, und {item:235509} wirkt dreimal auf einen, der schwer angeschlagen ist.",

	-- Step 32: Furze
	-- {npc:235909} Furze
	["Give {npc:235909} the panacea."] = "Gib {npc:235909} das Gegenmittel.",

	-- Step 34: To Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["To {area:1769}"] = "Nach {area:1769}",
	-- {zone:1448} Felwood · {area:1997} Bloodvenom Post · {area:1998} Talonbranch Glade
	["Back to {zone:1448}: fly to {area:1997} (Horde) or {area:1998} (Alliance) and ride north up the road to the {zone:1448} mouth of the tunnel."] = "Zurück nach {zone:1448}: Flieg nach {area:1997} (Horde) oder {area:1998} (Allianz) und reite die Straße nach Norden zum Tunneleingang in {zone:1448}.",

	-- Step 35: Gorn One Eye
	-- {npc:11555} Gorn One Eye · {npc:11558} Kernda · {npc:11557} Meilosh
	["{npc:11555} stands just inside the tunnel, by {npc:11558} and {npc:11557}."] = "{npc:11555} steht direkt im Tunnel, bei {npc:11558} und {npc:11557}.",

	-- Step 36: Chieftain Bloodmaw
	-- {npc:9462} Chieftain Bloodmaw
	["{npc:9462} (55-56) leads the Deadwood of Felpaw Village, just west of the tunnel."] = "{npc:9462} (55-56) führt die Totenwaldfelle von Teufelspfotendorf, direkt westlich des Tunnels.",

	-- Step 38: Blackmaw Counter-Offensive
	-- {npc:11555} Gorn One Eye · {zone:1447} Azshara · {npc:235892} Prince Halanox
	["{npc:11555}'s next task sends you back to {zone:1447} against {npc:235892}, a level 55 elite: grouping up is advised."] = "Die nächste Aufgabe von {npc:11555} schickt dich zurück nach {zone:1447} gegen {npc:235892}, eine Elite der Stufe 55: Eine Gruppe wird empfohlen.",

	-- Step 39: Prince Halanox
	-- {npc:235892} Prince Halanox · {area:16234} Legashi Stronghold · {area:1225} Ursolan
	["{npc:235892} is elite (level 55) and waits in the {area:16234}, east of {area:1225}: grouping up is advised."] = "{npc:235892} ist Elite (Stufe 55) und wartet in {area:16234}, östlich von {area:1225}: Eine Gruppe wird empfohlen.",
	-- {item:235518} Timbermaw War Banner
	["{item:235518}: where players' recordings saw the objective done"] = "{item:235518}: wo die Aufzeichnungen von Spielern das Ziel als erledigt sahen",

	-- Step 40: Gatekeeper Rageroar
	-- {area:1225} Ursolan · {npc:236573} Gatekeeper Rageroar · {area:1216} Blackmaw Hold
	["Back west to {area:1225}. {npc:236573} takes the victory and then offers Blackmaw Reclamation, the {area:1216} dungeon quest."] = "Zurück nach Westen zu {area:1225}. {npc:236573} nimmt den Sieg entgegen und bietet dann Blackmaw Reclamation an, die Dungeonquest von {area:1216}.",

	-- Step 41: Winterfall Village
	-- {area:2244} Winterfall Village · {zone:1452} Winterspring · {area:2255} Everlook · {npc:10199} Grizzle Snowpaw · {npc:10738} High Chief Winterfall
	-- was: ["{area:2244} lies in the east of {zone:1452}, just past {area:2255}. Keep every {item:21383} you loot (10 reputation each later). The Shamans, Den Watchers and Ursas share their spawn points, so kill every furbolg in the village to make the ones you need appear; more Ursas walk the ridge just south-west of the village. {npc:10199} (rare) and {npc:10738}, in the cave at the back, give 25 until Exalted. Alliance: the Wintersaber Trainers' Winterfall Intrusion asks for the same Shamans and Ursas."] = "{area:2244} liegt im Osten von {zone:1452}, direkt hinter {area:2255}. Behalte jedes {item:21383}, das du plünderst (später je 10 Ruf). Die Schamanen, Den Watchers und Ursas teilen ihre Spawnpunkte, töte also jeden Furbolg im Dorf, damit die, die du brauchst, erscheinen; weitere Ursas laufen auf dem Kamm südwestlich des Dorfes. {npc:10199} (selten) und {npc:10738}, in der Höhle im hinteren Teil, geben 25 bis Ehrfürchtig. Allianz: Winterfall Intrusion der Wintersäblerausbilder verlangt dieselben Schamanen und Ursas."
	["{area:2244} lies in the east of {zone:1452}, just past {area:2255}. The Shamans, Den Watchers and Ursas share their spawn points, so kill every furbolg in the village to make the ones you need appear; more Ursas walk the ridge just south-west of the village. {npc:10199} (rare) and {npc:10738}, in the cave at the back, give 25 until Exalted. Alliance: the Wintersaber Trainers' Winterfall Intrusion asks for the same Shamans and Ursas."] = "{area:2244} liegt im Osten von {zone:1452}, direkt hinter {area:2255}. Die Schamanen, Höhlenwächter und Ursas teilen sich ihre Spawnpunkte, also töte jeden Furbolg im Dorf, damit die, die du brauchst, erscheinen; weitere Ursas laufen auf dem Kamm direkt südwestlich des Dorfes. {npc:10199} (selten) und {npc:10738}, in der Höhle ganz hinten, geben 25 bis Ehrfürchtig. Allianz: Winterfall Intrusion der Wintersäbler-Ausbilder verlangt dieselben Schamanen und Ursas.",
	-- {npc:10199} Grizzle Snowpaw
	["{npc:10199}, rare"] = "{npc:10199}, selten",
	-- {npc:10738} High Chief Winterfall
	["{npc:10738}, elite"] = "{npc:10738}, Elite",

	-- Step 42: Back to Salfa
	-- {npc:11556} Salfa
	["Back to {npc:11556}"] = "Zurück zu {npc:11556}",
	-- {quest:8466} Feathers for Grazle · {quest:8467} Feathers for Nafien · {quest:8469} Beads for Salfa · {item:21383} Winterfall Spirit Beads
	-- was: ["{quest:8466}, {quest:8467} and {quest:8469} are open now: 50 reputation for 5 feathers or 5 beads, as often as you like. Do not hand them in yet."] = "{quest:8466}, {quest:8467} und {quest:8469} sind jetzt offen: 50 Ruf für 5 Federn oder 5 Perlen, beliebig oft. Gib sie noch nicht ab."
	["{quest:8466}, {quest:8467} and {quest:8469} are open now, so {item:21383} start dropping: 50 reputation for 5 feathers or 5 beads, as often as you like. Do not hand them in yet."] = "{quest:8466}, {quest:8467} und {quest:8469} sind jetzt offen, also fallen {item:21383}: 50 Ruf für 5 Federn oder 5 Perlen, so oft du willst. Gib sie noch nicht ab.",

	-- Step 43: Neutral to Friendly
	["Neutral to Friendly"] = "Neutral bis Freundlich",
	["Neutral to Friendly is 3,000: 600 kills. Keep all feathers and beads."] = "Von Neutral bis Freundlich sind es 3.000: 600 Kills. Behalte alle Federn und Perlen.",

	-- Step 44: Meilosh
	-- {npc:11557} Meilosh · {zone:1448} Felwood · {item:13484} Recipe: Transmute Earth to Water · {item:22392} Formula: Enchant 2H Weapon - Agility · {item:20253} Pattern: Warbear Harness · {item:15065} Warbear Woolies · {quest:6031} Runecloth · {item:14342} Mooncloth · {item:15802} Mooncloth Boots
	["{npc:11557} stands in the tunnel, near its {zone:1448} mouth. From Friendly he sells: {item:13484} (1 gold 50 silver), {item:22392} (2 gold 50 silver), {item:20253} (1 gold 60 silver) and {item:15065} (2 gold). He also takes 30 {quest:6031} once for 100 reputation and a choice of shoulders or gauntlets, and Tailors with skill 290 can bring him 2 {item:14342} for 100 more and the {item:15802} pattern."] = "{npc:11557} steht im Tunnel, nahe der Mündung bei {zone:1448}. Ab Freundlich verkauft er: {item:13484} (1 Gold 50 Silber), {item:22392} (2 Gold 50 Silber), {item:20253} (1 Gold 60 Silber) und {item:15065} (2 Gold). Er nimmt außerdem einmalig 30 {quest:6031} für 100 Ruf und die Wahl zwischen Schultern oder Handschuhen, und Schneider mit Fertigkeit 290 können ihm 2 {item:14342} für 100 mehr und das Muster {item:15802} bringen.",

	-- Step 45: Runecloth for Meilosh
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	["{quest:6031} for {npc:11557}"] = "{quest:6031} für {npc:11557}",
	-- {quest:6031} Runecloth
	["{quest:6031} drops from the humanoids of the level 50-60 zones, the Deadwood and Winterfall furbolgs among them."] = "{quest:6031} fällt von den Humanoiden der Zonen der Stufen 50-60, darunter die Deadwood- und Winterquell-Furbolgs.",

	-- Step 46: Sacred Cloth
	-- {npc:11557} Meilosh · {item:14342} Mooncloth · {item:15802} Mooncloth Boots
	["Tailors with skill 290: {npc:11557} takes 2 {item:14342} once for 100 reputation and teaches the {item:15802}."] = "Schneider mit Fertigkeit 290: {npc:11557} nimmt einmalig 2 {item:14342} für 100 Ruf an und lehrt das {item:15802}.",

	-- Step 47: Friendly to Honored
	["Friendly to Honored"] = "Freundlich bis Wohlwollend",
	-- {npc:11557} Meilosh · {item:19445} Formula: Enchant Weapon - Agility · {item:19202} Pattern: Heavy Timbermaw Belt · {item:19044} Might of the Timbermaw · {skill:165} Leatherworking · {item:19047} Wisdom of the Timbermaw · {skill:197} Tailoring
	["Friendly to Honored is 6,000: 1,200 kills. Keep all feathers and beads. Honored opens at {npc:11557}: {item:19445} (3 gold), and for 2 gold 20 silver each {item:19202} and {item:19044} ({skill:165}) and {item:19047} ({skill:197})."] = "Von Freundlich bis Wohlwollend sind es 6.000: 1.200 Kills. Behalte alle Federn und Perlen. Wohlwollend öffnet bei {npc:11557}: {item:19445} (3 Gold), und für je 2 Gold 20 Silber {item:19202} und {item:19044} ({skill:165}) und {item:19047} ({skill:197}).",

	-- Step 48: Honored to Revered
	["Honored to Revered"] = "Von Wohlwollend bis Respektvoll",
	["Honored to Revered is 12,000: 2,400 kills, the last ones that count. Kills stop at 11,999 of 12,000 Honored and never tip you into Revered: when they stop, hand in one set of 5 feathers or beads to cross over. Saving every feather and bead pays off now: about 4,800 kills from the start to the end of Honored leave you with about 2,100 feathers and beads, and that is all of Revered to Exalted. Turning them in early would cost you about 2,400 more kills."] = "Von Wohlwollend bis Respektvoll sind es 12.000: 2.400 Kills, die letzten, die zählen. Kills hören bei 11.999 von 12.000 Wohlwollend auf und kippen dich nie in Respektvoll: Wenn sie aufhören, gib einen Satz von 5 Federn oder Perlen ab, um hinüberzukommen. Jetzt zahlt es sich aus, jede Feder und jede Perle aufgehoben zu haben: etwa 4.800 Kills vom Start bis zum Ende von Wohlwollend lassen dir etwa 2.100 Federn und Perlen, und das ist ganz Respektvoll bis Ehrfürchtig. Sie früh abzugeben würde dich etwa 2.400 Kills mehr kosten.",
	-- {item:19445} Formula: Enchant Weapon - Agility · {skill:333} Enchanting
	["{item:19445} ({skill:333}), 3 gold"] = "{item:19445} ({skill:333}), 3 Gold",
	-- {quest:8467} Feathers for Nafien
	["{quest:8467}: once your kills stop, 5 feathers into Revered"] = "{quest:8467}: sobald deine Kills aufhören, 5 Federn bis Respektvoll",
	-- {quest:8469} Beads for Salfa
	["{quest:8469}: or 5 beads"] = "{quest:8469}: oder 5 Perlen",

	-- Step 49: Revered to Exalted
	["Revered to Exalted"] = "Von Respektvoll bis Ehrfürchtig",
	-- {npc:15395} Nafien · {npc:11554} Grazle · {npc:11556} Salfa · {npc:14342} Ragepaw · {npc:10199} Grizzle Snowpaw · {npc:10738} High Chief Winterfall · {npc:11557} Meilosh · {item:19204} Pattern: Heavy Timbermaw Boots · {item:19049} Timbermaw Brawlers · {skill:165} Leatherworking · {item:19050} Mantle of the Timbermaw · {skill:197} Tailoring
	["Kills stopped at the end of Honored. Revered to Exalted is 21,000: 420 turn-ins, 2,100 feathers and beads. Hand in the feathers to {npc:15395} at the tunnel or {npc:11554} in the south, the beads to {npc:11556}, five at a time. The named furbolgs (Ror, Bloodmaw, {npc:14342}, {npc:10199}, {npc:10738}) still count. Revered opens at {npc:11557}, for 4 gold each: {item:19204} and {item:19049} ({skill:165}) and {item:19050} ({skill:197})."] = "Die Kills haben am Ende von Wohlwollend aufgehört. Von Respektvoll bis Ehrfürchtig sind es 21.000: 420 Abgaben, 2.100 Federn und Perlen. Gib die Federn bei {npc:15395} am Tunnel oder {npc:11554} im Süden ab, die Perlen bei {npc:11556}, je fünf auf einmal. Die benannten Furbolgs (Ror, Bloodmaw, {npc:14342}, {npc:10199}, {npc:10738}) zählen weiter. Respektvoll öffnet bei {npc:11557}, für je 4 Gold: {item:19204} und {item:19049} ({skill:165}) und {item:19050} ({skill:197}).",
	-- {quest:8467} Feathers for Nafien
	["{quest:8467}: 5 feathers, 50 reputation"] = "{quest:8467}: 5 Federn, 50 Ruf",
	-- {quest:8466} Feathers for Grazle
	["{quest:8466}: 5 feathers, 50 reputation"] = "{quest:8466}: 5 Federn, 50 Ruf",
	-- {quest:8469} Beads for Salfa
	["{quest:8469}: 5 beads, 50 reputation"] = "{quest:8469}: 5 Perlen, 50 Ruf",

	-- Step 50: The Root of All Evil
	-- {npc:11555} Gorn One Eye · {npc:11557} Meilosh · {quest:8481} The Root of All Evil · {item:21144} Demon Summoning Torch · {npc:10738} High Chief Winterfall · {npc:15623} Xandivious · {item:21326} Defender of the Timbermaw
	["At Exalted, {npc:11555}, in the tunnel by {npc:11557}, gives {quest:8481}: his {item:21144}, planted in the mouth of {npc:10738}'s cave, calls the demon {npc:15623} (level 62, elite, a group's fight). The reward is {item:21326}, a trinket that calls a Timbermaw ally, and 200 reputation."] = "Bei Ehrfürchtig gibt {npc:11555} im Tunnel bei {npc:11557} {quest:8481}: Sein {item:21144}, am Eingang der Höhle von {npc:10738} aufgestellt, ruft den Dämon {npc:15623} (Stufe 62, Elite, ein Kampf für eine Gruppe). Die Belohnung ist {item:21326}, ein Schmuckstück, das einen Verbündeten der Holzschlundfeste ruft, und 200 Ruf.",

	-- Step 51: Xandivious
	-- {area:2244} Winterfall Village · {npc:15623} Xandivious
	["{area:2244}, the cave at the back, with furbolgs around its mouth. The torch planted there calls {npc:15623}, and the Essence is in his Demon Bag."] = "{area:2244}, die Höhle ganz hinten, mit Furbolgs um den Eingang. Die dort aufgestellte Fackel ruft {npc:15623}, und die Essenz liegt in seinem Dämonenbeutel.",
	-- {npc:15623} Xandivious
	["{npc:15623}, 25 reputation"] = "{npc:15623}, 25 Ruf",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Alternate Deadwood feathers ({npc:15395}) and Winterfall beads ({npc:11556}), whichever camp is less crowded."] = "Wechsle zwischen Federn der Totenwaldfelle ({npc:15395}) und Perlen der Winterfelle ({npc:11556}), je nachdem, welches Lager weniger voll ist.",
	-- ["At Exalted, {npc:11555}, in the tunnel by {npc:11557}, gives {quest:8481}: plant his {item:21144} in the mouth of {npc:10738}'s cave and defeat the demon {npc:15623} (level 62, elite: bring a group). The reward is {item:21326}, a trinket that calls a Timbermaw ally, and 200 reputation."] = "Bei Ehrfürchtig gibt dir {npc:11555}, im Tunnel bei {npc:11557}, {quest:8481}: Pflanze seine {item:21144} in die Mündung der Höhle von {npc:10738} und besiege den Dämon {npc:15623} (Stufe 62, Elite: bring eine Gruppe mit). Die Belohnung ist {item:21326}, ein Schmuckstück, das einen Verbündeten der Holzschlunds ruft, und 200 Ruf.",
	-- ["Deadwood furbolgs (level 48-50) camp at the southern end of {zone:1448}. Keep every {item:21377} they drop: {npc:11554} and {npc:15395} take them later."] = "Furbolgs der Totenwaldfelle (Stufe 48-50) lagern am Südende des Gebiets {zone:1448}. Behalte jede {item:21377}, die sie fallen lassen: {npc:11554} und {npc:15395} nehmen sie später.",
	-- ["Feathers and beads to Friendly"] = "Federn und Perlen bis Freundlich",
	-- ["Feathers for {npc:11554} and Feathers for {npc:15395} (Deadwood Headdress Feathers) and Beads for {npc:11556} ({item:21383}) repeat as often as you like; every Deadwood or Winterfall kill counts as well. {area:2244} is the densest bead spot."] = "Federn für {npc:11554} und Federn für {npc:15395} (Kopfputzfedern der Totenwaldfelle) sowie Perlen für {npc:11556} ({item:21383}) lassen sich beliebig oft wiederholen; jeder Kill an Totenwaldfellen oder Winterfellen zählt auch. Im {area:2244} gibt es die meisten Perlen.",
	-- ["Feathers to Honored"] = "Federn bis Wohlwollend",
	-- ["Friendly to Honored is 6,000: 1,200 kills. Keep all feathers and beads. Honored opens at {npc:11557}: {item:19445} (3 gold), and for 2 gold 20 silver each Pattern: {item:19043} and {item:19044} ({skill:165}) and {item:19047} ({skill:197})."] = "Von Freundlich bis Wohlwollend sind es 6.000: 1.200 Kills. Behalte alle Federn und Perlen. Wohlwollend öffnet bei {npc:11557}: {item:19445} (3 Gold), und für je 2 Gold 20 Silber Muster: {item:19043} und {item:19044} ({skill:165}) und {item:19047} ({skill:197}).",
	-- ["Go through {faction:576} to its {zone:1452} exit; {npc:11556} stands just outside. The quests and kills so far usually reach Unfriendly, and then the Timbermaw let you pass. If they still show red, kill more Deadwood by the tunnel first."] = "Geh durch die {faction:576} zum Ausgang nach {zone:1452}; {npc:11556} steht gleich draußen. Die bisherigen Quests und Kills reichen meist für Unfreundlich, dann lassen dich die Furbolgs der Holzschlundfeste durch. Sind sie noch rot, töte zuerst mehr Totenwaldfelle am Tunnel.",
	-- ["His next task, Blackmaw Counter-Offensive, sends you back to {zone:1447} against {npc:235892}, a level 55 elite: bring a friend."] = "Seine nächste Aufgabe, „Gegenoffensive der Schwarzmaul“, schickt dich zurück nach {zone:1447} gegen {npc:235892}, einen Elite der Stufe 55: Nimm einen Freund mit.",
	-- ["Keep turning in feathers and beads until Exalted."] = "Gib weiter Federn und Perlen ab, bis Ehrfürchtig.",
	-- ["Kills stopped at the end of Honored. Revered to Exalted is 21,000: 420 turn-ins, 2,100 feathers and beads. Hand in the feathers to {npc:15395} at the tunnel or {npc:11554} in the south, the beads to {npc:11556}, five at a time. The named furbolgs (Ror, Bloodmaw, {npc:14342}, {npc:10199}, {npc:10738}) still count. Revered opens at {npc:11557}, for 4 gold each: Pattern: {item:19048} and {item:19049} ({skill:165}) and {item:19050} ({skill:197})."] = "Die Kills haben am Ende von Wohlwollend aufgehört. Von Respektvoll bis Ehrfürchtig sind es 21.000: 420 Abgaben, 2.100 Federn und Perlen. Gib die Federn bei {npc:15395} am Tunnel oder {npc:11554} im Süden ab, die Perlen bei {npc:11556}, je fünf auf einmal. Die benannten Furbolgs (Ror, Bloodmaw, {npc:14342}, {npc:10199}, {npc:10738}) zählen weiterhin. Respektvoll öffnet bei {npc:11557}, für je 4 Gold: Muster: {item:19048} und {item:19049} ({skill:165}) und {item:19050} ({skill:197}).",
	-- ["The Mosshoof Coursers (52-53) and Thunderhead Skystormers (50-52) graze just east of {area:1225}: bring one low, then use the {item:221199} on it. Three times."] = "Die Mooshufrenner (52-53) und Donnerkopfhimmelsstürmer (50-52) grasen direkt östlich von {area:1225}: Schwäche einen und benutze dann den {item:221199} auf ihn. Dreimal.",
	-- ["The northern Deadwood (level 53-55) camp just south of the tunnel. They drop feathers about half the time: the best feather spot. {npc:9462} gives 15 until Exalted."] = "Das nördliche Deadwood-Lager (Stufe 53-55) knapp südlich des Tunnels. Sie lassen Federn etwa jedes zweite Mal fallen: die beste Stelle für Federn. {npc:9462} gibt 15 bis Ehrfürchtig.",
	-- ["The northern Deadwood (level 53-55) hold the camps just south of the tunnel. Keep their feathers too."] = "Die nördlichen Totenwaldfelle (Stufe 53-55) halten die Lager gleich südlich des Tunnels. Behalte auch ihre Federn.",
	-- ["The northern Deadwood camps by the tunnel are the densest feather spot (35% drop chance there). Hand feathers to {npc:15395} at the tunnel, or to {npc:11554} in the south."] = "Die nördlichen Lager der Totenwaldfelle am Tunnel sind der beste Ort für Federn (dort 35 % Dropchance). Gib die Federn bei {npc:15395} am Tunnel oder bei {npc:11554} im Süden ab.",
	-- ["Unfriendly to Neutral is 3,000: about 540 more kills after these quests. Three camps: the northern Deadwood by the {zone:1448} mouth of the tunnel; the Winterfall camps around {area:2246} and {area:2243}, just south and south-east of {npc:11556} (Pathfinders give 6 a kill, Den Watchers and Totemics 5, the shortest walk to a turn-in); and {area:2244} in the east. Pick the least crowded. Keep all feathers and beads."] = "Von Unfreundlich bis Neutral sind es 3.000: nach diesen Quests etwa 540 weitere Kills. Drei Lager: das nördliche Deadwood an der Mündung des Tunnels bei {zone:1448}; die Winterquell-Lager um {area:2246} und {area:2243}, knapp südlich und südöstlich von {npc:11556} (Pathfinders geben 6 pro Kill, Den Watchers und Totemics 5, der kürzeste Weg zu einer Abgabe); und {area:2244} im Osten. Such dir das am wenigsten überfüllte aus. Behalte alle Federn und Perlen.",
	-- ["{area:2244} lies in the east of {zone:1452}, just past {area:2255}. Keep every {item:21383} you loot (10 reputation each later). The Shamans, Den Watchers and Ursas share their spawn points, so kill every furbolg in the village to make the ones you need appear; more Ursas walk the ridge just south-west of the village. {npc:10199} (rare) and {npc:10738}, in the cave at the back, give 25 until Exalted. Alliance: the Wintersaber Trainers' Winterfall Intrusion asks for the same Shamans and Ursas."] = "{area:2244} liegt im Osten von {zone:1452}, direkt hinter {area:2255}. Behalte jedes {item:21383}, das du plünderst (später je 10 Ruf). Die Schamanen, Den Watchers und Ursas teilen ihre Spawnpunkte, töte also jeden Furbolg im Dorf, damit die, die du brauchst, erscheinen; weitere Ursas laufen auf dem Kamm südwestlich des Dorfes. {npc:10199} (selten) und {npc:10738}, in der Höhle im hinteren Teil, geben 25 bis Ehrfürchtig. Allianz: Winterfall Intrusion der Wintersäblerausbilder verlangt dieselben Schamanen und Ursas.",
	-- ["{area:2244} sits on the eastern side of {zone:1452}. Keep every {item:21383} you loot: {npc:11556} takes them."] = "Das {area:2244} liegt auf der Ostseite von {zone:1452}. Behalte alle {item:21383}, die du erbeutest: {npc:11556} nimmt sie.",
	-- ["{area:2244}, the cave at the back. Clear the furbolgs around the mouth first, plant the torch, kill {npc:15623} and loot the Essence from his Demon Bag."] = "{area:2244}, die Höhle im hinteren Teil. Räume zuerst die Furbolgs um die Mündung, pflanze die Fackel, töte {npc:15623} und plündere die Essenz aus seinem Dämonenbeutel.",
	-- ["{faction:576} starts out Hostile, and its furbolgs in the tunnels attack until you reach Unfriendly. Every Deadwood and Winterfall furbolg you kill raises it, so the quests below pay twice. Forever's Legacy Diplomat perk increases reputation gains."] = "{faction:576} beginnt bei Feindselig, und ihre Furbolgs in den Tunneln greifen an, bis du Unfreundlich erreichst. Jeder Furbolg der Totenwaldfelle und der Winterfelle, den du tötest, erhöht ihn, die Quests unten zahlen sich also doppelt aus. Forevers Vermächtnis-Vorteil „Diplomat“ erhöht den Rufgewinn.",
	-- ["{faction:576} to Exalted"] = "{faction:576} bis Ehrfürchtig",
	-- ["{faction:576} to Revered"] = "{faction:576} bis Respektvoll",
	-- ["{item:21383}: keep them"] = "{item:21383}: behalte sie",
	-- ["{npc:11556}: Beads for {npc:11556}"] = "{npc:11556}: Perlen für {npc:11556}",
	-- ["{npc:15395} waits in northern {zone:1448} at the tunnel into {faction:576}."] = "{npc:15395} wartet im nördlichen {zone:1448} am Tunnel zur {faction:576}.",
	-- ["{npc:15395}: Feathers for {npc:15395}"] = "{npc:15395}: Federn für {npc:15395}",
	-- ["{quest:8466}, {quest:8467} and {quest:8469} are open now: 50 reputation for 5 feathers or 5 beads, as often as you like. Do not hand them in yet."] = "{quest:8466}, {quest:8467} und {quest:8469} sind jetzt offen: 50 Ruf für 5 Federn oder 5 Perlen, beliebig oft. Gib sie noch nicht ab.",
}
