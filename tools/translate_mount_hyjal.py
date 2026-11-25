#!/usr/bin/env python3
"""Apply German (deDE) translations to the mount-hyjal guide.

Reads guides/locales/deDE/forever/50-60/mount-hyjal.lua, replaces every empty
value with the German translation keyed by the English key text, and writes the
result back. Tokens like {area:616} or {npc:256222} are preserved verbatim.
Values are wrapped in double quotes; no value contains a double quote, so no
Lua escaping is needed beyond the existing format.
"""
import re
from pathlib import Path

PATH = Path(
    "/home/tobber/src/polestar/guides/locales/deDE/forever/50-60/mount-hyjal.lua"
)

TRANSLATION = {
    "About 100 quests in Forever's new endgame zone, 57 to 59, then on to {zone:1451}.": (
        "Rund 100 Quests im neuen Endgame-Zone von Forever, 57 bis 59, dann weiter zu {zone:1451}."
    ),
    "Into {area:616}": "Hinein in {area:616}.",
    "New in Forever: this guide follows what players did on {area:616}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{area:616} lies south of {zone:1452}. Fly to {area:2255} (from Theramore on the Alliance route; the Horde route already ends there), bind your Hearthstone at the inn (partway through this guide {npc:256222} sends you to {area:493}, and the way there starts in {area:2255}), then ride south down the road through {area:2249} and on through {area:2256}, which leads up into {area:616}.\nCareful: elites stand along the whole way in. Frostmaul Giants and Preservers (59-60) flank the road through {area:2249}, and Hederine Slayers, Initiates and Manastalkers (57-58) line {area:2256} from its mouth to the zone line, with {npc:10201} (61) on its east side. Follow the arrows' line at full speed, never stop or fight on the way, and don't turn off it.":
        "Neu in Forever: Dieser Guide folgt dem, was Spieler auf {area:616} gemacht haben. Falls ein Schritt falsch ist, sag Bescheid auf Polestars Discord oder GitHub und nenne den Schritt.\n{area:616} liegt südlich von {zone:1452}. Fliege zu {area:2255} (von der Alliance-Route aus Theramore; die Horde-Route endet bereits dort), binds deinen Hearthstone im Gasthaus (teils in diesem Guide schickt dich {npc:256222} zu {area:493}, und der Weg dahin beginnt in {area:2255}), dann fahr südlich ab mit der Straße durch {area:2249} und weiter durch {area:2256}, die nach oben in {area:616} führt.\nAchtung: Eliten stehen entlang der gesamten Einfahrt. Frostmaul-Giganten und Erhalter (59–60) flankieren die Straße durch {area:2249}, und Hederine-Schlächter, Anfänger und Manastalker (57–58) hängen an {area:2256} von seinem Mund bis zur Zonengrenze, mit {npc:10201} (61) an der östlichen Seite. Folge der Pfeile-Linie in voller Geschwindigkeit, halte nie an und kämpfe nicht auf dem Weg und wende dich nicht von ihr ab.",
    "The road through {area:2249}": "Die Straße durch {area:2249}.",
    "The mouth of {area:2256}": "Mündung von {area:2256}.",
    "Turn west here": "Hier nach Westen.",
    "The road in": "Die Straße hinein.",
    "{npc:266803} (Alliance) and {npc:266802} (Horde) wait together by the road a little inside the zone.": (
        "{npc:266803} (Alliance) und {npc:266802} (Horde) warten zusammen an der Straße, etwas innerhalb der Zone."
    ),
    "{quest:96833}: for {npc:256222}, the hermit": "{quest:96833}: für {npc:256222}, den Einsiedler.",
    "{quest:96830}: for {npc:244512} in {area:16848}, later in this guide; keep it": (
        "{quest:96830}: für {npc:244512} in {area:16848}, später in diesem Guide; behalten"
    ),
    "The cog lies by the path south-west of the camp, on your way to {npc:256222}.": (
        "Der Zahnrad liegt am Wege sudwestlich des Lagerfeldes, auf dem Weg zu {npc:256222}."
    ),
    "{npc:256222}, the hermit, lives at the Hermit's Abode a little further south-west. He takes the cog too.": (
        "{npc:256222}, der Einsiedler, lebt am Einsiedler-Haus, etwas weiter sudwestlich. Er nimmt das Zahnrad ebenfalls mit."
    ),
    "{quest:96796}: for {npc:249235}, on the way": "{quest:96796}: für {npc:249235}, auf dem Weg.",
    "Seeds and owl eggs": "Samen und Eulen-Eier.",
    "The seeds and the owl eggs lie on the slopes between the Hermit's Abode and the road you came in on: search north-east up towards {npc:266803} and {npc:266802}.": (
        "Die Samen und die Eulen-Eier liegen auf den Hügeln zwischen dem Einsiedler-Haus und der Straße, auf der du hierinkamst: suche nordöstlich auf zum {npc:266803} und {npc:266802}."
    ),
    "{npc:249235}'s workshop": "{npc:249235}'s Workshop.",
    "North-west over the shrub field to {npc:249235}'s workshop on the slope above it. {quest:91923}, an elite (level 57), patrols the field, and {npc:248709}, an elite ancient (level 56), stands in its middle: give both room. Ghansurok, an elite chimaera (level 61), prowls around the workshop itself: see where he is before you ride up to {npc:249235}.": (
        "Nordwestlich über das Büschenfeld zum {npc:249235}'s Workshop auf dem Hang davor. {quest:91923}, ein Elite-(Level 57), patrolliert das Feld, und {npc:248709}, ein Elite-Uralt (Level 56), steht in seiner Mitte: gewähre beiden Platz. Ghansurok, eine Elite-Chimäre (Level 61), patrolliert das Workshop selbst: sieh dich um, bevor du auf {npc:249235} aufauffährst."
    ),
    "{quest:92008}: for {npc:228216} in {area:2255}; you go there from {area:493} at the end of this guide": (
        "{quest:92008}: für {npc:228216} in {area:2255}; du gehst dort von {area:493} am Ende dieses Guides aus."
    ),
    "The ancients' outpost": "Das Lager der Uralten.",
    "South down the west side of the shrub field to the ancients' outpost: kill the {npc:248395} you pass for {npc:249235}. {npc:260626}, the flight mistress, waits by the outpost; {npc:248367} and {npc:265586} stand with the ancient {npc:248366}.": (
        "Südlich entlang der westlichen Seite des Büschenfeldes zum Lager der Uralten: töte die {npc:248395}, die du passierst, für {npc:249235}. {npc:260626}, die Flugmeisterin, wartet bei dem Lager; {npc:248367} und {npc:265586} stehen mit dem Uralten {npc:248366}."
    ),
    "{quest:91923} is elite (level 57) and patrols the shrub field: grouping up is advised.": (
        "{quest:91923} ist Elite (Level 57) und patrolliert das Büschenfeld: Gruppierung wird empfohlen."
    ),
    "Soil and venison": "Boden und Wildschwein.",
    "The untainted soil lies in the fields south and east of the outpost; Hyjal Stags graze there too, and their venison is for {npc:256222}'s stew.\nCareful: {npc:248709} (56), an elite treant, walks the fields to the south-east around 60,78: give him room.": (
        "Der unverfärbte Boden liegt in den Feldern südlich und östlich des Lagers; Hyjal-Hirsche weiden dort ebenfalls, und ihr Wildschwein dient der Brühe von {npc:256222}.\nAchtung: {npc:248709} (56), ein Elite-Baumgeist, umrundet die Felder sudöstlich um 60,78: gewähre ihm Platz."
    ),
    "The three wrecks": "Die drei Wracks.",
    "The three wrecks {npc:256222} named lie at the east end of the fields: use the {item:269944} beside each, the catapult and the flying machine first, then the ballista a little north of them.": (
        "Die drei Wracks, die {npc:256222} benannt hat, liegen am östlichen Rand der Felder: nutze zuerst das {item:269944} neben jedem, die Katapult und die fliegende Maschine, dann die Ballista etwas nordlich davon."
    ),
    "{item:269944}: the {npc:266887}": "{item:269944}: das {npc:266887}.",
    "{item:269944}: the {npc:266886}": "{item:269944}: das {npc:266886}.",
    "{item:269944}: the {npc:262036}": "{item:269944}: das {npc:262036}.",
    "The shrub field": "Das Büschenfeld.",
    "North into the shrub field: the {npc:248395} drop the leaves, and the Scarlet Dart Tubers grow in the open ground, most of them in the field's western half. Keep clear of {quest:91923} and {npc:248709}, the field's elites.": (
        "Norden ins Büschenfeld: die {npc:248395} fallen die Blätter ab, und die rosa Darten-Tuber wachsen in der offenen Erde, die meisten von ihnen im westlichen Halbteil des Feldes. Halte von {quest:91923} und {npc:248709}, den Eliten des Feldes, frei."
    ),
    "{quest:91923} is elite: grouping up is advised. He walks the shrub field.": (
        "{quest:91923} ist Elite: Gruppierung wird empfohlen. Er umrundet das Büschenfeld."
    ),
    "South-east back to the Hermit's Abode.": "Südöstlich zurück zum Einsiedler-Haus.",
    "{npc:256222}'s shrine": "{npc:256222}'s Heiligtum.",
    "The shrine is a pair of standing stones west of the Hermit's Abode, on the way back to the outpost: bury the remains there.": (
        "Das Heiligtum ist ein Paar Steine westlich des Einsiedler-Hauses, auf dem Rückweg zum Lager: begrabe die Überreste dort."
    ),
    "West to the outpost.": "Westen zum Lager.",
    "put the poultice on {npc:248366}": "Lege das Pflaster auf {npc:248366}.",
    "{npc:248709} is an elite corrupted ancient (level 56) in the middle of the shrub field, back east: grouping up is advised.": (
        "{npc:248709} ist ein Elite korrupten Uralt (Level 56) in der Mitte des Büschenfeldes, zurück östlich: Gruppierung wird empfohlen."
    ),
    "{npc:248709} is elite: grouping up is advised.": "{npc:248709} ist Elite: Gruppierung wird empfohlen.",
    "plant the seed in his remains": "Pflanze den Samen in seine Überreste.",
    "The {npc:257753}": "Der {npc:257753}.",
    "West of the outpost to {area:17050}: the {npc:257753} perches at its southern end.": (
        "Westlich des Lagers zu {area:17050}: der {npc:257753} siedelt am südlichen Ende."
    ),
    "North to {npc:263757}, a demon caged in the middle of the scar. He stood at the spot marked here every time he was met in the recording, south of where the quest data puts him.": (
        "Norden zu {npc:263757}, einem Dämonen, der in der Mitte des Schindes gebannt ist. Er stand immer an dem markierten Platz, als du in der Aufnahme trafst, südlich des Ortes, den die Quest-Daten anggaben."
    ),
    "The Ashen camp": "Der Aschen-Lager.",
    "The Ashen Acolytes hold the camp at the north of the scar. Not every Acolyte carries notes: keep killing them after the twelve kills until you have all twelve notes.\nCareful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: pull the Acolytes away from them.": (
        "Die Aschen-Akolyten halten das Lager im Norden des Schindes. Nicht jeder Akolyt trägt Notizen: töte sie weiter nach den zwölf Tötungen, bis du alle zwölf Notizen hast.\nAchtung: Aufgewachte Fein-asche-Schlamme (58, Elite) quillern über den Schind: reibe die Akolyten von ihnen weg."
    ),
    "Fel-slime crystals": "Schlaminkristalle.",
    "The crystals grow in the scar west and south of {npc:263757}. The pristine one turned up at the scar's southern end, close to the {npc:257753}, at the spot marked.": (
        "Die Kristalle wachsen im Schind westlich und südlich von {npc:263757}. Die unberührte stand am südlichen Ende des Schindes, nahe dem {npc:257753}, am markierten Ort."
    ),
    "The Crow is just south of the pristine crystal.": "Die Krähe liegt genau südlich des unberührten Kristalls.",
    "Slime ooze as you go": "Schlamenschlick beim Fortkommen.",
    "The Noxious Slimes crawl all over the scar's southern half, and not every one leaves ooze: kill the ones you pass from here on.\nCareful: Awakened Fel Ash Slimes (elites, 58) ooze among the slimes: leave them be.": (
        "Die toxischen Schlamme krabbeln über die südliche Hälfte des Schindes, und nicht jeder hinterlässt Schlamenschlick: töte die, die du passierst, ab hier.\nAchtung: Aufgewachte Fein-asche-Schlamme (Elite, 58) quillern unter den Schlammen: lasse sie im Stande."
    ),
    "The warlocks": "Die Zauberer.",
    "The three warlocks and {npc:260440} are in and around the Ashen camp at the north of the scar.\nCareful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: keep clear of them.": (
        "Die drei Zauberer und {npc:260440} sind im und um das Aschenlager im Norden des Schindes.\nAchtung: Aufgewachte Fein-asche-Schlamme (58, Elite) quillern über den Schind: halte Abstand."
    ),
    "The bone pile": "Der Knochenhaufen.",
    "West to the bone pile by the slime pools: throw the warlocks' bones on it, then hand the quest in at the pile itself. Handing it in wakes the {npc:264306}, an elite (level 58) that hits hard: unless you are grouped for it, hand in and ride clear at once.": (
        "Westlich zum Knochenhaufen an den Schlammbädern: wirf die Knochen der Zauberer darauf, dann übergib die Quest am Haufen selbst. Die Überreichung weckt das {npc:264306}, ein Elite (Level 58), das schwer trifft: es sei denn, du bist für ihn gruppiert, übergib und fahr sofort fort."
    ),
    "The bone pile wakes the {npc:264306}, an elite (level 58) that hits hard: grouping up is advised.": (
        "Der Knochenhaufen weckt das {npc:264306}, ein Elite (Level 58), das schwer trifft: Gruppierung wird empfohlen."
    ),
    "Prickly pinecones": "Stachelige Kiefernzapfen.",
    "The pinecones lie under the healthy trees just south of the bone pile, on the scar's south-western rim, and a few east of the Crow.": (
        "Die Kiefernzapfen liegen unter den gesunden Bäumen direkt südlich des Knochenhaufens, am südwestlichen Rand des Schindes, und einige östlich der Krähe."
    ),
    "{npc:263757}: decide his fate": "{npc:263757}: entscheide sein Schicksal.",
    "Finish the slime ooze": "Schlamenschlick fertigstellen.",
    "The slimes are thickest in the scar's south-western corner.": "Die Schlamme sind im südwestlichen Winkel des Schindes am dichtesten.",
    "The Ashen workstations": "Die Aschen-Werkstätten.",
    "Four workstations stand in the Ashen camp: throw a pinecone at each, from the south up.": (
        "Vier Werkstätten stehen im Aschenlager: wirf an jede eine Kiefernzapfen, von Süden her aufwärts."
    ),
    "Slime Workstation": "Schlamen-Werkstation.",
    "Alchemy Workstation": "Alchemie-Werkstation.",
    "Disease Workstation": "Krankheits-Werkstation.",
    "Vessel Workstation": "Empfängnis-Werkstation.",
    "{quest:91881}: for {npc:244517} in {area:16848}, later in this guide; keep it": (
        "{quest:91881}: für {npc:244517} in {area:16848}, später in diesem Guide; behalten"
    ),
    "{quest:91881}: for {npc:244511} in {area:16848}, later in this guide; keep it": (
        "{quest:91881}: für {npc:244511} in {area:16848}, später in diesem Guide; behalten"
    ),
    "West across the slope from the scar: {npc:278305} waits alone.": (
        "Westlich des Hangs vom Schind: {npc:278305} wartet allein."
    ),
    "East across the foothills to the Hermit's Abode.": "Osterenzüge über die Hügel zum Einsiedler-Haus.",
    "Fly to {area:493}": "Fliege zu {area:493}.",
    "Back west to {npc:260626} at the ancients' outpost and fly to {area:493}. Druids: {spell:18960} is quicker. (No flight path to {area:493} yet? The road in is {area:1769}'s tunnel, from {zone:1452} or {zone:1448}).": (
        "Westlich zurück zu {npc:260626} am Lager der Uralten und fliege zu {area:493}. Druiden: {spell:18960} ist schneller. (Noch keinem Flugweg zu {area:493}? Die Einfahrt ist der Tunnel von {area:1769}, von {zone:1452} oder {zone:1448}.)"
    ),
    "{npc:260626}, the flight mistress": "{npc:260626}, die Flugmeisterin.",
    "Fly to {area:493} from {area:2255}'s flight master. No flight path to {area:493} yet? The way in is the tunnel through {area:1769}, at the western end of {zone:1452}.": (
        "Fliege zu {area:493} vom Flugmaster von {area:2255}. Noch keinem Flugweg zu {area:493}? Der Weg hinein ist der Tunnel durch {area:1769}, am westlichen Ende von {zone:1452}."
    ),
    "North into {area:2361}: {npc:11802} stands in the north-east of the village, upstairs in his building: go up inside, the arrow cannot tell the floors apart.": (
        "Norden in {area:2361}: {npc:11802} steht im Nordosten des Dorfes, eine Etage hoch in seinem Gebäude: geh hinauf rein, der Pfeil kann die Etagen nicht voneinander unterscheiden."
    ),
    "South-west to {npc:216289}, the ancient.": "Südwest zu {npc:216289}, dem Uralt.",
    "{npc:216289}: ready to watch": "{npc:216289}: zum Zuschauen bereit.",
    "{npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.": (
        "{npc:11802} steht eine Etage hoch in seinem Gebäude: geh hinauf rein, der Pfeil kann die Etagen nicht voneinander unterscheiden."
    ),
    "{quest:93773}: for {npc:256222}": "{quest:93773}: für {npc:256222}.",
    "{quest:1123}'s house stands in {area:2361}, a short walk from {npc:11802}: hand her the letter from {zone:1457} on the way to the flight master.": (
        "Das Haus von {quest:1123} steht in {area:2361}, einen kurzen Spaziergang von {npc:11802}: übergib ihr den Brief von {zone:1457} auf dem Weg zum Flugmaster."
    ),
    "For {npc:13220} in {zone:1451}, on the next guide: keep it": "Für {npc:13220} in {zone:1451}, im nächsten Guide: behalten.",
    "South to {area:493}'s flight master (the Alliance's at the southern end of the valley, the Horde's at its south-western end) and fly to {area:2255} for {npc:249235}'s parts order.": (
        "Südlich zum Flugmaster von {area:493} (die Allianz im südlichen Talende, die Horde im südwestlichen Ende) und fliege zu {area:2255} für {npc:249235}'s Teilebestellung."
    ),
    "{npc:228216} stands between {area:2255}'s two flight masters. Her crate holds fr...": (
        "{npc:228216} steht zwischen den beiden Flugmasters von {area:2255}. Ihr Kistchen hält fr..."
    ),
    "Fly to the {area:16853}": "Fliege zum {area:16853}.",
    "North from {npc:260626} to the workshop, crate first.": "Norden von {npc:260626} zum Workshop, Kiste zuerst.",
    "deliver the crate before it fizzles": "Liefer die Kiste, bevor sie verfliegt.",
    "South-east to the Hermit's Abode.": "Südöstlich zum Einsiedler-Haus.",
    "{quest:96930}: for the {npc:257753}, later in this guide": "{quest:96930}: für den {npc:257753}, später in diesem Guide.",
    "{quest:92171}: for {npc:254131}, later in this guide": "{quest:92171}: für {npc:254131}, später in diesem Guide.",
    "West across the foothills, past the ancients' outpost, to the {npc:257753} at the...": (
        "Westlich der Hügel, vor dem Lager der Uralten, zum {npc:257753} am..."
    ),
    "West along the southern slopes to {area:17144}: {npc:249549}, a gnome test pilot": (
        "Westlich entlang der südlichen Hügel zur {area:17144}: {npc:249549}, ein Gnom-Probatrichter."
    ),
    "{npc:254501}, above Fenwick's head": "{npc:254501}, über Fenwicks Kopf.",
    "Fenwick's survival pack": "Fenwicks Überlebenspaket.",
    "His pack fell just north of the tree. Open it, then wait half a minute while its...": (
        "Sein Paket fiel gerade nördlich des Baumes. Öffne es, warte dann eine halbe Minute, während es..."
    ),
    "North-west to Barkskin Burrow, the furbolgs' den in the hillside: {npc:256978} w...": (
        "Nordwestlich zum Barkskin Burrow, dem Furbolgen-Dorf in der Hügelflanke: {npc:256978} wartet..."
    ),
    "Deadwood Den Guardians": "Wächter der Deadwood-Höhlen.",
    "The Deadwood furbolgs camp on the slopes north and east of {npc:256978}: kill th...": (
        "Die Deadwood-Furbolgen campen auf den Hügeln nördlich und östlich von {npc:256978}: töte die..."
    ),
    "Inside the burrow: {npc:256646} at the far end.": "Im Burrow: {npc:256646} am weiteren Ende.",
    "Bear berries": "Bärenbeeren.",
    "The bearberries grow on the slopes around the burrow: a few on the hill north o...": (
        "Die Bärenbeeren wachsen auf den Hügeln um den Burrow: einige auf dem Hügel nordlich..."
    ),
    "Barkskin Burrow": "Barkskin-Burrow.",
    "Back to Osi, then the two elders at the back of the burrow. {npc:260661} stands...": (
        "Zurück zu Osi, dann die beiden Ältesten im hinteren Teil des Burrows. {npc:260661} steht..."
    ),
    "{quest:93826}: on your way back here later; keep it": "{quest:93826}: später auf dem Rückweg hierher; behalten.",
    "North up the valley to {area:16848}, where the Alliance outpost ({npc:244517},...": (
        "Norden entlang des Tals zu {area:16848}, wo das Allianz-Lager ({npc:244517},..."
    ),
    "North up the valley to {area:16848}, where the Horde outpost ({npc:244511}, {npc...": (
        "Norden entlang des Tals zu {area:16848}, wo das Horde-Lager ({npc:244511}, {npc}..."
    ),
    "The two outposts of {area:16848}.": "Die beiden Länder von {area:16848}.",
    "{npc:244512}: {quest:96616}, on the way back from {area:16868}": "{npc:244512}: {quest:96616}, auf dem Rückweg von {area:16868}.",
    "{quest:92591}'s {npc:260148} is level 59-60: this guide burns its bone pile once...": (
        "Der {npc:260148} von {quest:92591} ist Level 59–60: dieser Guide verbrennt sein Knochenhaufen einmal..."
    ),
    "{quest:92592}'s {npc:260148} is level 59-60: this guide burns its bone pile once...": (
        "Der {npc:260148} von {quest:92592} ist Level 59–60: dieser Guide verbrennt sein Knochenhaufen einmal..."
    ),
    "A group choice at your level: the {npc:260148} that answers {quest:92591}'s bone...": (
        "Eine Gruppentwitterung auf deiner Ebene: der {npc:260148}, der auf den Knochenhaufen von {quest:92591} antwortet..."
    ),
    "A group choice at your level: the {npc:260148} that answers {quest:92592}'s bone...": (
        "Eine Gruppentwitterung auf deiner Ebene: der {npc:260148}, der auf den Knochenhaufen von {quest:92592} antwortet..."
    ),
    "The moss for {npc:260661} grows around {area:16848}: by the outposts and on the...": (
        "Der Moos für {npc:260661} wächst um {area:16848}: an den Lagern und auf den..."
    ),
    "South-east to {npc:264089} on the slope above {area:16868}.": "Südöstlich zu {npc:264089} am Hügel oberhalb {area:16868}.",
    "Owl feathers": "Eulenschwingen.",
    "The Hyjal Owls roost on the slopes between {npc:264089} and Barkskin Burrow: the...": (
        "Die Hyjal-Eulen ruhen auf den Hügeln zwischen {npc:264089} und Barkskin Burrow: die..."
    ),
    "At the northern end of {area:16868}: something has dug up the grave. The Fleshfl...": (
        "Am nördlichen Ende von {area:16868}: Irgendjemand hat das Grab aufgeschlitzt. Die Fleischflut..."
    ),
    "The Scourge hold the ruins of {area:16868}, east of {area:16848}: Fleshflay Rave...": (
        "Die Schwere halten die Ruinen von {area:16868}, östlich von {area:16848}: Fleischflut-Ravener..."
    ),
    "Burn the bone pile at the south-eastern end of {area:16868} with the {item:27441...": (
        "Verbrenne den Knochenhaufen am südöstlichen Ende von {area:16868} mit dem {item:27441}..."
    ),
    "A group choice below level 58: the {npc:260148} that answers the burnt bone pile...": (
        "Eine Gruppentwitterung unter Level 58: der {npc:260148}, der auf den verbrannten Knochenhaufen antwortet..."
    ),
    "{npc:264089} and the veteran": "{npc:264089} und der Veteran.",
    "Back to {npc:264089}, then the ghostly {npc:255009} at {area:16868}'s western ed...": (
        "Zurück zu {npc:264089}, dann der geisterhafte {npc:255009} am westlichen Ende von {area:16868}..."
    ),
    "North-east up the slope from the veteran, north of {area:16868}: {npc:244512}'s...": (
        "Nordöstlich die Hügel auf von dem Veteran, nördlich von {area:16868}: {npc:244512}'s..."
    ),
    "West to the Alliance outpost.": "Westlich zum Allianz-Lager.",
    "{quest:91688}: for {npc:254915}, later in this guide; keep it": (
        "{quest:91688}: für {npc:254915}, später in diesem Guide; behalten"
    ),
    "{npc:264521} and {npc:244517}": "{npc:264521} und {npc:244517}.",
    "The worker {npc:244517} means is a peasant just north of her; {npc:264521} stand...": (
        "Der Arbeiter {npc:244517}, den sie meint, ist ein Bauer direkt nördlich von ihr; {npc:264521} steht..."
    ),
    "{quest:94832}: {npc:2329} at the Lion's Pride Inn in {area:87}; take it only if...": (
        "{quest:94832}: {npc:2329} im Löwenherz-Inn in {area:87}; nimm es nur, wenn..."
    ),
    "West to the Horde outpost: {npc:244511}, then {npc:244512} and {npc:265788} besi...": (
        "Westlich zum Hordenlager: {npc:244511}, dann {npc:244512} und {npc:265788} besitzen..."
    ),
    "{npc:265788}: {quest:91794}: the flag and the heraldry are in {area:16866}, late...": (
        "{npc:265788}: {quest:91794}: die Fahne und die Heraldik sind in {area:16866}, später..."
    ),
    "{npc:265895} and {npc:265862}": "{npc:265895} und {npc:265862}.",
    "{npc:244512}'s poultice is for two of the outpost's wounded: {npc:265895} lies a...": (
        "Das Pflaster von {npc:244512} ist für zwei der Verletzten des Lagers: {npc:265895} liegt..."
    ),
    "{quest:92446} is elite (level 60 in our data): grouping up is advised. {npc:2445...": (
        "{quest:92446} ist Elite (Level 60 in unseren Daten): Gruppierung wird empfohlen. {npc:2445}..."
    ),
    "The overlook": "Die Aussicht.",
    "West to the overlook above the valley: the veteran's old scabbard lies there. Ha...": (
        "Westlich zur Aussicht oberhalb des Tals: der alte Schabler des Veteranen liegt dort. Ha..."
    ),
    "{npc:255683} and {npc:267109}": "{npc:255683} und {npc:267109}.",
    "East past {area:16868} into the {area:17145}: {npc:255683}, the great cat, waits...": (
        "Osten vorbei an {area:16868} in das {area:17145}: {npc:255683}, die große Katze, wartet..."
    ),
    "East across the Cradle to {npc:268168}.": "Osterenzüge über das Cradle zu {npc:268168}.",
    "{quest:96145}: for {npc:260825}, later in this guide; keep it": (
        "{quest:96145}: für {npc:260825}, später in diesem Guide; behalten"
    ),
    "North to the old bridge over the Cradle: touch the crow effigy on it and {npc:26...": (
        "Norden zur alten Brücke über das Cradle: berühre die Krähen-Figur darauf und {npc:26}..."
    ),
    "The falls and the first kitten": "Der Wasserfall und das erste Kätzchen.",
    "Fill {npc:267109}'s gourd at the falls beside the bridge. {npc:255685}, one of...": (
        "Fülle {npc:267109}'s Gourde am Wasserfall am Ufer der Brücke. {npc:255685}, einer von..."
    ),
    "fill the gourd": "Gourde füllen.",
    "{npc:249234}'s camp": "{npc:249234}'s Camp.",
    "North to {npc:249234} and his crates. Drive the skunks out from behind the crate...": (
        "Norden zu {npc:249234} und seinen Kisten. Treibe die Skunks aus dem Hintergrund der Kiste..."
    ),
    "{npc:255773}, the second kitten, plays just west of {npc:249234}'s camp.": (
        "{npc:255773}, das zweite Kätzchen, spielt gerade westlich von {npc:249234}'s Camp."
    ),
    "Foxes": "Füchse.",
    "The Rustleaf Foxes are thick in the woods around {npc:249234}'s camp.\nCareful:...": (
        "Die Rustleaf-Füchse sind in den Wäldern um {npc:249234}'s Camp dicht.\nAchtung:..."
    ),
    "West across the Cradle to {npc:255693}, another of the wild gods.": (
        "Westlich über das Cradle zu {npc:255693}, einem weiteren der Wildgötter."
    ),
    "The burnt buildings": "Die verbrannten Gebäude.",
    "The burnt buildings stand in the meadows east of {npc:255693}: the nails and bra...": (
        "Die verbrannten Gebäude stehen in den Wiesen östlich von {npc:255693}: die Nägel und Bretter..."
    ),
    "Predatory stags": "Raubhirsche.",
    "The Predatory Hyjal Stags roam the same meadows, east of {npc:255693}.\nCareful:...": (
        "Die raubenden Hyjal-Hirsche herumlungern in den gleichen Wiesen, östlich von {npc:255693}.\nAchtung:..."
    ),
    "South to {npc:267113}, another wild god, at {area:16868}'s eastern edge.": (
        "Südlich zu {npc:267113}, einem weiteren Wildgott, am östlichen Rand von {area:16868}."
    ),
    "{quest:92317}: for {npc:256222}, later in this guide; keep it": (
        "{quest:92317}: für {npc:256222}, später in diesem Guide; behalten"
    ),
    "Bones and stolen life": "Knochen und gestohlener Lebensgeist.",
    "The sun-bleached bones lie all over {area:16868}; the Fleshflay Raveners there c...": (
        "Die sonnenverbrannten Knochen liegen überall in {area:16868}; die Fleischflut-Ravener dort..."
    ),
    "Burn the bone pile at the south-eastern end of {area:16868} with the {item:27441...": (
        "Verbrenne den Knochenhaufen am südöstlichen Ende von {area:16868} mit dem {item:27441}..."
    ),
    "A group choice below level 58: the {npc:260148} that answers the burnt bone pile...": (
        "Eine Gruppentwitterung unter Level 58: der {npc:260148}, der auf den verbrannten Knochenhaufen antwortet..."
    ),
    "A group choice below level 58: the {npc:260148} that answers the burnt bone pile...": (
        "Eine Gruppentwitterung unter Level 58: der {npc:260148}, der auf den verbrannten Knochenhaufen antwortet..."
    ),
    "The last kitten, {npc:255771}, plays at the southern end of {area:16868}.": (
        "Das letzte Kätzchen, {npc:255771}, spielt am südlichen Ende von {area:16868}."
    ),
    "North to {npc:255683}, then {npc:267109} in the ruins south of her.": (
        "Norden zu {npc:255683}, dann {npc:267109} in den Ruinen südlich von ihr."
    ),
    "East from the Cradle towards the {area:16867}, where the Wormwing harpies nest:...": (
        "Osterenzüge vom Cradle in Richtung {area:16867}, wo die Wormwing-Harpie ihr Nest haben:..."
    ),
    "remove the corrupted knots on the trees just north-west of the shrine, on your w...": (
        "Entferne die korruptierten Knoten an den Bäumen gerade nordwestlich des Heiligtums, auf deinem Weg..."
    ),
    "{npc:254131} and {npc:260825} stand together at the {area:16867}.": (
        "{npc:254131} und {npc:260825} stehen gemeinsam am {area:16867}."
    ),
    "{quest:92500}: for {npc:256222}, later in this guide": "{quest:92500}: für {npc:256222}, später in diesem Guide.",
    "The {area:16867}": "Das {area:16867}.",
    "The harpy grounds": "Die Harpyen-Gelände.",
    "The Wormwing harpies nest on the slopes north-west of the shrine. They drop the...": (
        "Die Wormwing-Harpie nisten auf den Hügeln nordwestlich des Heiligtums. Sie fallen die..."
    ),
    "The Deadwood camps": "Die Deadwood-Höhlen.",
    "South-west back towards Barkskin Burrow: the Deadwood camps on the slopes east o...": (
        "Südwestlich zurück zum Barkskin Burrow: die Deadwood-Höhlen auf den Hügeln östlich..."
    ),
    "{quest:92446} is elite (level 60 in our data): grouping up is advised. Put {npc:...": (
        "{quest:92446} ist Elite (Level 60 in unseren Daten): Gruppierung wird empfohlen. Nimm {npc}..."
    ),
    "Into the burrow for the elders, {npc:260661} and {npc:256660}.": (
        "Ins Burrow für die Ältesten, {npc:260661} und {npc:256660}."
    ),
    "North-east into the {area:17145}: {npc:267109} rests in the ruins south of {npc:...": (
        "Nordöstlich in das {area:17145}: {npc:267109} ruht in den Ruinen südlich von {npc}..."
    ),
    "{quest:96991}: for {npc:264795} at the {area:16849}, later in this guide": (
        "{quest:96991}: für {npc:264795} am {area:16849}, später in diesem Guide."
    ),
    "On to the old bridge over the Cradle: touch the crow effigy on it and {npc:26715...": (
        "Zum alten Brücke über das Cradle: berühre die Krähen-Figur darauf und {npc:26715}..."
    ),
    "{quest:96964}: for {npc:259695} in {area:16866}, just ahead": "{quest:96964}: für {npc:259695} in {area:16866}, gerade noch davor.",
    "North-east across the Cradle to {npc:249234}'s camp at the edge of {area:16866}.": (
        "Nordöstlich über das Cradle zu {npc:249234}'s Camp am Rande von {area:16866}."
    ),
    "{npc:263406}, {npc:249052} and {npc:267121}": "{npc:263406}, {npc:249052} und {npc:267121}.",
    "Into {area:16866}, north of the Cradle: the ruins of a Horde base, now held by d...": (
        "In {area:16866}, nördlich des Cradle: die Ruinen einer Horde-Basis, die jetzt von d..."
    ),
    "North-east to {npc:267097} at the northern ruins of {area:16866}: take {quest:97...": (
        "Nordöstlich zu {npc:267097} an den nördlichen Ruinen von {area:16866}: nimm {quest:97}..."
    ),
    "South-east across {area:16866} to {npc:259695}, the wild god, indoors at its sou...": (
        "Südöstlich über {area:16866} zu {npc:259695}, dem Wildgott, drinnen am südsten Ende..."
    ),
    "{quest:92335}: for {npc:256222}, later in this guide": "{quest:92335}: für {npc:256222}, später in diesem Guide.",
    "Work west back through {area:16866}: the Felguard Sentinels and Defiling Hounds...": (
        "Arbeite westlich zurück durch {area:16866}: die Felguard-Wächter und Verschmutzungs-Hunde..."
    ),
    "Southeast Bonfire": "Südost-Feuerplatz.",
    "South Bonfire": "Süd-Feuerplatz.",
    "scout the Horde tower": "Erkunde den Horden-Turm.",
    "{object:656786}: {quest:96998}, for {npc:244511} in {area:16848}; keep it": (
        "{object:656786}: {quest:96998}, für {npc:244511} in {area:16848}; behalten"
    ),
    "A group choice: {npc:263394} and {npc:252457} are level 60 elites until {npc:263...": (
        "Eine Gruppentwitterung: {npc:263394} und {npc:252457} sind Level-60-Elite bis {npc:263}..."
    ),
    "North-east to {npc:263394}. Drain him first: use {npc:263406}'s eye on him, and...": (
        "Nordöstlich zu {npc:263394}. Tränke ihn zuerst: nutze {npc:263406}'s Auge auf ihn, und..."
    ),
    "North-east back to {npc:267097}, in the corner of {area:16866} where {npc:263394...": (
        "Nordöstlich zurück zu {npc:267097}, in der Ecke von {area:16866} wo {npc:263394}..."
    ),
    "South-west to {npc:263426}, in the middle of {area:16866}: drain him with the ey...": (
        "Südwestlich zu {npc:263426}, in der Mitte von {area:16866}: tränke ihn mit dem Auge..."
    ),
    "{quest:96025}: for {npc:254915} at the Summit": "{quest:96025}: für {npc:254915} am Summit.",
    "South-east to {npc:259695}.": "Südöstlich zu {npc:259695}.",
    "The {area:16849}": "Das {area:16849}.",
    "East up to the {area:16849}, the druids' camp. {npc:41861}, the flight master, s...": (
        "Osterenzüge hinauf zum {area:16849}, dem Druidenlager. {npc:41861}, der Flugmaster, stellt..."
    ),
    "{npc:41861}, at the flight point": "{npc:41861}, am Flugpunkt.",
    "{npc:243815}: {quest:93197}: for {npc:11118} in {area:2255}, at the end": (
        "{npc:243815}: {quest:93197}: für {npc:11118} in {area:2255}, am Ende."
    ),
    "{npc:254915}, at the Summit, for {npc:263406}'s message.": (
        "{npc:254915}, am Summit, für {npc:263406}'s Botschaft."
    ),
    "The Summit's Blackthorne quests": "Die Blackthorn-Quests des Summits.",
    "A group stop: the Blackthorne camps north-east of the Summit hold elite Outrunne...": (
        "Eine Gruppenstopp: die Blackthorn-Camps nordöstlich des Summits halten Elite-Outrunner..."
    ),
    "Fly down to {npc:260626} for {npc:249235} and {npc:256222}.": (
        "Fliege herunter zu {npc:260626} für {npc:249235} und {npc:256222}."
    ),
    "North to the workshop. Turn the two gears and connect the two battery terminals...": (
        "Norden zum Workshop. Drehe die beiden Zahnräder und schließe die beiden Batterie-Anschlüsse..."
    ),
    "South-east to the Hermit's Abode with what the wild gods and Omnuron gave you.": (
        "Südöstlich zum Einsiedler-Haus mit dem, was die Wildgötter und Omnuron dir gegeben haben."
    ),
    "{quest:92591}, still not done": "{quest:92591}, noch nicht erledigt.",
    "Still under 58 after the second pass through {area:16868}? Abandon {quest:92591}...": (
        "Noch unter 58 nach dem zweiten Durchgang durch {area:16868}? Gib {quest:92591} auf..."
    ),
    "{quest:92592}, still not done": "{quest:92592}, noch nicht erledigt.",
    "Still under 58 after the second pass through {area:16868}? Abandon {quest:92592}...": (
        "Noch unter 58 nach dem zweiten Durchgang durch {area:16868}? Gib {quest:92592} auf..."
    ),
    "Back to {area:16848}": "Zurück zu {area:16848}.",
    "Horde: ride west across the foothills and north up the valley to {area:16848}, a...": (
        "Horde: fahre westlich über die Hügel und nördlich entlang des Tals zu {area:16848},..."
    ),
    "{npc:244511}: {quest:96999}, for {npc:3187} in {area:367}, {zone:1411}; take it...": (
        "{npc:244511}: {quest:96999}, für {npc:3187} in {area:367}, {zone:1411}; nimm es..."
    ),
    "Alliance: the amulet from the second pass goes to {npc:244517}: ride west across...": (
        "Allianz: das Amulett vom zweiten Durchgang geht an {npc:244517}: fahre westlich über..."
    ),
    "{npc:244517}: for {npc:254915} at the Summit, next": "{npc:244517}: für {npc:254915} am Summit, als nächstes.",
    "{npc:244511}: for {npc:254915} at the Summit, next": "{npc:244511}: für {npc:254915} am Summit, als nächstes.",
    "{quest:92446}'s claws": "Die Klauen von {quest:92446}.",
    "Up to the {area:16849}": "Hinauf zum {area:16849}.",
    "Back up to the {area:16849}: {npc:260626}, at the ancients' outpost, flies there...": (
        "Zurück hinauf zum {area:16849}: {npc:260626}, am Lager der Uralten, fliegt dort..."
    ),
    "Indoors at the Summit, next to {npc:254915}.": "Drinnen am Summit, neben {npc:254915}.",
    "{npc:254915}, next to {npc:40833} at the Summit.": "{npc:254915}, neben {npc:40833} am Summit.",
    "The Blackthorne camps": "Die Blackthorn-Camps.",
    "The Blackthorne cultists camp on the slopes north-east of the Summit (level 60,...": (
        "Die Blackthorn-Kultisten campen auf den Hügeln nordöstlich des Summits (Level 60, ..."
    ),
    "The Blackthorne cultists camp on the slopes north-east of the Summit (level 60,...": (
        "Die Blackthorn-Kultisten campen auf den Hügeln nordöstlich des Summits (Level 60, ..."
    ),
    "{npc:41861} flies you to {area:2255}.": "{npc:41861} fliegt dich zu {area:2255}.",
    "{npc:11118} is in {area:2255}'s inn. She has more mail for you in {zone:1452}, o...": (
        "{npc:11118} ist im Inn von {area:2255}. Sie hat noch mehr Briefe für dich in {zone:1452}, offen..."
    ),
}


def main():
    path = PATH
    text = path.read_text(encoding="utf-8")

    # Pattern: ["KEY"] = ""   (value is empty)
    pattern = re.compile(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*""')

    def repl(m):
        key = m.group(1)
        # unescape the key (in case of \\ or \n inside key names)
        key = bytes(key, "utf-8").decode("unicode_escape")
        if key in TRANSLATION:
            val = TRANSLATION[key]
            # escape backslashes and double quotes for Lua string literals
            val = val.replace("\\", "\\\\").replace('"', '\\"')
            return f'[ "{key}" ] = "{val}",'
        return m.group(0)

    new_text = pattern.sub(repl, text)

    applied = sum(1 for k in TRANSLATION if k in new_text)
    print(f"applied {applied} of {len(TRANSLATION)} translations")

    path.write_text(new_text, encoding="utf-8")
    print("written:", path)


if __name__ == "__main__":
    main()
