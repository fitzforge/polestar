-- German (deDE): the guide forever/reputation/darkspear-trolls (forever/reputation/darkspear-trolls.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Darkspear Trolls Reputation"] = "Ruf: Darkspear",
	-- {item:14047} Runecloth · {zone:1411} Durotar · {zone:1454} Orgrimmar
	["{item:14047} to Exalted, with the old {zone:1411} quests as a fast extra that pays {zone:1454} too."] = "{item:14047} bis Ehrfürchtig, mit den alten Quests aus {zone:1411} als schnellem Extra, das auch {zone:1454} bezahlt.",
	-- {faction:530} Darkspear Trolls
	["Exalted with the {faction:530}"] = "Ehrfürchtig bei den {faction:530}",

	-- Step 1: Vehena: how it works
	-- {npc:14727} Vehena
	["{npc:14727}: how it works"] = "{npc:14727}: so funktioniert es",
	-- {npc:14727} Vehena · {zone:1454} Orgrimmar · {object:172961} Valley of Spirits · {quest:7837} Additional Runecloth · {item:14047} Runecloth · {faction:530} Darkspear Trolls · {zone:1456} Thunder Bluff · {zone:1458} Undercity · {zone:1411} Durotar · {area:414} Zoram Strand · {zone:1440} Ashenvale · {object:3202} Grom'gol (no name in this language: may be words)
	["Darkspear reputation comes from quests and cloth. {npc:14727}, the Darkspear cloth quartermaster, stands in {zone:1454}'s {object:172961}. She takes four one-time donations of 60 cloth (150 each) and then {quest:7837}, 20 {item:14047} for 50, as often as you like. Every point you earn with the {faction:530} also gives a quarter as much to {zone:1454}, {zone:1456} and the {zone:1458}. While you level, do the Darkspear quests within 5 levels of them: {zone:1411} at 5 to 12, {area:414} in {zone:1440} at 19 to 27, {object:3202} in Stranglethorn at 34 to 46. The Legacy perk Diplomat adds up to 10%. Rewards: at Honored the Darkspear merchants sell to you for 10% less (the Classic rule), the raptor vendor included; at Exalted other races can buy the raptors: 20 gold for a level 40 raptor, 200 gold for a swift raptor at level 60, once you have mount training. The {faction:530} have no tabard or other reward."] = "Der Ruf bei den Darkspear kommt von Quests und Stoff. {npc:14727}, die Stoff-Rüstmeisterin der Darkspear, steht im {object:172961} von {zone:1454}. Sie nimmt vier einmalige Spenden von je 60 Stoff (je 150) an und danach {quest:7837}, 20 {item:14047} für 50, so oft du willst. Jeder Punkt, den du bei den {faction:530} verdienst, gibt außerdem ein Viertel davon an {zone:1454}, {zone:1456} und die {zone:1458}. Während du levelst, mach die Darkspear-Quests innerhalb von 5 Stufen: {zone:1411} bei 5 bis 12, {area:414} in {zone:1440} bei 19 bis 27, {object:3202} in Stranglethorn bei 34 bis 46. Der Vermächtnis-Vorteil „Diplomat“ gibt bis zu 10 % mehr. Belohnungen: Bei Wohlwollend verkaufen dir die Händler der Darkspear 10 % günstiger (die Classic-Regel), der Raptorhändler eingeschlossen; bei Ehrfürchtig können auch andere Völker die Raptoren kaufen: 20 Gold für einen Raptor der Stufe 40, 200 Gold für einen schnellen Raptor auf Stufe 60, sobald du die Reitausbildung hast. Die {faction:530} haben keinen Wappenrock und keine andere Belohnung.",
	["her donations are handed in from her window and never enter the log"] = "ihre Spenden werden über ihr Fenster abgegeben und landen nie im Questlog",

	-- Step 2: Valley of Trials (optional hub)
	-- {area:363} Valley of Trials
	["{area:363} (optional hub)"] = "{area:363} (optionaler Knotenpunkt)",
	-- {area:363} Valley of Trials · {zone:1454} Orgrimmar · {npc:3143} Gornek · {npc:10176} Kaltunk
	["Forever pays these old quests in full at any level. The {area:363} is the best of them: about 1,400 {zone:1454} and 1,400 Darkspear reputation in 25 minutes. {npc:3143} waits in the Den, the big hut; {npc:10176} stands outside it."] = "Forever zahlt diese alten Quests auf jeder Stufe voll aus. Das {area:363} ist das Beste davon: etwa 1.400 {zone:1454} und 1.400 Darkspear-Ruf in 25 Minuten. {npc:3143} wartet in der Höhle, der großen Hütte; {npc:10176} steht davor.",
	-- {npc:3144} Eitrigg · {zone:1454} Orgrimmar · {quest:787} The New Horde
	["{npc:3144}, in {zone:1454}: {quest:787}, +50"] = "{npc:3144} in {zone:1454}: {quest:787}, +50",
	-- {npc:5765} Ruzan · {quest:792} Vile Familiars
	["{npc:5765}: {quest:792}, warlocks only"] = "{npc:5765}: {quest:792}, nur Hexenmeister",

	-- Step 3: Boars, weapons and peons
	["Boars, weapons and peons"] = "Eber, Waffen und Peons",
	["The training weapons lie on the ground in the Den and among the boars to the north."] = "Die Übungswaffen liegen in der Höhle auf dem Boden und zwischen den Ebern im Norden.",
	-- {npc:10556} Lazy Peon · {item:16114} Foreman's Blackjack
	["{npc:10556}: hit it with the {item:16114}"] = "{npc:10556}: schlag ihn mit dem {item:16114}",
	-- {npc:10556} Lazy Peon
	["Wake {npc:10556}"] = "Wecke {npc:10556}",

	-- Step 4: The Den: hand in
	-- {area:364} The Den
	["{area:364}: hand in"] = "{area:364}: abgeben",

	-- Step 5: North of the Den
	["North of the Den"] = "Nördlich der Höhle",
	-- {npc:3287} Hana'zua · {quest:790} Sarkoth · {quest:792} Vile Familiars · {area:365} Burning Blade Coven · {quest:6394} Thazz'ril's Pick
	["The cactus apples grow beside the cacti north of the Den. {npc:3287} lies wounded by the rocks to the north; {quest:790}, his big scorpid, roams close by. {quest:792} swarm at the mouth of the {area:365}; {quest:6394} lies inside: take the middle tunnel where it splits three ways."] = "Die Kaktusäpfel wachsen neben den Kakteen nördlich der Höhle. {npc:3287} liegt verwundet bei den Felsen im Norden; {quest:790}, sein großer Skorpid, streift in der Nähe umher. {quest:792} wimmeln am Eingang des {area:365}; {quest:6394} liegt darin: Nimm den mittleren Tunnel, wo er sich dreifach teilt.",
	-- {quest:6394} Thazz'ril's Pick
	["{quest:6394}, in the cave"] = "{quest:6394}, in der Höhle",

	-- Step 6: The Den: hand in again
	-- {area:364} The Den
	["{area:364}: hand in again"] = "{area:364}: erneut abgeben",

	-- Step 7: Burning Blade Coven
	-- {npc:3183} Yarrog Baneshadow
	["Go back into the cave and keep to the right-hand wall all the way, over a small stream, to {npc:3183} on a ledge above a pool."] = "Geh zurück in die Höhle und halte dich die ganze Zeit an die rechte Wand, über einen kleinen Bach, bis zu {npc:3183} auf einem Felsvorsprung über einem Teich.",
	-- {quest:794} Burning Blade Medallion · {npc:3183} Yarrog Baneshadow
	["{quest:794}, from {npc:3183}"] = "{quest:794}, von {npc:3183}",
	-- {npc:3145} Zureetha Fargaze
	["{npc:3145}, in the Den"] = "{npc:3145}, in der Höhle",
	-- {quest:805} Report to Sen'jin Village · {quest:97225} Forgotten Loa Idols
	["{quest:805}, +50: {quest:97225} waits on it"] = "{quest:805}, +50: {quest:97225} wartet darauf",

	-- Step 9: Sen'jin Village (optional hub)
	-- {area:367} Sen'jin Village
	["{area:367} (optional hub)"] = "{area:367} (optionaler Knotenpunkt)",
	-- {area:367} Sen'jin Village · {area:368} Echo Isles · {zone:1454} Orgrimmar · {npc:3188} Master Gadrin · {npc:3304} Master Vornal · {npc:3194} Vel'rin Fang · {npc:7953} Xar'Ti
	["Forever pays these old quests in full at any level. {area:367} and the {area:368}: about 625 {zone:1454} and 650 Darkspear reputation in 25 minutes. {npc:3188} and {npc:3304} stand by the huts, {npc:3194} near the water, {npc:7953} south of the village."] = "Forever zahlt diese alten Quests auf jeder Stufe voll aus. {area:367} und die {area:368}: etwa 625 {zone:1454} und 650 Darkspear-Ruf in 25 Minuten. {npc:3188} und {npc:3304} stehen bei den Hütten, {npc:3194} am Wasser, {npc:7953} südlich des Dorfes.",
	-- {quest:97225} Forgotten Loa Idols · {quest:805} Report to Sen'jin Village
	["{quest:97225}, +100: needs {quest:805} from the Den"] = "{quest:97225}, +100: braucht {quest:805} aus der Höhle",

	-- Step 10: The Echo Isles
	-- {area:368} Echo Isles
	["The {area:368}"] = "Die {area:368}",
	-- {area:368} Echo Isles · {quest:826} Zalazane
	-- plural, as words: Durotar Tigers = {npc:3121} Durotar Tiger
	["Swim to the largest of the {area:368}, south-east of the village. {quest:826}, the idols and the skulls at the circle of power are all there; the Durotar Tigers prowl the smaller islands."] = "Schwimm zur größten der {area:368}, südöstlich des Dorfes. {quest:826}, die Idole und die Schädel am Kreis der Macht sind alle dort; die Durotar-Tiger streifen über die kleineren Inseln.",
	-- {quest:808} Minshina's Skull · {object:3237} Imprisoned Darkspear
	["{quest:808}: click an {object:3237} skull"] = "{quest:808}: klicke einen {object:3237}-Schädel an",

	-- Step 11: The coast and the road
	["The coast and the road"] = "Die Küste und die Straße",
	-- {quest:97223} Bloodtalon Matriarch
	["Makrura and surf crawlers walk the beaches east and south of Sen'jin. The {quest:97223} is east of the village."] = "Makrura und Brandungskrebse laufen an den Stränden östlich und südlich von Sen'jin. Die {quest:97223} ist östlich des Dorfes.",

	-- Step 12: Sen'jin Village: hand in
	-- {area:367} Sen'jin Village
	["{area:367}: hand in"] = "{area:367}: abgeben",

	-- Step 13: Razor Hill: Sen'jin hand-ins
	-- {area:362} Razor Hill
	["{area:362}: Sen'jin hand-ins"] = "{area:362}: Abgaben bei Sen'jin",

	-- Step 14: Razor Hill (optional hub)
	-- {area:362} Razor Hill
	["{area:362} (optional hub)"] = "{area:362} (optionaler Knotenpunkt)",
	-- {area:362} Razor Hill · {zone:1411} Durotar · {zone:1454} Orgrimmar · {npc:3142} Orgnil Soulscar · {npc:3139} Gar'Thok · {npc:3191} Cook Torka · {npc:3147} Furl Scornbrow
	["Forever pays these old quests in full at any level. {area:362} and north {zone:1411}: about 1,650 {zone:1454} and 1,650 Darkspear reputation in 80 minutes. {npc:3142} and {npc:3139} stand in the middle of the town, {npc:3191} by the barracks, {npc:3147} and Turroc at the edges."] = "Forever zahlt diese alten Quests auf jeder Stufe voll aus. {area:362} und das nördliche {zone:1411}: etwa 1.650 {zone:1454} und 1.650 Darkspear-Ruf in 80 Minuten. {npc:3142} und {npc:3139} stehen mitten in der Stadt, {npc:3191} bei der Kaserne, {npc:3147} und Turroc an den Rändern.",
	-- {quest:806} Dark Storms · {quest:823} Report to Orgnil
	["{quest:806}, +100: needs {quest:823} from Sen'jin"] = "{quest:806}, +100: braucht {quest:823} aus Sen'jin",

	-- Step 15: Tiragarde Keep
	-- {area:362} Razor Hill · {npc:3192} Lieutenant Benedict · {object:3239} Benedict's Chest · {item:4881} Aged Envelope · {quest:830} The Admiral's Orders · {item:4870} Canvas Scraps
	["The keep is south of {area:362} on the coast. {npc:3192} is in the keep's only building; his key opens {object:3239} on the roof, and the {item:4881} inside starts {quest:830}. The sailors and marines drop the {item:4870}."] = "Die Festung liegt südlich von {area:362} an der Küste. {npc:3192} ist im einzigen Gebäude der Festung; sein Schlüssel öffnet {object:3239} auf dem Dach, und der {item:4881} darin startet {quest:830}. Die Seeleute und Marinesoldaten lassen die {item:4870} fallen.",

	-- Step 16: Razormane Grounds and the Echo Isles
	-- {area:816} Razormane Grounds · {area:368} Echo Isles
	["{area:816} and the {area:368}"] = "{area:816} und die {area:368}",
	-- {area:362} Razor Hill · {area:368} Echo Isles · {object:3240} Taillasher Eggs
	["The Razormane camps are south-west and west of {area:362}. Then head to the {area:368} for the {object:3240}: each nest gives an egg every time."] = "Die Lager der Razormane sind südwestlich und westlich von {area:362}. Dann geh zu den {area:368} für die {object:3240}: Jedes Nest gibt jedes Mal ein Ei.",

	-- Step 17: Razor Hill: hand in
	-- {area:362} Razor Hill
	["{area:362}: hand in"] = "{area:362}: abgeben",
	-- {quest:830} The Admiral's Orders · {npc:3230} Nazgrel · {zone:1454} Orgrimmar
	["{quest:830}, +100: to {npc:3230} in {zone:1454}"] = "{quest:830}, +100: zu {npc:3230} in {zone:1454}",

	-- Step 18: The wreck
	["The wreck"] = "Das Wrack",
	-- {area:372} Tiragarde Keep
	["The wrecked ship lies in the shallows east of {area:372}. Open the Gnomish Toolboxes."] = "Das gestrandete Schiff liegt im Flachwasser östlich von {area:372}. Öffne die Gnomish Toolboxes.",
	-- {npc:3139} Gar'Thok · {area:362} Razor Hill
	["back at {npc:3139} in {area:362}"] = "zurück bei {npc:3139} in {area:362}",

	-- Step 19: North Durotar
	-- {zone:1411} Durotar
	["North {zone:1411}"] = "Nördliches {zone:1411}",
	-- {npc:3293} Rezlak · {area:362} Razor Hill · {npc:3193} Misha Tor'kren
	["{npc:3293} stands on the road north of {area:362}, {npc:3193} at her farm west of it."] = "{npc:3293} steht an der Straße nördlich von {area:362}, {npc:3193} auf ihrer Farm westlich davon.",

	-- Step 20: Thunder Ridge and Razorwind Canyon
	-- {area:369} Thunder Ridge · {area:410} Razorwind Canyon
	["{area:369} and {area:410}"] = "{area:369} und {area:410}",
	-- {npc:3203} Fizzle Darkstorm · {area:369} Thunder Ridge · {zone:1454} Orgrimmar · {area:410} Razorwind Canyon · {area:362} Razor Hill · {item:4891} Kron's Amulet
	["{npc:3203} keeps a Burning Blade camp in {area:369}, south of {zone:1454}, among the thunder lizards. The supply sacks lie in {area:410}, north of {area:362}. {item:4891} drops from the crocolisks along the river to the west, about one in ten."] = "{npc:3203} hat ein Lager der Burning Blade in {area:369}, südlich von {zone:1454}, zwischen den Donnerechsen. Die Vorratssäcke liegen in {area:410}, nördlich von {area:362}. {item:4891} lassen die Krokilisken am Fluss im Westen fallen, etwa jeder zehnte.",

	-- Step 21: Rezlak and Misha
	-- {npc:3293} Rezlak
	["{npc:3293} and Misha"] = "{npc:3293} und Misha",
	-- {npc:3118} Dustwind Storm Witch · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm · {npc:3293} Rezlak · {quest:97282} Stormy Potential
	["A {npc:3118} may drop a {item:277661}: use it to start {quest:97281}. Once you hand that in, {npc:3293} offers {quest:97282}."] = "Ein {npc:3118} lässt vielleicht einen {item:277661} fallen: Benutze ihn, um {quest:97281} zu starten. Sobald du die abgegeben hast, bietet {npc:3293} {quest:97282} an.",
	-- {npc:3117} Dustwind Savage · {area:370} Drygulch Ravine
	["{npc:3117}, in {area:370}"] = "{npc:3117}, in {area:370}",

	-- Step 22: Stormy Potential
	-- {area:369} Thunder Ridge · {npc:3293} Rezlak
	-- plural, as words: Charged Thunder Lizard Organs = {item:277665} Charged Thunder Lizard Organ
	["The Charged Thunder Lizard Organs come from the thunder lizards on {area:369}, just west of {npc:3293}."] = "Die Charged Thunder Lizard Organs stammen von den Donnerechsen auf {area:369}, gleich westlich von {npc:3293}.",

	-- Step 24: Skull Rock
	-- {quest:828} Margoz · {quest:827} Skull Rock · {zone:1454} Orgrimmar
	["{quest:828} camps outside {quest:827}, the cave just east of {zone:1454}."] = "{quest:828} lagert vor {quest:827}, der Höhle gleich östlich von {zone:1454}.",

	-- Step 25: Orgrimmar: Neeru Fireblade and Nazgrel
	-- {zone:1454} Orgrimmar · {npc:3216} Neeru Fireblade · {npc:3230} Nazgrel
	["{zone:1454}: {npc:3216} and {npc:3230}"] = "{zone:1454}: {npc:3216} und {npc:3230}",
	-- {quest:829} Neeru Fireblade · {object:172960} Cleft of Shadow · {npc:3230} Nazgrel
	["{quest:829} is in the {object:172960}; {npc:3230} in Grommash Hold beside Thrall."] = "{quest:829} ist in der {object:172960}; {npc:3230} in der Halle Grommash neben Thrall.",

	-- Step 26: Far Watch Post
	-- {zone:1454} Orgrimmar · {zone:1413} Barrens · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth · {area:379} Far Watch Post
	["Run out of {zone:1454}'s west gate and over the bridge into the {zone:1413}. {npc:3337} and {quest:809} stand at {area:379}."] = "Lauf durchs Westtor von {zone:1454} und über die Brücke ins {zone:1413}. {npc:3337} und {quest:809} stehen bei {area:379}.",
	-- {quest:842} Crossroads Conscription · {npc:3338} Sergra Darkthorn
	["{quest:842}, +100: to {npc:3338}"] = "{quest:842}, +100: zu {npc:3338}",

	-- Step 28: Vehena: A Donation of Wool
	-- {npc:14727} Vehena · {item:14047} Runecloth · {quest:7837} Additional Runecloth
	["From here it is cloth. Wool, Silk and Mageweave must all be handed in before {npc:14727} offers the {item:14047} donation, and {quest:7837} needs the {item:14047} donation. Buy cloth at the Auction House, or farm it: humanoids drop it, Wool from level 15 to 25, Silk 25 to 40, Mageweave 40 to 50, {item:14047} 50 and up. At 60 farm mobs of level 52 or more: lower ones are grey."] = "Ab hier geht es um Stoff. Wolle, Seide und Magiestoff müssen alle abgegeben sein, bevor {npc:14727} die {item:14047}-Spende anbietet, und {quest:7837} braucht die {item:14047}-Spende. Kauf Stoff im Auktionshaus oder farme ihn: Humanoide lassen ihn fallen, Wolle von Stufe 15 bis 25, Seide 25 bis 40, Magiestoff 40 bis 50, {item:14047} ab 50. Auf 60 farme Mobs ab Stufe 52: niedrigere sind grau.",
	-- {item:2592} Wool Cloth
	["{item:2592}: the Thistlefur furbolgs drop it about one kill in four"] = "{item:2592}: die Thistlefur-Furbolgs lassen ihn bei etwa jedem vierten Kill fallen",

	-- Step 29: A Donation of Silk
	-- {area:287} Hillsbrad
	["Silk: the Syndicate in {area:287} and Alterac drop it about one kill in three, or buy it."] = "Seide: die Syndicate in {area:287} und Alterac lassen sie bei etwa jedem dritten Kill fallen, oder kauf sie.",
	-- {item:4306} Silk Cloth
	["{item:4306}: the Syndicate"] = "{item:4306}: die Syndicate",

	-- Step 30: A Donation of Mageweave
	-- {zone:1448} Felwood · {zone:1446} Tanaris
	["Mageweave: the Jadefire satyrs in southern {zone:1448} and the Dunemaul ogres in {zone:1446} drop it about one kill in three, or buy it."] = "Magiestoff: die Jadefire-Satyrn im Süden von {zone:1448} und die Dunemaul-Oger in {zone:1446} lassen ihn bei etwa jedem dritten Kill fallen, oder kauf ihn.",
	-- {item:4338} Mageweave Cloth
	["{item:4338}: the Jadefire satyrs"] = "{item:4338}: die Jadefire-Satyrn",

	-- Step 31: A Donation of Runecloth
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand · {zone:1423} Eastern Plaguelands · {area:2577} Dire Maul · {zone:1444} Feralas · {zone:1451} Silithus
	["{item:14047}: the Scarlet at {area:2266} in the {zone:1423}, the Gordok ogres outside {area:2577} in {zone:1444} and the Twilight camps of {zone:1451} drop it about one kill in three. The Auction House is faster if you have gold."] = "{item:14047}: die Scharlachroten bei {area:2266} im {zone:1423}, die Gordok-Oger vor {area:2577} in {zone:1444} und die Lager der Twilight in {zone:1451} lassen ihn bei etwa jedem dritten Kill fallen. Das Auktionshaus geht schneller, wenn du Gold hast.",
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand
	["{item:14047}: the Scarlet outside {area:2266}"] = "{item:14047}: die Scharlachroten vor {area:2266}",

	-- Step 32: Everlook: A Little Luck
	-- {quest:969} Luck Be With You · {npc:11755} Harlo Wigglesworth · {area:2255} Everlook · {npc:10307} Witch Doctor Mau'ari · {item:12334} Frostmaul Shards · {area:2249} Frostwhisper Gorge · {zone:1452} Winterspring
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["{quest:969} is level 60, so it pays in full. {npc:11755} in {area:2255} sends you to {npc:10307}, who stands in the same town. The {item:12334} lie on the ground in {area:2249}, the canyon at the south end of {zone:1452}, and the Frostmaul Giants there drop them too (about one in five). The giants are elite level 59 and 60 and stand close together: pick the shards at the edges, pull one giant at a time, or bring a friend."] = "{quest:969} ist Stufe 60, wird also voll ausgezahlt. {npc:11755} in {area:2255} schickt dich zu {npc:10307}, der in derselben Stadt steht. Die {item:12334} liegen auf dem Boden in {area:2249}, der Schlucht am Südende von {zone:1452}, und die Frostmaul-Riesen dort lassen sie auch fallen (etwa jeder fünfte). Die Riesen sind Elite der Stufe 59 und 60 und stehen dicht beieinander: Sammle die Splitter an den Rändern, zieh einen Riesen nach dem anderen oder nimm einen Freund mit.",

	-- Step 33: Blackrock Mountain, with a group
	["Blackrock Mountain, with a group"] = "Schwarzfels, mit einer Gruppe",
	-- {area:1583} Blackrock Spire · {faction:530} Darkspear Trolls · {area:340} Kargath · {zone:1418} Badlands · {quest:4903} Warlord's Command · {npc:3144} Eitrigg · {zone:1458} Undercity · {area:978} Zul'Farrak · {zone:1425} Hinterlands
	["For The Horde! (Rend's head, {area:1583}) and The Lord of Blackrock (Nefarian's head) pay 200 to every Horde city, the {faction:530} included. {area:340} in the {zone:1418} starts the Rend chain: {quest:4903}, {npc:3144}'s Wisdom, then For The Horde!. Take them when your group goes. The Spider God chain of the {zone:1458} guide ({area:978} and the {zone:1425}) pays 225 Darkspear on the way."] = "For The Horde! (Rends Kopf, {area:1583}) und The Lord of Blackrock (Nefarians Kopf) bringen 200 für jede Horde-Stadt, die {faction:530} eingeschlossen. {area:340} in den {zone:1418} startet die Rend-Reihe: {quest:4903}, {npc:3144}s Wisdom, dann For The Horde!. Nimm sie an, wenn deine Gruppe losgeht. Die Spider-God-Reihe aus dem Guide der {zone:1458} ({area:978} und die {zone:1425}) bringt unterwegs 225 Darkspear.",
	-- {npc:9077} Warlord Goretooth · {quest:4903} Warlord's Command
	["{npc:9077}: {quest:4903}, a group of five"] = "{npc:9077}: {quest:4903}, eine Gruppe aus fünf",

	-- Step 34: Additional Runecloth to Honored
	-- {quest:7837} Additional Runecloth
	["{quest:7837} to Honored"] = "{quest:7837} bis Wohlwollend",
	-- {quest:7837} Additional Runecloth · {item:14047} Runecloth
	["{quest:7837}: 20 {item:14047} for 50 reputation, as often as you like. Friendly to Honored is 6,000: 120 hand-ins, 2,400 {item:14047}, less what the quests gave you (a troll starts at Friendly 1,000: 100 hand-ins; an Undead or Skyborne at Neutral 2,000 first needs 20 more to reach Friendly). Hand in every 20 you carry, one after another."] = "{quest:7837}: 20 {item:14047} für 50 Ruf, so oft du willst. Von Freundlich bis Wohlwollend sind es 6.000: 120 Abgaben, 2.400 {item:14047}, abzüglich dessen, was die Quests dir gegeben haben (ein Troll startet bei Freundlich 1.000: 100 Abgaben; ein Untoter oder Himmelsgeborener startet bei Neutral 2.000 und braucht zuerst 20 weitere, um Freundlich zu erreichen). Gib jedes Mal 20 ab, die du dabeihast, eine Abgabe nach der anderen.",

	-- Step 35: Additional Runecloth to Revered
	-- {quest:7837} Additional Runecloth
	["{quest:7837} to Revered"] = "{quest:7837} bis Respektvoll",
	-- {item:14047} Runecloth
	["Honored to Revered is 12,000: 240 hand-ins, 4,800 {item:14047}. The Auction House price of a stack decides whether to farm or buy."] = "Von Wohlwollend bis Respektvoll sind es 12.000: 240 Abgaben, 4.800 {item:14047}. Der Auktionshauspreis eines Stapels entscheidet, ob du farmst oder kaufst.",

	-- Step 36: Additional Runecloth to Exalted
	-- {quest:7837} Additional Runecloth
	["{quest:7837} to Exalted"] = "{quest:7837} bis Ehrfürchtig",
	-- {item:14047} Runecloth · {npc:7952} Zjolnir · {area:367} Sen'jin Village
	["Revered to Exalted is 21,000: 420 hand-ins, 8,400 {item:14047}. At Exalted, {npc:7952} in {area:367} sells the raptors to every Horde race: 20 gold for a level 40 raptor, 200 gold for a swift raptor at level 60 (Forever's prices); in Classic other races needed Exalted to buy them."] = "Von Respektvoll bis Ehrfürchtig sind es 21.000: 420 Abgaben, 8.400 {item:14047}. Bei Ehrfürchtig verkauft {npc:7952} in {area:367} die Raptoren an jedes Horde-Volk: 20 Gold für einen Raptor der Stufe 40, 200 Gold für einen schnellen Raptor auf Stufe 60 (Forevers Preise); in Classic mussten andere Völker Ehrfürchtig sein, um sie zu kaufen.",
	-- {npc:7952} Zjolnir
	["{npc:7952}: the raptors"] = "{npc:7952}: die Raptoren",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Dark Adepts and Shadowmages (level 58-60) drop it here; every Scourge kill here also counts toward the {object:92525} (see that guide). The Auction House works too."] = "Dunkle Adepten und Schattenmagier (Stufe 58-60) lassen ihn hier fallen; jeder Geißel-Kill hier zählt auch für die {object:92525} (siehe den Guide dazu). Das Auktionshaus geht auch.",
	-- ["Dunemaul ogres (level 45-48) drop it here. The Auction House works too."] = "Oger der Dünenbrecher (Stufe 45-48) lassen ihn hier fallen. Das Auktionshaus geht auch.",
	-- ["Keep handing in {quest:7837} until {faction:530} is Exalted. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Gib weiter {quest:7837} ab, bis {faction:530} Ehrfürchtig ist. {item:14047}: Dunkle Adepten und Schattenmagier (Stufe 58-60) im Gebiet {zone:1423} oder das Auktionshaus.",
	-- ["Keep handing in {quest:7837}, 20 {item:14047} at a time. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Gib weiter {quest:7837} ab, jeweils 20 {item:14047}. {item:14047}: Dunkle Adepten und Schattenmagier (Stufe 58-60) im Gebiet {zone:1423} oder das Auktionshaus.",
	-- ["Kolkar centaur (level 30-33) drop it here. The Auction House works too."] = "Zentauren der Kolkar (Stufe 30-33) lassen ihn hier fallen. Das Auktionshaus geht auch.",
	-- ["The training weapons lie on the ground in the Den and among the boars to the north. For the peons: target a sleeping {npc:10556} and use the {item:16114} on it."] = "Die Übungswaffen liegen in der Höhle auf dem Boden und zwischen den Ebern im Norden. Für die Peons: Wähle einen schlafenden {npc:10556} als Ziel und benutze den {item:16114} an ihm.",
	-- ["Venture Co. Enforcers at the {area:381} (level 16-17) drop it here. The Auction House works too."] = "Vollstrecker der Venture Co. an der {area:381} (Stufe 16-17) lassen ihn hier fallen. Das Auktionshaus geht auch.",
	-- ["{npc:10176}: Your Place in the World, +50"] = "{npc:10176}: Your Place in the World, +50",
	-- ["{npc:14727} takes cloth for {faction:530} in the {object:172961}, {zone:1454}. The first donations of Wool, Silk, Mageweave and {item:14047} (60 cloth each) are done once and give the most reputation per cloth; after them, {quest:7837} repeats until Exalted. Exalted with another race's city lets you buy that race's mounts. Forever's Legacy Diplomat perk increases reputation gains."] = "{npc:14727} nimmt Stoff für {faction:530} an, im {object:172961}, {zone:1454}. Die ersten Spenden von Woll-, Seiden-, Magie- und {item:14047} (je 60 Stoff) gibt es nur einmal, und sie bringen den meisten Ruf pro Stoff; danach wiederholt sich {quest:7837} bis Ehrfürchtig. Ehrfürchtig bei der Hauptstadt eines anderen Volkes erlaubt dir, dessen Reittiere zu kaufen. Forevers Vermächtnis-Vorteil „Diplomat“ erhöht den Rufgewinn.",
	-- ["{npc:14727}: {item:14047} delivered"] = "{npc:14727}: {item:14047} abgegeben",
	-- ["{quest:7837} takes 20 {item:14047} per turn-in and repeats as often as you like. Bring {item:14047} in multiples of 20 and hand them all in at once, one turn-in after another. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "{quest:7837} nimmt 20 {item:14047} pro Abgabe und lässt sich beliebig oft wiederholen. Bring {item:14047} in Vielfachen von 20 mit und gib alles auf einmal ab, eine Abgabe nach der anderen. {item:14047}: Dunkle Adepten und Schattenmagier (Stufe 58-60) im Gebiet {zone:1423} oder das Auktionshaus.",
}
