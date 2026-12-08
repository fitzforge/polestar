-- Alerts & toasts: the options page for how each of Polestar's toasts looks
-- and moves (Options > Look > Alerts & toasts, key `alerts`), and its pinned
-- previews. The toasts' look itself is core (Polestar/UI/Toasts.lua,
-- UI.Toasts); this file is part of the settings window's addon.
--
--   UI.Toasts.Preview(view, tab)           the options' pinned preview, a band (UI.Preview.Band):
--                                          the tab's toast alone at its real size; "all"
--                                          (Essentials): the one its dropdown picks
--
-- Previews draw the toasts' own builders in a sandbox (Rares.Toast.NewCard,
-- Nav.alerts.NewBanner, ClassToast.NewCard, WhileHereToast.NewCard,
-- ClassCard.NewCard) fed made-up content: no event, no waypoint, no sound
-- unless the player presses Play. Nothing is built before the page shows;
-- nothing runs while it is hidden (a change then is applied when it shows).

local ns = Polestar
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L

local floor, max, min, format, type, ipairs, pairs, tonumber = math.floor, math.max, math.min, string.format, type, ipairs, pairs, tonumber

local TS = UI.Toasts
local Ref = W.Ref
local NEW = "0.3.8"
-- The transport alerts are guidance with no effect while Shortest Path
-- Forever guides (Nav/Handoff.lua): greyed out here, their home, and so in
-- every reference to them.
local function H(c) local Nav = ns.Nav; return Nav and Nav.HandoffOption and Nav.HandoffOption(c) or c end

local function stackOn() return ns.Get("toasts.stack") and true or false end

---------------------------------------------------------------------------
-- Previews
---------------------------------------------------------------------------

local function classChime()
	local CC = UI.ClassCard
	if ns.Get("ui.classCardSound") and CC and CC.GameSoundOn() then
		pcall(ns.PlaySound, (SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE) or 878, "SFX")
	end
end

-- Play: each toast's own sound, when it is on (and Polestar sounds are).
local SOUNDS = {
	rare = function()
		local R = ns.Rares
		if R and R.PlaySound then R.PlaySound() end
	end,
	transport = function()
		local A = ns.Nav and ns.Nav.alerts
		if ns.Get("nav.alertSound") and A and A.SOUND then ns.PlaySoundFile(A.SOUND.boat, "Master") end
	end,
	headsup = classChime,
	classcard = classChime,
	whilehere = function()
		local T = UI.WhileHereToast
		if ns.Get("behavior.whileHereSound") and T and T.SOUND then ns.PlaySoundFile(T.SOUND, "SFX") end
	end,
}

-- The made-up content each preview shows.
local function demoRare()
	local Lv = ns.Levels
	local p = Lv and Lv.Player and Lv.Player() or {}
	return { kind = "rare", id = 61, name = ns.Names.Or("npc", 61, "Thuros Lightfingers"), level = max(1, p.level or 10), elite = false, yards = 85,
		zone = ns.Names.Or("area", 12, "Elwynn Forest"), map = 1429, x = 50, y = 50, source = "preview" }
end

local function demoHeadsUp()
	local LT = UI.LevelTip
	local m = { icon = Theme.Media("icon-dungeon"), iconColor = "dungeon", titleColor = "text" }
	m.head = format(L["LEVEL %d · DUNGEON"], 18)
	m.facts = format(L["Level %d · Dungeon"], 18)
	m.title = format(L["%s is open to you"], ns.Names.Or("map", 36, "The Deadmines"))
	m.giver = format(L["%d quests to pick up"], 4) .. "  \194\183  " .. ns.Names.Or("area", 40, "Westfall")
	if LT and LT.Text then m.badge = ns.Upper(LT.Text(1.4)) end
	m.act = { label = L["Pick up the quests"] }
	m.more = { label = L["Open in Dungeons"] }
	m.off = { label = L["Turn these off"] }
	return m
end

local function demoClassCard()
	local p = ns.Levels and ns.Levels.Player and ns.Levels.Player() or {}
	local class = p.class or "WARLOCK"
	local name = UI.ClassName and UI.ClassName(class) or class
	return { class = class, head = format(L["%s · LEVEL %d"], ns.Upper(name), 10), title = L["The Binding"],
		learn = format(L["Learn %s"], L["Summon Voidwalker"]), badge = L["NEW PET"], icon = Theme.Media("icon-learn"),
		trip = ns.Names.Or("area", 14, "Durotar") .. "  \226\128\186  " .. ns.Names.Or("area", 1637, "Orgrimmar") .. "  \194\183  " .. format(L["%d steps"], 4) }
end

-- A flight path to learn on the way, 60 yards off.
local function demoWhileHere()
	return { t = "getfp", here = "flight", hereText = format(L["Learn the flight path at %s"], L["Menethil Harbor"]), yards = 60 }
end

-- Nav's alerts as this file loads (UI loads after Nav): a test client that
-- swaps ns.Nav for a stand-in later still reaches the banner's builder.
local NAV_ALERTS = ns.Nav and ns.Nav.alerts

-- The sandbox toast of each kind, built into `parent` and painted. -> frame
-- (nil: its module is not loaded), its own width and height.
local BUILD = {
	rare = function(parent)
		local T = ns.Rares and ns.Rares.Toast
		if not (T and T.NewCard) then return nil end
		local c = T.NewCard(parent)
		T.FillCard(c, demoRare())
		return c
	end,
	transport = function(parent)
		local A = ns.Nav and ns.Nav.alerts or NAV_ALERTS
		if not (A and A.NewBanner) then return nil end
		local c = A.NewBanner(parent)
		A.FillBanner(c, false, format(L["Boat to %s"], L["Menethil Harbor"]), format(L["Arrives in %s"], "0:24"), 0.8)
		return c
	end,
	headsup = function(parent)
		local T = UI.ClassToast
		if not (T and T.NewCard) then return nil end
		local c = T.NewCard(parent)
		T.FillCard(c, demoHeadsUp(), 340)
		return c
	end,
	whilehere = function(parent)
		local T = UI.WhileHereToast
		if not (T and T.NewCard) then return nil end
		local c = T.NewCard(parent)
		T.FillCard(c, demoWhileHere())
		return c
	end,
}

-- The relayout the toast's own look does after a change of type size, then
-- the card's paint for its demo again (a sandbox heads-up keeps its width).
local REFILL = {
	headsup = function(c) local T = UI.ClassToast; if T and c.psModel then T.FillCard(c, c.psModel, 340) end end,
}

-- A sandbox toast of `kind` built into parent and painted, as the previews
-- draw it (the Theme page's scene has two); nil when its module is not
-- loaded. TS.Refill: its paint again after a change of type size.
function TS.Sandbox(kind, parent) return BUILD[kind] and BUILD[kind](parent) end
function TS.Refill(kind, card)
	local fill = REFILL[kind]
	if fill then fill(card) end
end

-- What lights each toast with a setting's row: its whole card (scale,
-- opacity, ground, border, when and how long it shows), its lines (type),
-- Play (its sound, and the entrance Play runs again).
local CARD_KEYS = { "scale", "alpha", "bgAlpha", "bg", "borderSize", "border", "enter", "speed" }
local OWN_KEYS = {
	rare = { card = { "rares.alerts", "rares.toastSeconds", "rares.treasureAlerts", "rares.combatAlerts",
		"toasts.stack", "toasts.growth", "toasts.spacing", "toasts.max" }, play = { "rares.soundKit", "rares.sound" } },
	transport = { card = { "nav.alerts", "nav.alertBanner", "toasts.transport.linger", "toasts.stack", "toasts.growth", "toasts.spacing" },
		play = { "nav.alertSound", "nav.alertFlash" } },
	headsup = { card = { "dungeons.headsUp", "toasts.headsup.seconds", "toasts.headsup.place", "toasts.headsup.compact", "ui.classCardSound" } },
	whilehere = { card = { "behavior.whileHerePopups", "behavior.whileHereToast", "toasts.whilehere.seconds", "toasts.stack", "toasts.growth", "toasts.spacing" },
		play = { "behavior.whileHereSound" } },
}
-- The row a click on the toast jumps to; else its Scale (toasts.<kind>.scale).
-- The While you're here toast wears the shared look: no look rows of its own.
local CARD_HOT = { whilehere = "behavior.whileHereToast" }

local function lightCard(s, kind, card, play)
	local t, k = card.psToast, "toasts." .. kind .. "."
	for _, key in ipairs(CARD_KEYS) do s:Light(k .. key, card) end
	s:Light(k .. "titleSize", unpack(#t.titles > 0 and t.titles or { card }))
	s:Light(k .. "bodySize", unpack(#t.bodies > 0 and t.bodies or { card }))
	local own = OWN_KEYS[kind] or {}
	for _, key in ipairs(own.card or {}) do s:Light(key, card) end
	for _, key in ipairs(own.play or {}) do s:Light(key, play or card) end
	if play then
		s:Light(k .. "enter", play)
		s:Light(k .. "speed", play)
	end
end

-- A toast as a part of band f: its sandbox card (nil: its module is not
-- loaded), lit and clickable; part.size() -> its size in band units at its
-- real size (its Scale on the game's UI scale; the heads-up card's on the
-- guide window's scale too, as it sits on the window); part.place(left,
-- top, k), its place its entrance's (Anim.Anchor). part.hots: its hotspots.
local function toastPart(f, kind, play)
	local card = BUILD[kind] and BUILD[kind](f)
	if not card then return nil end
	card:Show()
	local t, k = card.psToast, "toasts." .. kind .. "."
	local part = { card = card, kind = kind }
	part.hots = { f:Hot(card, CARD_HOT[kind] or k .. "scale"), f:Hot(t.titles[1], k .. "titleSize"), f:Hot(t.bodies[1], k .. "bodySize") }
	lightCard(f, kind, card, play)
	local k0 = 1
	function part.size()
		TS.ApplyLook(card, true)
		TS.Refill(kind, card)
		if not Anim.IsRunning(card, "alpha") then card:SetAlpha(TS.Alpha(kind)) end
		k0 = TS.Scale(kind) * f:TrueScale()
		if kind == "headsup" then k0 = k0 * (tonumber(ns.Get("ui.scale")) or 1) end
		return card:GetWidth() * k0, card:GetHeight() * k0
	end
	function part.place(left, top, k)
		local g = k0 * k
		card.psBandScale = g
		card:SetScale(g)
		Anim.Anchor(card, "TOPLEFT", f, "TOPLEFT", UI.Preview.Snap(card, left / g), UI.Preview.Snap(card, -top / g))
	end
	function part.show(on)
		card:SetShown(on)
		for _, h in pairs(part.hots) do h:SetShown(on) end
	end
	return part
end

-- The class quest card as a part of band f: on its guide-window ground, as
-- the guide window draws it, at the window's scale (its ground and opacity
-- are the window's).
local CARD_W = 360
local function classPart(f, play)
	local CC = UI.ClassCard
	if not (CC and CC.NewCard) then return nil end
	local ground = CreateFrame("Frame", nil, f)
	ground.psGuide = true
	Theme.Skin(ground, "window")
	local card = CC.NewCard(ground)
	local part = { card = card, ground = ground, kind = "classcard" }
	local demo = demoClassCard()
	-- Its type sizes, as the guide window's card has them.
	TS.Attach("classcard", card, { titles = { card.Title }, bodies = { card.Head, card.Learn, card.Trip, card.Only }, inline = true, sandbox = true })
	part.hots = { f:Hot(card.Glow, "toasts.classcard.glow"), f:Hot(card.Stripe, "toasts.classcard.stripe"),
		f:Hot(card.Title, "toasts.classcard.titleSize"), f:Hot(card.Trip, "toasts.classcard.bodySize") }
	f:Light("toasts.classcard.mode", card)
	f:Light("toasts.classcard.glow", card)
	f:Light("toasts.classcard.stripe", card.Stripe)
	f:Light("toasts.classcard.titleSize", card.Title)
	f:Light("toasts.classcard.bodySize", card.Head, card.Learn, card.Trip, card.Only)
	f:Light("toasts.classcard.shine", card, play)
	f:Light("toasts.classcard.note", card.Only)
	f:Light("ui.classCardSound", play or card)
	local k0, h = 1, 0
	function part.size()
		TS.ApplyLook(card)
		h = CC.FillDemo(card, demo, CARD_W)
		ground:SetSize(CARD_W, h)
		k0 = (tonumber(ns.Get("ui.scale")) or 1) * f:TrueScale()
		return CARD_W * k0, h * k0
	end
	function part.place(left, top, k)
		local g = k0 * k
		ground:SetScale(g)
		ground:ClearAllPoints()
		ground:SetPoint("TOPLEFT", f, "TOPLEFT", UI.Preview.Snap(ground, left / g), UI.Preview.Snap(ground, -top / g))
	end
	function part.show(on)
		ground:SetShown(on)
		for _, b in pairs(part.hots) do b:SetShown(on) end
	end
	return part
end

-- The settings a toast's band repaints on.
local WATCH = { "toasts", "rares.", "nav.alert", "dungeons.headsUp", "ui.", "behavior.whileHere" }

-- A single alert's tab: its toast alone, and Play (the entrance again, and
-- its sound while that is on; the class card's shine and chime).
local function singleBand(view, kind)
	local part
	local f = UI.Preview.Band(view, { watch = WATCH, play = function()
		if not part then return end
		if kind == "classcard" then
			local CC = UI.ClassCard
			if CC and CC.Shine then CC.Shine(part.card) end
			classChime()
			return
		end
		local card = part.card
		TS.Enter(kind, card, kind == "headsup" and card:GetHeight() or 18, kind == "transport" and Anim.FAST or Anim.SLOW * 1.5)
		local sound = SOUNDS[kind]
		if sound then sound() end
	end })
	if kind == "classcard" then part = classPart(f, f.Play) else part = toastPart(f, kind, f.Play) end
	f.Card, f.Ground2 = part and part.card, part and part.ground
	if not part then return f end
	function f:Content()
		local w, h = part.size()
		return w, h, part.place
	end
	return f
end

-- Essentials: the alert its dropdown picks, alone; with Line up alerts on,
-- the rare alert and the transport banner in their line (one under the
-- other, the line's spacing apart, growing as set).
local PICKS = {
	{ value = "rare", label = L["Rare alert"] }, { value = "transport", label = L["Transport alert"] },
	{ value = "headsup", label = L["Heads-up card"] }, { value = "classcard", label = L["Class quest card"] },
}
local LINED = { rare = true, transport = true }

local function essentialsBand(view)
	local parts, choices, pick = {}, {}, nil
	local f = UI.Preview.Band(view, { watch = WATCH, picker = {
		choices = choices, get = function() return pick end, set = function(v) pick = v end } })
	for _, c in ipairs(PICKS) do
		local part = c.value == "classcard" and classPart(f) or toastPart(f, c.value)
		if part then
			parts[c.value] = part
			choices[#choices + 1] = c
		end
	end
	pick = choices[1] and choices[1].value
	f.Parts = parts
	f.Pick = function(v)
		if v ~= nil then pick = v end
		return pick
	end
	if not pick then return f end
	function f:Content()
		local list = { parts[pick] }
		if LINED[pick] and stackOn() then
			-- The line, as it stands on screen: newest at the top growing
			-- down, at the bottom growing up.
			list = {}
			for _, kind in ipairs({ "rare", "transport" }) do list[#list + 1] = parts[kind] end
			if ns.Get("toasts.growth") == "up" and #list == 2 then list[1], list[2] = list[2], list[1] end
		end
		local shown = {}
		for _, p in ipairs(list) do shown[p] = true end
		for _, p in pairs(parts) do p.show(shown[p] and true or false) end
		local gap = tonumber(ns.Get("toasts.spacing")) or 8
		local sizes, w, h = {}, 0, 0
		for i, p in ipairs(list) do
			local pw, ph = p.size()
			sizes[i] = { pw, ph }
			w, h = max(w, pw), h + ph + (i > 1 and gap or 0)
		end
		return w, h, function(left, top, k)
			local y = top
			for i, p in ipairs(list) do
				p.place(left + (w - sizes[i][1]) * k / 2, y, k)
				y = y + (sizes[i][2] + gap) * k
			end
		end
	end
	return f
end

-- tab: "rare" | "transport" | "headsup" | "classcard" | "whilehere" | "all"
function TS.Preview(view, tab)
	if tab == "all" then return essentialsBand(view) end
	return singleBand(view, tab)
end

---------------------------------------------------------------------------
-- The options page
---------------------------------------------------------------------------

if not ns.RegisterOptions then return end

local PAGE = L["Alerts & toasts"]
local function pct(v) return floor(v * 100 + 0.5) .. "%" end
local function secs(v) return format(L["%d s"], floor(v + 0.5)) end
local function px(v) return format(L["%d px"], floor(v + 0.5)) end

local function register(spec)
	spec.page, spec.key, spec.icon, spec.order, spec.group = PAGE, "alerts", "bolt", 26, "look"
	local ok, err = ns.RegisterOptions(spec)
	if not ok and geterrorhandler then geterrorhandler()(err) end
end

-- The card every toast has, in its anatomy's order: size and opacity, its
-- ground and border (each with its colour), its type, its entrance. The
-- class quest card, inside the guide window, has its type alone, in its own
-- section (TS.TextRows).
local function textRows(k, what)
	return {
		{ kind = "slider", key = k .. "titleSize", label = L["Title size"], min = 0.7, max = 1.6, step = 0.05, format = pct, new = NEW,
			help = L["The size of its title against Polestar's text size."],
			search = "font size, title, heading, bigger text, smaller text, readability, " .. what },
		{ kind = "slider", key = k .. "bodySize", label = L["Text size"], min = 0.7, max = 1.6, step = 0.05, format = pct, new = NEW,
			help = L["The size of its other lines against Polestar's text size."],
			search = "font size, body, lines, bigger text, smaller text, readability, " .. what },
	}
end

local function cardSection(tab, kind, what, opts)
	opts = opts or {}
	local k = "toasts." .. kind .. "."
	local card = {}
	for _, c in ipairs(opts.lead or {}) do card[#card + 1] = c end
	for _, c in ipairs({
		{ kind = "slider", key = k .. "scale", label = L["Scale"], min = 0.5, max = 2, step = 0.05, format = pct, new = NEW,
			help = format(L["The whole %s, larger or smaller."], what) .. (opts.scaleNote or ""),
			search = "size, bigger, larger, smaller, scale, huge, tiny, zoom, " .. what },
		{ kind = "slider", key = k .. "alpha", label = L["Opacity"], min = 0.2, max = 1, step = 0.05, format = pct, new = NEW,
			help = format(L["How solid the %s is, text and all."], what),
			search = "opacity, transparency, alpha, see through, faint, fade, " .. what },
		{ kind = "slider", key = k .. "bgAlpha", label = L["Background"], min = 0, max = 1, step = 0.05, format = pct, new = NEW,
			help = L["Its background's opacity against every Polestar window's (Theme), and its own colour (the swatch). 0 leaves the text on the world."],
			search = "background, backing, ground, transparent, see through, opacity, colour, tint, " .. what,
			extras = {
				{ kind = "color", key = k .. "bg", label = L["Background colour"], new = NEW,
					help = L["Its own background colour; the theme's when reset."],
					search = "background colour, backing, ground, tint, " .. what,
					shown = function() return Theme.Color("bg") end, source = function() return L["Theme"] end },
			} },
		{ kind = "slider", key = k .. "borderSize", label = L["Border"], min = 0, max = 4, step = 1, new = NEW,
			format = function(v) return v < 0.5 and L["Theme"] or px(v) end,
			help = L["Its border's thickness in screen pixels (Theme: the windows' own), and its own colour (the swatch), shown even with the windows' border off."],
			search = "border, thickness, width, outline, edge, frame colour, " .. what,
			extras = {
				{ kind = "color", key = k .. "border", label = L["Border colour"], new = NEW,
					help = L["A border of its own colour, even with the windows' border off; the theme's when reset."],
					search = "border colour, outline, edge, frame colour, " .. what,
					shown = function() return Theme.Color("windowBorder") end, source = function() return L["Theme"] end },
			} },
	}) do card[#card + 1] = c end
	for _, c in ipairs(textRows(k, what)) do card[#card + 1] = c end
	card[#card + 1] = { kind = "dropdown", key = k .. "enter", label = L["Entrance"], new = NEW,
		help = L["How it comes in: slides into place as it fades in, only fades in, or simply appears. Reduce motion (Theme) keeps slides to a fade."],
		search = "animation, slide, fade, pop, motion, appear, entrance, " .. what,
		choices = { { value = "slide", label = L["Slide in"] }, { value = "fade", label = L["Fade in"] }, { value = "none", label = L["Appear"] } } }
	card[#card + 1] = { kind = "slider", key = k .. "speed", label = L["Speed"], min = 0.25, max = 3, step = 0.25, format = pct, new = NEW,
		help = L["How fast it comes in and goes, against Polestar's own pace."],
		search = "animation speed, slow, fast, quick, motion, " .. what,
		disabled = function() return TS.Get(kind, "enter") == "none" end }
	for _, c in ipairs(opts.tail or {}) do card[#card + 1] = c end
	register({ tab = tab, section = L["Card"], preview = opts.preview, controls = card, move = opts.move })
end

local function raresOff() return not (ns.Get("rares.enabled") and ns.Get("rares.alerts")) end
-- Each sound with its speaker in the list: heard there without picking it.
local function rareSounds()
	local out = {}
	for i, s in ipairs(ns.Rares and ns.Rares.SOUNDS or {}) do out[i] = { value = s.value, label = s.label, preview = ns.Rares.PlaySoundOf } end
	return out
end
local function rares() return ns.Rares end

-- Rare alert: when it comes, its card, then the line the alerts may share.
-- When it comes: references to the alert's rows on Discovery > Rares (their
-- home, with Rares' own switch).
local RARE = L["Rare alert"]
register({ tab = RARE, section = L["Rare alert"], preview = function(view) return TS.Preview(view, "rare") end,
	subtitle = L["The rare alert, the transport banner, the heads-up card and the class quest card: their size, look, motion, sound and time on screen."],
	toggle = Ref("toggle", "rares.alerts", { label = L["Alert for rares"], needs = rares }),
	controls = {
		Ref("slider", "rares.toastSeconds", { label = L["Stays for"], format = secs, disabled = raresOff, needs = rares }),
		Ref("toggle", "rares.treasureAlerts", { label = L["Treasures"], disabled = raresOff, needs = rares }),
		Ref("dropdown", "rares.soundKit", { label = L["Sound"], needs = rares,
			disabled = function() return raresOff() or not ns.Get("rares.sound") end,
			extras = { Ref("toggle", "rares.sound", { label = L["Play a sound"] }) } }),
		Ref("toggle", "rares.combatAlerts", { label = L["Alert in combat"], disabled = raresOff, needs = rares }),
	} })
-- Where it goes: the movers (the line every alert may share is on Essentials).
cardSection(RARE, "rare", L["rare alert"], { tail = {
	{ kind = "button", button = L["Move"], label = L["Placement"], new = NEW,
		help = L["Move the alerts (or their line) on the screen in unlock mode, as /polestar unlock does."],
		search = "move, position, place, drag, unlock, anchor, alerts",
		needs = function() return ns.Movers and ns.Movers.Unlock end,
		onClick = function() UI.Options.MoveFrame("rareAlert") end },
} })

-- Heads-up card
local HEADS = L["Heads-up card"]
cardSection(HEADS, "headsup", L["heads-up card"], { scaleNote = " " .. L["It sits on the guide window, at the window's scale times this."],
	preview = function(view) return TS.Preview(view, "headsup") end, lead = {
	{ kind = "slider", key = "toasts.headsup.seconds", label = L["Stays for"], min = 0, max = 120, step = 5, new = NEW,
		format = function(v) return v < 1 and L["Never"] or secs(v) end,
		help = L["The card for a class quest or a dungeon that opened up stays on the guide window until you answer it; set a time and it goes by itself, as Later does."],
		search = "duration, how long, seconds, dismiss, timeout, class quest, dungeon, heads up" },
	-- Its home is Discovery > Lookup, with the dungeon journal's switch.
	Ref("toggle", "dungeons.headsUp", { label = L["Dungeons"], disabled = function() return not ns.Get("dungeons.enabled") end }),
	{ kind = "dropdown", key = "toasts.headsup.place", label = L["Where it shows"], new = NEW,
		help = L["Where the card goes: on the guide window's top edge (under the window when the screen has no room above), under its bottom edge (over it when there is no room below), or on a spot of its own that you move with Move frames."],
		search = "position, place, where, above, below, under, over the tracker, detach, detached, own spot, move, heads up, card, class quest, dungeon, suggestion",
		choices = { { value = "above", label = L["Above the window"] }, { value = "below", label = L["Below the window"] },
			{ value = "free", label = L["Its own spot"] } } },
	{ kind = "toggle", key = "toasts.headsup.compact", label = L["Compact card"], new = NEW,
		help = L["One line: its icon, its title and its button. Hover it for the rest; its other choices are in its menu."],
		search = "compact, small, smaller, slim, one line, minimal, heads up, card, class quest, dungeon, suggestion" },
	{ kind = "button", button = L["Move"], label = L["Its spot"], new = NEW,
		help = L["Move the card in unlock mode, as /polestar unlock does. With Place on Its own spot."],
		search = "move, position, drag, unlock, own spot, heads up, card",
		disabled = function() return TS.Get("headsup", "place") ~= "free" end,
		needs = function() return ns.Movers and ns.Movers.Unlock end,
		onClick = function() UI.Options.MoveFrame("headsUp") end },
} })

-- Transport alert: the alerts' home (Guide > Arrow & routes shows a
-- reference to the switch).
local TRANSPORT = L["Transport alert"]
local function bannerOff() return not (ns.Get("nav.alerts") and ns.Get("nav.alertBanner")) end
register({ tab = TRANSPORT, section = L["Transport alert"], preview = function(view) return TS.Preview(view, "transport") end,
	toggle = H({ kind = "toggle", key = "nav.alerts", label = L["Transport alerts"],
		search = "boat, ship, zeppelin, tram, transport, departure, arrival, warning",
		help = L["Before your boat, zeppelin or tram comes in: 30 seconds ahead at the dock, 20 before the next stop on board. Never for lifts or in combat."] }),
	controls = {
		H({ kind = "toggle", key = "nav.alertBanner", label = L["Banner"],
			search = "banner, card, countdown, popup, show a banner",
			help = L["A small card near the top of the screen with a countdown. Click it to dismiss."] }),
		{ kind = "slider", key = "toasts.transport.linger", label = L["Stays after"], min = 0, max = 30, step = 1, format = secs, new = NEW, disabled = bannerOff, child = true,
			help = L["How long the banner stays once the boat, zeppelin or tram is in. Click it to dismiss it sooner."],
			search = "duration, how long, seconds, time on screen, linger, stays, banner" },
		Ref("toggle", "nav.alertSound", { label = L["Sound"] }),
		H({ kind = "toggle", key = "nav.alertFlash", label = L["Flash taskbar"],
			search = "flash, taskbar, background, alt tab, flash the taskbar icon",
			help = L["The game's icon flashes while the game is in the background."] }),
	} })
cardSection(TRANSPORT, "transport", L["transport banner"], { move = "transportAlert" })

-- Class quest card (in the guide window: its scale, ground and opacity are the window's)
local CARD = L["Class quest card"]
local card = {
	{ kind = "dropdown", key = "toasts.classcard.mode", label = L["Show"], new = NEW,
		help = L["The whole card, a smaller one with no trip or note, or none: the quest's accept is then a row like any other. Full turns compact with the window."],
		search = "show, hide, off, compact, small, smaller, slim, size, class quest card",
		choices = { { value = "full", label = L["Full"] }, { value = "compact", label = L["Compact"] }, { value = "off", label = L["Off"] } } },
	{ kind = "slider", key = "toasts.classcard.glow", label = L["Glow"], min = 0, max = 2, step = 0.1, format = pct, new = NEW,
		help = L["The class colour's soft glow across the card."],
		search = "glow, class colour, brightness, highlight, class quest card" },
	{ kind = "slider", key = "toasts.classcard.stripe", label = L["Stripe"], min = 0, max = 10, step = 1, new = NEW,
		format = function(v) return v < 0.5 and L["Off"] or px(v) end,
		help = L["The class colour's stripe down its left edge."],
		search = "stripe, edge, bar, class colour, thickness, class quest card" },
}
for _, c in ipairs(textRows("toasts.classcard.", L["class quest card"])) do card[#card + 1] = c end
for _, c in ipairs({
	{ kind = "toggle", key = "toasts.classcard.shine", label = L["Shine"], new = NEW,
		help = L["A band of light crosses the card the first time a chain's card shows."],
		search = "shine, animation, flash, sparkle, motion, class quest card" },
	{ kind = "toggle", key = "toasts.classcard.note", label = L["Note"], new = NEW,
		help = L["The line under the trip: only you see the card, and the guide carries the quest."],
		search = "note, only you see this, text, line, hint, class quest card" },
	Ref("toggle", "ui.classCardSound", { label = L["Card chime"] }),
}) do card[#card + 1] = c end
register({ tab = CARD, section = L["Card"], preview = function(view) return TS.Preview(view, "classcard") end, controls = card })

-- Guide window: the popups the guide puts up outside the window. While
-- you're here's switch for all of them is homed here; its rows, the guide's
-- reminders and the level-up cards are references to their homes (Guide,
-- Sounds, Quality of Life). The class quest card has its tab above, the
-- rare, transport and dungeon alerts theirs and Essentials' Alerts.
local GUIDE = L["Guide window"]
-- One switch for every popup of While you're here outside the window (the
-- toast, its chime, the map and minimap pins); the rows under it follow it.
register({ tab = GUIDE, tabIcon = "bell", section = L["While you're here"], preview = function(view) return TS.Preview(view, "whilehere") end,
	toggle = { kind = "toggle", key = "behavior.whileHerePopups", label = L["While you're here popups"], new = "0.4.5",
		help = L["The toast and chime for a new suggestion, and its pins on the map and minimap. The window's While you're here stays."],
		search = "while you're here, popups, toast, chime, sound, map pins, minimap pins, ping, suggestions, hide popups, notifications, guide window" },
	controls = {
		Ref("toggle", "behavior.whileHereToast"),
		Ref("slider", "toasts.whilehere.seconds"),
		Ref("toggle", "behavior.whileHereSound", { label = L["Sound"] }),
	} })
register({ tab = GUIDE, section = L["Leveling"], controls = {
	Ref("dropdown", "behavior.trainReminder"),
	Ref("toggle", "qol.levelUpSpells"),
	Ref("toggle", "qol.oldRanks"),
	Ref("toggle", "qol.ridingReminder"),
} })

---------------------------------------------------------------------------
-- Essentials (the page's lead tab): four ways the alerts can be, as picture
-- cards; All alerts, the line every alert may share (its home: it lines up
-- the rare alert, the transport banner and While you're here alike); then
-- the settings players change most, each a reference to its row on the
-- alerts' own tabs.
---------------------------------------------------------------------------

local ESSENTIALS = L["Essentials"]
-- The line's details behind the cog; they only matter with it on.
local function allAlerts()
	register({ tab = ESSENTIALS, section = L["All alerts"], controls = {
		{ kind = "toggle", key = "toasts.stack", label = L["Line up alerts"], new = NEW, info = true,
			help = L["The rare alert, the transport banner and While you're here line up one under the other from one place, instead of each at its own place where they can overlap. Which way they grow, the gap and how many: the cog."],
			search = "stack, stacking, line up, overlap, column, list, grow, anchor, position, rare alert, all alerts",
			more = {
				{ kind = "dropdown", key = "toasts.growth", label = L["New alerts go"], new = NEW,
					disabled = function() return not stackOn() end,
					help = L["Below: the line hangs from its top and grows down. Above: it stands on its bottom and grows up."],
					search = "growth, direction, grow up, grow down, stack direction",
					choices = { { value = "down", label = L["Below"] }, { value = "up", label = L["Above"] } } },
				{ kind = "slider", key = "toasts.spacing", label = L["Spacing"], min = 0, max = 40, step = 1, format = px, new = NEW,
					disabled = function() return not stackOn() end,
					help = L["The gap between two alerts in the line."],
					search = "spacing, gap, padding, distance, stack" },
				{ kind = "slider", key = "toasts.max", label = L["At most"], min = 1, max = 3, step = 1, format = "%d", new = NEW,
					disabled = function() return not stackOn() end,
					help = L["How many alerts the line shows at once; a new one sends the oldest away."],
					search = "maximum, max shown, how many, limit, stack" },
			} },
	} })
end

local O = UI.Options
if O and O.PresetCards and O.Ref then
	local R = O.Ref
	local LOOKED = { "rare", "transport", "headsup" } -- the alerts with a look of their own
	-- A preset's card: the rare alert as the preset paints it (its own card
	-- code, Rares' NewCard and TS.ApplyLook, at a share of its scale so a
	-- bigger one shows bigger), the transport banner under it while alerts
	-- line up, and a Silent chip while no alert makes a sound.
	local function drawAlertCard(art, _, values)
		local cw, ch = art:GetWidth(), art:GetHeight()
		if not (cw and cw > 0) then cw = W.CARD_W - 2 end
		if not (ch and ch > 0) then ch = W.CARD_ART end
		if art.psBuilt == nil then
			W.Fill(art, "scrim", "BACKGROUND", -6)
			art.psRare, art.psBoat = BUILD.rare(art), BUILD.transport(art)
			art.psSilent = W.Chip(art)
			W.SetChip(art.psSilent, L["Silent"], "muted")
			art.psBuilt = true
		end
		local rare, boat = art.psRare, art.psBoat
		O.WithSettings(values, function()
			local lined = ns.Get("toasts.stack") and true or false
			local silent = not (ns.Get("rares.sound") or ns.Get("nav.alertSound") or ns.Get("behavior.whileHereSound"))
			art.psSilent:ClearAllPoints()
			art.psSilent:SetPoint("BOTTOMRIGHT", art, "BOTTOMRIGHT", -6, 6)
			art.psSilent:SetShown(silent)
			local list = { rare }
			if lined and boat then list[2] = boat end
			if boat then boat:SetShown(lined) end
			local gap = (tonumber(ns.Get("toasts.spacing")) or 8)
			local total, sizes = 0, {}
			for i, c in ipairs(list) do
				if c then
					TS.ApplyLook(c, true)
					local kind = i == 1 and "rare" or "transport"
					local k = 0.34 * TS.Scale(kind)
					sizes[i] = { k, c:GetWidth() * k, c:GetHeight() * k }
					total = total + sizes[i][3] + (i > 1 and gap * 0.34 or 0)
				end
			end
			-- Fitted to the card when the column would not fit.
			local fit = 1
			for _, s in pairs(sizes) do fit = min(fit, (cw - 12) / max(1, s[2])) end
			fit = min(fit, (ch - 10) / max(1, total))
			local y = (ch - total * fit) / 2
			for i, c in ipairs(list) do
				if c and sizes[i] then
					local s = sizes[i]
					c:SetScale(max(0.05, s[1] * fit))
					c:SetAlpha(TS.Alpha(i == 1 and "rare" or "transport"))
					c:ClearAllPoints()
					c:SetPoint("TOP", art, "TOP", 0, -(y / (s[1] * fit)))
					c:Show()
					y = y + s[3] * fit + gap * 0.34 * fit
				end
			end
		end)
	end
	local quiet = { ["rares.sound"] = false, ["nav.alertSound"] = false, ["nav.alertFlash"] = false, ["behavior.whileHereSound"] = false,
		["ui.classCardSound"] = false }
	local large = {}
	for _, k in ipairs(LOOKED) do
		quiet["toasts." .. k .. ".enter"] = "fade"
		large["toasts." .. k .. ".scale"], large["toasts." .. k .. ".titleSize"], large["toasts." .. k .. ".bodySize"] = 1.25, 1.15, 1.15
	end
	local PRESETS = {
		{ value = "polestar", label = L["Polestar"], set = {}, draw = drawAlertCard },
		{ value = "quiet", label = L["Quiet"], set = quiet, draw = drawAlertCard,
			help = L["No sounds and no taskbar flash; the alerts fade in instead of sliding."] },
		{ value = "large", label = L["Large"], set = large, draw = drawAlertCard,
			help = L["Every alert and card bigger, its text with it."] },
		{ value = "lined", label = L["Lined up"], set = { ["toasts.stack"] = true }, draw = drawAlertCard,
			help = L["The rare alert, the transport banner and While you're here line up one under the other."] },
	}
	register({ tab = ESSENTIALS, lead = true, section = L["Presets"], preview = function(view) return TS.Preview(view, "all") end,
		controls = { O.PresetCards({ presets = PRESETS }) } })
	allAlerts()
	register({ tab = ESSENTIALS, section = L["Alerts"], jump = { tab = RARE, section = L["Rare alert"] }, controls = {
		R("toggle", "rares.alerts", { label = L["Rares"] }), R("toggle", "nav.alerts", { label = L["Transport"] }),
		R("toggle", "dungeons.headsUp", { label = L["Dungeons"] }),
	} })
	register({ tab = ESSENTIALS, section = L["Sound"], jump = { tab = RARE, section = L["Rare alert"] }, controls = {
		R("dropdown", "rares.soundKit"), R("toggle", "nav.alertSound", { label = L["Transport sound"] }),
		R("toggle", "ui.classCardSound", { label = L["Card chime"] }),
	} })
else
	allAlerts()
end
