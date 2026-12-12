'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('All Objectives keeps native quests and loads boss loot on demand', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		before: `
			local create, templateAvailable = CreateFrame, false
			C_XMLUtil = { GetTemplateInfo = function() return templateAvailable and {} end }
			function allowTemplate() templateAvailable = true end
			function CreateFrame(kind, name, parent, template)
				local f = create(kind, name, parent, template)
				if template ~= "ObjectiveTrackerModuleTemplate" then return f end
				assert(not stub.inCombat)
				f.Header = create("Frame", nil, f)
				f.Header.Text = f.Header:CreateFontString()
				f.Header.MinimizeButton = create("Button", nil, f.Header)
				f.ContentsFrame = create("Frame", nil, f)
				f.fromHeaderOffsetY = -10
				function f:SetHeader(text) self.Header.Text:SetText(text) end
				function f:IsCollapsed() return self.collapsed end
				function f:LayoutBlock(block)
					block:SetHeight(block.height)
					self.hasTriedBlocks = true
					local height = self.contentsHeight + block.height - self.fromHeaderOffsetY
					if self:IsCollapsed() or height > self.availableHeight then
						self.hasSkippedBlocks = true
						return false
					end
					self.hasContents = true
					self.contentsHeight = height
					block:Show()
					return true
				end
				function f:UpdateLayout(dirtyUpdate)
					assert(not stub.inCombat, "changed native layout in combat")
					local height = self.parentContainer.testHeight or 260
					if dirtyUpdate and not self.dirty and self.complete and self.contentsHeight <= height and not self:IsCollapsed() then return end
					self.dirty = false
					self.layouts = (self.layouts or 0) + 1
					self.availableHeight, self.contentsHeight = height, 25
					self.hasContents, self.hasTriedBlocks, self.hasSkippedBlocks = false, false, false
					self:LayoutContents()
					self.complete = (self.hasContents and (not self.hasSkippedBlocks or self:IsCollapsed()))
						or (not self.hasContents and not self.hasTriedBlocks)
					self:SetShown(self.hasContents and not self.parentContainer:IsCollapsed())
				end
				function f:MarkDirty()
					self.dirty = true
					self:UpdateLayout(true)
				end
				return f
			end
			ObjectiveTrackerFrame = create("Frame", nil, UIParent)
			function ObjectiveTrackerFrame:IsCollapsed() return self.collapsed end
			function ObjectiveTrackerFrame:HasModule(m) return self.module == m end
			function ObjectiveTrackerFrame:AddModule(m)
				assert(not stub.inCombat and not self.module and m.uiOrder == 0)
				self.module, m.parentContainer = m, self
				m:SetParent(self)
				m:UpdateLayout(true)
			end
			function ObjectiveTrackerFrame:RemoveModule(m)
				assert(not stub.inCombat and self.module == m)
				self.module = nil
			end
			local function keepCollapseState()
				error("Polestar changed a Blizzard collapse state")
			end
			ObjectiveTrackerFrame.SetCollapsed = keepCollapseState
			QuestObjectiveTracker = { uiOrder = 20, IsCollapsed = function() return false end, SetCollapsed = keepCollapseState }
			CampaignQuestObjectiveTracker = { uiOrder = 10, IsCollapsed = function() return true end, SetCollapsed = keepCollapseState }
		`,
		script: `
			local ns, tracker = Polestar, ObjectiveTrackerFrame
			local native, dt, gf = ns.UI.DungeonObjectives, ns.UI.DungeonTracker, ns.UI.GuideFrame
			local dungeon = { name = "Sample dungeon" }
			local bosses = { { order = 2, name = "First boss", loot = { 19, 20, 21, 22, 23, 24, 25, 26, 27, 28 } },
				{ order = 4, name = "Optional", role = "rare" } }
			local sample = dt.Sample()
			local gamepad, kind, key, questModel, defeated = false, "party", "sample", sample, false
			local itemRequests, itemNames = {}, {}
			ns.Compat.RequestItem = function(id) itemRequests[#itemRequests + 1] = id end
			ns.Compat.GetItemName = function(id) return itemNames[id] end
			ns.Codex.IsLoaded = function() return true end
			ns.Codex.EnglishName = function(group, id) if group == "item" and id == 19 then return "Sample sword" end end
			GameTooltip.SetHyperlink = function(self, link) self.link = link end
			ns.Compat.IsInInstance = function() return kind ~= "none", kind end
			ns.GamepadUI = function() return gamepad end
			ns.Dungeons.Bosses = function() return bosses end
			ns.Dungeons.Get = function(k) if k == "sample" then return dungeon end end
			local changes, checks = {}, 0
			ns.Dungeons.Run.Key = function() return key end
			ns.Dungeons.Run.Model = function() return questModel end
			ns.Dungeons.Run.IsDefeated = function(order) return order == 2 and defeated end
			ns.Dungeons.Run.Check = function() checks = checks + 1; key = "sample" end
			ns.On("DUNGEON_OBJECTIVES_CHANGED", function(value) changes[#changes + 1] = value end)
			local function update()
				ns.Fire("DUNGEON_RUN_CHANGED")
				stub.advance(0.2)
			end

			ns.Set("ui.shown", false)
			update()
			assert(not native.IsActive() and PolestarDungeonTracker:IsShown(), "legacy panel by default")
			ns.Set("trackers.dungeon.nativeObjectives", true)
			assert(not native.IsActive() and PolestarDungeonTracker:IsShown(), "fallback without native template")
			allowTemplate()
			gamepad = true
			update()
			assert(not native.IsActive() and not tracker.module, "gamepad keeps the legacy panel")
			gamepad, key, stub.inCombat = false, nil, true
			update()
			assert(not native.IsActive(), "entry deferred during combat")
			stub.inCombat, tracker.collapsed = false, true
			stub.fire("PLAYER_REGEN_ENABLED")
			local m = tracker.module
			assert(checks == 1 and native.IsActive() and m, "retry native attachment after combat")
			assert(tracker:IsCollapsed() and not m.list:IsShown(), "respect an already collapsed tracker")
			tracker.collapsed = false
			m:MarkDirty()
			assert(m.Header.Text:GetText() == "Sample dungeon" and m.count:GetText() == "0/1" and #m.rows == 1)
			assert(not PolestarDungeonTracker:IsShown())
			assert(m.list.contentHeight == m.rows[1]:GetHeight(), "only the boss checklist occupies the Polestar module")
			assert(m.uiOrder < QuestObjectiveTracker.uiOrder and not QuestObjectiveTracker:IsCollapsed())
			assert(CampaignQuestObjectiveTracker:IsCollapsed())
			tracker.testHeight = 45
			m:MarkDirty()
			assert(m:IsShown() and not m.list:IsShown(), "room for the header but not the first row")
			tracker.testHeight = 260
			m:UpdateLayout(true)
			assert(m.list:IsVisible(), "rows return when another native module frees space")
			gf.live = true
			assert(not gf.RegionOverride(), "the guide does not dock a second copy")

			stub.inCombat, defeated, questModel = true, true, nil
			local layouts = m.layouts
			update()
			assert(m.count:GetText() == "1/1" and m.rows[1].mark:IsShown() and m.layouts == layouts)
			stub.inCombat = false
			stub.fire("PLAYER_REGEN_ENABLED")
			assert(native.IsActive() and tracker.module == m, "checklist remains with no quests or reminders")
			local roster = bosses
			bosses, questModel = {}, sample
			update()
			assert(native.IsActive() and not tracker.module and not PolestarDungeonTracker:IsShown(), "no Polestar quest panel even without a boss list")
			bosses = roster
			update()
			assert(tracker.module == m and m.list.contentHeight == m.rows[1]:GetHeight())
			assert(m:IsVisible() and m.list:IsVisible(), "reattached boss module redraws instead of leaving a gap")

			assert(#itemRequests == 0, "no loot requests on dungeon entry")
			stub.RunScript(m.rows[1], "OnEnter")
			assert(#itemRequests == 8 and itemRequests[1] == 19 and itemRequests[8] == 26, "hover warms only the first page")
			stub.RunScript(m.rows[1], "OnEnter")
			stub.RunScript(m.rows[1], "OnClick")
			assert(#itemRequests == 8, "hover and click do not duplicate requests")
			local rows = {}
			for _, frame in ipairs(stub.frames) do if frame.item then rows[frame.item] = frame end end
			local item = rows[19]
			assert(item and item:IsVisible() and item.text:GetText() == "Sample sword", "show Codex name while client data is cold")
			assert(rows[20].text:GetText() == "Loading item...")
			itemNames[19], itemNames[20] = "Client sword", "Client shield"
			stub.fire("GET_ITEM_INFO_RECEIVED", 19, true)
			stub.fire("ITEM_DATA_LOAD_RESULT", 20, true)
			stub.fire("ITEM_DATA_LOAD_RESULT", 21, false)
			assert(item.text:GetText() == "Client sword" and rows[20].text:GetText() == "Client shield")
			assert(rows[21].text:GetText() == "Item data unavailable")
			local scroll = item:GetParent():GetParent()
			scroll:SetVerticalScroll(48)
			stub.RunScript(scroll, "OnVerticalScroll", 48)
			assert(#itemRequests == 10 and itemRequests[9] == 27 and itemRequests[10] == 28, "scroll warms the newly visible items")
			stub.RunScript(scroll, "OnVerticalScroll", 48)
			assert(#itemRequests == 10)
			stub.RunScript(item, "OnEnter")
			assert(GameTooltip.link == "item:19", "native item tooltip")
			kind, key, stub.inCombat = "none", nil, true
			update()
			assert(native.IsActive() and not item:IsVisible(), "defer detachment and dismiss stale loot")
			stub.inCombat = false
			stub.fire("PLAYER_REGEN_ENABLED")
			assert(not native.IsActive() and not tracker.module and not m:IsShown())

			kind, key, questModel = "raid", "sample", sample
			update()
			assert(not native.IsActive() and PolestarDungeonTracker:IsShown(), "raids keep the legacy panel")
			kind = "party"
			update()
			assert(native.IsActive() and not PolestarDungeonTracker:IsShown())
			assert(m:IsVisible() and m.rows[1]:IsVisible(), "re-entry shows the reused header and boss rows")
			ns.Set("trackers.dungeon.nativeObjectives", false)
			assert(not native.IsActive() and PolestarDungeonTracker:IsShown() and gf.RegionOverride()[1] == "tracker")
			emit(changes)
		`,
	});
	assert.deepEqual(emitted, [[true, false, true, false]]);
});
