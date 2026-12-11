-- The settings window's Guide window page (look group, key "guidewindow"),
-- every setting of the guide window, in two tabs. Window: showing it, the
-- frame (style, with what only Transparent uses in its cog; size), its ground
-- (background, opacity, fading when away, border), how it behaves (combat,
-- dungeons, flights, growing up, motion) and where it sits. Parts, as
-- the window stacks them: the bars, the step card (text sizes, glyphs,
-- spacing, tick boxes, the target bar), then the tip, Up next, the panels
-- and cards round the step (While you're here, Optional, Along the way,
-- Party, and where Atlas stands its cards) and the progress bar. The
-- popups the guide puts up outside the window are on Alerts & toasts' Guide
-- window tab (Looks/Toasts.lua). Every setting is applied by the window itself
-- (UI/GuideFrame.lua: readMetrics, GF.LOOK, GF.ApplyLook) and shows on it at
-- once.
--
-- Each tab pins the same live preview over its rows, a band: the guide
-- window itself, a copy the window's own code draws (UI.GuideFrame.Copy:
-- every part the live window has, in the look, style and settings in use),
-- fed a fixed sample step (SAMPLE) instead of the Engine, at its real size on
-- the settings window's plain ground; taller than the band's room, cut there,
-- faded into the ground and scrolled to the part the last changed setting
-- edits. A click on a part jumps to its row, and the pointer on a row lights
-- the parts it changes; the copy itself takes no click. It is built the first
-- time a tab shows, and drawn again only while shown.

local ns = Polestar
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L
local floor, max, min, ipairs = math.floor, math.max, math.min, ipairs

local PAGE = L["Guide window"]
local NEW = "0.3.8"
local HEADER_NEW = "0.4.4" -- the header's buttons, each in the header or the guide menu

local function percent(v) return floor(v * 100 + 0.5) .. "%" end
local function px(v) return string.format(L["%d px"], floor(v + 0.5)) end
local function signedPx(v)
	local p = floor(v + 0.5)
	return (p > 0 and "+" or "") .. string.format(L["%d px"], p)
end
local function times(v) return string.format("%.2gx", v) end
-- The height (a share of the screen) with its pixels beside it (ui.heightMode, #1067):
-- the screen's own pixels (GetPhysicalScreenSize), whatever the UI scale.
local function screenPx() return UIParent:GetHeight() * Theme.PixelsPerUnit(UIParent) end
local function heightText(v)
	return string.format(L["%d px"], floor(v * screenPx() + 0.5)) .. "  \194\183  " .. percent(v)
end
-- A typed height (#2542): pixels ("402", "402 px"), or a share with its sign ("40%"). -> share | nil
local function heightParse(text)
	local n = tonumber(text:match("%d+%.?%d*") or "")
	if not n then return nil end
	if text:find("%", 1, true) and not text:lower():find("px", 1, true) then return n / 100 end
	return n / screenPx()
end
local function notFixed() return ns.Get("ui.heightMode") ~= "fixed" end

local function GF() return UI.GuideFrame end
local function transparent() return ns.Get("ui.style") == "transparent" end
local function notTransparent() return not transparent() end
local function look(key) return ns.Get("guideWindow." .. key) end

---------------------------------------------------------------------------
-- The preview
---------------------------------------------------------------------------

local PREVIEW_H = 250 -- the drawing's height until its band lays it out

-- The part of the window a setting edits, which the cropped preview
-- scrolls to when it changes (anything else leaves the scroll as it is): a
-- part as the window names it (GF.Placed).
local PART_OF = {}
for part, keys in pairs({
	bars = { "tabs", "tabStyle", "tabHeight", "navHeight", "barTextSize", "stepCount", "guideTitle", "skipButton", "reportButton", "allStepsButton",
		"lookupButton", "settingsButton", "quickSettingsButton", "handInButton", "chooseGuideButton" },
	person = { "titleSize", "glyphSize", "lastSteps" },
	goals = { "goalSize", "detailSize", "rowSpacing", "lineSpacing", "checkSize", "targetBar", "targetBarWidth", "targetBarColor" },
	tip = { "noteSize" },
	upnext = { "upSize" },
	foot = { "progress", "progressHeight", "progressColor", "progressPct" },
	xp = { "pace", "xpLine" },
	journey = { "journeyStyle" },
}) do
	for _, k in ipairs(keys) do PART_OF["guideWindow." .. k] = part end
end
PART_OF["ui.showNotes"], PART_OF["ui.upcoming"], PART_OF["ui.upcomingOpen"] = "tip", "upnext", "upnext"

-- The preview's content: a provider of the window's content interface
-- (UI.GuideFrame.CONTENT, what the live window asks the Engine), answering
-- with one step. Elwynn Forest (1-10), its one tab, on step 8 of 29, 11 done:
-- the work at Goldshire (a kill done, folded into "1 done"; the kill the arrow
-- points at, the current goal; a collect, its mobs and their levels under
-- it), then Marshal Dughan's turn-in, the step's other person ("Then:"); the
-- author's tip; the steps before it for Steps before (Brother Paxton skipped,
-- then the walk into Goldshire); six steps after it for Up next; the XP line (on pace, and the
-- XP tracker's rate and time to level while it is on). Its places are the
-- zone's; the numbers are a sample's.
local SAMPLE
do
	local MAP = 1429 -- Elwynn Forest
	local GUIDE = { id = "polestar:sample", title = ns.Names.Or("area", 12, "Elwynn Forest"), category = "Leveling", minLevel = 1, maxLevel = 10, stepCount = 29 }
	local TABS = { { guideId = GUIDE.id, title = GUIDE.title, category = GUIDE.category, minLevel = 1, maxLevel = 10,
		stepIndex = 8, stepCount = 29, done = 11, total = 29 } }
	-- A goal as the Engine's step view gives one (UI.GoalLine draws it).
	local function goal(index, group, t, verb, subject, kind, status, extra)
		local g = { index = index, group = group, t = t, verb = verb, subject = subject, subjectKind = kind, status = status,
			text = verb and (verb .. " " .. subject) or subject, tickable = true, map = MAP }
		for k, v in pairs(extra or {}) do g[k] = v end
		return g
	end
	local work = {
		goal(1, 1, "kill", L["Kill"], ns.Names.Or("npc", 6, "Kobold Vermin"), "npc", "done", { progress = { cur = 10, max = 10 }, x = 41, y = 79 }),
		goal(2, 1, "kill", L["Kill"], ns.Names.Or("npc", 257, "Kobold Worker"), "npc", "active", { progress = { cur = 3, max = 8 }, x = 40, y = 80 }),
		goal(3, 1, "collect", L["Collect"], ns.Names.Or("item", 773, "Gold Dust"), "item", "active",
			{ progress = { cur = 0, max = 10 }, npcName = ns.Names.Or("npc", 257, "Kobold Worker"), lvl = { 6, 7 }, x = 40, y = 80 }),
		goal(4, 2, "turnin", nil, L["Kobold Camp Cleanup"], "quest", "pending",
			{ text = string.format(L["Turn in %s"], ns.Quoted(L["Kobold Camp Cleanup"])), x = 42, y = 66 }),
	}
	local STEPS = {
		[8] = { index = 8, title = ns.Names.Or("area", 87, "Goldshire"), note = L["Kobolds drop Gold Dust too: keep what you loot on the way."],
			status = "current", skipped = false, goals = work, focus = 1, current = 2,
			groups = {
				{ kind = "here", goals = { 1, 2, 3 }, done = false, map = MAP, x = 40, y = 80 },
				{ kind = "npc", name = L["Marshal Dughan"], goals = { 4 }, done = false, map = MAP, x = 42, y = 66 },
			} },
	}
	-- Steps before: the five before it, the oldest first; the fourth skipped.
	for i, title in ipairs({ L["Northshire Abbey"], L["Echo Ridge Mine"], L["Northshire Vineyards"], L["Brother Paxton"], L["Goldshire"] }) do
		local s, skipped = 2 + i, i == 4
		STEPS[s] = { index = s, title = title, status = skipped and "skipped" or "done", skipped = skipped, focus = 1,
			goals = { goal(1, 1, "goto", nil, title, "place", skipped and "skipped" or "done") },
			groups = { { kind = "here", goals = { 1 }, done = true } } }
	end
	-- Up next: the steps after it, by their titles.
	for i, title in ipairs({ L["Fargodeep Mine"], L["Lion's Pride Inn"], L["Stonefield Farm"], L["Jasperlode Mine"],
		ns.Names.Or("area", 86, "Eastvale Logging Camp"), ns.Names.Or("area", 40, "Westfall") }) do
		local s = 8 + i
		STEPS[s] = { index = s, title = title, status = "upcoming", skipped = false, focus = 1,
			goals = { goal(1, 1, "goto", nil, title, "place", "pending") }, groups = { { kind = "here", goals = { 1 }, done = false } } }
	end
	local PACE = { target = 6, step = 12, reach = 6.2, short = 0, kind = "goal", live = 8 }
	local XP = { level = 5, xp = 1200, xpMax = 2800, remaining = 1600, rate = 3400, timeToLevel = 1700, maxed = false }
	local TARGET = { map = MAP, x = 40, y = 80 }
	SAMPLE = {
		GetGuide = function() return GUIDE end,
		GetTabs = function() return TABS, 1 end,
		GetStepIndex = function() return 8 end,
		GetLiveStep = function() return 8 end,
		GetStepCount = function() return 29 end,
		GetStepView = function(i) return STEPS[i] end,
		StepNumber = function(i) return i, false end,
		StepTotal = function() return 29 end,
		StepPasses = function() return false end,
		GetProgress = function() return 11, 29 end,
		GetAlong = function() return {} end,
		GetWhileHereList = function() return {} end,
		LeftOutHere = function() return {} end,
		Pace = function() return PACE end,
		-- The XP tracker's numbers while it is on, as the live window gets them.
		XPStats = function()
			local Q = ns.QoL
			return Q and Q.On and Q.On("xpTracker") and XP or nil
		end,
		RestParts = function() return nil end,
		Target = function() return TARGET end,
	}
end

-- The guide window as a part of a band: a copy of it, drawn by the window's
-- own code (UI.GuideFrame.Copy) into a frame on `band` (its parts click and
-- light through that band) and fed SAMPLE, at the top of its box.
-- c:Layout(width, height) draws it and places it for that box; c:Draw() draws
-- it alone (its natural size, c.Window's), c:Resize(width, height) places it
-- as drawn: cropped at its foot when taller and faded over CUT_FADE px into
-- the band's ground, never scrolled (the Guide window page's own preview
-- scrolls it: psNoScroll off). c.psRowsFoot: the foot of its goals (and the
-- lines among them), in window units, once placed. -> c (c.Copy: the copy,
-- with its parts, rows, lines and tabs as the live window's; c.Window: its
-- frame)
local CUT_FADE = 28
function UI.GuideWindowScene(band)
	local c = CreateFrame("Frame", nil, band)
	if c.SetClipsChildren then c:SetClipsChildren(true) end
	c.psHeight, c.psTopAligned, c.psNoHot, c.psNoScroll = PREVIEW_H, true, true, true
	-- The crop's fade, over the window, into the band's ground (c.psFadeTo:
	-- a function -> r, g, b of the ground it stands on, when not the band's).
	local over = CreateFrame("Frame", nil, c)
	over:SetAllPoints(c)
	over:SetFrameLevel(c:GetFrameLevel() + 30)
	c.Fade = over:CreateTexture(nil, "OVERLAY")
	c.Fade:SetTexture(Theme.Media("white"))
	c.Fade:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Fade:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
	c.Fade:SetHeight(CUT_FADE)
	c.Fade:Hide()
	local function paintFade(t)
		local to, r, g, b = rawget(c, "psFadeTo"), nil, nil, nil
		if type(to) == "function" then r, g, b = to() else r, g, b = Theme.Color("bg") end
		local a = 1
		if t.SetGradient and CreateColor then
			t:SetGradient("VERTICAL", CreateColor(r, g, b, a), CreateColor(r, g, b, 0))
		else
			t:SetVertexColor(r, g, b, 0.6 * a)
		end
	end
	W.Painter(c.Fade, paintFade)
	-- The fade into the ground `colorOf()` -> r, g, b (nil: the band's) over
	-- `height` px (nil: CUT_FADE).
	function c:FadeTo(colorOf, height)
		self.psFadeTo = colorOf
		self.Fade:SetHeight(height or CUT_FADE)
		paintFade(self.Fade)
	end
	local G = UI.GuideFrame.Copy(c, SAMPLE)
	local box = CreateFrame("Frame", nil, c)
	box:EnableMouse(false)
	c.Copy, c.Window, c.WindowBox = G, G.frame, box

	-- Every setting applied to the copy anew and its sample drawn; the parts
	-- it made since take their hotspots and lights.
	function c:Draw()
		G.Draw()
		self.psDrawn = true
		self:Hotspots()
	end

	-- The window at its true size (its Scale on the game's UI scale; smaller
	-- only when the box is too narrow for its width), in the middle of its box
	-- when it fits; taller, cropped at the box's foot and scrolled to the part
	-- the last setting changed edits. A part the crop would cut through is left
	-- out: no text cut in two at the box's foot (or its top, scrolled), the
	-- window's ground running on under the fade.
	function c:Resize(width, height)
		self:SetSize(width, height or PREVIEW_H)
		self.psW, self.psHeight = width, height or PREVIEW_H
		if not self.psDrawn then return end
		local F = G.frame
		-- What a layout hangs under the window (G.Below) is in the box too.
		local w, y = F:GetWidth(), F:GetHeight() + (G.Below and G.Below() or 0)
		-- Tabs drawn outside the window (guideWindow.tabStyle "edge", "strip") keep their room in the box.
		local ol, ot = G.TabsOutside()
		local s = (tonumber(ns.Get("ui.scale")) or 1) * band:TrueScale()
		local k = s * min(1, (width - 32) / ((w + ol) * s))
		local room = (self.psHeight - 8) / k - ot
		local placed = G.Placed()
		local at, rowsFoot = {}, 0
		for _, p in ipairs(placed) do
			at[p[1]] = at[p[1]] or p[3]
			if p[1] == "person" or p[1] == "goals" then rowsFoot = max(rowsFoot, p[4]) end
		end
		self.psRowsFoot = rowsFoot
		local scroll, drop = 0, 0
		if y > room then
			local part = rawget(self, "psNoScroll") and 0 or at[self.psFocus or "bars"]
			scroll = max(0, min(y - room, part and part - 12 or self.psScroll or 0))
		else
			drop = rawget(self, "psTopAligned") and 0 or (room - y) / 2
		end
		local snap = ns.UI.Preview.Snap
		local fx = snap(F, (width / k - w - ol) / 2 + ol)
		local fy = snap(F, scroll - drop - ot)
		F:SetScale(k)
		F:ClearAllPoints()
		F:SetPoint("TOPLEFT", self, "TOPLEFT", fx, fy)
		local top = min(0, fy * k)
		local bottom = max(-self.psHeight, fy * k - F:GetHeight() * k)
		box:ClearAllPoints()
		box:SetPoint("TOPLEFT", self, "TOPLEFT", fx * k, top)
		box:SetSize(max(1, w * k), max(1, top - bottom))
		self.psScale, self.psScroll = k, scroll
		local seen = scroll + self.psHeight / k
		for _, p in ipairs(placed) do
			if p[2] then p[2]:SetAlpha((p[3] >= scroll - 0.5 and p[4] <= seen + 0.5) and 1 or 0) end
		end
		-- A window running past its box's foot fades out there.
		self.Fade:SetShown(y - scroll > room + 0.5)
	end

	-- -> the box's height (PREVIEW_H laid out alone), the window centred
	-- across `width`.
	function c:Layout(width, height)
		self:Draw()
		self:Resize(width, height)
		return self.psHeight
	end

	-- Clicks on the window's parts jump to their rows, and the pointer on a
	-- setting's row lights the parts it changes (in another page's scene that
	-- page sets its own: psNoHot): each part's the first time it is drawn.
	local spotted, lit = setmetatable({}, { __mode = "k" }), {}
	local function hot(region, key)
		if region and not spotted[region] then
			spotted[region] = true
			band:Hot(region, key)
		end
	end
	local function light(key, regions)
		local done = lit[key]
		if not done then
			done = setmetatable({}, { __mode = "k" })
			lit[key] = done
		end
		for _, r in ipairs(regions) do
			if not done[r] then
				done[r] = true
				band:Light(key, r)
			end
		end
	end
	function c:Hotspots()
		if rawget(self, "psNoHot") then return end
		local P, F = G.parts, G.frame
		local nav, person, foot, up = P.nav, P.person, P.foot, P.upnext
		hot(P.strip, "guideWindow.tabHeight")
		-- The tab styles' own tabs (made on each style's first use), and the
		-- steps before and the XP line where the window shows them.
		for _, k in ipairs({ "tabSwitch", "tabEdge", "tabSide" }) do hot(P[k], "guideWindow.tabStyle") end
		hot(P.last, "guideWindow.lastSteps")
		hot(G.xp, "qol.xpTracker")
		hot(nav, "guideWindow.navHeight")
		hot(person, "guideWindow.titleSize")
		for _, r in ipairs(G.rows) do hot(r, "guideWindow.goalSize") end
		for _, l in ipairs(G.lines) do hot(l, "guideWindow.detailSize") end
		hot(P.tip, "guideWindow.noteSize")
		hot(up, "guideWindow.upSize")
		hot(foot, "guideWindow.progressHeight")
		-- The Journey's sample route (GF.journeySample: made on the copy's
		-- first draw with the Journey on), in the window or on a layout's
		-- card joined under it (Atlas: folded).
		local js = G.journeySample
		local journey = js and js.frame
		hot(journey, "guideWindow.journeyStyle")
		local rows, texts, subs, icons, checks, marks = {}, {}, { person.Where }, { person.Icon }, {}, {}
		for i, r in ipairs(G.rows) do
			rows[i], texts[i], checks[i], marks[i] = r, r.Text, r.Check, r.Mark
			subs[#subs + 1], icons[#icons + 1] = r.Sub, r.Icon
		end
		local lineTexts = {}
		for i, l in ipairs(G.lines) do lineTexts[i] = l.Text end
		local bars = { nav.Steps.Count, nav.Title, nav.Skip.Label, foot.Pct }
		for _, b in ipairs(G.tabs) do
			bars[#bars + 1] = b.Label
			bars[#bars + 1] = b.Range
		end
		local window, moving = { c.WindowBox or F }, { person }
		for _, r in ipairs(rows) do moving[#moving + 1] = r end
		local details = { P.after.Text }
		for _, s in ipairs(subs) do details[#details + 1] = s end
		for _, t in ipairs(lineTexts) do details[#details + 1] = t end
		local spacing = { P.tip.Text }
		for _, t in ipairs(texts) do spacing[#spacing + 1] = t end
		for _, s in ipairs(subs) do spacing[#spacing + 1] = s end
		-- The tab styles' frames the copy has made so far (each on its style's first use).
		local styled = { P.strip }
		for _, k in ipairs({ "tabSwitch", "tabEdge", "tabSide" }) do styled[#styled + 1] = P[k] end
		for key, parts in pairs({
			["ui.style"] = window, ["ui.backing"] = window, ["guideWindow.veil"] = window, ["guideWindow.shade"] = window,
			["guideWindow.outline"] = window, ["ui.barShown"] = { P.strip, nav }, ["ui.scale"] = window, ["ui.guideTextSize"] = window, ["ui.width"] = window,
			["ui.maxHeight"] = window, ["ui.heightMode"] = window, ["ui.footAt"] = window, ["guideWindow.padding"] = rows, ["ui.compact"] = window, ["ui.compactParty"] = window, ["ui.minimal"] = window, ["ui.minimalPill"] = window, ["ui.minimalDetailTip"] = rows, ["ui.minimalOrder"] = window, ["guideWindow.bgOpacity"] = window,
			["guideWindow.bgColor"] = window, ["ui.opacity"] = window, ["guideWindow.idleAlpha"] = window, ["guideWindow.border"] = window,
			["guideWindow.rules"] = { P.strip.Rule, nav.Rule, up.Toggle.Rule, G.xp.Rule }, ["ui.combat"] = window,
			["guideWindow.combatAlpha"] = window, ["ui.instance"] = window, ["guideWindow.hideTaxi"] = window, ["ui.growUp"] = window,
			["ui.barsBottom"] = { P.strip, nav }, ["guideWindow.stepAnim"] = moving, ["guideWindow.animSpeed"] = moving,
			-- A goal done shuts into the done line.
			["guideWindow.foldAnim"] = { G.lines[1] or person }, ["guideWindow.foldDone"] = { G.lines[1] or person }, ["guideWindow.leftOut"] = { G.lines[1] or person },
			["guideWindow.tabs"] = { P.strip }, ["guideWindow.otherTabNear"] = window, ["guideWindow.tabStyle"] = styled,
			["guideWindow.tabHeight"] = { P.strip }, ["guideWindow.navHeight"] = { nav },
			["guideWindow.barTextSize"] = bars, ["guideWindow.stepCount"] = { nav.Steps }, ["guideWindow.guideTitle"] = { nav.Title },
			["guideWindow.skipButton"] = { nav.Skip }, ["guideWindow.reportButton"] = { nav.Report }, ["guideWindow.allStepsButton"] = { nav.AllSteps },
			["guideWindow.lookupButton"] = { nav.Lookup }, ["guideWindow.settingsButton"] = { nav.Settings },
			["guideWindow.quickSettingsButton"] = { nav.QuickSettings }, ["guideWindow.handInButton"] = { nav.HandIn },
			["guideWindow.chooseGuideButton"] = { nav.ChooseGuide }, ["nav.nearbyButton"] = { nav.Nearby },
			["guideWindow.titleSize"] = { person.Name }, ["guideWindow.lastSteps"] = { person, P.last }, ["guideWindow.goalSize"] = texts, ["guideWindow.detailSize"] = details,
			["guideWindow.glyphSize"] = icons, ["guideWindow.rowSpacing"] = rows, ["guideWindow.lineSpacing"] = spacing,
			["guideWindow.checkSize"] = checks, ["guideWindow.targetBar"] = marks, ["guideWindow.targetBarWidth"] = marks,
			["guideWindow.targetBarColor"] = marks, ["guideWindow.noteSize"] = { P.tip }, ["ui.showNotes"] = { P.tip },
			["ui.upcoming"] = { up }, ["guideWindow.upSize"] = { up }, ["guideWindow.progress"] = { foot },
			["guideWindow.journeyStyle"] = { journey }, ["nav.journeySteps"] = { journey },
			["guideWindow.progressHeight"] = { foot }, ["guideWindow.progressColor"] = { foot.Line }, ["guideWindow.progressPct"] = { foot.Pct },
			["guideWindow.pace"] = { G.xp }, ["guideWindow.xpLine"] = { G.xp }, ["guideWindow.stillToDo"] = { P.along },
			["guideWindow.questLogNotices"] = { G.lines[1] or person, P.along }, ["guideWindow.offRouteDungeons"] = { G.lines[1] or person },
			-- The window itself shown and held in place; the step's goals, whole or one person's; the tip and Up next open.
			["ui.shown"] = window, ["ui.locked"] = window, ["ui.wholeStep"] = moving, ["ui.goalDropChance"] = details, ["ui.notesOpen"] = { P.tip },
			["ui.upcomingOpen"] = { up },
			-- The cards stand round the window: the window lights.
			["guideWindow.cardsPlace"] = window,
			-- The parts Panels & cards switches (Default's panels, Atlas's cards): the window lights.
			["guideWindow.whileHere"] = window, ["guideWindow.optional"] = window, ["guideWindow.alongTheWay"] = { P.along },
			["guideWindow.party"] = window,
		}) do
			light(key, parts)
		end
	end

	-- A tab opening starts at the bars, the top of the window.
	c:SetScript("OnShow", function(self)
		local moved = self.psFocus ~= nil and self.psFocus ~= "bars"
		self.psFocus = "bars"
		if self.psDirty and self.psW then
			self.psDirty = nil
			self:Layout(self.psW, self.psHeight)
		elseif moved then
			self:Resize(self.psW, self.psHeight)
		end
	end)

	-- The settings window, on hovering a row: the crop scrolls to the part
	-- that setting edits (a setting of the window as a whole leaves it).
	function c:Focus(key)
		local part = key and PART_OF[key]
		if not part or part == self.psFocus then return end
		self.psFocus = part
		if self:IsVisible() then self:Resize(self.psW, self.psHeight) else self.psDirty = true end
	end
	-- A setting changed: its band draws the window again (opts.watch); the crop
	-- then scrolls to the part the setting edits.
	ns.On("SETTING_CHANGED", function(path)
		local part = PART_OF[path]
		if not part or part == c.psFocus then return end
		c.psFocus = part
		if c:IsVisible() and c.psW then c:Resize(c.psW, c.psHeight) end
	end)
	-- Drawn once as it is made: its rows, lines and tabs are there for the
	-- parts a page lights (Theme's scene).
	c:Draw()
	return c
end

-- The page's preview, a band (UI.Preview.Band): the window alone at its real
-- size, centred; taller than the band's room, cut there and faded into the
-- band's ground, scrolled to the part the last setting changed or the
-- hovered row edits (f:Focus). The window's own room a side; the band keeps
-- its pads and its hint line out of the element's room.
local SIDE = 16
local function buildPreview(view)
	local P = ns.UI.Preview
	local f = P.Band(view, { watch = { "ui.", "guideWindow.", "nav.nearbyButton", "qol.xpTracker" } })
	local G = UI.GuideWindowScene(f)
	-- Its own page: the window's parts click and light, the crop scrolls.
	G.psNoHot, G.psNoScroll = nil, nil
	f.Scene, f.Guide = G, G.Window
	function f:Focus(key) G:Focus(key) end
	function f:Content()
		local s = (tonumber(ns.Get("ui.scale")) or 1) * self:TrueScale()
		-- Drawn first: its natural size at its own scale.
		G:Draw()
		local ol, ot = G.Copy.TabsOutside()
		local below = G.Copy.Below and G.Copy.Below() or 0
		local winW, winH = (G.Window:GetWidth() + ol) * s, (G.Window:GetHeight() + ot + below) * s
		local room = self.psRoom and max(60, self.psRoom - 2 * P.BAND_PAD - P.LINE_GAP - P.LINE_H) or winH + 8
		-- Whole: its height and the 8 its crop keeps under it, smaller to fit
		-- the room (the band scales it, down to 60%); taller still, the room, cut.
		local h = winH + 8
		if h > room and room / h < 0.6 then h = room end
		return winW, h, function(left, top, k)
			G:ClearAllPoints()
			G:SetPoint("TOPLEFT", self, "TOPLEFT", P.Snap(self, left - SIDE), -P.Snap(self, top))
			G:Resize(winW * k + 2 * SIDE, h * k)
		end
	end
	return f
end
-- For the tests: buildPreview(parent) -> f.
UI.GuideWindowPreview = buildPreview

---------------------------------------------------------------------------
-- The controls (the settings window's layout v2: one section per element
-- in the window's anatomy order, the element's on/off in the section
-- header, size + colour of one element on one row, secondary knobs behind
-- the row's cog, help in the tooltip)
---------------------------------------------------------------------------

local TEXT_SEARCH = ", text size, font size, bigger, smaller, larger, huge, tiny, readability"
local function textSize(key, label, help, search)
	return { kind = "slider", key = "guideWindow." .. key, label = label, min = 0.7, max = 1.8, step = 0.05, format = percent, new = NEW,
		help = help, search = search .. TEXT_SEARCH }
end

local function accentNow() return Theme.Color("accent") end
local function accentSource() return L["Accent"] end
-- Polestar's own progress line, which the game's looks (Theme.GameSkin) swap for the game's status bar: its
-- thickness, colour and percent are off there, and say why (#4317: Thickness did nothing in WoW Forever).
local function gameBar() return Theme.GameSkin() and true or false end
local function gameBarWhy() return L["The game's looks keep their own bar."] end

-- A row's `disabled` while a guide window setting is off (look(key) == false).
-- The rows under their parent are children now; other branches' rows (Tab style)
-- still call it.
local function offKey(key) return function() return look(key) == false end end

local SPECS = {
	-- Window: the frame as a whole, how it behaves, showing and hiding Polestar, where it sits, then its ground.
	-- Every setting of the guide window lives on this page; its first row links to what Polestar does while you
	-- play (Guide). The first Look page: players size the window before they reskin.
	{ page = PAGE, key = "guidewindow", icon = "window", order = 20, group = "look", tab = L["Window"], section = L["Window"],
		preview = buildPreview,
		subtitle = L["The guide window's frame, bars, step card, tips and progress bar."],
		link = { text = L["Dynamic Questing and pause:"], page = "guide", tab = L["While you play"],
			to = L["Guiding"] .. " \226\128\186 " .. L["Guide"] },
		controls = {
		{ kind = "toggle", key = "ui.shown", label = L["Show the window"], help = L["Also /polestar, or the key binding."],
			search = "show guide, hide guide, toggle window, open window, visibility" },
		{ kind = "dropdown", key = "ui.style", label = L["Style"], search = "transparent, standard, background, see through, minimal, style",
			help = L["Transparent drops every background and border; text is outlined and the controls appear when you hover the window."],
			choices = { { value = "standard", label = L["Standard"] }, { value = "transparent", label = L["Transparent"] } },
			-- What only the Transparent style uses.
			more = {
				{ kind = "dropdown", key = "ui.backing", label = L["Backing"], disabled = notTransparent,
					help = L["With Transparent: Soft lays a light shade behind each line of text, Dark a dark backing behind the whole window. Off: the outlined text alone on the world."],
					search = "transparent, background, shade, dark, readable, contrast",
					choices = { { value = "soft", label = L["Soft"] }, { value = "dark", label = L["Dark"] }, { value = "none", label = L["Off"] } } },
				{ kind = "slider", key = "guideWindow.veil", label = L["Dark strength"], min = 0.2, max = 1, step = 0.05, format = percent, new = NEW,
					disabled = function() return not transparent() or ns.Get("ui.backing") ~= "dark" end,
					help = L["How dark the Dark backing is behind the transparent window."],
					search = "backing, darker, lighter, scrim, veil, contrast, readable, opacity" },
				{ kind = "slider", key = "guideWindow.shade", label = L["Soft strength"], min = 0.05, max = 0.6, step = 0.05, format = percent, new = NEW,
					disabled = function() return not transparent() or ns.Get("ui.backing") ~= "soft" end,
					help = L["How dark the light shade behind each line of the transparent window is."],
					search = "shade, soft, darker, lighter, contrast, readable" },
				{ kind = "dropdown", key = "guideWindow.outline", label = L["Outline"], new = NEW, disabled = notTransparent,
					help = L["With Transparent, how the text stands out from the world: a thin outline, a thick one, or the drop shadow alone."],
					search = "outline, text outline, thick, stroke, shadow, readable, contrast, legible, border text",
					choices = { { value = "outline", label = L["Outline"] }, { value = "thick", label = L["Thick outline"] }, { value = "shadow", label = L["Shadow only"] } } },
				{ kind = "toggle", key = "ui.barShown", label = L["Keep bars shown"], disabled = notTransparent,
					help = L["With Transparent, the tabs and the step bar stay on screen instead of only under the cursor."],
					search = "transparent, bar, header, readable, always, show" },
			} },
		{ kind = "slider", key = "ui.scale", label = L["Scale"], min = 0.6, max = 1.6, step = 0.05, format = percent,
			help = L["The whole guide window, text and all."],
			search = "size, bigger, smaller, zoom, scale, huge, tiny, window scale" },
		{ kind = "slider", key = "ui.guideTextSize", label = L["Text size"], min = 0.5, max = 1.5, step = 0.05, format = percent, new = NEW,
			help = L["The size of the guide window's text, apart from its scale and the rest of Polestar's text (Theme > Text). The class quest card keeps that general size. Changes at once. Right-click to reset."],
			search = "text size, font size, bigger text, smaller text, readability, larger, huge, tiny, guide text" },
		{ kind = "slider", key = "ui.width", label = L["Width"], min = 260, max = 560, step = 10, format = "%d",
			help = L["How wide the guide window is. You can also drag its bottom-right corner."],
			search = "wide, wider, narrow, size, width" },
		{ kind = "dropdown", key = "ui.heightMode", label = L["Window height"], new = "0.4.3", search = "height, fixed, resize, size, automatic, taller, shorter",
			help = L["Fixed: the window is always the height below; drag its grip to resize it like any window. Follows the step: it grows with the step up to that height. Automatic: it grows into all the free room on screen."],
			choices = { { value = "fixed", label = L["Fixed"] }, { value = "fit", label = L["Follows the step"] }, { value = "auto", label = L["Automatic"] } } },
		{ kind = "slider", key = "ui.maxHeight", label = L["Height"], min = 0.3, max = 1, step = 0.01, format = heightText, parse = heightParse,
			help = L["In pixels and as a share of the screen: click the number to type the pixels, or drag the grip at the window's corner. Changing it under Automatic switches to Fixed. The whole window stays within it: a longer step scrolls."],
			search = "height, tall, taller, shorter, cap, scroll, size, maximum height, pixels, px, resize" },
		{ kind = "dropdown", key = "ui.footAt", label = L["Progress bar"], child = true, disabled = notFixed, new = "0.4.3",
			help = L["With a Fixed height: right under the last goal, the free room past it (above the goals with Grow upward), or on the window's edge."],
			search = "progress bar, bottom, under goals, fixed height",
			choices = { { value = "goals", label = L["Under the last goal"] }, { value = "edge", label = L["On the window's edge"] } } },
		{ kind = "slider", key = "guideWindow.padding", label = L["Padding"], min = -6, max = 16, step = 1, format = signedPx, new = NEW,
			help = L["Room between the window's edges and its text, on top of the skin's."],
			search = "padding, margin, inset, edge, room, tight, roomy, inner padding" },
	} },
	-- Compact, the smaller window, a tab of its own after Parts.
	{ page = PAGE, tab = L["Compact"], after = L["Parts"], tabIcon = "compact", section = L["Compact"], preview = buildPreview, controls = {
		{ kind = "toggle", key = "ui.compact", label = L["Compact window"], help = L["Only the header and the current step's goals."],
			search = "minimal, small, smaller window, simple, mini nav, compact mode" },
		{ kind = "toggle", key = "ui.compactParty", label = L["Party line in compact mode"], child = true, new = "0.4.5",
			disabled = function() return not ns.Get("ui.compact") end,
			help = L["In compact mode the party line stays under the step. Off, it shows only while your group holds the step."],
			search = "party, group, sync, wait, go on without them, compact mode, party line" },
		{ kind = "toggle", key = "ui.minimal", label = L["Super compact window"], new = "0.4.5",
			help = L["Only what to do now: the goal in front of you on a bar of its own, with While you're here and the notices as plain text by it; no tabs, step bar or progress bar. Polestar's star on the bar opens the window's menu; drag the bar to move it."],
			search = "super compact, minimal, mini, smallest, pill, one line, current step only, no tabs, no skip, hide step bar" },
		{ kind = "toggle", key = "ui.minimalPill", label = L["Pill bar"], child = true, new = "0.4.5",
			disabled = function() return not ns.Get("ui.minimal") end,
			help = L["In super compact the goal's bar is rounded into a pill; off, its corners are square."],
			search = "pill, capsule, rounded, bar, super compact, no window, no background, floating" },
		{ kind = "toggle", key = "ui.minimalDetailTip", label = L["Details on hover"], child = true, new = "0.4.5",
			disabled = function() return not ns.Get("ui.minimal") end,
			help = L["In super compact the dim line under the goal (the quest it starts or is for, where its item drops, its drop chance, the guide's note) moves into the goal's tooltip, so the bar holds the goal alone. Warnings stay on the bar."],
			search = "details, detail line, second line, sub line, subline, note, hover, tooltip, hide, clean, super compact" },
		{ kind = "order", key = "ui.minimalOrder", label = L["Order"], child = true, new = "0.4.5", wide = true,
			disabled = function() return not ns.Get("ui.minimal") end,
			help = L["What the super compact window shows over and under the goal, top to bottom. The goal stays put: drag a line or use its arrows to move it over or under the goal; its eye hides it or shows it again. A notice the guide waits on still shows. Growing upward puts everything over the goal, the lines under it mirrored."],
			items = {
				{ value = "otherTab", text = L["Other tab"],
					tip = L["Another of your open guides has a step close by, for example a profession tab's trainer in this town, a dungeon tab's pick-up, or a second leveling tab's quest giver. A click switches to it."] },
				{ value = "notice", text = L["Notices"],
					tip = L["One line over the step when something needs a word, for example: training is due, your bags are full, or you are looking ahead at another step. A notice the guide waits on (a quest that left your log) still shows when hidden."] },
				{ value = "goal", text = L["The goal"], fixed = true,
					tip = L["What to do now. It stays put: the other lines go over or under it."] },
				{ value = "here", text = L["While you're here"],
					tip = L["Things worth doing on the spot, for example a mob nearby that another quest needs, an item to loot on the way, or a timed quest's countdown."] },
				{ value = "journey", text = L["Journey"],
					tip = L["The way to the goal leg by leg, for example walk to the docks, take the boat, then fly to Ironforge, with the time and distance left."] },
			},
			search = "order, reorder, arrange, sort, move up, move down, drag, hide, show, eye, notice, goal, while you're here, journey, other tab, super compact" },
	} },
	{ page = PAGE, tab = L["Window"], section = L["Behaviour"], controls = {
		{ kind = "dropdown", key = "ui.combat", label = L["In combat"], help = L["What the window does while you fight."],
			search = "hide in combat, fade in combat, fighting, visibility",
			choices = { { value = "show", label = L["Keep visible"] }, { value = "fade", label = L["Fade out"] }, { value = "hide", label = L["Hide"] } },
			more = {
				{ kind = "slider", key = "guideWindow.combatAlpha", label = L["Combat opacity"], min = 0, max = 0.9, step = 0.05, format = percent, new = NEW,
					disabled = function() return ns.Get("ui.combat") ~= "fade" end,
					help = L["How far the window fades in a fight with In combat set to Fade out."],
					search = "combat, fade, fighting, opacity, alpha, transparency, combat fade" },
			} },
		-- "hidden in dungeons" names it whole, ahead of the heads-up card's Where it shows (show, hidden's opposite).
		{ kind = "dropdown", key = "ui.instance", label = L["In dungeons and battlegrounds"],
			help = L["What the window, its buttons and alerts do in dungeons, raids, battlegrounds and arenas. Guide window in the minimap button's menu, the key binding or /polestar opens it there until you leave."],
			search = "dungeon, raid, battleground, arena, instance, hide, pvp, healer, visibility, hidden in dungeons",
			choices = { { value = "show", label = L["Keep visible"] }, { value = "hide", label = L["Hide"] } } },
		{ kind = "toggle", key = "guideWindow.hideTaxi", label = L["Hide on flights"], new = NEW,
			help = L["The window hides on a flight path and comes back when you land."],
			search = "taxi, flight, flying, gryphon, wyvern, flight path, hide, visibility, while flying" },
		{ kind = "toggle", key = "ui.growUp", label = L["Grow upward"], help = L["Keep the bottom edge in place, so longer steps extend the window up."],
			search = "grow, upward, bottom, anchor, direction, growth, position",
			children = {
				{ kind = "toggle", key = "ui.barsBottom", label = L["Bars at bottom"],
					help = L["With Grow upward, put the tabs and the step bar at the bottom edge, next to where the window is pinned."],
					search = "bar, bottom, tabs, flip, header at bottom" },
			} },
		{ kind = "toggle", key = "guideWindow.stepAnim", label = L["Step slide"], new = NEW,
			help = L["The next person or step slides up into place as it fades in. Off: it is simply there."],
			search = "animation, transition, slide, fade, step change, motion",
			children = {
				{ kind = "slider", key = "guideWindow.animSpeed", label = L["Speed"], min = 0.5, max = 3, step = 0.1, format = times, new = NEW,
					help = L["How fast the step change and finished goals move: 2x takes half the time."],
					search = "animation speed, faster, slower, snappy, transition" },
			} },
		{ kind = "toggle", key = "guideWindow.foldAnim", label = L["Fold done goals"], new = NEW,
			help = L["A goal you finish shuts like a drawer into the done line. Off: it fades and goes."],
			search = "fold, collapse, animation, done goals, finished, motion" },
	} },
	-- The ways to show and hide Polestar without typing: UI/Launcher.lua's
	-- floating button and the minimap button (Maps/MinimapButton.lua; their
	-- references on the Buttons page), which hide everything Polestar shows
	-- (0.3.7: the arrow may stay), the game menu's button, and the lock on the
	-- arrow and buttons: next to when the window shows and where it sits.
	{ page = PAGE, tab = L["Window"], section = L["Show and hide"], controls = {
		{ kind = "toggle", key = "ui.launcher", label = L["Floating button"], move = "launcher",
			help = L["A small Polestar button you can put anywhere on the screen. Click to hide or show Polestar, right-click for a menu, drag to move it. It hides with the window in combat and in dungeons when those are set to Hide."],
			search = "launcher, floating icon, floating button, show, hide, toggle, open polestar, quick" },
		{ kind = "toggle", key = "maps.minimapButton", label = L["Minimap button"],
			help = L["A Polestar button on the edge of the minimap. Click to hide or show Polestar, right-click for a menu, drag to move it."],
			search = "minimap icon, minimap button, hide button, launcher" },
		{ kind = "toggle", key = "ui.gameMenuButton", label = L["Game menu button"],
			help = L["A Polestar button in the game menu (Esc) that opens the guide menu."],
			search = "game menu, escape, esc, main menu, button, open polestar, frames, theme" },
		{ kind = "toggle", label = L["Keep the arrow when hidden"],
			help = L["Hiding Polestar leaves the arrow, its travel button and its arrival sound. This character only."],
			search = "hide polestar, hidden, arrow only, keep arrow, minimap button, hide all",
			needs = function() return ns.SetHideKeepsArrow ~= nil end,
			get = function() return ns.HideKeepsArrow() end, set = function(on) ns.SetHideKeepsArrow(on) end },
		{ kind = "toggle", key = "ui.lockHud", label = L["Lock arrow and buttons"],
			help = L["Stops stray drags on the arrow, the action buttons and the flight and instance timers. Shift-drag still moves them."] },
		{ kind = "toggle", key = "ui.chatMessages", label = L["Chat messages"],
			help = L["Lines in chat about what Polestar did for you, such as \"Choose a reward to finish the turn-in\" or upgraded action buttons. Errors and command replies always show."],
			search = "chat, messages, quiet, silence, spam, print, chat lines, notices" },
	} },
	-- The window's lock and place; UI/Movers.lua adds Move frames, its grid and the reset of every frame's place.
	{ page = PAGE, tab = L["Window"], section = L["Position"], controls = {
		{ kind = "toggle", key = "ui.locked", label = L["Lock window"], help = L["Prevents moving and resizing."], search = "lock, move, drag, resize, unlock",
			wide = true },
		{ kind = "button", icon = "reset", button = L["Reset"], label = L["Reset position"], move = "guide", help = L["Put the guide window back in its corner."], wide = true,
			search = "reset position, corner, lost window, off screen, move", onClick = function() ns.Set("ui.pos", nil) end },
	} },

	{ page = PAGE, tab = L["Window"], section = L["Background"], controls = {
		{ kind = "slider", key = "guideWindow.bgOpacity", label = L["Background"], min = 0, max = 1, step = 0.05, format = percent, new = NEW, disabled = transparent,
			help = L["This window's own background opacity: how much of the world shows through. Its own colour is the swatch. Unset, both follow every Polestar window's."],
			search = "transparency, alpha, see through, translucent, background opacity, background colour",
			get = function() return tonumber(look("bgOpacity")) or Theme.GroundAlpha() end,
			set = function(v) ns.Set("guideWindow.bgOpacity", v) end,
			extras = {
				{ kind = "color", key = "guideWindow.bgColor", label = L["Background colour"], new = NEW, disabled = transparent,
					help = L["This window's own background colour. Unset, it follows every Polestar window's."],
					search = "background, ground, colour, color, tint, backdrop, fill",
					shown = function() return Theme.Color("bg") end, source = function() return L["Every window's"] end },
			} },
		{ kind = "slider", key = "ui.opacity", label = L["Whole window opacity"], min = 0.3, max = 1, step = 0.05, format = percent,
			help = L["The whole guide window, text included."],
			search = "transparency, alpha, see through, fade, window opacity" },
		{ kind = "slider", key = "guideWindow.idleAlpha", label = L["Opacity when not pointed at"], min = 0.1, max = 1, step = 0.05, format = percent, new = NEW, info = true,
			help = L["The window fades to this while the cursor is away from it, and comes back in full when you point at it. 100% keeps it as it is."],
			search = "fade, fade when away, mouseover, hover, mouse out, idle, out of the way, transparency, alpha, ghost, opacity when not hovered" },
		{ kind = "toggle", key = "guideWindow.border", label = L["Border"], new = NEW,
			help = L["The line around this window, while every window has one. Its colour and thickness, and whether windows have one, are on the Theme page."],
			search = "border, edge, outline, frame, line",
			more = {
				{ kind = "toggle", key = "guideWindow.rules", label = L["Dividers"], new = NEW,
					help = L["The thin lines between the tabs, the step bar and the window's sections."],
					search = "divider, dividers, hairline, separator, lines, rules" },
			} },
	} },

	-- Parts, top to bottom as the window stacks them.
	{ page = PAGE, tab = L["Parts"], section = L["Bars"], preview = buildPreview, controls = {
		{ kind = "toggle", key = "guideWindow.tabs", label = L["Tabs"], new = NEW,
			help = L["The tabs of the open guides above the step bar. Off: the step bar names the guide, and the guide menu switches guides."],
			search = "tabs, tab bar, header, strip, hide tabs, guides",
			children = {
				{ kind = "slider", key = "guideWindow.tabHeight", label = L["Tab height"], min = 0.7, max = 1.6, step = 0.05, format = percent, new = NEW,
					help = L["How tall the tab bar is."], search = "tab height, taller, shorter, header, size, tabs" },
			} },
		{ kind = "toggle", key = "guideWindow.otherTabNear", label = L["Other tab nearby"], new = "0.4.3",
			help = L["When another open tab's next step is close, a card above the step names that tab. Click it to switch."],
			search = "other tab, nearby, close, switch tab, tabs, alert, card" },
		{ kind = "dropdown", key = "guideWindow.tabStyle", label = L["Tab style"], new = "0.4.0", disabled = offKey("tabs"),
			help = L["How the tabs of the open guides show: a strip above the step bar, a menu on the guide's title, small tabs on the window's top edge, or a column down its left side. Default follows the layout."],
			search = "tab style, tabs, switcher, dropdown, edge tabs, side strip, vertical tabs, title menu, default",
			-- Default: nothing saved, so the layout's style shows (Atlas: down the
			-- left side) and follows the layout when it changes.
			get = function()
				local s = ns.GetStored("guideWindow.tabStyle")
				return s == nil and "default" or s
			end,
			set = function(v)
				ns.Set("guideWindow.tabStyle", v ~= "default" and v or nil)
			end,
			choices = function()
				local names = {
					underline = L["Above the step bar"], switcher = L["Title menu"],
					edge = L["On the top edge"], strip = L["Down the left side"],
				}
				local def = ns.GetDefault("guideWindow.tabStyle")
				local d = names[def]
				-- The default's own style is Default: picked by name it would save
				-- nothing (ns.Set keeps no default) and read back as Default.
				local list = { { value = "default", label = d and string.format(L["Default (%s)"], d) or L["Default"] } }
				for _, v in ipairs({ "underline", "switcher", "edge", "strip" }) do
					if v ~= def then list[#list + 1] = { value = v, label = names[v] } end
				end
				return list
			end },
		{ kind = "slider", key = "guideWindow.navHeight", label = L["Step bar height"], min = 0.7, max = 1.6, step = 0.05, format = percent, new = NEW,
			help = L["How tall the bar with the step number, Skip and the menu is."], search = "bar height, header, navigator, taller, shorter, size, step bar height" },
		textSize("barTextSize", L["Bar text"], L["The tabs, the step number, the guide's title, Skip and the percent."],
			"tabs, step number, counter, bar, header, percent, navigator, bar text size"),
		{ kind = "toggle", key = "guideWindow.stepCount", label = L["Step number"], new = NEW,
			help = L["The step number with its previous and next arrows."], search = "step number, counter, arrows, previous, next, 8 / 29",
			more = {
				{ kind = "toggle", key = "guideWindow.guideTitle", label = L["Guide title"], new = NEW,
					help = L["The guide's name in the step bar, shown when no tab names it."], search = "title, guide name, zone, header" },
			} },
		{ kind = "toggle", key = "guideWindow.skipButton", label = L["Skip"], new = NEW,
			help = L["Skip in the step bar. The guide menu still skips a step."], search = "skip, button, hide skip, skip button" },
		{ kind = "toggle", key = "guideWindow.reportButton", label = L["Report"], new = NEW,
			help = L["The bug button that reports a problem with the step. The guide menu still has it."], search = "bug, report, problem, button, report button" },
		{ kind = "toggle", key = "guideWindow.allStepsButton", label = L["All steps"], new = NEW,
			help = L["A button in the step bar that opens every step of the guide in one list. Off, the guide menu has it; the step number opens it too."],
			search = "all steps, browse, step list, list, every step, button" },
		-- The header's other actions: on, a button in the header; off, a row
		-- in the guide menu.
		{ kind = "toggle", key = "guideWindow.lookupButton", label = L["Lookup"], new = HEADER_NEW,
			help = L["The search button in the step bar. Off, the guide menu has it."], search = "lookup, search, button, header, menu" },
		W.Ref("toggle", "nav.nearbyButton", { label = L["Nearby services"], new = HEADER_NEW,
			help = L["The Nearby services button in the step bar. Off, the guide menu has it."] }),
		{ kind = "toggle", key = "guideWindow.settingsButton", label = L["Settings"], new = HEADER_NEW,
			help = L["A Settings button in the step bar. Off, the guide menu has it."], search = "settings, options, gear, button, header, menu" },
		{ kind = "toggle", key = "guideWindow.quickSettingsButton", label = L["Quick settings"], new = HEADER_NEW,
			help = L["A Quick settings button in the step bar. Off, the guide menu has it."], search = "quick settings, sliders, button, header, menu" },
		{ kind = "toggle", key = "guideWindow.handInButton", label = L["Hand in finished quests"], new = HEADER_NEW,
			help = L["A Hand in button in the step bar. Off, the guide menu has it."], search = "hand in, turn in, finished quests, button, header, menu" },
		{ kind = "toggle", key = "guideWindow.chooseGuideButton", label = L["Choose guide"], new = HEADER_NEW,
			help = L["A Choose guide button in the step bar. Off, the guide menu has it."], search = "choose guide, guide picker, button, header, menu" },
	} },
	-- The step card, split along its parent rows: its text, its spacing, the target bar.
	{ page = PAGE, tab = L["Parts"], section = L["Step text"], controls = {
		{ kind = "toggle", key = "ui.wholeStep", label = L["Show the whole step"],
			help = L["Every goal of the step at once, finished ones kept, instead of one person at a time with the others on one line each."],
			search = "whole step, every goal, all goals, one person at a time, hub, expand" },
		{ kind = "toggle", key = "ui.goalDropChance", label = L["Drop chance on goals"],
			help = L["A goal to collect a quest item says how often the item drops, on the line under it: \"Found all over this area: 39 spots · drops 20%\"."],
			search = "drop chance, drop rate, loot chance, percent, collect, quest item" },
		{ kind = "toggle", key = "guideWindow.foldDone", label = L["Fold finished goals"], new = "0.4.4",
			-- Only a layout that keeps finished goals in place (its defaults name it) offers it.
			disabled = function()
				local T = ns.Theme
				local id = T and T.LayoutId and T.LayoutId()
				local info = id and T.LayoutInfo and T.LayoutInfo(id)
				return not (info and info.defaults and info.defaults["guideWindow.foldDone"] ~= nil)
			end,
			offWhy = L["Polestar's layout always folds finished goals into one line. Pick a layout that keeps them, such as Atlas, under Essentials > Layout."],
			help = L["Finished goals fold into one \"N done\" line, as in compact mode, instead of staying in place."],
			search = "fold, done goals, finished goals, completed objectives, compact, collapse, hide done, atlas" },
		{ kind = "slider", key = "guideWindow.lastSteps", label = L["Steps before"], min = 0, max = 5, step = 1, format = "%d", new = NEW,
			help = L["How many of the steps before this one show over it, one dimmed line each, done or skipped; 0 turns them off. Click one to go back to it."],
			search = "steps before, last step, previous steps, step before, done steps, history, back" },
		textSize("titleSize", L["Name size"], L["The name of the person to talk to now, or the step's place, at the top of the card."],
			"title, step title, name, header, npc name, person"),
		textSize("goalSize", L["Goal size"], L["The goal lines of the step and of While you're here."], "goal, goals, objectives, step text, lines, text size"),
		textSize("detailSize", L["Details"], L["The lines under a goal, where the person is, the summary lines and Then:."],
			"details, secondary, subline, small text, where, then"),
		{ kind = "slider", key = "guideWindow.glyphSize", label = L["Glyphs"], min = 0.6, max = 2, step = 0.05, format = percent, new = NEW,
			help = L["The icons before the person and each goal: talk, kill, collect, the check of a goal done."],
			search = "icon, icons, glyph, glyphs, symbol, bigger, smaller, size, goal glyphs" },
		{ kind = "slider", key = "guideWindow.checkSize", label = L["Tick boxes"], min = 0.6, max = 1.8, step = 0.05, format = percent, new = NEW,
			help = L["The tick box at the right of each goal."],
			search = "tick, checkbox, check box, box, bigger, smaller, size" },
		{ kind = "toggle", key = "guideWindow.leftOut", label = L["Skipped quests line"], new = "0.4.1",
			help = L["A dim line where the guide passes over quests: open it to see each one and why, with a way to bring it back. Grind steps say what else is worth doing, and a line offers to clean up quests that aren't part of your route."],
			search = "left out, skipped quests, hidden quests, missing quests, why, grind, clean up, explain" },
	} },
	{ page = PAGE, tab = L["Parts"], section = L["Step spacing"], controls = {
		{ kind = "slider", key = "guideWindow.rowSpacing", label = L["Goal spacing"], min = 0, max = 12, step = 1, format = px, new = NEW,
			help = L["Extra room above and below each goal."],
			search = "row spacing, goal spacing, gap, room, padding, airy, dense, cramped" },
		{ kind = "slider", key = "guideWindow.lineSpacing", label = L["Line spacing"], min = 0, max = 8, step = 1, format = px, new = NEW,
			help = L["Extra room between the wrapped lines of a goal, its details and the tip."],
			search = "line spacing, line height, leading, room, airy, dense, cramped" },
	} },
	{ page = PAGE, tab = L["Parts"], section = L["Target bar"], controls = {
		{ kind = "toggle", key = "guideWindow.targetBar", label = L["Target bar"], new = NEW,
			help = L["The bar at the left edge of the goal or person the arrow points to."],
			search = "accent bar, marker, current goal, highlight, selection, target",
			children = {
				{ kind = "slider", key = "guideWindow.targetBarWidth", label = L["Width"], min = 1, max = 6, step = 1, format = px, new = NEW,
					help = L["The bar at the left edge of the goal or person the arrow points to: its width."],
					search = "accent bar, marker, current goal, highlight, selection, target, target bar, bar width, thicker, thinner" },
				{ kind = "color", key = "guideWindow.targetBarColor", label = L["Colour"], new = NEW,
					help = L["Its own colour; unset, the accent."],
					search = "target bar colour, accent bar colour, marker colour, highlight colour", shown = accentNow, source = accentSource },
			} },
	} },
	-- Below the goals: the tip, Up next (with the journey under the step), the progress bar and the pace line.
	{ page = PAGE, tab = L["Parts"], section = L["Step tips"], controls = {
		{ kind = "toggle", key = "ui.showNotes", label = L["Step tips"], help = L["The author's tip under the goals, one line until clicked."],
			search = "tips, notes, author, hint, step tips",
			children = {
				{ kind = "slider", key = "guideWindow.noteSize", label = L["Tip size"], min = 0.7, max = 1.8, step = 0.05, format = percent, new = NEW,
					help = L["The author's tip under the goals, one line until clicked: its text size."],
					search = "tip, tips, note, notes, author" .. TEXT_SEARCH },
				{ kind = "toggle", key = "ui.notesOpen", label = L["Expand step tips"], help = L["Start each step with its tip in full instead of one line."],
					search = "tips, expand, open, full, one line" },
			} },
	} },
	{ page = PAGE, tab = L["Parts"], section = L["Up next"], controls = {
		{ kind = "slider", key = "ui.upcoming", label = L["Up next"], min = 0, max = 6, step = 1, format = "%d",
			help = L["How many steps the Up next list holds; 0 turns it off."], search = "up next, upcoming, later steps, list, preview, upcoming steps",
			more = {
				{ kind = "toggle", key = "ui.upcomingOpen", label = L["Expand Up next"], help = L["Start with the upcoming steps listed instead of collapsed."],
					search = "up next, upcoming, expand, collapsed, listed" },
			} },
		textSize("upSize", L["Up next size"], L["Up next and Along the way: their rows and their headers; the rows grow with the text."],
			"up next, upcoming, along the way, later steps, list, rows"),
		{ kind = "dropdown", key = "guideWindow.journeyStyle", label = L["Journey style"], new = "0.4.0",
			-- Only a layout that draws the others (its defaults name one) offers them.
			disabled = function()
				local T = ns.Theme
				local id = T and T.LayoutId and T.LayoutId()
				local info = id and T.LayoutInfo and T.LayoutInfo(id)
				return not (info and info.defaults and info.defaults["guideWindow.journeyStyle"])
			end,
			offWhy = L["Polestar's layout draws the Journey under the step. Pick a layout with more Journey styles, such as Atlas, under Essentials > Layout."],
			help = L["Where the travel route shows while you travel: under the step, in a card under the window, folded to the leg you are on, as nodes on the timeline, or as chips in the window's foot."],
			search = "journey, travel, route, legs, flight, boat, folded, chips, timeline, under the window",
			choices = {
				{ value = "inside", label = L["Under the step"] },
				{ value = "joined", label = L["Under the window"] },
				{ value = "folded", label = L["Under the window, folded"] },
				{ value = "rail", label = L["On the timeline"] },
				{ value = "foot", label = L["In the foot"] },
			} },
	} },
	-- The panels and cards round the step (Default's panels, Atlas's cards),
	-- each with its switch, and where Atlas stands its cards.
	{ page = PAGE, tab = L["Parts"], section = L["Panels & cards"], controls = {
		{ kind = "toggle", key = "guideWindow.whileHere", label = L["While you're here"], new = "0.4.5",
			help = L["The quests close by you can do on the way, in the window (Atlas: their card). Off, they still show on the arrow and the map."],
			search = "while you're here, suggestions, nearby quests, dynamic questing, card, panel, hide while you're here, popups" },
		{ kind = "toggle", key = "guideWindow.optional", label = L["Optional"], new = "0.4.5",
			-- Only a layout that takes them onto a card of their own (its defaults name it) offers it.
			disabled = function()
				local T = ns.Theme
				local id = T and T.LayoutId and T.LayoutId()
				local info = id and T.LayoutInfo and T.LayoutInfo(id)
				return not (info and info.defaults and info.defaults["guideWindow.optional"] ~= nil)
			end,
			offWhy = L["Polestar's layout shows optional goals in the step. Pick a layout with cards, such as Atlas, under Essentials > Layout."],
			help = L["The step's optional goals on a card of their own (Atlas). Off, they stay in the step's rows."],
			search = "optional, optional goals, bonus, card, hide optional, popups" },
		{ kind = "toggle", key = "guideWindow.alongTheWay", label = L["Along the way"], new = "0.4.5",
			help = L["Quests of later steps you can pick up or hand in on your way, under the step (Atlas: their card)."],
			search = "along the way, on the way, later steps, pick up, hand in, card, hide along the way, popups" },
		{ kind = "toggle", key = "guideWindow.party", label = L["Party"], new = "0.4.5",
			help = L["Your group's progress on the step's quests, under the step (Atlas: their card)."],
			search = "party, group, party progress, members, card, hide party, popups" },
		{ kind = "dropdown", key = "guideWindow.cardsPlace", label = L["Cards"], new = "0.4.5",
			-- Only a layout that stacks cards round the window (its defaults name it) offers it.
			disabled = function()
				local T = ns.Theme
				local id = T and T.LayoutId and T.LayoutId()
				local info = id and T.LayoutInfo and T.LayoutInfo(id)
				return not (info and info.defaults and info.defaults["guideWindow.cardsPlace"])
			end,
			offWhy = L["Polestar's layout keeps its notices on the window. Pick a layout with cards, such as Atlas, under Essentials > Layout."],
			help = L["Where the cards round the window stand (Optional, While you're here, Along the way, notices): above the window or below it."],
			search = "cards, popups, notices, optional, while you're here, along the way, above, below, under the window",
			choices = {
				{ value = "above", label = L["Above the window"] },
				{ value = "below", label = L["Below the window"] },
			} },
	} },
	-- The Still to do rows over Along the way (#3303).
	{ page = PAGE, tab = L["Parts"], section = L["Still to do"], controls = {
		{ kind = "toggle", key = "guideWindow.stillToDo", label = L["Still to do"], new = "0.4.3",
			help = L["Rows under the step for quests you still have to finish or hand in off the route: ones a guide update left behind you, and finished quests no guide ahead takes in. Off, the guide window's menu still lists the finished ones under Hand in finished quests."],
			search = "still to do, finished quests, carried, hand in elsewhere, behind, left behind, hide still to do, along the way" },
	} },
	-- The off-route line and the finished quests' row (#4112).
	{ page = PAGE, tab = L["Parts"], section = L["Quest log notices"], controls = {
		{ kind = "toggle", key = "guideWindow.questLogNotices", label = L["Quest log notices"], new = "0.4.4",
			help = L["The lines about your quest log: quests that aren't part of your route, on the step and when a guide is complete, and finished quests no guide ahead takes in. Off, the guide window's menu still has Clean up quest log and Hand in finished quests."],
			search = "quest log notices, quest log, clean up, cleanup, aren't part of your route, off route, finished quests, carried, hand in elsewhere, hide notices",
			children = {
				{ kind = "toggle", key = "guideWindow.offRouteDungeons", label = L["Count dungeon quests"], new = "0.4.4",
					help = L["Dungeon quests, and the quests that lead to them, count among the quests that aren't part of your route. Off, they are left out of that line and its list: kept for a later run."],
					search = "dungeon quests, dungeons, off route, aren't part of your route, ignore dungeon quests, clean up, keep" },
			} },
	} },
	{ page = PAGE, tab = L["Parts"], section = L["Progress & pace"], controls = {
		{ kind = "toggle", key = "guideWindow.progress", label = L["Progress bar"], new = NEW,
			help = L["The guide's progress at the bottom of the window."], search = "progress, bar, percent, footer, completion",
			children = {
				{ kind = "slider", key = "guideWindow.progressHeight", label = L["Thickness"], min = 1, max = 12, step = 1, format = px, new = NEW,
					help = L["The guide's progress at the bottom of the window: its thickness. The game's looks keep their own bar."],
					search = "progress, progress bar, bar, footer, completion, thickness, height, thicker, thinner, progress line", disabled = gameBar, offWhy = gameBarWhy },
				{ kind = "color", key = "guideWindow.progressColor", label = L["Colour"], new = NEW,
					help = L["Its own colour; unset, the accent."],
					search = "progress colour, fill colour, bar colour", shown = accentNow, source = accentSource, disabled = gameBar, offWhy = gameBarWhy },
				{ kind = "toggle", key = "guideWindow.progressPct", label = L["Percent"], new = NEW,
					help = L["The percent beside the progress bar."], search = "percent, number, percentage", disabled = gameBar, offWhy = gameBarWhy },
			} },
		{ kind = "toggle", key = "guideWindow.xpLine", label = L["XP line"], new = "0.4.3",
			help = L["The line under the steps: XP per hour, time to level and your pace. Boosted Rest keeps its own line."],
			search = "xp line, xp per hour, xp/h, experience, time to level, hide xp" },
		{ kind = "toggle", key = "guideWindow.pace", label = L["Pace line"], new = "0.4.1",
			help = L["The line above the progress bar: on pace for a level by a step, or how far behind the route you are."],
			search = "pace, on pace, behind, level by step, xp line, progress text, hide pace" },
	} },
}

-- The Compact tab: each mode's switch (ui.compact; ui.minimal, where the
-- window has super compact) in its section's header, the rows under it
-- greyed while it is off. Super compact's rows (ui.minimal and the ones
-- after it) a section of their own.
local function switchFirst(spec)
	local rows = spec.controls
	spec.toggle = table.remove(rows, 1)
	for _, c in ipairs(rows) do c.child = nil end
end
for i, spec in ipairs(SPECS) do
	if spec.tab == L["Compact"] and spec.section == L["Compact"] then
		local rows = spec.controls
		for j, c in ipairs(rows) do
			if c.key == "ui.minimal" then
				local moved = {}
				for k = j, #rows do moved[#moved + 1] = rows[k] end
				for k = #rows, j, -1 do rows[k] = nil end
				local super = { page = PAGE, tab = L["Compact"], section = L["Super compact"], controls = moved }
				switchFirst(super)
				table.insert(SPECS, i + 1, super)
				break
			end
		end
		switchFirst(spec)
		break
	end
end

---------------------------------------------------------------------------
-- Essentials (the page's lead tab), the window from the outside in: its
-- layout (Polestar's own, Default, or an installed one such as Atlas, as
-- picture cards) and under it its mode (full, compact, super compact where
-- the window has it); the saved setups, with Save this setup; then the
-- settings players change most, each a reference to its row on Window. The
-- look is Theme's.
---------------------------------------------------------------------------

local O = UI.Options
if O and O.PresetCards and O.Ref then
	local R = O.Ref
	-- The guide window itself on a card: a copy drawn with layout `layout`
	-- (false: Polestar's own, nil: the one in use, an id: that layout's
	-- hooks, GF.Copy's opts.layout) and fed SAMPLE, under `with`; its width
	-- fills the card, a short window sits in its middle, a tall one is cut at
	-- the foot. A copy is made once per card. below: the copy starts at least
	-- that far down (a stage tag over the picture's top-left corner).
	local function drawCopy(art, layout, with, below)
		local cw, ch = art:GetWidth(), art:GetHeight()
		if not (cw and cw > 0) then cw = W.CARD_W - 2 end
		if not (ch and ch > 0) then ch = W.CARD_ART end
		if not art.psSky then
			art.psSky = Theme.Band(art, "BACKGROUND", -6)
			art.psSky:SetAllPoints(art)
		end
		if art.psLabel then art.psLabel:Hide() end
		local G = art.psCopy
		if not G then
			G = UI.GuideFrame.Copy(art, SAMPLE, { layout = layout })
			art.psCopy = G
		end
		O.WithSettings(with, G.Draw)
		local F = G.frame
		local w, h = F:GetWidth(), F:GetHeight()
		if not (w and w > 0) then w = 340 end
		local k = max(0.05, (cw - 12) / w)
		local top = 8
		if h and h > 0 and h * k < ch - 16 then top = (ch - h * k) / 2 end
		top = max(top, below or 0)
		F:SetScale(k)
		F:ClearAllPoints()
		F:SetPoint("TOPLEFT", art, "TOPLEFT", (cw / k - w) / 2, -top / k)
		F:Show()
	end
	-- A card that names what it would show: a layout whose addon is not
	-- loaded yet (drawing the card never loads it; picking it does, and the
	-- card draws again).
	local function drawName(art, text)
		if not art.psLabel then
			art.psLabel = W.Text(art, "title", "textDim")
			art.psLabel:SetPoint("CENTER", art, "CENTER", 0, 0)
		end
		art.psLabel:SetText(text)
		art.psLabel:Show()
		if art.psCopy then art.psCopy.frame:Hide() end
	end
	-- What the player keeps at its default and the layout in use gives its
	-- own default for: Polestar's own value, so Default's card shows
	-- Polestar's layout as it is without that layout.
	local function ownDefaults(with)
		local id = Theme.LayoutId and Theme.LayoutId()
		local info = id and Theme.LayoutInfo and Theme.LayoutInfo(id)
		for k in pairs(info and info.defaults or {}) do
			if with[k] == nil and O.Same(ns.Get(k), ns.GetDefault(k)) then with[k] = ns.GetBaseDefault(k) end
		end
		return with
	end
	-- A layout's card: Default is Polestar's own layout, whatever the layout
	-- in use; a layout's (Theme.LayoutPresets, the layout's own spec.preset)
	-- is drawn with its hooks and, where the player keeps the default in use,
	-- the layout's own defaults, its preset's values over them.
	local function drawLayoutCard(art, p, values)
		local with = {}
		for k, v in pairs(values or {}) do with[k] = v end
		if not p.layout then return drawCopy(art, false, ownDefaults(with)) end
		local info = Theme.LayoutInfo and Theme.LayoutInfo(p.layout)
		if not info then return drawName(art, p.label) end
		for k, v in pairs(info.defaults or {}) do
			if O.Same(ns.Get(k), ns.GetDefault(k)) then with[k] = v end
		end
		for k, v in pairs(info.preset and info.preset.set or {}) do with[k] = v end
		drawCopy(art, p.layout, with)
	end
	-- A mode's card: the window in the layout in use, in that mode; a stage tag's card (Super compact's Alpha) has its
	-- copy start under the tag.
	local function drawModeCard(art, p, values) drawCopy(art, nil, values or {}, p and p.tag and 26 or nil) end
	-- A saved setup's card: the window in the layout it was saved with, its values.
	local function drawSetupCard(art, _, values)
		local id = values and values["ui.layout"]
		if id and not (Theme.LayoutInfo and Theme.LayoutInfo(id)) then id = false end
		drawCopy(art, id or false, values or {})
	end
	local LAYOUTS = {
		{ value = "standard", label = L["Default"], set = {}, draw = drawLayoutCard,
			help = L["Polestar's own layout: the step, its parts and Up next in one window."] },
	}
	local MODES = {
		{ value = "full", label = L["Full"], set = {}, draw = drawModeCard,
			help = L["The whole window: the tabs, the step bar, the step and its parts, Up next and the progress bar."] },
		{ value = "compact", label = L["Compact"], set = { ["ui.compact"] = true }, draw = drawModeCard,
			help = L["Only the header and the current step's goals."] },
	}
	-- Super compact, while the window has that mode: its ui.minimal switch, on the Compact tab.
	local function hasRow(key)
		for _, spec in ipairs(SPECS) do
			if spec.toggle and spec.toggle.key == key then return true end
			for _, c in ipairs(spec.controls or {}) do
				if c.key == key then return true end
			end
		end
		return false
	end
	-- Super compact is still in alpha: its card carries the Alpha tag.
	if hasRow("ui.minimal") then
		MODES[#MODES + 1] = { value = "minimal", label = L["Super compact"], set = { ["ui.minimal"] = true }, draw = drawModeCard,
			tag = L["Alpha"], tagTip = L["Alpha: super compact is new and may still change."],
			help = L["Only what to do now: the step's goals and While you're here, in one slim bar with no tabs, step bar or progress bar. The gear opens the window's menu; drag the window anywhere to move it."] }
	end
	local ESSENTIALS = L["Essentials"]
	local list = {
		{ page = PAGE, tab = ESSENTIALS, lead = true, section = L["Layout"], preview = buildPreview,
			controls = {
				O.PresetCards({ label = L["Layout"], presets = LAYOUTS, layouts = { draw = drawLayoutCard }, snapshots = false,
					help = L["How the window is put together. Your mode, skin and settings stay as they are; a layout you leave gives the window back as it was."] }),
				O.PresetCards({ label = L["Mode"], presets = MODES,
					help = L["How much of the window shows, in any layout. Right-click goes back to Full."],
					search = "mode, full, compact, super compact, minimal, smaller window, smallest, one line" }),
			} },
		{ page = PAGE, tab = ESSENTIALS, section = L["Saved setups"], controls = { O.SetupCards({ draw = drawSetupCard }) } },
		{ page = PAGE, tab = ESSENTIALS, section = L["Window"], jump = { tab = L["Window"], section = L["Window"] },
			controls = { R("slider", "ui.scale"), R("slider", "ui.width"), R("slider", "ui.guideTextSize"), R("slider", "guideWindow.bgOpacity"),
				R("dropdown", "ui.combat"), R("dropdown", "ui.instance") } },
	}
	for _, spec in ipairs(list) do SPECS[#SPECS + 1] = spec end
	-- Atlas, right after Essentials and only while Atlas is the layout: the
	-- settings only it (or a layout like it) offers, each a reference to its
	-- row on Parts.
	local function atlasOn()
		local T = ns.Theme
		return T and T.LayoutId and T.LayoutId() == "atlas" or false
	end
	local ATLAS = L["Atlas"]
	SPECS[#SPECS + 1] = { page = PAGE, tab = ATLAS, after = ESSENTIALS, tabIcon = "layers", section = L["Cards"], shown = atlasOn, preview = buildPreview,
		jump = { tab = L["Parts"], section = L["Panels & cards"] },
		controls = { R("dropdown", "guideWindow.cardsPlace"), R("toggle", "guideWindow.optional"), R("toggle", "guideWindow.whileHere"),
			R("toggle", "guideWindow.alongTheWay"), R("toggle", "guideWindow.party") } }
	SPECS[#SPECS + 1] = { page = PAGE, tab = ATLAS, section = L["Step & journey"], shown = atlasOn,
		controls = { R("toggle", "guideWindow.foldDone"), R("slider", "guideWindow.lastSteps"), R("dropdown", "guideWindow.journeyStyle"),
			R("dropdown", "guideWindow.tabStyle") } }
end

for _, spec in ipairs(SPECS) do
	local ok, err = ns.RegisterOptions(spec)
	if not ok and geterrorhandler then geterrorhandler()(err) end
end
