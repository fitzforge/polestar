-- The guide window's menu and its Nearby services button (UI/GuideFrame.lua).

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local UI, W, L = ns.UI, ns.Widgets, ns.L
	local Engine, transparent, tabsOf = GF.Engine, GF.Transparent, GF.TabsOf
	-- The pin glyph the menu's pin rows wear (Media/UI has none of its own).
	local PIN_ICON = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Map\\icon-pin-small"

	-- Is the header's button `key` (nav.Skip, nav.Report, nav.Lookup,
	-- nav.Settings...) on screen? Its menu row then goes: the header already
	-- offers it.
	local function inHeader(key)
		local nav = GF.menuButton and GF.menuButton:GetParent()
		local b = nav and nav[key]
		return b ~= nil and b:IsVisible() and true or false
	end

	-- The window's toggles as the menu's top bar (W.ShowMenu's bar): Compact,
	-- Transparent, Lock and Pause. No Hide: a window hidden from its own menu
	-- left no way back but a slash command. Its caption names the toggle under
	-- the pointer, else it is blank, or says Polestar is paused while it is.
	local function windowBar(clear)
		local paused = ns.Paused() ~= nil
		return { caption = paused and L["Polestar is paused"] or nil, captionColor = paused and "warning" or nil, bar = {
			-- Compact and super compact (ui.minimal), one at a time: either one switches the other off.
			{ text = L["Compact mode"], icon = "compact", checked = ns.Get("ui.compact") and not GF.Minimal() or false, onClick = function()
				local on = not ns.Get("ui.compact") or GF.Minimal()
				ns.Set("ui.minimal", false)
				ns.Set("ui.compact", on)
			end },
			{ text = L["Super compact"], icon = "window", checked = GF.Minimal(), onClick = function() ns.Set("ui.minimal", not GF.Minimal()) end },
			{ text = L["Transparent"], icon = "layers", checked = clear, onClick = function() ns.Set("ui.style", clear and "standard" or "transparent") end },
			{ text = L["Lock window"], icon = "lock", checked = ns.Get("ui.locked") and true or false, onClick = function() ns.Set("ui.locked", not ns.Get("ui.locked")) end },
			-- Pause (Core/Init.lua): the arrow, this window and its nudges step aside until you are back out of a dungeon alive.
			{ text = L["Pause"], icon = "pause", checked = paused, onClick = function() ns.TogglePaused() end },
		} }
	end

	---------------------------------------------------------------------------
	-- Menu
	---------------------------------------------------------------------------

	local openMenu

	-- The rows of each group A to Z by their text (colour codes left out), items[first] to items[last]; the
	-- toggle bar and the separators stay where they are.
	local function sortGroups(items, first, last)
		local i = first
		while i <= last do
			local j = i
			while j <= last and not (items[j].separator or items[j].bar) do j = j + 1 end
			if j - i > 1 then
				local run, key = {}, {}
				for k = i, j - 1 do
					local it = items[k]
					run[#run + 1] = it
					key[it] = (((it.text or ""):gsub("|c%x%x%x%x%x%x%x%x", "")):gsub("|r", "")):lower()
				end
				table.sort(run, function(a, b) return key[a] < key[b] end)
				for k = i, j - 1 do items[k] = run[k - i + 1] end
			end
			i = j + 1
		end
	end

	-- The open tabs' page of the menu (GF.TabListItems): every guide open, the
	-- one in view checked, New tab and Reopen closed tab. Back returns to the
	-- menu.
	local function openTabsPage(button)
		local items = {
			{ text = L["Back"], icon = "chevron-left", onClick = function() openMenu(button) end },
			{ separator = true },
		}
		for _, it in ipairs(GF.TabListItems()) do items[#items + 1] = it end
		W.ShowMenu(button, items, { current = true })
	end

	function openMenu(button)
		if W.MenuShown(button) then return W.HideMenu() end
		local E = Engine()
		local hasGuide = E and E.GetGuide and E.GetGuide()
		local clear = transparent()
		-- With two guides or more open, their list takes New tab's place, and
		-- New tab and Reopen closed tab go in it: the strip can be hidden
		-- (compact mode, Options), and the menu still lists and switches them.
		-- A hover on the row shows the list beside the menu (W.ShowMenu's
		-- flyout), a click opens it as a page. Super compact has no strip: the
		-- row is there with one guide open too, just under the toggles.
		local open = tabsOf(E)
		local n = open and #open or 0
		local mini = GF.Minimal() and n > 0
		local several = n >= 2 or mini
		local tabsRow = several and { text = string.format(L["Open tabs (%d)"], n) .. "  \226\128\186", icon = "guides",
			flyout = GF.TabListItems, onClick = function() openTabsPage(button) end }
		-- The window's toggles on top, then groups, each after a separator: the
		-- guide, its tabs and finding things; Free mode; this step; the quest
		-- log; settings and tools; the guide reset last. A row the header shows
		-- as a button is left out, and so is a row with nothing to do.
		local items = {
			windowBar(clear),
			{ separator = true },
		}
		if not inHeader("ChooseGuide") then
			items[#items + 1] = { text = L["Choose guide"], icon = "search", onClick = function() UI.ShowPicker() end }
		end
		if not mini then
			items[#items + 1] = tabsRow or { text = L["Open in new tab"], icon = "plus", disabled = not (E and E.OpenTab), onClick = function() UI.ShowPicker({ newTab = true }) end }
		end
		local function add(it) items[#items + 1] = it end
		local function group() if #items > 0 and not items[#items].separator then add({ separator = true }) end end
		-- The guide's kind (Core/Guides.lua, GuideKinds) leaves entries out (a
		-- profession guide has no Free mode or quest hand-ins) and puts its own
		-- first: a profession guide's nearest trainer.
		local K = ns.GuideKinds
		local kind = E and E.GuideKind and E.GuideKind() or "leveling"
		local function has(entry) return not K or K.Menu(kind, entry) end
		local lead = {}
		for _, entry in ipairs(K and K.Lead(kind) or {}) do
			if entry == "trainer" then
				local Nearby = ns.Nav and ns.Nav.nearby
				-- One entry per skill the guide levels (a paired guide: both).
				for _, line in ipairs({ K.SkillLine(hasGuide) }) do
					if Nearby and Nearby.Go then
						lead[#lead + 1] = { text = string.format(L["Nearest %s trainer"], Nearby.ProfessionName(line)), icon = "icon-skill",
							onClick = function() Nearby.Go("trainer", line) end }
					end
				end
			end
		end
		if #lead > 0 then
			-- After the window's toggles and their separator.
			for i, it in ipairs(lead) do table.insert(items, 2 + i, it) end
			table.insert(items, 3 + #lead, { separator = true })
		end
		if mini then
			table.insert(items, 3, tabsRow)
			table.insert(items, 4, { separator = true })
		end
		local reopen = not several and GF.ReopenItem()
		if reopen then add(reopen) end
		local lite = ns.LiteMode and ns.LiteMode()
		-- A header with no Lookup (a skin's layout hid it) has it here.
		if not lite and not inHeader("Lookup") then
			add({ text = L["Lookup"], icon = "search", onClick = function() UI.ShowLookup() end })
		end
		-- Nearby services and All steps, while the header does not show them:
		-- Nearby's own page of services (openNearby), the step browser.
		if not lite and not inHeader("Nearby") then
			add({ text = L["Nearby services"] .. "  \226\128\186", icon = "icon-goto", onClick = function() GF.OpenNearby(button) end })
		end
		if not lite and UI.ShowGoTo then
			add({ text = L["Go to\226\128\166"], icon = "search", onClick = function() UI.ShowGoTo() end })
		end
		if kind == "weekly" then
			add({ text = L["End Game"], icon = "icon-achieve", onClick = function() UI.EndGame.Show(ns.Weekly.Focus()) end })
		elseif hasGuide and UI.StepList and not inHeader("AllSteps") then
			add({ text = L["All steps"], icon = "layers", checked = UI.StepList.On() or nil, onClick = function() UI.StepList.Toggle() end })
		end
		group()
		-- Free mode (Lookup/Free.lua): on or off, and while on its order and the quests left out.
		if not lite and has("free") then
			for _, it in ipairs(ns.Free and ns.Free.MenuItems() or {}) do add(it) end
		end
		group()
		-- No step on screen (a finished guide): nothing to skip, as with the navigator's Skip.
		if kind == "weekly" and not inHeader("Skip") then
			add({ text = L["Skip this week"], icon = "skip", disabled = not ns.Weekly.CanSkip(), onClick = function() GF.SkipStep() end })
		elseif not inHeader("Skip") then
			add({ text = L["Skip this step"], icon = "skip", disabled = not (hasGuide and E.GetStepIndex and E.GetStepIndex()), onClick = function() GF.SkipStep() end })
		end
		group()
		-- Pin the shown step's quests in the log as along the way, or unpin them (#644).
		for _, it in ipairs(GF.PinItems(GF.View())) do add(it) end
		-- Every ready quest, even with no guide or a hand-in already planned.
		-- Count the live quest ids without building their recipient rows; the
		-- shared hand-in action opens the carried/log planner.
		-- Not while the header's Hand in button shows, nor with none ready.
		if not lite and has("handins") and not inHeader("HandIn") then
			local ready = ns.Handins and ns.Handins.Ready()
			if ready and #ready > 0 then
				add({ text = L["Hand in finished quests (%d)"]:format(#ready), icon = "icon-turnin", onClick = function() UI.GuideCarried() end })
			end
		end
		-- The quest log cleanup (UI/QuestRoom.lua), while it has quests to list.
		if not lite and has("questLog") then
			local unneeded = ns.RoutePlan and ns.RoutePlan.Unneeded() or nil
			if unneeded and #unneeded > 0 then
				add({ text = L["Clean up quest log (%d)"]:format(#unneeded), icon = "cross", onClick = function() UI.ShowQuestRoom() end })
			end
		end
		-- The group finder (Quests/GroupFinder.lua): its panel.
		if not lite then
			for _, it in ipairs(ns.GroupFinder and ns.GroupFinder.MenuItems() or {}) do add(it) end
		end
		-- The quest items to buy at the auction house (UI/AuctionBuys.lua), while there are any; a profession guide's
		-- materials to buy in the same window, while one with materials runs (#4274).
		local ah = not lite and UI.AuctionBuys and UI.AuctionBuys.MenuItem()
		if ah then add(ah) end
		local shopping = not lite and UI.AuctionBuys and UI.AuctionBuys.ShoppingMenuItem()
		if shopping then add(shopping) end
		-- Gear upgrades ahead on the route (UI/Upgrades.lua, #5076), while there are any.
		local up = not lite and UI.Upgrades and UI.Upgrades.MenuItem()
		if up then add(up) end
		group()
		-- The few settings changed mid-play (UI/QuickSettings.lua), by the button, just before Settings.
		if UI.QuickSettings and not inHeader("QuickSettings") then
			add({ text = L["Quick settings"], icon = "sliders", onClick = function() UI.QuickSettings.Show(button) end })
		end
		if not inHeader("Settings") then
			add({ text = L["Settings"], icon = "gear", onClick = function() UI.ShowOptions() end })
		end
		-- Width, scale and height cap back to their defaults (GF.ResetSize), once one changed.
		if GF.SizeChanged() then
			add({ text = L["Reset window size"], icon = "reset", onClick = function() GF.ResetSize() end })
		end
		if not inHeader("Report") then
			add({ text = L["Report a problem"], icon = "bug", onClick = function() UI.ShowReport() end })
		end
		-- The flight games (Maps/Arcade.lua): the chosen one, else the first there.
		local game = ns.Arcade and ns.Arcade.MenuGame()
		if game then
			add({ text = game.play, icon = "gamepad", onClick = function() ns.Arcade.Open(game.id) end })
		end
		-- The Recorder's window, while the Recorder addon is loaded.
		if type(PolestarRecorder_Command) == "function" then
			add({ text = L["Recorder window"], icon = "record", onClick = function() PolestarRecorder_Command("ui") end })
		end
		-- Sort each group A to Z. Append the resets below, milder first.
		sortGroups(items, 1, #items)
		group()
		-- Two resets (#4111): from the last quest progress on (Reset guide
		-- progress, as it always was), and everything.
		for _, reset in ipairs(kind == "weekly" and {} or {
			{ text = L["Reset guide progress"], tip = L["Clears your manual check-offs and skipped steps in this guide from your last quest progress on. The guide stays where your quests put you."] },
			{ text = L["Reset everything"], everything = true, tip = L["Clears every check-off, skipped step and saved step in this guide, also those before your last quest progress. The guide starts at the first quest you can take."] },
		}) do
			add({ text = reset.text, icon = "reset", color = "danger", confirm = true, disabled = not hasGuide, tip = reset.tip,
				onClick = function() if E and E.ResetProgress then E.ResetProgress(reset.everything) end end })
		end
		-- A skin's own entries (Skin API 2, hooks.guideMenu(items, button)): it
		-- may add, remove or reorder them; the list is made anew at each opening.
		GF.Hook("guideMenu", items, button)
		-- No separator left last (a skin may take the rows after it).
		if items[#items] and items[#items].separator then items[#items] = nil end
		-- Every entry in view, its groups apart: not a list to filter.
		W.ShowMenu(button, items, { short = true })
	end

	-- "Reopen closed tab", the last tab closed (Engine.ClosedTabs) back as it
	-- was, for the window's menu and the tab strip's: nil with none closed.
	function GF.ReopenItem()
		local E = Engine()
		local list = E and E.ClosedTabs and E.ClosedTabs()
		local last = list and list[1]
		if not last then return nil end
		local tabs = tabsOf(E) or {}
		return { text = L["Reopen closed tab"], icon = "reset", tip = last.title, disabled = #tabs >= (E.MAX_TABS or 6),
			onClick = function() E.ReopenClosedTab() end }
	end

	-- Menu entries pinning the quests of step view `v` that are in the log with
	-- objectives open as along the way, or unpinning those pinned (#644).
	function GF.PinItems(v)
		local E, C, out, seen = Engine(), ns.Compat, {}, {}
		if not (v and v.goals and E and E.PinQuest) then return out end
		for _, gv in ipairs(v.goals) do
			local q = gv.quest
			if q and not seen[q] and C.IsOnQuest(q) and (E.IsPinned(q) or not C.IsQuestReadyForTurnIn(q)) then
				seen[q] = true
				local title = ns.Quoted(C.GetQuestTitle(q) or (L["Quest"] .. " " .. q))
				local pinned = E.IsPinned(q)
				out[#out + 1] = { text = string.format(pinned and L["Unpin %s"] or L["Pin %s as along the way"], title), icon = PIN_ICON,
					checked = pinned, onClick = function() E.PinQuest(q, not pinned) end }
			end
		end
		return out
	end

	-- The quest log's menu on a quest (right-click its title): pin it as along
	-- the way, or unpin it (#644). Not with the gamepad interface (ns.GamepadUI),
	-- as Nav/Nearby.lua's map menus, nor while Polestar is hidden.
	if GF.live then
		ns.OnLogin(function()
			if ns.GamepadUI() or not (Menu and Menu.ModifyMenu) then return end
			Menu.ModifyMenu("MENU_QUEST_MAP_LOG_TITLE", function(owner, root)
				-- Blizzard's divider initializer touches protected Smart Navigation.
				if ns.Compat.InCombat() or ns.GamepadUI()
					or (InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled()) then return end
				local q = owner and ns.Compat.Readable(owner.questID)
				local E = Engine()
				if ns.Hidden() or type(q) ~= "number" or not (E and E.PinQuest) then return end
				local pinned = E.IsPinned(q)
				root:CreateDivider()
				root:CreateButton(pinned and L["Unpin from along the way"] or L["Pin as along the way"], function() E.PinQuest(q, not pinned) end)
			end)
		end)
	end

	-- Nearby services (Nav/Nearby.lua): the nearest vendor, repair, inn, flight
	-- master or trainer, as the arrow's target. Looked up after combat only.
	local openNearby

	-- The weapon master's page of the menu: the weapons to learn, each to the
	-- nearest master who teaches it; a weapon already known, or not yet at this
	-- level, says so and is off. Back returns to the services.
	local function openWeapons(button, entry)
		local Nearby = ns.Nav.nearby
		local fight = InCombatLockdown and InCombatLockdown()
		local items = {
			{ text = L["Back"], icon = "chevron-left", onClick = function() openNearby(button) end },
			{ separator = true },
		}
		for _, w in ipairs(entry.weapons) do
			local text, off = w.label, fight
			if w.known then
				text, off = string.format(L["%s (known)"], w.label), true
			elseif w.level then
				text, off = string.format(L["%s (from level %d)"], w.label, w.level), true
			end
			local line = w.line
			items[#items + 1] = { text = text, disabled = off, onClick = function() Nearby.Go("weapon", line) end }
		end
		sortGroups(items, 1, #items)
		W.ShowMenu(button, items)
	end

	-- A service's page (Nearby.Page): the vendor's (the nearest vendor, or one
	-- that sells food and drink, arrows, bullets, bows and guns), the auction
	-- house's (any, the character's side's, the goblins'). Back returns to the
	-- services.
	local function openPage(button, entry)
		local Nearby = ns.Nav.nearby
		local fight = InCombatLockdown and InCombatLockdown()
		local items = {
			{ text = L["Back"], icon = "chevron-left", onClick = function() openNearby(button) end },
			{ separator = true },
		}
		for _, p in ipairs(entry.page) do
			local key = p.key
			items[#items + 1] = { text = p.label, disabled = fight, onClick = function() Nearby.Go(key) end }
		end
		sortGroups(items, 1, #items)
		W.ShowMenu(button, items)
	end

	function openNearby(button)
		if W.MenuShown(button) then return W.HideMenu() end
		local Nearby = ns.Nav and ns.Nav.nearby
		if not (Nearby and Nearby.MenuItems) then return end
		local fight = InCombatLockdown and InCombatLockdown()
		local items = {}
		if ns.Nav.Trip() then
			items[#items + 1] = { text = L["Back to the guide"], icon = "chevron-left", onClick = function() ns.Nav.EndTrip() end }
			items[#items + 1] = { separator = true }
		end
		if UI.ShowGoTo then
			items[#items + 1] = { text = L["Go to\226\128\166"], icon = "search", disabled = fight, onClick = function() UI.ShowGoTo() end }
			items[#items + 1] = { separator = true }
		end
		for _, e in ipairs(Nearby.MenuItems()) do
			if e.separator then
				items[#items + 1] = e
			elseif e.page then
				-- A page of its own: what to buy.
				items[#items + 1] = { text = e.label .. "  \226\128\186", icon = e.icon, disabled = fight,
					onClick = function() openPage(button, e) end }
			elseif e.weapons then
				-- A page of its own: which weapon to learn.
				items[#items + 1] = { text = e.label .. "  \226\128\186", icon = e.icon, disabled = fight,
					onClick = function() openWeapons(button, e) end }
			else
				local key, line = e.key, e.line
				items[#items + 1] = { text = e.label, icon = e.icon, disabled = fight,
					onClick = function() Nearby.Go(key, line) end }
			end
		end
		sortGroups(items, 1, #items)
		W.ShowMenu(button, items, { short = true })
	end

	GF.OpenMenu, GF.OpenNearby = openMenu, openNearby
end)
