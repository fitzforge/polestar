-- Merchant: buy what the current step's buy goals still need (qol.buyGoals,
-- default off), from a merchant that sells it for money. Runs after selling
-- and repairing (QoL/Vendor.lua calls Buy.Run), so the sale pays for it, and
-- Shift skips it with them. What is still needed is the goal's count less
-- what the bags hold and what is still on its way from an earlier purchase
-- (opening the merchant again before it lands buys nothing twice). Goods sold
-- in stacks are bought in whole stacks, each call within the merchant's stack
-- limit, and limited stock and your money cap the rest. The client's source
-- does not say whether stock counts items or purchases; it is read as items
-- rounded down to whole purchases, at least one while any is left. Goods for
-- other currencies or items are left alone, and so are optional goals and a
-- goal that would cost over MAX_SPEND, or take one visit's buying over it
-- (it says so). Only Polestar's own guides spend your money: a community or
-- imported guide's buy goals are named with their cost for you to buy (its
-- author is a stranger). Prints what was bought
-- once it lands in the bags (a refused purchase never is), and what money
-- was short for.
--
-- Client: GetMerchantNumItems, GetMerchantItemID, C_MerchantFrame.GetItemInfo
-- (else GetMerchantItemInfo), GetMerchantItemMaxStack, BuyMerchantItem (Forever Vanilla MerchantFrame.lua:
-- a split buys whole stacks, BuyMerchantItem(index, items)).

local ADDON, ns = ...
local L = ns.L
local QoL = ns.QoL
local Client = QoL.Client

local format, ceil, floor, min, max, ipairs = string.format, math.ceil, math.floor, math.min, math.max, ipairs

local Buy = {}
QoL.Buy = Buy

local LAND_WAIT = 1
local PENDING_WAIT = 5    -- a purchase not landed by then was refused
-- A goal that would cost more is left to you: the required mounts (200g).
-- The dearest other buy goal in the guides is a profession's thread, ~24g.
local MAX_SPEND = 500000  -- 50g

local pending = {}        -- itemID -> { before, items, at }: bought, not landed
local open, dismissed = false, false
local panel

-- Items of `id` bought and not in the bags yet.
local function onTheWay(id)
	local p = pending[id]
	if not p then return 0 end
	local left = p.before + p.items - Client.ItemCount(id)
	if left <= 0 or GetTime() - p.at > PENDING_WAIT then
		pending[id] = nil
		return 0
	end
	return left
end

-- Whether the current guide is one of Polestar's own (the official pack,
-- Core/Guides.lua): only those buy by themselves.
local function ownGuide()
	local E, G = ns.Engine, ns.Guides
	local guide = E and E.GetGuide and E.GetGuide()
	local pack = guide and G and G.Pack and G.Pack(guide.pack)
	return type(pack) == "table" and pack.official == true
end

-- itemID -> { count, name }: the most any open buy goal of the step asks for.
local function wanted(includeOptional)
	local view, raw = QoL.CurrentStep()
	if not (view and raw) then return nil end
	local out
	for g, gv in ipairs(view.goals) do
		local goal = raw[g]
		if goal and goal.t == "buy" and goal.item and (includeOptional or not goal.optional) and QoL.Open(gv) then
			out = out or {}
			local w = out[goal.item]
			local count = goal.count or 1
			if not w or count > w.count then out[goal.item] = { count = count, name = goal.itemName } end
		end
	end
	return out
end

-- What to buy for `need` items sold `perStack` to a purchase at `price`:
-- whole purchases, within stock (`numAvailable`, -1 unlimited) and `money`.
-- Returns items and their cost, then the items money did not cover and
-- their cost (0, 0 when it did).
function Buy.Plan(need, price, perStack, numAvailable, money)
	local stacks = ceil(need / perStack)
	if numAvailable and numAvailable >= 0 then
		stacks = min(stacks, numAvailable > 0 and max(1, floor(numAvailable / perStack)) or 0)
	end
	local afford = floor(money / price)
	local short = stacks > afford and stacks - afford or 0
	stacks = stacks - short
	return stacks * perStack, stacks * price, short * perStack, short * price
end

-- name, price, perStack, numAvailable, hasExtendedCost of merchant slot i:
-- C_MerchantFrame.GetItemInfo (MerchantItemInfo) where the client has it,
-- as retail does since 11.0.5 and Forever does; GetMerchantItemInfo is
-- the fallback for a client without it.
local function itemInfo(i)
	local M = C_MerchantFrame
	if M and M.GetItemInfo then
		local info = M.GetItemInfo(i)
		if not info then return nil end
		return info.name, info.price, info.stackCount, info.numAvailable, info.hasExtendedCost
	end
	local name, _, price, perStack, numAvailable, _, _, extendedCost = GetMerchantItemInfo(i)
	return name, price, perStack, numAvailable, extendedCost
end
Buy.ItemInfo = itemInfo
Buy.OnTheWay = onTheWay
Buy.MAX_SPEND = MAX_SPEND

-- Buys `items` of merchant slot i (item `id`, `name`; `price` per purchase
-- of `perStack`) in purchases within the merchant's stack limit, and prints
-- what lands. One record per item while purchases are on their way: a later
-- one adds to it, and each landing reports only the items not reported yet,
-- so none is counted twice and a refused purchase is never reported.
function Buy.Purchase(i, id, name, items, price, perStack)
	local maxStack = GetMerchantItemMaxStack(i) or perStack
	local per = maxStack >= perStack and (maxStack - maxStack % perStack) or perStack
	local left = items
	while left > 0 do
		local n = min(left, per)
		BuyMerchantItem(i, n)
		left = left - n
	end
	local p = onTheWay(id) > 0 and pending[id]
	if p then
		p.items, p.at = p.items + items, GetTime()
	else
		p = { before = Client.ItemCount(id), items = items, at = GetTime(), reported = 0 }
		pending[id] = p
	end
	if C_Timer and C_Timer.After then
		local function report()
			local got = min(Client.ItemCount(id) - p.before, p.items) - p.reported
			if got > 0 then
				p.reported = p.reported + got
				ns.Notice(format(L["Bought %d %s for %s."], got, name, QoL.Money(got * price / perStack)))
			end
			-- Some not landed yet: look again while they still may.
			if p.reported < p.items and GetTime() - p.at < PENDING_WAIT then
				ns.After(LAND_WAIT, report)
			end
		end
		ns.After(LAND_WAIT, report)
	end
end

function Buy.Run()
	if not QoL.On("buyGoals") then return end
	local want = wanted()
	if not want then return end
	local own = ownGuide()
	local money = Client.Money()
	local spent = 0
	for i = 1, GetMerchantNumItems() do
		local id = GetMerchantItemID(i)
		local w = id and want[id]
		if w then
			want[id] = nil
			local name, price, perStack, numAvailable, extendedCost = itemInfo(i)
			name = w.name or name or ("item " .. id)
			local need = w.count - Client.ItemCount(id) - onTheWay(id)
			if need > 0 and not extendedCost and (price or 0) > 0 then
				perStack = (perStack and perStack > 0) and perStack or 1
				local items, cost, shortItems, shortCost = Buy.Plan(need, price, perStack, numAvailable, money)
				-- The whole goal, not only what this visit's stock covers:
				-- a merchant with fewer in stock must not split a dear goal.
				local goalCost = ceil(need / perStack) * price
				-- And the whole visit: several dear goals at one merchant
				-- (a guide pack may list them) stop at the same cap. A
				-- guide not Polestar's own buys nothing: it says what to buy.
				if not own or goalCost > MAX_SPEND or spent + cost > MAX_SPEND then
					ns.Print(format(L["Left %d %s (%s) for you to buy."], need, name, QoL.Money(goalCost)))
					items, shortItems = 0, 0
				end
				if shortItems > 0 then
					ns.Print(format(L["Not enough money to buy %d %s (%s)."], shortItems, name, QoL.Money(shortCost)))
				end
				if items > 0 then
					Buy.Purchase(i, id, name, items, price, perStack)
					money = money - cost
					spent = spent + cost

				end
			end
		end
	end
end

---------------------------------------------------------------------------
-- Merchant buy panel: shows open buy goals sold by this merchant with
-- one-click Buy / Buy all buttons docked beside MerchantFrame.
---------------------------------------------------------------------------

-- Items this merchant sells that the current step's open buy goals still need.
function Buy.MerchantList()
	local out = {}
	if not open then return out end
	local want = wanted(true)
	if not want then return out end
	local money = Client.Money()
	for i = 1, (GetMerchantNumItems and GetMerchantNumItems() or 0) do
		local id = GetMerchantItemID(i)
		local w = id and want[id]
		if w then
			want[id] = nil
			local name, price, perStack, numAvailable, extendedCost = itemInfo(i)
			name = w.name or name or (L["Item"] .. " " .. id)
			local need = w.count - Client.ItemCount(id) - onTheWay(id)
			if need > 0 and not extendedCost and (price or 0) > 0 then
				perStack = (perStack and perStack > 0) and perStack or 1
				local items, cost, shortItems, shortCost = Buy.Plan(need, price, perStack, numAvailable, money)
				local goalCost = ceil(need / perStack) * price
				out[#out + 1] = {
					i = i, id = id, name = name, need = need, items = items, cost = cost,
					goalCost = goalCost, price = price, perStack = perStack,
					numAvailable = numAvailable, shortItems = shortItems, shortCost = shortCost,
				}
				money = money - cost
			end
		end
	end
	return out
end

function Buy.BuyItem(id)
	if not open then return end
	for _, e in ipairs(Buy.MerchantList()) do
		if e.id == id then
			if e.items > 0 then
				Buy.Purchase(e.i, e.id, e.name, e.items, e.price, e.perStack)
			elseif e.shortItems > 0 then
				ns.Print(format(L["Not enough money to buy %d %s (%s)."], e.shortItems, e.name, QoL.Money(e.shortCost)))
			end
			break
		end
	end
	Buy.UpdatePanel()
end

function Buy.BuyAll()
	if not open then return end
	for _, e in ipairs(Buy.MerchantList()) do
		if e.items > 0 then
			Buy.Purchase(e.i, e.id, e.name, e.items, e.price, e.perStack)
		end
		if e.shortItems > 0 then
			ns.Print(format(L["Not enough money to buy %d %s (%s)."], e.shortItems, e.name, QoL.Money(e.shortCost)))
		end
	end
	Buy.UpdatePanel()
end

local PANEL_W, PAD, HEAD_H, ROW_H, BODY_MAX, ICON = 320, 16, 44, 40, 260, 28
local DOT = "  \194\183  "

local function buildPanel()
	local W, Theme = ns.Widgets, ns.Theme
	if not (W and Theme and W.Button and W.Text and W.Scroll and W.IconButton) then return nil end
	local F = CreateFrame("Frame", "PolestarMerchantBuys", ns.UIParent or UIParent)
	F:SetFrameStrata("HIGH")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetWidth(PANEL_W)
	F:Hide()
	Theme.Skin(F, "window")

	local head = CreateFrame("Frame", nil, F)
	head:SetPoint("TOPLEFT", F, "TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -1)
	head:SetHeight(HEAD_H)
	F.Band = Theme.Band(head, "BACKGROUND", -5)
	F.Band:SetAllPoints(head)
	F.Band:SetTexCoord(Theme.BandCoords(PANEL_W - 2, HEAD_H))
	F.Close = W.IconButton(head, "close", 24, L["Close"], function()
		dismissed = true
		F:Hide()
	end, 12)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -10, -10)
	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("LEFT", head, "LEFT", PAD, 0)
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Title:SetJustifyH("LEFT")
	F.Title:SetWordWrap(false)
	F.Title:SetText(L["Guide buys"])

	F.Scroll = W.Scroll(F)
	F.Scroll:SetWidth(PANEL_W - PAD * 2)
	F.Body = F.Scroll.Child
	F.Body:SetWidth(PANEL_W - PAD * 2)
	F.BuyAll = W.Button(F, L["Buy"], Buy.BuyAll, { primary = true, height = 28 })
	F.rows = {}
	panel = F
	return F
end

local function panelRow(F, idx)
	local r = F.rows[idx]
	if r then return r end
	local W = ns.Widgets
	r = CreateFrame("Frame", nil, F.Body)
	r.Item = CreateFrame("Button", nil, r)
	r.Item:SetSize(ICON, ICON)
	r.Item:SetPoint("TOPLEFT", r, "TOPLEFT", 0, -5)
	r.Item.Icon = r.Item:CreateTexture(nil, "ARTWORK")
	r.Item.Icon:SetAllPoints(r.Item)
	r.Item.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	r.Item:SetScript("OnEnter", function(self) if self.psItem then W.ItemTip(self, self.psItem) end end)
	r.Item:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	r.Item:SetScript("OnClick", function(self) if self.psItem then W.ItemClick(self.psItem) end end)
	r.Buy = W.Button(r, L["Buy"], function(self)
		local p = self:GetParent()
		if p.psItem then Buy.BuyItem(p.psItem) end
	end, { height = 24 })
	r.Buy:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	r.Title = W.Text(r, "label", "text")
	r.Title:SetPoint("TOPLEFT", r.Item, "TOPRIGHT", 10, 0)
	r.Title:SetJustifyH("LEFT")
	r.Title:SetWordWrap(true)
	r.Sub = W.Text(r, "note", "textDim")
	r.Sub:SetPoint("TOPLEFT", r.Title, "BOTTOMLEFT", 0, -3)
	r.Sub:SetJustifyH("LEFT")
	r.Sub:SetWordWrap(true)
	F.rows[idx] = r
	return r
end

function Buy.UpdatePanel()
	if not open or dismissed or ns.Hidden() then
		if panel then panel:Hide() end
		return
	end
	local list = Buy.MerchantList()
	if #list == 0 then
		if panel then panel:Hide() end
		return
	end
	local F = panel or buildPanel()
	if not F then return end
	local W = ns.Widgets
	local multi = #list > 1
	local y, totalCost, canBuy = 0, 0, false
	local rightPad = W.ScrollBarRoom and W.ScrollBarRoom(F.Scroll) or 0
	for idx, e in ipairs(list) do
		local r = panelRow(F, idx)
		r.psItem, r.Item.psItem = e.id, e.id
		r.Item.Icon:SetTexture((ns.Compat and ns.Compat.ItemIcon and ns.Compat.ItemIcon(e.id)) or 134400)
		r.Title:SetText(format("%d %s", e.need, e.name))
		local sub = QoL.Money(e.goalCost)
		if e.numAvailable == 0 then
			sub = sub .. DOT .. L["Out of stock"]
		elseif e.shortItems > 0 then
			sub = sub .. DOT .. L["Not enough money"]
		end
		r.Sub:SetText(sub)
		r.Buy:SetShown(multi)
		r.Buy:SetEnabled(e.items > 0)
		local right = multi and r.Buy or r
		local point = multi and "LEFT" or "RIGHT"
		r.Title:SetPoint("RIGHT", right, point, multi and -8 or 0, 0)
		r.Sub:SetPoint("RIGHT", right, point, multi and -8 or 0, 0)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", F.Body, "TOPLEFT", 0, -y)
		r:SetPoint("TOPRIGHT", F.Body, "TOPRIGHT", -rightPad, -y)
		r:Show()
		local h = max(ROW_H, ceil(10 + r.Title:GetStringHeight() + r.Sub:GetStringHeight()))
		r:SetHeight(h)
		y = y + h + 6
		if e.items > 0 then
			totalCost = totalCost + e.cost
			canBuy = true
		end
	end
	for idx = #list + 1, #F.rows do F.rows[idx]:Hide() end

	local top = HEAD_H + 10
	local view = min(y, BODY_MAX)
	F.Scroll:ClearAllPoints()
	F.Scroll:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
	F.Scroll:SetSize(PANEL_W - PAD * 2, max(1, view))
	if W.SetScrollContent then W.SetScrollContent(F.Scroll, y, view) end

	local btnText
	if canBuy then
		btnText = multi and format(L["Buy all (%s)"], QoL.Money(totalCost)) or format(L["Buy (%s)"], QoL.Money(totalCost))
	else
		btnText = list[1].numAvailable == 0 and L["Out of stock"] or L["Not enough money"]
	end
	if W.SetButtonText and F.BuyAll.Label then W.SetButtonText(F.BuyAll, btnText) end
	F.BuyAll:SetEnabled(canBuy)
	F.BuyAll:ClearAllPoints()
	F.BuyAll:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -(top + view + 8))
	F:SetHeight(top + view + 8 + 28 + PAD)

	if MerchantFrame then
		F:ClearAllPoints()
		F:SetPoint("TOPLEFT", MerchantFrame, "TOPRIGHT", 8, 0)
	end
	local wasShown = F:IsShown()
	F:Show()
	if not wasShown and ns.After then
		ns.After(0, function() if F and F:IsShown() and F.Scroll and F.Scroll.UpdateScrollChildRect then F.Scroll:UpdateScrollChildRect() end end)
	end
end
local updateSoon = QoL.Coalesce(Buy.UpdatePanel)

ns.RegisterEvent("MERCHANT_SHOW", function()
	open, dismissed = true, false
	updateSoon()
end)
ns.RegisterEvent("MERCHANT_UPDATE", function() if open then updateSoon() end end)
ns.RegisterEvent("BAG_UPDATE_DELAYED", function() if open then updateSoon() end end)
ns.RegisterEvent("MERCHANT_CLOSED", function()
	open, dismissed = false, false
	if panel then panel:Hide() end
end)
ns.On("STEP_CHANGED", function() if open then updateSoon() end end)
ns.On("GUIDE_CHANGED", function() if open then updateSoon() end end)
ns.On("POLESTAR_HIDDEN", function() if open then updateSoon() end end)
