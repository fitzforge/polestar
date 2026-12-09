-- Upgrades within reach (UI/Upgrades.lua, #5076): quest rewards and dungeon
-- drops ahead on the character's route that beat what they wear, weighed with
-- Polestar.Gear (Gear/Upgrades.lua). Opened from the guide window's menu
-- ("Upgrades within reach (N)") and /polestar upgrades (SHOW_UPGRADES).
--
--   UI.ShowUpgrades(all) / UI.Upgrades.Show(all) / .Hide() / .Layout()
--   UI.Upgrades.MenuItem() -> the guide menu's entry | nil

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L

local ipairs, format, floor, min, max = ipairs, string.format, math.floor, math.min, math.max

local UP = {}
UI.Upgrades = UP

local WIDTH = 480
local PAD = 24
local HEAD_H = 56
local ROW_H = 46
local ROW_GAP = 8
local MAX_ROWS = 10
local BUTTON_H = 28
local MARGIN = 24
local ICON = 30
local DOT = "  \194\183  "
local FALLBACK_ICON = "Interface\\Icons\\INV_Misc_QuestionMark"

local F

local function gainText(u)
	if u.empty then return L["Empty slot"] end
	if u.flbis and ns.Gear and ns.Gear.PointsText then return (ns.Gear.PointsText(u.delta, u.pct)) end
	if u.pct and ns.Gear and ns.Gear.GainText then return (ns.Gear.GainText(u.pct)) end
	if u.pct then return format("+%d%%", floor(u.pct + 0.5)) end
	return format("+%.1f", u.delta or 0)
end

local function whereText(u, playerLevel)
	local parts = {}
	if u.slotName and u.slotName ~= "" then parts[#parts + 1] = u.slotName end
	if u.kind == "dungeon" then
		if u.dungeonName then parts[#parts + 1] = u.dungeonName end
		if u.boss then parts[#parts + 1] = u.boss end
	else
		if u.activeGuide then
			parts[#parts + 1] = format(L["Step %d"], u.stepNumber or u.step or 1)
		else
			parts[#parts + 1] = format(L["%s · step %d"], u.guideTitle or u.guideId or "", u.stepNumber or u.step or 1)
		end
		if u.questTitle then parts[#parts + 1] = u.questTitle end
	end
	if u.minLevel and playerLevel and u.minLevel > playerLevel then
		parts[#parts + 1] = format(L["Lv %d"], u.minLevel)
	end
	return table.concat(parts, DOT)
end

local function rowEnter(self)
	if self.Hover then self.Hover:Show() end
	local u = self.psUpgrade
	if not (u and u.link and GameTooltip) then return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	if GameTooltip.SetHyperlink then GameTooltip:SetHyperlink(u.link) end
	if Theme.TipDots then Theme.TipDots(GameTooltip) end
	GameTooltip:Show()
end

local function rowLeave(self)
	if self.Hover then self.Hover:Hide() end
	if GameTooltip then GameTooltip:Hide() end
end

local function rowClick(self)
	local u = self.psUpgrade
	if not (u and u.link) then return end
	if IsModifiedClick and IsModifiedClick("CHATLINK") and HandleModifiedItemClick then
		local link = (ns.Compat and ns.Compat.ItemLink and ns.Compat.ItemLink(u.item)) or u.link
		HandleModifiedItemClick(link)
	end
end

local function build()
	if F then return end
	F = CreateFrame("Frame", "PolestarUpgrades", ns.UIParent)
	F:SetSize(WIDTH, 240)
	F:SetPoint("CENTER", UIParent, "CENTER", 0, 20)
	F:SetFrameStrata("DIALOG")
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetClampedToScreen(true)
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
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -12, -14)
	W.FrameClose(F, F.Close)
	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("LEFT", head, "LEFT", PAD, 0)
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Title:SetJustifyH("LEFT")
	F.Title:SetWordWrap(true)
	F.Title:SetMaxLines(2)
	F.Title:SetText(L["Upgrades within reach"])

	F.Hint = W.Text(F, "note", "textDim")
	F.Hint:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 12))
	F.Hint:SetWidth(WIDTH - PAD * 2)
	F.Hint:SetJustifyH("LEFT")
	F.Hint:SetWordWrap(true)

	F.List = W.Scroll(F)
	F.List.Child:SetWidth(WIDTH - PAD * 2)

	-- Toggle between "Within reach" (current + next guide & open dungeons) and full route.
	F.Switch = W.Button(F, "", function()
		F.psAll = not F.psAll
		UP.Layout()
	end, { ghost = true, height = BUTTON_H })
	F.Switch:Hide()

	F.rows = {}
	F:SetScript("OnShow", function(self) Anim.To(self, "alpha", 0, 1, Anim.FAST, "out") end)
	ns.CloseOnEscape("PolestarUpgrades")
	if ns.Gamepad and ns.Gamepad.Register then ns.Gamepad.Register(F, {}) end
end

local function row(i)
	local r = F.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, F.List.Child)
	r:SetHeight(ROW_H)
	r:EnableMouse(true)
	r:SetScript("OnEnter", rowEnter)
	r:SetScript("OnLeave", rowLeave)
	r:SetScript("OnClick", ns.Hook("click Upgrades r", rowClick))

	r.Hover = r:CreateTexture(nil, "BACKGROUND")
	r.Hover:SetTexture(Theme.Media("white"))
	r.Hover:SetAllPoints(r)
	r.Hover:SetVertexColor(Theme.Wash("hover"))
	r.Hover:Hide()

	r.Icon = r:CreateTexture(nil, "ARTWORK")
	r.Icon:SetSize(ICON, ICON)
	r.Icon:SetPoint("LEFT", r, "LEFT", 4, 0)
	r.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

	r.Gain = W.Text(r, "label", "success")
	r.Gain:SetPoint("TOPRIGHT", r, "TOPRIGHT", -6, -6)
	r.Gain:SetJustifyH("RIGHT")

	r.Name = W.Text(r, "label", "text")
	r.Name:SetPoint("TOPLEFT", r.Icon, "TOPRIGHT", 10, 0)
	r.Name:SetPoint("RIGHT", r.Gain, "LEFT", -10, 0)
	r.Name:SetJustifyH("LEFT")
	r.Name:SetWordWrap(false)

	r.Where = W.Text(r, "note", "textDim")
	r.Where:SetPoint("TOPLEFT", r.Name, "BOTTOMLEFT", 0, -4)
	r.Where:SetJustifyH("LEFT")
	r.Where:SetWordWrap(false)

	F.rows[i] = r
	return r
end

local function setItemColor(fs, itemID)
	local DB = ns.ItemDB
	local rec = DB and DB.Get and DB.Get(itemID)
	local q = rec and rec.quality
	if q and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q] then
		local c = ITEM_QUALITY_COLORS[q]
		fs:SetTextColor(c.r, c.g, c.b, 1)
	else
		W.Color(fs, "text")
	end
end

function UP.Layout()
	if not (F and F:IsShown()) then return end
	local Gear = ns.Gear
	local showAll = F.psAll and true or false
	-- Both of RouteUpgrades' returns (an `or` after the call would keep only its first).
	local list, meta
	if Gear and Gear.RouteUpgrades then list, meta = Gear.RouteUpgrades(showAll) end
	list, meta = list or {}, meta or { noGuide = true, total = 0, reach = 0 }
	F.Title:SetText(showAll and L["All upgrades on your route"] or L["Upgrades within reach"])
	if meta.noGuide then
		F.Hint:SetText(L["Open a guide to see the upgrades ahead on your route."])
	elseif #list == 0 then
		F.Hint:SetText(meta.pending and L["Loading item data for your route…"] or L["Nothing ahead on your route beats what you wear."])
	else
		local base = showAll
			and L["Every reward and open dungeon drop ahead on your route that beats what you wear."]
			or L["Rewards and drops in your current and next guide (plus open dungeons) that beat what you wear."]
		local scored = Gear and Gear.ScoredFor and Gear.ScoredFor(true)
		F.Hint:SetText(scored and (base .. "  " .. scored) or base)
	end

	local top = HEAD_H + 12 + F.Hint:GetStringHeight() + 14
	local rowW = WIDTH - PAD * 2
	local playerLevel = (ns.Compat and ns.Compat.GetPlayerInfo and ns.Compat.GetPlayerInfo() or {}).level
	local y = 0
	for i, u in ipairs(list) do
		local r = row(i)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", F.List.Child, "TOPLEFT", 0, -y)
		r:SetWidth(rowW)
		r.psUpgrade = u
		local icon = ns.Compat and ns.Compat.ItemIcon and ns.Compat.ItemIcon(u.item)
		r.Icon:SetTexture(icon or FALLBACK_ICON)
		r.Name:SetText(u.name or ("#" .. u.item))
		setItemColor(r.Name, u.item)
		r.Gain:SetText(gainText(u))
		W.Color(r.Gain, "success")
		r.Where:SetText(whereText(u, playerLevel))
		r.Where:SetWidth(rowW - ICON - 20)
		r:Show()
		y = y + ROW_H + ROW_GAP
	end
	for i = #list + 1, #F.rows do F.rows[i]:Hide() end

	local hasMore = (meta.total or 0) > (meta.reach or 0)
	local switch = showAll or hasMore
	local foot = switch and (BUTTON_H + ROW_GAP) or 0
	local screen = UIParent and UIParent.GetHeight and UIParent:GetHeight() or 0
	local view = min(y, MAX_ROWS * (ROW_H + ROW_GAP))
	if screen > 0 then view = min(view, max(ROW_H + ROW_GAP, screen - MARGIN * 2 - top - foot - (PAD - 6))) end
	F.List:ClearAllPoints()
	F.List:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
	F.List:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -top)
	F.List:SetHeight(max(1, view))
	F.List.Child:SetWidth(rowW)
	F.List:SetShown(y > 0)
	W.SetScrollContent(F.List, y, view)

	local under = top + view
	if switch then
		W.SetButtonText(F.Switch, showAll
			and format(L["Within reach (%d)"], meta.reach or 0)
			or format(L["Show full route (%d)"], meta.total or 0))
		F.Switch:ClearAllPoints()
		F.Switch:SetPoint("TOPLEFT", F, "TOPLEFT", PAD - 8, -under)
	end
	F.Switch:SetShown(switch)
	F:SetHeight(under + foot + PAD - 6)
end

function UP.Show(all)
	build()
	if all ~= nil then F.psAll = all and true or false end
	F:Show()
	F:Raise()
	UP.Layout()
end

function UP.Hide()
	if F then F:Hide() end
end

function UP.MenuItem()
	local Gear = ns.Gear
	if not (Gear and Gear.IsEnabled and Gear.IsEnabled() and Gear.RouteUpgrades) then return nil end
	local list, meta = Gear.RouteUpgrades(false)
	if meta and meta.noGuide then return nil end
	if list and #list > 0 then
		return {
			text = format(L["Upgrades within reach (%d)"], #list),
			icon = "qol-upgrade",
			onClick = function() UP.Show(false) end,
		}
	elseif meta and (meta.total or 0) > 0 then
		return {
			text = format(L["Upgrades on your route (%d)"], meta.total),
			icon = "qol-upgrade",
			onClick = function() UP.Show(true) end,
		}
	end
	return nil
end

UI.ShowUpgrades = UP.Show

ns.On("SHOW_UPGRADES", function() UP.Show(false) end)
ns.On("GEAR_UPDATED", UP.Layout)
ns.On("GUIDE_CHANGED", UP.Layout)
ns.On("STEP_CHANGED", UP.Layout)
ns.On("STEP_UPDATED", UP.Layout)
ns.On("ITEMDB_LOADED", UP.Layout)
