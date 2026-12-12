'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('quest details offer Polestar actions for the selected quest when menu use is allowed', () => {
	const { emitted } = runAddon({ script: `
		local noop = function() end
		local back = {}
		local header = { BackButton = back, GetFrameLevel = function() return 1 end }
		local onShow
		local detailsVisible = false
		local details = { BackFrame = header, IsShown = function() return detailsVisible end,
			HookScript = function(_, event, fn) assert(event == "OnShow"); onShow = fn end }
		QuestMapFrame = { DetailsFrame = details }
		C_Timer = { After = function(_, fn) fn() end }
		Menu = { ModifyMenu = noop }
		local click, buildMenu
		local gamepad, hidden, shown, onHidden = true, false
		local combat, liveGamepad = false, false
		InputUtil = { IsGamepadUIEnabled = function() return liveGamepad end }
		local art = { SetPoint = noop, SetSize = noop, SetTexture = noop,
			SetAllPoints = noop, SetTexCoord = noop, AddMaskTexture = noop }
		MenuUtil = { CreateContextMenu = function(_, build)
			buildMenu = build
			build(nil, { QueueDivider = noop, CreateButton = function(_, label, action)
				if label == "Polestar: Show in Guides" then action() end
			end })
		end }
		local ns = {
			UI = { Picker = { ShowQuest = emit } },
			L = setmetatable({}, { __index = function(_, key) return key end }),
			Compat = { Readable = function(value) return value end, InCombat = function() return combat end },
			Get = function(key) return key == "lookup.enabled" end,
			Hidden = function() return hidden end, GamepadUI = function() return gamepad end,
			On = function(event, fn)
				assert(event == "POLESTAR_HIDDEN" or event == "MODE_CHANGED")
				if event == "POLESTAR_HIDDEN" then onHidden = fn end
			end,
			CreateFrameUnder = function(_, _, parent)
				assert(parent == header)
				return { HookScript = noop, SetFrameLevel = noop, SetSize = noop,
					CreateTexture = function() return art end, CreateMaskTexture = function() return art end,
					SetHighlightTexture = noop, SetPoint = function(_, point, relative, relativePoint, x, y)
						assert(point == "LEFT" and relative == back and relativePoint == "RIGHT" and x == 4 and y == 0)
					end,
					SetShown = function(_, value) shown = value end,
					SetScript = function(_, _, fn) click = fn end }
			end,
			OnLogin = function(fn) fn() end,
			-- Core/Init.lua's timer (loaded before UI/ in the TOC), through the stub C_Timer.
			After = function(seconds, fn) return C_Timer.After(seconds, fn) end,
			-- Core/Init.lua's handler wrapper (#5783): the handler itself, as with no probe running.
			Hook = function(_, fn) return fn end,
		}
		local loadQuestLinks = assert(loadfile("addon/Polestar/UI/QuestLinks.lua"))
		loadQuestLinks("Polestar", ns)
		assert(click == nil, "gamepad mode must not create the details button")
		gamepad = false
		loadQuestLinks("Polestar", ns)
		assert(not shown)
		detailsVisible = true
		details.questID = 42
		onShow()
		assert(shown)
		hidden = true
		onHidden()
		assert(not shown)
		hidden = false
		onHidden()
		assert(shown)
		click({})
		details.questID = 43
		click({})

		-- Combat or Gamepad UI may become active after login or between opening and building a menu.
		local blockedMenu = setmetatable({}, {
			__index = function() error("a restricted quest menu must not read the menu root") end,
		})
		details.questID = nil
		setmetatable(details, {
			__index = function() error("a restricted quest details click must not read the selected quest") end,
		})
		MenuUtil.CreateContextMenu = function() error("a restricted quest details click must not open the menu") end
		combat = true
		click({})
		buildMenu(nil, blockedMenu)
		combat = false
		liveGamepad = true
		click({})
		buildMenu(nil, blockedMenu)
	` });
	assert.deepEqual(emitted, [42, 43]);
});

test('native quest menu modifiers wait until combat and Gamepad UI are inactive', () => {
	const { emitted } = runAddon({ script: `
		local restriction
		local callbacks = {}
		Menu = { ModifyMenu = function(tag, callback)
			local list = callbacks[tag] or {}
			list[#list + 1] = callback
			callbacks[tag] = list
		end }
		InputUtil = { IsGamepadUIEnabled = function() return restriction == "live gamepad" end }
		GetMouseFoci = function()
			assert(not restriction, "a restricted tracker menu must not read mouse focus")
			return {}
		end
		local ns = {
			UI = { Picker = { ShowQuest = emit }, GuideFrame = { Part = function(init)
				init({ live = true, Engine = function()
					return {
						IsPinned = function() return false end,
						PinQuest = function(id, pin) assert(pin); emit(id) end,
					}
				end })
			end } },
			L = setmetatable({}, { __index = function(_, key) return key end }),
			Compat = {
				Readable = function(value) return value end,
				InCombat = function() return restriction == "combat" end,
			},
			Get = function() return false end,
			Hidden = function() return false end,
			GamepadUI = function() return restriction == "cached gamepad" end,
			OnLogin = function(fn) fn() end,
		}
		QuestMapFrame = nil
		assert(loadfile("addon/Polestar/UI/GuideFrameMenu.lua"))("Polestar", ns)
		assert(loadfile("addon/Polestar/UI/QuestLinks.lua"))("Polestar", ns)
		local title = callbacks.MENU_QUEST_MAP_LOG_TITLE
		local tracker = callbacks.MENU_QUEST_OBJECTIVE_TRACKER
		assert(#title == 2 and #tracker == 1)

		local noAccess = setmetatable({}, {
			__index = function() error("a restricted menu must not read the menu owner or root") end,
		})
		for _, state in ipairs({ "combat", "live gamepad", "cached gamepad" }) do
			restriction = state
			title[1](noAccess, noAccess)
			title[2](noAccess, noAccess)
			tracker[1](noAccess, noAccess)
		end

		restriction = nil
		local root = {
			CreateDivider = function() emit("pin divider") end,
			QueueDivider = function() emit("link divider") end,
			CreateButton = function(_, text, action)
				emit(text)
				action()
			end,
		}
		title[1]({ questID = 42 }, root)
		title[2]({ questID = 42 }, root)
		tracker[1]({ questID = 43 }, root)
	` });
	assert.deepEqual(emitted, [
		'pin divider', 'Pin as along the way', 42,
		'link divider', 'Polestar: Show in Guides', 42,
		'link divider', 'Polestar: Show in Guides', 43,
	]);
});
