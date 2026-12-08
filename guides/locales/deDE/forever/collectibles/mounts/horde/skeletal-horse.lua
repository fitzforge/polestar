-- German (deDE): the guide forever/collectibles/mounts/horde/skeletal-horse (forever/collectibles/mounts/horde/skeletal-horse.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn to ride
	["Learn to ride"] = "Lerne reiten",
	-- {npc:4773} Velma Warnam · {npc:4731} Zachariah Post · {area:159} Brill · {zone:1420} Tirisfal Glades · {skill:762} Riding · {faction:68} Undercity · {quest:97203} Learning to Ride
	["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 40 {npc:4773} teaches {skill:762} to Undead for 100g (10% less at Honored with {faction:68}). Take {npc:4773}'s quest, {quest:97203}, as you train: it sends you to {npc:4731} for your free first skeletal horse. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:4773} und der Stall von {npc:4731} stehen in {area:159}, {zone:1420}. Auf Stufe 40 lehrt {npc:4773} Untote {skill:762} für 100g (10% weniger bei Wohlwollend mit {faction:68}). Nimm die Quest von {npc:4773}, {quest:97203}, beim Training an: Sie schickt dich zu {npc:4731} für dein kostenloses erstes Skelettpferd. Andere Rassen lernen {skill:762} und bekommen ihr eigenes kostenloses erstes Reittier beim Reitlehrer ihrer eigenen Rasse.",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, Reitlehrer",

	-- Step 2: Your free skeletal horse
	["Your free skeletal horse"] = "Dein kostenloses Skelettpferd",
	-- {npc:4731} Zachariah Post · {quest:97203} Learning to Ride · {quest:96997} A Steed in Death as They Were in Life
	["{npc:4731} takes {quest:97203} and offers {quest:96997}: talk to each skeletal horse at the stable, then go back to {npc:4731} and pick the one you like as your reward. It's one free mount per character."] = "{npc:4731} nimmt {quest:97203} an und bietet {quest:96997} an: Sprich mit jedem Skelettpferd am Stall, geh dann zu {npc:4731} zurück und wähle das aus, das dir als Belohnung gefällt. Es ist ein kostenloses Reittier pro Charakter.",
	["pick your skeletal horse"] = "wähle dein Skelettpferd aus",

	-- Step 3: Undead Horsemanship for other races
	-- {spell:10906} Undead Horsemanship
	["{spell:10906} for other races"] = "{spell:10906} für andere Rassen",
	-- {spell:10906} Undead Horsemanship · {skill:762} Riding · {npc:4773} Velma Warnam · {faction:68} Undercity
	["Any Horde race can buy these skeletal horses, but riding one also takes {spell:10906}, which only Undead get with {skill:762}. {npc:4773} teaches it to other races once they are Exalted with {faction:68} (the Undercity Reputation guide shows the way). Until then, don't buy a skeletal horse for this character."] = "Jede Hordenrasse kann diese Skeletal Horses kaufen, aber um eines zu reiten, braucht man auch {spell:10906}, das nur Untote mit {skill:762} bekommen. {npc:4773} lehrt es andere Rassen, sobald sie bei {faction:68} Ehrfürchtig sind (der Ruf-Guide für Undercity zeigt den Weg). Bis dahin kaufe für diesen Charakter kein Skeletal Horse.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Wähle eine Farbe",
	-- {npc:4731} Zachariah Post
	["Your first skeletal horse is free through the quest above. {npc:4731} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "Dein erstes Skelettpferd ist kostenlos über die Quest oben. {npc:4731} verkauft die anderen Farben (je 20g im Forever-Client): Kauf, welche du willst, oder keine.",
	-- {item:13331} Red Skeletal Horse
	["{item:13331}, 20g"] = "{item:13331}, 20g",
	-- {item:13332} Blue Skeletal Horse
	["{item:13332}, 20g"] = "{item:13332}, 20g",
	-- {item:13333} Brown Skeletal Horse
	["{item:13333}, 20g"] = "{item:13333}, 20g",
	["new in Forever, 20g; beta players found it here"] = "neu in Forever, 20g; Beta-Spieler fanden es hier",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any Horde race can buy these skeletal horses, but riding one also takes Undead Horsemanship, which only Undead get with {skill:762}. {npc:4773} teaches it to other races once they are Exalted with {faction:68} (the Undercity Reputation guide shows the way). Until then, don't buy a skeletal horse for this character."] = "Jede Hordenrasse kann diese Skeletal Horses kaufen, aber um eines zu reiten, braucht man auch Untotenreitkunst, das nur Untote mit {skill:762} bekommen. {npc:4773} lehrt es andere Rassen, sobald sie bei {faction:68} Ehrfürchtig sind (der Ruf-Guide für die Unterstadt zeigt den Weg). Bis dahin kaufe für diesen Charakter kein Skeletal Horse.",
	-- ["Undead Horsemanship for other races"] = "Untotenreitkunst für andere Rassen",
	-- ["{npc:267354} is a new Forever horse (level 40) whose source is not known yet."] = "{npc:267354} ist ein neues Forever-Pferd (Stufe 40), dessen Quelle noch unbekannt ist.",
	-- ["{npc:4731} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4731} verkauft die anderen Farben (je 20g im Forever-Client). Kaufe, was du willst, oder nichts, wenn dir dein erhaltenes Reittier gefällt.",
	-- ["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 40 {npc:4773} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Horde race ride these."] = "Der Stall von {npc:4773} und {npc:4731} ist in {area:159}, {zone:1420}. Ab Stufe 40 lehrt {npc:4773} {skill:762} (100g laut Blizzards Designern), und beim Erlernen bekommst du ein Reittier. Im Forever-Client dürfen alle Hordevölker diese reiten.",
	-- ["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 40 {npc:4773} teaches {skill:762} to Undead for 100g (10% less at Honored with {faction:68}), and it comes with a skeletal horse. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4773} und der Stall von {npc:4731} stehen in {area:159}, {zone:1420}. Auf Stufe 40 lehrt {npc:4773} Untote {skill:762} für 100g (10% weniger bei Wohlwollend mit {faction:68}), und ein Skeletal Horse gehört dazu. Andere Rassen lernen {skill:762}, mit ihrem eigenen ersten Reittier, beim Reitlehrer ihrer eigenen Rasse.",
	-- ["{npc:4773}, Undead Horsemanship"] = "{npc:4773}, Untotenreitkunst",
}
