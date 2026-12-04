-- Turkish (trTR): the guide forever/collectibles/mounts/horde/frostwolf-howler (forever/collectibles/mounts/horde/frostwolf-howler.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: Frostwolf Clan
	-- {area:2839} Alterac Valley · {faction:729} Frostwolf Clan · {npc:13219} Jekyll Flandring · {zone:1416} Alterac Mountains · {npc:13218} Grunnda Wolfheart
	["{area:2839} (level 51+) raises {faction:729}: win, capture towers and graveyards, and hand in the battleground's turn-ins; the Alterac Valley Reputation guide shows the fastest way. {npc:13219} waits at the Horde end of {zone:1416} outside the battleground; {npc:13218} inside {area:2839} sells the same mount."] = "{area:2839} (51+ seviye) {faction:729} itibarını yükseltir: maçları kazan, kuleleri ve mezarlıkları ele geçir, savaş alanının teslim görevlerini yap; en hızlı yolu Alterac Valley itibar rehberi gösterir. {npc:13219}, savaş alanının dışında, {zone:1416} bölgesinin Horde ucunda bekler; {area:2839} içindeki {npc:13218} da aynı bineği satar.",

	-- Step 2: Horn of the Frostwolf Howler
	-- {skill:762} Riding
	["The Forever client lists it at 200g and level 60. It runs at full speed, so riding it needs Journeyman {skill:762}; any Horde race can ride it."] = "Forever istemcisi bu bineği 200 altın ve 60. seviye olarak gösterir. Tam hızlı bir binek olduğundan binmek için Journeyman {skill:762} gerekir; her Horde ırkı binebilir.",
	-- {npc:13219} Jekyll Flandring
	["{npc:13219}, 200g"] = "{npc:13219}, 200g",
}
