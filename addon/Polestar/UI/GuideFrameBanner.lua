-- The guide window's banner: the notices above the step, and the wheel and
-- overview over the step number (UI/GuideFrame.lua).

local ADDON, ns = ...
-- "Say when I've outlevelled a guide" (Options, Guide > Automation > Guides,
-- #3585): the "outlevel" notice, on unless the player turned it off.
ns.RegisterDefaults("ui", { outlevelNotice = true })
ns.UI.GuideFrame.Part(function(GF)
	local UI, Theme, L, floor = ns.UI, ns.Theme, ns.L, math.floor
	local Engine = GF.Engine

	-- The window's parts and sizes, handed over by the core (GF.Bind).
	local F, banner
	local PAD
	GF.Bind(function(p, m)
		F, banner = p.F, p.banner
		PAD = m.PAD
	end)

	---------------------------------------------------------------------------
	-- Banners: a guide of the other faction, whose it is (Engine.OtherFaction,
	-- never dismissed, after the way back from a trip); the tab the player just closed, with its Reopen (for
	-- GF.CLOSED_SECONDS, shown even with no tab left); "Continue automatically"
	-- moving on from a finished leveling guide (for SKIPPED_SECONDS); the group
	-- quest the live step waits on
	-- (`when group`: Skip it, the default, or Do it with a group; it cannot be
	-- dismissed; after Skip it, its undo for SKIPPED_SECONDS); the dungeon it
	-- waits on ("Dungeons in my route": Ask me; Run
	-- it or Skip it, never dismissed); the step the player just skipped, with
	-- its undo; why the guide just moved past a quest (while that step's guide
	-- and next step are on screen); the step on screen when it is not the live
	-- one (skipped: unskip it; looked at with ‹ ›: back to the live step); at a
	-- chosen dungeon's run, until inside, "No group? Skip it"; then the
	-- out-levelled offer
	-- (while its guide is active), then the training reminder, the riding one,
	-- then a Class guide that just opened (QoL/ClassQuests.lua), then a flight
	-- map to open once where Polestar doesn't know the flight paths yet (#1795),
	-- then the bags nearly full while the step collects (QoL/Space.lua: delete
	-- the cheapest junk, two clicks), then gear worth wearing from loot or a
	-- merchant (QoL/Wear.lua: Wear it, Not this one), last a newer Polestar or an old
	-- build (UI/UpdateCard.lua: Update; shown with no guide open too). Taking
	-- or dismissing one lets the next through.
	---------------------------------------------------------------------------

	local SKIPPED_SECONDS = 20 -- how long the "Skipped …" notices stay
	local notices = { closedTab = nil, questSkip = nil, groupSkip = nil, stepSkip = nil, skipped = nil, away = nil, outlevel = nil, train = nil, riding = nil, classQuest = nil, taxiMap = nil }
	GF.notices = notices

	-- The step on screen when it is not the live step: { guideId, index, live,
	-- skipped }, or nil. Dismissed per step (notices.away holds the key). A
	-- skipped step that holds nothing for the character (the view's `why`:
	-- passed because its condition failed, its quest not in the log) is not
	-- offered back: unskipped, it would still hold nothing (#2847). The card
	-- says why; the banner offers the way back to the live step. One the
	-- route passed whose condition holds now (the view's `passedHeld`, #4158)
	-- says so, with its Unskip.
	local function awayNotice(E, g)
		local view = GF.View()
		if not (E.GetLiveStep and view and g) then return nil end
		local index, live = E.GetStepIndex(), E.GetLiveStep()
		if not index or index ~= view.index or index == live then return nil end
		local skipped = view.skipped and not view.why
		if not skipped and not live then return nil end
		local a = { guideId = g.id, index = index, live = live, skipped = skipped and true or false, passed = skipped and view.passedHeld and view.passed or nil }
		if notices.away == g.id .. ":" .. index then return nil end
		return a
	end

	local function navTrip()
		local nav = ns.Nav
		return nav and nav.Trip and nav.Trip() or nil
	end

	-- The arrow on a point the player picked (a Shift- or Alt-click on the
	-- world map or the minimap, /way: Journey.PlanTo marks it `mine`) that is
	-- no trip: { label } (its place, "Stranglethorn Vale 41, 11"), said as a
	-- trip is, with Back to the guide (#3843); else nil.
	local function ownPoint()
		local nav = ns.Nav
		if not (nav and nav.IsOverride and nav.IsOverride()) or navTrip() then return nil end
		local t = nav.GetTarget()
		return t and t.mine and { label = t.label } or nil
	end

	-- The flight map notice (#1795, #2189): on a continent where no flight map has opened yet for this character,
	-- Polestar can't tell the flight paths it has from those it lacks (Nav.GetTaxiSeen), so the route flies from and to
	-- the ones it may have at a cost (Nav.TaxiMaybe), and players read the flight masters they had as ones to learn.
	-- Once the route flies from, through or to one of those on the player's continent (a flight the player skips was
	-- the route's own first, so the notice is up by then), the banner asks them to open any flight master's map there
	-- once: until a flight map opens there, or for good once closed there (flags.taxiMapAsked[continent]).
	-- notices.taxiMap holds the continent; elsewhere the notice waits.
	local function playerContinent()
		local C = ns.Compat
		return C and C.GetPlayerWorldPosition and C.GetPlayerWorldPosition() or nil
	end

	-- The player's continent when route `legs` fly from, through or to a flight master there the character may have,
	-- and the notice was not closed there; else nil.
	local function maybeFlightHere(legs)
		local N, pc = ns.Nav, playerContinent()
		if pc == nil or type(legs) ~= "table" or not (N and N.TaxiMaybe) then return nil end
		local asked = ns.CharState().flags.taxiMapAsked
		if asked and asked[pc] then return nil end
		for _, leg in ipairs(legs) do
			if leg.kind == "fly" and type(leg.stops) == "table" then
				for _, s in ipairs(leg.stops) do
					if s.c == pc and N.TaxiMaybe(s.id) then return pc end
				end
			end
		end
		return nil
	end

	-- The continent the flight map notice stands for, while the player is there and no flight map has opened there;
	-- else nil.
	local function taxiMapNotice()
		local c = notices.taxiMap
		if c == nil or c ~= playerContinent() then return nil end
		local N = ns.Nav
		local seen = N and N.GetTaxiSeen and N.GetTaxiSeen()
		local asked = ns.CharState().flags.taxiMapAsked
		if (seen and seen[c]) or (asked and asked[c]) then return nil end
		return c
	end

	-- The notice the banner shows now, if any. A copy shows none: what they
	-- say comes from the session (a trip, a tab closed, the bags, an update),
	-- not from its content.
	local function bannerNotice()
		if not GF.live then return nil end
		local view = GF.View()
		local E = Engine()
		local g = E and E.GetGuide and E.GetGuide()
		-- Following a party member (Party.Follow): the one notice, the guide being theirs.
		local P = ns.Party
		local fw = P and P.Following and P.Following()
		if fw then return "following", { name = fw.name, step = view and view.index, note = fw.note, help = fw.help } end
		-- On the way to a nearby service, a dungeon or a trainer (Nav.StartTrip),
		-- or to a point of the player's own: the way back first.
		local t = navTrip()
		if t then return "trip", t end
		local own = ownPoint()
		if own then return "own", own end
		-- A guide of the other faction (an import, an old saved tab): whose it
		-- is, for as long as it is open; never dismissed (#2462).
		local side = g ~= nil and E.OtherFaction and E.OtherFaction(g.id)
		if side then return "faction", side end
		-- The tab just closed, until it is open again.
		local ct = notices.closedTab
		if ct and not (E and E.TabIds and E.TabIds()[ct.guideId]) then return "closedTab", ct end
		if notices.questSkip then return "questSkip", notices.questSkip end
		-- A group quest just skipped at its banner, while that answer stands.
		local gs = notices.groupSkip
		if gs and ns.CharState().groupQuests[gs.quest] == "skip" then return "groupSkip", gs end
		-- "Continue automatically" moved on from a finished leveling guide.
		local c = notices.continued
		if c and g ~= nil and g.id == c.to then return "continued", c end
		-- A quest the route had passed left the log: the guide holds and asks.
		local lq, ltitle
		if E and E.LostQuestion then lq, ltitle = E.LostQuestion() end
		if lq then return "lost", { quest = lq, title = ltitle } end
		-- An escort left to the player asks the same way, in its own words (Engine.EscortNote, #3439).
		local gq, gtitle, ginfo
		if E and E.GroupQuestion then gq, gtitle, ginfo = E.GroupQuestion() end
		if gq then return "group", { quest = gq, title = gtitle, escort = ginfo and ginfo.escort or nil, note = ginfo and ginfo.text or nil } end
		-- A dungeon in the route not answered yet (Engine.DungeonQuestion): the guide waits and asks.
		-- None of the dungeon notices while dungeons in the route are held back (ns.dungeonRoute).
		local dq = ns.dungeonRoute and E and E.DungeonQuestion and E.DungeonQuestion()
		if dq then return "dungeon", dq end
		-- Its step still the one skipped: Free mode's next plan may put another quest at that number.
		local k = notices.stepSkip
		local kstep = k and g ~= nil and g.id == k.guideId and g.steps and g.steps[k.step]
		if kstep and kstep.title == k.title and (not view or view.index ~= k.step) then return "stepSkip", k end
		local s = notices.skipped
		if s and g ~= nil and g.id == s.guideId and E.GetStepIndex() == s.to then return "skipped", s end
		local a = E and awayNotice(E, g)
		if a then return "away", a end
		-- At a chosen dungeon's run, until inside: "No group? Skip it".
		local dr = ns.dungeonRoute and E and E.DungeonRun and E.DungeonRun()
		local C = ns.Compat
		if dr and not (C and C.IsInInstance and C.IsInInstance()) then return "dungeonRun", dr end
		local lite = ns.LiteMode and ns.LiteMode()
		-- The live step's accepts would not fit in the quest log (Core/RoutePlan.lua).
		local lo = not lite and g ~= nil and view and E.GetLiveStep and view.index == E.GetLiveStep() and ns.RoutePlan and ns.RoutePlan.LogOverflow()
		if lo and notices.logSeen ~= g.id .. ":" .. view.index then
			lo.key = g.id .. ":" .. view.index
			return "log", lo
		end
		local o = notices.outlevel
		if o and g ~= nil and g.id == o.guideId and ns.Get("ui.outlevelNotice") then return "outlevel", o end
		if not lite then
			if notices.train then return "train", notices.train end
			if notices.riding then return "riding", notices.riding end
			if notices.classQuest then return "classQuest", notices.classQuest end
		end
		local tm = taxiMapNotice()
		if tm then return "taxiMap", tm end
		if not lite then
			local Q = ns.QoL
			local bags = Q and Q.Space and Q.Space.Banner and Q.Space.Banner()
			if bags then return "bags", bags end
			local wear = Q and Q.Wear and Q.Wear.Offer and Q.Wear.Offer()
			if wear then return "wear", wear end
		end
		-- A newer Polestar (UI/UpdateCard.lua): last, so it waits for every other.
		local UC = UI.UpdateCard
		local up = UC and UC.Banner and UC.Banner()
		if up then return "update", up end
		return nil
	end
	GF.BannerNotice = bannerNotice

	-- Skip the step on screen (the navigator's Skip, the menu, /polestar
	-- skip). A grind step that would leave the player more than a level under
	-- the quests after it (Engine.SkipWarning, #4948) asks first: "Skip this
	-- grind? The next quests are level 44, you are 42." (Skip it / Cancel; the
	-- answer skips only the step it was asked for). With the gamepad interface,
	-- which has no such window, it says so in chat and a second skip within
	-- SKIP_AGAIN seconds skips. -> true when it skipped, "asked" when it asked,
	-- nil with nothing to skip.
	local SKIP_POPUP, SKIP_AGAIN = "POLESTAR_SKIP_GRIND", 10
	local skipArmed = nil -- { id, step, at }: the gamepad's warning, waiting for its second skip
	local function skipNow(E)
		skipArmed = nil
		return E.Skip() and true or nil
	end
	function GF.SkipStep()
		local E = Engine()
		local g = E and E.Skip and E.GetGuide and E.GetGuide()
		if not g then return nil end
		local w = E.SkipWarning and E.SkipWarning()
		if not w then return skipNow(E) end
		local s = E.GetStepIndex and E.GetStepIndex()
		local text = string.format(L["Skip this grind? The next quests are level %d, you are %d."], w.level, w.you)
		if ns.GamepadUI() or not (StaticPopupDialogs and StaticPopup_Show) then
			local a = skipArmed
			if a and a.id == g.id and a.step == s and GetTime() - a.at < SKIP_AGAIN then return skipNow(E) end
			skipArmed = { id = g.id, step = s, at = GetTime() }
			ns.Print(text .. " " .. string.format(L["Skip again within %d seconds to skip it."], SKIP_AGAIN))
			return "asked"
		end
		StaticPopupDialogs[SKIP_POPUP] = StaticPopupDialogs[SKIP_POPUP] or {
			text = "%s",
			button1 = L["Skip it"],
			button2 = CANCEL,
			OnAccept = function(_, data)
				local E2 = Engine()
				local now = E2 and E2.GetGuide and E2.GetGuide()
				if now and data and now.id == data.id and E2.GetStepIndex() == data.step then skipNow(E2) end
			end,
			timeout = 0,
			whileDead = true,
			hideOnEscape = true,
			preferredIndex = 3,
		}
		StaticPopup_Show(SKIP_POPUP, text, nil, { id = g.id, step = s })
		return "asked"
	end

	-- Look at step i without changing anything (Goto would un-skip a skipped
	-- step): uses Engine.LookAt for a single jump/evaluation, falling back to
	-- Prev/Next only for stub engines without it.
	function GF.LookAt(i)
		local E = Engine()
		if not (E and type(i) == "number") then return end
		if E.LookAt then return E.LookAt(i) end
		if not (E.GetStepIndex and E.Next and E.Prev) then return end
		for _ = 1, E.GetStepCount() do
			local at = E.GetStepIndex()
			if not at or at == i then return end
			if at < i then E.Next() else E.Prev() end
			if E.GetStepIndex() == at then return end
		end
	end

	-- The wheel over the step number: each notch looks one step back (up) or on
	-- (down), ten with Shift, changing nothing. SCRUB_BACK seconds after the
	-- last notch the window is back on the live step, unless the player has
	-- moved on from where the wheel left it, or has been doing that step's work
	-- meanwhile (a goal done or counted up, a quest taken): then it stays, as
	-- after Next. In combat it waits until the fight is over.
	local SCRUB_BACK = 4
	local scrubAt -- { step, mark }: the last notch's, until it is settled

	-- What has been done on step i so far, as one string (GF.Scrub compares it).
	function GF.ScrubMark(E, i)
		local v = E.GetStepView(i, true)
		if not v then return "" end
		local parts = { tostring(v.status) }
		for g, goal in ipairs(v.goals or {}) do
			parts[#parts + 1] = g .. ":" .. tostring(goal.status) .. ":" .. tostring(goal.progress and goal.progress.cur or "")
		end
		return table.concat(parts, ",")
	end

	function GF.Scrub(delta)
		local E = Engine()
		if not (E and E.GetStepIndex and E.GetLiveStep and E.GetStepIndex()) then return end
		local n = ns.Compat.IsShiftKeyDown() and 10 or 1
		GF.LookAt(math.max(1, math.min(E.GetStepCount(), E.GetStepIndex() + (delta > 0 and -n or n))))
		local at = E.GetStepIndex()
		local mine = { step = at, mark = GF.ScrubMark(E, at) }
		scrubAt = mine
		local function back()
			if scrubAt ~= mine then return end
			local live = E.GetLiveStep()
			if E.GetStepIndex() ~= at or not live or at == live or GF.ScrubMark(E, at) ~= mine.mark then
				scrubAt = nil
				return
			end
			if ns.Compat.InCombat() then
				ns.After(SCRUB_BACK, back)
				return
			end
			scrubAt = nil
			GF.LookAt(live)
		end
		ns.After(SCRUB_BACK, back)
	end

	-- How long a closed tab's Reopen stays (TAB_CLOSED below; later: the guide
	-- list's Recently closed, the menus' Reopen closed tab, /polestar reopen,
	-- its key binding).
	GF.CLOSED_SECONDS = 10

	-- The notices the session raises, the live window's (a copy shows none).
	if GF.live then
		-- PLAYER_SKIPPED_STEP(guideId, step): from the window or /polestar skip, the
		-- banner offers the undo for SKIPPED_SECONDS.
		ns.On("PLAYER_SKIPPED_STEP", function(guideId, step)
			if not F or type(step) ~= "number" then return end
			local G = ns.Guides
			local g = G and G.Get and G.Get(guideId)
			local st = g and g.steps and g.steps[step]
			local notice = { guideId = guideId, step = step, title = st and st.title }
			notices.stepSkip = notice
			if ns.IsLoggedIn() then GF.Layout() end
			ns.After(SKIPPED_SECONDS, function()
				if notices.stepSkip == notice then
					notices.stepSkip = nil
					if F and ns.IsLoggedIn() then GF.Layout() end
				end
			end)
		end)

		-- PLAYER_SKIPPED_QUEST(questID, title, ownUndo): a quest skipped from its line's
		-- menu; the card has moved on, so the banner offers the undo for
		-- SKIPPED_SECONDS (the quest's accept keeps its own Undo). Not for a skip
		-- whose caller shows its own undo (ownUndo: the hand-in trip's "Left out: …").
		ns.On("PLAYER_SKIPPED_QUEST", function(questID, title, ownUndo)
			if not F or type(questID) ~= "number" or ownUndo then return end
			local notice = { quest = questID, title = title }
			notices.questSkip = notice
			if ns.IsLoggedIn() then GF.Layout() end
			ns.After(SKIPPED_SECONDS, function()
				if notices.questSkip == notice then
					notices.questSkip = nil
					if F and ns.IsLoggedIn() then GF.Layout() end
				end
			end)
		end)

		-- TAB_CLOSED(guideId): the player closed a tab; the banner offers to reopen
		-- it for GF.CLOSED_SECONDS.
		ns.On("TAB_CLOSED", function(guideId)
			if not F or type(guideId) ~= "string" then return end
			local G = ns.Guides
			local g = G and G.Get and G.Get(guideId)
			local notice = { guideId = guideId, title = g and g.title or guideId }
			notices.closedTab = notice
			if ns.IsLoggedIn() then GF.Layout() end
			ns.After(GF.CLOSED_SECONDS, function()
				if notices.closedTab == notice then
					notices.closedTab = nil
					if F and ns.IsLoggedIn() then GF.Layout() end
				end
			end)
		end)
	end

	-- "Skip it" at a group quest's banner (#2404): the banner offers the undo
	-- for SKIPPED_SECONDS, as a skipped quest or step does.
	local function groupSkipped(quest, title)
		local notice = { quest = quest, title = title }
		notices.groupSkip = notice
		ns.After(SKIPPED_SECONDS, function()
			if notices.groupSkip == notice then
				notices.groupSkip = nil
				if F and ns.IsLoggedIn() then GF.Layout() end
			end
		end)
	end

	local function trainerPlace(t)
		local zone = t.map and UI.MapName(t.map) or nil
		if t.npcName and zone then return t.npcName .. ", " .. zone end
		return t.npcName or zone
	end

	-- The riding notice's Class guide (a class mount's quest chain, #2898), when
	-- this character has it: the banner opens it instead of a trip to the NPC.
	local function ridingGuide(n)
		local G = ns.Guides
		return n.guide and G and G.Get and G.Get(n.guide) and n.guide or nil
	end

	-- One link-style action in the banner (label, chevron), `x` right of the
	-- text's left edge. It never runs past the text's column: a label too long
	-- for it (a guide's whole title) is cut short with "…". A second action
	-- that would be cut short beside the first takes its own line under it.
	-- With guideWindow.bannerLinks "right", a notice's one action sits on the
	-- text's first line by the × instead (GF.LayoutBanner narrows the text
	-- for it); a second action (Later) puts both back under.
	local secondRow = false -- a second action on its own line
	-- The second action (banner.Later) placed by this layout. It is hidden
	-- only when a layout leaves it out: hidden and shown again on every
	-- redraw, a click in progress on it was lost ("Not this one", "Do it with
	-- a group" took several clicks, #3726, #3563).
	local laterPlaced = false
	-- A notice's tint and glyph by its kind (the wash and the icon); any
	-- other kind is neutral. The accent stays the main action's.
	GF.BANNER_ROLE = { bags = "warning", away = "npc", train = "npc", riding = "npc", skipped = "textMuted", questSkip = "textMuted" }
	local onRight = 0 -- the width the action on the right takes, else 0
	local jumpUnder = false -- the first action went under the text at its right (too long for the right, #4314)
	local jumpY = -4 -- the row (offset under the text) the first action was placed for
	local closeRoom = 24 -- the ×'s room at the right; 0 for a notice shown without it
	local function placeLink(link, text, x, y)
		link.Label:SetWordWrap(false)
		if link == banner.Later then laterPlaced = true end
		link.Label:SetWidth(0)
		link.Label:SetText(text)
		local right = link == banner.Jump and ns.Get("guideWindow.bannerLinks") == "right"
		local room = right and floor(banner.Text:GetWidth() * 0.45) or floor(banner.Text:GetWidth() - x - 16)
		-- On the right, a label longer than its room there goes under the text at the right, as wide as the text, not
		-- cut short (#4314: Atlas's "Click again to delete it" read "Click again to…").
		local under = right and link.Label:GetStringWidth() > room
		if under then
			right = false
			room = floor(banner.Text:GetWidth() - 16)
		end
		if not right and x > 0 and link.Label:GetStringWidth() > room then
			x, y = 0, y - 18 - 4
			room = floor(banner.Text:GetWidth() - 16)
			secondRow = true
		end
		-- The link as wide as the label it draws: cut at room, the whole text's
		-- width (all some clients report once it is cut) would put the label
		-- far left of a link set by its right edge.
		local textW = link.Label:GetStringWidth()
		if room > 0 and textW > room then
			link.Label:SetWidth(room)
			textW = room
		end
		link:SetWidth(floor(textW + 16 + 0.5))
		link:ClearAllPoints()
		if link == banner.Jump then jumpY = y end
		if right then
			link:SetPoint("TOPRIGHT", banner, "TOPRIGHT", -(5 + closeRoom + 4), -7)
			onRight = link:GetWidth() + 10
		elseif under then
			link:SetPoint("TOPRIGHT", banner.Text, "BOTTOMRIGHT", 0, y)
			jumpUnder = true
		else
			if onRight > 0 or jumpUnder then
				-- A second action: the first goes back under the text too, on
				-- its own row (the second may have wrapped to the next one).
				onRight, jumpUnder = 0, false
				banner.Jump:ClearAllPoints()
				banner.Jump:SetPoint("TOPLEFT", banner.Text, "BOTTOMLEFT", 0, jumpY)
			end
			link:SetPoint("TOPLEFT", banner.Text, "BOTTOMLEFT", x, y)
		end
		link:Show()
		return link:GetWidth()
	end

	-- known, kind, n: the notice GF.Layout just read (bannerNotice), with
	-- nothing run in between; else it is read here.
	local function layoutBanner(width, known, kind, n)
		if not known then kind, n = bannerNotice() end
		banner.psKind = kind
		banner.psRole = GF.BANNER_ROLE[kind] or "textDim"
		ns.Widgets.Color(banner.Icon, banner.psRole)
		if banner.Fill.psPaint then banner.Fill.psPaint(banner.Fill) end
		-- A layout may show a notice without its × (GF.Shows "bannerClose",
		-- by kind): the text and the action on the right take its room.
		local noClose = not GF.Shows("bannerClose", true, kind)
		closeRoom = noClose and 0 or 24
		banner.Jump.psDefault = (kind == "group" or kind == "lost" or kind == "dungeon" or kind == "dungeonRun") or nil -- the gamepad's first focus (UI/GamepadGuide.lua)
		banner.Text:SetWidth(width - PAD * 2 - 21 - closeRoom)
		secondRow = false
		onRight, jumpUnder = 0, false
		jumpY = -4
		local oneLine = false -- no link row under the text
		-- The item the notice names, for its text's tooltip (banner.Item): the gear offer's, the spare bag's or the junk's.
		local item = (kind == "wear" and n) or (kind == "bags" and (n.spare or n.junk)) or nil
		banner.Item.psItem = item and (item.link or item.id) or nil
		banner.Item:SetShown(banner.Item.psItem ~= nil)
		if kind == "skipped" then
			banner.Icon:SetTexture(Theme.Media("skip"))
			local lines = {}
			for i, k in ipairs(n.skips) do
				lines[i] = string.format(L["Skipped %s"], ns.Quoted(k.title) or "") .. (k.text and ("  \194\183  " .. k.text) or "")
			end
			banner.Text:SetText(table.concat(lines, "\n"))
			banner.Jump:Hide()
			banner.Close:Show()
			local h = floor(9 + banner.Text:GetStringHeight() + 9 + 0.5)
			banner:SetHeight(h)
			return h
		elseif kind == "continued" then
			-- "Durotar complete — continuing with The Barrens", for SKIPPED_SECONDS.
			banner.Icon:SetTexture(Theme.Media("check"))
			banner.Text:SetText(string.format(L["%s complete \226\128\148 continuing with %s"], n.fromTitle, n.toTitle))
			banner.Jump:Hide()
			banner.Close:Show()
			local h = floor(9 + banner.Text:GetStringHeight() + 9 + 0.5)
			banner:SetHeight(h)
			return h
		elseif kind == "faction" then
			-- Another faction's guide (Engine.OtherFaction): the arrow stays off in it.
			banner.Icon:SetTexture(Theme.Media("flag"))
			banner.Text:SetText(string.format(L["This guide is for %s characters. Polestar won't guide you through it."], ns.FactionName(n) or n))
			banner.Jump:Hide()
			banner.Close:Hide()
			local h = floor(9 + banner.Text:GetStringHeight() + 9 + 0.5)
			banner:SetHeight(h)
			return h
		elseif kind == "taxiMap" then
			-- A continent where Polestar doesn't know the flight paths yet (taxiMapNotice): open a flight map there once.
			banner.Icon:SetTexture(Theme.Media("icon-fly"))
			banner.Text:SetText(L["Open any flight master's map once on this continent so Polestar knows your flight paths."])
			banner.Jump:Hide()
			banner.Close:Show()
			local h = floor(9 + banner.Text:GetStringHeight() + 9 + 0.5)
			banner:SetHeight(h)
			return h
		elseif kind == "following" then
			banner.Icon:SetTexture(Theme.Media("icon-group"))
			-- What can't be followed here, under the name (Party.Following().note).
			local text = string.format(L["Following %s"], n.name)
			local note, why = n.note, n.note and n.note.why
			local line
			if note and note.kind == "preview" then
				line = L["Their step isn't one for your character: shown as a preview of what they do."]
			elseif note and note.kind == "near" then
				line = note.title and string.format(L["Their step, %s, isn't one for your character: your nearest step shows until they're back on one of yours."], ns.Quoted(note.title) or note.title)
					or L["Their step isn't one for your character: your nearest step shows until they're back on one of yours."]
			elseif note and note.kind == "free" then
				line = L["They're in Free mode, which following doesn't support: its guide is their own quest log. Your guide stays as it is."]
			elseif note and note.kind == "wait" then
				line = L["Waiting for their step: they need Polestar with party sync on."]
			elseif note and why == "c" then
				line = L["Their guide isn't for your character: your guide stays as it is."]
			elseif note and why == "s" then
				line = L["Your copy of their guide lacks their step: your guide stays as it is."]
			elseif note and why == "room" then
				line = L["No room for another guide tab: close one to follow them."]
			elseif note and note.kind == "cant" then
				line = L["You don't have their guide, or its guide pack is off: your guide stays as it is."]
			end
			if line then text = text .. "\n" .. line end
			-- Their class can bring you along (Party.Following().help).
			local help = n.help
			if help and help.kind == "portal" then
				text = text .. "\n" .. string.format(L["%s is a mage: ask them for a portal to %s."], n.name, L[help.city] or help.city)
			elseif help and help.kind == "summon" then
				text = text .. "\n" .. string.format(L["%s is a warlock and in another zone: ask them for a summon (two of the party at their side help cast it)."], n.name)
			end
			banner.Text:SetText(text)
			placeLink(banner.Jump, L["Stop following"], 0, -4)
			banner.Close:Hide()
		elseif kind == "closedTab" then
			banner.Icon:SetTexture(Theme.Media("close"))
			banner.Text:SetText(string.format(L["Closed %s"], n.title))
			placeLink(banner.Jump, L["Reopen"], 0, -4)
			banner.Close:Show()
		elseif kind == "questSkip" or kind == "groupSkip" then
			banner.Icon:SetTexture(Theme.Media("skip"))
			local text = string.format(L["Skipped %s"], ns.Quoted(n.title) or L["the quest"])
			if kind == "questSkip" then text = text .. "  \194\183  " .. L["and the quests that follow from it"] end
			banner.Text:SetText(text)
			placeLink(banner.Jump, L["Undo"], 0, -4)
			banner.Close:Show()
		elseif kind == "lost" then
			banner.Icon:SetTexture(Theme.Media("icon-accept"))
			banner.Text:SetText(string.format(L["%s is no longer in your quest log."], ns.Quoted(n.title) or L["the quest"]) .. "\n" .. L["The guide stays here until you choose."])
			local w = placeLink(banner.Jump, L["Go back for it"], 0, -4)
			placeLink(banner.Later, L["Skip it and what follows"], w + 10, -4)
			banner.Close:Hide()
		elseif kind == "log" then
			banner.Icon:SetTexture(Theme.Media("icon-accept"))
			local text = string.format(L["Quest log full: this step takes %d, and there is room for %d."], n.take, n.free)
			local names = {}
			for i, d in ipairs(n.drop) do names[i] = ns.Quoted(d.title) or ("#" .. d.quest) end
			if #names > 0 then text = text .. "\n" .. string.format(L["Room to make: %s"], table.concat(names, ", ")) end
			banner.Text:SetText(text)
			placeLink(banner.Jump, L["Make room"], 0, -4)
			banner.Close:Show()
		elseif kind == "group" and n.escort then
			-- An escort left to the player (#3439): the group mark, how long it takes and how often it fails.
			banner.Icon:SetTexture(Theme.Media("icon-group"))
			banner.Text:SetText(string.format(L["Escort: %s"], ns.Quoted(n.title) or "") .. "\n" .. (n.note or ""))
			-- Skip is the default answer, as for a group quest.
			local w = placeLink(banner.Jump, L["Skip it"], 0, -4)
			placeLink(banner.Later, L["Do it"], w + 10, -4)
			banner.Close:Hide()
		elseif kind == "group" then
			banner.Icon:SetTexture(Theme.Media("icon-kill"))
			banner.Text:SetText(string.format(L["Group quest: %s"], ns.Quoted(n.title) or "") .. "\n" .. L["It needs a group. Skip it and the guide keeps to the solo route."])
			-- Skip is the default answer: the accent link, the banner's main action.
			local w = placeLink(banner.Jump, L["Skip it"], 0, -4)
			placeLink(banner.Later, L["Do it with a group"], w + 10, -4)
			banner.Close:Hide()
		elseif kind == "dungeon" then
			-- "Ask me": the first step of a dungeon not answered yet holds the route until Run it or Skip it.
			banner.Icon:SetTexture(Theme.Media("icon-dungeon"))
			local text = string.format(L["Dungeon on your way: %s, for a group of five."], n.name or "")
			if n.quests and n.quests > 0 and n.runIn then
				text = text .. "\n" .. (n.quests == 1 and string.format(L["The guide picks up 1 quest for it and runs it in about %d steps."], n.runIn)
					or string.format(L["The guide picks up %d quests for it and runs it in about %d steps."], n.quests, n.runIn))
			end
			banner.Text:SetText(text .. "\n" .. L["Skip it and the guide keeps to the solo route."])
			local w = placeLink(banner.Jump, L["Run it"], 0, -4)
			placeLink(banner.Later, L["Skip it"], w + 10, -4)
			banner.Close:Hide()
		elseif kind == "dungeonRun" then
			-- At a chosen dungeon's run, outside: no group found, the solo route goes on.
			banner.Icon:SetTexture(Theme.Media("icon-dungeon"))
			banner.Text:SetText(string.format(L["%s: a group of five runs it in about an hour."], n.name or "") .. "\n"
				.. L["No group? Skip it: the guide goes on with the solo route, and its quests stay in your log."])
			placeLink(banner.Jump, L["No group? Skip it"], 0, -4)
			banner.Close:Hide()
		elseif kind == "stepSkip" then
			banner.Icon:SetTexture(Theme.Media("skip"))
			local what = string.format(L["Step %d"], UI.StepNo(n.step))
			if n.title and n.title ~= "" then what = what .. "  \194\183  " .. n.title end
			banner.Text:SetText(string.format(L["Skipped %s"], what))
			placeLink(banner.Jump, L["Undo"], 0, -4)
			banner.Close:Show()
		elseif kind == "away" then
			banner.Icon:SetTexture(Theme.Media(n.skipped and "skip" or (n.live and n.index > n.live and "chevron-right" or "chevron-left")))
			if n.skipped then
				banner.Text:SetText(n.passed or L["You skipped this step."])
				local w = placeLink(banner.Jump, L["Unskip it"], 0, -4)
				-- The way back to the live step stays beside it (LaterBanner).
				if n.live and n.live ~= n.index then
					placeLink(banner.Later, string.format(L["Back to step %d"], UI.StepNo(n.live)), w + 10, -4)
				end
			else
				local live = UI.StepNo(n.live)
				-- With its link on the right ("Back to step 2" on the same line), the
				-- step number is said once: the text keeps to one line.
				if ns.Get("guideWindow.bannerLinks") == "right" then
					banner.Text:SetText(n.index > n.live and L["Looking ahead."] or L["Looking back."])
				else
					banner.Text:SetText(string.format(n.index > n.live and L["Looking ahead. The guide is at step %d."]
						or L["Looking back. The guide is at step %d."], live))
				end
				placeLink(banner.Jump, string.format(L["Back to step %d"], live), 0, -4)
			end
			banner.Close:Show()
		elseif kind == "trip" or kind == "own" then
			banner.Icon:SetTexture(Theme.Media("icon-goto"))
			banner.Text:SetText(kind == "own" and string.format(L["On the way to your map point (%s)."], n.label or "")
				or string.format(L["On the way to %s (%s)."], n.name or "", n.label or ""))
			placeLink(banner.Jump, L["Back to the guide"], 0, -4)
			banner.Close:Hide()
		elseif kind == "outlevel" then
			banner.Icon:SetTexture(Theme.Media("icon-level"))
			-- Finished quests the route hands in before the guide the jump goes to
			-- (RoutePlan.LeftBehind): said here, and the jump asks once.
			local left = ns.RoutePlan and ns.RoutePlan.LeftBehind(n.to)
			n.left = left and left.n > 0 and left or nil
			-- A Class guide's own words (#3845): its quests are behind you, the jump takes you on leveling.
			local G = ns.Guides
			local from = G and G.Get and G.Get(n.guideId)
			local text = (from and from.category == "Class") and L["You are past this class quest's levels."] or L["You have outlevelled this guide."]
			if n.left then
				local what = n.left.n == 1 and L["1 finished quest here first"] or string.format(L["%d finished quests here first"], n.left.n)
				text = text .. "\n" .. (n.left.xp > 0 and string.format(L["%s (%s XP)"], what, ns.Thousands(n.left.xp)) or what)
				if n.asked then text = text .. "\n" .. L["Jump anyway? They stay in your log, and the guide lists who takes each in."] end
			end
			banner.Text:SetText(text)
			-- The suggested guide is one of a route choice: offer the choice.
			local E = Engine()
			n.choiceFrom = n.to and E and E.RouteChoiceFor and E.RouteChoiceFor(n.to) or nil
			placeLink(banner.Jump, (n.left and n.asked) and L["Jump anyway"] or n.choiceFrom and L["Choose where to level next"] or string.format(L["Jump to %s"], n.title or ""), 0, -4)
			banner.Close:Show()
		elseif kind == "train" then
			banner.Icon:SetTexture(Theme.Media("icon-train"))
			local class = UI.PlayerClass and UI.PlayerClass() or nil
			local parts = { string.format(L["Level %d"], n.level or 0),
				class and string.format(L["new %s skills"], class) or L["new class skills"] }
			-- Where to train (Engine.TrainingAdvice, as the level-up spell card
			-- says it): the guide's own stop when it is near, and then no other
			-- trainer; else the planner's pick, live (the notice's when the
			-- engine has none).
			local E = Engine()
			local advice = E and E.TrainingAdvice and E.TrainingAdvice() or {}
			local trainer = not advice.guide and (advice.trainer or n.trainer) or nil
			local place = trainer and trainerPlace(trainer)
			if place then parts[#parts + 1] = place end
			local text = table.concat(parts, "  \194\183  ")
			-- How far the guide's own training stop is, from the live step (#668).
			local steps, title = advice.steps, advice.title
			if steps == false then
				text = text .. "\n" .. L["The guide has no class training ahead."]
			elseif advice.guide and steps <= 1 then
				text = text .. "\n" .. L["Your guide's current step trains you."]
			elseif steps then
				text = text .. "\n" .. string.format(L["The guide trains you in %d steps"], steps)
					.. (title and title ~= "" and (" (" .. title .. ")") or "") .. "."
			end
			banner.Text:SetText(text)
			local w = 0
			if trainer then
				w = placeLink(banner.Jump, L["Show"], 0, -4) + 10
			else
				banner.Jump:Hide()
			end
			placeLink(banner.Later, L["Later"], w, -4)
			banner.Close:Hide()
		elseif kind == "riding" then
			banner.Icon:SetTexture(Theme.Media("icon-mount"))
			local copper = GetMoney and GetMoney() or 0
			-- Affordability from pre-computed cost in the notice (class mounts are free).
			local cost = n.cost or 0
			local canAfford = n.classKind ~= nil or copper >= cost
			local DOT = "  \194\183  "
			local title, body
			if n.classKind == "WARLOCK" then
				title = L["Level 40: class mount (Warlock)"]
				body  = L["Summon Felsteed quest chain (Strahad Farsan, Ratchet); riding trainer otherwise."]
			elseif n.classKind == "PALADIN" then
				title = L["Level 40: class mount (Paladin)"]
				body  = L["Tome of Nobility quest chain (Lord Grayson Shadowbreaker, Stormwind); riding trainer otherwise."]
			elseif n.classKind == "PALADIN_FORSAKEN" then
				title = L["Level 40: class mount (Paladin)"]
				body  = L["Report to Danitha (Garen Largo, the Undercity), then A Paladin's Steed (Danitha Morr, Bandarion Keep): it teaches you to summon your Warhorse."]
			else
				title = n.tier == 1 and L["Level 40: you can learn to ride"] or L["Level 60: Journeyman Riding"]
				local tierName = n.tier == 1 and L["Apprentice Riding"] or L["Journeyman Riding"]
				-- Gold as "1,000 g", in the client's thousands and gold symbol.
				local function gold(g) return ns.Thousands(g) .. " " .. (ns.CoinSymbols()) end
				local bodyParts = { tierName .. DOT .. gold(n.tier == 1 and 100 or 1000) }
				-- Discount: always mention; "Honored: Xg" when standing is confirmed.
				local C = ns.Compat
				local standing = n.factionID and C and C.GetFactionStanding and C.GetFactionStanding(n.factionID)
				if standing and standing >= 5 then
					-- Discounted gold: tier 1 = 90 g, tier 2 = 900 g.
					local discountedGold = n.tier == 1 and 90 or 900
					bodyParts[#bodyParts + 1] = string.format(L["Honored: %s"], gold(discountedGold))
				else
					bodyParts[#bodyParts + 1] = L["10% off at Honored"]
				end
				-- Balance: in gold, as the prices are.
				-- Short of the price: say how much more it takes, so the banner
				-- does not read "you can learn to ride" over a purse that cannot.
				local have = floor(copper / 10000)
				local price = n.cost and floor(n.cost / 10000) or (n.tier == 1 and 100 or 1000)
				if canAfford then
					bodyParts[#bodyParts + 1] = string.format(L["You have %s."], gold(have))
				else
					bodyParts[#bodyParts + 1] = string.format(L["You have %s: %s more to go."], gold(have), gold(price - have))
				end
				body = table.concat(bodyParts, DOT)
			end
			banner.Text:SetText(title .. "\n" .. body)
			if ridingGuide(n) then
				placeLink(banner.Jump, L["Open in a tab"], 0, -4)
			elseif canAfford then
				placeLink(banner.Jump, L["Take me there"], 0, -4)
			else
				banner.Jump:Hide()
			end
			banner.Later:Hide()
			banner.Close:Show()
		elseif kind == "classQuest" then
			banner.Icon:SetTexture(Theme.Media("icon-train"))
			local title = string.format(L["Class quest ready: %s"], n.title or "")
			local lines = { title }
			if n.heads then lines[#lines + 1] = n.heads end
			if n.why then lines[#lines + 1] = n.why end
			banner.Text:SetText(table.concat(lines, "\n"))
			local w = placeLink(banner.Jump, L["Open in a tab"], 0, -4)
			placeLink(banner.Later, L["Later"], w + 10, -4)
			banner.Close:Show()
		elseif kind == "bags" then
			banner.Icon:SetTexture(Theme.Media("icon-collect"))
			local title = n.free == 0 and L["Your bags are full."]
				or string.format(n.free == 1 and L["Bags nearly full: %d slot left."] or L["Bags nearly full: %d slots left."], n.free)
			local j, Q = n.junk, ns.QoL
			-- One line: the bags, then the spare bag or the cheapest junk with its
			-- link under it; without either, the bags alone.
			if n.spare then
				-- A spare bag to equip comes before any delete (#2369).
				local s = n.spare
				banner.Text:SetText(title .. "  \194\183  " .. string.format(L["Spare bag: %s"], s.link or (L["Item"] .. " " .. s.id)))
				placeLink(banner.Jump, L["Equip it"], 0, -4)
			elseif j then
				local worth = j.value < math.huge and Q.Money(j.value) or "?"
				banner.Text:SetText(title .. "  \194\183  " .. string.format(L["Cheapest junk: %s (%s)"], Q.Space.ItemText(j), worth))
				placeLink(banner.Jump, n.armed and L["Click again to delete it"] or L["Delete it"], 0, -4)
			else
				banner.Text:SetText(title)
				banner.Jump:Hide()
				oneLine = true
			end
			banner.Close:Show()
		elseif kind == "wear" then
			banner.Icon:SetTexture(Theme.Media("icon-use"))
			local G = ns.Gear
			local parts = { string.format(L["Upgrade: %s"], n.link or "") }
			local gain = n.pct and G and G.GainText and G.GainText(n.pct)
			if gain then parts[#parts + 1] = gain end
			local slot = G and G.SlotName and G.SlotName(n.slot)
			if slot then parts[#parts + 1] = slot end
			banner.Text:SetText(table.concat(parts, "  \194\183  "))
			local w = placeLink(banner.Jump, L["Wear it"], 0, -4)
			placeLink(banner.Later, L["Not this one"], w + 10, -4)
			banner.Close:Show()
		elseif kind == "update" then
			banner.Icon:SetTexture(Theme.Media("reset"))
			banner.Text:SetText(UI.UpdateCard.BannerText(n))
			placeLink(banner.Jump, n.kind == "old" and L["How to update"] or L["Update"], 0, -4)
			banner.Close:SetShown(n.closable)
		end
		-- The action on the right: the text stops short of it, no row under,
		-- while the text still reads on one line there. Text that would wrap
		-- into a narrow column beside it (#3878: Atlas's "Fresh start" card ran
		-- six short lines) keeps the full width, the action on its own line
		-- under it at the right.
		if onRight > 0 and banner.Jump:IsShown() then
			local full = banner.Text:GetWidth()
			banner.Text:SetWidth(full - onRight)
			local text = banner.Text:GetText() or ""
			local lineH = banner.Text:GetLineHeight() or 12
			if not text:find("\n", 1, true) and banner.Text:GetStringHeight() <= lineH * 1.5 then
				oneLine = true
			else
				banner.Text:SetWidth(full)
				banner.Jump:ClearAllPoints()
				banner.Jump:SetPoint("TOPRIGHT", banner.Text, "BOTTOMRIGHT", 0, -4)
				onRight = 0
			end
		end
		if noClose then banner.Close:Hide() end
		local h = floor(9 + banner.Text:GetStringHeight() + (oneLine and 0 or 4 + 18) + (secondRow and laterPlaced and 4 + 18 or 0) + 9 + 0.5)
		banner:SetHeight(h)
		return h
	end

	-- Super compact (GF.Minimal): the notice on one line of text, as the compact heads-up card is
	-- (UI/ClassToast.lua): its glyph, its first line cut short (the whole text in the tooltip), its main action
	-- the accent link on the right, a second one in the ⋯ menu, the × last. ONE_PAD: the room over and under it.
	local ONE_PAD, ONE_SHARE = 6, 0.45
	local function fullBanner()
		banner.psOneLine = nil
		banner.Icon:ClearAllPoints()
		banner.Icon:SetPoint("TOPLEFT", banner, "TOPLEFT", PAD, -10)
		banner.Text:ClearAllPoints()
		banner.Text:SetPoint("TOPLEFT", banner, "TOPLEFT", PAD + 21, -9)
		banner.Text:SetWordWrap(true)
		banner.Close:ClearAllPoints()
		banner.Close:SetPoint("TOPRIGHT", banner, "TOPRIGHT", -5, -3)
		banner.OneMore:Hide()
		banner.OneTip:Hide()
	end
	local function oneLine(width)
		local W = ns.Widgets
		if not rawget(banner, "OneMore") then
			banner.OneMore = W.IconButton(banner, "menu", 24, L["More"], function(self)
				W.ShowMenu(self, { { text = banner.Later.Label:GetText(), onClick = function() GF.LaterBanner() end } })
			end)
			-- The whole text on hover; a press there moves the window, as the goal's row does (GuideFrame.lua).
			banner.OneTip = CreateFrame("Button", nil, banner)
			banner.OneTip:SetAllPoints(banner.Text)
			banner.OneTip:SetScript("OnEnter", function(self)
				local first, rest = (banner.psFull or ""):match("^([^\n]*)\n?(.*)$")
				W.Tooltip(self, "ANCHOR_TOP", first, rest ~= "" and { rest } or nil)
				GF.HoverIn()
			end)
			banner.OneTip:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
			ns.DragWindow(banner.OneTip, F, { locked = function() return ns.Get("ui.locked") or not GF.Minimal() end,
				onStart = function() GF.DragStart() end, onStop = function() GF.DragStop() end })
		end
		banner.psOneLine = true
		local full = banner.Text:GetText() or ""
		banner.psFull = full
		local jump = banner.Jump:IsShown() and banner.Jump or nil
		local more = banner.Later:IsShown()
		banner.Later:Hide()
		local h = banner.Text:GetLineHeight() or 12
		local right = 5
		if banner.Close:IsShown() then right = right + banner.Close:GetWidth() + 2 end
		local moreAt = right
		banner.OneMore:SetShown(more)
		if more then right = right + banner.OneMore:GetWidth() + 2 end
		if jump then
			-- A long label ("Choose where to level next") is cut short: the notice's own words keep most of the line.
			local label = jump.Label
			label:SetWidth(0)
			local textW, cap = label:GetStringWidth(), floor(width * ONE_SHARE) - 16
			if textW > cap then
				label:SetWidth(math.max(1, cap))
				textW = cap
			end
			jump:SetWidth(floor(textW + 16 + 0.5))
			h = math.max(h, jump:GetHeight())
		end
		if banner.Close:IsShown() or more then h = math.max(h, 24) end
		local mid = -(ONE_PAD + h / 2)
		banner.Icon:ClearAllPoints()
		banner.Icon:SetPoint("LEFT", banner, "TOPLEFT", PAD, mid)
		banner.Close:ClearAllPoints()
		banner.Close:SetPoint("RIGHT", banner, "TOPRIGHT", -5, mid)
		banner.OneMore:ClearAllPoints()
		banner.OneMore:SetPoint("RIGHT", banner, "TOPRIGHT", -moreAt, mid)
		if jump then
			jump:ClearAllPoints()
			jump:SetPoint("RIGHT", banner, "TOPRIGHT", -(right + 4), mid)
			right = right + 4 + jump:GetWidth()
		end
		banner.Text:SetWordWrap(false)
		banner.Text:SetText(full:match("^[^\n]*"))
		banner.Text:SetWidth(math.max(1, width - (PAD + 21) - right - 8))
		banner.Text:ClearAllPoints()
		banner.Text:SetPoint("LEFT", banner, "TOPLEFT", PAD + 21, mid)
		banner.OneTip:SetShown(not banner.Item:IsShown())
		local height = floor(ONE_PAD * 2 + h + 0.5)
		banner:SetHeight(height)
		return height
	end

	function GF.LayoutBanner(width, known, kind, n)
		laterPlaced = false
		if banner.psOneLine then fullBanner() end
		local h = layoutBanner(width, known, kind, n)
		if not laterPlaced then banner.Later:Hide() end
		if GF.Minimal() then h = oneLine(width) end
		return h
	end

	-- The banner's main action: undo the skip, unskip the step on screen or go
	-- back to the live step, load the suggested guide into the current tab, or
	-- take the player to the trainer (a trip: until they get there).
	function GF.TakeBanner()
		local kind, n = bannerNotice()
		local E = Engine()
		if kind == "following" then
			if ns.Party and ns.Party.Unfollow then ns.Party.Unfollow() end
		elseif kind == "trip" then
			ns.Nav.EndTrip()
		elseif kind == "own" then
			ns.Nav.BackToGuide()
		elseif kind == "closedTab" then
			notices.closedTab = nil
			if E and E.ReopenClosedTab then E.ReopenClosedTab(n.guideId) end
		elseif kind == "questSkip" then
			notices.questSkip = nil
			if E and E.SkipQuest then E.SkipQuest(n.quest, false) end
		elseif kind == "lost" then
			if E and E.AnswerLost then E.AnswerLost(n.quest, "back") end
		elseif kind == "log" then
			if UI.ShowQuestRoom then UI.ShowQuestRoom() end
		elseif kind == "group" then
			if E and E.AnswerGroup then
				E.AnswerGroup(n.quest, "skip")
				if GF.live then groupSkipped(n.quest, n.title) end
			end
		elseif kind == "groupSkip" then
			-- Unanswered again: the step asks once more.
			notices.groupSkip = nil
			if E and E.AnswerGroup then E.AnswerGroup(n.quest, nil) end
		elseif kind == "dungeon" then
			if E and E.ChooseDungeon then E.ChooseDungeon(n.map, true) end
		elseif kind == "dungeonRun" then
			if E and E.SkipDungeon then E.SkipDungeon(n.map) end
		elseif kind == "stepSkip" then
			notices.stepSkip = nil
			if E and E.Unskip then E.Unskip(n.step) end
		elseif kind == "away" then
			if n.skipped then
				if E and E.Unskip then E.Unskip(n.index) end
			elseif E and E.Goto and n.live then
				E.Goto(n.live)
			end
		elseif kind == "outlevel" then
			-- Finished quests the jump would leave behind: the first click asks.
			if n.left and not n.asked then
				n.asked = true
			else
				notices.outlevel = nil
				-- A route choice opens the choice window, which loads the zone picked.
				if not (n.choiceFrom and UI.ShowRouteChoice(n.choiceFrom)) and E and E.SetGuide and n.to then
					E.SetGuide(n.to)
				end
			end
		elseif kind == "train" then
			notices.train = nil
			local advice = E and E.TrainingAdvice and E.TrainingAdvice() or {}
			local t, nav2 = not advice.guide and (advice.trainer or n.trainer) or nil, ns.Nav
			if t and t.map and t.x and nav2 and nav2.SetTarget then
				nav2.StartTrip(nav2.SetTarget(t.map, t.x, t.y, t.npcName or L["Class trainer"], t.f, "trainer", t.z), nil, L["Class trainer"], nil,
					t.npcName and { name = t.npcName, id = t.npc } or nil)
			end
		elseif kind == "riding" then
			notices.riding = nil
			local guide = ridingGuide(n)
			if guide then
				-- The guide's own card for it is answered too.
				if notices.classQuest and notices.classQuest.guideId == guide then notices.classQuest = nil end
				if E and E.OpenTab then E.OpenTab(guide) end
				local CQ = ns.QoL and ns.QoL.ClassQuests
				if CQ and CQ.Resolve then CQ.Resolve(guide) end
			else
				local t, nav2 = n.trainer, ns.Nav
				if t and t.map and t.x and nav2 and nav2.SetTarget then
					nav2.StartTrip(nav2.SetTarget(t.map, t.x, t.y, t.npcName or L["Riding trainer"], t.f, "trainer"), nil, L["Riding trainer"], nil,
						t.npcName and { name = t.npcName, id = t.npc } or nil)
				end
			end
			local R = ns.QoL and ns.QoL.Riding
			if R and R.OnResolve then R.OnResolve(n.tier) end
		elseif kind == "classQuest" then
			notices.classQuest = nil
			if E and E.OpenTab then E.OpenTab(n.guideId) end
			local CQ = ns.QoL and ns.QoL.ClassQuests
			if CQ and CQ.Resolve then CQ.Resolve(n.guideId) end
		elseif kind == "bags" then
			-- Equips a spare bag; else the first click arms the item, the second deletes it.
			ns.QoL.Space.Press()
		elseif kind == "wear" then
			ns.QoL.Wear.Take()
		elseif kind == "update" then
			UI.UpdateCard.Show(true)
		end
		GF.Layout()
	end

	-- The banner's second action: Do it with a group for a group quest, Not
	-- this one for a gear offer (remembered), else Later (dismiss; a Class
	-- guide: until a higher level).
	function GF.LaterBanner()
		local kind, n = bannerNotice()
		local E = Engine()
		if kind == "group" then
			if E and E.AnswerGroup then E.AnswerGroup(n.quest, "do") end
			GF.Layout()
		elseif kind == "dungeon" then
			if E and E.ChooseDungeon then E.ChooseDungeon(n.map, false) end
			GF.Layout()
		elseif kind == "lost" then
			if E and E.AnswerLost then E.AnswerLost(n.quest, "skip") end
			GF.Layout()
		elseif kind == "wear" then
			ns.QoL.Wear.Decline()
			GF.Layout()
		elseif kind == "away" and n.live then
			-- A skipped step looked at: back to the live one, the skip kept.
			if E and E.Goto then E.Goto(n.live) end
		else
			GF.DismissBanner(true)
		end
	end

	-- Dismiss the visible notice (training: until the next due level; a step on
	-- screen that is not the live one: until another step is; a Class guide: for
	-- good, or with `later` (the Later link) until a higher level; the bags:
	-- until they have room again; a gear offer: that copy only).
	function GF.DismissBanner(later)
		local kind, n = bannerNotice()
		if kind == "trip" then
			ns.Nav.EndTrip()
		elseif kind == "own" then
			ns.Nav.BackToGuide()
		elseif kind == "away" then
			-- Looking ahead or back: closed for this step (awayNotice), another step has its own
			notices.away = n.guideId .. ":" .. n.index
		elseif kind == "group" or kind == "lost" or kind == "dungeon" or kind == "dungeonRun" or kind == "faction" or kind == "following" then
			-- a group quest, a lost one or a dungeon is answered, never dismissed
		elseif kind == "log" then
			notices.logSeen = n.key
		elseif kind == "riding" then
			local R = ns.QoL and ns.QoL.Riding
			if R and R.OnResolve then R.OnResolve(n.tier) end
			notices.riding = nil
		elseif kind == "classQuest" then
			notices.classQuest = nil
			local CQ = ns.QoL and ns.QoL.ClassQuests
			if CQ and CQ.Resolve then CQ.Resolve(n.guideId, later == true) end
		elseif kind == "taxiMap" then
			-- for good on that continent
			local flags = ns.CharState().flags
			flags.taxiMapAsked = flags.taxiMapAsked or {}
			flags.taxiMapAsked[n] = true
			notices.taxiMap = nil
		elseif kind == "bags" then
			ns.QoL.Space.Dismiss()
		elseif kind == "wear" then
			ns.QoL.Wear.Dismiss()
		elseif kind == "update" then
			UI.UpdateCard.DismissBanner()
		elseif kind then
			notices[kind] = nil
		end
		GF.Layout()
	end

	-- More notices the session raises (the live window's).
	if GF.live then
		-- STEP_SKIPPED(fromStep, toStep, skips): the guide moved past quests the
		-- giver does not offer (or no longer can). Says why in the banner until the
		-- step changes again, dismissed, or SKIPPED_SECONDS pass; in chat when the
		-- window is hidden. Fires before STEP_CHANGED, whose render shows it.
		ns.On("STEP_SKIPPED", function(_, to, skips)
			if not F or type(skips) ~= "table" or #skips == 0 then return end
			local E = Engine()
			local g = E and E.GetGuide and E.GetGuide()
			if not g then return end
			local n = { guideId = g.id, to = to, skips = skips }
			notices.skipped = n
			if not F:IsShown() then
				for _, k in ipairs(skips) do
					ns.Print(string.format(L["Skipped %s"], ns.Quoted(k.title) or "") .. (k.text and (": " .. k.text) or ""))
				end
			end
			ns.After(SKIPPED_SECONDS, function()
				if notices.skipped ~= n then return end
				notices.skipped = nil
				if F:IsShown() and ns.IsLoggedIn() then GF.Layout() end
			end)
		end)
		-- Following someone or not: the follow card comes or goes.
		ns.On("PARTY_FOLLOW_CHANGED", function()
			if F and ns.IsLoggedIn() then GF.Layout() end
		end)
		-- GUIDE_OUTLEVELED(guideId, suggestedId): the player has outgrown the guide
		-- in the active tab; offer the suggested one until dismissed or taken.
		ns.On("GUIDE_OUTLEVELED", function(guideId, suggestedId)
			if not F or not ns.Get("ui.outlevelNotice") then return end
			local G = ns.Guides
			local target = suggestedId and G and G.Get and G.Get(suggestedId)
			if not target then return end
			notices.outlevel = { guideId = guideId, to = suggestedId, title = target.title or suggestedId }
			if ns.IsLoggedIn() then GF.Layout() end
		end)
		-- The notice turned off (or on again): one on screen goes (or comes back).
		ns.On("SETTING_CHANGED", function(path)
			if (path == "ui.outlevelNotice" or path == "" or path == "ui") and F and notices.outlevel and ns.IsLoggedIn() then GF.Layout() end
		end)
		-- GUIDE_CONTINUED(fromId, toId, carried): with "Continue automatically" a
		-- finished leveling guide handed off by itself. Said in the banner for
		-- SKIPPED_SECONDS, in chat while the window is hidden; the quests a later
		-- guide hands in (Engine.CarriedQuests) are said in chat, so they are kept,
		-- and so are the accepts still waiting for the character's level
		-- (Engine.WaitingQuests): the next guide's to take, or a later one's.
		ns.On("GUIDE_CONTINUED", function(fromId, toId, carried)
			local G = ns.Guides
			local from, to = G and G.Get and G.Get(fromId), G and G.Get and G.Get(toId)
			if not (from and to) then return end
			local n = { to = toId, fromTitle = from.title or fromId, toTitle = to.title or toId }
			if not (F and F:IsShown()) then
				ns.Print(string.format(L["%s complete \226\128\148 continuing with %s"], n.fromTitle, n.toTitle))
			end
			if type(carried) == "table" and #carried > 0 then
				local titles = {}
				for i, c in ipairs(carried) do titles[i] = ns.Quoted(c.title) end
				ns.Print(string.format(L["Keep these, a later guide hands them in: %s"], table.concat(titles, ", ")))
			end
			local E = Engine()
			local waiting = E and E.WaitingQuests and E.WaitingQuests(fromId, toId) or {}
			local here, later = {}, {}
			for _, w in ipairs(waiting) do
				local line = string.format(L["%s (level %d)"], ns.Quoted(w.title), w.level)
				if w.next then here[#here + 1] = line else later[#later + 1] = line end
			end
			if #here > 0 then ns.Print(string.format(L["%s takes these once you reach their level: %s"], n.toTitle, table.concat(here, ", "))) end
			if #later > 0 then ns.Print(string.format(L["Waiting for your level, taken where a later guide passes the giver: %s"], table.concat(later, ", "))) end
			if not F then return end
			notices.continued = n
			if ns.IsLoggedIn() then GF.Layout() end
			ns.After(SKIPPED_SECONDS, function()
				if notices.continued ~= n then return end
				notices.continued = nil
				if F:IsShown() and ns.IsLoggedIn() then GF.Layout() end
			end)
		end)
		-- TRAIN_DUE(level, trainer): new class skills are waiting. A later level's
		-- reminder replaces an older one.
		ns.On("TRAIN_DUE", function(level, trainer)
			if not F then return end
			notices.train = { level = level, trainer = type(trainer) == "table" and trainer or nil }
			if ns.IsLoggedIn() then GF.Layout() end
		end)
		-- RIDING_DUE(notice): player can learn riding; show the banner until resolved.
		ns.On("RIDING_DUE", function(notice)
			if not F then return end
			notices.riding = notice
			if ns.IsLoggedIn() then GF.Layout() end
		end)
		-- CLASS_QUEST_READY(notice): a Class guide this character can start now;
		-- offer it in a tab until taken or dismissed.
		ns.On("CLASS_QUEST_READY", function(notice)
			if not F then return end
			notices.classQuest = notice
			if ns.IsLoggedIn() then GF.Layout() end
		end)
		-- ROUTE_CHANGED(legs): a flight the route takes from, through or to a flight
		-- master the character may have on this continent brings the flight map
		-- notice (taxiMapNotice).
		ns.On("ROUTE_CHANGED", function(legs)
			if not F then return end
			local c = maybeFlightHere(legs)
			if c == nil or notices.taxiMap == c then return end
			notices.taxiMap = c
			if ns.IsLoggedIn() then GF.Layout() end
		end)
		-- A flight map opened: once Nav/Travel.lua has recorded its continent (its
		-- own handler), the flight map notice for it goes.
		ns.RegisterEvent("TAXIMAP_OPENED", function()
			if not (F and notices.taxiMap ~= nil) then return end
			ns.After(0, function()
				if ns.IsLoggedIn() then GF.Layout() end
			end)
		end)
		-- RIDING_MONEY: player's gold changed while a riding banner is pending; re-render
		-- so the "Take me there" button appears/disappears based on affordability.
		ns.On("RIDING_MONEY", function()
			if F and notices.riding and ns.IsLoggedIn() then GF.Layout() end
		end)
		-- CLASS_TRAINED(level): the character visited their class trainer; the
		-- reminder has done its job.
		ns.On("CLASS_TRAINED", function()
			if not F or not notices.train then return end
			notices.train = nil
			if ns.IsLoggedIn() then GF.Layout() end
		end)
		-- A trip (Nav.StartTrip) began or ended: its banner shows or goes.
		ns.On("NAV_TRIP", function()
			if F and ns.IsLoggedIn() then GF.Layout() end
		end)
		-- The arrow came onto a point of the player's own, or left one: its banner
		-- shows or goes. Laid out only when that changes, not on every target;
		-- looked at a frame later, once Journey.PlanTo has marked the point its own.
		local ownShown = false
		local function ownChanged()
			local own = ownPoint() ~= nil
			if own == ownShown then return end
			ownShown = own
			if F and ns.IsLoggedIn() then GF.Layout() end
		end
		ns.On("WAYPOINT_CHANGED", function() ns.After(0, ownChanged) end)
		-- The bags' free slots or their cheapest junk changed (QoL/Space.lua), or
		-- the gear offer did (QoL/Wear.lua): their banners come, change or go.
		ns.On("BAG_SPACE", function()
			if F and ns.IsLoggedIn() then GF.Layout() end
		end)
		ns.On("WEAR_OFFER", function()
			if F and ns.IsLoggedIn() then GF.Layout() end
		end)
	end

	-- The wheel's last notch settled: the window stays on the step it shows
	-- (a click on the step number).
	function GF.ScrubDone() scrubAt = nil end
end)
