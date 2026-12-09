-- German (deDE): the guide forever/miscellaneous/zulfarrak-mallet (forever/miscellaneous/zulfarrak-mallet.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Zul'Farrak Mallet"] = "Zul'Farrak-Hammer",
	-- {npc:7273} Gahz'rilla · {area:978} Zul'Farrak
	["Make the mallet used to summon {npc:7273} in {area:978}."] = "Stelle den Hammer her, mit dem du {npc:7273} in {area:978} heraufbeschwörst.",

	-- Step 1: The Sacred Mallet
	-- {item:9241} Sacred Mallet
	["The {item:9241}"] = "Der {item:9241}",
	-- {npc:7996} Qiaga the Keeper · {area:355} Altar of Zul · {zone:1425} The Hinterlands
	["There is no quest to accept for the mallet. {npc:7996} stands at the top of the {area:355} in {zone:1425}. The level 50 elite keepers and nearby trolls make a group advisable."] = "Für den Hammer gibt es keine Quest zum Annehmen. {npc:7996} steht oben auf dem {area:355} in {zone:1425}. Die Elite-Bewahrer der Stufe 50 und die Trolle in der Nähe machen eine Gruppe ratsam.",

	-- Step 2: Create the Mallet of Zul'Farrak
	-- {item:9240} Mallet of Zul'Farrak
	["Create the {item:9240}"] = "Stelle den {item:9240} her",
	-- {area:354} Jintha'Alor · {area:355} Altar of Zul · {item:9241} Sacred Mallet
	["{area:354} lies east of the {area:355}. The ramps and stairs lead through the terraces to the altar at the top, outside the cave. The {item:9241} turns into the finished mallet here."] = "{area:354} liegt östlich vom {area:355}. Die Rampen und Treppen führen durch die Terrassen zum Altar ganz oben, außerhalb der Höhle. Hier wird der {item:9241} zum fertigen Hammer.",

	-- Step 3: Summoning Gahz'rilla
	-- {npc:7273} Gahz'rilla
	["Summoning {npc:7273}"] = "{npc:7273} heraufbeschwören",
	-- {npc:7273} Gahz'rilla · {npc:4453} Wizzle Brassbolts · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles · {item:11122} Carrot on a Stick
	["One player with the mallet is enough for the group, and it can be reused on later runs. The {npc:7273} quest from {npc:4453} at the {area:2240} in {zone:1441} rewards a {item:11122}."] = "Ein Spieler mit dem Hammer genügt für die Gruppe, und er kann bei späteren Durchgängen wiederverwendet werden. Die Quest zu {npc:7273} von {npc:4453} an der {area:2240} in {zone:1441} belohnt dich mit einer {item:11122}.",
	-- {area:978} Zul'Farrak · {zone:1446} Tanaris · {npc:7273} Gahz'rilla
	["Take the mallet to {area:978} in {zone:1446}. Clear the trolls around {npc:7273}'s pool, then click the gong beside the pool with the mallet in your bags to summon him."] = "Bring den Hammer nach {area:978} in {zone:1446}. Räume die Trolle um den Teich von {npc:7273} weg und klicke dann auf den Gong neben dem Teich, solange du den Hammer in deinen Taschen hast, um ihn heraufzubeschwören.",
}
