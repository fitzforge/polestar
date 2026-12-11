-- The Quality of Life settings (docs/ARCHITECTURE.md, "Options registry"):
-- the questing helpers on the Questing page, the rest on Quality of Life, and
-- the conveniences among the questing helpers on both (C below). Both pages
-- and their tabs and sections are declared in UI/Options.lua. Part of the
-- settings' addon: nothing of it is in memory before the settings open.

local ns = Polestar
local L = ns.L
local QoL = ns.QoL

if not (QoL and ns.RegisterOptions) then return end

local QUESTING, QOL = L["Questing"], L["Quality of Life"]
local GUIDE = L["Guide"]
-- A reference to the setting's home row (UI.Options.Ref).
local Ref = ns.Widgets.Ref

-- toggle: the section's on/off, in its header.
local function register(page, tab, section, controls, toggle)
	local ok, err = ns.RegisterOptions({ page = page, tab = tab, section = section, controls = controls, toggle = toggle })
	if not ok and geterrorhandler then geterrorhandler()(err) end
end

-- Help for a toggle EllesmereUI may cover: says why it starts off.
local function help(key, text)
	local by = QoL.CoveredBy(key)
	if not by then return text end
	return text .. " " .. string.format(L["Off by default: %s does this too."], (by:gsub("^EllesmereUI", "EllesmereUI ")))
end

local function repairOff() return not QoL.On("autoRepair") end
local function markOff() return not QoL.On("markTarget") end
local function targetOff() return not QoL.On("targetButton") end
local function itemButtonOff() return not QoL.On("itemButton") end
local function flightMarkOff() return not QoL.On("flightHighlight") end

-- The eight raid icons, by the client's names, then a new one each press, then none.
local function markChoices()
	local list = {}
	for i = 1, 8 do
		list[i] = { value = tostring(i), label = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_" .. i .. ":0|t " .. (_G["RAID_TARGET_" .. i] or i) }
	end
	list[9] = { value = "cycle", label = L["A new one each press"] }
	list[10] = { value = "none", label = L["None"] }
	return list
end

-- Controls shown on two pages: their home row on Questing (Instant quest
-- text, Hide combat errors, Faster auto-loot and Hide the game's quest
-- tracker on Quality of Life > Game: game options), and a reference on
-- Quality of Life, where players look for conveniences (Fitz, 2026-11-05).
-- Each call makes fresh tables, as the registry keeps per-control state
-- (rows, caches).
local C = {}
function C.autoAccept()
	return { kind = "toggle", key = "behavior.autoAccept", label = L["Auto-accept guide quests"], help = L["Only quests in the next steps of your open guides. Hold Shift to skip."],
		search = "auto-accept, auto accept, auto quest, accept quests automatically, autoaccept, pick up quests, accept guide quests" }
end
function C.autoTurnin()
	return { kind = "toggle", key = "behavior.autoTurnin", label = L["Auto turn-in guide quests"], help = L["Never picks between rewards. Hold Shift to skip."],
		search = "auto turn-in, auto turn in, auto complete, hand in quests automatically, turnin, autoturnin, complete quests, turn in guide quests" }
end
function C.instantQuestText()
	return { kind = "toggle", key = "qol.instantQuestText", label = L["Instant quest text"],
		help = L["Shows quest text at once instead of fading it in (Forever's own option)."], search = "quest text speed, fast text, scroll, fade, dialog",
		disabled = function() return not (QoL.Toggles and QoL.Toggles.InstantTextSupported()) end }
end
function C.skipGossip()
	return { kind = "toggle", key = "qol.skipGossip", label = L["Skip single-option gossip"],
		help = help("skipGossip", L["Picks the only option of NPCs without quests. Hold Shift to read it. Off, the game still skips some itself, Pick what the step asks for still picks the step's option, and flight masters follow Open the flight map."]),
		search = "gossip, dialog, dialogue, chat options, skip talk, npc talk, auto gossip" }
end
function C.fastLoot()
	return { kind = "toggle", key = "qol.fastLoot", label = L["Faster auto-loot"],
		help = help("fastLoot", L["Takes the whole corpse at once when auto-loot is on."]), search = "autoloot, fast loot, quick loot, instant loot, looting" }
end
function C.hideErrors()
	return { kind = "toggle", key = "qol.hideErrors", label = L["Hide combat errors"],
		help = help("hideErrors", L["Hides \"Not enough rage\", \"Out of range\" and cooldown messages. Other errors still show."]),
		search = "error messages, red text, ui errors, spam, mana, energy, rage, range" }
end
function C.rewardAutoPick()
	return { kind = "toggle", key = "qol.rewardAutoPick", label = L["Take the best reward"],
		help = L["Chooses that reward for you when you complete the quest. Hold Shift to choose yourself."], search = "auto pick reward, choose reward, quest reward, best item" }
end
function C.rewardEquip()
	return { kind = "toggle", key = "qol.rewardEquip", label = L["Wear reward upgrades"],
		help = L["Puts on what a turn-in gives when it is an upgrade for your spec (with Gear advice on), once it reaches your bags and you are out of combat. Hold Shift at the turn-in to skip."],
		search = "auto equip, equip upgrades, wear gear, put on" }
end
function C.hideQuestTracker()
	return { kind = "toggle", key = "qol.hideQuestTracker", label = L["Hide the game's quest tracker"],
		help = L["Hides the game's tracker on the right of the screen, with its quests, achievements and professions, as Questie can. Not with the gamepad interface."],
		search = "tracker, objectives, objective tracker, quest watch, watch frame" }
end
function C.itemButton()
	return { kind = "toggle", key = "qol.itemButton", label = L["Quest item button"],
		help = L["A button for the current step's quest item, with count, cooldown and range. Bind it under Key Bindings > AddOns."],
		search = "use item, quest item, keybind, hotkey, item bar, quest item button, show, hide" }
end
-- 0.3.7's quest-starting loot on the item button (QoL/QuestLoot.lua) and the
-- tracker kept to an instance's quests inside it: shown once their settings
-- are registered.
function C.questLoot()
	return { kind = "toggle", key = "qol.questLoot", label = L["Show quest-starting loot"], disabled = itemButtonOff, child = true,
		help = L["When you loot an item that starts a quest you can take, it goes on the quest item button with a glow until you click it or take the quest. The step's own item comes first; several wait their turn, oldest first."],
		search = "quest starter, starts a quest, loot, quest item, glow" }
end
function C.instanceTrack()
	return { kind = "toggle", key = "qol.instanceTrack", label = L["Track only dungeon quests in dungeons"],
		help = L["Inside a dungeon or raid, the game's quest tracker and Polestar's quest markers show only that instance's quests. The quests you were tracking come back when you leave, even after a reload inside."],
		search = "dungeon, instance, tracker, objectives, quest watch, raid" }
end
function C.stepInteract()
	return { kind = "toggle", key = "qol.stepInteract", label = L["Step key talks and loots"],
		help = L["Once the step key has targeted the step's NPC, the next press talks to it; on the corpse of the step's mob, it loots; in the step's quest window, it accepts or completes. Only out of combat, and only on the step the guide is at."],
		search = "interact, interact key, talk, loot, one button, keybind, hotkey" }
end
-- The Hearthstone's two buttons, each its own switch, side by side wherever
-- both show (the action set's Hearthstone, the travel button on the
-- arrow): their labels say which is which. The travel button's row is the
-- Nav module's setting (Nav/Prompts.lua), here when it is loaded.
local HEARTH_HELP = L["Your Hearthstone in the action button set, beside the quest item and target buttons, while the guide says to hearth; and while the route's next leg is a class teleport or the Hearthstone, that cast (the travel button under the arrow casts it too). Bindable. The travel button is a switch of its own: turning this one off leaves that one on."]
local TRAVEL_HELP = L["While the route's next leg is your Hearthstone, a teleport or an item, a button under the arrow's text casts it (“Hearth”, “Teleport: Orgrimmar”), greyed with the time left while it cools down. Bindable. Right-click the arrow or the button to skip the leg. The Hearthstone in the button set is a switch of its own: turning this one off leaves that one on."]
function C.hearthButton()
	return { kind = "toggle", key = "qol.hearthButton", label = L["Hearthstone in the button set"], help = HEARTH_HELP,
		search = "hearth, hearthstone, hs, hs button, hearth button, action button, keybind, hotkey, teleport, astral recall, moonglade" }
end
function C.castPrompt()
	local Nav = ns.Nav
	if not (Nav and Nav.prompts) then return nil end
	local c = { kind = "toggle", key = "nav.castPrompt", label = L["Travel button on the arrow"], help = TRAVEL_HELP,
		search = "hearth, hearthstone, hs, hs button, teleport, portal, cast button, travel spell, arrow, travel button, cooldown, keybind, gamepad, astral recall, moonglade" }
	return Nav.HandoffOption and Nav.HandoffOption(c) or c
end
-- Both onto list, side by side.
local function hearthPair(list)
	list[#list + 1] = C.hearthButton()
	list[#list + 1] = C.castPrompt()
	return list
end

-- Questing > Buttons: the action buttons (the quest item button and its
-- quest-starting loot on one line, the Hearthstone's two side by side on
-- the next: rows lie two to a line, so the pair starts a line), then what
-- the target button and the step key target and how they mark it.
local actionRows = hearthPair({ C.itemButton(), C.questLoot() })
actionRows[#actionRows + 1] = { kind = "toggle", key = "qol.bagGlow", label = L["Highlight the step's item in your bags"],
	help = L["The item the current step uses, or a quest item it collects, glows in your bags (and in Baganator). An item a later step needs gets a lock, so you don't sell it."],
	search = "bags, glow, quest item, inventory" }
for _, c in ipairs({
	{ kind = "toggle", key = "qol.rareButton", label = L["Rare button"],
		help = L["Shows a button that targets a rare Polestar spotted nearby, until it dies or is out of sight. Bindable."], search = "rare elite, target rare, keybind, hotkey, rare button, show, hide" },
	C.stepInteract(),
	-- Mirrors the arrow's "Hide the arrow with the guide" (nav.hideArrowWithGuide), on by default.
	{ kind = "toggle", key = "qol.hideButtonsWithGuide", label = L["Hide the buttons with the guide"], new = "0.4.5",
		help = L["When the guide window is hidden, hide the quest item, Hearthstone, target, rare and bag buttons too. Off, they stay on screen and keep following the guide's steps. Hiding Polestar hides them either way."],
		search = "hide with guide, guide hidden, window closed, keep buttons, action buttons, target button, quest item, rare button, show, hide" },
	-- How they look (size, layout, text, opacity...) is the Buttons page's (QoL/ButtonsOptions.lua).
	{ kind = "button", icon = "palette", button = L["Open"], label = L["Button look"], new = "0.3.8",
		help = L["Size, spacing, layout, backing, text, opacity and glow of these buttons, with a live preview, on the Buttons page."],
		search = "button size, scale, bigger, smaller, look, style, opacity, layout, name position",
		onClick = function() ns.UI.ShowOptions("buttons") end },
	{ kind = "button", icon = "reset", button = L["Reset"], label = L["Reset button positions"], help = L["Put the buttons back in their default spot."],
		search = "move buttons, button position", onClick = function() if QoL.Buttons then QoL.Buttons.ResetPositions() end end },
}) do actionRows[#actionRows + 1] = c end
register(QUESTING, L["Buttons"], L["Action buttons"], actionRows)

register(QUESTING, L["Buttons"], L["Targeting"], {
	{ kind = "toggle", key = "qol.targetButton", label = L["Target button"],
		help = L["Lists the current step's mobs, or the NPCs it sends you to when it has no mob, with their portraits and what they drop; click a name to target that one. Its key binding targets the first one close by."], search = "target macro, target list, find mob, keybind, hotkey, target button, show, hide" },
	{ kind = "toggle", key = "qol.targetSimple", label = L["Simple target button"], disabled = targetOff, child = true,
		help = L["Targets the current step's mobs by name, or the NPCs it sends you to when it has no mob; each click moves to the next name. Bindable."], search = "target list, cycle, next name" },
	{ kind = "toggle", key = "qol.targetPlate", label = L["Show who it targets"], disabled = function() return targetOff() or not QoL.On("targetSimple") end, child = true,
		help = L["The target button's icon shows what you do next: talk, accept, turn in, kill or loot, a skull for an elite, rare or boss, or their face once you have seen them. Their name sits beside it, green for a friendly NPC, red for a mob, gold for an elite or rare, with small icons for the names after it."],
		search = "target icon, target name, portrait, npc name, elite, boss, plate, who it targets" },
	{ kind = "slider", key = "qol.targetRows", label = L["Names in the target list"], min = 1, max = 8, step = 1,
		format = function(v) return tostring(math.floor(v + 0.5)) end,
		disabled = function() return targetOff() or QoL.On("targetSimple") end, child = true,
		help = L["How many of the step's mobs the target list shows, in guide order."], search = "target list, rows, names, count" },
	{ kind = "dropdown", key = "qol.targetListStyle", label = L["Target list style"], child = true,
		disabled = function() return targetOff() or QoL.On("targetSimple") end,
		help = L["Full rows show each name, what it drops and the goal's count. Slim rows are shorter, with a small face, the name and the count; names only leaves the face out. Portraits show the faces alone, in a column or a row, each with how many are left; hover one for its name."],
		search = "compact, smaller, slim, portraits, faces, strip, column, target list look",
		choices = { { value = "full", label = L["Full"] }, { value = "slim", label = L["Slim"] }, { value = "names", label = L["Names only"] },
			{ value = "column", label = L["Portraits in a column"] }, { value = "strip", label = L["Portraits in a row"] } } },
	{ kind = "dropdown", key = "qol.targetPortraits", label = L["Portraits"], child = true,
		disabled = function() return targetOff() or QoL.On("targetSimple") or ns.Get("qol.targetListStyle") == "names" end,
		help = L["3D draws each creature's model. 2D shows the game's flat portrait once you have seen that one (your target, or its nameplate up), and an icon for what you do with it until then."],
		search = "3d, 2d, model, flat, portrait, face, icon, no model",
		choices = { { value = "model", label = L["3D models"] }, { value = "flat", label = L["2D portraits"] } } },
	{ kind = "toggle", key = "qol.targetCloseName", label = L["Name the one that's close"], child = true,
		disabled = function()
			local st = ns.Get("qol.targetListStyle")
			return targetOff() or QoL.On("targetSimple") or not (st == "column" or st == "strip")
		end,
		help = L["With portraits, the name of the one close enough to target shows beside its face in a column, under it in a row (above it when the list goes up over the buttons)."],
		search = "portrait name, close name, target list name" },
	{ kind = "toggle", key = "qol.targetAnnounce", label = L["Name new targets in chat"], disabled = targetOff, child = true,
		help = L["When the target button's names change, one line in chat lists them (\"Targeting: ...\"). Only you see it."],
		search = "target chat, announce target, targeting" },
	{ kind = "toggle", key = "qol.guideNameTarget", label = L["Click objectives to target"],
		help = L["Clicking an objective row, an NPC heading or a While you're here line also targets its mob or NPC outside combat, using the Target button's marking settings. This replaces your current target. A failed search clears it."] },
	{ kind = "toggle", key = "qol.markTarget", label = L["Mark what they target"],
		help = L["The target button and the step key put a raid icon on the mob and the NPC they target; out of combat, a press that finds neither clears your target. Pressing again never takes an icon off. In a party you don't lead, only a unit with no icon gets one; in a raid, only when you lead or assist."],
		search = "raid marker, raid icon, skull, star, mark target" },
	-- The icons follow Mark what they target, under it.
	{ kind = "dropdown", key = "qol.markMob", label = L["Icon on mobs"], choices = markChoices, disabled = markOff, child = true,
		help = L["A new one each press skips the NPCs' icon and leaves a mob that has one as it is."], search = "raid marker, raid icon, skull" },
	{ kind = "dropdown", key = "qol.markNpc", label = L["Icon on NPCs"], choices = markChoices, disabled = markOff, child = true,
		help = L["A new one each press, so the last few NPCs keep theirs. Every press counts, even one that marks nothing."], search = "raid marker, raid icon, star" },
	{ kind = "toggle", key = "qol.pingTarget", label = L["Ping what they target"],
		help = L["On, the target button's left click and the step key also ping the mob or NPC they target, so your group sees it behind rocks and buildings. Never in a raid unless you lead or assist. A right-click on the target button or on a name in its list always pings, and so do the key bindings \"Target and ping\" and \"Step button and ping\" below. The rare buttons always ping."],
		search = "ping, pings, pinging, ping target, ping mob, ping npc, ping quest, group ping, party ping, point out, callout, show my group, right click ping" },
	{ kind = "toggle", key = "qol.targetMacro", label = L["PolestarTarget macro"], new = "0.4.5",
		help = L["On, Polestar makes an account macro named PolestarTarget (/macro, General) for an action bar or a controller button: it targets the step's mobs and NPCs, and Polestar rewrites it as the step changes. Off, the macro is taken away again. It needs one free account macro slot; with none, chat says so and nothing is made.\n\nDefault: off."],
		search = "macro, action bar, controller, gamepad, target macro, polestartarget" },
	-- The right click's ping as keys (Bindings.xml): unbound until the player picks one.
	{ kind = "binding", action = "CLICK PolestarTargetButton:RightButton", label = L["Target and ping"],
		help = L["A key that targets what the target button finds and pings it for your group, as a right-click on the button does."],
		search = "ping, keybind, key binding, hotkey" },
	{ kind = "binding", action = "CLICK PolestarStepButton:RightButton", label = L["Step button and ping"],
		help = L["A key that does what the step key does and pings the mob or NPC it targets for your group."],
		search = "ping, keybind, key binding, hotkey" },
})

-- Questing > Rewards & gear: the reward panel, and gear offered after a kill, a chest or a merchant.
register(QUESTING, L["Rewards & gear"], L["Quest rewards"], {
	{ kind = "toggle", key = "qol.rewardHighlight", label = L["Mark quest rewards"],
		help = L["On the reward choices, a green arrow marks each upgrade for your spec (with Gear advice on), a thin frame in your accent colour the one to take, and a coin the one that sells for most."],
		search = "highlight reward, best reward, vendor price, upgrade" },
	C.rewardAutoPick(),
	C.rewardEquip(),
	{ kind = "toggle", key = "qol.wearOffer", label = L["Offer gear upgrades"],
		help = L["When gear from a kill, a chest or a merchant is an upgrade for your spec (with Gear advice on), the guide window offers to put it on. Nothing goes on until you press Wear it; Not this one stops it asking about that item."],
		search = "equip upgrades, loot upgrade, wear gear" },
})

-- The play style (Core/Automation.lua: Guided, Free mode), Install's first
-- choice, as one pick over the switches under it; Custom while they match none.
-- Automation is read when the row is drawn or a setting changes, as the other
-- rows here reach core (ns.UI, ns.Fire), not as this file loads. No reset of
-- its own (set(nil) writes nothing): two of its switches live on other pages
-- (Guide > Automation, Quality of Life > Game), which a reset of this page
-- leaves to them; picking Guided puts every one back.
local function playStyle()
	-- The switches the styles set: the row repaints when one of them changes.
	local watch = setmetatable({}, { __index = function(_, k)
		for _, s in ipairs(ns.Automation.STYLES) do
			if s.set[k] ~= nil then return true end
		end
	end })
	return { kind = "dropdown", label = L["Play style"], watch = watch,
		help = L["Sets the switches below in one go. Free mode turns off accepting, turning in and the NPC chat helpers; Guided puts them back. Free mode itself starts from its own page."],
		search = "play style, preset, free mode, guided, automation, hands on, manual, defaults",
		get = function() return ns.Automation.StyleOf() or "custom" end,
		set = function(v) if v ~= nil and v ~= "custom" then ns.Automation.ApplyStyle(v) end end,
		choices = function()
			local A, out = ns.Automation, {}
			for _, s in ipairs(A.STYLES) do out[#out + 1] = { value = s.value, label = (A.StyleText(s.value)) } end
			if not A.StyleOf() then out[#out + 1] = { value = "custom", label = L["Custom"], disabled = true } end
			return out
		end }
end

register(QUESTING, L["Quests"], L["Faster questing"], {
	playStyle(),
	-- Accepting and turning in the guide's quests (behavior.*, Core/Engine.lua): here with the other questing helpers.
	C.autoAccept(),
	C.autoTurnin(),
	-- Its home is Quality of Life > Game, with the game's other options.
	Ref("toggle", "qol.instantQuestText"),
	C.skipGossip(),
	{ kind = "toggle", key = "qol.stepGossip", label = L["Pick what the step asks for"],
		help = L["At the step's NPC, picks the chat option the guide names, or opens the goods or training the step needs. Only on the step the guide is at. Hold Shift to choose yourself."],
		search = "gossip, dialog, chat option, auto talk" },
	-- Its home is Quality of Life > Game, with Hide combat errors: neither is about quests.
	Ref("toggle", "qol.fastLoot"),
	Ref("toggle", "qol.hideErrors"),
})

-- The game's tracker and quest log, before the quest log's rows of Quests/Options.lua.
register(QUESTING, L["Quests"], L["Quest log"], {
	Ref("toggle", "qol.hideQuestTracker"),
	{ kind = "button", button = L["Show"], label = L["Clean up quest log"],
		help = L["Lists the quests in your log the route doesn't need: those it never hands in, and grey ones that no longer give XP. Each has an Abandon button that asks first. The guide window's menu has it too while there are any."],
		onClick = function() ns.Fire("SHOW_QUEST_ROOM") end },
	C.instanceTrack(),
})

-- Quest items: Quests/AuctionBuys.lua and UI/AuctionBuys.lua (the guide's card, the reminder in a town and the
-- list), with the bag marks and the buy-back offer of Quests/Options.lua.
register(QUESTING, L["Quests"], L["Quest items"], {
	{ kind = "toggle", key = "qol.auctionBuys", label = L["Quest items to buy at the auction house"],
		help = L["Lists the quest items you can buy at an auction house instead of farming them: tradeable, sold by no vendor, and slow to farm or dropped by nothing. A card when a guide opens, and a reminder once per visit to a town with an auction house. The guide window's menu lists them too."],
		search = "auction house, ah, auctioneer, buy, materials, shopping list, quest items, reagents" },
})

-- References to the questing helpers' rows on Questing and Game, on Quality of Life's Quests tab.
register(QOL, L["Quests"], L["Faster questing"], {
	Ref("toggle", "behavior.autoAccept"), Ref("toggle", "behavior.autoTurnin"), Ref("toggle", "qol.skipGossip"),
})
register(QOL, L["Quests"], L["Rewards, buttons and tracker"], {
	Ref("toggle", "qol.rewardAutoPick"), Ref("toggle", "qol.rewardEquip"), Ref("toggle", "qol.itemButton"),
	Ref("toggle", "qol.questLoot", { child = true }), Ref("toggle", "qol.stepInteract"), Ref("toggle", "qol.instanceTrack"),
})

-- Tooltips: a reference to every setting that adds a line to a game tooltip,
-- by what the tooltip is of, each with the link to its home (`essentials`,
-- UI/Essentials.lua). A reference with no home registered is left out (the
-- talent plan while it is coming soon).
-- Each row's sample (UI/Options.lua, O.ShowSample): a game tooltip with the
-- line the setting adds, in the words and colours its module writes it
-- (Quests/Tooltips.lua, Gear/Tooltip.lua, Lookup/Spotter.lua, QoL/Marks.lua),
-- on a mob, NPC or item of the first levels.
do
	local Ref = ns.Widgets.Ref
	local function col(name) return ns.Theme.Color(name) end
	local function own(left, right, lc, rc)
		local lr, lg, lb = col(lc)
		local rr, rg, rb = col(rc or lc)
		return { left, right, lr, lg, lb, rr, rg, rb, own = true }
	end
	local GREY, WHITE, UNCOMMON, HOSTILE, FRIEND = { 0.62, 0.62, 0.62 }, { 1, 1, 1 }, { 0.12, 1, 0 }, { 1, 0.13, 0.13 }, { 0.13, 1, 0.13 }
	local function title(text, c) return { text, c[1], c[2], c[3] } end
	local function base(text) return { text, nil, 1, 1, 1 } end
	-- The game's names in the client's language (Names.Or), as each sample is drawn.
	local function nm(kind, id, english) return ns.Names.Or(kind, id, english) end
	local SAMPLES = {
		["qol.questTooltips"] = function()
			local mob = nm("npc", 6, "Kobold Vermin")
			return { title = title(mob, HOSTILE), lines = { base(string.format(L["Level %d"], 2)),
				own(nm("quest", 7, "Kobold Camp Cleanup") .. ":", L["Kill"] .. " " .. mob .. " 4/10", "quest", "textDim") } }
		end,
		["qol.questDropChance"] = function()
			return { title = title(nm("npc", 299, "Young Wolf"), HOSTILE), lines = { base(string.format(L["Level %d"], 2)),
				own(nm("quest", 33, "Wolves Across the Border") .. ":", nm("item", 750, "Tough Wolf Meat") .. " 3/8  40%", "quest", "textDim") } }
		end,
		["qol.questTooltipsNpc"] = function()
			return { title = title(nm("npc", 197, "Marshal McBride"), FRIEND), lines = { own(nm("quest", 7, "Kobold Camp Cleanup") .. ":", L["Turn in"], "quest", "success") } }
		end,
		["gear.tooltip"] = function()
			return { title = title(nm("item", 25, "Worn Shortsword"), WHITE), lines = { base(_G.INVTYPE_WEAPON or L["One-Hand"]),
				own(L["Polestar"], (ns.Gear and ns.Gear.GainText and ns.Gear.GainText(12) or "+12%") .. " " .. L["upgrade"], "textDim", "success") } }
		end,
		["gear.pickTooltip"] = function()
			return { title = title(nm("item", 25, "Worn Shortsword"), WHITE), lines = { base(_G.INVTYPE_WEAPON or L["One-Hand"]), own(L["Best pick"], nm("quest", 7, "Kobold Camp Cleanup"), "textDim", "success") } }
		end,
		["lookup.tooltip"] = function()
			return { title = title(nm("item", 2589, "Linen Cloth"), WHITE), lines = { own(L["From"] .. " " .. nm("npc", 38, "Defias Thug"), nil, "textDim"), own(L["Alt-click: guide me"], nil, "textMuted") } }
		end,
		["lookup.mounts"] = function()
			return { title = title(UnitName and UnitName("player") or "", WHITE), lines = {
				own(L["Mount"] .. ": " .. nm("spell", 458, "Brown Horse"), nil, "textDim"), own(L["/pole mount: how to get it"], nil, "textMuted") } }
		end,
		["qol.itemMarks"] = function()
			return { title = title(nm("item", 7073, "Broken Fang"), GREY), lines = { own(L["Polestar"], L["Marked as junk"], "textDim", "danger") } }
		end,
		["qol.disenchantTooltip"] = function()
			return { title = title(nm("item", 4314, "Double-stitched Woolen Shoulders"), UNCOMMON), lines = {
				own(QoL.DisenchantText and QoL.DisenchantText(4, 2, 20) or string.format(L["Disenchants into: %s"], "2\226\128\1473 " .. nm("item", 10940, "Strange Dust")), nil, "textDim") } }
		end,
	}
	-- Whether a setting's home is registered in this build: the talent plan's
	-- only while it is out (Talents.SOON); every other always.
	local function homed(key)
		if key:find("^talents%.") then return ns.Talents ~= nil and not ns.Talents.SOON end
		return true
	end
	-- The references of `list` ({ key, child }) whose home is registered.
	local function refs(list)
		local out = {}
		for _, e in ipairs(list) do
			if homed(e[1]) then out[#out + 1] = Ref("toggle", e[1], { essentials = true, child = e[2] or nil, sample = SAMPLES[e[1]] }) end
		end
		return out
	end
	local function section(name, list)
		local controls = refs(list)
		if #controls > 0 then register(QOL, L["Tooltips"], name, controls) end
	end
	section(L["Quests"], { { "qol.questTooltips" }, { "qol.questDropChance", true }, { "qol.questTooltipsNpc", true },
		{ "qol.questTooltipsReplace", true } })
	-- Items, mounts and the talent plan in one section: a section of one row
	-- breaks the page's layout rules (ui_options).
	section(L["Items"], { { "gear.tooltip" }, { "gear.pickTooltip" }, { "lookup.tooltip" }, { "qol.itemMarks" },
		{ "qol.disenchantTooltip" }, { "lookup.mounts" }, { "talents.tooltip" } })
end

-- Flight masters, after the flight timer (Maps/Options.lua). The route's
-- mark and its auto-take only follow the guide: Guide > Arrow & routes.
register(QOL, L["Travel"], L["Flights"], {
	{ kind = "toggle", key = "qol.flightAutoOpen", label = L["Open the flight map"],
		help = L["Talking to a flight master opens the map directly. Hold Shift for the gossip."], search = "flight, taxi, flight path, gryphon, wind rider, fly" },
})

-- The Hearthstone's two buttons side by side, after the nearby services
-- (Nav/Options.lua): references to their rows on Questing > Buttons.
register(QOL, L["Travel"], L["Hearth and travel"], {
	Ref("toggle", "qol.hearthButton"), Ref("toggle", "nav.castPrompt"),
})

register(QOL, L["Travel"], L["Death"], {
	{ kind = "toggle", key = "qol.deathHelper", label = L["Corpse or Spirit Healer"],
		help = L["As a ghost, points the arrow at the faster way back: your corpse or the nearest Spirit Healer."], search = "death, die, dead, ghost, corpse run, graveyard, spirit healer" },
	{ kind = "toggle", key = "qol.breathWarning", label = L["Warn when out of breath"],
		help = L["Under water, a red edge round the screen, a sound and a taskbar flash with 10 seconds of breath left, and again at 4."], search = "breath, drowning, underwater, swim" },
	-- Its home is Setup > Sounds (UI/Sounds.lua).
	Ref("toggle", "qol.breathWarningSound", { label = L["Sound"], child = true }),
	{ kind = "toggle", key = "qol.autoReleasePvP", label = L["Release in battlegrounds"],
		help = L["Releases your spirit at once when you die in a battleground, unless you can resurrect yourself or someone offers to. Hold Shift to stay."], search = "auto release, pvp, battleground, bg, release spirit" },
})

register(QOL, L["Social"], L["Requests"], {
	{ kind = "toggle", key = "qol.acceptSummon", label = L["Accept summons"],
		help = L["Takes a summon at once, unless you are in combat. Hold Shift to decide yourself."], search = "summon, auto accept summon, warlock, meeting stone" },
	{ kind = "toggle", key = "qol.acceptResurrect", label = L["Accept resurrections"],
		help = L["Takes a resurrection as soon as it can, unless the caster is in combat. Never in Hardcore. Hold Shift to decide yourself."], search = "rez, res, resurrect, revive, auto accept" },
	{ kind = "toggle", key = "qol.acceptPartyFriends", label = L["Join friends' parties"],
		help = help("acceptPartyFriends", L["Accepts party invitations from friends, Battle.net friends and your guild, unless joining would leave a queue. Hold Shift to decide yourself."]),
		search = "invite, group, party, auto join, auto accept invite" },
})

register(QOL, L["Social"], L["Blocking"], {
	{ kind = "toggle", key = "qol.declinePartyStrangers", label = L["Decline other party invitations"],
		help = L["Declines party invitations from anyone who is not a friend or in your guild."], search = "invite, group, party, block, spam, auto decline" },
	{ kind = "toggle", key = "qol.declineGuildInvites", label = L["Decline guild invitations"],
		help = L["Declines guild invitations, except from friends."], search = "guild invite, block, spam, auto decline" },
	{ kind = "toggle", key = "qol.declineDuels", label = L["Decline duels"],
		help = L["Declines duel requests, except from friends and your guild."], search = "duel, block, spam, auto decline" },
})

register(QOL, L["Vendors"], L["Merchants"], {
	{ kind = "toggle", key = "qol.sellJunk", label = L["Sell grey items"],
		help = help("sellJunk", L["Sells Poor-quality items, and anything you marked as junk, when a merchant opens and prints the total. Never an item marked to keep or one a later step needs."]),
		search = "bags, junk, sell grey, sell junk, autosell, vendor trash, poor items, vendor" },
	{ kind = "toggle", key = "qol.autoRepair", label = L["Repair"],
		help = help("autoRepair", L["Repairs all gear at merchants who can, when you can afford it. Hold Shift to skip."]),
		search = "repair, auto repair, autorepair, durability, broken gear, vendor" },
	{ kind = "toggle", key = "qol.repairGuild", label = L["Guild bank first"], disabled = repairOff, child = true,
		help = help("repairGuild", L["When your guild rank may, the guild bank pays for repairs and your money covers the rest."]), search = "guild repair, repair" },
})

local function restockSlider(kind, label, step, help)
	local R = QoL.Restock
	return { kind = "slider", label = label, min = 0, max = R.LIMITS[kind], step = step,
		format = function(v) return v > 0 and tostring(math.floor(v + 0.5)) or L["Off"] end,
		get = function() return R.Get(kind) end, set = function(v) R.Set(kind, v) end,
		disabled = function() return not QoL.On("restock") end, help = help }
end

-- Only with QoL/Restock.lua loaded: its limits and amounts are its own. The
-- button's switch in the section's header, the amounts under it.
if QoL.Restock then
	register(QOL, L["Vendors"], L["Restock"], {
		restockSlider("drink", L["Drinks"], 5, L["Keeps this many drinks in your bags. The merchant's best one for your level is bought."]),
		restockSlider("food", L["Food"], 5, L["Keeps this much food in your bags. The merchant's best one for your level is bought."]),
		restockSlider("ammo", L["Ammunition"], 100, L["Keeps this many arrows or shot for the bow, crossbow or gun you wear."]),
	}, { kind = "toggle", key = "qol.restock", label = L["Restock button"],
		help = L["At a merchant that sells what you are short of, a Restock button under its window buys up to the amounts below (this character's). Nothing is bought until you press it. Other items, such as reagents: /polestar restock <item> <amount>."],
		search = "restock, food, water, drink, ammo, arrows, bullets, reagents, auto buy, vendor" })
end

register(QOL, L["Vendors"], L["Bags"], {
	{ kind = "toggle", key = "qol.bagSpace", label = L["Bag space"],
		help = L["When your bags are nearly full, a button shows the free slots and the cheapest junk in them, and while the step collects something the guide window says so too. Press twice to delete that junk: grey items, or common ones you marked as junk. Bindable."],
		search = "bags, full bags, free slots, inventory, delete junk, destroy" },
	{ kind = "slider", key = "qol.bagsLow", label = L["Nearly full at"], min = 0, max = 10, step = 1, child = true, disabled = function() return not QoL.On("bagSpace") end,
		format = function(v) return string.format(v == 1 and L["%d slot"] or L["%d slots"], math.floor(v + 0.5)) end,
		help = L["How many free slots or fewer count as nearly full."] },
	{ kind = "toggle", key = "qol.spareBag", label = L["Equip a spare bag first"], child = true, disabled = function() return not QoL.On("bagSpace") end,
		help = L["When your bags are nearly full and a bag sits in them while a bag slot is empty, the bag button and the guide window offer to put it on before any junk. Nothing happens until you press."],
		search = "bags, equip bag, spare bag, empty bag slot, free slots" },
	{ kind = "toggle", key = "qol.itemMarks", label = L["Junk and keep marks"],
		help = L["Ctrl+Alt-click an item in your bags to mark it as junk, again to keep it, and again to clear it. Junk is sold with the grey items; a kept item is never sold or deleted."]
			.. " " .. L["Or bind keys for it in Key Bindings, Polestar: Mark as junk and Mark to keep mark the item under the cursor, and take that mark off again."],
		search = "bags, junk, mark junk, keep item, protect item, sell list, keybind, key binding, hotkey" },
	{ kind = "toggle", key = "qol.itemMarksClick", label = L["Ctrl+Alt-click cycles"], child = true, disabled = function() return not QoL.On("itemMarks") end,
		help = L["Ctrl+Alt-click an item to mark it as junk, again to keep it, and again to clear it. Turn it off to mark items only with the Mark as junk and Mark to keep keys."],
		search = "bags, junk, mark junk, keep item, ctrl alt click, modifier click" },
	{ kind = "button", button = L["Show"], label = L["Marked items"],
		help = L["Opens a window with the items you marked as junk and the ones you marked to keep, where you can switch a mark or take it off."],
		search = "bags, junk, keep, marks, marked items, list, protect item, sell list, clear marks",
		needs = function() return QoL.Marks ~= nil end,
		onClick = function() if QoL.Marks then QoL.Marks.Show() end end },
})

-- After the trainer reminders (UI/Options.lua). The level-up card and the old
-- ranks are 0.3.7's (QoL/Spells.lua): shown once
-- their settings are registered; Forget kept ranks with QoL.Spells there.
register(QOL, L["Leveling"], L["Trainers"], {
	{ kind = "toggle", key = "qol.ridingReminder", label = L["Riding reminder"],
		help = L["At level 40 and 60, if you have not learned riding yet, says the cost in chat (with any Honored discount) and points the arrow at your race's riding trainer when you can afford it. Warlocks and Alliance Paladins are sent to their free-mount quest NPC instead. Once per tier per character."],
		search = "mount, riding, horse, epic mount, level 40, level 60" },
	{ kind = "toggle", key = "qol.trainerPanel", label = L["Class trainer panel"],
		help = L["Beside your class trainer's window, lists what to buy now and what to skip at this level, this visit's total, the next visits' costs and a warning when you won't have enough gold for the next visit."],
		search = "class trainer, trainer panel, spells, buy, skip, cost, gold, next visit" },
	{ kind = "toggle", key = "qol.trainerSaveRiding", label = L["Set aside gold for riding"], child = true,
		disabled = function() return not QoL.On("trainerPanel") end,
		help = L["In the class trainer panel, tracks your gold against riding training (100g at 40, 1,000g at 60). The first mount is free after training."],
		search = "riding, mount, save, savings, gold, 100g, 1000g, level 40, level 60, trainer" },
	{ kind = "toggle", key = "qol.levelUpSpells", label = L["New spells at level-up"],
		help = L["When you level up, a card on the guide window shows the class spells you can now train, what they cost together and the nearest class trainer, with a button for the arrow. Not in combat or instances, and not on levels with nothing new."],
		search = "level up, ding, new spells, trainer, train, ranks, abilities, cost" },
	{ kind = "toggle", key = "qol.oldRanks", label = L["Old ranks on your bars"],
		help = L["After training and at login, says which spells on your action bars are a lower rank than the one in your spellbook, with a button that puts the highest rank in the same buttons (out of combat). Macros and items are never touched. Right-click a spell on the card to keep it at its rank; a lower rank you put on a bar yourself is kept too."],
		search = "rank, old rank, downrank, action bar, upgrade spells, highest rank, buttons" },
	{ kind = "button", icon = "reset", button = L["Forget"], label = L["Forget kept ranks"],
		help = L["Lists the spells you kept at a lower rank again."], search = "rank, downrank, keep rank, action bar",
		needs = function() return QoL.Spells ~= nil end,
		disabled = function() return not QoL.On("oldRanks") end,
		onClick = function() if QoL.Spells then QoL.Spells.ForgetKept(); QoL.Spells.CheckRanks(true) end end },
})

-- The settings that only change how the guide guides: Guide > Automation
-- (the step's errands), Arrow & routes (the flight mark), While you play
-- (the level the guide wants).
register(GUIDE, L["Arrow & routes"], L["Routes"], {
	{ kind = "toggle", key = "qol.flightHighlight", label = L["Mark the route's destination"],
		help = L["Marks where the travel route flies next on the flight map. You still choose the flight."], search = "flight, taxi, flight path, highlight destination" },
	-- 0.3.7: shown once its setting is registered.
	{ kind = "toggle", key = "qol.flightAutoTake", label = L["Take the marked flight"], disabled = flightMarkOff, child = true,
		help = L["When the flight map opens, flies to the marked destination. Hold Shift at the flight master to choose yourself."], search = "flight, taxi, flight path, auto fly, take flight" },
})
register(GUIDE, L["Automation"], L["Step errands"], {
	{ kind = "toggle", key = "qol.buyGoals", label = L["Buy for the guide"],
		help = L["When the step asks you to buy something and the merchant sells it, buys what you still need after selling and repairing. Optional buys and anything over 50g are left to you. Hold Shift to skip."],
		search = "auto buy, purchase, shopping, vendor" },
	{ kind = "toggle", key = "qol.autoBind", label = L["Set your home at the guide's inn"],
		help = L["When the step sets your home and you talk to its innkeeper, binds your Hearthstone there. Never at another inn. Hold Shift to skip."],
		search = "hearth, hearthstone, bind, inn, innkeeper, home" },
})
register(GUIDE, L["While you play"], L["Level pace"], {
	{ kind = "toggle", key = "qol.xpTargetMark", label = L["Guide level on the XP bar"],
		help = L["A mark at the end of the game's XP bar with the level the guide wants you to reach before it moves on, and how many levels away that is when it is more than one."],
		search = "experience bar, exp bar, target level, guide level" },
})

-- Leveling: the XP bar's marks (Experience), then the XP tracker, a
-- module's switch in its card's header with the session's reset.
local XP = L["Leveling"]
register(QOL, XP, L["Experience"], {
	{ kind = "toggle", key = "qol.questXPOverlay", label = L["Completed quest XP"],
		help = L["Shows XP from completed quests you can turn in on the game's XP bar and in its tooltip. Right-click the bar to choose which quests count."], search = "quest xp, experience bar, turn in, right-click, leave out" },
	{ kind = "toggle", key = "qol.boostedRest", label = L["Boosted Rest timer"],
		help = L["How long the campfire's Boosted Rest lasts and the Cozy Sleeping Bag's cooldown, under the guide window's XP line; your party's Boosted Rest in the party panel."],
		search = "boosted rest, campfire, sit, rested, sleeping bag, camp, cozy sleeping bag" },
})
register(QOL, XP, L["XP tracker"], {
	{ kind = "button", icon = "reset", button = L["Reset"], label = L["Reset session"], help = L["Start this session's XP per hour from zero."], search = "xp, experience",
		onClick = function() if QoL.XP then QoL.XP.ResetSession() end end },
}, { kind = "toggle", key = "qol.xpTracker", label = L["XP tracker"],
	help = L["XP per hour, time, kills and quests to level, and level splits (/pole xp)."], search = "experience, xp per hour, exp, leveling speed, time to level" })

-- The game's own sharpening of its resampled image (the client CVar
-- ResampleAlwaysSharpen; most visible with Render Scale under 100%). No
-- Polestar setting holds it: the row reads the game's value and writes it
-- only when the player clicks it, and the client keeps it. Nothing writes it
-- at login, on a profile load, a reset or an import (set(nil), which a reset
-- and a right-click send, does nothing). In combat the write waits for the
-- fight to end. A client without the CVar has no row. Its section holds the
-- other rows that set the game's own client too, whose home it is (Instant
-- quest text, Forever's CVar; Hide combat errors; Hide the game's quest
-- tracker).
local SHARPEN = "ResampleAlwaysSharpen"
local function readCVar(name)
	if C_CVar and C_CVar.GetCVar then return C_CVar.GetCVar(name) end
	return GetCVar and GetCVar(name) or nil
end
local function writeCVar(name, value)
	if C_CVar and C_CVar.SetCVar then return C_CVar.SetCVar(name, value) end
	if SetCVar then return SetCVar(name, value) end
end
local sharpenLater -- "1" | "0": the player's click, waiting for the end of the fight
local function afterCombat()
	local v = sharpenLater
	sharpenLater = nil
	if v ~= nil and readCVar(SHARPEN) ~= nil then writeCVar(SHARPEN, v) end
end
local function setSharpen(on)
	if on == nil then return end
	local v = on and "1" or "0"
	if InCombatLockdown and InCombatLockdown() then
		sharpenLater = v
		ns.RegisterEvent("PLAYER_REGEN_ENABLED", afterCombat)
		return
	end
	sharpenLater = nil
	writeCVar(SHARPEN, v)
end
register(QOL, L["Game"], L["Game options"], {
	{ kind = "toggle", label = L["Increase game image quality"], new = "0.3.8",
		help = L["Sharpens the game's image. Most noticeable when Render Scale is below 100%. This is a game setting: it stays until you turn it off here or in the console."],
		search = "sharpen, sharpening, image quality, clarity, crisp, sharp, render scale, resample, blurry, blur, fsr, graphics",
		needs = function() return readCVar(SHARPEN) ~= nil end,
		get = function()
			if sharpenLater ~= nil then return sharpenLater == "1" end
			return readCVar(SHARPEN) == "1"
		end,
		set = setSharpen },
	C.instantQuestText(), C.hideErrors(), C.fastLoot(), C.hideQuestTracker(),
	-- Enchanting your own gear (QoL/Enchant.lua) and what items disenchant into (QoL/Disenchant.lua).
	{ kind = "toggle", key = "qol.autoReplaceEnchant", label = L["Replace enchants without asking"],
		help = L["When you enchant your own gear and the item already has an enchant, replaces it without the game's question and names both enchants in chat. Never in a trade window. Hold Shift to be asked."],
		search = "enchant, enchanting, replace enchant, overwrite, confirm, scroll, professions" },
	{ kind = "toggle", key = "qol.disenchantTooltip", label = L["Disenchanting on item tooltips"],
		help = L["For characters with Enchanting, shows on uncommon and rare gear tooltips what disenchanting it gives."],
		search = "disenchant, disenchanting, enchanting, dust, essence, shard, tooltip, item tooltip, professions" },
})
