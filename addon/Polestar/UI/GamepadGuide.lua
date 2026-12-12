-- Adapted from Ding! by Yendi (@moust4ki), GPL-3.0: https://github.com/moust4ki/DingGuideWoWForever
--
-- The gamepad on the guide window and in the options (docs/ARCHITECTURE.md,
-- "Gamepad"):
-- * Focus mode ("Browse the guide with the gamepad", POLESTAR_FOCUS): the
--   guide window never takes a button from the game while it is merely
--   shown; this binding gives it the gamepad until B. The D-pad picks a line
--   (up from the goals: the navigator's buttons and the tabs), A points the
--   arrow there or uses the quest item on its line, X shows the line's
--   details, LB / RB look at the previous / next step, Y minimizes the window
--   to compact mode, B gives the gamepad back. Out of combat only; a fight
--   ends it. A window that showed on its own (a route choice, the welcome)
--   waits for the same binding before it takes the gamepad.
-- * The Gamepad options page (its rows: the settings' addon,
--   Polestar_Options/UI/GuideOptions.lua): button names, window navigation,
--   hints, and a binding row per Polestar action (a key, a button, or a
--   chord), drawn here (G.BindingRow). No action gets a button or a chord
--   unasked: every combination of LB or RB is the game's own with its
--   gamepad interface on, and the minimap button opens the options there.

local ADDON, ns = ...
local G = ns.Gamepad
local UI = ns.UI
local L = ns.L
local W = ns.Widgets

local function combat() return InCombatLockdown and InCombatLockdown() and true or false end

---------------------------------------------------------------------------
-- Focus mode
---------------------------------------------------------------------------

local F -- the guide window
local focusing = false
local tipped -- the line whose details X opened

local function itemButton()
	local Q = ns.QoL
	local B = Q and Q.Buttons
	return B and B.item or nil
end

-- A goal line the quest item button serves: A uses the item there (the
-- button's secure click, through an override binding: never from
-- Polestar's code). Not with the gamepad interface, which keeps its
-- buttons' bindings (G.Redirect): A clicks that line as on any other.
local function itemRow(w)
	if ns.GamepadUI() then return false end
	local goal = w and w.psGoal
	local b = itemButton()
	if not (goal and b and b:IsShown() and b.itemID) then return false end
	if goal.status == "done" or goal.status == "skipped" then return false end
	return goal.item == b.itemID or goal.t == "use"
end

-- A line whose icon uses its item (a Use row, an item-started accept: UI/RowItems.lua): A clicks that row's own secure
-- button, through the same override binding. `peek`: only whether it would.
local function rowItem(w, peek)
	local RI = UI.RowItems
	return RI and w and RI.PadButton(w, peek) or nil
end

-- A line marked the default answer (the banner's Skip it at a group quest),
-- else the first open goal, else the first goal, else the first line.
local function firstOpen(rows)
	for i, w in ipairs(rows) do
		if w.psDefault then return i end
	end
	for i, w in ipairs(rows) do
		local g = w.psGoal
		if g and g.status ~= "done" and g.status ~= "skipped" then return i end
	end
	for i, w in ipairs(rows) do if w.psGoal then return i end end
	return 1
end

local function leave(w)
	if not w then return end
	local fn = w:GetScript("OnLeave")
	if fn then pcall(fn, w) end
	if tipped == w then tipped = nil end
end

-- X: the line's details, as the mouse's hover shows them; again: gone.
local function details(w)
	if not w then return end
	if tipped == w then return leave(w) end
	leave(tipped)
	local fn = w:GetScript("OnEnter")
	if fn then
		pcall(fn, w)
		tipped = w
	end
end

local function engine() return ns.Engine end

local spec = {
	rows = function() return G.Collect(F) end,
	initial = firstOpen,
	onFocus = function(w)
		if tipped and tipped ~= w then leave(tipped) end
		-- The row's own item, else the quest item button's; a secure button of the window's own (a profession's Open
		-- <Profession>) takes A as the item button does.
		G.Redirect("PAD1", rowItem(w) or (itemRow(w) and "PolestarQuestItemButton") or rawget(w, "psPadRedirect") or nil)
	end,
	actionLabel = function(w)
		if rowItem(w, true) or itemRow(w) then return L["Use the item"] end
		-- A guide kind's region widget names its own (UI/GuideFrameKindCraft.lua).
		local own = rawget(w, "psPadLabel")
		if type(own) == "function" then own = own(w) end
		if own then return own end
		local g = w.psGoal
		if g and g.x and g.map then return L["Point the arrow"] end
		return nil
	end,
	xLabel = function(w)
		if w and rawget(w, "psPadXLabel") then return w.psPadXLabel end
		return w:GetScript("OnEnter") and L["Details"] or nil
	end,
	x = function(w)
		if w and rawget(w, "psPadX") then
			leave(tipped)
			return w.psPadX(w)
		end
		return details(w)
	end,
	-- Y: a profession guide with something set to Buy in its shopping list opens its buy list (UI/AuctionBuys.lua);
	-- else the window goes to compact mode.
	reset = function()
		local GF = UI.GuideFrame
		local AB = UI.AuctionBuys
		if GF and GF.RegionShown and GF.RegionShown("shopping") and AB and AB.Show then
			local m = GF.RegionModel("shopping")
			if m and m.buy and m.buy[1] then
				AB.Show()
				return true
			end
		end
		G.StopFocus()
		ns.Set("ui.compact", true)
		return true
	end,
	resetLabel = function()
		local GF = UI.GuideFrame
		local m = GF and GF.RegionShown and GF.RegionShown("shopping") and GF.RegionModel("shopping")
		if m and m.buy and m.buy[1] then return L["Open list"] end
		return L["Minimize"]
	end,
	prevTab = function() local E = engine(); if E and E.Prev then E.Prev() end end,
	nextTab = function() local E = engine(); if E and E.Next then E.Next() end end,
	tabsLabel = L["Steps"],
	back = function() G.StopFocus() end,
	backLabel = L["Back to the game"],
	close = false,
}

function G.IsFocusing() return focusing end

-- -> true when the guide window now holds the gamepad.
function G.StartFocus()
	if focusing then return true end
	F = rawget(_G, "PolestarGuideFrame")
	if not F then return false end
	if combat() then return false end
	if not G.IsActive() then
		ns.Print(L["Browsing the guide needs the game's gamepad interface (Options, Gamepad, Enable Gamepad UI), or Use with the keyboard and mouse on Polestar's Gamepad page with a gamepad plugged in."])
		return false
	end
	if not F:IsShown() then ns.Set("ui.shown", true) end
	if ns.Get("ui.compact") then ns.Set("ui.compact", false) end
	if not F:IsShown() then return false end
	if not F.psFocusHooked then
		F.psFocusHooked = true
		F:HookScript("OnHide", function() G.StopFocus() end)
	end
	focusing = true
	G.Open(F, spec, true)
	return true
end

function G.StopFocus()
	if not focusing then return end
	focusing = false
	leave(tipped)
	G.Close(F)
end

-- The focus binding: a window that showed on its own and waits takes the
-- gamepad first; else focus mode starts or ends.
function G.ToggleFocus()
	if focusing then
		G.StopFocus()
	elseif not G.TakeWaiting() then
		G.StartFocus()
	end
end

ns.On("TOGGLE_FOCUS", G.ToggleFocus)
ns.On("GAMEPAD_COMBAT", function() G.StopFocus() end)
-- The item button follows the step: A on its line follows it.
ns.On("STEP_UPDATED", function()
	if focusing and G.entry and G.entry.frame == F then spec.onFocus(G.Focused(F)) end
end)

---------------------------------------------------------------------------
-- Binding rows (the options registry's `binding` control): label left, the
-- bound key or buttons as chips right. A (a click) waits for a key, a button
-- or two buttons; Y (a right-click) unbinds what the row shows. A key someone
-- else has asks first: the row says who, and binding again replaces it.
---------------------------------------------------------------------------

local bindingRows = setmetatable({}, { __mode = "k" })
local ARM_SECONDS = 5

local function howTo(row)
	if G.IsActive() then
		local a, y, b = G.ButtonName("PAD1"), G.ButtonName("PAD4"), G.ButtonName("PAD2")
		if row.psChords then
			return string.format(L["%s, then press a button, or hold one and press another. Tap %s to cancel, hold it to bind %s. %s unbinds."], a, b, b, y)
		end
		return string.format(L["%s, then press a button. Tap %s to cancel, hold it to bind %s. %s unbinds."], a, b, b, y)
	end
	return L["Click, then press a key; Escape cancels. Right-click unbinds."]
end

local function refreshRow(row)
	local v = row.Value
	row.psTipLines = { row.psDesc, howTo(row) }
	if row.psWaiting or row.psSay or row.psArmed then
		row.Keys:Hide()
		v:ClearAllPoints()
		v:SetPoint("RIGHT", row, "RIGHT", -12, 0)
		if row.psArmed then
			v:SetText(G.ConflictText(row.psArmed, row.psWho))
			W.Color(v, "danger")
		elseif row.psSay then
			v:SetText(row.psSay)
			W.Color(v, "warning")
		else
			v:SetText(G.IsActive() and L["Press a button…"] or L["Press a key…"])
			W.Color(v, "accent")
		end
		return
	end
	local keys = G.ShownKeys(row.psBinding)
	if #keys > 0 then
		local w = row.Keys:SetKeys(keys[1])
		row.Keys:Show()
		v:ClearAllPoints()
		v:SetPoint("RIGHT", row, "RIGHT", -12 - w - (#keys > 1 and 6 or 0), 0)
		v:SetText(#keys > 1 and string.format(L["+%d"], #keys - 1) or "")
		W.Color(v, "textMuted")
	else
		row.Keys:Hide()
		v:ClearAllPoints()
		v:SetPoint("RIGHT", row, "RIGHT", -12, 0)
		v:SetText(L["Not bound"])
		W.Color(v, "textMuted")
	end
end

local function disarm(row)
	row.psArmed, row.psWho = nil, nil
	row:Refresh()
end

local function bindingClick(row, button)
	if combat() then return end
	if button == "RightButton" then
		if G.IsCapturing() then return G.StopCapture(nil) end
		row.psArmed, row.psWho, row.psSay = nil, nil, nil
		G.Unbind(row.psBinding)
		row:Refresh()
		return
	end
	if row.psArmed then
		local key = row.psArmed
		disarm(row)
		if not G.Bind(row.psBinding, key) then row.psSay = L["The game refused that key."] end
		row:Refresh()
		return
	end
	row.psWaiting, row.psSay = true, nil
	row:Refresh()
	G.Capture({
		chords = row.psChords,
		say = function(text)
			row.psSay = text
			row:Refresh()
		end,
		done = function(key)
			row.psWaiting, row.psSay = nil, nil
			if key then
				local who = G.WhoUses(row.psBinding, key)
				if who then
					row.psArmed, row.psWho = key, who
					local armed = key
					if C_Timer and C_Timer.After then
						ns.After(ARM_SECONDS, function() if row.psArmed == armed then disarm(row) end end)
					end
				elseif not G.Bind(row.psBinding, key) then
					row.psSay = L["The game refused that key."]
				end
			end
			row:Refresh()
			G.UpdateDriver()
		end,
	})
end

-- c = { kind = "binding", action, label, help }
function G.BindingRow(parent, c)
	local row = W.InfoRow(parent, c.label, c.help)
	row.psBinding = c.action
	row.psChords = G.ChordAllowed(c.action)
	ns.Theme.Font(row.Value, "small")
	row.Keys = G.Glyph(row)
	row.Keys:SetPoint("RIGHT", row, "RIGHT", -12, 0)
	row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	row:SetScript("OnClick", ns.Hook("click GamepadGuide row", bindingClick))
	row.Refresh = refreshRow
	bindingRows[row] = true
	row:Refresh()
	return row
end

local function refreshRows()
	for row in pairs(bindingRows) do row:Refresh() end
end
ns.On("GAMEPAD_BINDINGS_CHANGED", refreshRows)
ns.On("GAMEPAD_CHANGED", refreshRows)
ns.RegisterEvent("UPDATE_BINDINGS", refreshRows)
ns.On("SETTING_CHANGED", function(path)
	if path == "gamepad.glyphs" or path == "gamepad" or path == "" then refreshRows() end
end)
