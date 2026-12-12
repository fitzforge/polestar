-- The quest settings' rows (docs/ARCHITECTURE.md, "Options registry"): the
-- Questing page's Quests tab (the page and its tabs are declared in
-- UI/Options.lua), the quest markers' section of the Map page, and the Group
-- tab's Group and Party chat sections (Quests/Party.lua's settings). Part of
-- the settings' addon: none of it is in memory before the settings open.

local ns = Polestar
local Q = ns.QuestDB
local L = ns.L
-- A reference to the setting's home row (UI.Options.Ref).
local Ref = ns.Widgets.Ref

if not ns.RegisterOptions then return end

local function dbOff() return not ns.Get("qol.questDB") end
-- Why a row of another section that reads the quest data is grey (its tooltip).
local function dbWhy()
	return string.format(L["Turn on %s first."], L["Quest data for markers and tooltips"])
end
local function availableOff() return not ns.Get("qol.questDB") or not ns.Get("qol.availableQuests") end
local function objectivesOff() return not ns.Get("qol.questDB") or not ns.Get("qol.mapObjectives") end
local function areasOff() return objectivesOff() or ns.Get("qol.objectiveSpots") == "icons" end
local function guideOff() return not ns.Get("qol.questDB") or not ns.Get("qol.guideHighlight") end
local function platesOff() return not ns.Get("qol.questDB") or not ns.Get("qol.nameplateIcons") end
-- Why the nameplate rows of another section are grey (their tooltip).
local function platesWhy()
	return string.format(L["Turn on %s first."], L["Nameplate icons"])
end
local function tooltipsOff() return not ns.Get("qol.questDB") or not ns.Get("qol.questTooltips") end

-- "Your level", "+5", "Any level" at the top of the slider.
local function levelWindow(v)
	v = math.floor((tonumber(v) or 0) + 0.5)
	if v >= Q.LEVEL_WINDOW_ANY then return L["Any level"] end
	if v == 0 then return L["Your level"] end
	return "+" .. v
end

local function percent(v) return math.floor((tonumber(v) or 0) * 100 + 0.5) .. "%" end

-- The quest database's settings (Quests/QuestDB.lua) and what builds on it.
if Q then
	for _, spec in ipairs({
		-- The markers live with every other map icon, on the Map page. The quest
		-- data's switch heads their card as a reference (its home: Questing >
		-- Quests > Quest data), so the card folds while it is off and says so.
		{
			page = L["Map"], tab = L["Guide & quests"], section = L["Quest markers"],
			toggle = Ref("toggle", "qol.questDB"),
			controls = {
				{ kind = "toggle", key = "qol.availableQuests", label = L["Available quests"], disabled = dbOff, search = "exclamation mark, quest givers, map pins, icons, markers",
					help = L["Mark quest givers with quests you can accept now."] },
				{ kind = "slider", key = "qol.questLevelWindow", label = L["Quests above your level"], disabled = availableOff, child = true,
					min = 0, max = Q.LEVEL_WINDOW_ANY, step = 1, format = levelWindow,
					help = L["Mark quests up to this many levels above yours."] },
				{ kind = "toggle", key = "qol.lowLevelQuests", label = L["Low-level quests"], disabled = availableOff, child = true,
					help = L["Also mark grey quests that are far below your level."] },
				{ kind = "toggle", key = "qol.mapObjectives", label = L["World map objectives"], disabled = dbOff, search = "map pins, icons, markers, objectives, quest areas",
					help = L["Mark mob areas, item sources and objects for quests in your log."] },
				{ kind = "dropdown", key = "qol.objectiveSpots", label = L["Objective spots on the map"], disabled = objectivesOff, child = true,
					search = "areas, circles, shaded areas, quest areas, clutter, overlapping icons",
					help = L["A goal's spots close together can draw as one shaded area with one marker in the middle, so the map stays readable."],
					choices = { { value = "groups", label = L["Areas for groups"] }, { value = "icons", label = L["Icons only"] }, { value = "areas", label = L["Areas only"] } } },
				{ kind = "slider", key = "qol.objectiveAreaAlpha", label = L["Area opacity"], disabled = areasOff, child = true,
					min = 0.2, max = 1, step = 0.05, format = percent, release = true,
					help = L["How strongly the objective areas tint the map."] },
				{ kind = "toggle", key = "qol.turnInMarkers", label = L["Turn-ins"], disabled = dbOff, search = "question mark, hand in, turnin, map pins, icons, markers",
					help = L["Mark who to return to once a quest is ready."] },
				{ kind = "toggle", key = "qol.minimapObjectives", label = L["Minimap markers"], disabled = dbOff, search = "minimap icons, minimap pins, objectives",
					help = L["Show the same quest markers on the minimap."] },
				{ kind = "slider", key = "qol.questMarkerSize", label = L["Quest marker size"], disabled = dbOff,
					min = 0.6, max = 1.6, step = 0.05, format = percent, release = true, search = "icon size, bigger icons, smaller icons, map pins",
					help = L["The size of every quest marker on the world map and the minimap."] },
				{ kind = "toggle", key = "qol.guideHighlight", label = L["Highlight step quests"], disabled = dbOff,
					help = L["Enlarge and light up the markers of the quests in your guide's current step."] },
				{ kind = "toggle", key = "qol.guideDim", label = L["Dim other quests"], disabled = guideOff, child = true,
					help = L["While a guide runs, fade every quest marker that is not part of its current step."] },
				-- Questing > Quests > Nameplate icons' cog links here (that tab holds 22 settings at most).
				{ kind = "dropdown", key = "qol.nameplateShow", label = L["Nameplate shows"], disabled = platesOff, offWhy = platesWhy,
					search = "nameplates, counter, progress, quest icon, sword, bag, hide icon, hide count",
					help = L["The task's icon (a sword to kill, a bag to loot) and your progress, or only one of them."],
					choices = { { value = "both", label = L["Icon and progress"] }, { value = "icon", label = L["Icon only"] }, { value = "count", label = L["Progress only"] } } },
			},
		},
		-- Quest data: the database's switch in its card's header (Quests/QuestDB.lua),
		-- the card folding while it is off; what reads from it in tooltips and on
		-- nameplates under it.
		{
			page = L["Questing"], tab = L["Quests"], section = L["Quest data"],
			toggle = { kind = "toggle", key = "qol.questDB", label = L["Quest data for markers and tooltips"], search = "memory, ram, quest data",
				help = L["Quest, NPC and item data for markers and tooltips, loaded when one of them is on (about 5 MB of memory)."] },
			controls = {
				{ kind = "toggle", key = "qol.questTooltips", label = L["Quest tooltips"], disabled = dbOff, search = "tooltip, quest progress, mob quests",
					help = L["Name the quests a mob, item or object is for, with your progress."] },
				{ kind = "toggle", key = "qol.questDropChance", label = L["Drop chance"], disabled = tooltipsOff, child = true,
					search = "drop rate, drop chance, loot chance, percent",
					help = L["On a mob that drops a quest item you still need, or an object it comes out of, show how often."] },
				{ kind = "toggle", key = "qol.questTooltipsNpc", label = L["Quest givers and turn-ins"], disabled = tooltipsOff, child = true,
					search = "quest giver, npc, starts, finishes, hand in, available",
					help = L["On an NPC, name the quests it has for you now and the finished quests you can hand in to it."] },
				{ kind = "toggle", key = "qol.questTooltipsReplace", label = L["Replace the game's quest lines"], disabled = tooltipsOff, child = true,
					search = "duplicate, twice, double, native, blizzard",
					help = L["On mobs and objects, leave out the game's own lines for the quests these tooltips name, so each quest shows once. In a group the game's lines stay: they show your party's progress."] },
				{ kind = "toggle", key = "qol.nameplateIcons", label = L["Nameplate icons"], disabled = dbOff, search = "nameplates, quest mobs, plates, progress",
					help = L["Show a quest icon and your progress, like 3/10, on nameplates of mobs you still need."],
					more = {
						{ kind = "dropdown", key = "qol.nameplateIconSide", label = L["Position"], disabled = platesOff,
							search = "nameplates, move icon, overlap, quest icon, counter",
							help = L["Where the quest icon and your progress sit on a nameplate: left or right of the health bar, or above the name. Move them if another addon's icon covers them."],
							choices = { { value = "left", label = L["Left"] }, { value = "right", label = L["Right"] }, { value = "above", label = L["Above"] } } },
						-- At home under Map > Guide & quests > Quest markers (this tab holds 22 settings at most).
						Ref("dropdown", "qol.nameplateShow", { label = L["Show"], disabled = platesOff }),
					} },
			},
		},
		-- Quest items: what bags and buying do with a quest's items (QoL adds the auction house's row).
		{
			page = L["Questing"], tab = L["Quests"], section = L["Quest items"],
			controls = {
				{ kind = "toggle", key = "qol.questBagMarks", label = L["Quest marks in bags"], disabled = dbOff, offWhy = dbWhy,
					search = "bags, bag icon, quest items, mark, badge, inventory",
					help = L["Mark bag items a quest still needs, in your log or ahead in your guide, until you hand the quest in."] },
				{ kind = "toggle", key = "qol.questSellWarning", label = L["Warn before selling quest items"], disabled = dbOff, offWhy = dbWhy,
					search = "buy back, buyback, sold quest item, vendor, protect quest items, accident",
					help = L["If you sell an item a quest still needs, ask whether to buy it back from the vendor."] },
			},
		},
		-- The quest log: levels and timers (QoL adds the tracker's rows before them).
		{
			page = L["Questing"], tab = L["Quests"], section = L["Quest log"],
			controls = {
				{ kind = "toggle", key = "qol.questLevels", label = L["Quest levels"], search = "quest log, level numbers, show level",
					help = L["Show quest levels, like [12], wherever the game lists quests without them."] },
				{ kind = "toggle", key = "qol.questGuides", label = L["Guides for each quest"], search = "which guide, guides, quest log, tracker, tooltip, pre-quest, later, drop, abandon",
					help = L["Name the Polestar guides that pick up, work or hand in a quest: on its tooltips, under its details, and as a mark after its title in the quest log, the tracker and quest givers' lists."] },
				{ kind = "toggle", key = "qol.questTimerAlerts", label = L["Timed quest alerts"], search = "timer, timed quest, countdown, time limit, time left, alarm",
					help = L["A chat line and a sound when a timed quest has 5 minutes left, again at 1 minute, and if it fails. The guide window always shows the time left."] },
				-- Its home is Setup > Sounds (UI/Sounds.lua).
				Ref("toggle", "qol.questTimerSound", { label = L["Sound"], child = true }),
			},
		},
	}) do
		ns.RegisterOptions(spec)
	end
end

-- Free mode (Lookup/Free.lua): its Main page (where it is turned on and off), the order and what it shows.
if ns.Free then
	local SEARCH = "free mode, no guide, own quests, quest log, balanced, nearest quest, xp per minute"
	-- Its button opens the Main page: Free mode is turned on and off there (and in the guide window's menu), one place
	-- that always says which it is.
	local ok, err = ns.RegisterOptions({
		page = L["Questing"], tab = L["Quests"], section = L["Free mode"],
		controls = {
			{ kind = "button", icon = "icon-freemode", button = L["Open"], label = L["Free mode"], search = SEARCH,
				help = L["Your own quests as a guide, in a tab of its own: the arrow takes them in the order that gets the most done for the walk, or nearest first, or the most XP a minute. Turn it on and off on its Main page, from the guide window's menu or with /polestar free."],
				onClick = function() if ns.UI.ShowFreeMode then ns.UI.ShowFreeMode("main") end end },
			{ kind = "dropdown", key = "free.pick", label = L["Which quest first"], search = SEARCH .. ", rewards, gold, reputation, level 60, max level",
				-- At the level cap the third order is the best rewards (the door's Free.PickLabel).
				choices = function()
					local out = {}
					for _, r in ipairs(ns.Free.ORDERS) do out[#out + 1] = { value = r, label = ns.Free.PickLabel(r) } end
					return out
				end,
				help = L["Balanced: the XP a quest pays for the walk and the work left, more for a quest already started, quests sharing a place or mobs, and hand-ins on the way. Nearest first: the quest you reach soonest, its neighbours after it. Most XP a minute first: the XP a quest pays over the walk and the work it takes. At level 60 XP is worth nothing: Balanced weighs the rewards (gold, reputation, gear upgrades) instead, and Best rewards first takes the place of Most XP."] },
			{ kind = "toggle", key = "free.hints", label = L["Zone hints"], search = SEARCH .. ", zone, where to quest, travel steps, go to",
				help = L["With no quest in your log to lead to, the zone with the most quests for your level comes first, the arrow to its givers. Never ahead of your own quests, and not at level 60."] },
			{ kind = "toggle", key = "free.details", label = L["XP and drop rates"], search = SEARCH .. ", drop chance",
				help = L["The XP each hand-in pays, and a collect whose items rarely drop says so."] },
			Ref("toggle", "free.sound", { label = L["Sound"] }),
		},
	})
	if not ok and geterrorhandler then geterrorhandler()(err) end
	-- Its group and dungeon quests, in the Group tab's Group section with the party's settings (the Quests tab is
	-- full).
	ok, err = ns.RegisterOptions({
		page = L["Questing"], tab = L["Group"], section = L["Group"],
		controls = {
			{ kind = "dropdown", key = "free.group", label = L["Group and dungeon quests"], search = SEARCH .. ", group, dungeon, raid, party",
				choices = { { value = "party", label = L["Only first in a group"] }, { value = "normal", label = L["Order normally"] } },
				help = L["Only first in a group: a dungeon, raid or group quest waits until someone in your party has it too. Order normally: it takes its place like any other. A pinned quest comes first either way."] },
		},
	})
	if not ok and geterrorhandler then geterrorhandler()(err) end
end

-- The Group and Party chat sections of the Questing page, its Group tab. `search`: more words the settings search finds
-- them by (English, as the other controls' `search`).
if ns.Party then
	local SEARCH = "group, party, sync, friends, together"
	local function notShown() return not ns.Get("party.show") end
	local function noChat() return not (ns.Get("party.chat") or ns.Get("party.chatLoot")) end
	ns.RegisterOptions({
		page = L["Questing"], tab = L["Group"], section = L["Group"],
		controls = {
			{ kind = "toggle", key = "party.share", label = L["Share my quest progress with my party"], search = SEARCH,
				help = L["Party members who run Polestar see your counts under their quest goals, your step and your level. Hidden addon messages to your party only; nothing goes to chat."] },
			-- Core/Update.lua's version probe (0.3.7): off with sharing off too.
			{ kind = "toggle", key = "update.probe", label = L["Check my party's Polestar version"], search = SEARCH .. ", update, version, new version",
				child = true, disabled = function() return not ns.Get("party.share") end,
				help = L["Up to 10 hidden addon whispers a session, to players of your faction you target or mouse over outside cities, combat and dungeons, and an answer to theirs: only the version number, so Polestar can tell you when a newer one is out. Off: none sent or answered."] },
			{ kind = "toggle", key = "party.show", label = L["Show my party's progress in the guide"], search = SEARCH,
				help = L["Their counts under your quest goals, and who lacks a quest you took, with a Share button."] },
			-- What the party's progress in the guide does, under it.
			{ kind = "toggle", key = "party.waitForGroup", label = L["Wait for the group"], search = SEARCH, disabled = notShown, child = true,
				help = L["When a party member on your quest still needs an objective you finished, the step and its turn-in wait and the arrow leads to what they need. Members in another zone or offline for 2 minutes don't hold you; the party line offers Go on without them."] },
			{ kind = "toggle", key = "party.lootNeeds", label = L["Say who still needs quest loot"], search = SEARCH, disabled = notShown, child = true,
				help = L["On a loot window or roll, a line under a quest item a party member still needs and you don't. Nothing is passed or said for you."] },
			{ kind = "toggle", key = "party.panel", label = L["Party panel"], search = SEARCH .. ", members, steps", move = "party",
				help = L["Opens by itself when someone in your party runs Polestar too: each member's level, step and what they still need of yours; click a name to point the arrow at them. Closed, it stays closed; /polestar party opens it again."] },
		},
	})
	-- What Polestar says in party chat for you, and what it shows of the others'.
	ns.RegisterOptions({
		page = L["Questing"], tab = L["Group"], section = L["Party chat"],
		controls = {
			{ kind = "toggle", key = "party.chat", label = L["Tell my party about objectives and ready quests"], search = SEARCH .. ", chat, announce, objective, tell",
				help = L["A party chat line with the quest's link when you finish its objectives, and one when the quest is ready to turn in. Everyone in the party sees it, Polestar or not. Never solo or in a raid."] },
			-- How those lines are said, under the first.
			{ kind = "toggle", key = "party.chatEcho", label = L["Show my own lines in my chat too"], search = SEARCH .. ", chat, announce", disabled = noChat, child = true,
				help = L["Off: your party sees the lines Polestar says for you, and your chat stays clear of them."] },
			{ kind = "toggle", key = "party.chatOnlyNeeded", label = L["Only when someone in the party doesn't have Polestar"], search = SEARCH .. ", chat, announce", disabled = noChat, child = true,
				help = L["Nothing goes to chat while everyone in your party runs Polestar: they see your progress in their guide."] },
			{ kind = "toggle", key = "party.chatLoot", label = L["Tell my party when I loot an item that starts a quest"], search = SEARCH .. ", chat, announce, loot, item, tell",
				help = L["A party chat line with the item's link and the quest it starts."] },
			{ kind = "toggle", key = "party.chatHideOthers", label = L["Hide other players' Polestar lines"], search = SEARCH .. ", chat, announce, hide",
				help = L["Party members' Polestar lines leave your chat. Shown, they carry Polestar's star."] },
		},
	})
end
