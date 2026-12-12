-- Polestar.Dungeons, the run inside: which of the instance's bosses died this
-- run, what a dead boss dropped that a quest still needs or starts, and the
-- instance's quests with their live counts. The dungeon tracker's model
-- (UI/DungeonTracker.lua; docs/DESIGN.md, "The Dungeon Tracker").
--
--   Dungeons.Run.Key() -> key | nil   -- the dungeon or raid the player is inside (a party or raid
--       instance with a page, Dungeons.ForMap), nil outside
--   Dungeons.Run.ViewKey() -> key | nil   -- the active wing, or the instance if it has no wing profiles
--   Dungeons.Run.DetectedWing() -> wing key | nil   -- a confirmed wing in the current run
--   Dungeons.Run.ViewOverride() -> key | nil ; Dungeons.Run.OverrideView(key|nil)   -- a manual view for this run
--   Dungeons.Run.IsDefeated(order) -> boolean   -- the boss's saved kill in the current run
--   Dungeons.Run.Model([now]) -> tracker | nil   -- nil outside, and inside while the log holds no
--       quest for the instance and no loot reminder waits (nothing for a quest here):
--       tracker = { key, name,
--         loot = { { item, itemName, boss, quest, questTitle, how, need, untilAt } },   -- newest first
--         quests = { { id, title, done, objectives = { { text, cur, max, done, boss, pending } } } },
--         use = { { item, quest } } }
--       quests: Dungeons.Quests(key) in the log, and the log's other quests whose objectives
--       name this instance's bosses or the items they drop; objectives from the quest log
--       (its lines, live), each with the boss that serves it (by the page's objective facts,
--       else the Codex quest's). use: the items the held quests' objectives are used with
--       (the Codex's `useItem`) that are in the bags.
--   Dungeons.Run.Killed(boss[, now])   -- a boss died: checks it off and, for each of its `item`
--       ties to a quest in the log that still needs that item (and each `starts` tie to a
--       quest neither done nor held, its item not in the bags), a loot reminder
--   Dungeons.Run.LOOT_SECONDS, Dungeons.Run.LOOT_MAX
--   Dungeons.Run.BackIn(key) -> true | nil   -- the player stepped out of dungeon `key` before the run was
--       over, so its pick-up guide's way in leads back in (#4869: out to repair, after a wipe, waiting for
--       the group). nil inside it, and once the run is over: the last encounter boss of its page down this
--       run, no quest of its page left in the log with objectives open, out for longer than Run.RESUME (an
--       instance left that long has reset, as Maps/Instances.lua counts runs), the instance's run reset
--       ("<name> has been reset.", Maps' run record), another dungeon entered, or another guide opened since
--       (GUIDE_PLACED).
--   Dungeons.Run.RESUME
--   Dungeons.Entered(key) -> bool   -- the character has been inside dungeon `key`: once seen inside
--       (CharState().dungeonsEntered[key], kept for good), or by Maps' run history of its instance. A giver
--       who offers a quest only after a first visit (the Codex's `enterFirst`: Rabine Saturna's A Reliquary
--       of Purity after Dire Maul, #5278) needs it; the pick-up guide goes in once before them.
--
-- A boss dies: ENCOUNTER_END with success, by its `encounter` id; a boss
-- without one: UNIT_DIED of its npc (listened to only inside an instance whose
-- page has such a boss; its GUID is secret where the client keeps unit
-- identity, and then the boss stays unchecked). Never the combat log: Forever
-- closes it to addons (a callback event), and registering it draws the game's
-- "blocked from an action" warning. A reminder goes when the bags hold
-- what the quest needs (BAG_UPDATE, QUEST_LOG_UPDATE), after LOOT_SECONDS, or
-- when the next boss is pulled (ENCOUNTER_START). Kept per character:
-- CharState().dungeonRun = { key, name, entered, dead = { [order] = true }, left, gone, wing, view }.
-- A reload or a corpse run keeps its checks; an instance entered at another time
-- starts over. Fires DUNGEON_RUN_CHANGED(key).

local ADDON, ns = ...
local L = ns.L
local Dungeons = ns.Dungeons

local type, ipairs, pairs, tonumber, max, lower = type, ipairs, pairs, tonumber, math.max, string.lower

local Run = {}
Dungeons.Run = Run

Run.LOOT_SECONDS = 180
Run.LOOT_MAX = 3
Run.RESUME = 3600 -- seconds: an instance left this long has reset on its own (Maps/Instances.lua's RESUME)

local TRACKED = { party = true, raid = true }
local key -- the instance the player is in
local loot = {} -- the reminders, newest first
local visitDead -- kills seen since this visit began, before the copy was necessarily known
local visitWing, arrival
local backKey, backAt, backAnswer

local function C() return ns.Compat end
local function now() return GetTime and GetTime() or 0 end

local function state()
	local cs = ns.CharState()
	local s = cs.dungeonRun
	if type(s) ~= "table" or type(s.dead) ~= "table" then
		s = { dead = {} }
		cs.dungeonRun = s
	end
	return s
end

-- The model is asked for several times a frame (the tracker, the guide
-- window's region, the quest item button): one build a frame until the run
-- changes (rev).
local rev, memoAt, memoRev, memo = 0, nil, nil, nil

local function changed()
	backKey = nil
	rev = rev + 1
	ns.Fire("DUNGEON_RUN_CHANGED", key)
end

function Run.Key() return key end
function Run.DetectedWing() return key and state().wing end
function Run.ViewOverride() return key and state().view end

function Run.HasWings()
	for _, wing in ipairs(Dungeons.Wings(Run.Key()) or {}) do
		if not wing.entranceOnly then return true end
	end
	return false
end

local function knownWing(parent, candidate)
	local wing, owner = Dungeons.Profile(candidate)
	if wing and not wing.entranceOnly and owner == parent then return wing end
end

local function viewFor(parent, s)
	if s.view == parent or knownWing(parent, s.view) then return s.view end
	local detected = knownWing(parent, s.wing) and s.wing
	local selected = knownWing(parent, Dungeons.SelectedWing(parent))
	if selected and (not detected or (selected.base and detected == parent .. "/" .. selected.base)) then return selected.key end
	local wings = Dungeons.Wings(parent)
	if not (wings and wings[1].activity) then return detected or parent end
	return detected
end

function Run.ViewKey()
	local parent = Run.Key()
	return parent and viewFor(parent, state())
end

function Run.OverrideView(view)
	if not key or (view and view ~= key and not knownWing(key, view)) then return end
	local s = state()
	if view == s.view then return end
	s.view = view
	changed()
end

function Run.IsDefeated(order) return key ~= nil and state().dead[order] == true end

local function itemCount(id)
	return tonumber(C().GetItemCount(id)) or 0
end

local function held(id) return C().IsOnQuest(id) and true or false end

-- The page quest's need of item `item` (its objective's count), 1 without one.
local function needOf(q, item)
	for _, o in ipairs(q and q.objectives or {}) do
		if (o.k == "item" or o.type == "item") and o.id == item then return tonumber(o.n or o.count) or 1 end
	end
	return 1
end

local function questOf(id)
	return (key and Dungeons.Quest(key, id)) or (ns.Codex and ns.Codex.Quest and ns.Codex.Quest(id)) or nil
end

local function titleOf(id, q)
	return C().GetQuestTitle(id) or (q and q.title) or ""
end

-- Whether a reminder still stands: the bags short of the need, the quest still
-- open (or, for one that starts a quest, not yet taken), and its time not up.
local function standing(e, t)
	if t >= e.untilAt then return false end
	if itemCount(e.item) >= e.need then return false end
	if e.how == "starts" then return not (held(e.quest) or C().IsQuestCompleted(e.quest)) end
	return held(e.quest) and not C().IsQuestReadyForTurnIn(e.quest)
end

local function prune(t)
	local kept, gone = {}, false
	for _, e in ipairs(loot) do
		if standing(e, t) then kept[#kept + 1] = e else gone = true end
	end
	loot = kept
	return gone
end

local function inferWing(boss)
	if not boss then return false end
	local match
	for _, wing in ipairs(Dungeons.Wings(key) or {}) do
		if wing.activity then
			for _, candidate in ipairs(Dungeons.Bosses(wing.key)) do
				if candidate == boss then
					if match then return false end
					match = wing.key
					break
				end
			end
		end
	end
	if not match or match == visitWing then return false end
	visitWing = match
	state().wing = match
	return true
end

function Run.Killed(boss, t)
	if not (key and boss) or visitDead[boss.order] then return end
	inferWing(boss)
	t = t or now()
	visitDead[boss.order] = true
	state().dead[boss.order] = true
	for _, tie in ipairs(boss.quests or {}) do
		local id, item = tie.id, tie.item
		local q = item and questOf(id)
		local want
		if tie.how == "item" then
			want = held(id) and not C().IsQuestReadyForTurnIn(id) and itemCount(item) < needOf(q, item)
		elseif tie.how == "starts" then
			want = not (held(id) or C().IsQuestCompleted(id)) and itemCount(item) < 1
		end
		if want then
			local e = { item = item, itemName = C().GetItemName(item) or tie.itemName, boss = boss.name, order = boss.order, quest = id,
				questTitle = titleOf(id, q), how = tie.how, need = tie.how == "item" and needOf(q, item) or 1,
				untilAt = t + Run.LOOT_SECONDS }
			table.insert(loot, 1, e)
		end
	end
	while #loot > Run.LOOT_MAX do loot[#loot] = nil end
	if #loot > 0 and ns.After then ns.After(Run.LOOT_SECONDS + 0.5, function() if prune(now()) then changed() end end) end
	changed()
end

---------------------------------------------------------------------------
-- Matching quests and objectives to bosses
---------------------------------------------------------------------------

-- The objective facts of a quest: the page's ({ k, id, n, name }) or the
-- Codex quest's ({ type, id, count, text }), as { k, id, name }.
local function facts(q)
	local out = {}
	for i, o in ipairs(q and q.objectives or {}) do
		out[i] = { k = o.k or o.type, id = o.id, name = o.name or o.text, useItem = o.useItem }
	end
	return out
end

-- The boss serving objective fact f: the one it names (a kill) or the one
-- that drops its item (the boss's ties, else its loot).
local function bossFor(f, bosses)
	if not (f and f.id) then return nil end
	for _, b in ipairs(bosses) do
		if f.k == "kill" and b.npc == f.id then return b end
		if f.k == "item" then
			for _, tie in ipairs(b.quests or {}) do if tie.item == f.id then return b end end
			for _, it in ipairs(b.loot or {}) do if it == f.id then return b end end
		end
	end
	return nil
end

-- The quests in the log for this instance: its page's, then any other whose
-- objectives a boss here serves.
local function heldQuests(view, bosses)
	local out, seen = {}, {}
	for _, q in ipairs(Dungeons.Quests(view)) do
		if not seen[q.id] and held(q.id) then
			seen[q.id] = true
			out[#out + 1] = { id = q.id, q = q }
		end
	end
	local Cx = ns.Codex
	for _, id in ipairs(C().GetLogQuests()) do
		if not seen[id] then
			local rec = Cx and Cx.Quest and Cx.Quest(id)
			for _, f in ipairs(rec and facts(rec) or {}) do
				if bossFor(f, bosses) then
					seen[id] = true
					out[#out + 1] = { id = id, q = rec }
					break
				end
			end
		end
	end
	return out
end

local function pendingFor(reminders, quest, item)
	for _, e in ipairs(reminders) do
		if e.quest == quest and e.item == item then return true end
	end
	return false
end

local function objectives(h, bosses, reminders, fs, visible)
	local lines = C().GetQuestObjectives(h.id) or {}
	local out = {}
	for i, o in ipairs(lines) do
		local label = C().ObjectiveLabel(o.text)
		local index = #fs == #lines and i or nil
		if not index then
			for j, x in ipairs(fs) do
				if x.name and label ~= "" and lower(x.name) == lower(label) then index = j; break end
			end
		end
		if not visible or not index or visible[index] then
			local f = fs[index]
			if label == "" then label = f and f.name or "" end
			local b = bossFor(f, bosses)
			out[#out + 1] = { text = label, cur = o.numFulfilled, max = o.numRequired, done = o.finished,
				boss = b and b.name or nil, pending = (f and f.k == "item" and pendingFor(reminders, h.id, f.id)) or false }
		end
	end
	return out
end

---------------------------------------------------------------------------
-- The model
---------------------------------------------------------------------------

local build
function Run.Model(t)
	if not key then return nil end
	t = t or now()
	if memoAt == t and memoRev == rev and memo ~= nil then return memo or nil end
	local m = build(t)
	memoAt, memoRev, memo = t, rev, m or false
	return m
end

function build(t)
	local view = Run.ViewKey() or key
	local d = Dungeons.Get(view)
	if not d then return nil end
	prune(t)
	local bosses = Dungeons.Bosses(view)
	local reminders = loot
	if view ~= key and #loot > 0 then
		local orders = {}
		for _, boss in ipairs(bosses) do
			if boss.order then orders[boss.order] = true end
		end
		reminders = {}
		for _, e in ipairs(loot) do
			if orders[e.order] then reminders[#reminders + 1] = e end
		end
	end
	local hs = heldQuests(view, bosses)
	if #hs == 0 and #reminders == 0 then return nil end
	local m = { key = key, name = d.name, loot = reminders, quests = {}, use = {} }
	for _, h in ipairs(hs) do
		local done = C().IsQuestReadyForTurnIn(h.id) and true or false
		local fs = facts(h.q)
		local visible = Dungeons.ObjectiveFilter(view, h.id, #fs)
		m.quests[#m.quests + 1] = { id = h.id, title = titleOf(h.id, h.q), done = done,
			objectives = objectives(h, bosses, reminders, fs, visible) }
		if not done then
			for i, f in ipairs(fs) do
				if (not visible or visible[i]) and f.useItem and itemCount(f.useItem) > 0 then
					m.use[#m.use + 1] = { item = f.useItem, quest = h.id }
				end
			end
		end
	end
	return m
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------

local function bossBy(field, value)
	if not (key and value) then return nil end
	for _, b in ipairs(Dungeons.Bosses(key)) do
		if b[field] == value then return b end
	end
	return nil
end

local function onDied(_, guid)
	if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then return end
	local kind, _, _, _, _, id = strsplit("-", guid)
	if kind ~= "Creature" then return end
	local b = bossBy("npc", tonumber(id))
	if b and not b.encounter then Run.Killed(b) end
end

local listening = false
local function listen(on)
	if on == listening then return end
	listening = on
	if on then ns.RegisterEvent("UNIT_DIED", onDied) else ns.UnregisterEvent("UNIT_DIED", onDied) end
end

local function where()
	local inside, kind = C().IsInInstance()
	if not (inside and TRACKED[kind]) then return nil end
	if not Dungeons.IsEnabled() or not Dungeons.Load() then return nil end
	local mapID = C().GetInstanceMapID()
	return Dungeons.ForMap(mapID), mapID
end

local function capturePortal()
	arrival = nil
	if key or not Dungeons.IsEnabled() or C().IsInInstance() then return end
	local map, x, y = C().GetPlayerMapPosition()
	if not map then return end
	local _, _, z = C().GetPlayerUnitPosition()
	arrival = { map = map, x = x, y = y, z = z }
end

local function entranceDistance(point, pos)
	if not (point and pos and pos.map == point.map) then return end
	if pos.z and point.z and math.abs(pos.z - point.z) > 12 then return end
	local c, x, y = C().MapToWorld(pos.map, pos.x, pos.y)
	local target, tx, ty = C().MapToWorld(point.map, point.x, point.y, point.f)
	if not c or c ~= target then return end
	local distance = ((x - tx) ^ 2 + (y - ty) ^ 2) ^ 0.5
	if distance <= 30 then return distance end
end

local function closestEntrance(point, pos)
	if not (point and pos) then return end
	local best = entranceDistance(point, pos)
	for _, door in ipairs(point.doors or {}) do
		local distance = entranceDistance(door, pos)
		if distance and (not best or distance < best) then best = distance end
	end
	return best
end

local function learnLocation(pos)
	local wings = key and Dungeons.Wings(key)
	if not wings or wings[1].entranceOnly then return false end
	local zone, subzone = C().GetZoneText()
	local uiMap = wings[1].uiMap and C_Map and C_Map.GetBestMapForUnit and C().Readable(C_Map.GetBestMapForUnit("player"))
	local match, room, portal, nearest, second
	for _, wing in ipairs(wings) do
		if not (wing.entranceOnly or wing.manualOnly) then
			if uiMap and wing.uiMap == uiMap then match = wing.key; break end
			if wing.subZones and (wing.subZones[subzone] or wing.subZones[zone]) then room = wing.key end
			local distance = pos and not visitWing and wing.entrance and closestEntrance(wing.entrance, pos)
			if distance and (not nearest or distance < nearest) then
				portal, nearest, second = wing.key, distance, nearest
			elseif distance and (not second or distance < second) then
				second = distance
			end
		end
	end
	match = match or room or (portal and (not second or second - nearest >= 6) and portal)
	if not match or match == visitWing then return false end
	visitWing = match
	state().wing = visitWing
	return true
end

local function serverNow() return C().Now() end
local timed = false -- the way back in's end is timed this session (check)

-- The Engine weighs the pick-up guide's way in again (Run.BackIn may have turned).
local function backInChanged()
	local E = ns.Engine
	if E and E.RequestUpdate then E.RequestUpdate() end
end

function Dungeons.Entered(k)
	k = Dungeons.ParentKey(k)
	local cs = ns.CharState()
	if type(cs.dungeonsEntered) == "table" and cs.dungeonsEntered[k] then return true end
	local d = Dungeons.Get(k)
	for _, run in ipairs(d and type(cs.instanceRuns) == "table" and cs.instanceRuns or {}) do
		if type(run) == "table" and run.id == d.map then return true end
	end
	return false
end

local function check(event, _, reloading)
	local was = key
	local mapID
	key, mapID = where()
	if key then
		local pos = arrival
		arrival = nil
		local s = state()
		local St = ns.Maps and ns.Maps.GetInstanceStatus and ns.Maps.GetInstanceStatus()
		local run = St and St.run
		local entered = run and C().Readable(run.id) == mapID and run.entered or nil
		if key ~= was then visitDead, visitWing = {}, nil end
		if s.key ~= key or (entered and s.entered and s.entered ~= entered) or (not entered and s.left and serverNow() - s.left > Run.RESUME) then
			s.key, s.entered, s.dead, s.gone, s.name, s.wing, s.view = key, nil, {}, nil, nil, nil, nil
			loot = {}
		end
		if s.wing and not knownWing(key, s.wing) then s.wing = nil end
		if s.view and s.view ~= key and not knownWing(key, s.view) then s.view = nil end
		if reloading then visitWing = s.wing or visitWing end
		learnLocation(pos)
		if key ~= was or not s.name then
			local client = ns.Maps and ns.Maps.Client
			local name = client and C().Readable((client.GetInstance()))
			if type(name) == "string" and name ~= "" then s.name = name end
		end
		s.entered = entered or s.entered
		s.left = nil
		local cs = ns.CharState()
		if type(cs.dungeonsEntered) ~= "table" then cs.dungeonsEntered = {} end
		cs.dungeonsEntered[key] = true
		local needDeaths = false
		for _, b in ipairs(Dungeons.Bosses(key)) do
			if b.npc and not b.encounter then needDeaths = true; break end
		end
		listen(needDeaths)
	else
		if event == "PLAYER_ENTERING_WORLD" then arrival = nil end
		listen(false)
		loot = {}
		visitDead, visitWing = nil, nil
		-- Stepped out of the run (or out at login): the way back in stands until Run.RESUME after
		-- that, then the guide is told (once a session, besides each time the player steps out).
		local s = ns.CharState().dungeonRun
		if type(s) ~= "table" then s = nil end
		if s and was and s.key == was then s.left = serverNow() end
		local left = s and s.left and Run.RESUME - (serverNow() - s.left)
		if left and left >= 0 and (was or not timed) and ns.After then
			timed = true
			ns.After(left + 1, backInChanged)
		end
	end
	if was ~= key or key then changed() end
end
Run.Check = check

-- Whether the run of dungeon k is over by its record: its instance run reset
-- (Maps/Instances.lua's run record, matched by when it was entered), its last
-- encounter boss down, or no quest of its page left in the log with
-- objectives open.
local function runOver(s, k)
	local runs = s.entered and ns.CharState().instanceRuns
	if type(runs) == "table" then
		for i = #runs, 1, -1 do
			local r = runs[i]
			if type(r) == "table" and r.entered == s.entered then
				if r.reset then return true end
				break
			end
		end
	end
	local view = viewFor(k, s) or k
	local wing = knownWing(k, view)
	local final = wing and wing.final
	local wings = Dungeons.Wings(k)
	local wholeSplit = wings and wings[1].activity and not wing
	local last
	for _, b in ipairs(Dungeons.Bosses(view)) do
		if final then
			if b.npc == final then last = b; break end
		elseif not wholeSplit and not b.role and (not last or (b.order or 0) > (last.order or 0)) then
			last = b
		end
	end
	if last and type(s.dead) == "table" and s.dead[last.order] then return true end
	for _, q in ipairs(Dungeons.Quests(view)) do
		if held(q.id) and not C().IsQuestReadyForTurnIn(q.id) then return false end
	end
	return true
end

function Run.BackIn(k)
	if not k or k == key then return nil end
	local s = ns.CharState().dungeonRun
	if type(s) ~= "table" or s.key ~= k or not s.left or s.gone then return nil end
	if serverNow() - s.left > Run.RESUME then return nil end
	local t = now()
	if backKey == k and backAt == t then return backAnswer end
	backKey, backAt, backAnswer = k, t, (not runOver(s, k)) or nil
	return backAnswer
end

-- Another guide opened (not this dungeon's pick-up guide, rebuilt): the run is
-- no longer the pick-up guide's to lead back to.
ns.On("GUIDE_PLACED", function(guideId)
	local s = ns.CharState().dungeonRun
	if type(s) ~= "table" or not s.key or s.gone then return end
	local Lk = ns.Lookup
	if Lk and Lk.ParseGuideId then
		local kind, ref = Lk.ParseGuideId(guideId)
		if kind == "pickup" and Dungeons.ParentKey(ref) == s.key then return end
	end
	s.gone = true
	backInChanged()
end)

ns.RegisterEvent("PLAYER_ENTERING_WORLD", check)
ns.RegisterEvent("ZONE_CHANGED_NEW_AREA", check)
ns.RegisterEvent("LOADING_SCREEN_ENABLED", capturePortal)
local function moved()
	if learnLocation() then changed() end
end
ns.RegisterEvent("ZONE_CHANGED", moved)
ns.RegisterEvent("ZONE_CHANGED_INDOORS", moved)
ns.On("DUNGEON_WING_SELECTED", function(parent)
	if parent == key and not Run.ViewOverride() then changed() end
end)
ns.On("MODE_CHANGED", check)
ns.On("SETTING_CHANGED", function(path)
	if path == "dungeons.enabled" or path == "" then check() end
end)
ns.On("INSTANCE_DUNGEON_COPY_CHANGED", function(mapID, entered)
	if not key or mapID ~= C().GetInstanceMapID() then return end
	local s = state()
	s.entered, s.dead, s.gone, s.wing, s.view = entered, visitDead, nil, visitWing, nil
	changed()
end)
ns.On("INSTANCE_DUNGEON_RESET", function(name, mapID)
	local s = ns.CharState().dungeonRun
	if key or type(s) ~= "table" or not s.key then return end
	local dungeon = not s.name and Dungeons.Get(s.key)
	if name ~= (s.name or (dungeon and dungeon.name)) and (not mapID or Dungeons.ForMap(mapID) ~= s.key) then return end
	s.entered, s.dead, s.left, s.wing, s.view = nil, {}, nil, nil, nil
	backInChanged()
	changed()
end)
ns.RegisterEvent("ENCOUNTER_START", function(_, encounterID)
	if not key then return end
	local boss = bossBy("encounter", C().Readable(encounterID))
	local foundWing = inferWing(boss)
	local s = state()
	local respawned = boss and s.dead[boss.order] and not visitDead[boss.order]
	if respawned then s.dead = visitDead end
	if respawned or #loot > 0 or foundWing then
		loot = {}
		changed()
	end
end)
ns.RegisterEvent("ENCOUNTER_END", function(_, encounterID, _, _, _, success)
	success = C().Readable(success)
	if not key or success ~= 1 and success ~= true then return end
	local b = bossBy("encounter", C().Readable(encounterID))
	if b then Run.Killed(b) end
end)
local function recount()
	if not key then return end
	prune(now())
	changed()
end
ns.RegisterEvent("BAG_UPDATE_DELAYED", recount)
ns.RegisterEvent("QUEST_LOG_UPDATE", recount)
