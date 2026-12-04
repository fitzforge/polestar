-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/pack-kodo (forever/collectibles/mounts/alliance/pack-kodo.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: Azeroth Commerce Authority
	-- {area:1002} Three Corners · {zone:1433} Redridge Mountains · {zone:1429} Elwynn Forest · {zone:1431} Duskwood · {area:69} Lakeshire · {npc:256736} Huey Sunnydale · {npc:10636} Pack Kodo · {faction:2586} Azeroth Commerce Authority · {item:280179} Shipping Label
	["The camp is at {area:1002} in western {zone:1433}, where the roads from {zone:1429}, {zone:1431} and {area:69} meet. {npc:256736} sells the {npc:10636} only once you are Exalted with the {faction:2586}, and it costs 6,000 Merchant's Favor. Crates pay only Favor (about 15 a crate return); the reputation comes from Craftsman's Writs and the one-time {item:280179}, so follow the Supply Factions Reputation guide and keep 6,000 Favor aside."] = "Kamp, {zone:1433} bölgesinin batısında, {zone:1429}, {zone:1431} ve {area:69}'dan gelen yolların buluştuğu {area:1002}'da. {npc:256736}, {npc:10636}'yu ancak {faction:2586} ile Exalted olduğunda satar ve fiyatı 6.000 Merchant's Favor. Sandıklar yalnızca Favor kazandırır (sandık teslimi başına yaklaşık 15); itibar Craftsman's Writ'lerden ve bir kerelik {item:280179} eşyasından gelir, bu yüzden Supply Factions itibar rehberini takip et ve 6.000 Favor'ı bir kenara ayır.",
	-- {faction:2586} Azeroth Commerce Authority
	["{faction:2586} camp"] = "{faction:2586} kampı",

	-- Step 2: Pack Kodo
	["The reins need level 60 and Journeyman Riding to ride (Forever client); you can buy them earlier."] = "Dizginlerle binmek için 60. seviye ve Journeyman Riding gerekir (Forever istemcisi); onları daha önce satın alabilirsin.",
	["6,000 Merchant's Favor"] = "6.000 Merchant's Favor",
}
