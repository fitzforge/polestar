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
--   leg.spell) and you can use it, a button just past the arrow's text (under
--   it; over it with nav.arrowTextPos "above") says what it does, "Hearth",
--   "Teleport: Orgrimmar", "Use <item>", with its key (a gamepad's button as
--   its chip while the gamepad is in use), and casts it with a left click. The
--   arrow's dial wears the house's glyph for the leg (Nav/Arrow.lua), never
--   the game's icon. While the leg waits on its cooldown the button greys and
--   counts down, "Hearthstone ready in 4:12" (Travel.WaitText), and the
--   arrow's caption keeps the leg's own words. A teleport counts as castable
--   by the same rule as the Hearthstone slot of the button set:
--   Transit.Teleports, the spell known with its reagent at hand (a Mage's
--   Rune of Teleportation) or a talent that does away with it.
--   In a fight: the button is created, filled, sized, moved, shown and hidden
--   only out of combat (a secure button), so a change asked for in combat
--   waits for PLAYER_REGEN_ENABLED (the last request wins) while it keeps
--   doing what it did; hiding it is not possible then. Its words, colours and
--   key are plain regions and change at any time: it greys while the game
--   won't take the cast (IsUsableItem / IsUsableSpell: the Hearthstone in a
--   fight, a cooldown) and while the route asks for another cast than the one
--   it holds, so a greyed button is never one that does the wrong thing
--   unannounced. Off with nav.castPrompt, while the guide is hidden, and with
--   the arrow turned off (nav.arrow, #2009). The Hearthstone slot of the
--   button set (QoL/Buttons.lua, its own switch) offering the same cast does
--   not take it away: both cast.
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
local DEFAULT_Y = -262          -- under the arrow's default spot's text, for an arrow with no spot of its own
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
-- window and with the arrow it stands under: hiding Polestar takes it with
-- the arrow (kept with it: ns.ArrowHidden), turning the arrow off does too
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
	if (ns.LiteMode and ns.LiteMode()) or not ns.Get("nav.castPrompt") or not ns.Get("nav.arrow") or not ns.GuideWindowOn() or ns.ArrowHidden() or pauseDropsGuide() then return nil end
	return Prompts.ActionOf((currentLeg()))
end

---------------------------------------------------------------------------
-- The button
---------------------------------------------------------------------------

local H = 24          -- its height
local PAD = 12        -- px either side of its words
local GAP = 8         -- px between the arrow's last line of text and it
local KEY_GAP = 8     -- px between its words and its key
local LEAST = 72      -- its least width

local button
local want = {}      -- kind, id asked for
local applied = {}   -- kind, id the secure attributes hold
local placed = {}    -- where it was put: relPoint, x, y (UIParent units), width

-- The words on the button: "Hearth" for the Hearthstone, a teleport's own
-- name in the client's language ("Teleport: Orgrimmar", "Astral Recall"),
-- "Use <item>" for another item.
local function actionText(kind, id)
	if kind == "item" then
		if id == HEARTHSTONE then return ns.LC("travel button", "Hearth") end
		local C = ns.Compat
		local name = C and C.GetItemName and C.GetItemName(id)
		return name and L["Use %s"]:format(name) or L["Use the item"]
	end
	local name = spellName(id)
	return type(name) == "string" and name or ""
end

-- The leg's countdown while it waits on its cooldown ("Hearthstone ready in
-- 4:12", Travel.WaitText), else nil.
local function waitText()
	local T, leg = Nav.travel, currentLeg()
	return leg and T and T.WaitText and T.WaitText(leg) or nil
end

-- Whether the game would take the button's action now: not while the leg
-- waits, nor while the client says the item or spell can't be used (in a
-- fight, where it says so), nor while what it holds is not what the route
-- asks for (a change that waits for the fight to end).
local function usable()
	if not applied.kind or want.kind ~= applied.kind or want.id ~= applied.id then return false end
	if waitText() then return false end
	local C = ns.Compat
	if applied.kind == "spell" then
		local ok = C and C.IsSpellUsable and C.IsSpellUsable(applied.id)
		return ok ~= false
	end
	local fn = (C_Item and C_Item.IsUsableItem) or IsUsableItem
	if not fn then return true end
	local ok, yes = pcall(fn, applied.id)
	if not ok or (issecretvalue and issecretvalue(yes)) then return true end
	return yes and true or false
end

-- The key or gamepad button that clicks it, as the button set's keys read
-- (QoL/Buttons.lua KeyText): a gamepad's button as its chip while the
-- gamepad is in use (UI/Gamepad.lua), else the key's short name.
local ACTION = "CLICK " .. NAME .. ":LeftButton"
local function keyOf()
	local G = ns.Gamepad
	if G and G.IsActive and G.IsActive() and G.BindingKey then
		local key = G.BindingKey(ACTION)
		if key and G.IsPadKey(key) then return key, true end
	end
	local B = ns.QoL and ns.QoL.Buttons
	local key = B and B.BindingKey and B.BindingKey(ACTION) or (GetBindingKey and GetBindingKey(ACTION))
	return key and (B and B.KeyText and B.KeyText(key) or key) or nil, false
end

-- Its face: plain regions, any time (in a fight too). Its words, the key, its
-- colours, and greyed while it can't act (usable). The width it wants: the
-- words and the key.
local function paint()
	if not button or not applied.kind then return end
	local b = button
	local wait = want.kind == applied.kind and want.id == applied.id and waitText() or nil
	b.Label:SetText(wait or actionText(applied.kind, applied.id))
	local live = usable()
	b.psLive = live
	local W = ns.Widgets
	if W and W.Color then
		W.Color(b.Label, live and "buttonText" or "textDim")
	else
		b.Label:SetTextColor(Nav.RGB(live and "text" or "textDim"))
	end
	local key, pad = keyOf()
	local keyW = 0
	if pad and b.psChip then
		b.Key:Hide()
		keyW = b.psChip:SetKeys({ key }) or 0
		b.psChip:SetShown(keyW > 0)
	else
		if b.psChip then b.psChip:Hide() end
		b.Key:SetText(key or "")
		b.Key:SetShown(key ~= nil)
		keyW = key and b.Key:GetStringWidth() or 0
	end
	b.psKeyW = keyW
	b.Label:ClearAllPoints()
	b.Label:SetPoint("CENTER", b, "CENTER", keyW > 0 and -(keyW + KEY_GAP) / 2 or 0, 0)
	-- As faint as the arrow it stands under (nav.arrowAlpha, its combat opacity); a little fainter while greyed,
	-- its dim words still reading on bright ground.
	local a = Nav.arrow and Nav.arrow.frame
	b:SetAlpha((a and a:IsShown() and a:GetAlpha() or 1) * (live and 1 or 0.85))
end

-- The width its words want, for the next placing.
local function wantWidth()
	if not button then return LEAST end
	local w = button.Label:GetStringWidth() + (button.psKeyW > 0 and button.psKeyW + KEY_GAP or 0)
	return math.max(LEAST, math.floor(w + 2 * PAD + 0.5))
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
	b:SetSize(LEAST, H)
	b:Hide()
	b.psKeyW = 0
	-- The house button, in every look (Theme.Skin "button"): textures alone,
	-- so a repaint in a fight touches nothing protected. psOnWorld: it stands
	-- on the game world, so a look whose button is a faint wash (Halo) gives
	-- it a solid ground.
	local T = ns.Theme
	b.psTextButton, b.psOnWorld = true, true
	if T and T.Skin then T.Skin(b, "button") end
	local W = ns.Widgets
	b.Label = W and W.Text and W.Text(b, "label", "buttonText") or b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	b.Label:SetWordWrap(false)
	b.Key = W and W.Text and W.Text(b, "small", "textDim") or b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	b.Key:SetPoint("RIGHT", b, "RIGHT", -PAD, 0)
	local G = ns.Gamepad
	if G and G.Glyph then
		b.psChip = G.Glyph(b)
		b.psChip:SetPoint("RIGHT", b, "RIGHT", -PAD + 4, 0)
		b.psChip:Hide()
	end
	if T and T.OnChanged then T.OnChanged(paint) end

	-- Left click casts (type1 only); right click is left to the menu.
	b:HookScript("PostClick", ns.Hook("click Prompts b PostClick", function(self, mouse, down)
		if mouse == "RightButton" and not down then openMenu(self) end
	end))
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
		if GameTooltip and GameTooltip:GetOwner() == self then GameTooltip:Hide() end
	end)
	button = b
	Prompts.button = b
	-- Bindable from Quick Keybind Mode while it shows (only for a cast leg).
	local QB = ns.QoL and ns.QoL.QuickBind
	if QB then QB.Add(b) end
end

-- The spot just past the arrow's text (under it; over it with the text over
-- the dial, nav.arrowTextPos): the point of UIParent the arrow is held by,
-- and the button's edge's offset from it, in UIParent's units. Read from the
-- arrow's own anchor and size and the text it shows (Arrow.TextExtent; the
-- frame's own height while the arrow is hidden) rather than its measured
-- rectangle: right while the arrow is hidden or not laid out yet (a
-- /reload), and for any scale of either. -> relPoint, x, y, above | nil when
-- the arrow isn't held by one point of UIParent.
local function spotOf(A)
	local a = A.frame
	if a:GetNumPoints() ~= 1 then return nil end
	local point, rel, relPoint, x, y = a:GetPoint(1)
	if rel == nil then rel = a:GetParent() end
	if rel ~= UIParent or type(point) ~= "string" then return nil end
	local fx = point:find("LEFT") and 0 or point:find("RIGHT") and 1 or 0.5
	local fy = point:find("TOP") and 1 or point:find("BOTTOM") and 0 or 0.5
	local s = a:GetEffectiveScale() / UIParent:GetEffectiveScale()
	local h = a:GetHeight()
	local reach = a:IsVisible() and A.TextExtent and A.TextExtent() or (h - A.DIAL)
	local cx = ((x or 0) + (0.5 - fx) * a:GetWidth()) * s
	if A.TextAbove() then
		-- The dial at the frame's bottom edge, the text over it.
		return relPoint or point, cx, ((y or 0) - fy * h + A.DIAL + reach) * s + GAP, true
	end
	return relPoint or point, cx, ((y or 0) + (1 - fy) * h - A.DIAL - reach) * s - GAP, false
end

-- Just past the arrow's text, anchored to the same point of UIParent as the
-- arrow (so a new UI scale or screen size keeps it there). Not anchored to the
-- arrow frame itself: a secure button's anchor frame can't be moved in
-- combat. Out of combat only (secure).
local function place()
	local A = Nav.arrow
	local relPoint, x, y, above
	if A and A.frame then relPoint, x, y, above = spotOf(A) end
	if not relPoint then relPoint, x, y, above = "TOP", 0, DEFAULT_Y, false end
	local w = wantWidth()
	if placed.relPoint == relPoint and placed.x == x and placed.y == y and placed.w == w and placed.above == above then return end
	placed.relPoint, placed.x, placed.y, placed.w, placed.above = relPoint, x, y, w, above
	button:ClearAllPoints()
	button:SetPoint(above and "BOTTOM" or "TOP", UIParent, relPoint, x, y)
	button:SetSize(w, H)
	if A and A.frame then button:SetFrameLevel(A.frame:GetFrameLevel() + 10) end
end

-- The one secure change: create, place, fill and show, or empty and hide.
local function sync()
	local kind, id = want.kind, want.id
	if not kind then
		if button then
			button:SetAttribute("type1", nil)
			button:SetAttribute("item", nil)
			button:SetAttribute("spell", nil)
			button:Hide()
		end
		applied.kind, applied.id = nil, nil
		return
	end
	if not button then create() end
	button:SetAttribute("type1", kind)
	button:SetAttribute("item", kind == "item" and ("item:" .. id) or nil)
	button:SetAttribute("spell", kind == "spell" and spellName(id) or nil)
	applied.kind, applied.id = kind, id
	paint()
	place()
	button:Show()
end

local function update()
	local kind, id = Prompts.Wanted()
	want.kind, want.id = kind, id
	if kind == applied.kind and id == applied.id and (button == nil or button:IsShown() == (kind ~= nil)) and not queued.travel then
		paint()
		-- Its words or the arrow's text grew or shrank: it follows, out of combat.
		if kind and not inLockdown() then place() end
		return
	end
	paint()
	secure("travel", sync)
end

-- Whether the button shows (the arrow's caption leaves the countdown to it).
function Prompts.Shown() return button ~= nil and button:IsShown() and applied.kind ~= nil end

-- The arrow moved, was dragged, rescaled or resized: follow it (out of
-- combat; in combat, once it ends).
local function replace()
	if applied.kind then secure("place", place) end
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
	hooksecurefunc(a, "SetPoint", ns.Hook("hook SetPoint Prompts", replace))
	hooksecurefunc(a, "SetScale", ns.Hook("hook SetScale Prompts", replace))
	a:HookScript("OnSizeChanged", ns.Hook("size Prompts a", replace))
	a:HookScript("OnDragStop", replace)
	-- The button comes and goes with the arrow, stands past its text (which
	-- the arrow's mode sets), and is as faint as it.
	a:HookScript("OnShow", update)
	a:HookScript("OnHide", update)
	hooksecurefunc(a, "SetAlpha", ns.Hook("hook SetAlpha Prompts", paint))
end

-- Nav calls these: the once-a-second tick, nav.* settings.
Prompts.Update = update
function Prompts:Refresh(reason)
	if reason == "tick" and not applied.kind and not want.kind and not queued.travel and not (button and button:IsShown()) then return end
	update()
end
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
-- An item's name came in: the words of a button that uses it.
ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", function(_, id)
	if applied.kind == "item" and id == applied.id then update() end
end)
-- Each second of a cooldown the leg waits on (Travel.WatchWait), and as it ends: the countdown on the button.
ns.On("ROUTE_WAIT", update)
-- In and out of a fight: whether the game takes the cast (paint greys it).
ns.RegisterEvent("PLAYER_REGEN_DISABLED", paint)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", update)
-- Its key: a new binding, the gamepad taken up or put down.
ns.RegisterEvent("UPDATE_BINDINGS", update)
ns.On("GAMEPAD_BINDINGS_CHANGED", update)
ns.On("GAMEPAD_CHANGED", update)

ns.OnLogin(function()
	hookArrow()
	update()
end)
