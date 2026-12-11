-- Class spells: what the class trainer has for the character at a new level
-- (qol.levelUpSpells) and the spells on the action bars that are an old rank
-- (qol.oldRanks). Both on by default, under Options > Quality of Life >
-- Leveling > Trainers; UI/SpellCards.lua shows them on the heads-up card.
--
-- New at a level (Spells.NewAt): the spells QoL/ClassSpells.lua (generated
-- by `forge data classspells` from the class trainers' sniffed lists) lists
-- for the character's class at exactly that level, for its race (the race
-- mask), not known yet, and, for a higher rank, only when the rank below is
-- known or trainable by then (a talent's higher ranks need the talent).
-- PLAYER_LEVEL_UP fires LEVELUP_SPELLS(notice) when there is any: { level,
-- spells = { { id, rank, cost } }, cost (total), money } (where to train is
-- the card's: Engine.TrainingAdvice). In an instance it waits until you come
-- out (PLAYER_ENTERING_WORLD outside one), then tells the spells of every
-- level reached since, in one notice (#2930); in combat it waits for the
-- fight to end.
--
-- Old ranks (Spells.OldRanks): in this client a bar keeps the exact rank put
-- on it, so a slot holding a spell whose higher rank is in the spellbook
-- (same name, a higher "Rank N") is listed. Every action slot is read
-- (1-180: the main pages, the stance and form bars, the side bars, and the
-- bar addons that use the game's action slots); macros, items and anything
-- not a spell are never touched, nor a spell without a rank. Left alone:
--   * a lower rank when a higher rank of the same spell is already on any
--     action bar, including after learning a new rank
--   * a spell the player keeps at its rank (Spells.Keep, the card's
--     right-click): QoL.State().keptRanks[spell id]
--   * a slot the player filled with a lower rank while knowing a higher one
--     (ACTIONBAR_SLOT_CHANGED to a spell other than the one seen there, and
--     not one just moved from another slot):
--     QoL.State().keptSlots[slot] = spell id. A higher rank learned later
--     does not change that.
-- OLD_RANKS(notice) fires after training (LEARNED_SPELL_IN_TAB,
-- SPELLS_CHANGED, settled for a second) and at login when there is any:
-- { spells = { { id, bestId, name, have, best, slots } }, slots = n }.
-- The same list again is not told twice in a session.
--
-- Spells.Upgrade(): out of combat, each listed slot gets the highest rank
-- (PickupSpell, PlaceAction, ClearCursor, the slot read back); in combat it
-- waits for PLAYER_REGEN_ENABLED (QoL.Secure). Never with something on the
-- cursor. -> slots upgraded (nil when it waits)
--
-- Client: GetActionInfo, PlaceAction, HasAction / C_ActionBar.HasAction,
-- GetMacroSpell, GetMacroBody, GetMacroInfo, GetFlyoutInfo, GetFlyoutSlotInfo,
-- C_Spell.PickupSpell / PickupSpell, ClearCursor, GetCursorInfo,
-- C_Spell.GetSpellSubtext / GetSpellSubtext, C_Spell.GetSpellName,
-- C_SpellBook (GetNumSpellBookSkillLines, GetSpellBookSkillLineInfo,
-- GetSpellBookItemInfo) or the older GetNumSpellTabs / GetSpellTabInfo /
-- GetSpellBookItemInfo, UnitRace; ACTIONBAR_SLOT_CHANGED,
-- LEARNED_SPELL_IN_TAB, SPELLS_CHANGED (Forever's FrameXML and API docs).

local ADDON, ns = ...
local L = ns.L
local QoL = ns.QoL
local Client = QoL.Client

local floor, tonumber, type, pairs, ipairs = math.floor, tonumber, type, pairs, ipairs
local sort, concat = table.sort, table.concat

local Spells = {}
QoL.Spells = Spells

ns.RegisterDefaults("qol", { levelUpSpells = true, oldRanks = true, trainerPanel = true, trainerSaveRiding = true })

Spells.SLOTS = 180       -- action slots read
Spells.SETTLE = 1        -- seconds after the last spellbook change
Spells.LOGIN_DELAY = 6   -- seconds after login, after the other heads-ups
Spells.NEXT_VISITS = 3   -- upcoming training levels listed in the trainer panel
Spells.RIDING_40 = 1000000   -- 100g Apprentice riding training at 40 (first mount is free)
Spells.RIDING_60 = 10000000  -- 1,000g Journeyman riding training at 60

---------------------------------------------------------------------------
-- Class spell data (QoL/ClassSpells.lua), unpacked for one class at a time
---------------------------------------------------------------------------

local raw = {}
local unpacked = {} -- class -> { byLevel = { [lvl] = { entry } }, byId = { [id] = entry } }

function QoL.SetClassSpells(t)
	if type(t) == "table" then
		raw = t
		unpacked = {}
	end
end

-- entry: { id, cost, rank, prev, races, level }
function Spells.Data(class)
	local d = unpacked[class]
	if d then return d end
	d = { byLevel = {}, byId = {} }
	unpacked[class] = d
	local s = raw[class]
	if type(s) ~= "string" then return d end
	for lvl, list in s:gmatch("(%d+)=([^;]*)") do
		local level = tonumber(lvl)
		local out = {}
		for e in list:gmatch("[^,]+") do
			local id, cost, rank, prev, races = e:match("^(%d+):(%d+):(%d+):?(%d*):?(%d*)$")
			if id then
				local entry = { id = tonumber(id), cost = tonumber(cost), rank = tonumber(rank), prev = tonumber(prev) or 0, races = tonumber(races) or 0, level = level }
				out[#out + 1] = entry
				d.byId[entry.id] = entry
			end
		end
		d.byLevel[level] = out
	end
	return d
end

---------------------------------------------------------------------------
-- The character's spells
---------------------------------------------------------------------------

local function known(id)
	local C = ns.Compat
	if C.IsSpellKnown(id) then return true end
	return IsPlayerSpell and IsPlayerSpell(id) and true or false
end

local function spellName(id) return Client.SpellName(id) end

-- "Rank 3" (in any language: its number) -> 3; nil without a rank.
function Spells.RankOf(id)
	local fn = (C_Spell and C_Spell.GetSpellSubtext) or GetSpellSubtext
	local text = fn and fn(id)
	if type(text) ~= "string" then return nil end
	return tonumber(text:match("(%d+)"))
end

-- Each spell of the player's spellbook (not the pet's): fn(spellID).
local function eachBookSpell(fn)
	local SB = C_SpellBook
	if SB and SB.GetNumSpellBookSkillLines and SB.GetSpellBookSkillLineInfo and SB.GetSpellBookItemInfo then
		local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
		local spellType = Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.Spell or 1
		for i = 1, SB.GetNumSpellBookSkillLines() or 0 do
			local line = SB.GetSpellBookSkillLineInfo(i)
			if line then
				local off = line.itemIndexOffset or 0
				for k = off + 1, off + (line.numSpellBookItems or 0) do
					local info = SB.GetSpellBookItemInfo(k, bank)
					if info and info.spellID and info.itemType == spellType then fn(info.spellID) end
				end
			end
		end
	elseif GetNumSpellTabs and GetSpellTabInfo and GetSpellBookItemInfo then
		for i = 1, GetNumSpellTabs() or 0 do
			local _, _, off, n = GetSpellTabInfo(i)
			for k = (off or 0) + 1, (off or 0) + (n or 0) do
				local kind, id = GetSpellBookItemInfo(k, "spell")
				if kind == "SPELL" and id then fn(id) end
			end
		end
	end
end

-- name -> { rank, id } of the highest rank in the spellbook.
function Spells.BookBest()
	local best = {}
	eachBookSpell(function(id)
		local name, rank = spellName(id), Spells.RankOf(id)
		if name and rank then
			local b = best[name]
			if not b or rank > b.rank then best[name] = { rank = rank, id = id } end
		end
	end)
	return best
end

local function player()
	local ok, p = pcall(ns.Compat.GetPlayerInfo)
	return ok and type(p) == "table" and p or {}
end

local function raceBit()
	local id = UnitRace and select(3, UnitRace("player"))
	return tonumber(id)
end

local function raceOk(entry, rid)
	if entry.races == 0 then return true end
	if not rid then return true end
	return floor(entry.races / 2 ^ (rid - 1)) % 2 == 1
end

---------------------------------------------------------------------------
-- New at a level
---------------------------------------------------------------------------

-- Whether the rank below (`prev`, a spell id) is known or will be by `level`: known now, or a
-- trainer entry at or below `level` for this race whose own rank below holds the same way. A
-- rank that comes from a talent (a previous id the trainer does not list) stays out until the
-- talent is known, so a rank 3 does not show for a talent the player never took (#4700).
local function priorOk(d, prev, level, rid, seen)
	if known(prev) then return true end
	local p = d.byId[prev]
	if not p or p.level > level or not raceOk(p, rid) or seen[prev] then return false end
	if p.prev == 0 then return true end
	seen[prev] = true
	return priorOk(d, p.prev, level, rid, seen)
end

-- The spells the class trainer has for the character at exactly `level`:
-- { { id, rank, cost } }, by spell id.
function Spells.NewAt(level, class)
	class = class or player().class
	if not (class and level) then return {} end
	local d = Spells.Data(class)
	local rid = raceBit()
	local book
	local out = {}
	for _, e in ipairs(d.byLevel[level] or {}) do
		if raceOk(e, rid) and not known(e.id) then
			local ok = true
			if e.rank > 1 then
				if e.prev ~= 0 then
					ok = priorOk(d, e.prev, level, rid, {})
				else
					book = book or Spells.BookBest()
					local name = spellName(e.id)
					ok = name ~= nil and book[name] ~= nil
				end
			end
			if ok then out[#out + 1] = { id = e.id, rank = e.rank, cost = e.cost } end
		end
	end
	return out
end

local waiting -- { from, level }: a level-up told once combat ends
local held -- the first level reached inside an instance, told on the way out (#2930)

-- The new spells of every level from `from` to `level` (a ding inside an
-- instance and another after it are told together on the way out).
function Spells.CheckLevel(level, from)
	if not QoL.On("levelUpSpells") or not level then return false end
	from = math.min(from or level, level)
	local C = ns.Compat
	if C.IsInInstance() then
		held = math.min(held or from, from)
		return false
	end
	if held then
		from, held = math.min(from, held), nil
	end
	if waiting then
		-- A ding already waiting for the fight to end keeps its levels even if a
		-- second ding's timer fires out of combat before PLAYER_REGEN_ENABLED.
		from, level, waiting = math.min(from, waiting.from), math.max(level, waiting.level), nil
	end
	if C.InCombat() then
		waiting = { from = from, level = level }
		return false
	end
	local list = {}
	for l = from, level do
		for _, s in ipairs(Spells.NewAt(l)) do list[#list + 1] = s end
	end
	if #list == 0 then return false end
	local total = 0
	for _, s in ipairs(list) do total = total + (s.cost or 0) end
	ns.Fire("LEVELUP_SPELLS", { level = level, spells = list, cost = total, money = Client.Money() })
	return true
end

---------------------------------------------------------------------------
-- Old ranks on the action bars
---------------------------------------------------------------------------

local function hasAction(slot)
	local fn = (C_ActionBar and C_ActionBar.HasAction) or HasAction
	return fn and fn(slot) and true or false
end

-- The spell id in action slot `slot`, nil for anything else (macro, item, empty).
local function slotSpell(slot)
	if not (GetActionInfo and hasAction(slot)) then return nil end
	local kind, id = GetActionInfo(slot)
	if kind == "spell" and type(id) == "number" then return id end
	return nil
end
Spells.SlotSpell = slotSpell

local function state(key)
	local s = QoL.State()
	if type(s[key]) ~= "table" then s[key] = {} end
	return s[key]
end

function Spells.Kept(id) return state("keptRanks")[id] == true end

-- Keep spell `id` at its rank on the bars (on = false: list it again).
function Spells.Keep(id, on)
	state("keptRanks")[id] = (on ~= false) or nil
end

function Spells.ForgetKept()
	local s = QoL.State()
	s.keptRanks, s.keptSlots = nil, nil
end

-- A higher rank of spell id in the spellbook: its { rank, id }, and id's rank.
local function better(id, book)
	local rank = Spells.RankOf(id)
	local name = spellName(id)
	local b = name and book[name]
	if rank and b and b.rank > rank and b.id ~= id then return b, rank, name end
	return nil
end

-- The old ranks on the bars: { { id, bestId, name, have, best, slots = { slot, ... } } }, and
-- the number of slots.
function Spells.OldRanks()
	local book = Spells.BookBest()
	local slots, top = {}, {}
	for slot = 1, Spells.SLOTS do
		local id = slotSpell(slot)
		slots[slot] = id
		local name, rank = id and spellName(id), id and Spells.RankOf(id)
		if name and rank and rank > (top[name] or 0) then top[name] = rank end
	end
	local keptSlots, byId, list, n = state("keptSlots"), {}, {}, 0
	for slot = 1, Spells.SLOTS do
		local id = slots[slot]
		if id and keptSlots[slot] ~= id and not Spells.Kept(id) then
			local b, have, name = better(id, book)
			if b and have >= (top[name] or 0) then
				local e = byId[id]
				if not e then
					e = { id = id, bestId = b.id, name = name, have = have, best = b.rank, slots = {} }
					byId[id] = e
					list[#list + 1] = e
				end
				e.slots[#e.slots + 1] = slot
				n = n + 1
			end
		end
	end
	sort(list, function(a, b) return a.slots[1] < b.slots[1] end)
	return list, n
end

-- What each slot held when last read: a change to another spell is the
-- player's, unless that spell was just picked up off another slot (a move).
local seen
local upgrading = false
local lifted = {} -- spell id -> GetTime() it left a slot
local LIFT_WINDOW = 30

local function snapshot()
	seen = {}
	for slot = 1, Spells.SLOTS do seen[slot] = slotSpell(slot) or false end
end

function Spells.OnSlotChanged(slot)
	slot = tonumber(slot)
	if not (seen and slot and slot >= 1 and slot <= Spells.SLOTS) then return end
	local id = slotSpell(slot)
	local was = seen[slot]
	seen[slot] = id or false
	if upgrading then return end
	-- Picked up off a slot (on the cursor, to be put down elsewhere).
	if was and was ~= id then lifted[was] = GetTime and GetTime() or 0 end
	if not id or id == was then return end
	-- Dragged from another slot (a move or a swap): it was on the bars already.
	local at = lifted[id]
	lifted[id] = nil
	if at and (not GetTime or GetTime() - at <= LIFT_WINDOW) then return end
	for s, other in pairs(seen) do
		if s ~= slot and other == id then return end
	end
	if better(id, Spells.BookBest()) then state("keptSlots")[slot] = id end
end

local told -- the last list told this session, as a string

local function key(list)
	local parts = {}
	for _, e in ipairs(list) do parts[#parts + 1] = e.id .. ">" .. e.bestId .. "@" .. concat(e.slots, ".") end
	return concat(parts, ",")
end

-- Tell the old ranks (OLD_RANKS) when there are any not told yet. -> told
function Spells.CheckRanks(force)
	if not QoL.On("oldRanks") then return false end
	local C = ns.Compat
	if C.InCombat() then return false end
	local list, n = Spells.OldRanks()
	if #list == 0 then
		told = nil
		ns.Fire("OLD_RANKS", nil)
		return false
	end
	local k = key(list)
	if k == told and not force then return false end
	told = k
	ns.Fire("OLD_RANKS", { spells = list, slots = n })
	return true
end

local function cursorFree()
	return not (GetCursorInfo and GetCursorInfo())
end

local function pickup(id)
	local fn = (C_Spell and C_Spell.PickupSpell) or PickupSpell
	if fn then fn(id) end
end

local function upgradeNow()
	if not (PlaceAction and cursorFree()) then
		ns.Print(L["Empty the cursor first, then press Upgrade again."])
		return 0
	end
	local list = Spells.OldRanks()
	local done = 0
	upgrading = true
	for _, e in ipairs(list) do
		for _, slot in ipairs(e.slots) do
			if slotSpell(slot) == e.id then
				pickup(e.bestId)
				PlaceAction(slot)
				-- The old rank comes back on the cursor.
				if ClearCursor then ClearCursor() end
				if slotSpell(slot) == e.bestId then done = done + 1 end
				if seen then seen[slot] = slotSpell(slot) or false end
			end
		end
	end
	upgrading = false
	if done > 0 then
		ns.Notice(string.format(done == 1 and L["Upgraded %d action button to the highest rank."] or L["Upgraded %d action buttons to the highest rank."], done))
	end
	told = nil
	Spells.CheckRanks()
	return done
end

-- -> slots upgraded, or nil when it waits for combat to end.
function Spells.Upgrade()
	local result
	local now = QoL.Secure("oldRanks", function() result = upgradeNow() end)
	if not now then
		ns.Notice(L["Upgrading your action buttons after combat."])
		return nil
	end
	return result
end

---------------------------------------------------------------------------
-- Class trainer panel plan (UI/TrainerPanel.lua)
---------------------------------------------------------------------------

local TRAINER_STATES = { available = true, unavailable = true, used = true, header = true }

local function trainerServiceState(i)
	if not GetTrainerServiceInfo then return nil end
	local name, a, b, reqLevel = GetTrainerServiceInfo(i)
	if not name then return nil end
	if TRAINER_STATES[a] then return name, a, tonumber(reqLevel) or 0 end
	if TRAINER_STATES[b] then return name, b, tonumber(reqLevel) or 0 end
	return name, nil, 0
end

local function trainerServiceSpellId(i)
	local T = C_TooltipInfo
	if not (T and T.GetTrainerService) then return nil end
	local ok, data = pcall(T.GetTrainerService, i)
	if ok and type(data) == "table" then return tonumber(data.id) end
	return nil
end

-- Live trainer services from the open ClassTrainerFrame, without touching the
-- player's trainer filters. -> { byId = { [spellId] = info }, byName = { [name] = info }, authoritative = bool }
local function liveTrainerServices()
	local out = { byId = {}, byName = {}, hasServices = false, hasIds = false, authoritative = false }
	if not (GetNumTrainerServices and GetTrainerServiceInfo) then return out end
	for i = 1, GetNumTrainerServices() or 0 do
		local name, kind = trainerServiceState(i)
		if kind and kind ~= "header" then
			out.hasServices = true
			local cost = tonumber(GetTrainerServiceCost and GetTrainerServiceCost(i)) or 0
			local sid = trainerServiceSpellId(i)
			local info = { index = i, cost = cost, state = kind, name = name, id = sid }
			if sid then
				out.hasIds = true
				out.byId[sid] = info
			end
			if name and not out.byName[name] then out.byName[name] = info end
		end
	end
	local availableShown = true
	local getFilter = _G.GetTrainerServiceTypeFilter
	if getFilter then
		local ok, shown = pcall(getFilter, "available")
		if ok then availableShown = shown and true or false end
	end
	local hasTooltip = C_TooltipInfo and C_TooltipInfo.GetTrainerService
	local tf = _G.ClassTrainerFrame
	local trainerShown = tf and tf.IsShown and tf:IsShown()
	-- When the Available filter is on at an open class trainer and tooltip spell IDs
	-- are readable, the live list is authoritative for what can be trained here (#5883):
	-- hiding "Already Known" omits trained spells from GetNumTrainerServices rather than
	-- marking them "used".
	if availableShown and hasTooltip and (out.hasIds or (not out.hasServices and trainerShown and Spells.IsClassTrainerOpen())) then
		out.authoritative = true
	end
	return out
end

-- Whether the open trainer window belongs to a class trainer of this character's class.
function Spells.IsClassTrainerOpen()
	if IsTradeskillTrainer and IsTradeskillTrainer() then return false end
	local C = ns.Compat
	local npc = C and C.GetNpcID and C.GetNpcID("npc")
	local E = ns.Engine
	if npc and E and E.IsClassTrainer and E.IsClassTrainer(npc) then return true end
	-- Fallback for unlisted/custom class trainers: check if any non-header service
	-- matches a spell in this class's training table.
	local class = player().class
	if not (class and GetNumTrainerServices and GetTrainerServiceInfo) then return false end
	local d = Spells.Data(class)
	local knownNames
	for i = 1, GetNumTrainerServices() or 0 do
		local name, kind = trainerServiceState(i)
		if kind and kind ~= "header" then
			local sid = trainerServiceSpellId(i)
			if sid and d.byId[sid] then return true end
			if not knownNames then
				knownNames = {}
				for id in pairs(d.byId) do
					local n = spellName(id)
					if n then knownNames[n] = true end
				end
			end
			if name and knownNames[name] then return true end
		end
	end
	return false
end

-- Per-character buy/skip overrides at the trainer: true = buy, false = skip, nil = auto.
function Spells.TrainerChoice(id)
	local t = QoL.State().trainerChoice
	if type(t) ~= "table" then return nil end
	return t[id]
end

function Spells.SetTrainerSkip(id, skip)
	if not id then return end
	local t = state("trainerChoice")
	if skip == nil then
		t[id] = nil
	else
		t[id] = not skip
	end
	ns.Fire("TRAINER_PLAN_CHANGED")
end

function Spells.ClearTrainerSkips()
	QoL.State().trainerChoice = nil
	ns.Fire("TRAINER_PLAN_CHANGED")
end

-- Slash commands in macros that never cast a spell (ignored when scanning
-- macro bodies for spell names).
local NON_CAST_CMDS = {
	target = true, tar = true, focus = true, assist = true, cleartarget = true,
	targetlasttarget = true, targetenemy = true, say = true, s = true, yell = true,
	y = true, party = true, p = true, raid = true, ra = true, rw = true, guild = true,
	g = true, emote = true, e = true, dance = true, script = true, run = true,
	console = true, stopcasting = true, stopattack = true, startattack = true,
	petattack = true, petfollow = true, petstay = true, petpassive = true,
	petdefensive = true, petaggressive = true, dismount = true, cancelaura = true,
	equip = true, equipslot = true, ping = true, wm = true, cwm = true, click = true,
}

-- Addons whose buttons or bindings live outside Blizzard action slots 1..180:
-- when any is present, absence from slots 1..180 does not prove a spell is unused.
local NON_SLOT_BAR_ADDONS = { "Neuron", "BindPad", "Clique", "OPie", "ConsolePort" }

local function addBarName(names, n)
	if type(n) == "string" and n ~= "" then
		names[n] = true
		names[n:lower()] = true
		return true
	end
	return false
end

-- Extract spell names referenced by #showtooltip / #show / cast-like lines in a
-- macro body (handles conditionals, multi-branch ";", sequences "," and rank
-- suffixes in any client language). -> true if any spell-like name was found.
local function extractMacroSpells(body, names)
	local found = false
	for line in body:gmatch("[^\r\n]+") do
		local trimmed = line:match("^%s*(.-)%s*$")
		local rest
		if trimmed:sub(1, 1) == "#" then
			rest = trimmed:match("^#[Ss][Hh][Oo][Ww][Tt][Oo][Oo][Ll][Tt][Ii][Pp]%s+(.+)$")
				or trimmed:match("^#[Ss][Hh][Oo][Ww]%s+(.+)$")
		elseif trimmed:sub(1, 1) == "/" then
			local cmd, arg = trimmed:match("^/([^%s]+)%s+(.+)$")
			if cmd and not NON_CAST_CMDS[cmd:lower()] then rest = arg end
		end
		if rest then
			rest = rest:gsub("%b[]", "")
			for part in rest:gmatch("[^;]+") do
				part = part:gsub("^%s*[Rr][Ee][Ss][Ee][Tt]=%S+%s*", "")
				for piece in part:gmatch("[^,]+") do
					piece = piece:match("^%s*(.-)%s*$")
					piece = piece:gsub("^!%s*", "")
					piece = piece:gsub("%s*%b()%s*$", "")
					piece = piece:match("^%s*(.-)%s*$")
					if piece ~= "" and not tonumber(piece) then
						if addBarName(names, piece) then found = true end
					end
				end
			end
		end
	end
	return found
end

-- Inspect action slots 1..SLOTS (spells, macros and flyouts).
-- -> { names = { [name] = true, [lower] = true }, count = n, confident = bool }
-- `confident` is true only when action bar APIs work, at least one spell was
-- seen, no occupied slot failed to read, and no non-slot bar addon is active.
local function actionBarUsage()
	local hasFn = (C_ActionBar and C_ActionBar.HasAction) or HasAction
	if not (GetActionInfo and hasFn) then
		return { names = {}, count = 0, confident = false }
	end
	local names, count, uncertain = {}, 0, false
	for slot = 1, Spells.SLOTS do
		local okHas, present = pcall(hasFn, slot)
		if not okHas then
			uncertain = true
		elseif present then
			local ok, kind, id = pcall(GetActionInfo, slot)
			if not ok or not kind then
				uncertain = true
			elseif kind == "spell" then
				if type(id) == "number" and addBarName(names, spellName(id)) then
					count = count + 1
				else
					uncertain = true
				end
			elseif kind == "macro" then
				local readable, gotSpell = false, false
				if GetMacroSpell and id ~= nil then
					local okS, a, _, c = pcall(GetMacroSpell, id)
					if okS then
						if type(a) == "number" then
							if addBarName(names, spellName(a)) then readable, gotSpell = true, true end
						elseif type(a) == "string" and a ~= "" then
							if addBarName(names, a) then readable, gotSpell = true, true end
							if type(c) == "number" then addBarName(names, spellName(c)) end
						end
					end
				end
				local body
				if id ~= nil then
					if GetMacroBody then
						local okB, b = pcall(GetMacroBody, id)
						if okB and type(b) == "string" then body = b end
					end
					if body == nil and GetMacroInfo then
						local okI, _, _, b = pcall(GetMacroInfo, id)
						if okI and type(b) == "string" then body = b end
					end
				end
				if type(body) == "string" then
					readable = true
					if extractMacroSpells(body, names) then gotSpell = true end
				end
				if gotSpell then
					count = count + 1
				elseif not readable then
					uncertain = true
				end
			elseif kind == "flyout" then
				local readable = false
				if GetFlyoutInfo and GetFlyoutSlotInfo and type(id) == "number" then
					local okF, _, _, numSlots = pcall(GetFlyoutInfo, id)
					if okF and type(numSlots) == "number" then
						readable = true
						for k = 1, numSlots do
							local okSlot, sid, _, isKnown = pcall(GetFlyoutSlotInfo, id, k)
							if okSlot and type(sid) == "number" and isKnown ~= false then
								if addBarName(names, spellName(sid)) then count = count + 1 end
							end
						end
					end
				end
				if not readable then uncertain = true end
			end
		end
	end
	local confident = (not uncertain) and count > 0
	if confident and ns.Compat and ns.Compat.AddOnPresent then
		for _, addonName in ipairs(NON_SLOT_BAR_ADDONS) do
			if ns.Compat.AddOnPresent(addonName) then
				confident = false
				break
			end
		end
	end
	return { names = names, count = count, confident = confident }
end

local function isOnBars(bar, name)
	if not (name and bar and bar.names) then return false end
	return bar.names[name] == true or bar.names[name:lower()] == true
end

local function knowsPrior(d, e, getBook, name)
	if e.rank <= 1 then return false end
	local cur = e.prev
	for _ = 1, 16 do
		if not (cur and cur ~= 0) then break end
		if known(cur) then return true end
		local p = d.byId[cur]
		if not (p and p.prev ~= cur) then break end
		cur = p.prev
	end
	local b = getBook()
	return name ~= nil and b[name] ~= nil
end

-- Decide whether trainable entry `e` should be skipped, and why (nil = Buy).
local function skipReasonFor(e, name, class, d, choices, bar, getBook)
	local choice
	if type(choices) == "table" then choice = choices[e.id] end
	if choice == false then return "manual" end
	if choice == true then return nil end

	if e.rank > 1 and e.prev ~= 0 and Spells.Kept(e.prev) then
		return "kept"
	end

	local SV = QoL.SpellValue
	local tier, valReason
	if SV and SV.Lookup then tier, valReason = SV.Lookup(class, e.id, d) end

	if tier == "core" then return nil end
	if tier == "skip" then return valReason or "skip" end

	local prior = knowsPrior(d, e, getBook, name)
	if tier == "situational" then
		if prior and (isOnBars(bar, name) or not bar.confident) then return nil end
		return valReason or "situational"
	end

	if prior and bar.confident and not isOnBars(bar, name) then
		return "unused"
	end
	return nil
end

-- The next riding training milestone the character has not learned yet:
-- 100g at 40 (Apprentice) or 1,000g at 60 (Journeyman), at the riding banner's
-- price (QoL/Riding.lua: 10% off at Honored with the home faction); nil once
-- both are learned.
function Spells.RidingTarget(level)
	local R = QoL.Riding
	local function target(tier, at, base)
		local cost = base
		if R and R.EffectiveCost then
			local info = ns.Compat.GetPlayerInfo and ns.Compat.GetPlayerInfo() or {}
			local trainer = R.TrainerFor and R.TrainerFor(info.race, info.faction)
			cost = R.EffectiveCost(tier, trainer and trainer.faction) or base
		end
		return { tier = tier, level = at, cost = cost }
	end
	local has1 = R and R.HasRiding and R.HasRiding(1) or false
	if not has1 then return target(1, 40, Spells.RIDING_40) end
	local has2 = R and R.HasRiding and R.HasRiding(2) or false
	if not has2 then return target(2, 60, Spells.RIDING_60) end
	return nil
end

local function sortSpellRows(a, b)
	if a.level ~= b.level then return a.level < b.level end
	if a.name ~= b.name then return a.name < b.name end
	if a.rank ~= b.rank then return a.rank < b.rank end
	return a.id < b.id
end

-- Complete trainer visit plan for the character at `level`:
--   buy, skip        = { { id, name, rank, level, cost, icon, serviceIndex, skipReason } }
--   buyCost, skipCost, money, afterBuy, shortNow
--   nextVisits       = { { level, count, cost, spells } } (up to NEXT_VISITS)
--   nextVisit        = nextVisits[1]
--   shortNext        = copper short of nextVisit after buying `buy` (0 when covered)
--   riding           = { tier, level, cost, afterBuy, short, dips, levelsLeft } | nil
function Spells.TrainerPlan(level, class, money)
	local p = player()
	level = tonumber(level) or tonumber(p.level) or 1
	class = class or p.class
	money = tonumber(money) or Client.Money() or 0

	local buy, skip = {}, {}
	local buyCost, skipCost = 0, 0
	local nextVisits = {}

	if class then
		local d = Spells.Data(class)
		local rid = raceBit()
		local book
		local function getBook()
			if not book then book = Spells.BookBest() end
			return book
		end
		local live = liveTrainerServices()
		local bar = actionBarUsage()
		local choices = QoL.State().trainerChoice
		local C = ns.Compat
		local included = {}

		for lvl = 1, level do
			for _, e in ipairs(d.byLevel[lvl] or {}) do
				if raceOk(e, rid) and not known(e.id) then
					local liveInfo = live.byId[e.id]
					local liveOk
					if liveInfo and liveInfo.state == "used" then
						liveOk = false
					elseif live.authoritative then
						liveOk = (liveInfo and liveInfo.state == "available") or (e.prev ~= 0 and included[e.prev]) or false
					else
						liveOk = true
					end
					if liveOk then
						local knownName = spellName(e.id)
						local knownHigher = false
						if e.rank > 0 and knownName then
							local b = getBook()[knownName]
							if b and b.rank >= e.rank then knownHigher = true end
						end
						local ok = not knownHigher
						if ok and e.rank > 1 then
							if e.prev ~= 0 then
								ok = priorOk(d, e.prev, level, rid, {})
							else
								local b = getBook()
								ok = knownName ~= nil and b[knownName] ~= nil
							end
						end
						if ok then
							local name = knownName or (liveInfo and liveInfo.name) or ("#" .. e.id)
							local cost = (liveInfo and liveInfo.cost) or e.cost or 0
							local item = {
								id = e.id,
								name = name,
								rank = e.rank,
								level = lvl,
								cost = cost,
								icon = C and C.SpellIcon and C.SpellIcon(e.id) or nil,
								serviceIndex = liveInfo and liveInfo.state == "available" and liveInfo.index or nil,
							}
							local skipReason = skipReasonFor(e, name, class, d, choices, bar, getBook)
							included[e.id] = true
							if skipReason then
								item.skipReason = skipReason
								skip[#skip + 1] = item
								skipCost = skipCost + cost
							else
								buy[#buy + 1] = item
								buyCost = buyCost + cost
							end
						end
					end
				end
			end
		end

		sort(buy, sortSpellRows)
		sort(skip, sortSpellRows)

		for lvl = level + 1, 60 do
			if #nextVisits >= Spells.NEXT_VISITS then break end
			local list = Spells.NewAt(lvl, class)
			if #list > 0 then
				local kept, total = {}, 0
				for _, s in ipairs(list) do
					local e = d.byId[s.id]
					local name = spellName(s.id) or ("#" .. s.id)
					local reason = e and skipReasonFor(e, name, class, d, choices, bar, getBook) or nil
					if not reason then
						kept[#kept + 1] = s
						total = total + (s.cost or 0)
					end
				end
				if #kept > 0 then
					nextVisits[#nextVisits + 1] = { level = lvl, count = #kept, cost = total, spells = kept }
				end
			end
		end
	end

	local afterBuy = money - buyCost
	local shortNow = buyCost > money and (buyCost - money) or 0
	local nextVisit = nextVisits[1]
	local shortNext = (nextVisit and afterBuy < nextVisit.cost) and (nextVisit.cost - afterBuy) or 0

	local riding
	if QoL.On("trainerSaveRiding") then
		local target = Spells.RidingTarget(level)
		if target then
			local left = math.max(0, afterBuy)
			riding = {
				tier = target.tier,
				level = target.level,
				cost = target.cost,
				afterBuy = left,
				short = math.max(0, target.cost - left),
				dips = money >= target.cost and afterBuy < target.cost,
				levelsLeft = math.max(0, target.level - level),
			}
		end
	end

	return {
		level = level,
		class = class,
		money = money,
		buy = buy,
		skip = skip,
		buyCost = buyCost,
		skipCost = skipCost,
		afterBuy = afterBuy,
		shortNow = shortNow,
		nextVisits = nextVisits,
		nextVisit = nextVisit,
		shortNext = shortNext,
		riding = riding,
	}
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------

ns.RegisterEvent("PLAYER_LEVEL_UP", function(_, level)
	local n = tonumber(level)
	if n then ns.After(2, function() ns.SafeCall(Spells.CheckLevel, n) end) end
end)

ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	if waiting then
		local n = waiting
		ns.After(1, function() if waiting == n then ns.SafeCall(Spells.CheckLevel, n.level, n.from) end end)
	end
end)

-- Out of the instance a ding happened in: its spells are told now (#2930: a
-- Warrior who reached 32 in the Excavation Site heard nothing).
ns.RegisterEvent("PLAYER_ENTERING_WORLD", function()
	if not held then return end
	ns.After(2, function()
		local level = tonumber(player().level)
		if held and level and not ns.Compat.IsInInstance() then ns.SafeCall(Spells.CheckLevel, level, held) end
	end)
end)

-- Spellbook changes come in bursts at a trainer: one check a second after the last.
local changes = 0
local function spellbookChanged()
	if not seen then return end
	changes = changes + 1
	local this = changes
	ns.After(Spells.SETTLE, function()
		if this == changes then ns.SafeCall(Spells.CheckRanks) end
	end)
end
ns.RegisterEvent("LEARNED_SPELL_IN_TAB", spellbookChanged)
ns.RegisterEvent("SPELLS_CHANGED", spellbookChanged)

ns.RegisterEvent("ACTIONBAR_SLOT_CHANGED", function(_, slot)
	if ns.LiteMode and ns.LiteMode() then return end
	ns.SafeCall(Spells.OnSlotChanged, slot)
end)

local loggedIn = false
ns.RegisterEvent("PLAYER_ENTERING_WORLD", function()
	if loggedIn then return end
	loggedIn = true
	ns.After(Spells.LOGIN_DELAY, function()
		if ns.LiteMode and ns.LiteMode() then return end
		snapshot()
		ns.SafeCall(Spells.CheckRanks)
	end)
end)

ns.On("SETTING_CHANGED", function(path)
	if (path == "qol.oldRanks" or path == "" or path == "ui.mode") and not QoL.On("oldRanks") then ns.Fire("OLD_RANKS", nil) end
	if (path == "qol.levelUpSpells" or path == "" or path == "ui.mode") and not QoL.On("levelUpSpells") then ns.Fire("LEVELUP_SPELLS", nil) end
end)
