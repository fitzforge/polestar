-- Turkish (trTR): the guide forever/collectibles/pets/minimule (forever/collectibles/pets/minimule.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Minimule"] = "Minimule",

	-- Step 1: Azeroth Commerce Authority
	["Azeroth Commerce Authority"] = "Azeroth Commerce Authority",
	-- {area:1002} Three Corners · {zone:1433} Redridge Mountains · {npc:214101} Marcy Baker
	-- plural, as words: Waylaid Crates = {item:248549} Waylaid Crate
	["The Alliance camp is at {area:1002} in western {zone:1433}. Merchant's Favor comes from Waylaid Crates that mobs drop from level 10: fill one with a bundle it lists and hand it to {npc:214101}, for 5 to 30 Favor a crate. The treat costs 1,500 Favor and, by beta vendor lists, needs Revered with the Azeroth Commerce Authority. Crates pay no standing: that comes from the Craftsman's Writs, 21,000 from Neutral to Revered. The Supply Factions Reputation guide takes you there."] = "Alliance kampı, {zone:1433} bölgesinin batısında, {area:1002} kavşağındadır. Merchant's Favor, 10. seviyeden itibaren yaratıkların düşürdüğü Waylaid Crates'ten gelir: birini üzerinde listelenen bir paketle doldur ve {npc:214101}'a teslim et; sandık başına 5 ila 30 Favor alırsın. Ödül maması 1.500 Favor tutar ve beta satıcı listelerine göre Azeroth Commerce Authority ile Revered olmayı gerektirir. Sandıklar itibar kazandırmaz: itibar Craftsman's Writs'ten gelir, Neutral'dan Revered'a 21.000. Supply Factions Reputation rehberi seni oraya götürür.",
	["1,500 Merchant's Favor"] = "1.500 Merchant's Favor",

	-- Step 2: Durotar Supply and Logistics
	["Durotar Supply and Logistics"] = "Durotar Supply and Logistics",
	-- {npc:256384} Gishah · {zone:1458} Undercity
	-- plural, as words: Waylaid Crates = {item:248549} Waylaid Crate
	["The Horde camp is just outside the west gate of the Crossroads. Merchant's Favor comes from Waylaid Crates that mobs drop from level 10: fill one with a bundle it lists and hand it to Dokimi, for 5 to 30 Favor a crate. The treat costs 1,500 Favor and, by beta vendor lists, needs Revered with Durotar Supply and Logistics. Crates pay no standing: that comes from the Craftsman's Writs, 21,000 from Neutral to Revered. The Supply Factions Reputation guide takes you there. (Another {npc:256384} stands in the {zone:1458}; this is the one at the camp.)"] = "Horde kampı, Crossroads'un batı kapısının hemen dışındadır. Merchant's Favor, 10. seviyeden itibaren yaratıkların düşürdüğü Waylaid Crates'ten gelir: birini üzerinde listelenen bir paketle doldur ve Dokimi'ye teslim et; sandık başına 5 ila 30 Favor alırsın. Ödül maması 1.500 Favor tutar ve beta satıcı listelerine göre Durotar Supply and Logistics ile Revered olmayı gerektirir. Sandıklar itibar kazandırmaz: itibar Craftsman's Writs'ten gelir, Neutral'dan Revered'a 21.000. Supply Factions Reputation rehberi seni oraya götürür. (Başka bir {npc:256384} de {zone:1458} şehrinde durur; bu, kamptaki.)",
}
