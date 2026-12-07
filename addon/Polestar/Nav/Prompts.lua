-- Travel prompts: the route's cast button and the manual leg step.
--
-- Adapted from Shortest Path Forever by Cillian Berragan (GPL-3.0-or-later,
-- used with permission): its cast prompt (a Hearthstone or teleport leg shows
-- the item or spell to use in the arrow's place, UI/Arrow.lua) and its
-- "complete this step" with a refused Hearthstone left out of the rest of the
-- journey (Journey/Journey.lua). Polestar's prompt is a clickable secure
-- button rather than a picture of one.
-- Portions Copyright (C) 2026 Cillian Berragan (Shortest Path Forever, GPL-3.0-or-later); adapted for Polestar, 2026-10-15.
--
--   The travel button (PolestarTravelButton, bindable as
--   `CLICK PolestarTravelButton:LeftButton`): while the route's current leg
--   is a Hearthstone, teleport or item leg (leg.kind "hearth", leg.item,
--   leg.spell) and you can use it, the arrow's dial shows its icon and that
--   icon is the button: a secure button lies over it and casts it with a left
--   click (#4975). A teleport counts as castable by the same rule as the
--   Hearthstone slot of the button set: Transit.Teleports, the spell known
--   with its reagent at hand (a Mage's Rune of Teleportation) or a talent that
--   does away with it. The button is created, filled, sized, moved, shown and
--   hidden only out of combat: a change asked for in combat waits for
--   PLAYER_REGEN_ENABLED (the last request wins) while the button keeps doing
--   what it did. On the dial it is see-through (the dial's own icon shows
--   through it); while the dial doesn't show the leg's icon (another addon's
--   arrow guiding, an instance, the arrow not shown) it is a tile of its own
--   just under the arrow's spot, so the button and its binding work on every
--   cast leg. Its cooldown sweep and hover are plain regions and repaint at
--   any time. Off with nav.castPrompt, while the guide is hidden, and with
--   the arrow turned off (nav.arrow, #2009). The
--   Hearthstone slot of the button set (QoL/Buttons.lua, its own switch)
--   offering the same cast does not take it away: both cast.
--
--   Arrow menu: right-click the arrow (its travel button too), or
--   /polestar skipleg to skip a travel leg directly. On a multi-leg route, a
--   Hearthstone, teleport, flight, ride or portal leg ("Skip this leg") is
--   left out and the rest of this trip planned without it; a walk or lift step
--   ("Mark this leg done") is marked done and the arrow moves on
--   (Nav.travel.SkipLeg, Nav.travel.SkipReplans). The route is planned from
--   where you stand, so a leg marked done before you are past it comes back.
--   On a multi-spot area objective, the menu offers "Next spot" (Nav.NextSpot).
--   While the arrow is on a point of your own (picked on the map, a "Guide me"
--   or "Show me"), it offers "Back to the guide" (Nav.BackToGuide, #1686), and
--   for any non-held waypoint it offers "Clear waypoint" (Nav.ClearTarget). It
--   also gives quick access to Nearby services (Nav.nearby.ShowMenu), route
--   style (nav.routeStyle), route lines (nav.routeLines), arrival sound
--   (nav.arrivalSound), locking (ui.lockHud), hiding (Nav.ToggleArrow),
--   resetting the arrow's position (Nav.ResetArrowPosition), and opening the
--   Arrow settings page.

local ADDON, ns = ...
local Nav = ns.Nav
local L = ns.L

local type, tonumber, pairs, ipairs = type, tonumber, pairs, ipairs

local Prompts = {}
Nav.prompts = Prompts

ns.RegisterDefaults("nav", { castPrompt = true })

local HEARTHSTONE = 6948
local DEFAULT_Y = -172          -- the dial's centre at the arrow's default spot, for an arrow with no spot of its own
-- The tile it is when the dial doesn't show the leg's icon (another addon's
-- arrow guiding, an instance, the arrow not shown): its own square just under
-- the arrow's spot, as before #4975.
local TILE = 36
local GAP = 6                   -- px between the arrow's foot and the tile
local TILE_Y = -262             -- under the arrow's default spot, for an arrow with no spot of its own
local NAME = "PolestarTravelButton"

---------------------------------------------------------------------------
-- Secure changes: now, or once combat ends (as QoL.Secure does for the
-- quest buttons; Nav loads before QoL and keeps its own queue)
---------------------------------------------------------------------------

local queued = {}

local function inLockdown()
	return InCombatLockdown and InCombatLockdown() and true or false
end

local function secure(key, fn)
	if inLockdown() then
		queued[key] = fn
		return false
	end
	queued[key] = nil
	fn()
	return true
end

ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	for key, fn in pairs(queued) do
		queued[key] = nil
		ns.SafeCall(fn)
	end
end)

function Prompts.Pending() return queued.travel ~= nil end

---------------------------------------------------------------------------
-- What the current leg asks you to use
---------------------------------------------------------------------------

local function itemCount(id)
	local C = ns.Compat
	if C and C.GetItemCount then return C.GetItemCount(id) or 0 end
	if C_Item and C_Item.GetItemCount then return C_Item.GetItemCount(id) or 0 end
	if GetItemCount then return GetItemCount(id) or 0 end
	return 0
end

-- A class teleport the character can cast now or once off its cooldown: the
-- one rule the Hearthstone slot of the button set keeps too
-- (Buttons.TeleportReady): Transit.Teleports lists the spells known with
-- their reagent in the bags, or a talent that does away with it. A Mage
-- without a Rune of Teleportation gets no button that would fail.
local function teleportReady(spell)
	local X = ns.Transit
	if not (X and X.Teleports) then return false end
	for _, t in ipairs(X.Teleports()) do
		if t.spell == spell then return true end
	end
	return false
end

local function spellName(id)
	if C_Spell and C_Spell.GetSpellName then
		local name = C_Spell.GetSpellName(id)
		if name then return name end
	end
	if GetSpellInfo then
		local name = GetSpellInfo(id)
		if name then return name end
	end
	return id
end
-- The secure spell attribute's value, shared with the Hearthstone's slot (QoL/Buttons.lua).
Prompts.SpellName = spellName

-- "item", itemID | "spell", spellID | nil: the action a leg asks for, when
-- the player can take it.
function Prompts.ActionOf(leg)
	if type(leg) ~= "table" then return nil end
	local spell = tonumber(leg.spell)
	if spell then
		if teleportReady(spell) then return "spell", spell end
		return nil
	end
	local item = tonumber(leg.item) or (leg.kind == "hearth" and HEARTHSTONE or nil)
	if item and itemCount(item) > 0 then return "item", item end
	return nil
end

local function currentLeg()
	local legs, ci = nil, nil
	if Nav.GetRoute then legs, ci = Nav.GetRoute() end
	if type(legs) ~= "table" or not ci then return nil end
	return legs[ci], ci, #legs
end

-- kind, id the button should hold now (nil: hidden). It goes with the guide
-- window and with the arrow it lies on: hiding Polestar takes it with the
-- arrow (kept with it: ns.ArrowHidden), turning the arrow off does too
-- (nav.arrow, #2009: "can't hide the Hearthstone button"), and so does Pause
-- while it drops the Engine's waypoint (ns.PauseHides): not for the way back
-- to a corpse (Nav.Hold) or a point the player picked. (WAYPOINT_CHANGED,
-- which a hold or a picked point announces, updates it.)
local function pauseDropsGuide()
	return ns.PauseHides("arrow") and not Nav.IsHeld() and not Nav.IsOverride()
end

function Prompts.Wanted()
	-- Travel keeps its current leg during flight, but its cast cannot be used there.
	if ns.Compat.IsOnTaxi() then return nil end
	if not ns.Get("nav.castPrompt") or not ns.Get("nav.arrow") or not ns.GuideWindowOn() or ns.ArrowHidden() or pauseDropsGuide() then return nil end
	local kind, id = Prompts.ActionOf((currentLeg()))
	if not kind then return nil end
	-- On the dial's icon while the arrow shows it (its "instruction" mode);
	-- else a tile of its own under the arrow's spot, so the button and its
	-- binding work on every cast leg, whichever arrow guides.
	local A = Nav.arrow
	local onDial = A and A.GetMode and A.frame and A.frame:IsVisible() and A.GetMode() == "instruction" and true or false
	return kind, id, onDial
end

---------------------------------------------------------------------------
-- The button
---------------------------------------------------------------------------

local button
local want = {}      -- kind, id asked for
local applied = {}   -- kind, id the secure attributes hold

local function themeColor(region, name, alpha)
	local r, g, b = Nav.RGB(name)
	local T = ns.Theme
	if T and T.Color then
		local ok, tr, tg, tb = pcall(T.Color, name)
		if ok and type(tr) == "number" then r, g, b = tr, tg, tb end
	end
	if region.SetVertexColor and region:GetObjectType() == "Texture" then
		region:SetVertexColor(r, g, b, alpha or 1)
	elseif region.SetTextColor then
		region:SetTextColor(r, g, b, alpha or 1)
	end
end

-- The skin in use's own touch over the button (its actionButton hook, kind
-- "travel"). On the dial it draws no ground, icon or hairline of its own: the
-- dial's icon is its face (its ground and icon parts stay hidden). As a tile
-- it has its ground, icon and hairline (the accent under the mouse).
local function paintBorder(b, hover)
	local T = ns.Theme
	if not T then return end
	if b.psTile and T.Border then
		if hover then
			local r, g, bl = T.Accent()
			T.Border(b, r, g, bl, 1)
		else
			local r, g, bl, a = T.Color("border")
			T.Border(b, r, g, bl, (a or 0.08) * 2.5)
		end
	elseif b.psBorder then
		for i = 1, 4 do b.psBorder[i]:Hide() end
	end
	if T.SkinHooks and T.SkinHooks("actionButton") then
		local p = b.psSkinParts
		if not p then
			p = { ground = b.Bg, icon = b.Icon, highlight = b.Hl, cooldown = b.Cooldown }
			b.psSkinParts = p
		end
		T.SkinHook("actionButton", b, "travel", p, hover and true or false)
	end
end

local function iconOf(kind, id)
	if kind == "item" then
		if C_Item and C_Item.GetItemIconByID then
			local icon = C_Item.GetItemIconByID(id)
			if icon then return icon end
		end
		if GetItemIcon then return GetItemIcon(id) end
	elseif kind == "spell" then
		if C_Spell and C_Spell.GetSpellTexture then
			local icon = C_Spell.GetSpellTexture(id)
			if icon then return icon end
		end
		if GetSpellTexture then return GetSpellTexture(id) end
	end
	return 134400 -- the question mark
end

local function cooldownOf(kind, id)
	if kind == "item" then
		if C_Container and C_Container.GetItemCooldown then return C_Container.GetItemCooldown(id) end
		if GetItemCooldown then return GetItemCooldown(id) end
	elseif kind == "spell" then
		local C = ns.Compat
		if C and C.GetSpellCooldown then return C.GetSpellCooldown(id) end
	end
end

-- Icon and cooldown: plain regions, any time.
local function paint()
	if not button or not applied.kind then return end
	button.Icon:SetTexture(iconOf(applied.kind, applied.id))
	if applied.onDial then
		-- As faint as the arrow it lies on (nav.arrowAlpha, its combat opacity).
		local a = Nav.arrow and Nav.arrow.frame
		button:SetAlpha(a and a:GetAlpha() or 1)
	else
		button:SetAlpha(1)
	end
	local start, duration = cooldownOf(applied.kind, applied.id)
	if duration and duration > 1.5 then button.Cooldown:SetCooldown(start, duration) else button.Cooldown:Clear() end
end

local MENU_OPTS = { point = "TOP", relPoint = "BOTTOM", x = 0, y = -4, short = true }
local SUBMENU_OPTS = { point = "TOP", relPoint = "BOTTOM", x = 0, y = -4 }

local function openMenu(anchor, keepOpen)
	local W = ns.Widgets
	if not keepOpen and W and W.MenuShown and W.MenuShown(anchor) then return W.HideMenu() end
	local items = Prompts.MenuItems(anchor)
	if not items then return end
	if GameTooltip and GameTooltip:GetOwner() == anchor then GameTooltip:Hide() end
	if W and W.ShowMenu then
		W.ShowMenu(anchor, items, MENU_OPTS)
	elseif Prompts.CanSkip() then
		Prompts.SkipLeg()
	elseif Nav.IsOverride() then
		Nav.BackToGuide()
	end
end
Prompts.OpenMenu = openMenu

local function create()
	local b = CreateFrame("Button", NAME, UIParent, "SecureActionButtonTemplate")
	b:SetFrameStrata("MEDIUM")
	b:RegisterForClicks("LeftButtonUp", "LeftButtonDown", "RightButtonUp", "RightButtonDown")
	b:Hide()

	local T = ns.Theme
	local media = T and T.Media and T.Media("white") or "Interface\\Buttons\\WHITE8X8"
	local bg = b:CreateTexture(nil, "BACKGROUND")
	bg:SetTexture(media)
	bg:SetAllPoints(b)
	themeColor(bg, "panel")
	bg:Hide()
	b.Bg = bg

	local icon = b:CreateTexture(nil, "ARTWORK")
	icon:SetAllPoints(b)
	icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	icon:Hide()
	b.Icon = icon

	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetTexture(media)
	hl:SetAllPoints(icon)
	local function paintHover()
		if T and T.Wash then hl:SetVertexColor(T.Wash("hover")) else hl:SetVertexColor(1, 1, 1, 0.07) end
	end
	paintHover()
	b.Hl = hl

	b.Cooldown = CreateFrame("Cooldown", nil, b, "CooldownFrameTemplate")
	b.Cooldown:SetAllPoints(icon)

	paintBorder(b, false)
	if T and T.OnChanged then
		T.OnChanged(function()
			themeColor(bg, "panel")
			paintHover()
			paintBorder(b, false)
		end)
	end

	-- Left click casts (type1 only); right click is left to the menu.
	b:HookScript("PostClick", function(self, mouse, down)
		if mouse == "RightButton" and not down then openMenu(self) end
	end)
	-- Press or release: the client gives an addon's secure button no mouse
	-- arguments, so SecureActionButton_OnClick acts on the press when
	-- useOnKeyDown (nil: the ActionButtonUseKeyDown CVar) says so, else on
	-- the release, for mouse and key alike. As the quest buttons do
	-- (QoL/Buttons.lua): the cursor on it (out of combat) makes it false, so a
	-- mouse click casts once, on its release; leaving puts it back to nil, so
	-- the binding follows the player's key-down setting.
	b:SetScript("OnEnter", function(self)
		-- The game's Quick Keybind Mode takes the hover (QoL/QuickBind.lua).
		local QB = ns.QoL and ns.QoL.QuickBind
		if QB and QB.Hover(self) then return end
		if not inLockdown() then self:SetAttribute("useOnKeyDown", false) end
		paintBorder(self, true)
		if not GameTooltip then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		if applied.kind == "item" and GameTooltip.SetItemByID then
			GameTooltip:SetItemByID(applied.id)
		elseif applied.kind == "spell" and GameTooltip.SetSpellByID then
			GameTooltip:SetSpellByID(applied.id)
		end
		GameTooltip:AddLine(L["Right-click to skip this leg."], Nav.RGB("textDim"))
		if ns.Theme then ns.Theme.TipDots(GameTooltip) end
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function(self)
		secure("press", function() self:SetAttribute("useOnKeyDown", nil) end)
		paintBorder(self, false)
		if GameTooltip and GameTooltip:GetOwner() == self then GameTooltip:Hide() end
	end)
	button = b
	Prompts.button = b
	-- Bindable from Quick Keybind Mode while it shows (never shown for it:
	-- it lies on the arrow only for a cast leg).
	local QB = ns.QoL and ns.QoL.QuickBind
	if QB then QB.Add(b) end
end

-- Where the dial's icon is: its centre as a point of UIParent and an offset
-- from it, and its side, in UIParent's units. Read from the arrow's own
-- anchor and size rather than its measured rectangle: right while the arrow
-- is hidden or not laid out yet (a /reload), and for any scale of either.
-- The dial is at the frame's top edge, or its bottom one with the text over
-- it (nav.arrowTextPos). nil when the arrow isn't held by one point of
-- UIParent.
local function iconSpot(A)
	local a = A.frame
	if a:GetNumPoints() ~= 1 then return nil end
	local point, rel, relPoint, x, y = a:GetPoint(1)
	if rel == nil then rel = a:GetParent() end
	if rel ~= UIParent or type(point) ~= "string" then return nil end
	local fx = point:find("LEFT") and 0 or point:find("RIGHT") and 1 or 0.5
	local fy = point:find("TOP") and 1 or point:find("BOTTOM") and 0 or 0.5
	local s = a:GetEffectiveScale() / UIParent:GetEffectiveScale()
	local half = A.DIAL / 2
	local cy = A.TextAbove() and (half - fy * a:GetHeight()) or ((1 - fy) * a:GetHeight() - half)
	return relPoint or point, ((x or 0) + (0.5 - fx) * a:GetWidth()) * s, ((y or 0) + cy) * s, A.DIAL * A.LEG_ICON_SIZE * s
end

-- The arrow's foot (the middle of its bottom edge) as a point of UIParent and
-- an offset from it in UIParent's units, read the same way as iconSpot. nil
-- when the arrow isn't held by one point of UIParent.
local function footOf(a)
	if a:GetNumPoints() ~= 1 then return nil end
	local point, rel, relPoint, x, y = a:GetPoint(1)
	if rel == nil then rel = a:GetParent() end
	if rel ~= UIParent or type(point) ~= "string" then return nil end
	local fx = point:find("LEFT") and 0 or point:find("RIGHT") and 1 or 0.5
	local fy = point:find("TOP") and 1 or point:find("BOTTOM") and 0 or 0.5
	local s = a:GetEffectiveScale() / UIParent:GetEffectiveScale()
	return relPoint or point, ((x or 0) + (0.5 - fx) * a:GetWidth()) * s, ((y or 0) - fy * a:GetHeight()) * s
end

-- On the dial's icon, anchored to the same point of UIParent as the arrow
-- (so a new UI scale or screen size keeps it there), and over the arrow so it
-- takes the click; or, as a tile, just under the arrow's spot. Not anchored
-- to the arrow frame itself: a secure button's anchor frame can't be moved in
-- combat.
local function place(onDial)
	local A = Nav.arrow
	button.psTile = not onDial
	button.Bg:SetShown(not onDial)
	button.Icon:SetShown(not onDial)
	button.Icon:ClearAllPoints()
	button:ClearAllPoints()
	if not onDial then
		local relPoint, x, y
		if A and A.frame then relPoint, x, y = footOf(A.frame) end
		if relPoint then
			button:SetPoint("TOP", UIParent, relPoint, x, y - GAP)
		else
			button:SetPoint("TOP", UIParent, "TOP", 0, TILE_Y)
		end
		button:SetSize(TILE, TILE)
		button.Icon:SetPoint("TOPLEFT", button, "TOPLEFT", 2, -2)
		button.Icon:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -2, 2)
		paintBorder(button, false)
		return
	end
	local relPoint, x, y, side
	if A and A.frame then relPoint, x, y, side = iconSpot(A) end
	if relPoint then
		button:SetPoint("CENTER", UIParent, relPoint, x, y)
	else
		button:SetPoint("CENTER", UIParent, "TOP", 0, DEFAULT_Y)
	end
	side = side or (A and A.DIAL and A.DIAL * A.LEG_ICON_SIZE) or 38
	button:SetSize(side, side)
	button.Icon:SetAllPoints(button)
	if A and A.frame then button:SetFrameLevel(A.frame:GetFrameLevel() + 10) end
	paintBorder(button, false)
end

-- The one secure change: create, place, fill and show, or empty and hide.
local function sync()
	local kind, id, onDial = want.kind, want.id, want.onDial
	if not kind then
		if button then
			button:SetAttribute("type1", nil)
			button:SetAttribute("item", nil)
			button:SetAttribute("spell", nil)
			button:Hide()
		end
		applied.kind, applied.id, applied.onDial = nil, nil, nil
		return
	end
	if not button then create() end
	place(onDial)
	button:SetAttribute("type1", kind)
	button:SetAttribute("item", kind == "item" and ("item:" .. id) or nil)
	button:SetAttribute("spell", kind == "spell" and spellName(id) or nil)
	applied.kind, applied.id, applied.onDial = kind, id, onDial
	paint()
	button:Show()
end

local function update()
	local kind, id, onDial = Prompts.Wanted()
	want.kind, want.id, want.onDial = kind, id, onDial
	if kind == applied.kind and id == applied.id and onDial == applied.onDial and (button == nil or button:IsShown() == (kind ~= nil)) then
		if not queued.travel then
			paint()
			return
		end
	end
	secure("travel", sync)
end

-- The arrow moved, was dragged, rescaled or resized: follow it (out of
-- combat; in combat, once it ends).
local function replace()
	if applied.kind then secure("place", function() place(applied.onDial) end) end
end

---------------------------------------------------------------------------
-- Skipping a leg
---------------------------------------------------------------------------

-- The leg a skip would act on: a current leg that is not the route's last
-- (the final walk is the arrow's own target).
local function skippable()
	local T = Nav.travel
	if not (T and T.Active and T.Active()) then return nil end
	local leg, ci, n = currentLeg()
	if not leg or ci >= n then return nil end
	return leg
end

function Prompts.SkipLeg()
	local T = Nav.travel
	local leg = skippable()
	if not leg or not (T and T.SkipLeg) then
		ns.Print(L["No travel leg to skip."])
		return false
	end
	local ok = T.SkipLeg()
	if ok == false then
		ns.Print(L["No travel leg to skip."])
		return false
	end
	update()
	return true
end

local function skip() Prompts.SkipLeg() end

-- Whether the current leg can be skipped (the journey panel words its tip by it).
function Prompts.CanSkip() return skippable() ~= nil end

local ROUTE_STYLES = {
	{ value = "fastest", label = L["Fastest"], tip = L["The shortest walk, over hills and across fields."] },
	{ value = "balanced", label = L["Balanced"], tip = L["Roads that aren't much longer, and round hills."] },
	{ value = "roads", label = L["Roads"], tip = L["Stays on roads even when they're longer; the safest way, not the quickest."] },
}

local function openRouteStyle(anchor)
	local W = ns.Widgets
	if not (W and W.ShowMenu and anchor) then return end
	local cur = ns.Get("nav.routeStyle") or "balanced"
	local items = {
		{ text = L["Back"], icon = "chevron-left", onClick = function() openMenu(anchor, true) end },
		{ separator = true },
	}
	for _, s in ipairs(ROUTE_STYLES) do
		local value = s.value
		items[#items + 1] = {
			text = s.label,
			checked = cur == value,
			tip = s.tip,
			onClick = function() ns.Set("nav.routeStyle", value) end,
		}
	end
	W.ShowMenu(anchor, items, MENU_OPTS)
end

-- The arrow's right-click menu: contextual waypoint actions (skip leg, next
-- spot, back to the guide, clear waypoint), Nearby services, route & sound
-- toggles, arrow controls (lock, hide, reset position), and Arrow settings.
function Prompts.MenuItems(anchor)
	local items = {}
	local function add(it) items[#items + 1] = it end
	local function group()
		if #items > 0 and not items[#items].separator then add({ separator = true }) end
	end

	local leg = skippable()
	if leg then
		local T = Nav.travel
		if T.SkipReplans and T.SkipReplans(leg) then
			add({ text = L["Skip this leg"], icon = "skip", tip = L["Plans the rest of this trip without it."], onClick = skip })
		else
			add({ text = L["Mark this leg done"], icon = "check", tip = L["The arrow moves on to the next leg."], onClick = skip })
		end
	end
	local target = Nav.GetTarget and Nav.GetTarget()
	if target and target.spots then
		add({ text = L["Next spot"], icon = "chevron-right", onClick = function() Nav.NextSpot() end })
	end
	if Nav.IsOverride() then
		add({ text = L["Back to the guide"], icon = "chevron-left", onClick = function() Nav.BackToGuide() end })
	end
	-- Only a waypoint of your own: the guide's goal comes back with the next update anyway.
	if target and Nav.IsOverride() and not (Nav.IsHeld and Nav.IsHeld()) then
		add({ text = L["Clear waypoint"], icon = "cross", onClick = function() Nav.ClearTarget() end })
	end

	local owner = anchor or (Nav.arrow and Nav.arrow.frame)
	local Nearby = Nav.nearby
	if Nearby and Nearby.ShowMenu then
		group()
		add({ text = L["Nearby services"] .. "  \226\128\186", icon = "icon-goto", onClick = function()
			Nearby.ShowMenu(owner, { onBack = function() openMenu(owner, true) end, menuOpts = SUBMENU_OPTS })
		end })
	end

	group()
	if ns.GetDefault and ns.GetDefault("nav.routeStyle") ~= nil then
		add({ text = L["Route style"] .. "  \226\128\186", icon = "icon-explore", onClick = function() openRouteStyle(owner) end })
	end
	if ns.GetDefault and ns.GetDefault("nav.routeLines") ~= nil then
		add({
			text = L["Route lines"],
			icon = "layers",
			checked = ns.Get("nav.routeLines") and true or false,
			tip = L["The way to the goal on the world map and the minimap."],
			onClick = function() ns.Set("nav.routeLines", not ns.Get("nav.routeLines")) end,
		})
	end
	add({
		text = L["Arrival sound"],
		icon = "speaker",
		checked = ns.Get("nav.arrivalSound") and true or false,
		onClick = function() ns.Set("nav.arrivalSound", not ns.Get("nav.arrivalSound")) end,
	})

	group()
	add({
		text = L["Lock arrow"],
		icon = "lock",
		checked = ns.Get("ui.lockHud") and true or false,
		tip = L["Locks the arrow and action buttons in place. Shift-drag still moves them."],
		onClick = function() ns.Set("ui.lockHud", not ns.Get("ui.lockHud")) end,
	})
	add({
		text = L["Hide arrow"],
		icon = "dart",
		tip = L["Turn it back on from the minimap button or /polestar arrow."],
		onClick = function()
			if Nav.ToggleArrow then
				if ns.Get("nav.arrow") then Nav.ToggleArrow() end
			else
				ns.Set("nav.arrow", false)
			end
		end,
	})
	add({
		text = L["Reset arrow position"],
		icon = "reset",
		disabled = ns.Get("nav.arrowPos") == nil,
		onClick = function()
			if Nav.ResetArrowPosition then Nav.ResetArrowPosition() else ns.Set("nav.arrowPos", nil) end
		end,
	})

	group()
	add({
		text = L["Arrow settings"],
		icon = "gear",
		onClick = function()
			if ns.SetHidden then ns.SetHidden(false) end
			if ns.UI and ns.UI.ShowOptions then
				ns.UI.ShowOptions("arrow")
			else
				ns.Fire("SHOW_OPTIONS", "arrow")
			end
		end,
	})

	return items
end

ns.RegisterCommand("skipleg", function()
	if Nav.SayHandedOff() then return end
	skip()
end, L["Skip the travel route's current leg (a Hearthstone, teleport, flight, ride or portal: plan the rest without it; a walk or lift: mark it done)"], true)

---------------------------------------------------------------------------
-- Wiring
---------------------------------------------------------------------------

local function hookArrow()
	local a = Nav.arrow and Nav.arrow.frame
	if not a or Prompts.hooked then return end
	Prompts.hooked = true
	a:HookScript("OnMouseUp", function(self, mouse, upInside)
		if mouse == "RightButton" and upInside ~= false then openMenu(self) end
	end)
	a:HookScript("OnHide", function(self)
		local W = ns.Widgets
		if W and W.MenuShown and W.MenuShown(self) then W.HideMenu() end
	end)
	a:HookScript("OnEnter", function()
		if not GameTooltip then return end
		local leg = skippable()
		if leg then
			local T = Nav.travel
			local replans = T.SkipReplans and T.SkipReplans(leg)
			GameTooltip:AddLine(replans and L["Right-click to skip this leg."] or L["Right-click to mark this leg done."], Nav.RGB("textDim"))
		else
			GameTooltip:AddLine(L["Right-click: menu"], Nav.RGB("text"))
		end
		if ns.Theme then ns.Theme.TipDots(GameTooltip) end
		GameTooltip:Show()
	end)
	-- Its saved spot and scale (a /reload, the options), a drag, a new size:
	-- the frame's own calls, so this holds whatever moves it.
	hooksecurefunc(a, "SetPoint", replace)
	hooksecurefunc(a, "SetScale", replace)
	a:HookScript("OnSizeChanged", replace)
	a:HookScript("OnDragStop", replace)
	-- The button comes and goes with the arrow (Wanted reads its mode), and is as faint as it.
	a:HookScript("OnShow", update)
	a:HookScript("OnHide", update)
	hooksecurefunc(a, "SetAlpha", paint)
end

-- Nav calls these: the once-a-second tick, nav.* settings.
Prompts.Update = update
function Prompts:Refresh() update() end
function Prompts:OnSettings()
	update()
	replace()
end
Nav.RegisterModule(Prompts)

ns.On("ROUTE_CHANGED", update)
ns.On("ROUTE_ADVANCED", update)
ns.On("WAYPOINT_CHANGED", update)
ns.On("STEP_CHANGED", update)
ns.RegisterEvent("BAG_UPDATE_DELAYED", update)
ns.RegisterEvent("SPELLS_CHANGED", update)
ns.RegisterEvent("BAG_UPDATE_COOLDOWN", paint)
ns.RegisterEvent("SPELL_UPDATE_COOLDOWN", paint)
ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", paint)

ns.OnLogin(function()
	hookArrow()
	update()
end)
