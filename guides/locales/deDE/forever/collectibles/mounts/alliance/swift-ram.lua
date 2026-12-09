-- German (deDE): the guide forever/collectibles/mounts/alliance/swift-ram (forever/collectibles/mounts/alliance/swift-ram.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Ram"] = "Schneller Widder",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} (Geselle)",
	-- {area:803} Amberstill Ranch · {area:131} Kharanos · {zone:1432} Loch Modan · {npc:4772} Ultham Ironhorn · {npc:1261} Veron Amberstill · {skill:762} Riding · {faction:47} Ironforge · {quest:99209} Swift as the Wind
	["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} to Dwarves for 1,000g (10% less at Honored with {faction:47}). Take {npc:4772}'s quest, {quest:99209}, as you train: it sends you to {npc:1261} for your free first swift ram. Other races train it at their own race's riding trainer. More swift rams cost 200g each here."] = "{area:803} liegt östlich von {area:131} an der Straße nach {zone:1432}; {npc:4772} steht neben den Widdern von {npc:1261}. Auf Stufe 60 lehrt {npc:4772} Zwerge {skill:762} (Geselle) für 1.000g (10% weniger bei Wohlwollend mit {faction:47}). Nimm die Quest von {npc:4772}, {quest:99209}, beim Training an: Sie schickt dich zu {npc:1261} für deinen kostenlosen ersten schnellen Widder. Andere Rassen lernen es beim Reitlehrer ihrer eigenen Rasse. Weitere schnelle Widder kosten hier je 200g.",
	-- {npc:4772} Ultham Ironhorn
	["{npc:4772}, riding trainer"] = "{npc:4772}, Reitlehrer",

	-- Step 2: Your free swift ram
	["Your free swift ram"] = "Dein kostenloser schneller Widder",
	-- {npc:1261} Veron Amberstill · {quest:99209} Swift as the Wind · {quest:99210} An Epic Ride
	["{npc:1261} takes {quest:99209} and offers {quest:99210}: talk to each armored ram at the ranch, then go back to {npc:1261} and pick the one you like as your reward."] = "{npc:1261} nimmt {quest:99209} an und bietet {quest:99210} an: Sprich mit jedem gepanzerten Widder auf der Ranch, geh dann zu {npc:1261} zurück und wähle den aus, der dir als Belohnung gefällt.",
	["pick your swift ram"] = "wähle deinen schnellen Widder aus",

	-- Step 3: Ram Riding for other races
	-- {spell:826} Ram Riding
	["{spell:826} for other races"] = "{spell:826} für andere Rassen",
	-- {spell:826} Ram Riding · {skill:762} Riding · {npc:4772} Ultham Ironhorn · {faction:47} Ironforge
	["Any Alliance race can buy these rams, but riding one also takes {spell:826}, which only Dwarves get with {skill:762}. {npc:4772} teaches it to other races once they are Exalted with {faction:47} (the Ironforge Reputation guide shows the way). Until then, don't buy a ram for this character."] = "Jede Allianzrasse kann diese Widder kaufen, aber um einen zu reiten, braucht man auch {spell:826}, das nur Zwerge mit {skill:762} bekommen. {npc:4772} lehrt es andere Rassen, sobald sie bei {faction:47} Ehrfürchtig sind (der Ruf-Guide für Ironforge zeigt den Weg). Bis dahin kaufe für diesen Charakter keinen Widder.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Wähle eine Farbe",
	-- {npc:1261} Veron Amberstill
	["Your first swift ram is free through the quest above. {npc:1261} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "Dein erster schneller Widder ist kostenlos über die Quest oben. {npc:1261} verkauft die anderen Farben (je 200g im Forever-Client): Kauf, welche du willst, oder keine.",
	-- {item:18785} Swift White Ram
	["{item:18785}, 200g"] = "{item:18785}, 200g",
	-- {item:18786} Swift Brown Ram
	["{item:18786}, 200g"] = "{item:18786}, 200g",
	-- {item:18787} Swift Gray Ram
	["{item:18787}, 200g"] = "{item:18787}, 200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any Alliance race can buy these rams, but riding one also takes Ram Riding, which only Dwarves get with {skill:762}. {npc:4772} teaches it to other races once they are Exalted with {faction:47} (the Ironforge Reputation guide shows the way). Until then, don't buy a ram for this character."] = "Jede Allianzrasse kann diese Widder kaufen, aber um einen zu reiten, braucht man auch Widderreiten, das nur Zwerge mit {skill:762} bekommen. {npc:4772} lehrt es andere Rassen, sobald sie bei {faction:47} Ehrfürchtig sind (der Ruf-Guide für Eisenschmiede zeigt den Weg). Bis dahin kaufe für diesen Charakter keinen Widder.",
	-- ["Ram {skill:762} for other races"] = "Widder-{skill:762} für andere Rassen",
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift ram for 200g at level 60."] = "{area:803} liegt östlich von {area:131} an der Straße nach {zone:1432}; {npc:4772} steht neben den Widdern von {npc:1261}. Ab Stufe 60 lehrt {npc:4772} {skill:762} (Geselle) (laut Blizzards Designern 1.000g); laut Blizzard bekommst du beim Erlernen ein Reittier. Der Forever-Client verkauft jeden schnellen Widder für 200g ab Stufe 60.",
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} to Dwarves for 1,000g (10% less at Honored with {faction:47}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift ram costs 200g here."] = "{area:803} liegt östlich von {area:131} an der Straße nach {zone:1432}; {npc:4772} steht neben den Widdern von {npc:1261}. Auf Stufe 60 lehrt {npc:4772} Zwerge {skill:762} (Geselle) für 1.000g (10% weniger bei Wohlwollend mit {faction:47}); laut Blizzard gehört ein Reittier dazu. Andere Rassen lernen es beim Reitlehrer ihrer eigenen Rasse. Jeder schnelle Widder kostet hier 200g.",
	-- ["{npc:1261} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:1261} verkauft die anderen Farben (im Forever-Client je 200g). Kauf, was du willst, oder nichts, wenn dir das erhaltene Reittier gefällt.",
	-- ["{npc:4772}, Ram Riding"] = "{npc:4772}, Widderreiten",
}
