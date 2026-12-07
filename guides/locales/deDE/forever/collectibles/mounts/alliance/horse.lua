-- German (deDE): the guide forever/collectibles/mounts/alliance/horse (forever/collectibles/mounts/alliance/horse.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Horse"] = "Pferd",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Reiten lernen",
	-- {npc:4732} Randal Hunter · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {skill:762} Riding · {faction:72} Stormwind · {quest:97170} Learning to Ride
	["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}). Take his quest, {quest:97170}, as you train: it sends you to {npc:384} for your free first horse. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:4732} und das Pferdegehege von {npc:384} liegen in {area:88} im östlichen {zone:1429}. Mit 40 lehrt {npc:4732} {skill:762} Menschen für 100g (10% weniger bei Wohlwollend mit {faction:72}). Nimm seine Quest, {quest:97170}, beim Training an: Sie schickt dich zu {npc:384} für dein kostenloses erstes Pferd. Andere Rassen lernen {skill:762} und bekommen ihr eigenes kostenloses erstes Reittier beim Reitlehrer ihrer eigenen Rasse.",
	-- {npc:4732} Randal Hunter
	["{npc:4732}, riding trainer"] = "{npc:4732}, Reitlehrer",

	-- Step 2: Learning to Ride to Katie Hunter
	-- {quest:97170} Learning to Ride · {npc:384} Katie Hunter
	["{quest:97170} to {npc:384}"] = "{quest:97170} zu {npc:384}",
	-- {npc:384} Katie Hunter · {quest:97170} Learning to Ride
	["{npc:384}, at the horse pen, takes {quest:97170} and then gives you your first horse for free through her quest."] = "{npc:384} am Pferdegehege nimmt {quest:97170} an und gibt dir dann über ihre Quest dein erstes Pferd kostenlos.",

	-- Step 3: Your free horse
	["Your free horse"] = "Dein kostenloses Pferd",
	-- {npc:384} Katie Hunter · {quest:97045} Your First Horse · {npc:268313} Black Stallion · {npc:1460} Unger Statforth · {area:150} Menethil Harbor
	["{npc:384}'s {quest:97045}: talk to each of the three horses in her pen, then go back to her and pick the one you like as your reward. It's one free mount per character. Want the {npc:268313}? It isn't one of hers: skip this step and take {npc:1460}'s {quest:97045} in {area:150} instead (the next-but-one step)."] = "{quest:97045} von {npc:384}: Sprich mit jedem der drei Pferde in ihrem Gehege, geh dann zu ihr zurück und wähle das aus, das dir als Belohnung gefällt. Es ist ein kostenloses Reittier pro Charakter. Willst du den {npc:268313}? Er gehört nicht zu ihren: Überspringe diesen Schritt und nimm stattdessen {quest:97045} von {npc:1460} in {area:150} (der übernächste Schritt).",
	["pick your horse"] = "wähle dein Pferd aus",

	-- Step 4: Horse Riding for other races
	-- {spell:824} Horse Riding
	["{spell:824} for other races"] = "{spell:824} für andere Rassen",
	-- {spell:824} Horse Riding · {skill:762} Riding · {npc:4732} Randal Hunter · {faction:72} Stormwind
	["Any Alliance race can buy these horses, but riding one also takes {spell:824}, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "Jede Allianzrasse kann diese Pferde kaufen, aber um eines zu reiten, braucht man auch {spell:824}, das nur Menschen mit {skill:762} bekommen. {npc:4732} lehrt es andere Rassen, sobald sie bei {faction:72} Ehrfürchtig sind (der Ruf-Guide für Stormwind zeigt den Weg). Bis dahin kaufe für diesen Charakter kein Pferd.",

	-- Step 5: Pick a colour
	["Pick a colour"] = "Wähle eine Farbe",
	-- {npc:384} Katie Hunter
	["Your first horse is free through {npc:384}'s quest. She sells the other colours (20g each in the Forever client): buy any you want, or none."] = "Dein erstes Pferd ist kostenlos über die Quest von {npc:384}. Sie verkauft die anderen Farben (je 20g im Forever-Client): Kauf, welche du willst, oder keine.",
	-- {item:2414} Pinto Bridle
	["{item:2414}, 20g"] = "{item:2414}, 20g",
	-- {item:5655} Chestnut Mare Bridle
	["{item:5655}, 20g"] = "{item:5655}, 20g",
	-- {item:5656} Brown Horse Bridle
	["{item:5656}, 20g"] = "{item:5656}, 20g",

	-- Step 6: Your free Black Stallion
	-- {npc:268313} Black Stallion
	["Your free {npc:268313}"] = "Dein kostenloser {npc:268313}",
	-- {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands · {quest:97171} Your First Horse · {npc:268313} Black Stallion · {npc:384} Katie Hunter
	["{npc:1460}, at the stables of {area:150} in the {zone:1437}, gives his own {quest:97171}, with the {npc:268313} among the choices: talk to each of his horses, then go back to him and pick it. It's the same one free mount per character, so only if you skipped {npc:384}'s."] = "{npc:1460} an den Ställen von {area:150} in den {zone:1437} gibt dir seine eigene {quest:97171}, mit dem {npc:268313} unter den Auswahlmöglichkeiten: Sprich mit jedem seiner Pferde, geh dann zu ihm zurück und wähle ihn aus. Es ist dasselbe eine kostenlose Reittier pro Charakter, also nur, wenn du das von {npc:384} übersprungen hast.",
	-- {npc:268313} Black Stallion
	["pick the {npc:268313}"] = "wähle den {npc:268313} aus",

	-- Step 7: Black Stallion in Menethil Harbor
	-- {npc:268313} Black Stallion · {area:150} Menethil Harbor
	["{npc:268313} in {area:150}"] = "{npc:268313} in {area:150}",
	-- {npc:268313} Black Stallion · {npc:384} Katie Hunter · {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands
	-- was: ["The {npc:5404} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "Das {npc:5404} gibt es nicht bei {npc:384}: {npc:1460} verkauft es in den Ställen von {area:150} in den {zone:1437} (20g im Forever-Client). Überspringe das, es sei denn, du willst genau diese Farbe."
	["The {npc:268313} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "Den {npc:268313} gibt es nicht bei {npc:384}: {npc:1460} verkauft ihn in den Ställen von {area:150} in den {zone:1437} (20g im Forever-Client). Überspringe das, es sei denn, du willst genau diese Farbe.",
	-- {item:2411} Black Stallion Bridle · {npc:1460} Unger Statforth
	["{item:2411}, 20g, {npc:1460}"] = "{item:2411}, 20g, {npc:1460}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any Alliance race can buy these horses, but riding one also takes Horse Riding, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "Jede Allianzrasse kann diese Pferde kaufen, aber um eines zu reiten, braucht man auch Pferdreiten, das nur Menschen mit {skill:762} bekommen. {npc:4732} lehrt es andere Rassen, sobald sie bei {faction:72} Ehrfürchtig sind (der Ruf-Guide für Sturmwind zeigt den Weg). Bis dahin kaufe für diesen Charakter kein Pferd.",
	-- ["Horse {skill:762} for other races"] = "Pferde-{skill:762} für andere Rassen",
	-- ["The {npc:5404} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "Das {npc:5404} gibt es nicht bei {npc:384}: {npc:1460} verkauft es in den Ställen von {area:150} in den {zone:1437} (20g im Forever-Client). Überspringe das, es sei denn, du willst genau diese Farbe.",
	-- ["{item:2411} is in the client, but no vendor is confirmed to sell it in Forever."] = "{item:2411} ist im Client vorhanden, aber für Forever ist kein Händler bestätigt, der es verkauft.",
	-- ["{npc:384} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:384} verkauft die anderen Farben (je 20g im Forever-Client). Kauf, welche du willst, oder keine, wenn dir das Reittier gefällt, das du bekommen hast.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Alliance race ride these."] = "Der Pferdepferch von {npc:4732} und {npc:384} ist in {area:88} im Osten von {zone:1429}. Mit 40 lehrt dich {npc:4732} {skill:762} (100g laut den Designern von Blizzard), und wenn du es lernst, bekommst du ein Reittier. Im Forever-Client dürfen alle Völker der Allianz diese reiten.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}), and it comes with a horse. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4732} und das Pferdegehege von {npc:384} liegen bei {area:88} im Osten von {zone:1429}. Auf Stufe 40 lehrt {npc:4732} Menschen {skill:762} für 100g (10% weniger bei Wohlwollend mit {faction:72}), und ein Pferd gehört dazu. Andere Rassen lernen {skill:762}, mit ihrem eigenen ersten Reittier, beim Reitlehrer ihrer eigenen Rasse.",
	-- ["{npc:4732}, Horse Riding"] = "{npc:4732}, Pferdreiten",
	-- ["{npc:5404} in {area:150}"] = "{npc:5404} in {area:150}",
}
