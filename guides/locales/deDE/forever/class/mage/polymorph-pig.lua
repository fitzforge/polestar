-- German (deDE): the guide forever/class/mage/polymorph-pig (forever/class/mage/polymorph-pig.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:118} Polymorph
	["A new look for {spell:118}: it turns the target into a pig rather than a sheep."] = "Ein neues Aussehen für {spell:118}: Das Ziel wird in ein Schwein statt in ein Schaf verwandelt.",

	-- Step 1: Xylem's tower
	["Xylem's tower"] = "Xylems Turm",
	-- {area:3137} Talrendis Point · {area:1237} Valormok · {npc:8395} Sanath Lim-yo · {npc:8379} Archmage Xylem · {zone:1447} Azshara · {area:1221} Ruins of Eldarath
	["Fly to {area:3137} (Alliance) or {area:1237} (Horde). {npc:8395} camps below {npc:8379}'s tower, a short way east of {area:1237}: from the fork of {zone:1447}'s main road at the {area:1221}, head straight north to the cliffs. Dismount, and he teleports you up; a trail climbs to the Archmage at the top of the tower."] = "Flieg nach {area:3137} (Allianz) oder {area:1237} (Horde). {npc:8395} lagert unterhalb des Turms von {npc:8379}, ein kurzes Stück östlich von {area:1237}: Geh von der Gabelung der Hauptstraße von {zone:1447} bei den {area:1221} direkt nach Norden zu den Klippen. Steig ab, und er teleportiert dich nach oben; ein Pfad führt zum Erzmagier an der Spitze des Turms.",

	-- Step 2: Scalebeard
	-- {quest:90789} Scalebeard · {item:23250} Prismatic Shell
	["{quest:90789} (level 55) drops the {item:23250}; the arrow leads to where it spawns."] = "{quest:90789} (Stufe 55) lässt {item:23250} fallen; der Pfeil führt dorthin, wo er spawnt.",

	-- Step 3: Archmage Xylem
	-- {npc:8395} Sanath Lim-yo
	["Back to {npc:8395} and up to the tower. Xylem hands the shell back with the next quest: keep it in your bags."] = "Zurück zu {npc:8395} und hinauf zum Turm. Xylem gibt dir mit der nächsten Quest die Muschel zurück: Behalte sie in deinen Taschen.",

	-- Step 4: Polymorph Clones
	-- plural, as words: Polymorph Clones = {npc:16479} Polymorph Clone
	["Polymorph Clones"] = "Verwandelte Kopien",
	-- {area:1221} Ruins of Eldarath · {spell:118} Polymorph · {spell:122} Frost Nova · {spell:1449} Arcane Explosion
	-- plural, as words: Polymorph Clones = {npc:16479} Polymorph Clone
	["Back to the {area:1221}, full of Spitelash naga. Cast your sheep {spell:118} (the turtle one does nothing) on a naga and wait a few seconds: it splits into two to six Polymorph Clones of about 150 health that run off fast. Stand next to the sheep and hit them the moment they appear with {spell:122} and {spell:1449}. Fifty clones are needed, so it takes a while; not in a raid group."] = "Zurück zu den {area:1221}, voller Spitelash-Naga. Wirke dein Schaf {spell:118} (das Schildkröten-Schaf bringt nichts) auf eine Naga und warte ein paar Sekunden: Sie teilt sich in zwei bis sechs Polymorph Clones mit etwa 150 Gesundheit, die schnell davonlaufen. Stell dich neben das Schaf und triff sie in dem Moment, in dem sie erscheinen, mit {spell:122} und {spell:1449}. Es sind fünfzig Klone nötig, es dauert also eine Weile; nicht in einer Schlachtzugsgruppe.",

	-- Step 5: Fragmented Magic
	-- {npc:8395} Sanath Lim-yo
	["Back to {npc:8395} and up to the tower."] = "Zurück zu {npc:8395} und hinauf zum Turm.",
	-- {npc:8379} Archmage Xylem · {spell:118} Polymorph
	["{npc:8379}: {spell:118} (pig)"] = "{npc:8379}: {spell:118} (Schwein)",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A new look for Polymorph: it turns the target into a pig rather than a sheep."] = "Ein neuer Look für Verwandlung: Das Ziel wird in ein Schwein statt in ein Schaf verwandelt.",
	-- ["Back to the {area:1221}, full of Spitelash naga. Cast your sheep Polymorph (the turtle one does nothing) on a naga and wait a few seconds: it splits into two to six Polymorph Clones of about 150 health that run off fast. Stand next to the sheep and hit them the moment they appear with Frost Nova and Arcane Explosion. Fifty clones are needed, so it takes a while; not in a raid group."] = "Zurück zu den {area:1221}, voller Naga der Grollflossen. Wirke deine Schaf-Verwandlung (die Schildkröten-Variante bewirkt nichts) auf einen Naga und warte ein paar Sekunden: Er teilt sich in zwei bis sechs Polymorph Clones mit etwa 150 Gesundheit, die schnell davonlaufen. Steh neben dem Schaf und triff sie, sobald sie erscheinen, mit Frostnova und Arkane Explosion. Fünfzig Klone werden gebraucht, es dauert also eine Weile; nicht in einer Schlachtzugsgruppe.",
	-- ["Carry the {item:23250} back to the {area:1221}. Polymorph a Spitelash naga and wait a few seconds: it splits into small Polymorph Clones. Kill the clones quickly; the shell collects their essence."] = "Bring {item:23250} zurück zu {area:1221}. Belege einen Naga der Grollflossen mit Verwandlung und warte ein paar Sekunden: Er teilt sich in kleine Verwandelte Kopien. Töte die Kopien schnell; die Muschel sammelt ihre Essenz.",
	-- ["Fly to {area:3137} (Alliance) or {area:1237} (Horde). {npc:8395} camps below {npc:8379}'s tower: from the fork of {zone:1447}'s main road at the {area:1221}, head straight north to the cliffs. He teleports you up to the Archmage."] = "Flieg nach {area:3137} (Allianz) oder {area:1237} (Horde). {npc:8395} lagert unterhalb des Turms von {npc:8379}: Folge an der Gabelung der Hauptstraße von {zone:1447} beim Ort {area:1221} dem Weg geradeaus nach Norden zu den Klippen. Er teleportiert dich hinauf zum Erzmagier.",
	-- ["Krellian hides behind his Spitelash guards in the {area:1223}, the biggest building in the middle of the {area:1221}. He drops the {item:23250}."] = "Krellian versteckt sich hinter seinen Wachen der Grollflossen im {area:1223}, dem größten Gebäude in der Mitte des Gebiets {area:1221}. Er lässt die {item:23250} fallen.",
	-- ["{npc:8379}: Polymorph (pig)"] = "{npc:8379}: Verwandlung (Schwein)",
	-- ["{npc:8408} (level 55, not elite, Strike and Demoralizing Roar) hides behind his Spitelash guards in the {area:1223}, the biggest building in the middle of the {area:1221}. He always drops the {item:23250} and is back 5 1/2 minutes after a kill. Leave any raid group first: a raid gets no credit, a party is fine."] = "{npc:8408} (Stufe 55, keine Elite, Strike und Demoralisierendes Gebrüll) versteckt sich hinter seinen Wachen der Grollflossen im {area:1223}, dem größten Gebäude mitten in den {area:1221}. Er lässt immer {item:23250} fallen und ist 5 1/2 Minuten nach einem Kill zurück. Verlass vorher jede Schlachtzugsgruppe: Ein Schlachtzug bekommt keinen Fortschritt, eine Gruppe ist in Ordnung.",
	-- ["{npc:8408} (level 55, not elite, Strike and {spell:99}) hides behind his Spitelash guards in the {area:1223}, the biggest building in the middle of the {area:1221}. He always drops the {item:23250} and is back 5 1/2 minutes after a kill. Leave any raid group first: a raid gets no credit, a party is fine."] = "{npc:8408} (Stufe 55, keine Elite, Schlag und {spell:99}) versteckt sich hinter seinen Spitelash-Wachen im {area:1223}, dem größten Gebäude in der Mitte der {area:1221}. Er lässt {item:23250} immer fallen und ist 5 1/2 Minuten nach einem Kill wieder da. Verlasse vorher jede Schlachtzugsgruppe: Ein Schlachtzug bekommt keinen Fortschritt, eine Gruppe ist in Ordnung.",
}
