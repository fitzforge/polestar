-- Turkish (trTR): the guide forever/collectibles/mounts/horde/pack-kodo (forever/collectibles/mounts/horde/pack-kodo.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Durotar Supply and Logistics
	-- {zone:1413} Barrens · {npc:256400} Okamache · {npc:10636} Pack Kodo · {faction:2587} Durotar Supply and Logistics · {item:280179} Shipping Label
	["The camp stands just outside the west gate of the Crossroads in the {zone:1413}. {npc:256400} sells the {npc:10636} only once you are Exalted with {faction:2587}, and it costs 6,000 Merchant's Favor. Crates pay only Favor (about 15 a crate return); the reputation comes from Craftsman's Writs and the one-time {item:280179}, so follow the Supply Factions Reputation guide and keep 6,000 Favor aside."] = "Kamp, {zone:1413} bölgesinde Crossroads'un batı kapısının hemen dışındadır. {npc:256400}, {npc:10636} bineğini yalnızca {faction:2587} ile Exalted olduğunda satar ve fiyatı 6.000 Merchant's Favor'dır. Sandıklar yalnızca Favor kazandırır (teslim edilen sandık başına yaklaşık 15); itibar Craftsman's Writs'ten ve tek seferlik {item:280179}'dan gelir, bu yüzden Supply Factions itibar rehberini izle ve 6.000 Favor'ı bir kenara ayır.",
	-- {faction:2587} Durotar Supply and Logistics
	["{faction:2587} camp"] = "{faction:2587} kampı",

	-- Step 2: Pack Kodo
	["The reins need level 60 and Journeyman Riding to ride (Forever client); you can buy them earlier."] = "Dizginlerle binmek için 60. seviye ve Journeyman Riding gerekir (Forever istemcisi); onları daha önce satın alabilirsin.",
	["6,000 Merchant's Favor"] = "6.000 Merchant's Favor",
}
