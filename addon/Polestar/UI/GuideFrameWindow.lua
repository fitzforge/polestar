-- Where and when the guide window shows: position, size, scale, opacity, the
-- lock, moving and resizing, and the combat and instance rules (UI/GuideFrame.lua).

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local UI, Theme, W, Anim, L, floor, max, min = ns.UI, ns.Theme, ns.Widgets, ns.Anim, ns.L, math.floor, math.max, math.min
	local resetModel = GF.ResetModel

	-- The window's parts and sizes, handed over by the core (GF.Bind).
	local F, nav, grip
	GF.Bind(function(p, m)
		F, nav, grip = p.F, p.nav, p.grip
	end)
	local inCombat = false
	local inInstance, openInside = false, false -- in a dungeon or raid; opened there by the player
	local shownOnEntry = false -- ui.shown when this visit began
	local dock, noticeQueued

	local function dockHeights()
		if not F:IsShown() then return 0, 0 end
		local height = dock.collapsed and (nav:GetHeight() + (GF.StripShown() and GF.StripH() or 0)) or F:GetHeight()
		height = min(dock.limit, height)
		return height, height > 0 and max(height, F.psNaturalHeight or height) or 0
	end

	local function notifyDock()
		if not (dock and F) or noticeQueued then return end
		noticeQueued = true
		ns.After(0, function()
			noticeQueued = nil
			if not dock then return end
			local height, natural = dockHeights()
			local animate = dock.animate
			dock.animate = nil
			if height ~= dock.height or natural ~= dock.natural then
				dock.height, dock.natural = height, natural
				ns.SafeCall(dock.changed, height, animate, natural)
			end
		end)
	end
	GF.NotifyDockSize = notifyDock

	function GF.Docked() return dock ~= nil end
	function GF.DockLimit() return dock and dock.limit end
	function GF.DockWidth() return dock and dock.width end
	function GF.Embedded() return dock and dock.embedded == true end
	function GF.DockToggle() return dock and dock.toggle, dock and dock.collapsed end

	---------------------------------------------------------------------------
	-- Window state from settings
	---------------------------------------------------------------------------

	local function targetAlpha()
		if dock then return 1 end
		local a = ns.Get("ui.opacity") or 1
		if inCombat and ns.Get("ui.combat") == "fade" then a = a * GF.Num("combatAlpha") end
		-- The cursor away from the window: guideWindow.idleAlpha (1: no fade).
		if not GF.IsHovering() then a = a * GF.Num("idleAlpha") end
		return a
	end

	-- With ui.instance "hide" (the default), the window waits out a dungeon,
	-- raid, battleground or arena until the player opens it there. Like combat
	-- it never writes ui.shown, so leaving brings back what the player had.
	-- Unlike combat it takes what goes with the guide along (ns.GuideShown).
	local function hiddenInside()
		return inInstance and not openInside and ns.Get("ui.instance") == "hide"
	end

	-- What the window's own rules hide now: a fight (ui.combat "hide") and an
	-- instance it waits out (ui.instance "hide"). The floating launcher
	-- (UI/Launcher.lua) follows them; GUIDE_VISIBILITY says they may have changed.
	-- With guideWindow.hideTaxi, a flight too.
	function GF.RulesHide()
		return (inCombat and ns.Get("ui.combat") == "hide") or hiddenInside() or GF.OnTaxi()
	end
	function GF.OnTaxi()
		return ns.Get("guideWindow.hideTaxi") and UnitOnTaxi and UnitOnTaxi("player") and true or false
	end

	-- Pause (Core/Init.lua) hides the window too, never writing ui.shown;
	-- it stays out of GF.RulesHide, so the floating launcher stays as a way back.
	function GF.ApplyVisibility()
		ns.SetGuideAwayInside(hiddenInside() and ns.Get("ui.shown"))
		ns.Fire("GUIDE_VISIBILITY")
		if not F then return end
		local show = ns.Get("ui.shown") and not GF.RulesHide() and not ns.PauseHides("window")
		F:SetShown(show and true or false)
		notifyDock()
	end

	-- The toggle (/polestar, the key binding, the minimap button) inside, with
	-- ui.instance "hide" and the window on, now and on the way in: opens or
	-- closes it for this visit, ui.shown untouched. -> true when it did. A
	-- window that was off on the way in toggles ui.shown as anywhere else, so
	-- closing it there keeps it off after leaving.
	function GF.ToggleInside()
		if not (inInstance and shownOnEntry and ns.Get("ui.instance") == "hide" and ns.Get("ui.shown")) then return false end
		openInside = not openInside
		GF.ApplyVisibility()
		return true
	end

	function GF.ApplyAlpha(animate)
		if not F then return end
		if animate then
			Anim.To(F, "alpha", F:GetAlpha(), targetAlpha(), Anim.SLOW, "out")
		else
			Anim.Stop(F, "alpha")
			F:SetAlpha(targetAlpha())
		end
	end

	-- The corner the window is pinned by and that corner's y: the bottom-left
	-- with ui.growUp (a longer step pushes the top edge up), else the top-left
	-- (it pushes the bottom edge down). ui.pos holds that corner.
	local function pinCorner()
		if ns.Get("ui.growUp") then return "BOTTOMLEFT", F:GetBottom() end
		return "TOPLEFT", F:GetTop()
	end

	function GF.ApplyPosition()
		if not F then return end
		if dock then
			F:ClearAllPoints()
			F:SetPoint("TOPLEFT", dock.host, "TOPLEFT")
			return
		end
		local pos = ns.Get("ui.pos")
		F:ClearAllPoints()
		if type(pos) == "table" and type(pos[1]) == "number" and type(pos[2]) == "number" then
			F:SetPoint(ns.Get("ui.growUp") and "BOTTOMLEFT" or "TOPLEFT", UIParent, "BOTTOMLEFT", pos[1], pos[2])
		elseif ns.Get("ui.growUp") then
			F:SetPoint("BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -64, 240)
		else
			F:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -64, -240)
		end
	end

	-- The corner exactly where the window stands: rounded, the re-pin would move
	-- it by part of a pixel on the drop and its text would shift on the grid.
	function GF.SavePosition()
		if not F or dock then return end
		local l = F:GetLeft()
		local _, y = pinCorner()
		if l and y then ns.Set("ui.pos", { l, y }) end
	end

	function GF.ApplyLock()
		if not F then return end
		grip:SetShown(not dock and not ns.Get("ui.locked"))
	end

	function GF.ApplyWidth()
		if not F then return end
		local w = ns.Get("ui.width") or 340
		F:SetWidth(dock and dock.width or min(UI.MAX_WIDTH, max(UI.MIN_WIDTH, w)))
		GF.Layout()
	end

	function GF.ApplyCompact()
		if not F then return end
		GF.Render()
		GF.Layout()
	end

	-- Scale about the pinned corner, so the window stays where the user put
	-- it, then repaint so 1px lines land on the new pixel grid. From the scale
	-- Polestar set last (GF.scale), not the window's own: another addon may hold
	-- the window out of sight at a scale far below a pixel (ns.OutOfSight), and a
	-- place worked out from that would land in the corner of the screen.
	-- ui.scale kept inside UI.MIN_SCALE..UI.MAX_SCALE: a tiny or huge stored
	-- number (an imported profile) never leaves the window unreadable.
	local function scaleSetting()
		return min(UI.MAX_SCALE, max(UI.MIN_SCALE, tonumber(ns.Get("ui.scale")) or 1))
	end
	GF.ScaleSetting = scaleSetting

	function GF.ApplyScale()
		if dock then return end
		local new = scaleSetting()
		local old = GF.scale or F:GetScale()
		if old == new then return end
		local l = F:GetLeft()
		local corner, y = pinCorner()
		F:SetScale(new)
		GF.scale = new
		if l and y and type(ns.Get("ui.pos")) == "table" then
			F:ClearAllPoints()
			F:SetPoint(corner, UIParent, "BOTTOMLEFT", l * old / new, y * old / new)
			ns.Set("ui.pos", { l * old / new, y * old / new })
		end
		Theme.Refresh()
	end

	local APPLY = {
		-- Shown inside (a guide picked, /polestar show, the switch): open for the visit.
		["ui.shown"] = function()
			-- Turned on while paused (a guide picked, a toast's button, the
			-- gamepad's focus): the player asked for it, so Polestar resumes (with
			-- its chat line). Only an explicit ns.Set lands here (the load applies
			-- everything through applyAll), so a /reload stays paused.
			if ns.Get("ui.shown") and ns.IsLoggedIn() and ns.PauseHides("window") then ns.SetPaused(false, "window") end
			if inInstance and ns.Get("ui.shown") then openInside = true end
			GF.ApplyVisibility()
		end,
		["ui.instance"] = function() GF.ApplyVisibility() end,
		["ui.scale"] = function() GF.ApplyScale() end,
		["ui.opacity"] = function() GF.ApplyAlpha(false) end,
		["ui.bgOpacity"] = function() GF.ApplyStyle() end,
		["ui.style"] = function() GF.ApplyStyle() end,
		["ui.barShown"] = function() GF.ApplyStyle() end,
		["ui.backing"] = function() GF.ApplyStyle() end,
		["ui.locked"] = function() GF.ApplyLock() end,
		["ui.compact"] = function() GF.ApplyCompact() end,
		["ui.width"] = function() GF.ApplyWidth() end,
		-- With Grow upward the room above the bottom edge sets the window's height.
		["ui.pos"] = function() GF.ApplyPosition(); if ns.Get("ui.growUp") or ns.Get("ui.heightMode") == "auto" then GF.Layout() end end,
		-- Re-pin by the other corner where the window stands now, so it does not jump.
		["ui.growUp"] = function() GF.SavePosition(); GF.Layout() end,
		["ui.barsBottom"] = function() GF.Layout() end,
		["ui.upcoming"] = function() GF.Render() end,
		["ui.upcomingOpen"] = function() GF.Render() end,
		["ui.showNotes"] = function() GF.Render() end,
		["ui.notesOpen"] = function() GF.SetTipOpen(ns.Get("ui.notesOpen") and true or false); GF.Render() end,
		["ui.newInForever"] = function() GF.Render() end,
		-- The class quest card full, compact or off (UI/ClassCard.lua).
		["toasts.classcard.mode"] = function() GF.Render() end,
		-- Setting a height while Automatic switches to Fixed: the player asked for that height.
		["ui.maxHeight"] = function() if ns.Get("ui.heightMode") == "auto" then ns.Set("ui.heightMode", "fixed") else GF.Layout() end end,
		["ui.heightMode"] = function() GF.Layout() end,
		["ui.footAt"] = function() GF.Layout() end,
		-- Another way of reading the card: nothing kept from the one before.
		["ui.wholeStep"] = function() resetModel(); GF.Render() end,
		["ui.combat"] = function() GF.ApplyVisibility(); GF.ApplyAlpha(false) end,
		["ui.font"] = function() GF.Layout() end,
		["nav.nearbyButton"] = function()
			GF.ApplyHeader()
			GF.Layout()
		end,
	}

	-- The header's actions the player puts there (guideWindow.lookupButton,
	-- nav.nearbyButton and the menu's own: Settings, Quick settings, Hand in,
	-- Choose guide); off, the guide menu has them. Skip sits left of the last.
	function GF.ApplyHeader()
		nav.Lookup:SetShown(GF.On("lookupButton"))
		nav.Nearby:SetShown(ns.Get("nav.nearbyButton") ~= false)
		nav.Settings:SetShown(GF.On("settingsButton"))
		nav.QuickSettings:SetShown(UI.QuickSettings ~= nil and GF.On("quickSettingsButton"))
		nav.HandIn:SetShown(GF.On("handInButton"))
		nav.ChooseGuide:SetShown(GF.On("chooseGuideButton"))
		GF.AnchorHeader()
	end

	-- Every setting applied anew. A copy's place, its scale on its host and
	-- whether it shows are its host's.
	local function applyAll()
		GF.ApplySkin()
		if GF.live then
			GF.scale = scaleSetting()
			F:SetScale(dock and 1 or GF.scale)
			GF.ApplyPosition()
		end
		GF.ApplyLock()
		GF.ApplyHeader()
		GF.ApplyWidth()
		GF.ApplyAlpha(false)
		GF.ApplyStyle()
		GF.ApplyCompact()
		if GF.live then GF.ApplyVisibility() end
	end

	if GF.live and ns.API then
		local api = { version = 1 }
		ns.API.GuideDock = api

		local function validHost(host)
			local kind = type(host)
			if kind ~= "table" and kind ~= "userdata" then return false end
			if type(host.IsObjectType) ~= "function" or not host:IsObjectType("Frame") then return false end
			local current = host
			while current do
				if current == F then return false end
				current = current:GetParent()
			end
			return true
		end

		function api.Mount(owner, host, width, limit, changed, collapsed, toggle, embedded)
			if not (F and type(owner) == "string" and owner ~= "" and validHost(host)
				and type(width) == "number" and width >= 200 and width < math.huge
				and type(limit) == "number" and limit >= 100 and limit < math.huge and type(changed) == "function")
				or (dock and dock.owner ~= owner) or InCombatLockdown() then return false end
			local first = not dock
			local parent, strata, level = F:GetParent(), F:GetFrameStrata(), F:GetFrameLevel()
			if dock then parent, strata, level = dock.parent, dock.strata, dock.level end
			dock = { owner = owner, host = host, width = width, limit = limit, changed = changed,
				collapsed = collapsed == true, toggle = type(toggle) == "function" and toggle or nil,
				embedded = embedded == true, parent = parent, strata = strata, level = level }
			if first and not GF.dockWatching then
				GF.dockWatching = true
				F:HookScript("OnSizeChanged", notifyDock)
				F:HookScript("OnShow", notifyDock)
				F:HookScript("OnHide", notifyDock)
			end
			F:SetParent(host)
			F:SetFrameStrata(host:GetFrameStrata())
			F:SetFrameLevel(host:GetFrameLevel() + 1)
			F:SetClampedToScreen(false)
			applyAll()
			notifyDock()
			return true
		end

		function api.Unmount(owner)
			if not dock or dock.owner ~= owner or InCombatLockdown() then return false end
			local previous = dock
			dock = nil
			F:SetParent(previous.parent)
			F:SetFrameStrata(previous.strata)
			F:SetFrameLevel(previous.level)
			F:SetClampedToScreen(true)
			applyAll()
			ns.SafeCall(previous.changed, 0)
			return true
		end

		function api.Resize(owner, limit)
			if not dock or dock.owner ~= owner or InCombatLockdown()
				or type(limit) ~= "number" or not (limit >= 100 and limit < math.huge) then return false end
			if dock.limit ~= limit then
				dock.limit = limit
				GF.Layout()
			end
			return true, dockHeights()
		end

		function api.Collapse(owner, collapsed)
			if not dock or dock.owner ~= owner then return false end
			collapsed = collapsed == true
			if dock.collapsed == collapsed then return true end
			dock.collapsed, dock.animate = collapsed, true
			if dock.embedded then GF.Layout() else GF.LayoutNavigator(F:GetWidth()) end
			notifyDock()
			return true
		end
	end

	-- A copy, drawn by its host (it hears no setting change): every setting
	-- applied anew, its content filled in and laid out at the width the
	-- settings give, then no part of it taking the pointer (GF.MouseOff).
	function GF.Draw()
		GF.UpdateXP()
		applyAll()
		GF.MouseOff()
	end

	-- No part of a copy takes a click, the wheel or the pointer; its frame keeps
	-- the hover alone (the window's look under the cursor). After every draw:
	-- rows, tabs and lines are made as they are first needed.
	function GF.MouseOff()
		local function off(f)
			f:EnableMouse(false)
			f:EnableMouseWheel(false)
			for _, c in ipairs({ f:GetChildren() }) do off(c) end
		end
		for _, c in ipairs({ F:GetChildren() }) do off(c) end
	end

	---------------------------------------------------------------------------
	-- Move and resize
	---------------------------------------------------------------------------

	local savePosition = GF.SavePosition

	-- After a move (ns.DragWindow, which the bars and the foot carry): the spot kept.
	local function dragStop()
		savePosition()
		-- The class quest card on the window flips below it when there is no room above.
		if UI.ClassToast and UI.ClassToast.Place then UI.ClassToast.Place(false) end
	end

	local function resizeUpdate(self)
		local x = GetCursorPosition() / F:GetEffectiveScale()
		local w = min(UI.MAX_WIDTH, max(UI.MIN_WIDTH, floor(self.psStartW + (x - self.psStartX) + 0.5)))
		-- The step browser open: the grip drags its height too, away from the
		-- pinned edge (down, or up with Grow upward).
		local SL = UI.StepList
		local h = self.psStartH
		if h and SL and SL.open then
			local y = select(2, GetCursorPosition()) / F:GetEffectiveScale()
			local dy = ns.Get("ui.growUp") and y - self.psStartY or self.psStartY - y
			h = max(120, floor(h + dy + 0.5))
		else
			h = nil
			-- Vertical, under Fixed or Automatic (ui.heightMode): the height follows
			-- the mouse by how far it moved, down with the top edge pinned, up with
			-- Grow upward. Under Automatic, a few px of it switch to Fixed; under
			-- Follows the step the grip sets the width alone.
			local mode = ns.Get("ui.heightMode")
			local y = select(2, GetCursorPosition()) / F:GetEffectiveScale()
			local dy = (self.psStartY - y) * (ns.Get("ui.growUp") and -1 or 1)
			if (mode == "fixed" or mode == "auto") and self.psStartCap and (self.psSized or math.abs(dy) >= 3) then
				self.psSized = true
				-- The screen's own pixels (GetPhysicalScreenSize), whatever the UI scale, as the Options row reads them.
				local screen = UIParent:GetHeight() * Theme.PixelsPerUnit(UIParent)
				local px = floor((self.psStartCap + dy) * Theme.PixelsPerUnit(F) + 0.5)
				local share = min(1, max(0.3, px / screen))
				if mode == "auto" then ns.Set("ui.heightMode", "fixed") end
				if share ~= GF.dragShare then
					GF.dragShare = share
					GF.Layout()
				end
				GF.ShowLimit(true)
			end
		end
		if w ~= floor(F:GetWidth() + 0.5) or (h and h ~= SL.height) then
			F:SetWidth(w)
			if h then SL.height = h end
			GF.Layout()
		end
	end

	local function resizeStart(self)
		if dock or ns.Get("ui.locked") then return end
		-- Grow from the left edge: pin the window by its left corner first.
		local l = F:GetLeft()
		local corner, y = pinCorner()
		if l and y then
			F:ClearAllPoints()
			F:SetPoint(corner, UIParent, "BOTTOMLEFT", l, y)
		end
		self.psStartX = GetCursorPosition() / F:GetEffectiveScale()
		self.psStartW = F:GetWidth()
		local SL = UI.StepList
		self.psStartH = SL and SL.open and (SL.height or F:GetHeight()) or nil
		self.psStartY = select(2, GetCursorPosition()) / F:GetEffectiveScale()
		self.psStartCap = GF.CapHeight and GF.CapHeight() or nil
		self.psSized = false
		self:SetScript("OnUpdate", ns.Safe(resizeUpdate))
	end

	local function resizeStop(self)
		if not self:GetScript("OnUpdate") then return end
		self:SetScript("OnUpdate", nil)
		GF.ShowLimit(false)
		local share = GF.dragShare
		GF.dragShare = nil
		if share then ns.Set("ui.maxHeight", share) end
		ns.Set("ui.width", floor(F:GetWidth() + 0.5))
		local SL = UI.StepList
		if self.psStartH and SL and SL.open and SL.height then ns.Set("ui.stepListHeight", SL.height) end
		self.psStartH = nil
		savePosition()
	end

	-- The combat events may have fired before a /reload or reconnect.
	local function combatNow()
		local C = ns.Compat
		if C and C.InCombat then
			local ok, v = pcall(C.InCombat)
			if ok then return v and true or false end
		end
		return InCombatLockdown and InCombatLockdown() and true or false
	end
	-- The live window's settings, fights and visits (a copy's host draws it anew).
	if GF.live then
		ns.OnLogin(function()
			inCombat = combatNow()
			applyAll()
			GF.Render()
		end)
		-- A live change (a slider dragged) of the window's own ground: that alone,
		-- the restyle and its layout when the change settles. The theme's live
		-- repaint paints the ground's every-window opacity and colours itself.
		local LIVE = { ["guideWindow.bgOpacity"] = true, ["guideWindow.bgColor"] = true }
		ns.On("SETTING_CHANGED", function(path)
			if not F then return end
			if ns.SettingLive() then
				if LIVE[path] then return GF.ApplyGround() end
				if Theme.LivePaints(path) then return end
			end
			local fn = APPLY[path]
			if fn then
				fn()
			elseif path == "" or path == "ui" then
				-- Every setting at once (a profile switch, Reset all): what each
				-- one's own change does above, the step's tip as the profile starts
				-- it and the card read afresh included.
				applyAll()
				GF.SetTipOpen(ns.Get("ui.notesOpen") and true or false)
				resetModel()
				if path == "" then GF.ApplyLook() end
				GF.Render()
			elseif path == "guideWindow" then
				GF.ApplyLook()
			elseif type(path) == "string" and path:sub(1, 12) == "guideWindow." then
				GF.ApplyLook(path:sub(13))
			end
		end)
		ns.RegisterEvent("PLAYER_REGEN_DISABLED", function()
			inCombat = true
			W.HideMenu()
			GF.ApplyVisibility()
			GF.ApplyAlpha(true)
		end)
		ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
			inCombat = false
			GF.ApplyVisibility()
			GF.ApplyAlpha(true)
			-- Off-route timer rows held through the fight (GF.FillHere) catch up.
			if ns.Timed and ns.IsLoggedIn() then GF.HereChanged() end
		end)
	end
	-- Dungeons, raids, battlegrounds and arenas: not scenarios.
	local INSTANCE_KINDS = { party = true, raid = true, pvp = true, arena = true }
	local function instanceNow()
		local C = ns.Compat
		if not (C and C.IsInInstance) then return false end
		local ok, inside, kind = pcall(C.IsInInstance)
		return (ok and inside and INSTANCE_KINDS[kind]) and true or false
	end

	-- How to bring the window back inside: the minimap button's menu (when the
	-- button is on: its click hides or shows all of Polestar), the toggle's key
	-- binding (when bound, named as the client names it: "Ctrl-P"), else
	-- /polestar (never with the gamepad interface, which has no slash commands).
	function GF.HowToShow()
		local button = ns.Get("maps.minimapButton")
		local key = GetBindingKey and GetBindingKey("POLESTAR_TOGGLE")
		if key == "" then key = nil end
		local named = key and GetBindingText and GetBindingText(key)
		if type(named) == "string" and named ~= "" then key = named end
		if button and key then return L["Press %s, or right-click the minimap button and pick Guide window, to show it."]:format(key) end
		if button then return L["Right-click the minimap button and pick Guide window to show it."] end
		if ns.GamepadUI() then
			if key then return L["Press %s to show it."]:format(key) end
			return L["Turn on the minimap button or bind a key to show it."]
		end
		if key then return L["Press %s or type /polestar to show it."]:format(key) end
		return L["Type /polestar to show it."]
	end

	-- The first time on this account the window hides itself on the way in, a
	-- notice at the top of the screen (Nav/Alerts.lua) says how to bring it
	-- back for 12 seconds, and one chat line says where the setting is.
	-- Accounts told before by the chat line alone (instanceHideTold) see the
	-- notice once too. Not while Polestar is hidden: the player hid it all, and
	-- the hint waits for an entry Polestar is shown on; nor while paused,
	-- which put the window away itself and said how to resume.
	local function hintHiddenOnce()
		local db = ns.DB()
		if db.instanceHint or ns.Hidden() or ns.Paused() then return end
		db.instanceHint = true
		db.instanceHideTold = nil
		local howTo = GF.HowToShow()
		local alerts = ns.Nav and ns.Nav.alerts
		if alerts and alerts.ShowNotice then alerts.ShowNotice(L["Polestar is hidden here"], howTo, 12) end
		ns.Print(L["The guide window hides in dungeons and battlegrounds. %s Change it in Settings > Guide window."]:format(howTo))
	end

	-- The notice goes as soon as the window is back.
	if GF.live then
		ns.On("GUIDE_SHOWN", function(shown)
			local alerts = ns.Nav and ns.Nav.alerts
			if shown and alerts and alerts.HideNotice then alerts.HideNotice() end
		end)
	end

	-- Every way in or out passes a loading screen, a /reload included. Going in
	-- or out ends a visit, so the next one starts hidden again.
	local function checkInstance()
		local now = instanceNow()
		local entered = now and not inInstance
		if now ~= inInstance then
			openInside = false
			shownOnEntry = ns.Get("ui.shown") and true or false
		end
		inInstance = now
		GF.ApplyVisibility()
		if entered and hiddenInside() and ns.Get("ui.shown") then hintHiddenOnce() end
	end
	if GF.live then
		ns.RegisterEvent("PLAYER_ENTERING_WORLD", checkInstance)
		ns.RegisterEvent("ZONE_CHANGED_NEW_AREA", checkInstance)
		-- Paused or resumed: the window goes or comes back as it was.
		ns.On("POLESTAR_PAUSED", function() GF.ApplyVisibility() end)
	end

	-- The window's size back to its defaults (the guide menu's Reset window
	-- size): width, scale and height cap, each to its default. Its place stays.
	GF.WINDOW_SIZE_KEYS = { "ui.width", "ui.scale", "ui.maxHeight" }
	function GF.SizeChanged()
		for _, path in ipairs(GF.WINDOW_SIZE_KEYS) do
			if ns.GetStored(path) ~= nil then return true end
		end
		return false
	end
	function GF.ResetSize()
		ns.Batch(function()
			for _, path in ipairs(GF.WINDOW_SIZE_KEYS) do ns.Set(path, ns.GetDefault(path)) end
		end)
	end

	GF.ApplyAll = applyAll
	GF.DragStop, GF.ResizeStart, GF.ResizeStop = dragStop, resizeStart, resizeStop

	-- In a fight now (PLAYER_REGEN_*).
	function GF.InCombat() return inCombat end
end)
