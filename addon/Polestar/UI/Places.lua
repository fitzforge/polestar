-- Saved places, Home spot, and multi-stop trip planner window (#5074).
-- Lazy-built on first UI.ShowPlaces() so login memory stays untouched.

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L

local ipairs, format, min, max, ceil = ipairs, string.format, math.min, math.max, math.ceil

local PL = {}
UI.Places = PL

local WIDTH, PAD, HEAD_H, ROW_H, LIST_MAX, TRIP_MAX = 490, 20, 52, 46, 190, 150
local INNER = WIDTH - PAD * 2
local DOT = "  \194\183  "
local INN_ICON = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Map\\icon-inn"
local PIN_ICON = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Map\\icon-pin"
local SERVICES = {
	{ kind = "bank", label = L["Bank"] },
	{ kind = "trainer", label = L["Trainer"] },
	{ kind = "flight", label = L["Flight"] },
	{ kind = "mailbox", label = L["Mailbox"] },
	{ kind = "auction", label = L["Auction"] },
	{ kind = "repair", label = L["Repair"] },
}

local F
local function P() return ns.Nav and ns.Nav.places end

local function divider(parent)
	local d = parent:CreateTexture(nil, "ARTWORK")
	d:SetHeight(1)
	local r, g, b, a = Theme.Color("border")
	d:SetColorTexture(r, g, b, (a or 1) * 0.6)
	return d
end

local function placeMenu(btn, e)
	local Pl = P()
	if not (Pl and W.ShowMenu) then return end
	W.ShowMenu(btn, {
		{ text = e.home and L["Unset Home"] or L["Set as Home"], icon = INN_ICON,
			onClick = function() Pl.SetHome(e.home and nil or e.id) end },
		{ text = e.scope == "account" and L["Make character-only"] or L["Make account-wide"], icon = "layers",
			onClick = function() Pl.SetScope(e.id, e.scope == "account" and "char" or "account") end },
		{ separator = true },
		{ text = L["Delete"], icon = "cross", onClick = function() Pl.Delete(e.id) end },
	})
end

local function placeRow(i)
	local r = F.pRows[i]
	if r then return r end
	r = CreateFrame("Frame", nil, F.PBody)
	r:SetHeight(ROW_H)
	r.Bg = r:CreateTexture(nil, "BACKGROUND")
	r.Bg:SetAllPoints(r)
	r.Bg:SetColorTexture(0, 0, 0, 0.25)

	r.Icon = r:CreateTexture(nil, "ARTWORK")
	r.Icon:SetSize(20, 20)
	r.Icon:SetPoint("LEFT", r, "LEFT", 10, 0)

	r.More = W.IconButton(r, "menu", 24, L["More options"], function(self)
		local p = self:GetParent()
		if p.psPlace then placeMenu(self, p.psPlace) end
	end, 12)
	r.More:SetPoint("RIGHT", r, "RIGHT", -8, 0)

	r.Add = W.Button(r, L["+ Trip"], function(self)
		local p = self:GetParent()
		if p.psPlace then
			local e = p.psPlace
			P().AddStop({ placeId = e.id, name = e.name, map = e.map, x = e.x, y = e.y, f = e.f, z = e.z })
		end
	end, { height = 24, width = 64 })
	r.Add:SetPoint("RIGHT", r.More, "LEFT", -6, 0)

	r.Go = W.Button(r, L["Go"], function(self)
		local p = self:GetParent()
		if p.psId then P().Go(p.psId) end
	end, { height = 24, width = 48, primary = true })
	r.Go:SetPoint("RIGHT", r.Add, "LEFT", -6, 0)

	r.Title = W.Text(r, "label", "text")
	r.Title:SetPoint("TOPLEFT", r.Icon, "TOPRIGHT", 10, 4)
	r.Title:SetPoint("RIGHT", r.Go, "LEFT", -10, 0)
	r.Title:SetJustifyH("LEFT")
	r.Title:SetWordWrap(false)

	r.Sub = W.Text(r, "note", "textDim")
	r.Sub:SetPoint("TOPLEFT", r.Title, "BOTTOMLEFT", 0, -2)
	r.Sub:SetPoint("RIGHT", r.Go, "LEFT", -10, 0)
	r.Sub:SetJustifyH("LEFT")
	r.Sub:SetWordWrap(false)

	F.pRows[i] = r
	return r
end

local function tripRow(i)
	local r = F.tRows[i]
	if r then return r end
	r = CreateFrame("Frame", nil, F.TBody)
	r:SetHeight(30)
	r.Bg = r:CreateTexture(nil, "BACKGROUND")
	r.Bg:SetAllPoints(r)
	r.Bg:SetColorTexture(0, 0, 0, 0.22)

	r.Del = W.IconButton(r, "close", 22, L["Remove"], function(self)
		local p = self:GetParent()
		if p.psIdx then P().RemoveStop(p.psIdx) end
	end, 10)
	r.Del:SetPoint("RIGHT", r, "RIGHT", -6, 0)
	r.Down = W.Button(r, "v", function(self)
		local p = self:GetParent()
		if p.psIdx then P().MoveStop(p.psIdx, 1) end
	end, { height = 22, width = 28 })
	r.Down:SetPoint("RIGHT", r.Del, "LEFT", -4, 0)
	r.Up = W.Button(r, "^", function(self)
		local p = self:GetParent()
		if p.psIdx then P().MoveStop(p.psIdx, -1) end
	end, { height = 22, width = 28 })
	r.Up:SetPoint("RIGHT", r.Down, "LEFT", -4, 0)

	r.Text = W.Text(r, "label", "text")
	r.Text:SetPoint("LEFT", r, "LEFT", 10, 0)
	r.Text:SetPoint("RIGHT", r.Up, "LEFT", -8, 0)
	r.Text:SetJustifyH("LEFT")
	r.Text:SetWordWrap(false)
	F.tRows[i] = r
	return r
end

local function build()
	F = CreateFrame("Frame", "PolestarPlaces", ns.UIParent or UIParent)
	F:SetFrameStrata("DIALOG")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	F:SetPoint("CENTER", UIParent, "CENTER", 0, 60)
	F:Hide()
	Theme.Skin(F, "window")

	local head = CreateFrame("Frame", nil, F)
	head:SetPoint("TOPLEFT", F, "TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -1)
	head:SetHeight(HEAD_H)
	ns.DragWindow(head, F)
	F.Band = Theme.Band(head, "BACKGROUND", -5)
	F.Band:SetAllPoints(head)
	F.Band:SetTexCoord(Theme.BandCoords(WIDTH - 2, HEAD_H))
	F.Close = W.IconButton(head, "close", 28, L["Close"], function() F:Hide() end, 14)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -12, -12)
	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("LEFT", head, "LEFT", PAD, 0)
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Title:SetJustifyH("LEFT")
	F.Title:SetWordWrap(false)
	F.Title:SetText(L["Saved places"])

	-- Save current spot bar
	F.SaveBtn = W.Button(F, L["Save here"], function()
		local name = F.Input:GetText() or ""
		local scope = F.Acct:GetChecked() and "account" or "char"
		local rec, why = P().Save(name, { scope = scope })
		if rec then
			F.Input:SetText("")
		elseif why == "position" then
			ns.Print(L["Cannot read your position here."])
		end
	end, { primary = true, height = 28 })
	F.SaveBtn:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -(HEAD_H + 14))

	F.Input = W.SearchBox(F, L["Name this spot (optional)"])
	F.Input:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 14))
	F.Input:SetPoint("RIGHT", F.SaveBtn, "LEFT", -8, 0)
	F.Input:SetHeight(28)

	F.Acct = W.Checkbox(F)
	F.Acct:SetPoint("TOPLEFT", F.Input, "BOTTOMLEFT", 0, -8)
	F.Acct:SetChecked(true)
	F.Acct:SetChecked(false)
	F.AcctLabel = W.Text(F, "note", "textDim")
	F.AcctLabel:SetPoint("LEFT", F.Acct, "RIGHT", 6, 0)
	F.AcctLabel:SetText(L["Save account-wide (shared across characters)"])

	-- Saved places section
	F.Div1 = divider(F)
	F.Div1:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 74))
	F.Div1:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -(HEAD_H + 74))

	F.PlaceHead = W.Text(F, "caption", "textDim")
	F.PlaceHead:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 84))
	F.PlaceHead:SetText(ns.Upper and ns.Upper(L["Saved places"]) or "SAVED PLACES")

	F.PEmpty = W.Text(F, "note", "textDim")
	F.PEmpty:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 104))
	F.PEmpty:SetWidth(INNER)
	F.PEmpty:SetJustifyH("LEFT")
	F.PEmpty:SetText(L["No saved places yet. Click Save here to bookmark where you stand."])

	F.PScroll = W.Scroll(F)
	F.PScroll:SetWidth(INNER)
	F.PBody = F.PScroll.Child
	F.PBody:SetWidth(INNER)

	-- Trip planner section
	F.Div2 = divider(F)
	F.TripHead = W.Text(F, "caption", "textDim")
	F.TripHead:SetJustifyH("LEFT")

	-- 2 rows x 3 columns of quick-add service buttons, evenly spaced
	F.SvcBar = CreateFrame("Frame", nil, F)
	F.SvcBar:SetSize(INNER, 54)
	local colW = math.floor((INNER - 12) / 3)
	for idx, svc in ipairs(SERVICES) do
		local col = (idx - 1) % 3
		local row = math.floor((idx - 1) / 3)
		local b = W.Button(F.SvcBar, "+ " .. svc.label, function()
			P().AddStop({ kind = svc.kind, name = svc.label })
		end, { height = 24 })
		b:SetWidth(colW)
		b:SetPoint("TOPLEFT", F.SvcBar, "TOPLEFT", col * (colW + 6), -row * 30)
	end

	F.TEmpty = W.Text(F, "note", "textDim")
	F.TEmpty:SetWidth(INNER)
	F.TEmpty:SetJustifyH("LEFT")
	F.TEmpty:SetText(L["Add services above or click + Trip on saved places to build a multi-stop route."])

	F.TScroll = W.Scroll(F)
	F.TScroll:SetWidth(INNER)
	F.TBody = F.TScroll.Child
	F.TBody:SetWidth(INNER)

	F.StartBtn = W.Button(F, L["Start trip"], function()
		if P().ActiveTrip() then
			P().SkipStop()
		else
			P().StartTrip()
		end
	end, { primary = true, height = 28 })
	F.ClearBtn = W.Button(F, L["Clear"], function()
		if P().ActiveTrip() then
			P().CancelTrip()
		else
			P().ClearDraft()
		end
	end, { height = 28 })

	F.pRows, F.tRows = {}, {}
	F:SetScript("OnShow", function(self)
		if Anim and Anim.To then Anim.To(self, "alpha", 0, 1, Anim.FAST, "out") end
		ns.After(0, function()
			if F and F:IsShown() then
				if F.PScroll.UpdateScrollChildRect then F.PScroll:UpdateScrollChildRect() end
				if F.TScroll.UpdateScrollChildRect then F.TScroll:UpdateScrollChildRect() end
			end
		end)
	end)
	ns.CloseOnEscape("PolestarPlaces")
	if ns.Gamepad and ns.Gamepad.Register then ns.Gamepad.Register(F, {}) end
end

function PL.Layout()
	if not (F and F:IsShown()) then return end
	local Pl = P()
	if not Pl then return end
	local places = Pl.List()
	local top = HEAD_H + 104
	local pRoom = W.ScrollBarRoom and W.ScrollBarRoom(F.PScroll) or 0
	local hr, hg, hb = Theme.Color("quest")
	local pr, pg, pb = Theme.Color("info")
	local py = 0
	for i, e in ipairs(places) do
		local r = placeRow(i)
		r.psId, r.psPlace = e.id, e
		r.Icon:SetTexture(e.home and INN_ICON or PIN_ICON)
		if e.home then
			r.Icon:SetVertexColor(hr, hg, hb, 1)
		else
			r.Icon:SetVertexColor(pr, pg, pb, 1)
		end
		local title = e.name
		if e.home then title = title .. DOT .. L["Home"] end
		if e.scope == "account" then title = title .. DOT .. L["Account"] end
		r.Title:SetText(title)
		local zone = (ns.Compat and ns.Compat.GetMapName and ns.Compat.GetMapName(e.map)) or tostring(e.map)
		r.Sub:SetText(format("%s (%.1f, %.1f)", zone, e.x, e.y))
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", F.PBody, "TOPLEFT", 0, -py)
		r:SetPoint("TOPRIGHT", F.PBody, "TOPRIGHT", -pRoom, -py)
		r:Show()
		py = py + ROW_H + 6
	end
	for i = #places + 1, #F.pRows do F.pRows[i]:Hide() end

	F.PEmpty:SetShown(#places == 0)
	local pView = #places > 0 and min(py, LIST_MAX) or 0
	F.PScroll:SetShown(pView > 0)
	if pView > 0 then
		F.PScroll:ClearAllPoints()
		F.PScroll:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
		F.PScroll:SetSize(INNER, pView)
		W.SetScrollContent(F.PScroll, py, pView)
		top = top + pView + 14
	else
		top = top + 28
	end

	-- Trip planner section
	F.Div2:ClearAllPoints()
	F.Div2:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
	F.Div2:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -top)
	top = top + 10

	local act = Pl.ActiveTrip()
	local headText = act and format(L["Trip in progress (stop %d of %d)"], act.index, #act.stops) or L["Trip planner"]
	F.TripHead:SetText(ns.Upper and ns.Upper(headText) or headText)
	F.TripHead:ClearAllPoints()
	F.TripHead:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
	top = top + 20

	F.SvcBar:SetShown(not act)
	if not act then
		F.SvcBar:ClearAllPoints()
		F.SvcBar:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
		top = top + 62
	end

	local stops = act and act.stops or Pl.Draft()
	local tRoom = W.ScrollBarRoom and W.ScrollBarRoom(F.TScroll) or 0
	local ar, ag, ab = Theme.Color("quest")
	local tr, tg, tb = Theme.Color("text")
	local ty = 0
	for i, s in ipairs(stops) do
		local r = tripRow(i)
		r.psIdx = i
		local current = act and i == act.index
		r.Text:SetText(format("%d. %s", i, s.name or s.kind or L["Stop"]))
		if current then
			r.Text:SetTextColor(ar, ag, ab, 1)
		else
			r.Text:SetTextColor(tr, tg, tb, 1)
		end
		local editable = not act
		r.Up:SetShown(editable)
		r.Down:SetShown(editable)
		r.Del:SetShown(editable)
		if editable then
			r.Up:SetEnabled(i > 1)
			r.Down:SetEnabled(i < #stops)
		end
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", F.TBody, "TOPLEFT", 0, -ty)
		r:SetPoint("TOPRIGHT", F.TBody, "TOPRIGHT", -tRoom, -ty)
		r:Show()
		ty = ty + 34
	end
	for i = #stops + 1, #F.tRows do F.tRows[i]:Hide() end

	F.TEmpty:SetShown(#stops == 0)
	F.TEmpty:ClearAllPoints()
	F.TEmpty:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
	local tView = #stops > 0 and min(ty, TRIP_MAX) or 0
	F.TScroll:SetShown(tView > 0)
	if tView > 0 then
		F.TScroll:ClearAllPoints()
		F.TScroll:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
		F.TScroll:SetSize(INNER, tView)
		W.SetScrollContent(F.TScroll, ty, tView)
		top = top + tView + 14
	else
		top = top + 28
	end

	W.SetButtonText(F.StartBtn, act and L["Next stop"] or L["Start trip"])
	F.StartBtn:SetEnabled(#stops > 0)
	W.SetButtonText(F.ClearBtn, act and L["Cancel trip"] or L["Clear"])
	F.ClearBtn:SetEnabled(#stops > 0)
	F.StartBtn:ClearAllPoints()
	F.StartBtn:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -top)
	F.ClearBtn:ClearAllPoints()
	F.ClearBtn:SetPoint("RIGHT", F.StartBtn, "LEFT", -8, 0)
	F:SetHeight(ceil(top + 28 + PAD))
end

function PL.Show()
	if not F then build() end
	F:Show()
	PL.Layout()
end

function PL.Hide()
	if F then F:Hide() end
end

UI.ShowPlaces = PL.Show

ns.On("PLACES_CHANGED", PL.Layout)
ns.On("PLACES_TRIP_CHANGED", PL.Layout)
