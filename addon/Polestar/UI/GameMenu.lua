-- A "Polestar" button in the game menu (Esc), setting ui.gameMenuButton (on
-- by default, under Settings > Theme > Frames > Menus): it closes the menu and
-- opens the guide menu (SHOW_PICKER). It works in combat too.
--
-- Where: in the addon section near the top (Fitz, 2026-11-09: not under
-- "Return to Game"). Forever's menu (Blizzard_GameMenu) builds its buttons
-- in InitButtons from a pool, then a vertical layout stacks every shown
-- child by layoutIndex, a button's topPadding opening a section (Options,
-- Shop | AddOns, Edit Mode, Support, Macros | Log Out, Exit Game | Return to
-- Game). Ours is our own child of the menu with a layoutIndex between Shop's
-- (Options' without a shop) and the next button's and a section's padding:
-- a small section of its own after Shop. With EllesmereUI's button shown
-- there (EllesmereUI, its standalone builds too, anchors its buttons below
-- Shop and moves the menu's buttons down to make room), ours goes right under EllesmereUI's last
-- button, and a spacer of ours in the layout keeps the room for it. With
-- ElvUI's button shown (ElvUI anchors it below Macros after each layout and
-- moves the menu's buttons by hand around it), ours goes right under ElvUI's,
-- our spacer after Macros: a row of its own that moves with its neighbours.
--
-- Look: ours is made from the menu's own button template (its buttonTemplate,
-- GameMenuFrameButtonTemplate: the plain client's red three-slice button),
-- so it looks like its neighbours. A skin that restyles the menu's pooled
-- buttons (EllesmereUI's flat dark buttons) never reaches ours, so each time
-- the menu opens, and each time it is laid out again (a skin that resizes its
-- buttons lays it out after), ours mirrors the button it follows, read only:
-- its size, a template texture hidden there is hidden on ours, the label
-- takes its font and colour, and a skinned neighbour (its three slices
-- hidden) gets the skin's own button art when it set one (ClassicUI
-- Forever's red 1.x button, #2109), else a flat inset of ours behind the
-- label in the skin's colour and border (when EllesmereUI is loaded, through
-- its own border function on our frame). A neighbour ElvUI skinned (its
-- slices hidden, its backdrop on) gets ours skinned by ElvUI's own button
-- skin, as ElvUI skins its own menu button.
--
-- Taint: nothing of Blizzard's is written or moved. Our frames are made
-- under UIParent and then set under the menu; the hook after InitButtons
-- only reads the pool's buttons (their text, layoutIndex and size) and sets
-- fields on our own frames; the menu's own Layout places them. A client
-- with no InitButtons (the older menu of fixed buttons) gets the button
-- below the menu's bottom edge. Esc keeps closing the menu as before.
--
-- With the gamepad interface (ns.GamepadUI) there is no button: its focus
-- owns the game menu, and a frame of ours in it would be one more to walk.
--
-- Cost: two frames, made the first time the menu opens with the setting on.

local ADDON, ns = ...
local UI = ns.UI

ns.RegisterDefaults("ui", {
	gameMenuButton = true,
	gameMenuSound = true, -- the button's click, as the menu's own buttons click
})

local GameMenu = {}
UI.GameMenu = GameMenu

local SECTION = 20 -- the menu's own section gap (MainMenuFrameMixin.AddSection)
local GAP = 4 -- under EllesmereUI's last button, as its two buttons are apart

local button, spacer, ref -- ref: the menu's button ours follows this opening
local look -- our flat inset for a skinned menu: { frame, bg, edges, hl }

-- A way in that stays while Polestar is hidden: it brings Polestar back,
-- then opens the guide menu (or `event`'s window: SHOW_OPTIONS for the
-- settings).
function GameMenu.Open(event)
	local menu = _G.GameMenuFrame
	if menu and menu:IsShown() and not ns.GamepadUI() then
		if HideUIPanel then HideUIPanel(menu) else menu:Hide() end
	end
	ns.SetHidden(false)
	ns.Fire(event or "SHOW_PICKER")
end

local function wanted() return ns.Get("ui.gameMenuButton") and not ns.GamepadUI() end

local function build(menu, template)
	if button then return button end
	button = CreateFrame("Button", "PolestarGameMenuButton", UIParent, template)
	button:SetParent(menu)
	button:SetSize(144, 21)
	button:SetText("Polestar")
	-- Left: the guide menu; right: the settings window.
	button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	button:SetScript("OnClick", ns.Hook("click GameMenu button", function(_, which)
		ns.SetHidden(false)
		if ns.Get("ui.gameMenuSound") and SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION then ns.PlaySound(SOUNDKIT.IG_MAINMENU_OPTION) end
		GameMenu.Open(which == "RightButton" and "SHOW_OPTIONS" or nil)
	end))
	button:Hide()
	return button
end

-- The pooled button ours follows: the one labelled `text` if given, else
-- Shop, else Options; and the next layout index after it (the next button's,
-- or one more).
local function anchorButton(menu, text)
	local pool = menu.buttonPool
	if not (pool and pool.EnumerateActive) then return nil end
	local byText, indexes = {}, {}
	for b in pool:EnumerateActive() do
		local t = b.GetText and b:GetText()
		if t ~= nil then byText[t] = b end
		if type(b.layoutIndex) == "number" then indexes[#indexes + 1] = b.layoutIndex end
	end
	local after
	if text ~= nil then after = byText[text]
	else after = (_G.BLIZZARD_STORE ~= nil and byText[_G.BLIZZARD_STORE]) or (_G.GAMEMENU_OPTIONS ~= nil and byText[_G.GAMEMENU_OPTIONS]) end
	if not (after and type(after.layoutIndex) == "number") then return nil end
	local nextIndex = after.layoutIndex + 1
	for _, i in ipairs(indexes) do
		if i > after.layoutIndex and i < nextIndex then nextIndex = i end
	end
	return after, after.layoutIndex, nextIndex
end

-- EllesmereUI's menu buttons, its settings and its API (all read only). The
-- suite names them EllesmereUI_GameMenuButton, EllesmereUI_UnlockMenuButton,
-- EllesmereUIDB and EllesmereUI. A standalone build (one module with the core
-- bundled, #4014) is the same source with the token "EllesmereUI" renamed
-- throughout, so the names follow its prefix: <prefix>_GameMenuButton,
-- <prefix>DB, <prefix>. The buttons are children of the menu from login (they
-- are shown and placed only in EllesmereUI's own layout hook, after ours has
-- chosen), so they are found there by the end of their names, and the prefix
-- is what is left of it: EllesmereUI, or a standalone build's (it starts
-- EUI), so another addon's *_GameMenuButton (ElvUI's among them) is not
-- taken for it.
local function euiPrefix(p)
	return p ~= nil and (p == "EllesmereUI" or p:find("^EUI") ~= nil)
end
local function ellesmere()
	local menu = _G.GameMenuFrame
	local main, unlock, prefix
	if menu and menu.GetChildren then
		for _, c in ipairs({ menu:GetChildren() }) do
			local name = c ~= button and c ~= spacer and c.GetName and c:GetName()
			if type(name) == "string" then
				local p = name:match("^(.+)_GameMenuButton$")
				if euiPrefix(p) then main, prefix = c, p end
				p = name:match("^(.+)_UnlockMenuButton$")
				if euiPrefix(p) then unlock, prefix = c, p end
			end
		end
	end
	if not main then main = _G.EllesmereUI_GameMenuButton end
	if not unlock then unlock = _G.EllesmereUI_UnlockMenuButton end
	prefix = prefix or "EllesmereUI"
	return main, unlock, _G[prefix .. "DB"], _G[prefix]
end

-- EllesmereUI's last button shown under Shop this time, or nil: it shows them
-- out of combat unless its settings hide them (its saved settings).
local function ellesmereLast()
	local main, unlock, db = ellesmere()
	if not main or (InCombatLockdown and InCombatLockdown()) then return nil end
	local showMain = not (type(db) == "table" and db.hideGameMenuButton)
	local showUnlock = unlock ~= nil and type(db) == "table" and db.hideUnlockMenuButton == false
	if showUnlock then return unlock end
	if showMain then return main end
	return nil
end

-- ElvUI's own button, shown below Macros (in combat too), or nil.
local function elvuiButton()
	local b = _G.ElvUI_GameMenuButton
	if b and b.IsShown and b:IsShown() then return b end
	return nil
end

-- ElvUI's skins module, when ElvUI is loaded (its ElvUI global, E first).
local function elvuiSkins()
	local engine = _G.ElvUI
	local E = type(engine) == "table" and engine[1]
	if type(E) ~= "table" or type(E.GetModule) ~= "function" then return nil end
	local ok, S = pcall(E.GetModule, E, "Skins", true)
	return ok and type(S) == "table" and type(S.HandleButton) == "function" and S or nil
end

-- The template's three slices (BigRedThreeSlice names its middle Center; the
-- older templates Middle).
local SLICES = { "Left", "Middle", "Center", "Right" }

-- A skinned menu button: its three-slice parts are there and hidden (faded,
-- or hidden as ElvUI's skin does).
local function skinned(r)
	local parts = 0
	for _, k in ipairs(SLICES) do
		local t = r[k]
		if type(t) == "table" and t.GetAlpha then
			if (t:GetAlpha() or 1) > 0 and not (t.IsShown and not t:IsShown()) then return false end
			parts = parts + 1
		end
	end
	return parts > 0
end

local function textures(f)
	local out = {}
	for _, r in ipairs({ f:GetRegions() }) do
		if r.IsObjectType and r:IsObjectType("Texture") then out[#out + 1] = r end
	end
	return out
end

-- Our flat inset: the skin's background and a 1px border, 2px inside the
-- button (as the skinned neighbour's inset sits), a light hover.
local function flatLook(b)
	if look then return look end
	local f = CreateFrame("Frame", nil, UIParent)
	f:SetParent(b)
	f:SetPoint("TOPLEFT", b, "TOPLEFT", 2, -2)
	f:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -2, 2)
	f:SetFrameLevel(b:GetFrameLevel())
	local bg = f:CreateTexture(nil, "BACKGROUND", nil, -6)
	bg:SetAllPoints(f)
	local edges = {}
	for i, side in ipairs({ { "TOPLEFT", "TOPRIGHT" }, { "BOTTOMLEFT", "BOTTOMRIGHT" }, { "TOPLEFT", "BOTTOMLEFT" }, { "TOPRIGHT", "BOTTOMRIGHT" } }) do
		local e = f:CreateTexture(nil, "OVERLAY", nil, 7)
		e:SetPoint(side[1], f, side[1], 0, 0)
		e:SetPoint(side[2], f, side[2], 0, 0)
		if i <= 2 then e:SetHeight(1) else e:SetWidth(1) end
		edges[i] = e
	end
	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints(f)
	hl:SetColorTexture(1, 1, 1, 0.1)
	look = { frame = f, bg = bg, edges = edges, hl = hl }
	return look
end

-- The state art a skin set on the menu's button r over its faded slices
-- (ClassicUI Forever's red 1.x button): r has a normal texture of its own.
local STATES = { "Normal", "Pushed", "Highlight", "Disabled" }
local function skinArt(r)
	local n = type(r.GetNormalTexture) == "function" and r:GetNormalTexture()
	return n and type(n.GetTexture) == "function" and n:GetTexture() ~= nil or false
end

-- Ours takes r's state textures (file, coordinates, blend mode).
local function copyArt(b, r)
	for _, s in ipairs(STATES) do
		local get, set, mineOf = r["Get" .. s .. "Texture"], b["Set" .. s .. "Texture"], b["Get" .. s .. "Texture"]
		local t = type(get) == "function" and get(r)
		local file = t and type(t.GetTexture) == "function" and t:GetTexture()
		if file and type(set) == "function" then
			set(b, file)
			local mine = type(mineOf) == "function" and mineOf(b)
			if mine then
				local c = type(t.GetTexCoord) == "function" and { t:GetTexCoord() } or {}
				if #c == 8 then mine:SetTexCoord(unpack(c)) end
				local blend = type(t.GetBlendMode) == "function" and t:GetBlendMode()
				if blend then mine:SetBlendMode(blend) end
			end
		end
	end
end

local function copyFont(b, r)
	local mine, other = b:GetFontString(), r.GetFontString and r:GetFontString()
	if mine and other then
		local path, size, flags = other:GetFont()
		if path then mine:SetFont(path, size, flags or "") end
		local cr, cg, cb, ca = other:GetTextColor()
		if cr then mine:SetTextColor(cr, cg, cb, ca or 1) end
	end
end

-- Ours takes the look of the menu's button r (read only).
function GameMenu.Mirror(b, r)
	b, r = b or button, r or ref
	if not (b and r) then return end
	-- Its size: a skin may size the menu's buttons after the menu made them
	-- (ClassicUI Forever: 144 by 23, #2109).
	local w, h = r:GetWidth(), r:GetHeight()
	if w and w > 0 and h and h > 0 and (w ~= b:GetWidth() or h ~= b:GetHeight()) then b:SetSize(w, h) end
	local skin = skinned(r)
	-- Skinned by ElvUI (its backdrop on the button): ElvUI's button skin on
	-- ours, as it skins its own menu button.
	local S = skin and type(r.backdrop) == "table" and elvuiSkins()
	if S and pcall(S.HandleButton, S, b, nil, nil, nil, true) then
		if type(b.backdrop) == "table" and type(b.backdrop.SetInside) == "function" then pcall(b.backdrop.SetInside, b.backdrop, nil, 1, 1) end
		copyFont(b, r)
		if look then look.frame:Hide(); look.hl:Hide() end
		return
	end
	if skin and skinArt(r) then
		for _, k in ipairs(SLICES) do
			local t = b[k]
			if type(t) == "table" and t.SetAlpha then t:SetAlpha(0) end
		end
		copyArt(b, r)
		copyFont(b, r)
		if look then look.frame:Hide(); look.hl:Hide() end
		return
	end
	local theirs, n = textures(r), 0
	for _, t in ipairs(textures(b)) do
		if not (look and (t == look.hl)) then
			n = n + 1
			local other = theirs[n]
			t:SetAlpha(skin and other and (other:GetAlpha() or 1) or 1)
		end
	end
	copyFont(b, r)
	if not skin then
		if look then look.frame:Hide(); look.hl:Hide() end
		return
	end
	local l = flatLook(b)
	local _, _, db, eui = ellesmere()
	local c = type(db) == "table" and type(db.popupMenuButtonBackgroundColor) == "table" and db.popupMenuButtonBackgroundColor or nil
	l.bg:SetColorTexture(c and c.r or 0.1, c and c.g or 0.1, c and c.b or 0.1, c and c.a or 0.8)
	local themed = type(eui) == "table" and type(eui._applyBlizzardConfiguredBorder) == "function"
		and pcall(eui._applyBlizzardConfiguredBorder, l.frame, "popupMenuButton", 1)
	for _, e in ipairs(l.edges) do
		if themed then e:Hide() else e:SetColorTexture(1, 1, 1, 0.08); e:Show() end
	end
	l.frame:Show()
	l.hl:Show()
end

-- After the menu's InitButtons, before its Layout: place ours for this opening.
local function place(menu)
	local b = button
	if not wanted() then
		if b then b:Hide() end
		if spacer then spacer:Hide() end
		return
	end
	local after, index, nextIndex = anchorButton(menu)
	if not after then
		if b then b:Hide() end
		if spacer then spacer:Hide() end
		return
	end
	b = build(menu, type(menu.buttonTemplate) == "string" and menu.buttonTemplate or "MainMenuFrameButtonTemplate")
	ref = after
	local w, h = after:GetWidth(), after:GetHeight()
	if w and w > 0 and h and h > 0 then b:SetSize(w, h) end
	local eui, gap = ellesmereLast(), GAP
	if not eui and elvuiButton() and _G.MACROS ~= nil then
		-- ElvUI's button sits right below Macros: ours right below it, our
		-- spacer after Macros.
		local macros, i, n = anchorButton(menu, _G.MACROS)
		if macros then eui, gap, index, nextIndex = elvuiButton(), 0, i, n end
	end
	local mid = index + (nextIndex - index) / 2
	b:ClearAllPoints()
	if eui then
		-- Under EllesmereUI's or ElvUI's button; our spacer holds our room in
		-- the layout.
		if not spacer then
			spacer = CreateFrame("Frame", nil, UIParent)
			spacer:SetParent(menu)
		end
		spacer:SetSize(1, b:GetHeight() + gap)
		spacer.layoutIndex, spacer.topPadding = mid, nil
		spacer:Show()
		b.layoutIndex, b.topPadding = nil, nil
		b:SetPoint("TOP", eui, "BOTTOM", 0, -gap)
	else
		if spacer then spacer:Hide() end
		b.layoutIndex, b.topPadding = mid, SECTION
	end
	GameMenu.Mirror(b, after)
	b:Show()
end

-- The older menu (no InitButtons): our button below the menu's bottom edge.
function GameMenu.Refresh()
	local menu = _G.GameMenuFrame
	if not menu or GameMenu.managed then return end
	if wanted() then
		build(menu, "UIPanelButtonTemplate")
		local ref = _G.GameMenuButtonContinue
		local w, h = ref and ref:GetWidth() or 0, ref and ref:GetHeight() or 0
		button:SetSize(w > 0 and w or 144, h > 0 and h or 21)
		button:ClearAllPoints()
		button:SetPoint("TOP", menu, "BOTTOM", 0, -4)
		button:Show()
	elseif button then
		button:Hide()
	end
end

-- The button, once made (nil before the menu first opened with it on).
function GameMenu.Button() return button end
function GameMenu.Spacer() return spacer end

local function hook()
	local menu = _G.GameMenuFrame
	if not menu or GameMenu.hooked then return end
	GameMenu.hooked = true
	-- The menu's own layout methods are its mixin's, copied into its table.
	if type(rawget(menu, "InitButtons")) == "function" then
		GameMenu.managed = true
		hooksecurefunc(menu, "InitButtons", ns.Hook("hook InitButtons GameMenu", place))
		menu:HookScript("OnShow", function() if button and button:IsShown() then GameMenu.Mirror() end end)
		-- A skin that resizes the menu's buttons lays the menu out again
		-- (ClassicUI Forever): ours follows them then.
		if type(menu.Layout) == "function" then
			hooksecurefunc(menu, "Layout", ns.Hook("hook Layout GameMenu", function() if button and button:IsShown() then GameMenu.Mirror() end end))
		end
		return
	end
	menu:HookScript("OnShow", GameMenu.Refresh)
end

-- Turned off with the menu open: ours go now (the menu closes its gap when
-- it opens next); turned on, they come with the next opening.
ns.On("SETTING_CHANGED", function(path)
	if path ~= "ui.gameMenuButton" and path ~= "ui" and path ~= "" then return end
	if not GameMenu.managed then return GameMenu.Refresh() end
	if not wanted() then
		if button then button:Hide() end
		if spacer then spacer:Hide() end
	end
end)

ns.OnLogin(hook)
