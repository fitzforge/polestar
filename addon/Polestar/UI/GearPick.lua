-- The reward pick under a turn-in goal in the guide window: which of the
-- quest's reward choices to take, from Polestar.Gear.
--
--   ^ Thornroot Club  +12%        an upgrade: the chevron and gain in success
--   Take Doomcaller's Pants · best vendor value
--                                 no choice is an upgrade: the one that sells for the most, muted
--   Take Thornroot Club           no upgrade and nothing sells: the best of them, muted
--   Reward: Thornroot Club +12% · at turn-in
--                                 on an accept goal, when the pick is an upgrade: muted
--
-- The item name is in its quality colour. Hover shows the item's tooltip
-- (with Gear's upgrade lines and the weights they were scored with) and
-- what a click does; a click opens Stat weights (Settings > Questing >
-- Rewards & gear, #2035), a modified click links the item (the client's
-- HandleModifiedItemClick: chat link, dressing room).
--
-- Under it, on an open turn-in goal whose quest offers two or more reward
-- choices (qol.rewardPreselect, QoL/RewardPicks.lua), one icon per choice:
--
--   [^][ ][$][ ]  Your choice: Thornroot Club
--
-- with the reward panel's marks (QoL/Rewards.lua): the green arrow on an
-- upgrade (Gear), the coin on the one that sells for most, and the accent
-- frame on the choice made (none made: on the one "Take the best reward",
-- qol.rewardAutoPick, would take, "Auto-pick: ..."). Hover shows the item's
-- tooltip with Gear's comparison; a click chooses that reward ahead of the turn-in, a click on
-- the chosen one lets it go, a modified click links the item. The strip
-- shows with gear advice off too, without the arrows.
--
-- GuideFrame calls the two hooks for every goal row (agreed with the UI owner):
--   UI.GearPick.Paint(row, goal)                -- after the row's subline is set
--   UI.GearPick.Measure(row, width, h, above)   -- -> h, above (unchanged when hidden)
-- Shown for open turn-in goals whose quest has gear choices this character
-- can use or sell (Gear.QuestPick), and for open accept goals whose pick is an
-- upgrade; hidden otherwise or with gear advice off (then nothing is looked up).

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L
local type, floor, max, ipairs, pcall = type, math.floor, math.max, ipairs, pcall

local GP = {}
UI.GearPick = GP

local LINE_H = 16
local GAP = 3
local CHEVRON = 10

local STRIP = 20  -- a choice icon
local STRIP_GAP = 4
local STRIP_RING = 2
local STRIP_BADGE = 12 -- the panel's badges, scaled to the icon

local function pickFor(goal)
	local Gear = ns.Gear
	if not (Gear and Gear.QuestPick and Gear.IsEnabled() and ns.Get("gear.rewards")) then return nil end
	if (goal.t ~= "turnin" and goal.t ~= "accept") or not goal.quest then return nil end
	if goal.status == "done" or goal.status == "skipped" then return nil end
	local pick = Gear.QuestPick(goal.quest)
	if goal.t == "accept" and not (pick and pick.upgrade) then return nil end
	return pick
end
GP.PickFor = pickFor

local function qualityHex(quality)
	local r, g, b
	if C_Item and C_Item.GetItemQualityColor and quality then
		local ok, cr, cg, cb = pcall(C_Item.GetItemQualityColor, quality)
		if ok and type(cr) == "number" then r, g, b = cr, cg, cb end
	end
	if not r then return Theme.Hex("item") end
	return ("ff%02x%02x%02x"):format(floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5))
end

local function itemName(id)
	local DB = ns.ItemDB
	local name = DB and DB.ItemName and DB.ItemName(id)
	if not name and C_Item and C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, id)
		if ok and type(n) == "string" then name = n end
	end
	return name or (L["Item"] .. " " .. id)
end

local function itemQuality(id)
	local DB = ns.ItemDB
	local rec = DB and DB.Get and DB.Get(id)
	return rec and rec.quality or nil
end

-- The pick's gain: Forever Leveling BiS's in its score points ("+6.1 (+8%)")
-- while its scores decide, else the percent; "new" for an empty slot.
local function gainText(e)
	local G = ns.Gear
	if e.flbis and e.delta and not e.empty then return (G.PointsText(e.delta, e.pct)) end
	return e.pct and (G.GainText(e.pct)) or L["new"]
end

-- Under the item's lines: what a click does, in the look's muted ink as it
-- reads on the game's dark tooltip (Theme.TipColor).
local function clickHint(tip)
	local r, g, b = Theme.TipColor("textMuted")
	tip:AddLine(L["Click: choose the stat weights"], r, g, b)
end

local function onEnter(self)
	local e = self.psEntry
	if not e then return end
	W.ItemTip(self, e.id, clickHint)
	if UI.GuideFrame and UI.GuideFrame.HoverIn then UI.GuideFrame.HoverIn() end
end

local function onLeave(self)
	if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
end

local function onClick(self)
	local e = self.psEntry
	if not e or W.ItemClick(e.id) then return end
	local Gear = ns.Gear
	if Gear and Gear.ShowWeightsSetting then Gear.ShowWeightsSetting() end
end

local function frameOf(row)
	local f = row.psGearPick
	if f then return f end
	f = CreateFrame("Button", nil, row)
	f:SetHeight(LINE_H)
	f.Chevron = f:CreateTexture(nil, "ARTWORK")
	f.Chevron:SetTexture(Theme.Media("chevron-up"))
	f.Chevron:SetSize(CHEVRON, CHEVRON)
	f.Chevron:SetPoint("LEFT", f, "LEFT", 0, 0)
	W.Color(f.Chevron, "success")
	f.Text = W.Text(f, "small", "textDim")
	f.Gain = W.Text(f, "small", "success")
	f:SetScript("OnEnter", onEnter)
	f:SetScript("OnLeave", onLeave)
	f:SetScript("OnClick", ns.Hook("click GearPick f", onClick))
	f:Hide()
	row.psGearPick = f
	return f
end


---------------------------------------------------------------------------
-- The reward choices, to choose one ahead (QoL/RewardPicks.lua)
---------------------------------------------------------------------------

local function picks()
	local P = ns.QoL and ns.QoL.RewardPicks
	return P and P.On() and P or nil
end

-- The choices to show under an open turn-in goal: { itemID, ... } or nil.
local function choicesFor(goal)
	local P = picks()
	if not (P and goal.t == "turnin" and goal.quest) then return nil end
	if goal.status == "done" or goal.status == "skipped" then return nil end
	local list = P.Choices(goal.quest)
	return list and #list >= 2 and list or nil
end
GP.ChoicesFor = choicesFor

-- itemID -> true for the choices Gear calls an upgrade (gear advice on).
local function upgradesOf(goal)
	local out = {}
	local Gear = ns.Gear
	if not (Gear and Gear.QuestPick and Gear.IsEnabled() and ns.Get("gear.rewards")) then return out end
	local pick = Gear.QuestPick(goal.quest)
	for _, c in ipairs(pick and pick.choices or {}) do
		if c.id and c.upgrade and (c.delta or 0) > 0 then out[c.id] = true end
	end
	return out
end

local function sellPrice(id)
	local get = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	if not get then return nil end
	local ok, name, _, _, _, _, _, _, _, _, _, price = pcall(get, id)
	if not (ok and name) then return nil end
	return type(price) == "number" and price or nil
end

-- itemID -> true for the choices that sell for the most, as the panel's coin:
-- once every price is known and one of them is above nothing.
local function dearestOf(list)
	local top, prices = 0, {}
	for i, id in ipairs(list) do
		local p = sellPrice(id)
		if not p then return {} end
		prices[i] = p
		if p > top then top = p end
	end
	local out = {}
	if top == 0 then return out end
	for i, id in ipairs(list) do
		if prices[i] == top then out[id] = true end
	end
	return out
end

-- The choice "Take the best reward" (qol.rewardAutoPick) would take at the
-- reward panel, by its ranking (QoL/Rewards.lua): itemID or nil (off, or
-- not every item known yet).
local function autoPickOf(list)
	local QoL = ns.QoL
	local R = QoL and QoL.Rewards
	if not (R and R.BestOf and QoL.On("rewardAutoPick")) then return nil end
	return R.BestOf(list)
end

local function itemIcon(id)
	local get = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
	local ok, icon = false, nil
	if get then ok, icon = pcall(get, id) end
	return ok and icon or 134400 -- the question mark while the item loads
end

local function choiceHint(tip, chosen)
	local r, g, b = Theme.TipColor("textMuted")
	tip:AddLine(chosen and L["Click: let this choice go"] or L["Click: choose this reward for the turn-in"], r, g, b)
end

local function onChoiceEnter(self)
	if not self.psItem then return end
	local chosen = self.psChosen
	W.ItemTip(self, self.psItem, function(tip) choiceHint(tip, chosen) end)
	if UI.GuideFrame and UI.GuideFrame.HoverIn then UI.GuideFrame.HoverIn() end
end

local function onChoiceClick(self)
	local id, quest = self.psItem, self.psQuest
	if not (id and quest) or W.ItemClick(id) then return end
	local P = picks()
	if not P then return end
	if P.Get(quest) == id then P.Clear(quest) else P.Set(quest, id) end
	if GameTooltip and GameTooltip:IsOwned(self) then onChoiceEnter(self) end
end

local function paintMarks(b)
	local r, g, bl = Theme.Color("success")
	b.Up:SetVertexColor(r, g, bl, 1)
	r, g, bl = Theme.Accent()
	b.Coin:SetVertexColor(r, g, bl, 1)
	for k = 1, 4 do b.Ring[k]:SetVertexColor(r, g, bl, 1) end
end

local function ringEdges(b)
	local e = {}
	for k = 1, 4 do
		local t = b:CreateTexture(nil, "OVERLAY", nil, 1)
		t:SetTexture(Theme.Media("white"))
		e[k] = t
	end
	local out, w = STRIP_RING, STRIP_RING
	e[1]:SetPoint("TOPLEFT", b, "TOPLEFT", -out, out); e[1]:SetPoint("TOPRIGHT", b, "TOPRIGHT", out, out); e[1]:SetHeight(w)
	e[2]:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", -out, -out); e[2]:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", out, -out); e[2]:SetHeight(w)
	e[3]:SetPoint("TOPLEFT", e[1], "BOTTOMLEFT"); e[3]:SetPoint("BOTTOMLEFT", e[2], "TOPLEFT"); e[3]:SetWidth(w)
	e[4]:SetPoint("TOPRIGHT", e[1], "BOTTOMRIGHT"); e[4]:SetPoint("BOTTOMRIGHT", e[2], "TOPRIGHT"); e[4]:SetWidth(w)
	return e
end

local function choiceButton(s, i)
	local b = s.Buttons[i]
	if b then return b end
	b = CreateFrame("Button", nil, s)
	b:SetSize(STRIP, STRIP)
	b.Icon = b:CreateTexture(nil, "ARTWORK")
	b.Icon:SetAllPoints()
	b.Icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	b.Ring = ringEdges(b)
	b.Up = b:CreateTexture(nil, "OVERLAY", nil, 2)
	b.Up:SetSize(STRIP_BADGE, STRIP_BADGE)
	b.Up:SetPoint("TOPLEFT", b, "TOPLEFT", -STRIP_RING, STRIP_RING)
	b.Up:SetTexture(Theme.Media("qol-upgrade"))
	b.Coin = b:CreateTexture(nil, "OVERLAY", nil, 2)
	b.Coin:SetSize(STRIP_BADGE, STRIP_BADGE)
	b.Coin:SetPoint("TOPRIGHT", b, "TOPRIGHT", STRIP_RING, STRIP_RING)
	b.Coin:SetTexture(Theme.Media("qol-coin"))
	b:SetHighlightTexture(Theme.Media("white"))
	local hl = b:GetHighlightTexture()
	if hl then hl:SetAlpha(0.15) end
	b:SetScript("OnEnter", onChoiceEnter)
	b:SetScript("OnLeave", onLeave)
	b:SetScript("OnClick", ns.Hook("click GearPick choice", onChoiceClick))
	if i == 1 then
		b:SetPoint("LEFT", s, "LEFT", STRIP_RING, 0)
	else
		b:SetPoint("LEFT", s.Buttons[i - 1], "RIGHT", STRIP_GAP, 0)
	end
	s.Buttons[i] = b
	return b
end

local function stripOf(row)
	local s = row.psRewardChoices
	if s then return s end
	s = CreateFrame("Frame", nil, row)
	s:SetHeight(STRIP + 2 * STRIP_RING)
	s.Buttons = {}
	s.Text = W.Text(s, "small", "textMuted")
	s.Text:SetJustifyH("LEFT")
	s.Text:SetWordWrap(false)
	s:Hide()
	row.psRewardChoices = s
	return s
end

local function hideStrip(row)
	local s = row.psRewardChoices
	if s then
		s.psCount = nil
		s:Hide()
	end
end

local function paintStrip(row, goal)
	local list = choicesFor(goal)
	if not list then return hideStrip(row) end
	local s = stripOf(row)
	local chosen = ns.QoL.RewardPicks.Get(goal.quest)
	-- No choice made: the one auto-pick would take wears the same frame.
	local auto = not chosen and autoPickOf(list) or nil
	local framed = chosen or auto
	local up, dear = upgradesOf(goal), dearestOf(list)
	for i, id in ipairs(list) do
		local b = choiceButton(s, i)
		b.psItem, b.psQuest, b.psChosen = id, goal.quest, chosen == id
		b.Icon:SetTexture(itemIcon(id))
		-- A choice made: the others step back.
		b.Icon:SetDesaturated(chosen ~= nil and chosen ~= id)
		b.Icon:SetAlpha((chosen == nil or chosen == id) and 1 or 0.6)
		for k = 1, 4 do b.Ring[k]:SetShown(framed == id) end
		b.Up:SetShown(up[id] and true or false)
		b.Coin:SetShown(dear[id] and true or false)
		paintMarks(b)
		b:Show()
	end
	for i = #list + 1, #s.Buttons do
		s.Buttons[i].psItem = nil
		s.Buttons[i]:Hide()
	end
	s.psCount = #list
	if framed then
		s.Text:SetText((chosen and L["Your choice"] or L["Auto-pick"]) .. ": |c" .. qualityHex(itemQuality(framed)) .. itemName(framed) .. "|r")
	else
		s.Text:SetText(L["Choose a reward ahead"])
	end
	s:Show()
end

local function measureStrip(row, width, h, above)
	local s = row.psRewardChoices
	if not (s and s:IsShown() and s.psCount) then return h, above end
	s:ClearAllPoints()
	s:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -GAP)
	s:SetWidth(width)
	local x = STRIP_RING + s.psCount * (STRIP + STRIP_GAP) + 4
	s.Text:ClearAllPoints()
	s.Text:SetPoint("LEFT", s, "LEFT", x, 0)
	s.Text:SetWidth(max(20, width - x))
	return h + GAP + STRIP + 2 * STRIP_RING, s
end

function GP.Paint(row, goal)
	paintStrip(row, goal)
	GP.PaintPick(row, goal)
end

function GP.PaintPick(row, goal)
	local pick = pickFor(goal)
	if not pick then
		if row.psGearPick then
			row.psGearPick.psEntry = nil
			row.psGearPick:Hide()
		end
		return
	end
	local f = frameOf(row)
	local e = pick.entry
	f.psEntry = e
	local name = "|c" .. qualityHex(itemQuality(e.id)) .. itemName(e.id) .. "|r"
	f.Text:ClearAllPoints()
	if goal.t == "accept" then
		f.Chevron:Hide()
		f.Gain:Hide()
		f.Text:SetPoint("LEFT", f, "LEFT", 0, 0)
		f.Text:SetText(L["Reward"] .. ": " .. name .. " " .. gainText(e) .. " · " .. L["at turn-in"])
	elseif pick.upgrade then
		f.Chevron:Show()
		f.Text:SetPoint("LEFT", f.Chevron, "RIGHT", 4, 0)
		f.Text:SetText(name)
		f.Gain:SetText(gainText(e))
		f.Gain:Show()
	else
		f.Chevron:Hide()
		f.Text:SetPoint("LEFT", f, "LEFT", 0, 0)
		f.Text:SetText(L["Take"] .. " " .. name .. (pick.value and (" · " .. L["best vendor value"]) or ""))
		f.Gain:Hide()
	end
	f:Show()
end

function GP.Measure(row, width, h, above)
	h, above = GP.MeasurePick(row, width, h, above)
	return measureStrip(row, width, h, above)
end

function GP.MeasurePick(row, width, h, above)
	local f = row.psGearPick
	if not (f and f:IsShown() and f.psEntry) then return h, above end
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -GAP)
	f:SetWidth(width)
	local x = f.Chevron:IsShown() and (CHEVRON + 4) or 0
	local gainW = f.Gain:IsShown() and (f.Gain:GetStringWidth() + 8) or 0
	f.Text:SetWidth(max(20, width - x - gainW))
	local textW = math.min(f.Text:GetStringWidth(), width - x - gainW)
	f.Gain:ClearAllPoints()
	f.Gain:SetPoint("LEFT", f, "LEFT", x + textW + 8, 0)
	return h + GAP + LINE_H, f
end

-- A choice made or let go, or auto-pick turned on or off: the guide window shows it.
local function repaint()
	local GF = UI.GuideFrame
	if GF and GF.Update then GF.Update() end
end
ns.On("REWARD_PICKS_CHANGED", repaint)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol.rewardAutoPick" or path == "qol.rewardPreselect" then repaint() end
end)
