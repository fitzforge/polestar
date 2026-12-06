-- Go to: a small search window to type any place, service or NPC and pick from
-- matches ranked by real travel time (Nav/GoTo.lua). Picking a row sets the
-- arrow as a trip and closes the window.
--
-- Opened by /polestar goto [query], the Go to keybinding (POLESTAR_GOTO),
-- the Nearby services menu, the guide window menu, the minimap button menu,
-- UI.ShowGoTo(query) and SHOW_GOTO.
--
-- Keyboard-first: opens with focus in the search box; typing searches after a
-- short debounce; Up/Down move the selection; Enter sets the arrow to the
-- selected match; Escape closes. Built on first use; colours are Theme tokens.

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L

local floor, max, min, format = math.floor, math.max, math.min, string.format

local GT = {}
UI.GoTo = GT

local WIDTH = 420
local PAD = 20
local HEAD_H = 52
local ROW_H = 38
local ROW_GAP = 4
local MAX_ROWS = 8
local FOOT_H = 34
local DEBOUNCE = 0.15

local F
local results = {}
local selected = 1
local pending

local function reasonText(reason)
	if reason == "combat" then return L["The Codex loads when combat ends."] end
	if reason == "missing" then return L["Polestar_Codex is not installed: showing towns and travel hubs only."] end
	if reason == "disabled" then return L["Polestar_Codex is disabled: showing towns and travel hubs only."] end
	if reason == "empty" then return L["Could not read Polestar_Codex: showing towns and travel hubs only."] end
	return nil
end

local function paintSelection()
	if not F then return end
	local ar, ag, ab = Theme.Accent()
	for i = 1, #F.rows do
		local r = F.rows[i]
		if r:IsShown() then
			local on = i == selected
			if on then
				r.Sel:SetColorTexture(ar, ag, ab, 0.16)
				r.Sel:Show()
				W.Color(r.Time, "accent")
			else
				r.Sel:Hide()
				W.Color(r.Time, "textDim")
			end
		end
	end
end

local function pick(index)
	local item = results[index or selected]
	if not item then return false end
	local GoTo = ns.GoTo
	if not (GoTo and GoTo.Go) then return false end
	if F then F:Hide() end
	return GoTo.Go(item)
end

local function makeRow(i)
	local r = F.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, F.List.Child)
	r:SetHeight(ROW_H)
	r:SetWidth(WIDTH - PAD * 2)
	r:EnableMouse(true)

	r.Sel = r:CreateTexture(nil, "BACKGROUND")
	r.Sel:SetAllPoints(r)
	r.Sel:Hide()

	r.Hover = r:CreateTexture(nil, "HIGHLIGHT")
	r.Hover:SetAllPoints(r)
	local hr, hg, hb = Theme.Color("ink")
	r.Hover:SetColorTexture(hr, hg, hb, 0.06)

	r.Icon = r:CreateTexture(nil, "ARTWORK")
	r.Icon:SetSize(16, 16)
	r.Icon:SetPoint("LEFT", r, "LEFT", 8, 0)
	W.Color(r.Icon, "accent")

	r.Time = W.Text(r, "label", "textDim")
	r.Time:SetPoint("RIGHT", r, "RIGHT", -10, 0)
	r.Time:SetJustifyH("RIGHT")
	r.Time:SetWordWrap(false)

	r.Name = W.Text(r, "label", "text")
	r.Name:SetPoint("TOPLEFT", r.Icon, "TOPRIGHT", 10, 7)
	r.Name:SetPoint("RIGHT", r.Time, "LEFT", -10, 0)
	r.Name:SetJustifyH("LEFT")
	r.Name:SetWordWrap(false)

	r.Sub = W.Text(r, "note", "textDim")
	r.Sub:SetPoint("TOPLEFT", r.Name, "BOTTOMLEFT", 0, -2)
	r.Sub:SetPoint("RIGHT", r.Time, "LEFT", -10, 0)
	r.Sub:SetJustifyH("LEFT")
	r.Sub:SetWordWrap(false)

	r:SetScript("OnClick", function(self) pick(self.psIndex) end)
	r:SetScript("OnEnter", function(self)
		selected = self.psIndex or selected
		paintSelection()
		local it = results[self.psIndex]
		if not it then return end
		local lines = {}
		if it.subtitle and it.subtitle ~= "" then lines[#lines + 1] = it.subtitle end
		if it.map and it.x and it.y then
			local zn = ns.Compat and ns.Compat.GetMapName and ns.Compat.GetMapName(it.map)
			if zn then
				lines[#lines + 1] = format(L["%s %d, %d"], zn, floor(it.x + 0.5), floor(it.y + 0.5))
			end
		end
		local t = ns.GoTo and ns.GoTo.FormatTime and ns.GoTo.FormatTime(it.seconds)
		if t then
			lines[#lines + 1] = it.via == "hearth"
				and format(L["Travel time: %s (uses Hearthstone)"], t)
				or format(L["Travel time: %s"], t)
		end
		lines[#lines + 1] = { L["Click to set the arrow"], Theme.Accent() }
		W.Tooltip(self, "ANCHOR_RIGHT", it.name, lines)
	end)
	r:SetScript("OnLeave", function(self) W.HideTooltip(self) end)

	F.rows[i] = r
	return r
end

local function layoutHeight(bodyH)
	local foot = F.Back:IsShown() or (F.Status:GetText() and F.Status:GetText() ~= "")
	local total = HEAD_H + 12 + 30 + 10 + bodyH + (foot and (FOOT_H + 8) or PAD)
	F:SetHeight(total)
end

local function refresh()
	if not F then return end
	local text = (F.Box:GetText() or ""):match("^%s*(.-)%s*$")
	local onTrip = ns.Nav and ns.Nav.Trip and ns.Nav.Trip() ~= nil
	F.Back:SetShown(onTrip)

	if text == "" then
		results = {}
		selected = 1
		for i = 1, #F.rows do F.rows[i]:Hide() end
		F.List:Hide()
		F.Empty:SetText(L["Type a service (inn, mailbox, auction house, weapon trainer), a town, a landmark or an NPC's name."])
		F.Empty:Show()
		F.Status:SetText("")
		layoutHeight(max(44, F.Empty:GetStringHeight() + 8))
		return
	end

	local GoTo = ns.GoTo
	local list, why
	if GoTo and GoTo.Search then list, why = GoTo.Search(text) end
	results = list or {}
	selected = 1

	local n = #results
	if n == 0 then
		for i = 1, #F.rows do F.rows[i]:Hide() end
		F.List:Hide()
		F.Empty:SetText(reasonText(why) or format(L["No places found for \"%s\"."], text))
		F.Empty:Show()
		F.Status:SetText("")
		layoutHeight(max(40, F.Empty:GetStringHeight() + 8))
		return
	end

	F.Empty:Hide()
	F.List:Show()

	local contentH = n * ROW_H + max(0, n - 1) * ROW_GAP
	local viewRows = min(n, MAX_ROWS)
	local viewH = viewRows * ROW_H + max(0, viewRows - 1) * ROW_GAP
	F.List:SetHeight(viewH)
	F.List.Child:SetHeight(contentH)

	for i = 1, n do
		local it = results[i]
		local r = makeRow(i)
		r.psIndex = i
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", F.List.Child, "TOPLEFT", 0, -((i - 1) * (ROW_H + ROW_GAP)))
		r.Icon:SetTexture(Theme.Media(it.icon or "icon-goto"))
		r.Name:SetText(it.name or "")
		r.Sub:SetText(it.subtitle or "")
		local time = GoTo.FormatTime and GoTo.FormatTime(it.seconds)
		if time and it.via == "hearth" then
			r.Time:SetText(format(L["Hearth \194\183 %s"], time))
		else
			r.Time:SetText(time or "\226\128\148")
		end
		r:Show()
	end
	for i = n + 1, #F.rows do F.rows[i]:Hide() end

	if F.List.UpdateScroll then F.List:UpdateScroll() end
	paintSelection()

	local note = reasonText(why)
	if note then
		F.Status:SetText(note)
	elseif n == 1 then
		F.Status:SetText(L["1 place · ranked by travel time"])
	else
		F.Status:SetText(format(L["%d places · ranked by travel time"], n))
	end
	layoutHeight(viewH)
end

local function scheduleRefresh(immediate)
	if pending then
		pending:Cancel()
		pending = nil
	end
	if immediate then
		refresh()
		return
	end
	if C_Timer and C_Timer.NewTimer then
		pending = C_Timer.NewTimer(DEBOUNCE, function()
			pending = nil
			refresh()
		end)
	else
		refresh()
	end
end

local function moveSelection(delta)
	if #results == 0 then return end
	selected = selected + delta
	if selected < 1 then selected = #results
	elseif selected > #results then selected = 1 end
	paintSelection()
end

local function build()
	F = CreateFrame("Frame", "PolestarGoTo", ns.UIParent)
	F:SetFrameStrata("DIALOG")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	F:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
	F:Hide()
	Theme.Skin(F, "window")

	local head = CreateFrame("Frame", nil, F)
	head:SetPoint("TOPLEFT", F, "TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -1)
	head:SetHeight(HEAD_H)
	ns.DragWindow(head, F)
	F.Head = head
	F.Band = Theme.Band(head, "BACKGROUND", -5)
	F.Band:SetAllPoints(head)
	F.Band:SetTexCoord(Theme.BandCoords(WIDTH - 2, HEAD_H))
	W.Haze(head, { width = WIDTH * 0.9, height = HEAD_H })
	W.Rim(F, { width = WIDTH * 0.7 })

	F.Close = W.IconButton(head, "close", 28, L["Close"], function() F:Hide() end, 14)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -12, -12)
	W.FrameClose(F, F.Close)

	F.Icon = head:CreateTexture(nil, "ARTWORK")
	F.Icon:SetTexture(Theme.Media("icon-goto"))
	F.Icon:SetSize(18, 18)
	F.Icon:SetPoint("LEFT", head, "LEFT", PAD, 0)
	W.Color(F.Icon, "accent")

	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("LEFT", F.Icon, "RIGHT", 10, 0)
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Title:SetJustifyH("LEFT")
	F.Title:SetWordWrap(false)
	F.Title:SetText(L["Go to"])

	local box = W.SearchBox(F, L["Search a place, service or NPC..."], function(_, typing)
		scheduleRefresh(not typing)
	end)
	F.Box = box
	box:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 12))
	box:SetWidth(WIDTH - PAD * 2)
	box:SetScript("OnEnterPressed", function()
		if pending then
			pending:Cancel()
			pending = nil
			refresh()
		end
		pick(selected)
	end)
	box:SetScript("OnEscapePressed", function() F:Hide() end)
	box:SetScript("OnKeyDown", function(_, key)
		if key == "DOWN" then
			moveSelection(1)
		elseif key == "UP" then
			moveSelection(-1)
		end
	end)

	F.Empty = W.Text(F, "note", "textDim")
	F.Empty:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 2, -12)
	F.Empty:SetWidth(WIDTH - PAD * 2 - 4)
	F.Empty:SetJustifyH("LEFT")
	F.Empty:SetWordWrap(true)

	F.List = W.Scroll(F)
	F.List:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 0, -10)
	F.List:SetPoint("RIGHT", F, "RIGHT", -PAD, 0)
	F.List.Child:SetWidth(WIDTH - PAD * 2)
	F.List:Hide()

	F.Status = W.Text(F, "note", "textMuted")
	F.Status:SetPoint("BOTTOMLEFT", F, "BOTTOMLEFT", PAD, 12)
	F.Status:SetJustifyH("LEFT")
	F.Status:SetWordWrap(false)

	F.Back = W.Button(F, L["Back to the guide"], function()
		if ns.Nav and ns.Nav.BackToGuide then ns.Nav.BackToGuide() end
		F:Hide()
	end, { ghost = true, height = 24 })
	F.Back:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", -PAD, 8)
	F.Back:Hide()
	F.Status:SetPoint("RIGHT", F.Back, "LEFT", -8, 0)

	F.rows = {}
	F:SetScript("OnShow", function(self) Anim.To(self, "alpha", 0, 1, Anim.FAST, "out") end)
	F:SetScript("OnHide", function()
		if pending then
			pending:Cancel()
			pending = nil
		end
		results = {}
		if ns.GoTo and ns.GoTo.DropResultsCache then ns.GoTo.DropResultsCache() end
	end)
	ns.CloseOnEscape("PolestarGoTo")
	if ns.Gamepad and ns.Gamepad.Register then
		ns.Gamepad.Register(F, { rows = function()
			local out = { box }
			for i = 1, #results do
				if F.rows[i] and F.rows[i]:IsShown() then out[#out + 1] = F.rows[i] end
			end
			if F.Back:IsShown() then out[#out + 1] = F.Back end
			out[#out + 1] = F.Close
			return out
		end })
	end
	if Theme and Theme.OnChanged then Theme.OnChanged(paintSelection) end
end

function UI.ShowGoTo(query)
	if not F then build() end
	if ns.Hidden and ns.Hidden() then ns.SetHidden(false) end
	F:Show()
	F:Raise()
	if query ~= nil then
		F.Box:SetText(query)
	end
	F.Box:SetFocus()
	refresh()
end

function UI.ToggleGoTo()
	if F and F:IsShown() then
		F:Hide()
	else
		UI.ShowGoTo()
	end
end

ns.On("SHOW_GOTO", function(query) UI.ShowGoTo(query) end)
ns.On("TOGGLE_GOTO", function() UI.ToggleGoTo() end)

-- For tests: the window and current results.
function GT.Frame() return F end
function GT.Results() return results end
function GT.Pick(index) return pick(index) end
