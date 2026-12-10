-- The junk and keep marks' window (PolestarMarks; the marks themselves:
-- QoL/Marks.lua): the items this character marked, junk first, then the ones
-- to keep, each with its icon (the game's tooltip; Shift-click links it), its
-- name and, on a junk mark a later step overrules, a note saying so. On each
-- row, Keep or Junk switches the mark and the ✕ takes it off; Clear all (a
-- second click confirms) takes every mark off. Opened by /polestar marks and
-- the Show button under Junk and keep marks in the settings (SHOW_MARKS). A
-- mark set or taken off anywhere while it shows (ITEM_MARKS) lays it out again
-- on the next frame, once however many changed; so does the data of an item
-- it shows by number arriving.
--
-- Built on first use; colours are Theme tokens only.
--
--   UI.Marks.Show() / .Hide() / .Layout()

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L
local format, ipairs = string.format, ipairs

local MW = {}
UI.Marks = MW

local WIDTH = 400
local PAD = 24
local HEAD_H = 56
local ROW_H = 36
local ICON = 28
local BODY_MAX = 360

local F

local function marks() return ns.QoL.Marks end

local function build()
	F = CreateFrame("Frame", "PolestarMarks", ns.UIParent)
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
	F.Band = Theme.Band(head, "BACKGROUND", -5)
	F.Band:SetAllPoints(head)
	F.Band:SetTexCoord(Theme.BandCoords(WIDTH - 2, HEAD_H))
	W.Haze(head, { width = WIDTH * 0.9, height = HEAD_H })
	W.Rim(F, { width = WIDTH * 0.7 })
	F.Close = W.IconButton(head, "close", 28, L["Close"], function() F:Hide() end, 14)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -12, -14)
	W.FrameClose(F, F.Close)
	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("LEFT", head, "LEFT", PAD, 0)
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Title:SetJustifyH("LEFT")
	F.Title:SetWordWrap(false)
	F.Title:SetText(L["Marked items"])

	F.Hint = W.Text(F, "note", "textDim")
	F.Hint:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 12))
	F.Hint:SetWidth(WIDTH - PAD * 2)
	F.Hint:SetJustifyH("LEFT")
	F.Hint:SetWordWrap(true)

	F.Scroll = W.Scroll(F)
	F.Body = F.Scroll.Child
	F.Body:SetWidth(WIDTH - PAD * 2)
	F.JunkHead = W.Text(F.Body, "caption", "textDim")
	F.JunkHead:SetJustifyH("LEFT")
	F.KeepHead = W.Text(F.Body, "caption", "textDim")
	F.KeepHead:SetJustifyH("LEFT")

	F.Clear = W.Button(F, L["Clear all"], nil, { danger = true, height = 26 })
	F.Clear.psSetText = W.SetButtonText
	W.Confirm(F.Clear, L["Clear all"], function() marks().Clear() end)

	F.rows, F.waiting = {}, {}
	F:SetScript("OnShow", function(self) Anim.To(self, "alpha", 0, 1, Anim.FAST, "out") end)
	ns.CloseOnEscape("PolestarMarks")
	if ns.Gamepad and ns.Gamepad.Register then ns.Gamepad.Register(F, {}) end
end

local function switch(self)
	local r = self:GetParent()
	marks().Set(r.psId, r.psMark == "junk" and "keep" or "junk")
end

local function remove(self)
	marks().Set(self:GetParent().psId, nil)
end

local function row(i)
	local r = F.rows[i]
	if r then return r end
	r = CreateFrame("Frame", nil, F.Body)
	r:SetHeight(ROW_H)
	-- The item: the game's tooltip, and a modified click as on a bag slot.
	r.Item = CreateFrame("Button", nil, r)
	r.Item:SetSize(ICON, ICON)
	r.Item:SetPoint("LEFT", r, "LEFT", 0, 0)
	r.Item.Icon = r.Item:CreateTexture(nil, "ARTWORK")
	r.Item.Icon:SetAllPoints(r.Item)
	r.Item.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	r.Item:SetScript("OnEnter", function(self) W.ItemTip(self, self.psItem) end)
	r.Item:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	r.Item:SetScript("OnClick", ns.Hook("click Marks r.Item", function(self) W.ItemClick(self.psItem) end))
	r.Remove = W.IconButton(r, "close", 24, L["Take the mark off"], remove, 12)
	r.Remove:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	r.Switch = W.Button(r, "", switch, { height = 24 })
	r.Switch:SetPoint("RIGHT", r.Remove, "LEFT", -6, 0)
	r.Name = W.Text(r, "label", "text")
	r.Name:SetJustifyH("LEFT")
	r.Name:SetWordWrap(false)
	r.Note = W.Text(r, "note", "textDim")
	r.Note:SetJustifyH("LEFT")
	r.Note:SetWordWrap(false)
	F.rows[i] = r
	return r
end

-- The item's name in its quality's colour, from its link; by number while
-- the client has not cached it (asked for, and the window laid out again
-- when it arrives).
local function nameOf(e)
	local name = e.link and e.link:match("%[(.-)%]")
	if name then
		local color = e.link:match("^|c(%x+)")
		return color and ("|c" .. color .. name .. "|r") or name
	end
	name = ns.Compat.GetItemName(e.id)
	if name then return name end
	F.waiting[e.id] = true
	ns.Compat.RequestItem(e.id)
	return L["Item"] .. " " .. e.id
end

local function fill(r, e, mark)
	r.psId, r.psMark, r.Item.psItem = e.id, mark, e.link or e.id
	r.Item.Icon:SetTexture(ns.Compat.ItemIcon(e.id) or 134400)
	r.Name:SetText(nameOf(e))
	if mark == "junk" then
		W.SetButtonText(r.Switch, L["Keep"])
		r.Switch.psTip = L["Mark it to keep instead: never sold or deleted"]
	else
		W.SetButtonText(r.Switch, L["Junk"])
		r.Switch.psTip = L["Mark it as junk instead"]
	end
	r.Name:ClearAllPoints()
	r.Note:ClearAllPoints()
	r.Note:SetShown(e.needed == true)
	if e.needed then
		r.Note:SetText(L["kept for now: a later step needs it"])
		r.Name:SetPoint("BOTTOMLEFT", r.Item, "RIGHT", 10, 1)
		r.Note:SetPoint("TOPLEFT", r.Item, "RIGHT", 10, -2)
		r.Note:SetPoint("RIGHT", r.Switch, "LEFT", -8, 0)
	else
		r.Name:SetPoint("LEFT", r.Item, "RIGHT", 10, 0)
	end
	r.Name:SetPoint("RIGHT", r.Switch, "LEFT", -8, 0)
	r:Show()
end

local function hint(count)
	local QoL = ns.QoL
	if not QoL.On("itemMarks") then
		return L["Junk and keep marks are off, so Polestar ignores these. Turn them on again under Settings > Quality of Life > Vendors."]
	end
	local click = QoL.On("itemMarksClick")
	if count == 0 then
		return click and L["No items are marked. Ctrl+Alt-click an item in your bags to mark it as junk, again to keep it."]
			or L["No items are marked. Press the Mark as junk or Mark to keep key over an item in your bags."]
	end
	local text = L["Junk is sold and cleared from your bags along with your grey items. Items to keep never are."]
	if click then text = text .. " " .. L["Ctrl+Alt-click an item in your bags to add it here."] end
	return text
end

function MW.Layout()
	if not (F and F:IsShown()) then return end
	wipe(F.waiting)
	local list = marks().List()
	local count = #list.junk + #list.keep
	F.Hint:SetText(hint(count))
	local top = HEAD_H + 12 + F.Hint:GetStringHeight() + 12
	local y, n = 0, 0
	local function section(head, title, items, mark)
		head:SetShown(#items > 0)
		if #items == 0 then return end
		if y > 0 then y = y + 10 end
		head:ClearAllPoints()
		head:SetPoint("TOPLEFT", F.Body, "TOPLEFT", 0, -y)
		head:SetText(ns.Upper(format(title, #items)))
		y = y + 18
		for _, e in ipairs(items) do
			n = n + 1
			local r = row(n)
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", F.Body, "TOPLEFT", 0, -y)
			r:SetPoint("TOPRIGHT", F.Body, "TOPRIGHT", -W.ScrollBarRoom(F.Scroll), -y)
			fill(r, e, mark)
			y = y + ROW_H + 4
		end
	end
	section(F.JunkHead, L["Junk (%d)"], list.junk, "junk")
	section(F.KeepHead, L["Keep (%d)"], list.keep, "keep")
	for i = n + 1, #F.rows do F.rows[i]:Hide() end
	local view = math.min(y, BODY_MAX)
	F.Scroll:ClearAllPoints()
	F.Scroll:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
	F.Scroll:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -top)
	F.Scroll:SetHeight(math.max(1, view))
	F.Scroll:SetShown(view > 0)
	W.SetScrollContent(F.Scroll, y, view)
	y = top + view
	F.Clear:SetShown(count > 0)
	if count > 0 then
		F.Clear:ClearAllPoints()
		F.Clear:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -(y + 6))
		y = y + 6 + 26 + 6
	end
	F:SetHeight(y + PAD - 6)
end

function MW.Show()
	if not F then build() end
	F:Show()
	MW.Layout()
end

function MW.Hide()
	if F then F:Hide() end
end

-- Many marks change at once on Clear all: one layout for them, on the next frame.
local soon = false
local function layoutSoon()
	if soon or not (F and F:IsShown()) then return end
	soon = true
	ns.After(0, function()
		soon = false
		MW.Layout()
	end)
end

ns.On("SHOW_MARKS", MW.Show)
ns.On("ITEM_MARKS", layoutSoon)
ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", function(_, id)
	if F and F.waiting[id] then layoutSoon() end
end)
