-- The item a guide row names (#4991): a Use row ("Use Toxin Extractor 0/5"), a collect row and the accept of a quest
-- an item starts ("in your bags, right-click it") wear the item's own icon (GF.GoalIcon, RowItems.Art), greyed while
-- the item is not in the bags. The icon hovers as the item does in the bags (the game's tooltip), a modified click on
-- it is the bags' one (Shift: its link in chat), and a left click on a Use row's or an accept's icon uses the item.
-- The guide window's goal rows (the compact window's too) and Atlas's optional card dress their rows here
-- (RowItems.Dress); a click anywhere else on the row stays the row's.
--
-- The use is a secure item button's click (the Use row's own, so it works in a fight), kept outside the guide's frame
-- tree as the name targets' are (UI/NameTargets.lua): placed in UIParent's own coordinates, so the window moves,
-- hides and repaints freely. Out of combat a button covers an icon only while the pointer is on it (no watch while
-- the window merely shows); as a fight starts (PLAYER_REGEN_DISABLED, before the lockdown) every usable icon in sight
-- gets one, which stays there until the fight ends. In the fight the rows go on repainting: a button whose icon moved
-- or now shows another goal is stale, and a plain frame over it takes its clicks to the row under the pointer, so it
-- never uses what the row no longer names. A row that turns up in the fight gets its button once the fight ends.
--
--   RowItems.Of(goal) -> itemID, use       the item a row names, and whether a click on its icon uses it
--   RowItems.Art(goal) -> icon | nil       that item's icon
--   RowItems.Dress(row, goal, live)        row.Icon greyed or not, its hit area (row.ItemHit) over it; `live`: the
--                                          live guide window's row, which may use the item
--   RowItems.NameClick(goal, mouse) -> bool  a Shift-click on a row naming the item links the item, not the quest
--   RowItems.PadButton(row) -> name | nil  the secure button the gamepad's A clicks to use the row's item
local ADDON, ns = ...
local UI, L, W = ns.UI, ns.L, ns.Widgets
local RowItems = { buttons = {}, rows = setmetatable({}, { __mode = "k" }) }
UI.RowItems = RowItems

local function locked() return InCombatLockdown and InCombatLockdown() end
local function count(item)
	local C = ns.Compat
	return C and C.GetItemCount and C.GetItemCount(item) or 0
end

function RowItems.Of(goal)
	if (ns.LiteMode and ns.LiteMode()) or type(goal) ~= "table" then return nil end
	local item = goal.item
	if type(item) ~= "number" or goal.status == "done" or goal.status == "skipped" or goal.dismissed then return nil end
	-- The collect that stands for a quest its item starts (`starterOf`): the item, not yet in the bags.
	if goal.starterOf or goal.t == "collect" then return item, false end
	if goal.t == "use" then return item, true end
	-- An accept of a quest an item starts (`starter`): using the item opens it.
	if goal.t == "accept" and type(goal.starter) == "table" then return item, true end
	return nil
end

function RowItems.Art(goal)
	local item = RowItems.Of(goal)
	local C = ns.Compat
	return item and C and C.ItemIcon and C.ItemIcon(item) or nil
end

---------------------------------------------------------------------------
-- Hover and clicks, the same on the hit area and on the secure button over it
---------------------------------------------------------------------------

local function rowScript(row, script, ...)
	local fn = row and row:GetScript(script)
	if fn then fn(row, ...) end
end

-- The game's tooltip of the item, as from the bags, and what a click does.
local function tip(owner, hit)
	local item = hit.psItem
	if not item then return end
	local GF = UI.GuideFrame
	local Theme = ns.Theme
	W.ItemTip(owner, item, function(t)
		if not hit.psHave then
			t:AddLine(L["Not in your bags"], Theme.Color("danger"))
		elseif owner.psSecure then
			t:AddLine(L["Click to use it."], Theme.Accent())
		end
		if not ns.GamepadUI() then t:AddLine(L["Shift-click: link in chat."], Theme.Color("textDim")) end
	end, GF and GF.TooltipAnchor and GF.TooltipAnchor() or nil)
end

-- The row's own hover (its wash, the window waking), then the item's tooltip over the row's.
local function enter(owner, hit)
	rowScript(hit.psRow, "OnEnter")
	tip(owner, hit)
end

local function leave(owner, hit)
	rowScript(hit.psRow, "OnLeave")
	W.HideTooltip(owner)
end

-- A modified click is the bags' (Shift: the link in chat); the right and middle buttons are the row's. A left click
-- the secure button ran (`used`) is done; on the hit area alone, a usable item not in the bags does nothing, and
-- anything else is the row's click.
local function click(hit, mouse, used)
	local item = hit.psItem
	if not item then return end
	local left = mouse == "LeftButton" or mouse == nil
	if left and IsModifiedClick and IsModifiedClick() and W.ItemClick(item) then return end
	if left and (used or (hit.psUse and not hit.psHave)) then return end
	rowScript(hit.psRow, "OnClick", mouse or "LeftButton")
end

---------------------------------------------------------------------------
-- Secure buttons
---------------------------------------------------------------------------

local watcher, padButton
local fighting = false

local function newButton(name)
	local b = CreateFrame("Button", name, UIParent, "SecureActionButtonTemplate")
	b:Hide()
	b.psSecure = true
	-- Left (pressed and released: the client's key-down setting), right and middle (the row's): no other button, the
	-- game's ping key can be a mouse button (#4252).
	b:RegisterForClicks("LeftButtonUp", "LeftButtonDown", "RightButtonUp", "MiddleButtonUp")
	b:SetAttribute("useOnKeyDown", false)
	b:SetScript("OnEnter", function(self) if self.psHit then enter(self, self.psHit) end end)
	b:SetScript("OnLeave", function(self)
		local hit = self.psHit
		if hit then leave(self, hit) end
		-- Out of combat it was the pointer's alone.
		if not locked() and not fighting and self ~= padButton then RowItems.Release(self) end
	end)
	-- OnClick belongs to SecureActionButtonTemplate: "type1" answers only an unmodified left click, the rest is ours.
	b:HookScript("PostClick", ns.Hook("click RowItems b PostClick", function(self, mouse, down)
		if down then return end
		local hit = self.psHit
		if hit then click(hit, mouse, true) end
	end))
	return b
end

-- Out of combat: the button uses the hit's item.
local function assign(b, hit)
	local item = hit.psItem
	if b.psItem ~= item then
		b:SetAttribute("type1", "item")
		b:SetAttribute("item1", "item:" .. item)
		b.psItem = item
	end
	b.psHit = hit
end

-- The hit area's place in UIParent's coordinates, or nil.
local function rect(hit)
	local left, top = hit:GetLeft(), hit:GetTop()
	if not (left and top) then return nil end
	local scale = hit:GetEffectiveScale() / UIParent:GetEffectiveScale()
	return left * scale, top * scale, hit:GetWidth() * scale, hit:GetHeight() * scale
end

-- Out of combat: the button over its hit area, above it and above the name targets' row overlay.
local function place(b)
	local hit = b.psHit
	local left, top, width, height = rect(hit)
	if not left or width <= 0 or height <= 0 then return false end
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
	b:SetSize(width, height)
	b.psLeft, b.psTop, b.psWidth, b.psHeight = left, top, width, height
	b:SetFrameStrata(hit:GetFrameStrata())
	b:SetFrameLevel(hit:GetFrameLevel() + 1)
	b:Show()
	return true
end

-- Whether the hit area lies inside every frame above it that clips its children (the goals area's scroll): a row
-- scrolled out of sight is visible to the client but draws nothing there.
local function inSight(hit)
	local s = hit:GetEffectiveScale()
	local l, b, r, t = hit:GetLeft(), hit:GetBottom(), hit:GetRight(), hit:GetTop()
	if not (l and b and r and t) then return false end
	l, b, r, t = l * s, b * s, r * s, t * s
	local f = hit:GetParent()
	while f do
		if f.DoesClipChildren and f:DoesClipChildren() then
			local fs = f:GetEffectiveScale()
			local fl, fb, fr, ft = f:GetLeft(), f:GetBottom(), f:GetRight(), f:GetTop()
			if fl and fb and fr and ft and (l < fl * fs - 0.5 or b < fb * fs - 0.5 or r > fr * fs + 0.5 or t > ft * fs + 0.5) then
				return false
			end
		end
		f = f:GetParent()
	end
	return true
end

-- Whether the secure button may serve this hit area now: the live window's, a use, the item in the bags, in sight.
local function usable(hit)
	return hit and hit.psLive and hit.psUse and hit.psHave and hit.psItem and hit:IsVisible()
		and not (hit.GetEffectiveAlpha and (hit:GetEffectiveAlpha() or 1) <= 0) and inSight(hit)
end

local function serving(hit)
	for _, b in ipairs(RowItems.buttons) do
		if b.psHit == hit and b:IsShown() then return b end
	end
end

-- Out of combat: a free button over `hit`.
local function cover(hit)
	if locked() or not usable(hit) then return nil end
	local b = serving(hit)
	if not b then
		for _, f in ipairs(RowItems.buttons) do
			if not f:IsShown() then b = f; break end
		end
		if not b then
			b = newButton("PolestarRowItem" .. (#RowItems.buttons + 1))
			RowItems.buttons[#RowItems.buttons + 1] = b
		end
	end
	assign(b, hit)
	if not place(b) then
		RowItems.Release(b)
		return nil
	end
	return b
end

function RowItems.Release(b)
	if locked() then return end
	if b.psBlock then b.psBlock:Hide() end
	b:Hide()
	b:SetAttribute("type1", nil)
	b:SetAttribute("item1", nil)
	b.psHit, b.psItem = nil, nil
end

---------------------------------------------------------------------------
-- In a fight: a stale button is blocked
---------------------------------------------------------------------------

-- The row under the pointer, and the hit area when the pointer is on it.
local function under()
	for row in pairs(RowItems.rows) do
		if row:IsVisible() and row:IsMouseOver() then
			local hit = rawget(row, "ItemHit")
			if hit and hit:IsShown() and hit.psItem and hit:IsMouseOver() then return row, hit end
			return row, nil
		end
	end
end

local function blocker(b)
	local k = b.psBlock
	if k then return k end
	k = CreateFrame("Button", nil, UIParent)
	k:RegisterForClicks("LeftButtonUp", "RightButtonUp", "MiddleButtonUp")
	k:SetScript("OnClick", ns.Hook("click RowItems k", function(_, mouse)
		local row, hit = under()
		if hit then click(hit, mouse, false) elseif row then rowScript(row, "OnClick", mouse) end
	end))
	k:SetScript("OnEnter", function(self)
		local row, hit = under()
		self.psRow = row
		if hit then enter(self, hit) elseif row then rowScript(row, "OnEnter") end
	end)
	k:SetScript("OnLeave", function(self)
		if self.psRow then rowScript(self.psRow, "OnLeave") end
		self.psRow = nil
		W.HideTooltip(self)
	end)
	k:Hide()
	b.psBlock = k
	return k
end

local function stale(b)
	local hit = b.psHit
	if not (hit and hit:IsVisible() and hit.psUse and hit.psItem == b.psItem) then return true end
	local left, top, width, height = rect(hit)
	return not left or math.abs(left - b.psLeft) > 0.5 or math.abs(top - b.psTop) > 0.5
		or math.abs(width - b.psWidth) > 0.5 or math.abs(height - b.psHeight) > 0.5
end

local function check()
	local any = false
	for _, b in ipairs(RowItems.buttons) do
		if b:IsShown() then
			any = true
			local block = stale(b)
			local k = b.psBlock
			if block then
				k = blocker(b)
				if not k:IsShown() then
					k:ClearAllPoints()
					k:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", b.psLeft, b.psTop)
					k:SetSize(b.psWidth, b.psHeight)
					k:SetFrameStrata(b:GetFrameStrata())
					k:SetFrameLevel(b:GetFrameLevel() + 1)
					k:Show()
				end
			elseif k and k:IsShown() then
				k:Hide()
			end
		end
	end
	return any
end

local function watch(on)
	if on and not watcher then
		watcher = CreateFrame("Frame")
		local elapsed = 0
		watcher:SetScript("OnUpdate", ns.Hook("update RowItems watcher", function(self, dt)
			elapsed = elapsed + dt
			if elapsed < 0.1 then return end
			elapsed = 0
			if not check() then self:Hide() end
		end))
	end
	if watcher then watcher:SetShown(on and true or false) end
end

-- The fight starts: before the lockdown, every usable icon in sight gets its button. Not while the window hides in
-- combat (ui.combat "hide"): there is nothing to click.
ns.RegisterEvent("PLAYER_REGEN_DISABLED", function()
	fighting = true
	if not locked() and ns.Get("ui.combat") ~= "hide" then
		for row in pairs(RowItems.rows) do
			local hit = rawget(row, "ItemHit")
			if usable(hit) then cover(hit) end
		end
	end
	watch(check())
end)

-- The fight ends: the buttons go back to following the pointer, the rows having moved on meanwhile.
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	fighting = false
	watch(false)
	for _, b in ipairs(RowItems.buttons) do
		if b:IsShown() then RowItems.Release(b) end
	end
end)

---------------------------------------------------------------------------
-- The row's hit area
---------------------------------------------------------------------------

local function newHit(row)
	local hit = CreateFrame("Button", nil, row)
	hit:Hide()
	hit.psRow = row
	hit:RegisterForClicks("LeftButtonUp", "RightButtonUp", "MiddleButtonUp")
	local w, h = row.Icon:GetSize()
	hit:SetSize((w or 14) + 4, (h or 14) + 4)
	hit:SetPoint("CENTER", row.Icon, "CENTER", 0, 0)
	hit:SetScript("OnEnter", function(self)
		-- Out of combat the secure button comes under the pointer; its OnEnter shows the tooltip.
		local b = self.psLive and not fighting and cover(self)
		enter(b or self, self)
	end)
	hit:SetScript("OnLeave", function(self) leave(self, self) end)
	hit:SetScript("OnClick", ns.Hook("click RowItems hit", function(self, mouse) click(self, mouse, false) end))
	row.ItemHit = hit
	return hit
end

-- The hit area made with its row (a pooled row that shows an item later makes no frame then: a fold, a refill).
function RowItems.Attach(row)
	return rawget(row, "ItemHit") or newHit(row)
end

-- An item not in the bags: its icon all grey and faint. The row's repaint has just set the icon's colour (its alpha
-- with it), so lighting it again only undoes a grey this file put there.
local MISSING_ALPHA = 0.45
local function grey(icon, missing)
	icon:SetDesaturated(missing)
	if missing then
		icon:SetAlpha(MISSING_ALPHA)
	elseif icon.psGreyed then
		icon:SetAlpha(1)
	end
	icon.psGreyed = missing or nil
end

function RowItems.Dress(row, goal, live)
	local item, use = RowItems.Of(goal)
	local hit = rawget(row, "ItemHit")
	if live then RowItems.rows[row] = true end
	if not item then
		row.Icon:SetDesaturated(false)
		row.Icon.psGreyed = nil
		if hit then
			hit.psItem, hit.psUse, hit.psHave = nil, nil, nil
			hit:Hide()
		end
		return
	end
	hit = hit or newHit(row)
	local have = count(item) > 0
	hit.psItem, hit.psUse, hit.psHave, hit.psLive = item, use, have, live and true or nil
	grey(row.Icon, not have)
	hit:Show()
	-- In a fight a button over this icon that no longer names the item is blocked at once.
	if fighting and watcher and watcher:IsShown() then check() end
end

-- The line a Use row says while its item is not in the bags ("Not in your bags"), or nil. Not on a goal still
-- waiting for one before it (`pending`: the turn-in that hands the item over comes first).
function RowItems.Missing(goal)
	local item, use = RowItems.Of(goal)
	if not (use and goal.t == "use") or goal.status == "pending" or count(item) > 0 then return nil end
	return L["Not in your bags"]
end

-- A bag change greys or lights the icons in sight; a Use row whose item came or went is painted again (its "Not in
-- your bags" line).
ns.RegisterEvent("BAG_UPDATE_DELAYED", function()
	local flipped = false
	for row in pairs(RowItems.rows) do
		local hit = rawget(row, "ItemHit")
		if hit and hit.psItem and hit:IsVisible() then
			local have = count(hit.psItem) > 0
			if have ~= hit.psHave then
				hit.psHave = have
				grey(row.Icon, not have)
				if hit.psUse then flipped = true end
			end
		end
	end
	local GF = UI.GuideFrame
	if flipped and GF and GF.Update then GF.Update() end
end)

-- Hiding Polestar out of combat takes the buttons with the window.
ns.On("POLESTAR_HIDDEN", function()
	if locked() then return end
	for _, b in ipairs(RowItems.buttons) do
		if b:IsShown() and not usable(b.psHit) then RowItems.Release(b) end
	end
end)

function RowItems.NameClick(goal, mouse)
	if mouse == "RightButton" or mouse == "MiddleButton" or not (IsModifiedClick and IsModifiedClick("CHATLINK")) then return false end
	if not (goal and goal.subjectKind == "item") then return false end
	local item = RowItems.Of(goal)
	return item ~= nil and W.ItemClick(item)
end

-- The gamepad's A on a row whose icon uses its item (UI/GamepadGuide.lua): a button of its own, never shown, its
-- click through an override binding. Out of combat (the gamepad's focus mode is), and not with the game's gamepad
-- interface, which keeps its buttons' bindings. `peek`: only whether there is one, the button left as it is.
function RowItems.PadButton(row, peek)
	if ns.GamepadUI() or locked() then return nil end
	local hit = rawget(row, "ItemHit")
	if not usable(hit) then return nil end
	if peek then return "PolestarRowItemPad" end
	padButton = padButton or newButton("PolestarRowItemPad")
	assign(padButton, hit)
	return "PolestarRowItemPad"
end
