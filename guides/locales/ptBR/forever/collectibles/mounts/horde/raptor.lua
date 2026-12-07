-- Portuguese (Brazil) (ptBR): the guide forever/collectibles/mounts/horde/raptor (forever/collectibles/mounts/horde/raptor.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Raptor"] = "Raptor",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Aprenda a montar",
	-- {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {area:367} Sen'jin Village · {zone:1411} Durotar · {skill:762} Riding · {faction:530} Darkspear Trolls · {quest:97200} Learning to Ride
	["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} to Trolls for 100g (10% less at Honored with {faction:530}). Take {npc:7953}'s quest, {quest:97200}, as you train: it sends you to {npc:7952} for your free first raptor. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, instrutor de equitação",

	-- Step 2: Your free raptor
	["Your free raptor"] = "",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride · {quest:96989} Your First Riding Raptor
	["{npc:7952} takes {quest:97200} and offers {quest:96989}: talk to each raptor beside him, then go back to {npc:7952} and pick the one you like as your reward. It's one free mount per character."] = "",
	["pick your raptor"] = "",

	-- Step 3: Raptor Riding for other races
	-- {spell:10861} Raptor Riding
	["{spell:10861} for other races"] = "{spell:10861} para outras raças",
	-- {spell:10861} Raptor Riding · {skill:762} Riding · {npc:7953} Xar'Ti · {faction:530} Darkspear Trolls
	["Any Horde race can buy these raptors, but riding one also takes {spell:10861}, which only Trolls get with {skill:762}. {npc:7953} teaches it to other races once they are Exalted with {faction:530} (the Darkspear Trolls Reputation guide shows the way). Until then, don't buy a raptor for this character."] = "Qualquer raça da Horda pode comprar estes raptores, mas montar um também exige {spell:10861}, que só os Trolls recebem com {skill:762}. {npc:7953} ensina às outras raças quando elas estão Exaltadas com {faction:530} (o guia Reputação: Trolls Lançanegra mostra o caminho). Até lá, não compre raptor para este personagem.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Escolha uma cor",
	-- {npc:7952} Zjolnir
	["Your first raptor is free through the quest above. {npc:7952} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:8588} Whistle of the Emerald Raptor
	["{item:8588}, 20g"] = "{item:8588}, 20g",
	-- {item:8591} Whistle of the Turquoise Raptor
	["{item:8591}, 20g"] = "{item:8591}, 20g",
	-- {item:8592} Whistle of the Violet Raptor
	["{item:8592}, 20g"] = "{item:8592}, 20g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:7952} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7952} vende as outras cores (20g cada no cliente Forever). Compre as que quiser, ou nenhuma se gostar da montaria que ganhou.",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Horde race ride these."] = "Os raptores de {npc:7953} e {npc:7952} ficam em {area:367}, no litoral de {zone:1411}. No nível 40, {npc:7953} ensina {skill:762} (100g segundo os designers da Blizzard), e aprendê-la dá uma montaria. O cliente Forever permite que todas as raças da Horda montem estes.",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} to Trolls for 100g (10% less at Honored with {faction:530}), and it comes with a raptor. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:7953} e os raptores de {npc:7952} ficam em {area:367}, na costa de {zone:1411}. No nível 40, {npc:7953} ensina {skill:762} aos Trolls por 100g (10% menos com Honrado em {faction:530}), e vem junto um raptor. As outras raças aprendem {skill:762}, com a própria primeira montaria, no instrutor de equitação da própria raça.",
}
