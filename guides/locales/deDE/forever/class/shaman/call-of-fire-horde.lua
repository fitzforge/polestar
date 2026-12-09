-- German (deDE): the guide forever/class/shaman/call-of-fire-horde (forever/class/shaman/call-of-fire-horde.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:1522} Call of Fire
	["{quest:1522} (Horde)"] = "{quest:1522} (Horde)",
	-- {item:5176} Fire Totem · {spell:3599} Searing Totem · {item:263412} Totem of Charged Flames
	["Your {item:5176} for every fire totem, {spell:3599} with it, and Forever's {item:263412}."] = "Dein {item:5176} für jedes Feuertotem, {spell:3599} damit und Forevers {item:263412}.",

	-- Step 1: Swart
	-- {npc:3173} Swart · {area:362} Razor Hill · {npc:5907} Kranal Fiss · {zone:1413} Barrens · {npc:5892} Searn Firewarder · {zone:1454} Orgrimmar
	["At 10 {npc:3173}, the shaman trainer on the east side of {area:362}, sends you to {npc:5907} in the {zone:1413}. Already carry {npc:5892}'s letter from {zone:1454}? It goes to {npc:5907} too: skip {npc:3173}."] = "Mit Stufe 10 schickt dich {npc:3173}, der Schamanenlehrer auf der Ostseite von {area:362}, zu {npc:5907} im {zone:1413}. Trägst du schon den Brief von {npc:5892} aus {zone:1454} bei dir? Der geht auch an {npc:5907}: Überspring {npc:3173}.",

	-- Step 2: Narm Skychaser
	-- {npc:3066} Narm Skychaser · {area:222} Bloodhoof Village · {npc:5907} Kranal Fiss · {zone:1413} Barrens · {npc:5906} Xanis Flameweaver · {zone:1456} Thunder Bluff
	["At 10 {npc:3066}, the shaman trainer in {area:222}, sends you to {npc:5907} in the {zone:1413}. Already carry {npc:5906}'s letter from {zone:1456}? It goes to {npc:5907} too: skip Narm."] = "Mit Stufe 10 schickt dich {npc:3066}, der Schamanenlehrer in {area:222}, zu {npc:5907} im {zone:1413}. Trägst du schon den Brief von {npc:5906} aus {zone:1456} bei dir? Der geht auch an {npc:5907}: Überspring Narm.",

	-- Step 3: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {zone:1411} Durotar · {area:1704} Grol'dom Farm · {area:379} Far Watch Post · {zone:1440} Ashenvale
	["{npc:5907} is not in the Crossroads: take the road north from the Crossroads and fork east towards {zone:1411}; past {area:1704} he paces by a tall tower east of the road (from {zone:1411}: over the Southfury bridge, past {area:379}). If you reach {zone:1440} you went too far."] = "{npc:5907} ist nicht in den Crossroads: Nimm die Straße nördlich der Crossroads und biege nach Osten Richtung {zone:1411} ab; hinter {area:1704} läuft er bei einem hohen Turm östlich der Straße umher (von {zone:1411} aus: über die Southfury-Brücke, vorbei an {area:379}). Wenn du {zone:1440} erreichst, bist du zu weit gegangen.",

	-- Step 4
	-- {npc:5907} Kranal Fiss · {npc:3173} Swart
	["{npc:5907}: {npc:3173}'s letter"] = "{npc:5907}: Brief von {npc:3173}",

	-- Step 5
	-- {npc:5907} Kranal Fiss · {npc:5892} Searn Firewarder
	["{npc:5907}: {npc:5892}'s letter"] = "{npc:5907}: Brief von {npc:5892}",

	-- Step 6
	-- {npc:5907} Kranal Fiss · {npc:3066} Narm Skychaser
	["{npc:5907}: {npc:3066}'s letter"] = "{npc:5907}: Brief von {npc:3066}",

	-- Step 7
	-- {npc:5907} Kranal Fiss · {npc:5906} Xanis Flameweaver
	["{npc:5907}: {npc:5906}'s letter"] = "{npc:5907}: Brief von {npc:5906}",

	-- Step 8: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {item:6653} Torch of the Dormant Flame
	["{npc:5907} hands you the {item:6653}: keep it until the end of the chain."] = "{npc:5907} gibt dir {item:6653}: Behalte sie bis zum Ende der Questreihe.",

	-- Step 9: Telf Joolam
	-- {zone:1411} Durotar · {npc:5900} Telf Joolam
	["Back east over the bridge, then south along the {zone:1411} bank of the river to where the mountains meet the water. The trail up starts at the foot of the mountain beside a small dark stone carved with symbols, near the quilboar camp; it is narrow, and a slip costs fall damage. {npc:5900} keeps the shrine at the top."] = "Zurück nach Osten über die Brücke, dann südlich am {zone:1411}-Ufer des Flusses entlang, bis die Berge auf das Wasser treffen. Der Pfad hinauf beginnt am Fuß des Berges neben einem kleinen dunklen Stein mit eingeritzten Symbolen, nahe dem Stacheleber-Lager; er ist schmal, und ein Ausrutscher kostet Fallschaden. {npc:5900} hütet oben den Schrein.",

	-- Step 10: Fire Tar
	-- {item:5026} Fire Tar
	-- plural, as words: Fireballs = {spell:133} Fireball
	["The Razormane casters north-east of the Crossroads drop the {item:5026} three times in four: Water Seekers and Thornweavers (level 10-11), Geomancers (level 12-13, they throw Fireballs and run for help when hurt) and Mystics (level 13-14, they heal themselves at low health). Pull them one at a time."] = "Die Razormane-Zauberwirker nordöstlich der Crossroads lassen {item:5026} in drei von vier Fällen fallen: Water Seekers und Thornweavers (Stufe 10-11), Geomancers (Stufe 12-13, sie werfen Feuerbälle und rufen bei Verletzung um Hilfe) und Mystics (Stufe 13-14, sie heilen sich bei niedriger Gesundheit selbst). Pull sie einzeln.",

	-- Step 11: Reagent Pouch
	-- {spell:348} Immolate · {area:371} Dustwind Cave · {area:362} Razor Hill · {area:817} Skull Rock · {zone:1454} Orgrimmar
	-- plural, as words: Burning Blade Cultists = {npc:3199} Burning Blade Cultist
	["The Burning Blade Cultists (level 10-11, they call imps and cast {spell:348}) live deep in {area:371} north of {area:362}: climb the ramp just north-east of town and stay on the high ground above the ravines. The orcs at the cave mouth are not cultists; the cultists are further in, off to the left. Three kills in four drop a pouch. {area:817} by {zone:1454} is the wrong cave."] = "Die Kultisten der Burning Blade (Stufe 10-11, sie rufen Wichtel und wirken {spell:348}) leben tief in {area:371} nördlich von {area:362}: Steig die Rampe direkt nordöstlich der Stadt hinauf und bleib auf dem hohen Gelände über den Schluchten. Die Orcs am Höhleneingang sind keine Kultisten; die Kultisten sind weiter drinnen, links. Drei von vier Kills lassen einen Beutel fallen. {area:817} bei {zone:1454} ist die falsche Höhle.",

	-- Step 12: Telf Joolam
	-- {npc:5900} Telf Joolam · {quest:1464} Fire Sapta
	["Back up the trail to {npc:5900}. He makes the {quest:1464} from the tar and the pouch and hands it to you with the torch: keep both."] = "Geh den Pfad wieder hinauf zu {npc:5900}. Er stellt aus dem Teer und dem Beutel {quest:1464} her und gibt sie dir zusammen mit der Fackel: Behalte beides.",

	-- Step 13: Lost the Fire Sapta?
	-- {quest:1464} Fire Sapta
	["Lost the {quest:1464}?"] = "{quest:1464} verloren?",
	-- {quest:1464} Fire Sapta · {npc:5900} Telf Joolam
	["Only if the {quest:1464} is gone from your bags: {npc:5900} gives you another."] = "Nur wenn {quest:1464} nicht mehr in deinen Taschen ist: {npc:5900} gibt dir eine neue.",
	-- {npc:5900} Telf Joolam · {quest:1464} Fire Sapta
	["{npc:5900}: a new {quest:1464}"] = "{npc:5900}: eine neue {quest:1464}",

	-- Step 14: The Minor Manifestation of Fire
	-- {npc:5893} Minor Manifestation of Fire
	["The {npc:5893}"] = "{npc:5893}",
	-- {item:6636} Fire Sapta · {object:63674} Shaman Shrine · {spell:8017} Rockbiter Weapon · {spell:8042} Earth Shock · {item:6655} Glowing Ember
	["Drink the {item:6636} beside the {object:63674}, the big grey stone just below the summit, then climb to the plateau. Of the fire elementals there only the one in the middle can be attacked: it is level 12, immune to fire and grows stronger the longer the fight lasts, so open at once with {spell:8017} and {spell:8042} and leave the others alone. Its {item:6655} drops every time."] = "Trink den {item:6636} neben {object:63674}, dem großen grauen Stein knapp unterhalb des Gipfels, und steig dann zum Plateau hinauf. Von den Feuerelementaren dort kann nur das in der Mitte angegriffen werden: Es hat Stufe 12, ist immun gegen Feuer und wird stärker, je länger der Kampf dauert. Eröffne also sofort mit {spell:8017} und {spell:8042} und lass die anderen in Ruhe. Seine {item:6655} fällt jedes Mal.",
	-- {item:6636} Fire Sapta · {object:63674} Shaman Shrine
	["{item:6636}, beside the {object:63674}"] = "{item:6636}, neben {object:63674}",

	-- Step 15: The Brazier of the Dormant Flame
	-- {object:61934} Brazier of the Dormant Flame
	["The {object:61934}"] = "{object:61934}",
	-- {object:61934} Brazier of the Dormant Flame · {item:277329} Torch of Eternal Flame
	["The {object:61934} on the plateau takes the ember with the torch in the bags. The next quest, the lit {item:277329}, does not open by itself: it takes a second click."] = "Der {object:61934} auf dem Plateau nimmt die Glut mit der Fackel in den Taschen auf. Die nächste Quest, das entzündete {item:277329}, öffnet sich nicht von selbst: Sie braucht einen zweiten Klick.",

	-- Step 16: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {item:5176} Fire Totem
	["Down the trail, back over the bridge to {npc:5907} by his tower. Keep the {item:5176} in your bags for good: every fire totem needs it."] = "Den Pfad hinunter, zurück über die Brücke zu {npc:5907} an seinem Turm. Behalte {item:5176} dauerhaft in deinen Taschen: Jedes Feuertotem braucht ihn.",
	-- {npc:5907} Kranal Fiss · {spell:3599} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:5907}: {spell:3599}, your {item:5176} and the {item:263412}"] = "{npc:5907}: {spell:3599}, dein {item:5176} und {item:263412}",

	-- Step 17: Sessaria Skystride
	-- {npc:252382} Sessaria Skystride · {npc:251968} Ayessa Dawnsinger · {area:16638} Valanaar · {item:6653} Torch of the Dormant Flame · {npc:254082} Aarnor Galestrike · {quest:97243} Call of Fire · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {spell:8050} Flame Shock · {npc:268605} Kuramaa
	["At 10 {npc:252382}, the shaman trainer beside {npc:251968} in {area:16638}, hands you the {item:6653} ({npc:254082} offers the same quest). Already left the isle? A {quest:97243} sends you back to them: take the skycutter from the cliffs south of {area:17045}, north of {zone:1456}. Learn {spell:8050} from her now: {npc:268605}, later in the chain, only takes fire damage."] = "Mit Stufe 10 gibt dir {npc:252382}, die Schamanenlehrerin neben {npc:251968} in {area:16638}, {item:6653} ({npc:254082} bietet dieselbe Quest an). Hast du die Insel schon verlassen? {quest:97243} schickt dich zu ihnen zurück: Nimm den Himmelsschneider von den Klippen südlich von {area:17045}, nördlich von {zone:1456}. Lerne jetzt {spell:8050} bei ihr: {npc:268605} später in der Questreihe nimmt nur Feuerschaden.",

	-- Step 18: Olariaan Swiftburn
	-- {area:16638} Valanaar · {area:16663} Windfield Orchard · {npc:268592} Olariaan Swiftburn
	["The Shrine of Flames hides on the island's outer rim south-west of {area:16638}, just south-east of {area:16663}: {npc:268592} keeps it."] = "Der Schrein der Flammen versteckt sich am äußeren Rand der Insel südwestlich von {area:16638}, direkt südöstlich von {area:16663}: {npc:268592} hütet ihn.",

	-- Step 19: Skypriest Faladiel
	-- {npc:268602} Skypriest Faladiel · {area:16638} Valanaar · {area:16629} Shrine of Akir · {area:17675} East Pylon Watchtower
	["{npc:268602} (level 10, a turncoat Windshaper with a single spawn) holds the farm north-east past {area:16638}, just south of the {area:16629}, on the hill west of the falls north of the {area:17675}. Kill him and take his heart."] = "{npc:268602} (Stufe 10, ein abtrünniger Windformer mit nur einem Spawn) hält die Farm nordöstlich hinter {area:16638}, direkt südlich von {area:16629}, auf dem Hügel westlich der Fälle nördlich von {area:17675}. Töte ihn und nimm sein Herz.",

	-- Step 20: Olariaan Swiftburn
	-- {npc:268592} Olariaan Swiftburn
	["Back to {npc:268592} at the Shrine of Flames."] = "Zurück zu {npc:268592} am Schrein der Flammen.",

	-- Step 21: Kuramaa
	-- {object:660848} Kuramaa's Stump (no name in this language: may be words) · {area:16638} Valanaar · {npc:268605} Kuramaa · {spell:8050} Flame Shock
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["{object:660848} is the twisted stump on the hilltop by the Shen'dar Highlands Anchor Pylon, west of {area:16638}, in the hills south of the Windsong Crawlers' lakes. Knock on it to call {npc:268605} (level 10). The spirit shrugs off most magic: only fire hurts it, so keep {spell:8050} on it. Take its wooden mask."] = "{object:660848} ist der verdrehte Baumstumpf auf der Hügelkuppe beim Shen'dar-Highlands-Ankerpylon, westlich von {area:16638}, in den Hügeln südlich der Seen der Windweisenkriecher. Klopf darauf, um {npc:268605} (Stufe 10) zu rufen. Der Geist wehrt die meiste Magie ab: Nur Feuer verletzt ihn, also halte {spell:8050} auf ihm. Nimm seine Holzmaske.",
	-- {object:660848} Kuramaa's Stump (no name in this language: may be words)
	["{object:660848}: knock on the bark"] = "{object:660848}: klopf auf die Rinde",

	-- Step 22: The Eternal Flame
	-- {object:148418} Eternal Flame
	["The {object:148418}"] = "{object:148418}",
	-- {object:148418} Eternal Flame · {npc:268679} Brazier of Eternal Flame · {npc:252382} Sessaria Skystride · {area:16638} Valanaar · {npc:268592} Olariaan Swiftburn
	["Once taken, the {object:148418} lasts six minutes, so the walk to the {npc:268679} beside {npc:252382} in {area:16638} has no room for detours. If it runs out, the quest can be taken again from {npc:268592}."] = "Einmal angenommen hält {object:148418} sechs Minuten, der Weg zum {npc:268679} neben {npc:252382} in {area:16638} lässt also keine Umwege zu. Wenn die Zeit abläuft, kannst du die Quest bei {npc:268592} erneut annehmen.",
	-- {npc:268679} Brazier of Eternal Flame · {area:16638} Valanaar
	["the ritual, then the {npc:268679} in {area:16638}"] = "das Ritual, dann {npc:268679} in {area:16638}",

	-- Step 23: Sessaria Skystride
	-- {item:5176} Fire Totem
	["Keep the {item:5176} in your bags for good: every fire totem needs it."] = "Behalte {item:5176} dauerhaft in deinen Taschen: Jedes Feuertotem braucht ihn.",
	-- {npc:252382} Sessaria Skystride · {spell:3599} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:252382}: {spell:3599}, your {item:5176} and the {item:263412}"] = "{npc:252382}: {spell:3599}, dein {item:5176} und {item:263412}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 10 {npc:252382}, the shaman trainer beside {npc:251968} in {area:16638}, hands you the {item:6653} ({npc:254082} offers the same quest). Already left the isle? A {quest:97243} sends you back to them: take the skycutter from the cliffs south of {area:17045}, north of {zone:1456}. Learn Flame Shock from her now: {npc:268605}, later in the chain, only takes fire damage."] = "Mit Stufe 10 gibt dir {npc:252382}, die Schamanenlehrerin neben {npc:251968} in {area:16638}, {item:6653} ({npc:254082} bietet dieselbe Quest an). Hast du die Insel schon verlassen? Eine {quest:97243} schickt dich zu ihnen zurück: Nimm den Skycutter von den Klippen südlich von {area:17045}, nördlich von {zone:1456}. Lerne jetzt Flammenschock von ihr: {npc:268605}, später in der Reihe, nimmt nur Feuerschaden.",
	-- ["Back to {npc:268592}. Accept the last quest, then wait by the {npc:268762} while he performs the ritual; when the fire spirits light the {object:148418}, hold the torch to it. From then you have six minutes: carry the flame straight to the {npc:268679} beside {npc:252382} in {area:16638}, with no detours or fights. Timer out? Abandon the quest and take it again from {npc:268592}."] = "Zurück zu {npc:268592}. Nimm die letzte Quest an und warte dann bei {npc:268762}, während er das Ritual durchführt; wenn die Feuergeister {object:148418} entzünden, halte die Fackel daran. Ab dann hast du sechs Minuten: Trag die Flamme auf direktem Weg zu {npc:268679} neben {npc:252382} in {area:16638}, ohne Umwege oder Kämpfe. Zeit abgelaufen? Brich die Quest ab und nimm sie bei {npc:268592} erneut an.",
	-- ["Click the {object:61934} on the plateau with the torch in your bags to place the ember, then click it a second time: the next quest does not open by itself. It gives you the lit {item:277329}."] = "Klicke auf dem Plateau mit der Fackel in deinen Taschen auf {object:61934}, um die Glut abzulegen, und klicke dann ein zweites Mal darauf: Die nächste Quest öffnet sich nicht von selbst. Du erhältst die entzündete {item:277329}.",
	-- ["Drink the {item:6636} beside the {object:63674}, the big grey stone just below the summit, then climb to the plateau. Of the fire elementals there only the one in the middle can be attacked: it is level 12, immune to fire and grows stronger the longer the fight lasts, so open at once with Rockbiter Weapon and Earth Shock and leave the others alone. Its {item:6655} drops every time."] = "Trink {item:6636} neben dem {object:63674}, dem großen grauen Stein direkt unterhalb des Gipfels, und steig dann auf das Plateau. Von den Feuerelementaren dort kann nur das in der Mitte angegriffen werden: Es ist Stufe 12, immun gegen Feuer und wird stärker, je länger der Kampf dauert, also eröffne sofort mit Waffe des Felsbeißers und Erdschock und lass die anderen in Ruhe. Sein {item:6655} fällt jedes Mal.",
	-- ["The Burning Blade Cultists (level 10-11, they call imps and cast Immolate) live deep in {area:371} north of {area:362}: climb the ramp just north-east of town and stay on the high ground above the ravines. The orcs at the cave mouth are not cultists; the cultists are further in, off to the left. Three kills in four drop a pouch. {area:817} by {zone:1454} is the wrong cave."] = "Die Burning Blade Cultists (Stufe 10-11, sie rufen Wichtel und wirken Feuerbrand) leben tief in {area:371} nördlich von {area:362}: Steig die Rampe direkt nordöstlich der Stadt hinauf und bleib auf der Anhöhe über den Schluchten. Die Orcs am Höhleneingang sind keine Cultists; die Cultists sind weiter drinnen, links davon. Drei von vier Kills lassen einen Beutel fallen. {area:817} bei {zone:1454} ist die falsche Höhle.",
	-- ["{object:660848} is the twisted stump on the hilltop by the Shen'dar Highlands Anchor Pylon, west of {area:16638}, in the hills south of the Windsong Crawlers' lakes. Knock on it to call {npc:268605} (level 10). The spirit shrugs off most magic: only fire hurts it, so keep Flame Shock on it. Take its wooden mask."] = "{object:660848} ist der verdrehte Baumstumpf auf dem Hügel beim Shen'dar Highlands Anchor Pylon, westlich von {area:16638}, in den Hügeln südlich der Seen der Windsong Crawlers. Klopf darauf, um {npc:268605} (Stufe 10) zu rufen. Der Geist schüttelt die meisten Zauber ab: Nur Feuer verletzt ihn, also halte Flammenschock auf ihm. Nimm seine Holzmaske.",
}
