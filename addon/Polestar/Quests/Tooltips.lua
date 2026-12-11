-- Quest lines on unit, item and object tooltips, and quest icons on the
-- nameplates of objective mobs. Both read the per-entity indexes Tracker.lua
-- keeps for quests in the log, so a hover costs one table lookup.
--
-- Tooltips go through Polestar.Hooks (Core/Hooks.lua, the one owner of the
-- client's tooltip post-calls): UnitLines, ItemLines and ObjectLines, owner
-- "quests". The suite's quest line is two lines: "<Quest>:" in the quest
-- colour, then "<what> 3/8" indented under it in textDim (success once
-- done), so it reads "<Quest>:" over "  Kill Kobold Vermin 3/10" on the mob,
-- "  Large Candle 3/8" on a mob or object that drops it, "  3/8" on the item.
-- A mob whose objective is not a kill reads as its quest-log line words it
-- ("  Kodos Tamed 1/5", #5945), not "Kill".
-- One line with the two halves side by side made the tooltip as wide as
-- both together (#4945); stacked, it is only as wide as the longer one.
--
-- Secret values: Forever can hand out unit GUIDs (and tooltip text) as secret
-- values in combat. Hooks skips them; nameplates check with issecretvalue (via
-- Compat.GetNpcID). A secret value means "no quest lines", never an error.

local ADDON, ns = ...

local Q = ns.QuestDB
local L = ns.L
local type, pairs, ipairs = type, pairs, ipairs

local function tooltipsOn()
	return Q.IsRunning() and ns.Get("qol.questTooltips")
end

---------------------------------------------------------------------------
-- Tooltip lines
---------------------------------------------------------------------------

-- The heading, then what it is about indented under it (#4945).
local INDENT = "  "
local function addLine(tt, left, right, lc, rc)
	ns.Hooks.AddLine(tt, left, nil, lc.r, lc.g, lc.b)
	ns.Hooks.AddLine(tt, INDENT .. right, nil, rc.r, rc.g, rc.b)
end

-- The "New in Forever" mark after a quest's name (NewQuests.Mark), else "".
local function mark(q)
	local NQ = ns.NewQuests
	return NQ and NQ.Mark(q) or ""
end

-- The client's difficulty colour for a quest level, as the quest log draws
-- it (GetQuestDifficultyColor, else QuestDifficultyColors by level gap), or
-- nil without a level or a player level.
function Q.DifficultyColor(level)
	local C = ns.Compat
	local plevel = C.GetPlayerLevel and C.GetPlayerLevel()
	if type(level) ~= "number" or not plevel then return nil end
	if GetQuestDifficultyColor then
		local ok, c = pcall(GetQuestDifficultyColor, level)
		if ok and type(c) == "table" and type(c.r) == "number" and not C.IsSecret(c.r) then return c end
	end
	local t = QuestDifficultyColors
	if type(t) ~= "table" then return nil end
	local d = level - plevel
	local key
	if d >= 5 then key = "impossible"
	elseif d >= 3 then key = "verydifficult"
	elseif d >= -4 then key = "difficult"
	else key = (C.IsQuestTrivial and C.IsQuestTrivial(level, plevel)) and "trivial" or "standard" end
	local c = t[key]
	return type(c) == "table" and type(c.r) == "number" and c or nil
end

-- A quest's name on a tooltip (mob, object, item, quest giver) and its colour: "[12] Kobold Camp
-- Cleanup" (the level with qol.questLevels; the game's level for a quest in
-- the log, else the database's) in the difficulty colour, else the quest colour.
function Q.TooltipQuestName(q, title)
	local C = ns.Compat
	local level = C.GetQuestLevel and C.GetQuestLevel(q) or Q.GetQuestLevel(q)
	local name = title or Q.GetQuestTitle(q) or tostring(q)
	if level and ns.Get("qol.questLevels") then name = "[" .. level .. "] " .. name end
	return name .. mark(q), Q.DifficultyColor(level) or Q.Color("quest")
end

-- A drop chance in percent as text, written as the Lookup window writes its
-- sources' chances (UI/Lookup.lua, Percent): "66%", "4.5%", "0.25%".
local function chanceText(chance)
	return Q.ChanceText(chance)
end

-- A mob's objective in its quest-log line's words, without the counts, when
-- that line does not name the mob: Kodo Roundup's "Kodos Tamed: 1/5" on an
-- Aged Kodo, a kill of it in the data (#5945); a kill line keeps its verb
-- ("Gnolls slain"). Nil otherwise: no line read, a secret one, one that names
-- the mob, a frFR kill line (its verb is a grammar escape). The line is the
-- one the tracker read the counts from (o.logText), never a later one.
local function logWords(o)
	local C = ns.Compat
	local text = o.logText
	if C.IsSecret(text) or type(text) ~= "string" or text:find("|4", 1, true) then return nil end
	local name = C.ObjectiveLabel(text)
	if name == "" or name:lower():find(o.name:lower(), 1, true) then return nil end
	return C.ObjectiveLabel(text, true)
end

local function addObjectiveLines(tt, list, selfKind, selfID, selfName)
	if not list then return 0 end
	local dim, ok = Q.Color("textDim"), Q.Color("success")
	local added = 0
	for i = 1, #list do
		local o = list[i]
		local e = o.entry
		local what = Q.ProgressText(o)
		local isSelf = o.kind == selfKind and (o.id == selfID or (selfName ~= nil and o.name == selfName))
		if isSelf and o.kind == 1 and o.name then
			local words = logWords(o)
			what = words and (words .. " " .. what) or (L["Kill"] .. " " .. o.name .. " " .. what)
		elseif isSelf and o.kind == 5 and o.name then
			what = L["Talk to"] .. " " .. o.name .. " " .. what
		elseif not isSelf and o.name then
			what = o.name .. " " .. what
		end
		-- On a mob that drops an item still needed, or an object it comes
		-- out of: how often (qol.questDropChance).
		if o.kind == 2 and not o.done and selfID and (selfKind == 1 or selfKind == 3) and ns.Get("qol.questDropChance") then
			local chance = selfKind == 1 and Q.GetDropChance(o.id, selfID) or selfKind == 3 and Q.GetObjectDropChance(o.id, selfID)
			if chance and chance > 0 then what = what .. "  " .. chanceText(chance) end
		end
		local name, nc = Q.TooltipQuestName(o.q, e.title)
		addLine(tt, name .. ":", what, nc, (o.done or e.ready) and ok or dim)
		added = added + 1
	end
	return added
end

local function addStartLines(tt, itemID)
	local list = Q.StartedBy(itemID)
	if not list then return 0 end
	local qc = Q.Color("quest")
	local added = 0
	for i = 1, #list do
		local q = list[i]
		if not ns.Compat.IsQuestCompleted(q) and not ns.Compat.IsOnQuest(q) then
			local name, nc = Q.TooltipQuestName(q)
			addLine(tt, L["Starts a quest"] .. ":", name, qc, nc)
			added = added + 1
		end
	end
	return added
end

-- Quests the running guide still has ahead (from the live step on, whichever
-- step is on screen) that the player has neither accepted nor handed in, by
-- the items their objectives ask for: the log index above only knows quests
-- already accepted. Only steps and goals for this character count (another
-- class's or race's are left out). Built on first use for the live step,
-- dropped when the guide or the database changes.
local ahead, aheadFrom
local function questsAhead()
	local E = ns.Engine
	local from = E and E.GetLiveStep and E.GetLiveStep()
	if ahead and aheadFrom == from then return ahead end
	ahead, aheadFrom = {}, from
	local guide = from and E.GetGuide and E.GetGuide()
	local steps = guide and type(guide.steps) == "table" and guide.steps
	if not steps or not E.Applies then return ahead end
	local C, seen = ns.Compat, {}
	for s = from, #steps do
		local goals = type(steps[s]) == "table" and E.Applies(s) and steps[s].goals
		for g = 1, goals and #goals or 0 do
			local q = goals[g].quest
			if type(q) == "number" and not seen[q] and E.Applies(s, g) then
				seen[q] = true
				local rec = not C.IsQuestCompleted(q) and not C.IsOnQuest(q) and Q.GetQuest(q)
				for _, o in ipairs(rec and rec.objectives or {}) do
					if o.kind == "item" and o.id then
						local list = ahead[o.id]
						if not list then
							list = {}
							ahead[o.id] = list
						end
						list[#list + 1] = { q = q, n = o.count or 1 }
					end
				end
			end
		end
	end
	return ahead
end

-- Whether the running guide has a quest ahead that wants item itemID.
function Q.IsItemNeededAhead(itemID)
	return questsAhead()[itemID] ~= nil
end

-- The ahead list for an item: { { q = quest id, n = count }, ... } or nil.
function Q.ItemAheadList(itemID)
	return questsAhead()[itemID]
end

local function addAheadLines(tt, itemID)
	local list = questsAhead()[itemID]
	if not list then return 0 end
	local dim = Q.Color("textDim")
	for i = 1, #list do
		local e = list[i]
		local have = ns.Compat.GetItemCount and ns.Compat.GetItemCount(itemID) or 0
		local name, nc = Q.TooltipQuestName(e.q)
		addLine(tt, name .. ":", L["%d/%d (not accepted)"]:format(math.min(have, e.n), e.n), nc, dim)
	end
	return #list
end

-- Quests in the log that handed the item over when taken (a letter to
-- deliver, a rod to use) and are not already named by an objective line:
-- "<Quest>: In your quest log", or "Turn in" once ready.
local function addHandedLines(tt, itemID, objectives)
	local list = Q.ItemQuests and Q.ItemQuests(itemID)
	if not list then return 0 end
	local C = ns.Compat
	local dim, ok = Q.Color("textDim"), Q.Color("success")
	local added = 0
	for i = 1, #list do
		local q = list[i]
		local listed = false
		for j = 1, objectives and #objectives or 0 do
			if objectives[j].q == q then listed = true break end
		end
		if not listed and Q.HandsOver(q, itemID) and C.IsOnQuest(q) then
			local name, nc = Q.TooltipQuestName(q)
			local ready = C.IsQuestReadyForTurnIn and C.IsQuestReadyForTurnIn(q)
			addLine(tt, name .. ":", ready and L["Turn in"] or L["In your quest log"], nc, ready and ok or dim)
			added = added + 1
		end
	end
	return added
end

ns.On("STEP_CHANGED", function() ahead = nil end)
ns.On("GUIDE_CHANGED", function() ahead = nil end)
ns.On("QUESTDB_UPDATED", function() ahead = nil end)
-- An item's quests (Q.ItemQuests) are in a few frames after it is first
-- asked: an item tooltip shown before then gets its lines now.
ns.On("QUESTDB_ITEM_QUESTS", function()
	local H = ns.Hooks
	if not (H and H.HoveredItem and H.RefreshItem) then return end
	local _, id = H.HoveredItem()
	if id then H.RefreshItem(id) end
end)

-- An NPC's own quests (qol.questTooltipsNpc): the ready quests it takes,
-- "<Quest>: Turn in", then the quests it has for this character now, "Starts
-- a quest: <Quest>" as on an item that starts one.
local function addNpcQuestLines(tt, npcID)
	if not ns.Get("qol.questTooltipsNpc") then return 0 end
	local qc, ok = Q.Color("quest"), Q.Color("success")
	local added = 0
	local taken = Q.TurnInsAt(npcID)
	for i = 1, taken and #taken or 0 do
		local e = taken[i]
		if e.ready then
			local name, nc = Q.TooltipQuestName(e.q, e.title)
			addLine(tt, name .. ":", L["Turn in"], nc, ok)
			added = added + 1
		end
	end
	local given = Q.AvailableFrom(npcID)
	for i = 1, given and #given or 0 do
		local q = given[i]
		local name, nc = Q.TooltipQuestName(q)
		addLine(tt, L["Starts a quest"] .. ":", name, qc, nc)
		added = added + 1
	end
	return added
end

-- Public so other tooltip paths (and tests) can ask for the same lines.
function Q.AddUnitLines(tt, npcID)
	if not (npcID and tooltipsOn()) then return 0 end
	return addObjectiveLines(tt, Q.ObjectivesForNpc(npcID), 1, npcID) + addObjectiveLines(tt, Q.ObjectivesForTalk(npcID), 5, npcID)
		+ addNpcQuestLines(tt, npcID)
end

function Q.AddItemLines(tt, itemID)
	if not (itemID and tooltipsOn()) then return 0 end
	local objectives = Q.ObjectivesForItem(itemID)
	return addObjectiveLines(tt, objectives, 2, itemID) + addHandedLines(tt, itemID, objectives)
		+ addAheadLines(tt, itemID) + addStartLines(tt, itemID)
end

function Q.AddObjectLines(tt, objectID, name)
	if not tooltipsOn() then return 0 end
	local list = objectID and Q.ObjectivesForObject(objectID)
	if not list and name then list = Q.ObjectivesForObjectName(name) end
	return addObjectiveLines(tt, list, 3, objectID, name)
end

-- The client's own quest rows. On a mob or object of a quest in the log the
-- client names the quest itself: a title row, then its objectives. With
-- Polestar's lines under them every objective reads twice. With
-- qol.questTooltipsReplace the client's rows for a quest Polestar's lines name
-- there are left out (Hooks.QuestRows), by the title row's quest id (Forever's
-- title rows carry it). The rows of a quest Polestar does not name stay, and
-- in a group all of them: they carry the party's progress.
--
-- Polestar's own line follows in the post-call for the same unit or object,
-- found the same way (Hooks gives both the unit UnitLines gets), from the
-- same index, so a row is never left out without its line.
local hidingRows = false -- the rows under the title last seen are left out too
local rowsOf -- the tooltip data that title belongs to

local function hideQuestRow(_, kind, id, name, row, rowType, data)
	-- Another tooltip: its rows start afresh, whatever the last one's title did.
	if data ~= rowsOf then rowsOf, hidingRows = data, false end
	if not (tooltipsOn() and ns.Get("qol.questTooltipsReplace")) or (IsInGroup and IsInGroup()) then
		hidingRows = false
		return false
	end
	if rowType ~= "QuestTitle" then return hidingRows end
	hidingRows = false
	local list
	if kind == "unit" then
		list = Q.ObjectivesForNpc(id)
	else
		list = id and Q.ObjectivesForObject(id)
		if not list and name then list = Q.ObjectivesForObjectName(name) end
	end
	if not list then return false end
	local quest = row.id
	if ns.Compat.IsSecret(quest) or type(quest) ~= "number" then return false end
	for i = 1, #list do
		if list[i].q == quest then
			hidingRows = true
			break
		end
	end
	return hidingRows
end

local OWNER = "quests"

local function onUnit(tt, unit)
	if tooltipsOn() then Q.AddUnitLines(tt, ns.Compat.GetNpcID(unit)) end
end

local function onItem(tt, _, itemID)
	if tooltipsOn() then Q.AddItemLines(tt, itemID) end
end

local function onObject(tt, objectID, name)
	if tooltipsOn() then Q.AddObjectLines(tt, objectID, name) end
end

-- Registered only while the module runs, so an idle Quests costs no hook.
local hooked = false
local function refreshHooks()
	local H = ns.Hooks
	if not H then return end
	local want = tooltipsOn() and true or false
	if want == hooked then return end
	hooked = want
	H.UnitLines(OWNER, want and onUnit or nil)
	H.ItemLines(OWNER, want and onItem or nil)
	if H.ObjectLines then H.ObjectLines(OWNER, want and onObject or nil) end
	if H.QuestRows then H.QuestRows(OWNER, want and hideQuestRow or nil) end
end

---------------------------------------------------------------------------
-- Nameplate icons
---------------------------------------------------------------------------

local plateUnits = {} -- unit token -> npc id read when the plate appeared (or false)
local icons = {} -- unit token -> icon frame
local pool = {}
local platesRegistered = false

local function platesOn()
	return Q.IsRunning() and ns.Get("qol.nameplateIcons")
end

-- -> needed, the open objective the icon shows: a kill before a loot, as the
-- sword says more than the bag when the mob counts for both.
local function needsKill(npcID)
	local list = npcID and Q.ObjectivesForNpc(npcID)
	if not list then return false end
	local first
	for i = 1, #list do
		local o = list[i]
		if not o.done and not o.entry.ready then
			if o.kind == 1 then return true, o end
			first = first or o
		end
	end
	if first then return true, first end
	return false
end

-- The task's glyph and its tint (qol.nameplateIcons): a sword for a mob to
-- kill, a bag for one that drops a quest item, as the guide's steps draw them,
-- with a dark rim so they read on bright ground (plate-*, tools/media/ui.js).
-- Always Polestar's own icons: nothing is read from another addon's folder.
local TASK_ICON = { [1] = { "plate-kill", "danger" }, [2] = { "plate-collect", "quest" } }

-- What a plate shows (qol.nameplateShow): the icon and the progress, one of them.
local SHOWS = { both = true, icon = true, count = true }
local function plateShows()
	local s = ns.Get("qol.nameplateShow")
	return SHOWS[s] and s or "both"
end

-- The counts of the objectives the mob is still needed for, by quest:
-- "3/10", or "3/10 · 1/8" when it counts for two. Nil when none has a
-- count to show (a single kill or item: the icon says it all).
local COUNT_SEP = " \194\183 "
local function byQuest(a, b)
	if a.q ~= b.q then return a.q < b.q end
	return a.id < b.id
end

local function countText(npcID)
	local list = npcID and Q.ObjectivesForNpc(npcID)
	if not list then return nil end
	local open
	for i = 1, #list do
		local o = list[i]
		if not o.done and not o.entry.ready and (o.max or 0) > 1 then
			open = open or {}
			open[#open + 1] = o
		end
	end
	if not open then return nil end
	table.sort(open, byQuest)
	for i = 1, #open do open[i] = Q.ProgressText(open[i]) end
	return table.concat(open, COUNT_SEP)
end

local function plateFor(unit)
	if not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return nil end
	local ok, plate = pcall(C_NamePlate.GetNamePlateForUnit, unit)
	if ok and type(plate) == "table" then return plate end
	return nil
end

-- Where the icon goes. Replacement nameplate addons hide or restyle Blizzard's
-- plate and draw their own health bar, so the icon looks for the plate the
-- player actually sees: a known addon's per-unit frame, then any shown child
-- of the base plate that holds a status bar, then Blizzard's own health bar,
-- then the base plate itself. Every access is guarded; a failure falls back
-- to the base plate.
local ICON_SIZE, ICON_MIN, ICON_MAX = 16, 14, 20
local ICON_GAP = 3 -- px between the icon and the end of the bar (or the name below it)
local ICON_LIFT = 5 -- frame levels above the frame the icon sits on
local COUNT_GAP = 2 -- px between the progress and the icon
local isIcon = setmetatable({}, { __mode = "k" })

-- Which side of the health bar the icon and its count sit on
-- (qol.nameplateIconSide): left (the default), right, or above the name.
-- Another addon's quest icon often takes the left end of the bar (#995).
local SIDES = { left = true, right = true, above = true }
local function iconSide()
	local s = ns.Get("qol.nameplateIconSide")
	return SIDES[s] and s or "left"
end

-- Walk `frame` and its children to depth `d`, looking for a visible FontString
-- (other than our own icon frames) whose text matches an "N/M" objective count.
-- Returns true if one is found. Used to suppress our count when another addon
-- (e.g. EllesmereUINameplates classText) is already showing it.
local function hasExternalCount(frame, d)
	if not frame or d == 0 then return false end
	local ok, found = pcall(function()
		local regions = { frame:GetRegions() }
		for _, r in ipairs(regions) do
			if not isIcon[r] and type(r.IsObjectType) == "function"
					and r:IsObjectType("FontString") and r:IsShown() then
				local t = r:GetText()
				if type(t) == "string" and t:match("^%s*%d+/%d+") then return true end
			end
		end
		return false
	end)
	if ok and found then return true end
	local ok2, kids = pcall(function() return { frame:GetChildren() } end)
	if ok2 then
		for _, child in ipairs(kids) do
			if not isIcon[child] and hasExternalCount(child, d - 1) then return true end
		end
	end
	return false
end

-- Shown and readable: forbidden frames (protected plates) are skipped.
local function shown(f)
	if type(f) ~= "table" or type(f.IsShown) ~= "function" then return false end
	if f.IsForbidden and f:IsForbidden() then return false end
	return f:IsShown() and true or false
end

-- EllesmereUI Nameplates keeps a per-unit frame in
-- EllesmereNameplates_NS.plates (enemies) and .friendlyPlates, parented to
-- the base plate, with its bar in .health; Blizzard's UnitFrame stays on the
-- base plate at alpha 0.
local EUI_LISTS = { "plates", "friendlyPlates" }

-- host: the addon's frame for this unit; bar: its health bar (or nil).
local function knownPlate(plate, unit)
	local eui = _G.EllesmereNameplates_NS
	if type(eui) == "table" then
		for i = 1, #EUI_LISTS do
			local list = eui[EUI_LISTS[i]]
			local p = type(list) == "table" and list[unit]
			if type(p) == "table" and p.nameplate == plate and shown(p) then return p, p.health end
		end
	end
	local uf = plate.unitFrame -- Plater (.healthBar), ElvUI and other oUF plates (.Health)
	if uf ~= plate.UnitFrame and shown(uf) then return uf, uf.healthBar or uf.Health end
	local kui = plate.kui -- KuiNameplates
	if shown(kui) then return kui, kui.HealthBar end
	local tp = plate.TPFrame -- Threat Plates
	if shown(tp) then return tp, type(tp.visual) == "table" and tp.visual.healthbar or nil end
	return nil
end

-- The widest shown StatusBar at or up to two levels under `f`.
local function statusBarIn(f, depth)
	if f:IsObjectType("StatusBar") then return f end
	if depth == 0 then return nil end
	local best, bestW
	local kids = { f:GetChildren() }
	for i = 1, #kids do
		local k = kids[i]
		if not isIcon[k] and shown(k) then
			local bar = statusBarIn(k, depth - 1)
			local w = bar and bar:GetWidth() * bar:GetHeight()
			if bar and (not best or w > bestW) then best, bestW = bar, w end
		end
	end
	return best
end

-- Any other nameplate addon: the shown child of the base plate (not
-- Blizzard's UnitFrame) holding the largest status bar.
local function genericPlate(plate)
	local host, bar, area
	local kids = { plate:GetChildren() }
	for i = 1, #kids do
		local k = kids[i]
		if k ~= plate.UnitFrame and not isIcon[k] and shown(k) then
			local b = statusBarIn(k, 2)
			local a = b and b:GetWidth() * b:GetHeight()
			if b and (not host or a > area) then host, bar, area = k, b, a end
		end
	end
	return host, bar
end

-- Blizzard's UnitFrame while it is on the plate and not faded out.
local function blizzardPlate(plate)
	local uf = plate.UnitFrame
	if not (shown(uf) and uf:GetParent() == plate and uf:GetAlpha() > 0.01) then return nil end
	return uf, shown(uf.healthBar) and uf.healthBar or nil
end

-- owner (icon parent), ref (frame the icon must sit above), bar, above (what
-- the icon sits on when there is no bar), replaced (a replacement plate found),
-- name (the unit's name text over the bar, if shown), level (Blizzard's level
-- badge right of the bar, if shown).
local function locate(plate, unit)
	local host, bar = knownPlate(plate, unit)
	if not host then host, bar = genericPlate(plate) end
	if host then
		-- Parented to the replacement frame: it follows that frame's alpha and
		-- scale (non-target fading, target scaling) and hides with it.
		if not shown(bar) then bar = nil end
		local name = shown(host.name) and host.name or nil
		return host, bar or host, bar, not bar and name or host, true, name, nil
	end
	local uf
	uf, bar = blizzardPlate(plate)
	if uf then
		local name = shown(uf.name) and uf.name or nil
		local level = shown(uf.PlayerLevelDiffFrame) and uf.PlayerLevelDiffFrame or shown(uf.LevelFrame) and uf.LevelFrame or nil
		return plate, bar or uf, bar, not bar and name or plate, false, name, level
	end
	return plate, plate, nil, plate, false, nil, nil
end

-- The progress goes on the far side of the icon from the bar: left of it
-- when the icon is left of the bar, right of it otherwise.
-- With the icon off (qol.nameplateShow "count") the progress takes its place.
local function placeCount(f, side)
	f.count:ClearAllPoints()
	if plateShows() == "count" then
		if side == "left" then
			f.count:SetPoint("RIGHT", f, "RIGHT", 0, 0)
		elseif side == "above" then
			f.count:SetPoint("BOTTOM", f, "BOTTOM", 0, 0)
		else
			f.count:SetPoint("LEFT", f, "LEFT", 0, 0)
		end
	elseif side == "left" then
		f.count:SetPoint("RIGHT", f, "LEFT", -COUNT_GAP, 0)
	else
		f.count:SetPoint("LEFT", f, "RIGHT", COUNT_GAP, 0)
	end
end

-- Anchors `f` to what the player sees on `plate`. Returns ok, replaced.
local function place(f, plate, unit)
	local found, owner, ref, bar, above, replaced, name, level = pcall(locate, plate, unit)
	if not found then owner, ref, bar, above, replaced, name, level = plate, plate, nil, plate, false, nil, nil end
	local side = iconSide()
	local ok = pcall(function()
		f:SetParent(owner)
		f:ClearAllPoints()
		if bar then
			local s = math.floor(bar:GetHeight() + 0.5)
			if s < ICON_MIN then s = ICON_MIN elseif s > ICON_MAX then s = ICON_MAX end
			f:SetSize(s, s)
			if side == "right" then
				f:SetPoint("LEFT", level or bar, "RIGHT", ICON_GAP, 0)
			elseif side == "above" then
				f:SetPoint("BOTTOM", name or bar, "TOP", 0, ICON_GAP)
			else
				f:SetPoint("RIGHT", bar, "LEFT", -ICON_GAP, 0)
			end
		else
			f:SetSize(ICON_SIZE, ICON_SIZE)
			f:SetPoint("BOTTOM", above, "TOP", 0, above == plate and -2 or 2)
		end
		f:SetFrameStrata(ref:GetFrameStrata())
		f:SetFrameLevel(ref:GetFrameLevel() + ICON_LIFT)
	end)
	placeCount(f, side)
	f._hasBar = bar ~= nil
	f._countChecked = nil
	if ok or owner == plate then return ok, ok and replaced end
	ok = pcall(function()
		f:SetParent(plate)
		f:ClearAllPoints()
		f:SetSize(ICON_SIZE, ICON_SIZE)
		f:SetPoint("BOTTOM", plate, "TOP", 0, -2)
	end)
	f._hasBar = false
	f._countChecked = nil
	return ok, false
end

local function acquire(plate, unit)
	local f = pool[#pool]
	if f then
		pool[#pool] = nil
	else
		f = CreateFrame("Frame")
		f.tex = f:CreateTexture(nil, "OVERLAY")
		f.tex:SetAllPoints(f)
		-- The progress, left of the icon: a region of our own frame, so it
		-- follows the plate's fading and scaling with the icon.
		local fs = f:CreateFontString(nil, "OVERLAY")
		local T = ns.Theme
		if T and T.Font then
			T.Font(fs, "small")
			T.SetOutline(fs, true)
		else
			fs:SetFontObject("GameFontHighlightSmall")
		end
		fs:SetWordWrap(false)
		f.count = fs
		isIcon[f] = true
	end
	local ok, replaced = place(f, plate, unit)
	if not ok then
		f:Hide()
		pool[#pool + 1] = f
		return nil
	end
	return f, replaced
end

local function release(unit)
	local f = icons[unit]
	if not f then return end
	icons[unit] = nil
	f:Hide()
	f:ClearAllPoints()
	f:SetParent(nil)
	pool[#pool + 1] = f
end

-- While Polestar is hidden the plates are still tracked but carry no icon:
-- POLESTAR_HIDDEN puts the icons back on the plates shown then.
local function updatePlate(unit)
	local npc = plateUnits[unit]
	local need, o = false, nil
	if npc and platesOn() and not ns.Hidden() then need, o = needsKill(npc) end
	if not need then
		release(unit)
		return
	end
	local f = icons[unit]
	if not f then
		local plate = plateFor(unit)
		if not plate then return end
		local replaced
		f, replaced = acquire(plate, unit)
		if not f then return end
		icons[unit] = f
		-- Replacement plates are often built in the same event after this
		-- handler, or a frame later: look again once on the next frame.
		if not replaced and C_Timer and C_Timer.After then
			ns.After(0, function()
				if icons[unit] ~= f then return end
				local now = plateFor(unit)
				if now then place(f, now, unit) end
			end)
		end
	end
	-- Every objective on a nameplate is a mob to kill or loot: its task's glyph.
	local shows = plateShows()
	local T = ns.Theme
	if shows == "count" then
		f.tex:Hide()
	elseif T and T.Media and T.Color then
		local look = TASK_ICON[o.kind] or TASK_ICON[1]
		f.tex:SetTexture(T.Media(look[1]))
		f.tex:SetVertexColor(T.Color(look[2]))
		f.tex:Show()
	else
		f.tex:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_8")
		f.tex:SetVertexColor(1, 1, 1, 1)
		f.tex:Show()
	end
	-- Show our count left of the bar only when no other addon is already showing
	-- an "N/M" FontString on the plate (e.g. EllesmereUINameplates classText).
	-- Walk plate + children to depth 3; skip our own frames via isIcon.
	-- Also skip when icon is in the no-bar fallback (sits near the name).
	local plate = f._hasBar and plateFor(unit) or nil
	local text = shows ~= "icon" and plate and not hasExternalCount(plate, 3) and countText(npc) or nil
	-- Progress only, and none to show (a single kill or item): nothing on the plate.
	if shows == "count" and not text then
		release(unit)
		return
	end
	if text then
		local tc = Q.Color("text")
		f.count:SetTextColor(tc.r, tc.g, tc.b, tc.a or 1)
		f.count:SetText(text)
		f.count:Show()
	else
		f.count:SetText("")
		f.count:Hide()
	end
	-- EllesmereUI (and others) may build their count FontString after this handler.
	-- Re-run once on the next frame so the walk sees it.
	if not f._countChecked and C_Timer and C_Timer.After then
		f._countChecked = true
		ns.After(0, function()
			if icons[unit] == f then updatePlate(unit) end
		end)
	end
	f:Show()
end

local function onPlateAdded(_, unit)
	if type(unit) ~= "string" then return end
	plateUnits[unit] = ns.Compat.GetNpcID(unit) or false
	updatePlate(unit)
end

local function onPlateRemoved(_, unit)
	if type(unit) ~= "string" then return end
	plateUnits[unit] = nil
	release(unit)
end

local function refreshPlates()
	local on = platesOn()
	if on and not platesRegistered then
		platesRegistered = ns.RegisterEvent("NAME_PLATE_UNIT_ADDED", onPlateAdded)
		ns.RegisterEvent("NAME_PLATE_UNIT_REMOVED", onPlateRemoved)
	elseif not on and platesRegistered then
		ns.UnregisterEvent("NAME_PLATE_UNIT_ADDED", onPlateAdded)
		ns.UnregisterEvent("NAME_PLATE_UNIT_REMOVED", onPlateRemoved)
		platesRegistered = false
		for unit in pairs(plateUnits) do plateUnits[unit] = nil end
	end
	for unit in pairs(icons) do
		if not plateUnits[unit] then release(unit) end
	end
	for unit in pairs(plateUnits) do updatePlate(unit) end
end

-- Units currently showing a quest icon (tests, debugging).
function Q.NameplateIcons()
	local out = {}
	for unit, f in pairs(icons) do
		if f:IsShown() then out[#out + 1] = unit end
	end
	table.sort(out)
	return out
end

-- The icon frame on a unit's nameplate, or nil (tests, debugging).
function Q.NameplateIcon(unit)
	return icons[unit]
end

-- The progress beside that icon ("3/10"), or nil (tests, debugging).
function Q.NameplateCount(unit)
	local f = icons[unit]
	if not (f and f:IsShown() and f.count:IsShown()) then return nil end
	return f.count:GetText()
end

local function refreshAll()
	refreshHooks()
	refreshPlates()
end

ns.On("QUESTDB_UPDATED", refreshAll)
ns.On("QUESTDB_STARTED", refreshAll)
-- A new side moves the icons already on plates at once.
local function replaceIcons()
	for unit, f in pairs(icons) do
		local plate = plateFor(unit)
		if plate then place(f, plate, unit) end
	end
end

ns.On("SETTING_CHANGED", function(path)
	if path == "qol.nameplateIconSide" or path == "qol.nameplateShow" or path == "qol" or path == "" then replaceIcons() end
	if path == "qol.nameplateShow" then refreshPlates() end
	if path == "qol.nameplateIcons" or path == "qol.questTooltips" or path == "qol.questDB" or path == "qol" or path == "" then refreshAll() end
end)
ns.On("POLESTAR_HIDDEN", refreshPlates)
