-- Class trainer panel (qol.trainerPanel, qol.trainerSaveRiding; plan logic in
-- QoL/Spells.lua): opens beside the game's ClassTrainerFrame at a class
-- trainer, listing what to buy now (and what to skip at this level), this
-- visit's total, the next training visits' costs, a warning when you will not
-- have enough gold for the next visit, and an optional riding savings line
-- (100g at 40, 1,000g at 60 — training alone, since the first mount is free).
--
--   UI.TrainerPanel.Show(docked) / .Hide() / .Layout()
--   UI.TrainerPanel.Frame() -> frame | nil
--   UI.TrainerPanel.Plan()  -> last rendered plan | nil

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L
local format, ipairs, max, ceil = string.format, ipairs, math.max, math.ceil

local TP = {}
UI.TrainerPanel = TP

local WIDTH = 340
local PAD = 18
local HEAD_H = 54
local ROW_H = 26
local ROW_H_SKIP = 36
local BODY_MAX = 250
local ICON = 20

local F
local lastPlan
local trainerHooked = false

local function Q() return ns.QoL end
local function S() local q = Q(); return q and q.Spells or nil end
local function on() local q = Q(); return q and q.On and q.On("trainerPanel") or false end

local function money(c)
	local SC = UI.SpellCards
	if SC and SC.Money then return SC.Money(c) end
	return ns.MoneyText(c)
end

local function colorText(token, str)
	return "|c" .. Theme.Hex(token) .. str .. "|r"
end

local function skipReasonText(reason)
	if reason == "skip" then return L["Not needed while leveling"] end
	if reason == "group" then return L["Group utility"] end
	if reason == "spec" then return L["Specific specs only"] end
	if reason == "situational" then return L["Situational while leveling"] end
	if reason == "kept" then return L["Lower rank kept on your bars"] end
	if reason == "unused" then return L["Your bars don't use it"] end
	return L["Skipped by you"]
end

local function spellLabel(item, curLevel)
	local label = item.name or ("#" .. tostring(item.id))
	if item.rank and item.rank > 0 then
		label = format(L["%s (Rank %d)"], label, item.rank)
	end
	if item.level and curLevel and item.level < curLevel then
		label = format(L["%s · Lv %d"], label, item.level)
	end
	return label
end

---------------------------------------------------------------------------
-- Frame construction
---------------------------------------------------------------------------

local function row(i)
	local r = F.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, F.Body)
	r:SetHeight(ROW_H)
	r:RegisterForClicks("LeftButtonUp")
	r:SetScript("OnClick", ns.Hook("click TrainerPanel r", function()
		local sp = S()
		local id = r.psSpellId
		if sp and id then
			sp.SetTrainerSkip(id, r.Check:GetChecked() and true or false)
		end
	end))

	r.Check = W.Checkbox(r, function(c)
		local sp = S()
		local id = r.psSpellId
		if sp and id then
			sp.SetTrainerSkip(id, not c:GetChecked())
		end
	end)
	r.Check:SetSize(18, 18)
	r.Check:SetPoint("LEFT", r, "LEFT", 0, 0)
	r.Check:SetChecked(true)
	r.Check:SetChecked(false)

	r.Spell = CreateFrame("Button", nil, r)
	r.Spell:SetSize(ICON, ICON)
	r.Spell:SetPoint("LEFT", r.Check, "RIGHT", 6, 0)
	r.Spell.Icon = r.Spell:CreateTexture(nil, "ARTWORK")
	r.Spell.Icon:SetAllPoints(r.Spell)
	r.Spell.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	r.Spell:SetScript("OnEnter", function(self)
		local item = r.psItem
		if not (item and item.id) then return end
		W.SpellTip(self, item.id, function(tip)
			if item.cost and item.cost > 0 then
				tip:AddLine(format(L["Training cost: %s"], money(item.cost)), 1, 1, 1)
			end
			if item.skipReason then
				tip:AddLine(skipReasonText(item.skipReason), 0.7, 0.7, 0.7)
			end
		end)
	end)
	r.Spell:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	r.Spell:SetScript("OnClick", ns.Hook("click TrainerPanel r.Spell", function()
		if r.psSpellId then W.SpellClick(r.psSpellId) end
	end))

	r.Cost = W.Text(r, "small", "textDim")
	r.Cost:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	r.Cost:SetJustifyH("RIGHT")
	r.Cost:SetWordWrap(false)

	r.Name = W.Text(r, "small", "text")
	r.Name:SetPoint("LEFT", r.Spell, "RIGHT", 6, 0)
	r.Name:SetPoint("RIGHT", r.Cost, "LEFT", -8, 0)
	r.Name:SetJustifyH("LEFT")
	r.Name:SetWordWrap(false)

	r.Reason = W.Text(r, "caption", "textDim")
	r.Reason:SetJustifyH("LEFT")
	r.Reason:SetWordWrap(false)
	r.Reason:Hide()

	F.rows[i] = r
	return r
end

local function build()
	F = CreateFrame("Frame", "PolestarTrainerPanel", ns.UIParent)
	F:SetFrameStrata("MEDIUM")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	F:SetPoint("CENTER", UIParent, "CENTER", 220, 40)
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

	F.Stripe = head:CreateTexture(nil, "BORDER", nil, 2)
	F.Stripe:SetTexture(Theme.Media("white"))
	F.Stripe:SetWidth(3)
	F.Stripe:SetPoint("TOPLEFT", head, "TOPLEFT", 0, 0)
	F.Stripe:SetPoint("BOTTOMLEFT", head, "BOTTOMLEFT", 0, 0)

	F.Close = W.IconButton(head, "close", 26, L["Close"], function() F:Hide() end, 14)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -10, -13)

	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("TOPLEFT", head, "TOPLEFT", PAD, -10)
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Title:SetJustifyH("LEFT")
	F.Title:SetWordWrap(false)
	F.Title:SetText(L["Class training"])

	F.Sub = W.Text(head, "small", "textDim")
	F.Sub:SetPoint("TOPLEFT", F.Title, "BOTTOMLEFT", 0, -2)
	F.Sub:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Sub:SetJustifyH("LEFT")
	F.Sub:SetWordWrap(false)

	F.Scroll = W.Scroll(F)
	F.Scroll:SetWidth(WIDTH - PAD * 2)
	F.Body = F.Scroll.Child
	F.Body:SetWidth(WIDTH - PAD * 2)

	F.BuyHead = W.Text(F.Body, "caption", "textDim")
	F.BuyHead:SetJustifyH("LEFT")
	F.BuyHead:SetWordWrap(false)
	F.BuyHead:SetText(L["BUY NOW"])

	F.SkipHead = W.Text(F.Body, "caption", "textDim")
	F.SkipHead:SetJustifyH("LEFT")
	F.SkipHead:SetWordWrap(false)
	F.SkipHead:SetText(L["SKIP AT THIS LEVEL"])

	F.Empty = W.Text(F, "note", "textDim")
	F.Empty:SetWidth(WIDTH - PAD * 2)
	F.Empty:SetJustifyH("LEFT")
	F.Empty:SetWordWrap(true)
	F.Empty:SetText(L["Nothing new to train at this level."])

	F.Div1 = W.Divider(F)

	F.VisitTotal = W.Text(F, "label", "text")
	F.VisitTotal:SetWidth(WIDTH - PAD * 2)
	F.VisitTotal:SetJustifyH("LEFT")
	F.VisitTotal:SetWordWrap(true)

	F.Warning = W.Text(F, "small", "warning")
	F.Warning:SetWidth(WIDTH - PAD * 2)
	F.Warning:SetJustifyH("LEFT")
	F.Warning:SetWordWrap(true)

	F.NextHead = W.Text(F, "caption", "textDim")
	F.NextHead:SetWidth(WIDTH - PAD * 2)
	F.NextHead:SetJustifyH("LEFT")
	F.NextHead:SetWordWrap(false)
	F.NextHead:SetText(L["NEXT VISITS"])

	F.NextLines = {}
	for i = 1, 3 do
		local t = W.Text(F, "small", "textDim")
		t:SetWidth(WIDTH - PAD * 2)
		t:SetJustifyH("LEFT")
		t:SetWordWrap(true)
		F.NextLines[i] = t
	end

	F.Div2 = W.Divider(F)

	F.RidingRow = CreateFrame("Button", nil, F)
	F.RidingRow:SetHeight(20)
	F.RidingRow:RegisterForClicks("LeftButtonUp")
	F.RidingRow:SetScript("OnClick", ns.Hook("click TrainerPanel F.RidingRow", function()
		ns.Set("qol.trainerSaveRiding", not Q().On("trainerSaveRiding"))
	end))
	F.RidingCheck = W.Checkbox(F.RidingRow, function(c)
		ns.Set("qol.trainerSaveRiding", c:GetChecked() and true or false)
	end)
	F.RidingCheck:SetSize(18, 18)
	F.RidingCheck:SetPoint("LEFT", F.RidingRow, "LEFT", 0, 0)
	F.RidingCheck:SetChecked(true)
	F.RidingCheck:SetChecked(false)
	F.RidingLabel = W.Text(F.RidingRow, "small", "text")
	F.RidingLabel:SetPoint("LEFT", F.RidingCheck, "RIGHT", 6, 0)
	F.RidingLabel:SetPoint("RIGHT", F.RidingRow, "RIGHT", 0, 0)
	F.RidingLabel:SetJustifyH("LEFT")
	F.RidingLabel:SetWordWrap(false)
	F.RidingLabel:SetText(L["Set aside for riding"])

	F.RidingLine = W.Text(F, "small", "textDim")
	F.RidingLine:SetWidth(WIDTH - PAD * 2)
	F.RidingLine:SetJustifyH("LEFT")
	F.RidingLine:SetWordWrap(true)

	F.rows = {}
	F:SetScript("OnShow", function(self) Anim.To(self, "alpha", 0, 1, Anim.FAST, "out") end)
	ns.CloseOnEscape("PolestarTrainerPanel")
	if ns.Gamepad and ns.Gamepad.Register then ns.Gamepad.Register(F, {}) end
end

---------------------------------------------------------------------------
-- Layout
---------------------------------------------------------------------------

local function placeRow(r, item, curLevel, y, checked)
	r.psItem = item
	r.psSpellId = item.id
	r.Check:SetChecked(checked)
	r.Spell.Icon:SetTexture(item.icon or 134400)
	r.Name:SetText(spellLabel(item, curLevel))
	r.Cost:SetText(money(item.cost))
	W.Color(r.Name, checked and "text" or "textDim")
	local showReason = (not checked) and item.skipReason ~= nil
	local h = showReason and ROW_H_SKIP or ROW_H
	r:SetHeight(h)
	r.Name:ClearAllPoints()
	if showReason then
		r.Name:SetPoint("TOPLEFT", r.Spell, "TOPRIGHT", 6, 3)
		r.Name:SetPoint("RIGHT", r.Cost, "LEFT", -8, 0)
		r.Reason:SetText(skipReasonText(item.skipReason))
		r.Reason:ClearAllPoints()
		r.Reason:SetPoint("TOPLEFT", r.Name, "BOTTOMLEFT", 0, -1)
		r.Reason:SetPoint("RIGHT", r.Cost, "LEFT", -8, 0)
		r.Reason:Show()
	else
		r.Name:SetPoint("LEFT", r.Spell, "RIGHT", 6, 0)
		r.Name:SetPoint("RIGHT", r.Cost, "LEFT", -8, 0)
		r.Reason:Hide()
	end
	r:SetAlpha(checked and 1 or 0.7)
	r:ClearAllPoints()
	r:SetPoint("TOPLEFT", F.Body, "TOPLEFT", 0, -y)
	r:SetPoint("TOPRIGHT", F.Body, "TOPRIGHT", -W.ScrollBarRoom(F.Scroll), -y)
	r:Show()
	return y + h + 2
end

function TP.Layout()
	if not (F and F:IsShown()) then return end
	local sp = S()
	if not (sp and sp.TrainerPlan) then return end

	local plan = sp.TrainerPlan()
	lastPlan = plan

	-- Header accent in class color.
	local r, g, b = Theme.ClassColor(plan.class)
	if not r then r, g, b = Theme.Accent() end
	F.Stripe:SetVertexColor(r, g, b, 1)
	local className = (UI.ClassName and plan.class and UI.ClassName(plan.class)) or (plan.class or "")
	F.Sub:SetText(className ~= "" and format(L["Level %d · %s"], plan.level, className) or format(L["Level %d"], plan.level))

	local top = HEAD_H + 10
	local hasSpells = (#plan.buy + #plan.skip) > 0
	local rowIdx = 0
	local by = 0

	F.BuyHead:SetShown(#plan.buy > 0)
	if #plan.buy > 0 then
		F.BuyHead:ClearAllPoints()
		F.BuyHead:SetPoint("TOPLEFT", F.Body, "TOPLEFT", 0, -by)
		by = by + 16
		for _, item in ipairs(plan.buy) do
			rowIdx = rowIdx + 1
			by = placeRow(row(rowIdx), item, plan.level, by, true)
		end
	end

	F.SkipHead:SetShown(#plan.skip > 0)
	if #plan.skip > 0 then
		if #plan.buy > 0 then by = by + 6 end
		F.SkipHead:ClearAllPoints()
		F.SkipHead:SetPoint("TOPLEFT", F.Body, "TOPLEFT", 0, -by)
		by = by + 16
		for _, item in ipairs(plan.skip) do
			rowIdx = rowIdx + 1
			by = placeRow(row(rowIdx), item, plan.level, by, false)
		end
	end

	for i = rowIdx + 1, #F.rows do F.rows[i]:Hide() end

	F.Empty:SetShown(not hasSpells)
	F.Scroll:SetShown(hasSpells)
	local y = top
	if hasSpells then
		local view = math.min(by, BODY_MAX)
		F.Scroll:ClearAllPoints()
		F.Scroll:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
		F.Scroll:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -y)
		F.Scroll:SetSize(WIDTH - PAD * 2, max(1, view))
		F.Body:SetWidth(WIDTH - PAD * 2)
		W.SetScrollContent(F.Scroll, by, view)
		ns.After(0, function()
			if F and F:IsShown() and F.Scroll and F.Scroll.UpdateScrollChildRect then
				F.Scroll:UpdateScrollChildRect()
			end
		end)
		y = y + view + 8
	else
		F.Empty:ClearAllPoints()
		F.Empty:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
		y = y + ceil(F.Empty:GetStringHeight()) + 10
	end

	-- Divider + visit total.
	F.Div1:ClearAllPoints()
	F.Div1:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
	F.Div1:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -y)
	y = y + 9

	if #plan.buy > 0 then
		local line = format(L["This visit (%d): %s"], #plan.buy, money(plan.buyCost))
		if plan.skipCost > 0 then
			line = format(L["%s (skipping %s)"], line, money(plan.skipCost))
		end
		F.VisitTotal:SetText(colorText(plan.shortNow > 0 and "warning" or "success", line))
		F.VisitTotal:ClearAllPoints()
		F.VisitTotal:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
		F.VisitTotal:Show()
		y = y + ceil(F.VisitTotal:GetStringHeight()) + 6
	elseif #plan.skip > 0 then
		F.VisitTotal:SetText(format(L["This visit: %s (all %d skipped)"], money(0), #plan.skip))
		W.Color(F.VisitTotal, "textDim")
		F.VisitTotal:ClearAllPoints()
		F.VisitTotal:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
		F.VisitTotal:Show()
		y = y + ceil(F.VisitTotal:GetStringHeight()) + 6
	else
		F.VisitTotal:Hide()
	end

	-- Warning when you can't afford this visit, the next visit, or dip into riding fund.
	local warn
	if plan.shortNow > 0 then
		warn = format(L["Short %s for this visit (you have %s)."], money(plan.shortNow), money(plan.money))
	elseif plan.shortNext > 0 then
		warn = format(L["Not enough left for Level %d: %s left, %s short."], plan.nextVisit.level, money(max(0, plan.afterBuy)), money(plan.shortNext))
	elseif plan.riding and plan.riding.dips then
		warn = format(L["Buying all dips %s into your Level %d riding fund."], money(plan.riding.short), plan.riding.level)
	end
	F.Warning:SetShown(warn ~= nil)
	if warn then
		F.Warning:SetText(warn)
		W.Color(F.Warning, "warning")
		F.Warning:ClearAllPoints()
		F.Warning:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
		y = y + ceil(F.Warning:GetStringHeight()) + 8
	end

	-- Next visits.
	local hasNext = #plan.nextVisits > 0
	F.NextHead:SetShown(hasNext)
	if hasNext then
		F.NextHead:ClearAllPoints()
		F.NextHead:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
		y = y + 16
	end
	for i = 1, #F.NextLines do
		local line = F.NextLines[i]
		local v = plan.nextVisits[i]
		if v then
			local txt = v.count == 1
				and format(L["Level %d (1 spell): %s"], v.level, money(v.cost))
				or format(L["Level %d (%d spells): %s"], v.level, v.count, money(v.cost))
			line:SetText(txt)
			if i == 1 and plan.shortNext > 0 then
				W.Color(line, "warning")
			elseif i == 1 then
				W.Color(line, "text")
			else
				W.Color(line, "textDim")
			end
			line:ClearAllPoints()
			line:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
			line:Show()
			y = y + ceil(line:GetStringHeight()) + 3
		else
			line:Hide()
		end
	end
	if hasNext then y = y + 5 end

	-- Riding savings toggle + line (when riding is not yet maxed).
	local ridingTarget = sp.RidingTarget and sp.RidingTarget(plan.level) or nil
	local showRidingSection = ridingTarget ~= nil
	F.Div2:SetShown(showRidingSection)
	F.RidingRow:SetShown(showRidingSection)
	if showRidingSection then
		F.Div2:ClearAllPoints()
		F.Div2:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
		F.Div2:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -y)
		y = y + 8

		F.RidingCheck:SetChecked(Q().On("trainerSaveRiding"))
		F.RidingRow:ClearAllPoints()
		F.RidingRow:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
		F.RidingRow:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -y)
		y = y + 22

		if plan.riding then
			local rt = plan.riding
			local rtxt
			if rt.short == 0 then
				rtxt = format(L["Riding at %d (%s): covered (%s to spare)."], rt.level, money(rt.cost), money(rt.afterBuy - rt.cost))
				W.Color(F.RidingLine, "success")
			else
				rtxt = format(L["Riding at %d (%s): %s left after visit, %s to go."], rt.level, money(rt.cost), money(rt.afterBuy), money(rt.short))
				W.Color(F.RidingLine, rt.dips and "warning" or "textDim")
			end
			F.RidingLine:SetText(rtxt)
			F.RidingLine:ClearAllPoints()
			F.RidingLine:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -y)
			F.RidingLine:Show()
			y = y + ceil(F.RidingLine:GetStringHeight()) + 4
		else
			F.RidingLine:Hide()
		end
	else
		F.RidingLine:Hide()
	end

	F:SetHeight(y + PAD - 4)
end

---------------------------------------------------------------------------
-- Show / hide / docking
---------------------------------------------------------------------------

local function dockToTrainer()
	local tf = ClassTrainerFrame
	if tf and tf:IsShown() then
		F.psDocked = true
		F:ClearAllPoints()
		F:SetPoint("TOPLEFT", tf, "TOPRIGHT", 8, 0)
		if not trainerHooked and tf.HookScript then
			trainerHooked = true
			tf:HookScript("OnHide", function()
				if F and F.psDocked then
					F.psDocked = nil
					F:Hide()
				end
			end)
		end
	else
		F.psDocked = nil
		F:ClearAllPoints()
		F:SetPoint("CENTER", UIParent, "CENTER", 220, 40)
	end
end

function TP.Show(docked)
	if not F then build() end
	if docked then
		dockToTrainer()
		F.psFromTrainer = true
	else
		F.psDocked = nil
		F.psFromTrainer = nil
		F:ClearAllPoints()
		F:SetPoint("CENTER", UIParent, "CENTER", 220, 40)
	end
	F:Show()
	TP.Layout()
end

function TP.Hide()
	if F then
		F.psDocked = nil
		F.psFromTrainer = nil
		F:Hide()
	end
end

function TP.Frame() return F end
function TP.Plan() return lastPlan end

---------------------------------------------------------------------------
-- Events and slash command
---------------------------------------------------------------------------

local relayoutDue = false
local function relayoutSoon()
	if relayoutDue or not (F and F:IsShown()) then return end
	relayoutDue = true
	ns.After(0.05, function()
		relayoutDue = false
		TP.Layout()
	end)
end

ns.RegisterEvent("TRAINER_SHOW", function()
	ns.After(0, function()
		if not on() or ns.Hidden() then return end
		local sp = S()
		if not (sp and sp.IsClassTrainerOpen and sp.IsClassTrainerOpen()) then return end
		TP.Show(true)
	end)
end)

ns.RegisterEvent("TRAINER_CLOSED", function()
	if F and (F.psDocked or F.psFromTrainer) then TP.Hide() end
end)

for _, event in ipairs({ "TRAINER_UPDATE", "PLAYER_MONEY", "LEARNED_SPELL_IN_TAB", "SPELLS_CHANGED" }) do
	ns.RegisterEvent(event, relayoutSoon)
end

ns.On("TRAINER_PLAN_CHANGED", function()
	if F and F:IsShown() then TP.Layout() end
end)

ns.On("SETTING_CHANGED", function(path)
	if not (path == "" or path == "qol" or path == "qol.trainerPanel" or path == "qol.trainerSaveRiding" or path == "ui.mode") then return end
	if not on() then
		if F and (F.psDocked or F.psFromTrainer or (ns.LiteMode and ns.LiteMode())) then TP.Hide() end
		return
	end
	if F and F:IsShown() then TP.Layout() end
end)

ns.RegisterCommand("train", function() TP.Show(false) end, L["Show the class trainer plan"])
