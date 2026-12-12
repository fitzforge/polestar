-- A weekly activity's next stop. Use the journal's own doors when it is
-- loaded. These few fallbacks keep the arrow usable without a Codex pack.
local _, ns = ...
local W, D, C, L = ns.Weekly, ns.Dungeons, ns.Compat, ns.L
local format = string.format

-- In quest-log order, including Dire Maul's East, North, West. Each drop
-- comes from a particular boss. The arrow takes the player to its wing.
local spire = { key = "blackrock-spire", map = 1427, x = 34.8, y = 85.3 }
local runs = {
	[96075] = {
		{ title = L["Upper Blackrock Spire"], item = 272017, drop = "Nefarion's Remit", npc = 10363, boss = "General Drakkisath", door = spire },
		{ title = L["Lower Blackrock Spire"], item = 272018, drop = "Overseer's License", npc = 9568, boss = "Overlord Wyrmthalak", door = spire },
		{ title = L["Blackrock Depths"], item = 272019, drop = "Bronzebeard Wedding Contract", npc = 9019, boss = "Emperor Dagran Thaurissan",
			door = { key = "blackrock-depths", map = 1427, x = 26.8, y = 72.6, z = 167 } },
	},
	[96076] = {
		{ title = L["Dire Maul East"], item = 272020, drop = "Felvine Seed", npc = 11492, boss = "Alzzin the Wildshaper",
			door = { key = "dire-maul", wing = "east", map = 1444, x = 64.8, y = 30 } },
		{ title = L["Dire Maul North"], item = 272022, drop = "Earthstone Diamond Pinky Ring", npc = 11501, boss = "King Gordok",
			door = { key = "dire-maul", wing = "north", map = 1444, x = 62.7, y = 24.9 } },
		{ title = L["Dire Maul West"], item = 272021, drop = "Ancient Memento", npc = 11486, boss = "Prince Tortheldrin",
			door = { key = "dire-maul", wing = "west", map = 1444, x = 60.3, y = 30.1 } },
	},
	[96087] = {
		{ title = L["Scholomance"], item = 272023, drop = "Headmaster's Records", npc = 1853, boss = "Darkmaster Gandling",
			door = { key = "scholomance", map = 1422, x = 69.9, y = 74 } },
		{ title = L["Stratholme Undead"], item = 272024, drop = "Grain Shipment Records", npc = 10440, boss = "Baron Rivendare",
			door = { key = "stratholme", wing = "undead", map = 1423, x = 41.6, y = 16 } },
		{ title = L["Stratholme Live"], item = 272025, drop = "Dathrohan's Correspondence", npc = 10812, boss = "Grand Crusader Saidan Dathrohan",
			door = { key = "stratholme", wing = "live", map = 1423, x = 26.6, y = 10.6 } },
	},
	[96088] = {
		{ title = L["Sunken Temple"], item = 272026, drop = "Ysera's Tear", npc = 5709, boss = "Shade of Eranikus",
			door = { key = "sunken-temple", map = 1435, x = 69.9, y = 53.5 } },
		{ title = L["Blackmaw Hold"], item = 272027, drop = "Mark of Xavius", npc = 247234, boss = "Varrox Bleakhoof",
			door = { key = "blackmaw-hold", map = 1447, x = 35, y = 23.5, z = 166 } },
		{ title = L["The Shaper's Terrace"], item = 272028, drop = "Freya's Sigil", npc = 261809, boss = "Nanaya",
			door = { key = "the-shapers-terrace", map = 1449, x = 48.2, y = 5.5 } },
	},
}

local raids = {
	onyxia = { key = "onyxias-lair", map = 1445, x = 52.6, y = 76.8, zone = L["Dustwallow Marsh"] },
	barrow = { map = 1452, x = 49.79, y = 47.16, zone = L["Winterspring"] },
	hyjal = { map = 2482, x = 89.81, y = 32.68, zone = L["Mount Hyjal"] },
}

local function entrance(door, title, text, note)
	local r = { title = title, text = text, note = note, dungeon = door.key }
	if C.IsInInstance() then return r end
	local p = door.key and D.Meta() and D.EntranceFor(door.key, door.wing)
	-- An older journal may only know the main entrance.
	if not (p and p.map and p.x and p.y) or (door.wing and p.wing ~= door.wing) then p = door end
	r.map, r.x, r.y, r.z, r.f = p.map, p.x, p.y, p.z, p.f
	return r
end

local function pix(text)
	local name = ns.Names.Npc(227853) or L["Pix Xizzix"]
	return {
		title = name, text = format(text, name), note = L["Booty Bay"],
		map = 1434, x = 28.45, y = 75.84, npc = 227853,
	}
end

-- Some clients reorder item lines. Prefer a named match to a line index,
-- and check the bags while the quest log is still filling in.
local function nextRun(r)
	local list = runs[r.quest]
	if not list then return nil end
	local lines = r.objectives
	for i, run in ipairs(list) do
		local item = ns.Names.Item(run.item) or C.GetItemName(run.item) or run.drop
		local line = lines and #lines == #list and lines[i]
		for _, objective in ipairs(lines or {}) do
			local label = C.ObjectiveLabel(objective.text)
			if label == item or label == run.drop then
				line = objective
				break
			end
		end
		if not (line and line.finished) and C.GetItemCount(run.item) == 0 then
			local boss = ns.Names.Npc(run.npc) or run.boss
			return entrance(run.door, run.title, format(L["Defeat %s."], boss), format(L["Loot %s."], item))
		end
	end
end

local field = {
	[96912] = L["Win 10 duels."],
	[96913] = L["Complete 3 Warsong Gulch battles."],
	[96914] = L["Kill 25 enemy players in Warsong Gulch."],
	[96915] = L["Complete 3 Arathi Basin battles."],
}

local AMULET = 16309
function W.HasAmulet(includeBank)
	if not (C_Item and C_Item.GetItemCount or GetItemCount) then return nil end
	return C.GetItemCount(AMULET, includeBank) > 0
end

-- No stop for a finished activity. A stop without coordinates still gives
-- instructions (a battleground, a missing key or a group already inside).
function W.Route(r)
	if not r or r.done or r.skipped then return nil end
	if r.key == "pix" then
		if r.ready then return pix(L["Turn in the weekly quest to %s."]) end
		if not r.inLog then return pix(L["Pick up this week's quest from %s."]) end
		return nextRun(r)
	end
	if r.key == "reals" then return pix(L["Spend Undermine Reals at %s."]) end
	if r.key == "pvp" then
		if r.inLog and not r.ready then
			return { title = r.title or L["Field of Honor"], text = field[r.quest] or L["Check your quest log."] }
		end
		local name = ns.Names.Npc(267525) or L["Wizzik Dustfizz"]
		return {
			title = name, text = format(r.ready and L["Turn in Field of Honor to %s."] or L["Ask %s about Field of Honor."], name),
			note = L["Gadgetzan"], map = 1446, x = 51.9, y = 27.22, npc = 267525,
		}
	end
	local door = raids[r.key]
	if not door then return nil end
	if r.key == "onyxia" and W.HasAmulet() == false then
		return {
			title = r.name or L["Onyxia's Lair"], dungeon = door.key, text = L["Bring the Drakefire Amulet."],
			note = W.HasAmulet(true) and L["Retrieve it from your bank."] or L["Open the attunement guide."],
		}
	end
	local action = r.locked and L["Rejoin your raid group."] or L["Join a raid group."]
	if r.locked and r.cur and r.max and r.max > r.cur then
		local left = r.max - r.cur
		action = left == 1 and L["Rejoin your raid for the last boss."] or format(L["Rejoin your raid for the last %d bosses."], left)
	end
	return entrance(door, r.name, action, door.zone)
end

-- Follow the same planner as the journal. If the character cannot start the
-- chain, the existing Attunements section shows the requirements.
function W.OpenAttunement(key)
	local side = C.GetPlayerFaction()
	local id = side == "Alliance" and "drakefire-a" or side == "Horde" and "drakefire-h"
	if key == "onyxia" and id and D.Attune then
		local guide = D.Attune(raids.onyxia.key, id)
		if guide then
			ns.Set("ui.shown", true)
			local picker = ns.UI and ns.UI.Picker
			if picker and picker.frame then picker.frame:Hide() end
			return guide
		end
	end
	local att = ns.UI and ns.UI.Attunements
	if att and att.Show then att.Show() end
end
