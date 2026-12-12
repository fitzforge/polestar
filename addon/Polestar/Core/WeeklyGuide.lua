-- A weekly tab has one live destination. The activities in the guide window
-- are independent of that destination: doing one out of order doesn't move
-- the arrow off the activity the player picked. Keep the tab alive even
-- when the last activity is done, so it can fill again at reset.
local _, ns = ...
local Weekly, L = ns.Weekly, ns.L
local ID = "lookup/weekly/current"
Weekly.GUIDE_ID = ID

local current, route
local function pending(r)
	return r and not r.skipped and not r.done
end

-- Reals are a balance, not a task to finish. Only route to the vendor
-- when asked. With nothing else left the balance is still visible.
local function choose(rows, key)
	local first
	for _, r in ipairs(rows) do
		if pending(r) then
			if key == r.key then return r end
			if r.key ~= "reals" then first = first or r end
		end
	end
	return first
end

local function build(key, restoring)
	local selected = not restoring and choose(Weekly.Rows(), key or Weekly.Focus()) or nil
	local dest = selected and Weekly.Route and Weekly.Route(selected)
	local step = {
		title = dest and dest.title or selected and selected.name or L["This week"],
		goals = { {
			t = "task", text = dest and dest.text or selected and selected.status or L["Open End Game"],
			map = dest and dest.map, x = dest and dest.x, y = dest and dest.y,
			z = dest and dest.z, f = dest and dest.f, npc = dest and dest.npc,
		} },
	}
	return {
		id = ID, pack = "lookup", title = L["Weekly"], kind = "weekly", category = "Lookup",
		author = "Polestar", version = 1, steps = { step },
	}, selected, dest
end

local function matches(a, b)
	if not a or a.title ~= b.title then return false end
	local g, h = a.goals[1], b.goals[1]
	return g.text == h.text and g.map == h.map and g.x == h.x and g.y == h.y
		and g.z == h.z and g.f == h.f and g.npc == h.npc
end

local function update(key, restoring)
	local def, selected, dest = build(key, restoring)
	local old = ns.Guides.Get(ID)
	local changed = not old or not matches(old.steps[1], def.steps[1])
	if changed then
		local ok, err = ns.RegisterGuide(def)
		if not ok then return nil, err end
	end
	current, route = selected, dest
	if not restoring then
		Weekly.SetFocus(current and current.key)
		if changed then ns.Engine.ReloadTab(ID) end
		ns.Fire("WEEKLY_GUIDE_UPDATED")
	end
	return ID
end

function Weekly.Open(key)
	local E = ns.Engine
	if not (ns.IsLoggedIn() and E.OpenTab) then return nil, "login" end
	if not E.TabIds()[ID] and #E.GetTabs() >= E.MAX_TABS then return nil, "tabs" end
	Weekly.Refresh(true)
	local id, err = update(key)
	if not id then return nil, err end
	if not E.OpenTab(ID, true) then return nil, "tabs" end
	ns.Set("ui.shown", true)
	return ID
end

function Weekly.CanSkip()
	return pending(current) and current.key ~= "reals" or false
end

function Weekly.SkipActive()
	if not Weekly.CanSkip() then return nil end
	Weekly.Skip(current.key, true)
	return 1
end

function Weekly.ToggleActive()
	if not Weekly.CanSkip() then return false end
	Weekly.Mark(current.key, true)
	return true
end

function Weekly.GuideModel()
	return { rows = Weekly.Rows(), active = current, route = route, reset = Weekly.ResetText(), covers = { 1 } }
end

-- Register a saved tab before the engine restores the character's open
-- guides. This planner needs no loaded Codex or optional guide pack.
ns.OnInit(function()
	local s = ns.CharState()
	if not ns.Lookup then return end
	if s.guide == ID then update(nil, true); return end
	for _, id in pairs(type(s.tabs) == "table" and s.tabs or {}) do
		if id == ID then update(nil, true); return end
	end
end)

local queued
local function refreshTab()
	local E = ns.Engine
	if queued or not (E.TabIds and E.TabIds()[ID]) then return end
	queued = true
	ns.After(0, function()
		queued = nil
		if E.TabIds()[ID] then update() end
	end)
end
ns.On("WEEKLY_CHANGED", refreshTab)
ns.RegisterEvent("PLAYER_ENTERING_WORLD", refreshTab)
local wasOpen
ns.On("TABS_CHANGED", function(tabs)
	if not wasOpen and not ns.Guides.Get(ID) then return end
	local open = false
	for _, tab in ipairs(tabs or {}) do
		if tab.guideId == ID then open = true; break end
	end
	if open and not wasOpen then refreshTab() end
	wasOpen = open
end)
