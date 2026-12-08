-- The end of a leveling guide (PolestarGuideEnd): with behavior.guideEnd
-- "ask" (the default) the Engine does not load the next guide by itself; it
-- fires GUIDE_END once per guide per character when the guide's last step is
-- done (Core/Engine.lua, Own.noteEnd) and this window, centred on the screen,
-- says so and offers what comes next.
--
-- It wears the route choice window's chrome (UI/RouteChoice.lua): the gold
-- rim on top (W.Rim), a night header (the band, and in the house style a
-- gradient and the haze) with the Polestar emblem centred in its soft accent
-- glow and the star's bright centre (emblem-hot, as on the hub), then the
-- heading in the hero font, the guide's name and levels in the accent:
-- "You've completed Durotar (1–12)". The window is the moment and the
-- decision, nothing more (Fitz, 2026-12-06): under the heading "Next: The
-- Barrens (12–16)" and where the character stands against that guide's
-- levels (GE.Standing, #4836): "Level 11.4: right on time" from a level
-- under its start through its top level, "1.5 levels ahead" past that, "2.3
-- levels behind: the next guide's quests will be harder" further under its
-- start. No painting and no quest lists: the guide window's Guide complete
-- page behind it shows the next guide's card and the quests carried on
-- (UI/GuideFramePlayNext.lua), so the two never say the same thing twice.
-- The footer holds Close and, with a next guide, Start The Barrens on its
-- right, the main action (Engine.StartNext, #4836): the window is the one in
-- front of the player at the end. The guide window offers it too, for a
-- player who closed this one: its complete page. A route choice or the
-- route's end keeps the one button.
-- It opens for the guide in the tab the player is in: a guide that ends in
-- another tab (worked on in the background, the player in Free mode or
-- another guide) waits until the player switches to that tab, for the
-- session (its complete page says it either way).
-- The header ✕ and Esc close it like Close (or Back to step 13). It fades in with a
-- small rise (Theme/Anim.lua; only the fade under ui.reduceMotion), plays
-- the quest-complete chime for an end when the game's sound is on, can be
-- dragged by its header and waits for a fight to end before it opens.
--
-- Colours are Theme tokens only (the name's shadow in shade), repainted on a
-- scheme change. Built on first use; nothing runs while it is hidden.
--
--   UI.GuideEnd.Show(info) -> shown        info: GUIDE_END's (Engine)
--   UI.GuideEnd.Hide(), .Start(), .Later(), .IsShown(), .frame

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L
local floor, format = math.floor, string.format

local GE = {}
UI.GuideEnd = GE

local WIDTH = 460
local PAD = 24
-- The emblem and the footer; the house look's own (Theme.House "endEmblem",
-- "dialogFoot", on the 4-point rhythm) read as the window is laid out.
local EMBLEM = 44
local EMBLEM_Y = 26 -- the emblem's top below the header's
local HEAD_BOTTOM = 24 -- under the heading's last line
local FOOT_H = 60
local RISE = 12 -- the entrance's rise, in pixels

local F -- the window
local shown -- the model on screen
local waiting -- an end to show once combat ends or the player is logged in
local later = {} -- guideId -> GUIDE_END's info: an end in a tab the player is not in, shown when they switch to it

local function Engine() return ns.Engine end

local function inCombat()
	return InCombatLockdown and InCombatLockdown() or false
end

-- How far under the next guide's start still reads as on time (a level: the
-- route brings players to a guide about then; a player at 40.9 for a guide
-- from 41 is right on time).
GE.ON_TIME = 1

-- Where character p (Levels.Player) stands against guide g's levels
-- (Guides.Levels, as its label prints them), in tenths of a level, floored
-- as the guide window writes a level (GF.LevelText: 40.88 is 40.8):
-- { kind = "onTime" | "ahead" | "behind", level (tenths), by (tenths past
-- its top level's end: 12-17 is level 17.9 too, or under its start) }, or
-- nil (level 60, the XP not readable, a guide without levels).
function GE.Standing(g, p)
	local Levels = ns.Levels
	if not (g and Levels) then return nil end
	p = p or Levels.Player()
	local lo, hi = ns.Guides.Levels(g)
	local level, xp, xpMax = p and p.level, p and p.xp, p and p.xpMax
	if type(lo) ~= "number" or type(level) ~= "number" or level >= Levels.MAX_LEVEL then return nil end
	if type(xpMax) ~= "number" or xpMax <= 0 or type(xp) ~= "number" then return nil end
	local tenths = level * 10 + floor(math.min(math.max(xp / xpMax, 0), 0.99) * 10)
	hi = type(hi) == "number" and hi or lo
	if tenths > (hi + 1) * 10 then return { kind = "ahead", level = tenths, by = tenths - (hi + 1) * 10 } end
	if tenths >= (lo - GE.ON_TIME) * 10 then return { kind = "onTime", level = tenths } end
	return { kind = "behind", level = tenths, by = lo * 10 - tenths }
end

-- Tenths of a level as written: "41", "40.9".
local function tenthsText(t)
	if t % 10 == 0 then return format("%d", t / 10) end
	return ns.Decimal(t / 10, 1)
end

-- The standing's line, and whether it warns.
function GE.StandingText(st)
	if not st then return nil end
	if st.kind == "onTime" then return format(L["Level %s: right on time"], tenthsText(st.level)) end
	if st.kind == "ahead" then
		if st.by == 10 then return L["1 level ahead"] end
		return format(L["%s levels ahead"], tenthsText(st.by))
	end
	return format(L["%s levels behind: the next guide's quests will be harder"], tenthsText(st.by)), true
end

-- What the window says for GUIDE_END's info, or nil (no such guide).
function GE.Model(info)
	local G, E = ns.Guides, Engine()
	local g = info and info.guideId and G and G.Get(info.guideId)
	if not g then return nil end
	local m = { id = g.id, label = UI.GuideLabel(g) }
	local choice = info.choose and E and E.GetRouteChoice and E.GetRouteChoice(g.id)
	if choice and #choice.options >= 2 then
		m.choose = true
	else
		local nextGuide = info.next and G.Get(info.next)
		if nextGuide then
			m.next = nextGuide
			m.nextLabel = UI.GuideLabel(nextGuide)
			m.standing = GE.Standing(nextGuide)
		end
	end
	return m
end

---------------------------------------------------------------------------
-- Window
---------------------------------------------------------------------------

-- The heading, the guide in the accent (rebuilt on a theme change). When it
-- wraps and the sentence ends with the guide, the break goes before the
-- guide so its name stays on one line ("…the end of" / "Dun Morogh (1–12)").
local function paintTitle(fs)
	local m = shown
	if not m then return end
	local name = "|c" .. Theme.Hex("accent") .. m.label .. "|r"
	local pattern = L["You've completed %s"]
	fs:SetText(format(pattern, name))
	if fs.GetNumLines and fs:GetNumLines() > 1 and pattern:find(" %%s$") then
		fs:SetText(format((pattern:gsub(" %%s$", "\n%%s")), name))
	end
end

local function build()
	F = CreateFrame("Frame", "PolestarGuideEnd", ns.UIParent)
	F:SetFrameStrata("DIALOG")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	Anim.Anchor(F, "CENTER", UIParent, "CENTER", 0, 60)
	F:Hide()
	Theme.Skin(F, "window")

	-- Header: the night sky, the emblem in its glow, the heading.
	local head = CreateFrame("Frame", nil, F)
	head:SetPoint("TOPLEFT", F, "TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -1)
	-- Where the player put it is where it opens (and rises to) next time.
	ns.DragWindow(head, F, { onStop = function()
		local point, _, relPoint, x, y = F:GetPoint(1)
		if point then Anim.Anchor(F, point, UIParent, relPoint, x, y) end
	end })
	F.Header = head
	F.Night, F.Haze, F.Band = W.Night(head, { width = WIDTH * 0.8, height = 120, sub = -6 })
	F.HeadRule = W.Divider(head)
	F.HeadRule:SetPoint("BOTTOMLEFT", head, "BOTTOMLEFT", 0, 0)
	F.HeadRule:SetPoint("BOTTOMRIGHT", head, "BOTTOMRIGHT", 0, 0)
	F.Emblem = W.Tex(head, "ARTWORK", "emblem", "accent")
	F.Emblem:SetSize(EMBLEM, EMBLEM)
	F.Emblem:SetPoint("TOP", head, "TOP", 0, -EMBLEM_Y)
	F.Hot = W.Tex(head, "OVERLAY", "emblem-hot")
	F.Hot:SetAllPoints(F.Emblem)
	F.Hot:SetVertexColor(1, 0.93, 0.76)
	F.Glow = W.Tex(head, "BORDER", "glow")
	F.Glow:SetSize(EMBLEM * 3, EMBLEM * 3)
	F.Glow:SetPoint("CENTER", F.Emblem, "CENTER", 0, 0)
	W.Painter(F.Glow, function(t)
		local r, g, b = Theme.Accent()
		t:SetVertexColor(r, g, b, 0.3)
		t:SetShown(Theme.SkinKey() == "polestar")
	end)
	F.Title = W.Text(head, "hero", "text")
	F.Title:SetWidth(WIDTH - PAD * 2)
	F.Title:SetJustifyH("CENTER")
	F.Title:SetWordWrap(true)
	F.Title:SetSpacing(2)
	F.Title:SetPoint("TOP", F.Emblem, "BOTTOM", 0, -16)
	W.Painter(F.Title, paintTitle)
	F.Close = W.IconButton(head, "close", 28, L["Close"], function() GE.Later() end, 14)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -12, -12)
	W.FrameClose(F, F.Close)

	-- Body: the next guide and where the character stands against it, or a
	-- line saying what to do.
	F.Text = W.Text(F, "body", "textDim")
	F.Text:SetWidth(WIDTH - PAD * 2)
	F.Text:SetJustifyH("CENTER")
	F.Text:SetWordWrap(true)
	F.Standing = W.Text(F, "note", "textDim")
	F.Standing:SetWidth(WIDTH - PAD * 2)
	F.Standing:SetJustifyH("CENTER")
	F.Standing:SetWordWrap(true)

	-- Footer: Start <next guide> on the right when there is one (laid out in
	-- layout), Close beside it.
	local foot = CreateFrame("Frame", nil, F)
	foot:SetPoint("BOTTOMLEFT", F, "BOTTOMLEFT", 1, 1)
	foot:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", -1, 1)
	foot:SetHeight(FOOT_H)
	W.Fill(foot, "footer")
	F.FootRule = W.Divider(foot)
	F.FootRule:SetPoint("TOPLEFT", foot, "TOPLEFT", 0, 0)
	F.FootRule:SetPoint("TOPRIGHT", foot, "TOPRIGHT", 0, 0)
	F.Footer = foot
	F.Go = W.Button(foot, "", function() GE.Start() end, { primary = true })
	F.Go:SetPoint("RIGHT", foot, "RIGHT", -PAD + 1, 0)
	F.Go:Hide()
	F.Later = W.Button(foot, "", function() GE.Later() end)

	F:SetScript("OnShow", function(self)
		Anim.To(self, "alpha", 0, 1, Anim.SLOW, "out")
		Anim.To(self, "offset", -RISE, 0, Anim.SLOW, "out")
	end)
	ns.CloseOnEscape("PolestarGuideEnd")
	-- A gamepad (UI/Gamepad.lua) starts on the main button (Start, else the
	-- other); the window shows by itself, so it waits for the player before
	-- it takes the pad.
	if ns.Gamepad and ns.Gamepad.Register then
		ns.Gamepad.Register(F, {
			initial = function(rows)
				local main = F.Go:IsShown() and F.Go or F.Later
				for i, w in ipairs(rows) do if w == main then return i end end
			end,
			back = function() GE.Later() end,
			unasked = function() return true end,
		})
	end
	if W.Rim then W.Rim(F) end
	GE.frame = F
end

local function layout(m)
	local emblem, footH = Theme.House("endEmblem") or EMBLEM, Theme.House("dialogFoot") or FOOT_H
	F.Emblem:SetSize(emblem, emblem)
	F.Glow:SetSize(emblem * 3, emblem * 3)
	F.Footer:SetHeight(footH)
	paintTitle(F.Title)
	local headH = EMBLEM_Y + emblem + 16 + F.Title:GetStringHeight()
	headH = floor(headH + HEAD_BOTTOM + 0.5)
	F.Header:SetHeight(headH)
	F.Band:SetTexCoord(Theme.BandCoords(WIDTH - 2, headH))

	local y = headH + PAD
	F.Standing:Hide()
	if m.next then
		F.Text:SetText(format(L["Next: %s"], "|c" .. Theme.Hex("text") .. m.nextLabel .. "|r"))
	else
		F.Text:SetText(m.choose and L["Pick where you want to level next."] or L["Nice work. Pick your next guide to keep going."])
	end
	F.Text:ClearAllPoints()
	F.Text:SetPoint("TOP", F, "TOP", 0, -y)
	F.Text:Show()
	y = y + F.Text:GetStringHeight()
	local text, warns
	if m.next then text, warns = GE.StandingText(m.standing) end
	if text then
		F.Standing:SetText(warns and ("|c" .. Theme.Hex("warning") .. text .. "|r") or text)
		F.Standing:ClearAllPoints()
		F.Standing:SetPoint("TOP", F, "TOP", 0, -(y + 6))
		F.Standing:Show()
		y = y + 6 + F.Standing:GetStringHeight()
	end

	W.SetButtonText(F.Later, L["Close"])
	-- The next guide's button, the main action, with Close beside it.
	F.Later:ClearAllPoints()
	if m.next then
		W.SetButtonText(F.Go, format(L["Start %s"], m.next.title or m.next.id))
		F.Go:Show()
		F.Later:SetPoint("RIGHT", F.Go, "LEFT", -8, 0)
	else
		F.Go:Hide()
		F.Later:SetPoint("RIGHT", F.Footer, "RIGHT", -PAD + 1, 0)
	end
	F:SetHeight(floor(y + PAD + footH + 0.5))
	if W.LayoutRim then W.LayoutRim(F) end
end

-- Whether guide `id` is the one in the tab the player is in.
local function inFront(id)
	local E = Engine()
	local g = E and E.GetGuide and E.GetGuide()
	return g ~= nil and g.id == id
end

-- Show the end of a guide (GUIDE_END's info). -> true when the window
-- opened (or will, after combat, or once the player is in its tab).
function GE.Show(info)
	if info and info.guideId and not inFront(info.guideId) then
		later[info.guideId] = info
		return true
	end
	if info and info.guideId then later[info.guideId] = nil end
	local m = GE.Model(info)
	if not m then
		-- One held back that has nothing to say any more.
		if waiting == info then waiting = nil end
		return false
	end
	if inCombat() or not ns.IsLoggedIn() then
		waiting = info
		return true
	end
	waiting = nil
	if not F then build() end
	local chime = not (F:IsShown() and shown)
	shown = m
	layout(m)
	if chime then
		local C = UI.ClassCard
		if ns.Get("ui.guideEndSound") and C and C.GameSoundOn and C.GameSoundOn() then
			pcall(ns.PlaySound, (SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE) or 878, "SFX")
		end
	end
	F:Show()
	F:Raise()
	return true
end

function GE.Hide()
	waiting = nil
	shown = nil
	if F then F:Hide() end
end

function GE.IsShown()
	return F ~= nil and F:IsShown()
end

-- Start: the next guide in this guide's tab (Engine.StartNext), the guide
-- window shown.
function GE.Start()
	local m, E = shown, Engine()
	if not (m and m.next) then return end
	GE.Hide()
	if E and E.StartNext then E.StartNext(m.id) end
	ns.Set("ui.shown", true)
end

-- Close (and ✕, Esc): the guide stays, finished.
function GE.Later()
	GE.Hide()
end

ns.On("GUIDE_END", function(_, info) GE.Show(info) end)

-- The next guide was loaded some other way: nothing left to ask. A tab
-- switched to whose guide ended while the player was elsewhere: its end now.
ns.On("GUIDE_CHANGED", function(id)
	local held = id and later[id]
	if held then
		later[id] = nil
		-- Unless its end went meanwhile (a reset, its last quest abandoned).
		local E = Engine()
		if E and E.GuideEnded and E.GuideEnded(id) then GE.Show(held) end
		return
	end
	local E = Engine()
	if shown and F and F:IsShown() and E and E.GetTabs then
		for _, t in ipairs(E.GetTabs() or {}) do
			if t.guideId == shown.id then return end
		end
		GE.Hide()
	end
end)

ns.OnLogin(function()
	if waiting then GE.Show(waiting) end
end)

ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	if waiting then GE.Show(waiting) end
end)
