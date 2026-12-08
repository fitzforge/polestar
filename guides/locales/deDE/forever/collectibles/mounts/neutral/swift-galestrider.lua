-- German (deDE): the guide forever/collectibles/mounts/neutral/swift-galestrider (forever/collectibles/mounts/neutral/swift-galestrider.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Galestrider"] = "Schneller Windschreiter",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} (Geselle)",
	-- {skill:762} Riding
	["Swift Galestriders need level 60 and Journeyman {skill:762}. Train it at your own race's riding trainer; see the Level 60 mount guides for where."] = "Schnelle Galestrider brauchen Stufe 60 und {skill:762} (Geselle). Lerne es beim Reitlehrer deiner eigenen Rasse; wo, steht in den Guides für Reittiere der Stufe 60.",

	-- Step 2: Skyboat from Dalaran
	-- {area:279} Dalaran
	["Skyboat from {area:279}"] = "Himmelsboot von {area:279}",
	-- {zone:2521} Zephras Isle · {area:279} Dalaran · {zone:1456} Thunder Bluff
	["{zone:2521} is the Skyborne starting island; anyone may visit. A skyboat leaves the north side of {area:279} about every five minutes (another flies from north of {zone:1456}; either faction may take either). Skip this if you are already on the island."] = "{zone:2521} ist die Startinsel der Himmelsgeborenen; jeder darf sie besuchen. Etwa alle fünf Minuten legt ein Himmelsboot an der Nordseite von {area:279} ab (ein weiteres fliegt nördlich von {zone:1456} ab; beide Fraktionen dürfen beide nehmen). Überspringe das, wenn du schon auf der Insel bist.",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "Himmelsboot nach {zone:2521}",

	-- Step 3: Skyboat from Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["Skyboat from {zone:1456}"] = "Himmelsboot von {zone:1456}",
	-- {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:279} Dalaran
	["{zone:2521} is the Skyborne starting island; anyone may visit. A skyboat leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes (another flies from {area:279}; either faction may take either). Skip this if you are already on the island."] = "{zone:2521} ist die Startinsel der Himmelsgeborenen; jeder darf sie besuchen. Etwa alle fünf Minuten legt ein Himmelsboot an den Klippen südlich von {area:17045} ab, nördlich von {zone:1456} (ein weiteres fliegt von {area:279} ab; beide Fraktionen dürfen beide nehmen). Überspringe das, wenn du schon auf der Insel bist.",

	-- Step 4: Journeyman Riding with Genn Fairweather
	-- {skill:762} Riding · {npc:265756} Genn Fairweather
	["Journeyman {skill:762} with {npc:265756}"] = "{skill:762} (Geselle) bei {npc:265756}",
	-- {skill:762} Riding · {npc:265756} Genn Fairweather · {quest:99203} Swift as the Wind · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Skyborne train Journeyman {skill:762} with {npc:265756} himself for 1,000g. Take his quest, {quest:99203}, as you train: once you've trained he gives you your first Swift Galestrider for free through his next quest. He stands at the {area:17684} in {area:16638}, near the skyboat docks."] = "Himmelsgeborene lernen {skill:762} (Geselle) bei {npc:265756} selbst für 1.000g. Nimm seine Quest, {quest:99203}, beim Training an: Sobald du trainiert hast, gibt er dir über seine nächste Quest deinen ersten Schnellen Galestrider kostenlos. Er steht an den {area:17684} in {area:16638}, nahe den Docks der Himmelsboote.",
	-- {npc:265756} Genn Fairweather
	["{npc:265756}, riding trainer"] = "{npc:265756}, Reitlehrer",

	-- Step 5: Your free Swift Galestrider
	["Your free Swift Galestrider"] = "Dein kostenloser Schneller Galestrider",
	-- {npc:265756} Genn Fairweather · {quest:99203} Swift as the Wind · {quest:99216} An Epic Ride
	["{npc:265756} takes {quest:99203} and offers {quest:99216}: talk to each armored Galestrider at his stables, then go back to him and pick the one you like as your reward."] = "{npc:265756} nimmt {quest:99203} an und bietet {quest:99216} an: Sprich mit jedem gepanzerten Galestrider an seinen Ställen, geh dann zu ihm zurück und wähle den aus, der dir als Belohnung gefällt.",
	["talk to each armored Galestrider at the stables"] = "sprich mit jedem gepanzerten Galestrider an den Ställen",
	["pick your Swift Galestrider"] = "wähle deinen Schnellen Galestrider aus",

	-- Step 6: Galestrider Riding for other races
	-- {spell:1285849} Galestrider Riding
	["{spell:1285849} for other races"] = "{spell:1285849} für andere Rassen",
	-- {spell:1285849} Galestrider Riding · {skill:762} Riding · {npc:265756} Genn Fairweather
	["Any race can buy Galestriders, but riding one also takes {spell:1285849}, which only the Skyborne get with {skill:762}. Other races can learn it too, but how is not known yet: in Classic another race's riding needed Exalted with its home faction, here the High Order (Alliance) or the Windshapers (Horde). Ask {npc:265756} before you buy."] = "Jede Rasse kann Galestrider kaufen, aber um einen zu reiten, braucht man auch {spell:1285849}, das nur die Himmelsgeborenen mit {skill:762} bekommen. Andere Rassen können es ebenfalls lernen, aber wie, ist noch nicht bekannt: In Classic brauchte das Reiten einer anderen Rasse Ehrfürchtig bei deren Heimatfraktion, hier die Hohe Ordnung (Allianz) oder die Windformer (Horde). Frag {npc:265756}, bevor du kaufst.",

	-- Step 7: Genn Fairweather
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["{npc:265756} is at the {area:17684} in {area:16638}, the island's harbour town, near the skyboat docks. A Skyborne's first Swift Galestrider is free through his quest above; the Forever client lists each Swift Galestrider at 200g."] = "{npc:265756} ist an den {area:17684} in {area:16638}, der Hafenstadt der Insel, nahe den Docks der Himmelsboote. Der erste Schnelle Galestrider eines Himmelsgeborenen ist kostenlos über seine Quest oben; der Forever-Client führt jeden Schnellen Galestrider für 200g.",
	["200g"] = "200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any race can buy Galestriders, but riding one also takes Galestrider Riding, which only the Skyborne get with {skill:762}. Other races can learn it too, but how is not known yet: in Classic another race's riding needed Exalted with its home faction, here the High Order (Alliance) or the Windshapers (Horde). Ask {npc:265756} before you buy."] = "Jede Rasse kann Galestrider kaufen, aber um einen zu reiten, braucht man auch Windschreiterreiten, das nur die Himmelsgeborenen mit {skill:762} bekommen. Andere Rassen können es ebenfalls lernen, aber wie, ist noch nicht bekannt: In Classic brauchte das Reiten einer anderen Rasse Ehrfürchtig bei deren Heimatfraktion, hier die High Order (Allianz) oder die Windshapers (Horde). Frag {npc:265756}, bevor du kaufst.",
	-- ["Galestrider {skill:762} for other races"] = "Galestrider-{skill:762} für andere Rassen",
	-- ["Skyborne train Journeyman {skill:762} with {npc:265756} himself for 1,000g; Blizzard says it comes with a mount. He stands at the {area:17684} in {area:16638}, near the skyboat docks."] = "Himmelsgeborene lernen {skill:762} (Geselle) bei {npc:265756} selbst für 1.000g; laut Blizzard gehört ein Reittier dazu. Er steht an den {area:17684} in {area:16638}, nahe den Docks der Himmelsboote.",
	-- ["Swift Galestriders need level 60 and Journeyman {skill:762} from a riding trainer of your faction; see the Level 60 mount guides for where."] = "Schnelle Windschreiter erfordern Stufe 60 und {skill:762} (Geselle) von einem Reitlehrer deiner Fraktion; wo, steht in den Reittier-Guides für Stufe 60.",
	-- ["{npc:265756} is at the {area:17684} in {area:16638}, the island's harbour town, near the skyboat docks. The Forever client lists each Swift Galestrider at 200g; choose one."] = "{npc:265756} ist an den {area:17684} in {area:16638}, der Hafenstadt der Insel, nahe den Docks der Himmelsboote. Der Forever-Client führt jeden Schnellen Galestrider für 200g; such dir einen aus.",
	-- ["{npc:265756} is in {area:16638}, the island's harbour town, near the skyboat docks. The Forever client lists each Swift Galestrider at 200g; choose one."] = "{npc:265756} ist in {area:16638}, der Hafenstadt der Insel, nahe den Anlegestellen der Himmelsboote. Der Forever-Client führt jeden schnellen Windschreiter für 200g; wähle einen.",
}
