-- French (frFR): the guide forever/collectibles/mounts/horde/great-kodo (forever/collectibles/mounts/horde/great-kodo.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Great Kodo"] = "Grand kodo",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} compagnon",
	-- {npc:3690} Kar Stormsinger · {npc:3685} Harb Clawhoof · {area:222} Bloodhoof Village · {zone:1412} Mulgore · {skill:762} Riding · {faction:81} Thunder Bluff · {quest:99202} Swift as the Wind
	["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 60 {npc:3690} teaches Journeyman {skill:762} to Tauren for 1,000g (10% less at Honored with {faction:81}). Take {npc:3690}'s quest, {quest:99202}, as you train: it sends you to {npc:3685} for your free first great kodo. Other races train it at their own race's riding trainer. More great kodos cost 200g each here."] = "",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "{npc:3690}, maître de monte",

	-- Step 2: Your free great kodo
	["Your free great kodo"] = "",
	-- {npc:3685} Harb Clawhoof · {quest:99202} Swift as the Wind · {quest:99217} An Epic Ride
	["{npc:3685} takes {quest:99202} and offers {quest:99217}: talk to each armored kodo beside him, then go back to {npc:3685} and pick the one you like as your reward."] = "",
	["pick your great kodo"] = "",

	-- Step 3: Kodo Riding for other races
	-- {spell:18995} Kodo Riding
	["{spell:18995} for other races"] = "{spell:18995} pour les autres races",
	-- {spell:18995} Kodo Riding · {skill:762} Riding · {npc:3690} Kar Stormsinger · {faction:81} Thunder Bluff
	["Any Horde race can buy these kodos, but riding one also takes {spell:18995}, which only Tauren get with {skill:762}. {npc:3690} teaches it to other races once they are Exalted with {faction:81} (the Thunder Bluff Reputation guide shows the way). Until then, don't buy a kodo for this character."] = "Toute race de la Horde peut acheter ces kodos, mais en monter un demande aussi {spell:18995}, que seuls les Taurens reçoivent avec la {skill:762}. {npc:3690} l'enseigne aux autres races une fois Exaltées auprès des {faction:81} (le guide de réputation des Pitons-du-Tonnerre montre le chemin). D'ici là, n'achetez pas de kodo pour ce personnage.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Choisissez une couleur",
	-- {npc:3685} Harb Clawhoof
	["Your first great kodo is free through the quest above. {npc:3685} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18793} Great White Kodo
	["{item:18793}, 200g"] = "{item:18793}, 200 po",
	-- {item:18794} Great Brown Kodo
	["{item:18794}, 200g"] = "{item:18794}, 200 po",
	-- {item:18795} Great Gray Kodo
	["{item:18795}, 200g"] = "{item:18795}, 200 po",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3685} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3685} vend les autres couleurs (200 po chacune dans le client Forever). Achetez celles que vous voulez, ou aucune si la monture reçue vous plaît.",
	-- ["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 60 {npc:3690} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each great kodo for 200g at level 60."] = "Les kodos de {npc:3690} et {npc:3685} se trouvent à {area:222}, {zone:1412}. Au niveau 60, {npc:3690} enseigne {skill:762} compagnon (1 000 po selon les concepteurs de Blizzard) ; selon Blizzard, apprendre la monte donne une monture. Le client Forever vend chaque grand kodo 200 po au niveau 60.",
	-- ["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 60 {npc:3690} teaches Journeyman {skill:762} to Tauren for 1,000g (10% less at Honored with {faction:81}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each great kodo costs 200g here."] = "{npc:3690} et les kodos de {npc:3685} sont au {area:222}, en {zone:1412}. Au niveau 60, {npc:3690} enseigne la {skill:762} (compagnon) aux Taurens pour 1 000 po (10 % de moins à Honoré auprès des {faction:81}) ; d'après Blizzard, elle s'accompagne d'une monture. Les autres races l'apprennent auprès du maître de monte de leur race. Chaque grand kodo coûte ici 200 po.",
}
