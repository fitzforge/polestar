-- The Dungeons section of the hub: a quest journal per dungeon and raid, laid
-- out the way DungeonJournal lays its pages out (every quest with where it
-- starts and ends, its objective, chain and rewards; the bosses with the
-- quests tied to them and their known drops; the entrance), in Polestar's world.
-- Data: Polestar.Dungeons (Dungeons/Dungeons.lua) over the Codex pack, loaded
-- on first show; one dungeon page decoded at a time.
--
-- Home: the dungeons as cards in level order (the zone painting centred on
-- the entrance, name, levels, where, quests for the faction filter, a
-- Forever chip), two per line. The sidebar holds the level bands (For your
-- level, All dungeons, 10-20 ... 50-60, Raids) with counts; the faction
-- filter sits at the right of the tab row. Only the cards in view get their
-- painting; the rest are painted as they scroll in. Each card has a checkbox
-- in its painting's corner: the dungeons chosen (kept per character, in
-- CharState().ui.dungeonsPicked) are one route. While two or more are, a bar
-- at Home's foot says how many and offers "Pick up their quests"
-- (Dungeons.PickUpAll: one guide to every chosen dungeon's quests, the
-- shortest way from where the player stands), "Hand in their quests"
-- (Dungeons.HandInAll) and Clear; the choice stays for the hand-in after the
-- runs.
--
-- A dungeon page: the zone painting fills the header band with the name,
-- the facts, a back chevron and the actions: "Hand in the quests" (shown
-- while any of the page's quests is in the log, primary once one is
-- finished: a guide built by Dungeons.HandIn), "Pick up the quests" (primary
-- while there are quests to pick up and none to hand in: a guide built by
-- Dungeons.PickUp), each in a new tab, "Guide me to the entrance" (primary
-- otherwise, with "Nothing to pick up" saying why) and "Show on map"; the
-- tab row holds Quests, Attunement (Keys when each is a key, on pages that
-- have one), Bosses and Map. Beside the name, a chip says what the page's
-- quests still to do are worth in levels (Dungeons.QuestXP); hovering it
-- opens a panel with the XP, a bar of the levels it spans (earned, then
-- gained) and what was counted.
--   Quests: one expandable row per quest: the name in its difficulty colour (lifted
--   to 4.5:1 on the ground) above a rule, this character's
--   state (done, in the log, ready, too low, not for your class or race:
--   muted, as the pick-up guide leaves it out), level and requirement, who
--   it is for ("Warlock only" in the class colour, races too: #1730, also on
--   chain lines, their hover and attunement quest rows),
--   faction, shareable, picked up inside; a label column with the
--   objective, where it starts and ends (each with a pin that sets the
--   arrow; the whole Starts line is a link to the giver, or to the first
--   prerequisite still to do), the chain before it (one line per quest,
--   each with its own pin, the steps still to do numbered and the next one
--   on an accent ground; hovering one shows that quest's levels, state,
--   objective, start and end, rewards and its XP at the character's level)
--   and the rewards (item icons in quality borders, "Choose one", XP, money,
--   reputation; after a chain still to do, a chip of what the quest and its
--   chain are worth, Dungeons.ChainXP, with the levels panel on hover). Item hover shows the game's tooltip (Gear adds its upgrade
--   line there); modified clicks link or try it on.
--   Attunement: per attunement or key (Dungeons.Attunements) its name, this
--   character's state (Done, "Not in your bags" for a key whose chain is
--   done, n of m done), the facts (kind, who needs it, level, side), our
--   note, the item with whether it is owned, "Guide me through it" (a guide
--   built by Dungeons.Attune, in a new tab) and one row per step with its
--   state glyph (Dungeons.AttunementState); a click sets the arrow there.
--   Bosses: kill order, name, known drops and the quests each one serves; a chest
--   boss says Chest, the bosses after the encounters say Rare, Event or
--   Optional.
--   Map: the entrance on its zone's painting, with the quest givers there.
-- Rows, blocks, tiles and cards are pooled and reused across pages.
--
-- Registered with UI.RegisterSection; opened by SHOW_DUNGEON(key).

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L
local floor, max, min, type, ipairs, pairs, tostring, format, pcall = math.floor, math.max, math.min, type, ipairs, pairs, tostring, string.format, pcall
local lower, find, concat = string.lower, string.find, table.concat
local ZoneArt = UI.ZoneArt

local SH = W.SHELL
local PAD = SH.pad -- every text edge in the column
local GUT = PAD / 2 -- state glyphs in the gutter
local CARD_X = PAD - 12 -- card grounds; their text sits on the 32 edge
local CARD_GAP = 16
local CARD_ART = 72
local CARD_H = CARD_ART + 40
local LABEL_W = 88 -- a quest's label column
local VALUE_X = PAD + LABEL_W
local TILE_W, TILE_H, TILE_GAP = 200, 32, 8
local CHAIN_H = 26
local TIE_H = 24
local MAP_H = 360
local DOT = "  \194\183  "

local DS = {}
UI.DungeonsSection = DS

local BANDS = {
	{ key = "10", lo = 10, hi = 20 },
	{ key = "20", lo = 20, hi = 30 },
	{ key = "30", lo = 30, hi = 40 },
	{ key = "40", lo = 40, hi = 50 },
	{ key = "50", lo = 50, hi = 60 },
}
local FACTIONS = { "Alliance", "Horde", "All" }
local SIDE = { Alliance = "A", Horde = "H" }

local band -- the sidebar's key; nil until the first render picks one
local page -- the dungeon shown, nil on Home
local tab = "quests"
-- Layout and selection of the quest list, with one expanded row.
local qpass = { rowHeight = 64, gap = 8, quests = {}, plans = {}, tops = {}, painted = {}, plevel = 1 }
local lootBoss, lootPage, lootBlock
local filter = ""
local searchBand -- a band picked while searching: narrows the results (nil: every match), as a guide category does
local root, hub, home, pg, segs
local cards, heads, blocks, bossRows, ties, givers = {}, {}, {}, {}, {}, {}
local bossLootTiles = {}
local atts, attSteps = {}, {} -- the Attunement tab: one head per attunement, one row per step
local listCache
local shown = {} -- what the last render put up, for tests and the preview

local function D() return ns.Dungeons end

-- A faction's name in the client's language (Names.Faction), else the data's.
local function factionName(id, name)
	local N = ns.Names
	return (N and N.Faction and N.Faction(id)) or name
end

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------

local secret = ns.Compat.IsSecret

local function mainWidth()
	local w = hub and (hub:GetWidth() - (hub.psRail or 0) - (hub.psSidebar or SH.sidebar) - 2) or 0
	if w <= 0 then w = 878 end
	return w
end

local function questWidth() return mainWidth() - CARD_X * 2 end

-- A page's plans, worked out once while nothing they read changes: the
-- header's (the levels chip, the pick-up and hand-in plans) and the quests
-- tab's (each quest's lines and layout). Every tab re-renders the page, and
-- each plan walks every quest, its givers and the travel to them: worked out
-- per render, a dungeon's tabs made about 2.5 MB of garbage. One page's at a
-- time, for MEMO_SECONDS at most (the travel estimates move with the player),
-- at the level it was worked out at, dropped at once by a quest, level, XP,
-- bag, standing, names or look change.
local memo = { at = -math.huge }
local MEMO_SECONDS = 10
local function playerLevel()
	local C = ns.Compat
	local info = C and C.GetPlayerInfo and C.GetPlayerInfo()
	return info and info.level or 1
end
local function memoFor(key, f)
	local now, w, level = GetTime(), mainWidth(), playerLevel()
	if memo.key ~= key or memo.f ~= f or memo.w ~= w or memo.level ~= level or memo.focus ~= qpass.focus
		or now - memo.at > MEMO_SECONDS then
		memo.key, memo.f, memo.w, memo.level, memo.at = key, f, w, level, now
		memo.focus = qpass.focus
		memo.header, memo.quests, memo.journal = nil, nil, nil
	end
	return memo
end
local function forget() memo.key = nil end

local function viewHeight()
	local h = hub and hub:GetHeight() or 0
	if h <= 0 then h = SH.height end
	return h - SH.top
end

local function uiState()
	local s = ns.CharState()
	if type(s.ui) ~= "table" then s.ui = {} end
	return s.ui
end

-- The dungeons chosen for one route (the cards' checkboxes, DS.Pick), on one table: this file's main chunk is at its
-- 190 locals (tests: syntax.rs, every_addon_lua_files_main_chunk_keeps_spare_locals).
--   DS.Choice.BAR_H                -- the chosen dungeons' bar at Home's foot
--   DS.Choice.list() -> { key, ... }   -- their keys, in the order chosen (CharState().ui.dungeonsPicked)
--   DS.Choice.has(key) -> bool
DS.Choice = { BAR_H = 52 }
function DS.Choice.list()
	local s = uiState()
	if type(s.dungeonsPicked) ~= "table" then s.dungeonsPicked = {} end
	return s.dungeonsPicked
end
function DS.Choice.has(key)
	for _, k in ipairs(DS.Choice.list()) do
		if k == key or k == D().ParentKey(key) then return true end
	end
	return false
end

local function factionKey()
	local f = uiState().dungeonsFaction
	if f ~= "Alliance" and f ~= "Horde" and f ~= "All" then f = UI.PlayerFaction() or "All" end
	return f
end

local thousands = ns.Thousands

local function money(copper)
	local LK = UI.Lookup
	if LK and LK.Money then return LK.Money(copper) end
	return nil
end

-- r, g, b moved toward the text colour until it reads at 4.5:1 on the
-- lightest ground (Theme.Legible).
local lift = Theme.Legible

local function hexOf(r, g, b)
	return format("ff%02x%02x%02x", floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5))
end

-- The client's difficulty colour for a quest level, lifted (UI.QuestDifficulty).
local difficulty = UI.QuestDifficulty

local function paintRGB(fs, r, g, b)
	W.Uncolor(fs)
	fs:SetTextColor(r, g, b, 1)
end

-- The client's colour for an item quality (unlifted, for borders), or nil.
local function qualityRaw(q)
	if type(q) ~= "number" then return nil end
	local C = C_Item
	if C and C.GetItemQualityColor then
		local ok, r, g, b = pcall(C.GetItemQualityColor, q)
		if ok and type(r) == "number" and not secret(r) then return r, g, b end
	end
	local t = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q]
	if type(t) == "table" and type(t.r) == "number" then return t.r, t.g, t.b end
	return nil
end

local function itemIcon(id)
	local C = C_Item
	if type(id) ~= "number" or not (C and C.GetItemIconByID) then return nil end
	local ok, icon = pcall(C.GetItemIconByID, id)
	if ok and icon and not secret(icon) then return icon end
	return nil
end

-- A reward tile's border and name in the item's colour: what the game's
-- tooltip draws, else the client's quality, else the page's (built from the
-- client's tables, which can disagree with the game: Axe of Orgrimmar, #837).
-- A tile whose item is not loaded yet asks for it and is painted again when
-- it arrives (GET_ITEM_INFO_RECEIVED below).
local tilesWaiting = {}
local function paintTile(t, id, quality)
	t.psQuality = quality
	local C = ns.Compat
	local qr, qg, qb = C.ItemTipColor(id)
	if not qr then
		if type(id) == "number" and not C.RequestItem(id) then
			local waiting = tilesWaiting[id] or {}
			tilesWaiting[id] = waiting
			waiting[t] = true
		end
		qr, qg, qb = qualityRaw(C.GetItemQuality(id) or quality)
	end
	if qr then
		Theme.Border(t.Well, qr, qg, qb, 0.9)
		paintRGB(t.Name, lift(qr, qg, qb))
	else
		local ir, ig, ib = Theme.Wash("border")
		Theme.Border(t.Well, ir, ig, ib, 0.6)
		W.Color(t.Name, "item")
	end
end

ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", function(_, id)
	local waiting = tilesWaiting[id]
	if not waiting then return end
	tilesWaiting[id] = nil
	for t in pairs(waiting) do
		if t.psID == id and t:IsShown() then paintTile(t, id, t.psQuality) end
	end
end)

local mapName = ns.Compat.MapName

local function bandOf(level)
	if type(level) ~= "number" then return nil end
	for i = #BANDS, 1, -1 do
		if level >= BANDS[i].lo then return BANDS[i].key end
	end
	return BANDS[1].key
end

local function bandLabel(key)
	for _, b in ipairs(BANDS) do
		if b.key == key then return UI.LevelRange(b.lo, b.hi) end
	end
	return key
end

-- For your level: from the dungeon's floor to its top (Fitz, 2026-11-08: the
-- Ruins of Lordaeron, 15-22, is not for a level 13; an overlap with a wide
-- window let it in from 13). The floor is the level its run in the route
-- starts at (Dungeons.List: its range's bottom or where players who killed a
-- boss there entered, whichever is higher), so the hub never offers a
-- dungeon the route would still hold back (Fitz, 2026-11-13).
local function forYou(d, plevel)
	if d.kind == "raid" or not d.minLevel then return false end
	return plevel >= (d.floor or d.minLevel) and plevel <= (d.maxLevel or d.minLevel)
end

-- The level the dungeon suits best (Dungeons.BestAt), nil without one.
local function bestAt(d)
	return D().BestAt and D().BestAt(d.key) or nil
end

-- In range but 4+ levels under where it suits best: "Tough at your level"
-- (Uldaman, 35-47, best at 43, at 35).
local TOUGH = 4
local function tough(d, plevel)
	local b = bestAt(d)
	return b ~= nil and plevel <= b - TOUGH
end

-- "best at 43" after a range wider than one level, nil otherwise.
local function bestAtFact(d)
	local b = bestAt(d)
	if not b or not d.minLevel or (d.maxLevel or d.minLevel) <= d.minLevel then return nil end
	return format(L["best at %d"], b)
end

-- Quests on a page for the filter ("All": both factions).
local function questCount(d, f)
	local q = d.quests or {}
	if f == "All" then return max(q.A or 0, q.H or 0), q.A or 0, q.H or 0 end
	return q[SIDE[f]] or 0
end

-- For your level under the filter: a dungeon whose quests are all the other
-- faction's is theirs, not yours; so is a city dungeon of theirs
-- (Dungeons.EnemyCapital: The Hall of Thanes is not a Horde dungeon). Under
-- All, never a city dungeon of the player's other faction.
local function forYouAs(d, plevel, f)
	if not forYou(d, plevel) then return false end
	local side = f == "All" and SIDE[UI.PlayerFaction() or ""] or SIDE[f]
	if D().EnemyCapital and D().EnemyCapital(d.key, side) then return false end
	if f == "All" then return true end
	local q = d.quests or {}
	return (q[SIDE[f]] or 0) > 0 or ((q.A or 0) == 0 and (q.H or 0) == 0)
end

local function list()
	if not listCache then listCache = D().List(true) end
	return listCache
end

-- Whether dungeon d is under a sidebar key.
local function inKey(d, key, plevel, f)
	if key == "level" then return forYouAs(d, plevel, f) end
	if key == "raid" then return d.kind == "raid" end
	if key == "all" then return d.kind ~= "raid" end
	return d.kind ~= "raid" and bandOf(d.minLevel) == key
end

-- Whether dungeon d's name holds the search q (lower case; nil: no search).
local function matches(d, q)
	return not q or D().Matches(d, q)
end

-- The cards a sidebar key shows, in level order; For your level, the ones
-- that fit first, by closeness to where each suits best, the tough ones after.
-- A search shows every match, or those under a key picked while searching (searchBand, #2776).
local function entries(key, plevel, f)
	local out = {}
	local q = filter ~= "" and lower(filter) or nil
	for _, d in ipairs(list()) do
		if matches(d, q) and ((q and not searchBand) or inKey(d, key, plevel, f)) then out[#out + 1] = d end
	end
	if key == "level" and not q then
		local rank = {}
		for i, d in ipairs(out) do
			local b = bestAt(d) or plevel
			rank[d] = { tough(d, plevel) and 1 or 0, b > plevel and b - plevel or plevel - b, i }
		end
		table.sort(out, function(a, b)
			local ra, rb = rank[a], rank[b]
			if ra[1] ~= rb[1] then return ra[1] < rb[1] end
			if ra[2] ~= rb[2] then return ra[2] < rb[2] end
			return ra[3] < rb[3]
		end)
	end
	return out
end

-- Quest state for this character: "done", "ready", "log", "class" / "race"
-- (not for this character's class or race: Dungeons.QuestFor, the rule the
-- pick-up guide leaves it out by), "low", "open".
local function questState(q, plevel)
	local C = ns.Compat
	if C and q.id then
		if C.IsQuestCompleted and C.IsQuestCompleted(q.id) then return "done" end
		if C.IsOnQuest and C.IsOnQuest(q.id) then
			if C.IsQuestReadyForTurnIn and C.IsQuestReadyForTurnIn(q.id) then return "ready" end
			return "log"
		end
	end
	local _, why = D().QuestFor(q)
	if why then return why end
	if q.minLevel and plevel < q.minLevel then return "low" end
	return "open"
end

local STATE_GLYPH = {
	done = { "check", "success" }, ready = { "icon-turnin", "success" }, log = { "icon-turnin", "quest" },
	class = { "lock", "textMuted" }, race = { "lock", "textMuted" },
	low = { "lock", "warning" }, open = { "icon-accept", "quest" },
}

local function stateChip(state, q)
	if state == "done" then return L["Done"], "success" end
	if state == "ready" then return L["Ready to turn in"], "success" end
	if state == "log" then return L["In your log"], "neutral" end
	if state == "class" then return L["Not for your class"], "neutral" end
	if state == "race" then return L["Not for your race"], "neutral" end
	if state == "low" then return format(L["From level %d"], q.minLevel), "warning" end
	return nil
end

-- Who a quest is for (Dungeons.QuestFor), "Warlock only" with each class in
-- its colour, "Dwarf and Gnome only"; nil when anyone of its side may take it.
local function whoText(q)
	local who = D().QuestFor(q)
	if not who then return nil end
	local function names(list, name, colour)
		if not list then return nil end
		local out = {}
		for i, f in ipairs(list) do
			local text = name(f)
			local r, g, b
			if colour then r, g, b = Theme.ClassColor(f) end
			out[i] = r and format("|cff%02x%02x%02x%s|r", floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5), text) or text
		end
		if #out == 2 then return format(L["%s and %s"], out[1], out[2]) end
		return concat(out, ", ")
	end
	local r, c = names(who.races, UI.RaceName), names(who.classes, UI.ClassName, true)
	return format(L["%s only"], (r and c) and (r .. " " .. c) or r or c)
end

local POINT_COLOR = { npc = "npc", object = "object", item = "item" }

-- "Nalpak  ·  The Barrens", coloured; "inside the dungeon" when it is. A
-- giver or ender inside whom the data has not named (Alcaz Prison's
-- prisoners, #2560) is the place alone.
local function pointText(p)
	if type(p) ~= "table" then return "|c" .. Theme.Hex("textMuted") .. L["Not known"] .. "|r" end
	local N = ns.Names
	local own = type(p.id) == "number" and ((p.kind == "npc" and N.Npc(p.id)) or (p.kind == "object" and N.Object(p.id)) or (p.kind == "item" and N.Item(p.id))) or nil
	if p.inside and not (own or p.name) then return "|c" .. Theme.Hex("dungeon") .. L["inside the dungeon"] .. "|r" end
	local name = own or p.name or L["Not known"]
	local text = "|c" .. Theme.Hex(POINT_COLOR[p.kind] or "npc") .. name .. "|r"
	local place
	if p.inside then
		place = "|c" .. Theme.Hex("dungeon") .. L["inside the dungeon"] .. "|r"
	else
		local z = mapName(p.map)
		if z then place = "|c" .. Theme.Hex("textDim") .. z .. "|r" end
	end
	if place then text = text .. "|c" .. Theme.Hex("textMuted") .. DOT .. "|r" .. place end
	return text
end

local function canGuide(p)
	return type(p) == "table" and p.map and p.x and p.y and ns.Nav and true or false
end

-- Where a page quest starts for this character: its giver of the
-- character's side nearest `from` when several NPCs give it
-- (Dungeons.Giver), else the page's own start.
local function startOf(q, from)
	local s = q.start
	local Dg = D()
	if not s or s.inside or s.kind == "item" or q.startItem or not Dg.Giver then return s end
	return Dg.Giver(q, from) or s
end

-- Where a page quest is turned in for this character: the page's own place,
-- or the Codex ender of the character's side when the page's is the other
-- side's (Dungeons.Ender).
local function endOf(q, from)
	local f = q.finish
	local Dg = D()
	if not f or f.inside or not Dg.Ender then return f end
	return Dg.Ender(q, from) or f
end

local function guideTo(self)
	local p = self.psPoint
	local Dg = D()
	if p and Dg and Dg.GuideToPoint then Dg.GuideToPoint(p, self.psLabel) end
end

-- The Starts line as one link over its pin and text: the arrow to the giver,
-- or to the first prerequisite still to do.
local function linkEnter(self)
	local p = self.psPin
	if p:IsEnabled() then W.Color(p.Icon, "text") end
	W.SimpleTip(self)
end

local function linkLeave(self)
	local p = self.psPin
	W.Color(p.Icon, "textDim", p:IsEnabled() and 1 or 0.35)
	W.HideTip(self)
end

---------------------------------------------------------------------------
-- Pools
---------------------------------------------------------------------------

local function textShadow(fs)
	W.Painter(fs, function(t)
		local r, g, b = Theme.Color("shade")
		t:SetShadowOffset(0, -1)
		t:SetShadowColor(r, g, b, 0.85)
	end)
	return fs
end

-- A quest block's own chips, chain rows and tiles, kept on the block.
local function chip(b, i)
	local c = b.Chips[i]
	if not c then
		c = W.Chip(b.Details)
		b.Chips[i] = c
	end
	return c
end

local function pin(parent, tip)
	local b = W.IconButton(parent, "icon-goto", 22, tip or L["Set the arrow here"], guideTo, 12)
	return b
end

local function card(i)
	local c = cards[i]
	if c then return c end
	local cw = floor((mainWidth() - CARD_X * 2 - CARD_GAP) / 2)
	c = CreateFrame("Button", nil, home.Body)
	c:SetSize(cw, CARD_H)
	Theme.Skin(c, "button")
	W.Hover(c)
	c.Art = ZoneArt.Create(c, cw - 2, CARD_ART, "panel")
	c.Art:SetPoint("TOPLEFT", c, "TOPLEFT", 1, -1)
	c.Art.psZoom = 1.6
	c.Name = textShadow(W.Text(c.Art.Over, "title", "text"))
	c.Name:SetPoint("BOTTOMLEFT", c.Art, "BOTTOMLEFT", PAD - CARD_X - 1, 10)
	c.Name:SetWidth(cw - (PAD - CARD_X) * 2)
	c.Stats = W.Text(c, "small", "textDim")
	c.Stats:SetSpacing(2) -- factLines may break it onto a second line
	c.Stats:SetPoint("LEFT", c, "TOPLEFT", PAD - CARD_X, -(CARD_ART + 20))
	c.Forever = W.Chip(c)
	c.Yours = W.Chip(c)
	c:SetScript("OnClick", ns.Hook("click Dungeons c", function(self) DS.Open(self.psKey) end))
	-- Chosen for one route with other dungeons (DS.Pick), in the painting's corner.
	c.Pick = W.Checkbox(c, function(self) DS.Pick(c.psKey, self:GetChecked() and true or false) end)
	c.Pick:SetFrameLevel(c.Art.Over:GetFrameLevel() + 2)
	c.Pick:SetPoint("TOPRIGHT", c.Art, "TOPRIGHT", -10, -10)
	c.Pick.psTip = L["Choose it to pick up its quests on one route with the other dungeons you choose."]
	c.Pick:SetScript("OnEnter", W.SimpleTip)
	c.Pick:SetScript("OnLeave", W.HideTip)
	cards[i] = c
	return c
end

local function head(i)
	local h = heads[i]
	if h then return h end
	h = W.SectionHeader(home.Body)
	heads[i] = h
	return h
end

-- A quest's XP, money and reputation rewards, as chip texts.
local function rewardExtras(rw)
	local extras = {}
	if rw.xp and rw.xp > 0 then extras[#extras + 1] = format(L["%s XP"], thousands(rw.xp)) end
	local m = rw.money and money(rw.money)
	if m then extras[#extras + 1] = m end
	for _, r in ipairs(rw.rep or {}) do
		if r.value and r.value ~= 0 then
			extras[#extras + 1] = format(r.value > 0 and "+%d %s" or "%d %s", r.value, factionName(r.faction, r.name) or L["Reputation"])
		end
	end
	return extras
end

-- A chain quest's details on hover: levels, this character's state, the
-- objective, where it starts and ends, its rewards, and its XP at the
-- character's level when the client gives less.
local function chainEnter(self)
	local q = self.psQuest
	if not q then return end
	local lines = {}
	local meta = {}
	if q.level then meta[#meta + 1] = format(L["Level %d"], q.level) end
	if q.minLevel then meta[#meta + 1] = format(L["Requires level %d"], q.minLevel) end
	local who = whoText(q)
	if who then meta[#meta + 1] = who end
	if #meta > 0 then lines[#lines + 1] = concat(meta, DOT) end
	local stateText, kind = stateChip(questState(q, self.psLevel or 1), q)
	if stateText then
		local r, g, b = Theme.Color(kind == "success" and "success" or "textDim")
		lines[#lines + 1] = { stateText, r, g, b }
	end
	local obj = D().ObjectiveText(q, page)
	if obj then lines[#lines + 1] = obj end
	lines[#lines + 1] = { left = L["Starts"], right = pointText(startOf(q, ns.PlayerPoint())) }
	if q.finish then lines[#lines + 1] = { left = L["Ends"], right = pointText(endOf(q, ns.PlayerPoint())) } end
	local rw = q.rewards or {}
	local extras = rewardExtras(rw)
	if #extras > 0 then lines[#lines + 1] = { left = L["Rewards"], right = concat(extras, DOT) } end
	for _, it in ipairs(rw.items or {}) do
		local name = (type(it.id) == "number" and ns.Names.Item(it.id)) or it.name
		if name then
			lines[#lines + 1] = { left = it.choice and L["Choose one"] or L["You get"], right = "|c" .. Theme.Hex("item") .. name .. "|r" }
		end
	end
	local Lv = ns.Levels
	if Lv and type(rw.xp) == "number" and rw.xp > 0 and q.level then
		local part = Lv.Share(self.psLevel or 1, q.level)
		if part < 1 then
			local r, g, b = Theme.Color("warning")
			lines[#lines + 1] = { format(L["%s XP at your level"], thousands(floor(rw.xp * part + 0.5))), r, g, b }
		end
	end
	W.Tooltip(self, "ANCHOR_TOP", q.title or (L["Quest"] .. " " .. tostring(q.id)), lines)
end

local function chainRow(b, i)
	local r = b.Chains[i]
	if r then return r end
	r = CreateFrame("Frame", nil, b.Details)
	r:SetHeight(CHAIN_H)
	r.Highlight = W.Fill(r, "chipAccent", "BACKGROUND")
	r.Highlight:Hide()
	r:EnableMouse(true)
	r:SetScript("OnEnter", chainEnter)
	r:SetScript("OnLeave", W.HideTip)
	-- Completed steps keep their check; unfinished ones show their chain number.
	r.Glyph = W.Tex(r, "ARTWORK", "circle", "textMuted")
	r.Glyph:SetPoint("CENTER", r, "LEFT", 10, 0)
	r.Number = W.Text(r, "caption", "textMuted")
	r.Number:SetPoint("CENTER", r, "LEFT", 10, 0)
	r.Title = W.Text(r, "label", "text")
	r.Title:SetPoint("LEFT", r, "LEFT", 24, 0)
	r.Sub = W.Text(r, "small", "textMuted")
	r.Sub:SetPoint("LEFT", r.Title, "RIGHT", 10, 0)
	r.Pin = pin(r)
	r.Pin:SetPoint("LEFT", r.Sub, "RIGHT", 2, 0)
	b.Chains[i] = r
	return r
end

local function tileEnter(self)
	W.ItemTip(self, self.psID)
end

local function tileLeave(self)
	W.HideTooltip(self)
end

-- Shift-click links it in chat, Ctrl-click tries it on, Alt-click guides
-- (W.ItemClick: the client's own modified-click handling).
local function tileClick(self)
	W.ItemClick(self.psID)
end

local function tile(b, i)
	local t = b.Tiles[i]
	if t then return t end
	t = CreateFrame("Button", nil, rawget(b, "Details") or b)
	t:SetSize(TILE_W, TILE_H)
	W.Hover(t)
	t.Well = CreateFrame("Frame", nil, t)
	t.Well:SetSize(TILE_H, TILE_H)
	t.Well:SetPoint("LEFT", t, "LEFT", 0, 0)
	t.Well.Ground = W.Fill(t.Well, "scrim", "BACKGROUND", 0)
	t.Icon = t.Well:CreateTexture(nil, "ARTWORK")
	t.Icon:SetPoint("TOPLEFT", t.Well, "TOPLEFT", 1, -1)
	t.Icon:SetPoint("BOTTOMRIGHT", t.Well, "BOTTOMRIGHT", -1, 1)
	t.Name = W.Text(t, "label", "item")
	t.Name:SetPoint("LEFT", t.Well, "RIGHT", 10, 0)
	t.Name:SetWidth(TILE_W - TILE_H - 14)
	t:SetScript("OnEnter", tileEnter)
	t:SetScript("OnLeave", tileLeave)
	t:SetScript("OnClick", ns.Hook("click Dungeons t", tileClick))
	b.Tiles[i] = t
	return t
end

local function label(parent, text)
	local fs = W.Text(parent, "small", "textDim")
	fs:SetText(text or "")
	fs:SetJustifyH("LEFT")
	return fs
end

local function block(i)
	local b = blocks[i]
	if b then return b end
	b = CreateFrame("Frame", nil, pg.Body)
	Theme.Skin(b, "panel")
	b.Chains, b.Tiles, b.Chips = {}, {}, {}
	b.Header = CreateFrame("Button", nil, b)
	b.Header:SetPoint("TOPLEFT", b, "TOPLEFT")
	b.Header:SetPoint("TOPRIGHT", b, "TOPRIGHT")
	b.Header:SetHeight(qpass.rowHeight)
	local function toggleQuest() DS.ToggleQuest(b.psQuest) end
	b.Header:SetScript("OnClick", ns.Hook("click Dungeons b.Header", toggleQuest))
	W.Hover(b.Header)
	b.Chevron = W.Tex(b.Header, "ARTWORK", "chevron-right", "textDim")
	b.Chevron:SetSize(12, 12)
	b.Chevron:SetPoint("RIGHT", b.Header, "RIGHT", -PAD, 4)
	b.RowPin = pin(b.Header)
	b.RowPin:SetPoint("RIGHT", b.Chevron, "LEFT", -8, 0)
	b.RowChain = W.IconButton(b.Header, "link", 22, L["Chain"], toggleQuest, 14)
	b.RowChain:SetPoint("RIGHT", b.RowPin, "LEFT", -4, 0)
	local details = CreateFrame("Frame", nil, b)
	details:SetAllPoints(b)
	b.Details = details
	-- What the quest and the chain before it are worth (UI/LevelTip.lua).
	b.ChainXP = UI.LevelTip.Chip(details, hub)
	b.Glyph = W.Tex(b, "ARTWORK", "icon-accept", "quest")
	b.Glyph:SetSize(14, 14)
	b.Glyph:SetPoint("CENTER", b, "TOPLEFT", GUT, -28)
	b.Title = W.Text(b, "title", "text")
	b.Title:SetPoint("LEFT", b, "TOPLEFT", PAD, -28)
	b.Faction = W.Chip(b)
	b.State = W.Chip(b)
	b.Meta = W.Text(b, "small", "textMuted")
	b.Meta:SetPoint("TOPLEFT", b, "TOPLEFT", PAD, -44)
	b.HeadRule = W.Divider(details)
	b.HeadRule:SetPoint("TOPLEFT", b, "TOPLEFT", PAD, -62)
	b.HeadRule:SetPoint("TOPRIGHT", b, "TOPRIGHT", -PAD, -62)
	b.ObjLabel = label(details, L["Objective"])
	b.Obj = W.Text(details, "note", "text")
	b.Obj:SetWordWrap(true)
	b.Obj:SetSpacing(2)
	b.Obj:SetJustifyV("TOP")
	b.StartLabel = label(details, L["Starts"])
	b.StartPin = pin(details)
	b.Start = W.Text(details, "label", "text")
	b.Start:SetWordWrap(true)
	b.Start:SetJustifyV("TOP")
	b.StartLink = CreateFrame("Button", nil, details)
	b.StartLink:SetHeight(22)
	b.StartLink:SetFrameLevel(b.StartPin:GetFrameLevel() + 1)
	W.Hover(b.StartLink)
	b.StartLink.psPin = b.StartPin
	b.StartLink:SetScript("OnClick", ns.Hook("click Dungeons b.StartLink", guideTo))
	b.StartLink:SetScript("OnEnter", linkEnter)
	b.StartLink:SetScript("OnLeave", linkLeave)
	b.EndLabel = label(details, L["Ends"])
	b.EndPin = pin(details)
	b.End = W.Text(details, "label", "text")
	b.ChainLabel = label(details, L["Chain"])
	b.ChooseLabel = label(details, L["Choose one"])
	b.GetLabel = label(details, L["You get"])
	b.MoreLabel = label(details, L["Rewards"])
	blocks[i] = b
	return b
end

local function bossRow(i)
	local r = bossRows[i]
	if r then return r end
	r = CreateFrame("Frame", nil, pg.Body)
	r.Num = W.Text(r, "number", "textMuted")
	r.Num:SetJustifyH("CENTER")
	r.Num:SetWidth(PAD)
	r.Num:SetPoint("CENTER", r, "TOPLEFT", GUT, -24)
	r.Name = W.Text(r, "title", "text")
	r.Name:SetPoint("LEFT", r, "TOPLEFT", PAD, -24)
	r.Level = W.Text(r, "small", "textMuted")
	r.Level:SetPoint("LEFT", r.Name, "RIGHT", 10, 0)
	r.Loot = W.Button(r, "", function(self) DS.SetBossLoot(self.psBoss) end, { ghost = true, icon = "chevron-right", height = 24 })
	r.NoLoot = label(r, L["No boss drops known"])
	r.Rule = W.Divider(r)
	r.Rule:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", PAD, 0)
	r.Rule:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", -PAD, 0)
	bossRows[i] = r
	return r
end

local function tie(i)
	local t = ties[i]
	if t then return t end
	t = CreateFrame("Button", nil, pg.Body)
	t:SetHeight(TIE_H)
	W.Hover(t)
	t.Glyph = W.Tex(t, "ARTWORK", "icon-kill", "textDim")
	t.Glyph:SetSize(12, 12)
	t.Glyph:SetPoint("LEFT", t, "LEFT", 4, 0)
	t.Text = W.Text(t, "label", "textDim")
	t.Text:SetPoint("LEFT", t, "LEFT", 24, 0)
	t:SetScript("OnClick", ns.Hook("click Dungeons t", function(self) DS.ShowQuest(self.psQuest) end))
	-- The quest's tooltip (UI.QuestTip), what a click does under it.
	t:SetScript("OnEnter", function(self)
		if self.psQuest then UI.QuestTip(self, self.psQuest, "ANCHOR_TOP", { { L["Show the quest"], Theme.Accent() } }, self.psTitle) end
	end)
	t:SetScript("OnLeave", W.HideTip)
	ties[i] = t
	return t
end

-- An attunement's head on the Attunement tab: state glyph, name, state
-- chip, facts, our note, the item with whether it is owned, and "Guide me
-- through it".
local function attHead(i)
	local h = atts[i]
	if h then return h end
	h = CreateFrame("Frame", nil, pg.Body)
	h.Tiles = {}
	h.Glyph = W.Tex(h, "ARTWORK", "icon-dungeon", "dungeon")
	h.Glyph:SetSize(14, 14)
	h.Glyph:SetPoint("CENTER", h, "TOPLEFT", GUT, -30)
	h.Title = W.Text(h, "title", "quest")
	h.Title:SetPoint("LEFT", h, "TOPLEFT", PAD, -30)
	h.State = W.Chip(h)
	h.State:SetPoint("LEFT", h.Title, "RIGHT", 10, 0)
	h.Meta = W.Text(h, "small", "textMuted")
	h.Meta:SetPoint("TOPLEFT", h, "TOPLEFT", PAD, -46)
	h.Note = W.Text(h, "note", "textDim")
	h.Note:SetWordWrap(true)
	h.Note:SetJustifyV("TOP")
	h.Note:SetJustifyH("LEFT")
	h.Note:SetPoint("TOPLEFT", h, "TOPLEFT", PAD, -66)
	h.Owned = W.Text(h, "small", "textMuted")
	h.Guide = W.Button(h, L["Guide me through it"], function(self) DS.Attune(self.psAtt) end, { height = 28, icon = "icon-goto" })
	h.Guide:SetPoint("RIGHT", h, "TOPRIGHT", -(PAD - 12), -30)
	h.Rule = W.Divider(h)
	h.Rule:SetPoint("BOTTOMLEFT", h, "BOTTOMLEFT", PAD, 0)
	h.Rule:SetPoint("BOTTOMRIGHT", h, "BOTTOMRIGHT", -PAD, 0)
	atts[i] = h
	return h
end

-- One step of an attunement: its state glyph in the gutter, what to do and
-- where; a click sets the arrow there.
local function attStep(i)
	local r = attSteps[i]
	if r then return r end
	r = CreateFrame("Button", nil, pg.Body)
	r:SetHeight(TIE_H)
	W.Hover(r)
	r.Glyph = W.Tex(r, "ARTWORK", "circle", "textMuted")
	r.Glyph:SetSize(12, 12)
	r.Glyph:SetPoint("CENTER", r, "LEFT", GUT, 0)
	r.Text = W.Text(r, "label", "text")
	r.Text:SetPoint("LEFT", r, "LEFT", PAD, 0)
	r.Sub = W.Text(r, "small", "textMuted")
	r.Sub:SetPoint("LEFT", r.Text, "RIGHT", 10, 0)
	r:SetScript("OnClick", ns.Hook("click Dungeons r", guideTo))
	r:SetScript("OnEnter", W.SimpleTip)
	r:SetScript("OnLeave", W.HideTip)
	attSteps[i] = r
	return r
end

-- A place marker on a painting: a dark well under a ring and dot.
local function marker(parent, glyph, color, size)
	local m = CreateFrame("Frame", nil, parent)
	m:SetSize(size, size)
	m.Well = m:CreateTexture(nil, "ARTWORK")
	m.Well:SetTexture(Theme.Media("circle"))
	m.Well:SetAllPoints(m)
	W.Painter(m.Well, function(t)
		local r, g, b = Theme.Color("scrim")
		t:SetVertexColor(r, g, b, 0.78)
	end)
	m.Glyph = W.Tex(m, "OVERLAY", glyph, color)
	m.Glyph:SetSize(size - 6, size - 6)
	m.Glyph:SetPoint("CENTER", m, "CENTER", 0, 0)
	return m
end

local function entranceMarker(parent)
	local m = marker(parent, "qol-ring", "dungeon", 24)
	m.Dot = W.Tex(m, "OVERLAY", "circle", "dungeon")
	m.Dot:SetSize(7, 7)
	m.Dot:SetPoint("CENTER", m, "CENTER", 0, 0)
	return m
end

local function placeOn(m, art, x, y)
	local cw, ch = art.Canvas:GetWidth(), art.Canvas:GetHeight()
	m:ClearAllPoints()
	m:SetPoint("CENTER", art.Canvas, "TOPLEFT", (x or 50) / 100 * cw, -(y or 50) / 100 * ch)
end

local function giverEnter(self)
	W.Tooltip(self, "ANCHOR_TOP", self.psName, self.psLines)
end

local function giver(i)
	local g = givers[i]
	if g then return g end
	g = marker(pg.MapArt, "icon-accept", "quest", 20)
	g:SetFrameLevel(pg.MapArt.Over:GetFrameLevel() + 2)
	g:EnableMouse(true)
	g:SetScript("OnEnter", giverEnter)
	g:SetScript("OnLeave", W.HideTip)
	givers[i] = g
	return g
end

---------------------------------------------------------------------------
-- Build
---------------------------------------------------------------------------

-- The header painting's left side darkens toward the title.
local function scrim(parent)
	local t = parent:CreateTexture(nil, "BACKGROUND", nil, 1)
	t:SetTexture(Theme.Media("white"))
	W.Painter(t, function(tex)
		local r, g, b = Theme.Color("scrim")
		if tex.SetGradient and CreateColor then
			tex:SetVertexColor(1, 1, 1, 1)
			tex:SetGradient("HORIZONTAL", CreateColor(r, g, b, 0.72), CreateColor(r, g, b, 0))
		else
			tex:SetVertexColor(r, g, b, 0.4)
		end
	end)
	return t
end

-- The hub's title and subtitle, veiled over a dungeon's zone art or back:
-- by their colour's alpha (W.Color's psVeiled), which a theme repaint keeps.
-- A bare SetAlpha(0) did not: the repaint (a UI scale or display size
-- change) set their colour back on, and in the client a string's colour
-- alpha is its alpha, so they drew over the art (#1753's pattern).
local function veilHeader(veiled)
	for _, fs in ipairs({ hub.Title, hub.Subtitle }) do
		fs.psVeiled = veiled or nil
		fs:SetAlpha(veiled and 0 or 1)
		W.Recolor(fs)
	end
end

local function restoreHeader()
	if not hub then return end
	veilHeader(false)
	hub.Band:Show()
end

local function segPaint(f)
	for _, b in ipairs(segs) do
		local on = b.psKey == f
		b.Selected:SetShown(on)
		W.Color(b.Label, on and "text" or "textMuted")
	end
end

function DS.Build(parent, shell)
	if root then return root end
	hub = shell
	root = CreateFrame("Frame", nil, parent)
	root:SetAllPoints(parent)
	local MW = mainWidth()

	home = CreateFrame("Frame", nil, root)
	home:SetAllPoints(root)
	-- The emblem engraving, behind an empty state only (the shell's own sits
	-- under the guide list, hidden while a section shows).
	home.Watermark = home:CreateTexture(nil, "BACKGROUND", nil, -4)
	home.Watermark:SetTexture(Theme.Media("watermark"))
	home.Watermark:SetSize(300, 300)
	home.Watermark:SetPoint("CENTER", home, "CENTER", 0, 0)
	W.Painter(home.Watermark, function(t) t:SetVertexColor(Theme.Wash("watermark")) end)
	home.Watermark:Hide()
	home.Scroll = W.Scroll(home)
	home.Scroll:SetPoint("TOPLEFT", home, "TOPLEFT", 0, 0)
	home.Scroll:SetPoint("BOTTOMRIGHT", home, "BOTTOMRIGHT", -4, 4)
	home.Body = home.Scroll.Child
	home.Body:SetWidth(MW)
	home.Scroll:HookScript("OnVerticalScroll", function() DS.PaintVisible() end)
	home.Scroll:HookScript("OnMouseWheel", function() DS.PaintVisible() end)
	home.EmptyTitle = W.Text(home.Body, "display", "text")
	home.EmptyTitle:SetPoint("TOPLEFT", home.Body, "TOPLEFT", PAD, -28)
	home.EmptyNote = W.Text(home.Body, "note", "textDim")
	home.EmptyNote:SetWordWrap(true)
	home.EmptyNote:SetSpacing(3)
	home.EmptyNote:SetJustifyV("TOP")
	home.EmptyNote:SetWidth(min(520, MW - PAD * 2))
	home.EmptyNote:SetPoint("TOPLEFT", home.EmptyTitle, "BOTTOMLEFT", 0, -10)
	-- The chosen dungeons (DS.Pick): a bar at the foot while two or more are.
	local bar = CreateFrame("Frame", nil, home)
	bar:SetHeight(DS.Choice.BAR_H)
	bar:SetPoint("BOTTOMLEFT", home, "BOTTOMLEFT", 0, 0)
	bar:SetPoint("BOTTOMRIGHT", home, "BOTTOMRIGHT", -4, 0)
	bar:SetFrameLevel(home.Scroll:GetFrameLevel() + 10)
	bar:EnableMouse(true)
	Theme.Skin(bar, "panel")
	bar.Clear = W.Button(bar, L["Clear"], function() DS.ClearPicks() end, { ghost = true, height = 28 })
	bar.Clear:SetPoint("RIGHT", bar, "RIGHT", -PAD, 0)
	bar.HandIn = W.Button(bar, L["Hand in their quests"], function() DS.HandInAll() end, { height = 28, icon = "icon-turnin" })
	bar.HandIn:SetPoint("RIGHT", bar.Clear, "LEFT", -8, 0)
	bar.HandIn.psTip = L["One guide that hands in the chosen dungeons' quests, the shortest way from where you stand. It opens in a new tab."]
	bar.Pickup = W.Button(bar, L["Pick up their quests"], function() DS.PickUpAll() end, { primary = true, height = 28, icon = "icon-accept" })
	bar.Pickup:SetPoint("RIGHT", bar.HandIn, "LEFT", -8, 0)
	bar.Pickup.psTip = L["One guide to every chosen dungeon's quests, the shortest way from where you stand. It opens in a new tab."]
	bar.Text = W.Text(bar, "label", "text")
	bar.Text:SetWordWrap(false)
	bar.Text:SetJustifyH("LEFT")
	bar.Text:SetPoint("LEFT", bar, "LEFT", PAD, 0)
	bar.Text:SetPoint("RIGHT", bar.Pickup, "LEFT", -12, 0)
	bar:Hide()
	home.PickBar = bar

	pg = CreateFrame("Frame", nil, root)
	pg:SetAllPoints(root)
	pg.Scroll = W.Scroll(pg)
	pg.Scroll:SetPoint("TOPLEFT", pg, "TOPLEFT", 0, 0)
	pg.Scroll:SetPoint("BOTTOMRIGHT", pg, "BOTTOMRIGHT", -4, 4)
	pg.Body = pg.Scroll.Child
	pg.Body:SetWidth(MW)
	pg.Scroll:HookScript("OnVerticalScroll", function() DS.PaintQuests() end)
	pg.Scroll:HookScript("OnMouseWheel", function() DS.PaintQuests() end)
	-- Measures objectives before any block is drawn.
	pg.Measure = W.Text(pg, "note", "text")
	pg.Measure:SetWordWrap(true)
	pg.Measure:Hide()
	pg.MeasureStart = W.Text(pg, "label", "text") -- a quest's start line
	pg.MeasureStart:SetWordWrap(true)
	pg.MeasureStart:Hide()

	-- The header painting, in the shell's header band under its close.
	local art = ZoneArt.Create(pg, MW, SH.header, "bg")
	art.psZoom = 1.5
	art:SetPoint("TOPLEFT", hub.Header, "TOPLEFT", 0, 0)
	pg.Art = art
	art.Rule:Hide() -- the tab row draws the line under the band
	art.Scrim = scrim(art.Over)
	art.Scrim:SetPoint("TOPLEFT", art, "TOPLEFT", 0, 0)
	art.Scrim:SetPoint("BOTTOMLEFT", art, "BOTTOMLEFT", 0, 0)
	art.Scrim:SetWidth(floor(MW * 0.62))
	art.Entrance = entranceMarker(art)
	art.Entrance:SetFrameLevel(art.Over:GetFrameLevel() + 1)
	local over = CreateFrame("Frame", nil, art)
	over:SetAllPoints(art)
	over:SetFrameLevel(art.Over:GetFrameLevel() + 2)
	pg.Over = over
	pg.Back = W.IconButton(over, "chevron-left", 24, L["All dungeons"], function() DS.Home() end, 12)
	pg.Back:SetPoint("CENTER", art, "TOPLEFT", GUT, -46)
	pg.Title = textShadow(W.Text(over, "hero", "text"))
	pg.Title:SetPoint("TOPLEFT", art, "TOPLEFT", PAD, -32)
	pg.Forever = W.Chip(over)
	pg.Forever:SetPoint("LEFT", pg.Title, "RIGHT", 12, 0)
	-- The levels the quests here are worth (pageHeader places it after the
	-- Forever chip); hovering opens its panel on the hub (UI/LevelTip.lua).
	pg.XP = UI.LevelTip.Chip(over, hub)
	pg.Sub = textShadow(W.Text(over, "note", "textDim"))
	pg.Sub:SetSpacing(2)
	pg.Sub:SetPoint("TOPLEFT", pg.Title, "BOTTOMLEFT", 0, -8)
	pg.Wing = W.Button(over, "", function(button)
		if W.MenuShown(button) then return W.HideMenu() end
		local Dg = D()
		local parent = Dg.ParentKey(page)
		local items = { { text = L["All"], checked = page == parent,
			onClick = function() DS.SetWing(parent) end } }
		for _, wing in ipairs(Dg.Wings(parent) or {}) do
			local key = wing.key
			items[#items + 1] = { text = L[wing.name], checked = page == key,
				onClick = function() DS.SetWing(key) end }
		end
		W.ShowMenu(button, items, { current = true, short = true })
	end, { height = 28, icon = "chevron-down" })
	pg.Wing:SetPoint("TOPRIGHT", art, "TOPRIGHT", -52, -25)
	-- The actions, right to left from the band's corner (pageHeader places
	-- them): the primary one is "Hand in the quests" while quests here are
	-- finished, else "Pick up the quests" while there are quests to pick up,
	-- else "Guide me to the entrance".
	pg.HandIn = W.Button(over, L["Hand in the quests"], function() DS.HandIn() end, { primary = true, height = 28, icon = "icon-turnin" })
	pg.HandInQuiet = W.Button(over, L["Hand in the quests"], function() DS.HandIn() end, { height = 28, icon = "icon-turnin" })
	pg.Pickup = W.Button(over, L["Pick up the quests"], function() DS.PickUp() end, { primary = true, height = 28, icon = "icon-accept" })
	pg.PickupQuiet = W.Button(over, L["Pick up the quests"], function() DS.PickUp() end, { height = 28, icon = "icon-accept" })
	pg.PickupNone = W.Button(over, L["Nothing to pick up"], function() DS.PickUp() end, { height = 28 })
	pg.Go = W.Button(over, L["Guide me to the entrance"], function(button) DS.GuideThere(button) end, { primary = true, height = 28, icon = "icon-goto" })
	pg.Go.psTip = L["Set the arrow to the entrance."]
	pg.GoQuiet = W.Button(over, L["Guide me to the entrance"], function(button) DS.GuideThere(button) end, { height = 28, icon = "icon-goto" })
	pg.GoQuiet.psTip = pg.Go.psTip
	pg.MapBtn = W.Button(over, L["Show on map"], function(button) DS.ShowOnMap(button) end, { height = 28 })

	pg.MapArt = ZoneArt.Create(pg.Body, MW - PAD * 2, MAP_H, "bg")
	pg.MapArt.psZoom = 1
	pg.MapArt:SetPoint("TOPLEFT", pg.Body, "TOPLEFT", PAD, -24)
	pg.MapArt.Entrance = entranceMarker(pg.MapArt)
	pg.MapArt.Entrance:SetFrameLevel(pg.MapArt.Over:GetFrameLevel() + 3)
	pg.MapNote = W.Text(pg.Body, "note", "textDim")
	pg.MapNote:SetWordWrap(true)
	pg.MapNote:SetJustifyV("TOP")
	pg.MapNote:SetWidth(MW - PAD * 2)
	pg.MapNote:SetPoint("TOPLEFT", pg.MapArt, "BOTTOMLEFT", 0, -14)
	pg.EmptyTitle = W.Text(pg.Body, "display", "text")
	pg.EmptyNote = W.Text(pg.Body, "note", "textDim")
	pg.EmptyNote:SetWordWrap(true)
	pg.EmptyNote:SetSpacing(3)
	pg.EmptyNote:SetJustifyV("TOP")
	pg.EmptyNote:SetWidth(min(520, MW - PAD * 2))
	pg.EmptyNote:SetPoint("TOPLEFT", pg.EmptyTitle, "BOTTOMLEFT", 0, -10)

	-- The faction filter, at the right of the tab row (the guide menu's
	-- segments), this character's faction first.
	segs = {}
	local order = { "Alliance", "Horde", "All" }
	if UI.PlayerFaction() == "Horde" then order = { "Horde", "Alliance", "All" } end
	local x = -(SH.pad - 12)
	for i = #order, 1, -1 do
		local f = order[i]
		local b = CreateFrame("Button", nil, hub.TabRow)
		b:SetHeight(24)
		b.psKey = f
		W.Hover(b)
		b.Selected = W.Fill(b, "panelAlt", "BACKGROUND", 0)
		b.Label = W.Text(b, "small", "textMuted")
		b.Label:SetPoint("CENTER", b, "CENTER", 0, 0)
		b.Label:SetText(f == "All" and L["All"] or ns.FactionName(f))
		b:SetWidth(floor(b.Label:GetStringWidth() + 20 + 0.5))
		b:SetPoint("RIGHT", hub.TabRow, "RIGHT", x, 0)
		b:SetScript("OnClick", ns.Hook("click Dungeons b", function(self) DS.SetFaction(self.psKey) end))
		b.psTip = L["Faction filter"]
		b:SetScript("OnEnter", W.SimpleTip)
		b:SetScript("OnLeave", W.HideTip)
		b:Hide()
		x = x - b:GetWidth() - 2
		segs[i] = b
	end

	-- The picker hides the section parent when leaving Dungeons. Hiding the
	-- whole hub leaves that parent's shown state intact, so its page can resume.
	root:SetScript("OnHide", function(self)
		if self:IsShown() and parent:IsShown() then return end
		restoreHeader()
		UI.LevelTip.Hide()
		for _, b in ipairs(segs) do b:Hide() end
	end)
	return root
end

---------------------------------------------------------------------------
-- Home
---------------------------------------------------------------------------

local function hidePool(pool, from)
	for i = from or 1, #pool do pool[i]:Hide() end
end

-- A dungeon's painting: its zone framed on the entrance, or the whole zone
-- where only the zone is known (Forever's dungeons nobody has walked into
-- yet), else its own loading screen (Dungeons.Art), so no dungeon shows the
-- bare night band. banner (a list card, the page header): the loading
-- screen first (cropped around what it shows), the map's painting only where
-- the client has none for it. -> "entrance" | "zone" | "picture" | nil
local function paintDungeon(art, d, index, banner)
	local pic = D().Art and D().Art(d.key)
	if banner and pic and ZoneArt.Picture(art, pic) then return "picture" end
	local e = d.entrance
	if ZoneArt.Paint(art, e and e.map or d.zone, e and e.x, e and e.y, index) then
		return (e and e.map) and "entrance" or "zone"
	end
	if pic and ZoneArt.Picture then return ZoneArt.Picture(art, pic) and "picture" end
	return nil
end

-- Paint the cards in view (and one line past it); the rest wait.
function DS.PaintVisible()
	if not (home and home:IsShown()) then return end
	local top = home.Scroll:GetVerticalScroll() or 0
	local view = viewHeight()
	for i = 1, (home.psCount or 0) do
		local c = cards[i]
		local key = c.psKey
		if c.psPainted ~= key and c.psY < top + view + CARD_H and c.psY + CARD_H > top - CARD_H then
			c.psArt = paintDungeon(c.Art, c.psEntry, i, true)
			c.psPainted = key
			shown.painted = (shown.painted or 0) + 1
		end
	end
end

-- q: the search (lower case) or nil; while searching, each entry counts its matches, as the guide categories do (#2776).
local function navItems(plevel, f, q)
	local items = {}
	local counts, level, all, raids, anyRaid = {}, 0, 0, 0, false
	for _, d in ipairs(list()) do
		local hit = matches(d, q)
		if d.kind == "raid" then
			anyRaid = true
			if hit then raids = raids + 1 end
		elseif hit then
			all = all + 1
			local k = bandOf(d.minLevel)
			if k then counts[k] = (counts[k] or 0) + 1 end
			if forYouAs(d, plevel, f) then level = level + 1 end
		end
	end
	items[1] = { key = "level", label = L["For your level"], icon = "qol-target", count = level }
	items[2] = { key = "all", label = L["All dungeons"], icon = "icon-dungeon", count = all }
	for _, b in ipairs(BANDS) do
		items[#items + 1] = { key = b.key, label = bandLabel(b.key), icon = "icon-level", count = counts[b.key] or 0 }
	end
	if anyRaid then items[#items + 1] = { key = "raid", label = L["Raids"], icon = "icon-kill", count = raids } end
	return items, level
end

local function defaultBand(plevel)
	if band then return band end
	local _, level = navItems(plevel, factionKey())
	return level > 0 and "level" or "all"
end

-- A dungeon's facts ("Levels 17–24 · The Barrens · ...", on its card and
-- under its name), broken onto more lines between two facts where one line
-- is too narrow.
local function factLines(fs, facts, width)
	local lines, line = {}, nil
	for _, fact in ipairs(facts) do
		local candidate = line and (line .. DOT .. fact) or fact
		if line and W.TextWidth(fs, candidate) > width then
			lines[#lines + 1] = line
			line = fact
		else
			line = candidate
		end
	end
	lines[#lines + 1] = line or ""
	return concat(lines, "\n")
end

-- The enemy-territory warning (Dungeons.EnemyEntrance) for the filter's side,
-- this character's under All, in the warning colour; nil when it needs none.
local function enemyWarning(d, f)
	local side = SIDE[f] or SIDE[UI.PlayerFaction() or ""]
	local text = D().EnemyEntrance and D().EnemyEntrance(d.key, side)
	return text and ("|c" .. Theme.Hex("warning") .. text .. "|r") or nil
end

local function paintCard(c, d, f, plevel, key)
	c.psKey, c.psEntry = d.key, d
	c.Name:SetText(d.name)
	c.Pick:SetChecked(DS.Choice.has(d.key))
	local facts = {}
	local lv = UI.LevelRange(d.minLevel, d.maxLevel)
	if lv then facts[#facts + 1] = lv end
	local best = bestAtFact(d)
	if best then facts[#facts + 1] = best end
	local zn = d.zoneName or (d.zone and mapName(d.zone))
	if zn then facts[#facts + 1] = zn end
	local n, a, h = questCount(d, f)
	if f == "All" and a ~= h and a > 0 and h > 0 then
		facts[#facts + 1] = format(L["%d Alliance, %d Horde quests"], a, h)
	elseif f == "All" and a ~= h then
		local k = max(a, h)
		if k == 1 then
			facts[#facts + 1] = a > 0 and L["1 Alliance quest"] or L["1 Horde quest"]
		else
			facts[#facts + 1] = format(a > 0 and L["%d Alliance quests"] or L["%d Horde quests"], k)
		end
	elseif n == 0 then
		facts[#facts + 1] = f == "All" and L["No quests known"] or format(L["No %s quests"], ns.FactionName(f))
	else
		facts[#facts + 1] = n == 1 and L["1 quest"] or format(L["%d quests"], n)
	end
	local cw = c:GetWidth()
	local right = PAD - CARD_X
	-- Under For your level every card is; elsewhere the chip marks them. One
	-- 4+ levels under where it suits best says so, calmly, everywhere.
	local isTough = forYou(d, plevel) and tough(d, plevel)
	if isTough or (key ~= "level" and forYou(d, plevel)) then
		local w = W.SetChip(c.Yours, isTough and L["Tough at your level"] or L["Your level"], not isTough and "accent" or nil)
		c.Yours:ClearAllPoints()
		c.Yours:SetPoint("RIGHT", c, "TOPRIGHT", -right, -(CARD_ART + 20))
		right = right + w + 6
	else
		c.Yours:Hide()
	end
	if d.forever then
		local w = W.SetChip(c.Forever, L["Forever"])
		c.Forever:ClearAllPoints()
		c.Forever:SetPoint("RIGHT", c, "TOPRIGHT", -right, -(CARD_ART + 20))
		right = right + w + 6
	else
		c.Forever:Hide()
	end
	local statsW = max(60, cw - (PAD - CARD_X) - right - 6)
	c.Stats:SetWidth(statsW)
	local text = factLines(c.Stats, facts, statsW)
	local warn = enemyWarning(d, f)
	if warn then text = text .. "\n" .. warn end
	c.Stats:SetText(text)
	W.Color(c.Stats, n > 0 and "textDim" or "textMuted")
end

local function renderHome(plevel)
	home:Show()
	pg:Hide()
	restoreHeader()
	hub.psKeepTabRow = true
	W.ShellTabs(hub, nil)
	hub.psKeepTabRow = nil
	local f = factionKey()
	local key = (filter ~= "" and searchBand) or defaultBand(plevel)
	local rows = entries(key, plevel, f)
	-- The header: where you are and what the grid holds.
	local title, sub
	if filter ~= "" then
		title = L["Search"]
		sub = #rows == 1 and format(L["1 result for \226\128\156%s\226\128\157"], filter) or format(L["%d results for \226\128\156%s\226\128\157"], #rows, filter)
	elseif key == "level" then
		title = L["For your level"]
		sub = format(#rows == 1 and L["Level %d  \194\183  1 dungeon to run now"] or L["Level %d  \194\183  %d dungeons to run now"], plevel, #rows)
	elseif key == "raid" then
		title = L["Raids"]
		sub = #rows == 1 and L["1 raid"] or format(L["%d raids"], #rows)
	elseif key == "all" then
		title = L["Dungeons"]
		sub = format(L["%d dungeons  \194\183  every quest, where it starts and what it gives"], #rows)
	else
		title = format(L["Levels %s"], bandLabel(key))
		sub = #rows == 1 and L["1 dungeon"] or format(L["%d dungeons"], #rows)
	end
	W.ShellTitle(hub, title, sub)
	home.Watermark:SetShown(#rows == 0)

	local MW = mainWidth()
	local cw = floor((MW - CARD_X * 2 - CARD_GAP) / 2)
	local y = 20
	local nh, col, lastBand = 0, 0, nil
	for i, d in ipairs(rows) do
		-- Under All, the level bands head their cards.
		if key == "all" and filter == "" then
			local b = bandOf(d.minLevel) or "other"
			if b ~= lastBand then
				if col == 1 then y = y + CARD_H + CARD_GAP end
				col = 0
				nh = nh + 1
				local h = head(nh)
				h:ClearAllPoints()
				h:SetPoint("TOPLEFT", home.Body, "TOPLEFT", PAD, -(y - 20))
				h:SetWidth(MW - PAD * 2)
				W.SetSection(h, b == "other" and L["Level not known"] or format(L["Levels %s"], bandLabel(b)))
				h:Show()
				y = y + 34
				lastBand = b
			end
		end
		local c = card(i)
		paintCard(c, d, f, plevel, filter ~= "" and "search" or key)
		c.psY = y
		c:ClearAllPoints()
		c:SetPoint("TOPLEFT", home.Body, "TOPLEFT", CARD_X + col * (cw + CARD_GAP), -y)
		c:Show()
		if col == 1 then
			y = y + CARD_H + CARD_GAP
			col = 0
		else
			col = 1
		end
	end
	if col == 1 then y = y + CARD_H + CARD_GAP end
	home.psCount = #rows
	hidePool(cards, #rows + 1)
	hidePool(heads, nh + 1)
	local empty = #rows == 0
	home.EmptyTitle:SetShown(empty)
	home.EmptyNote:SetShown(empty)
	if empty then
		home.EmptyTitle:SetText(filter ~= "" and L["No dungeon by that name"] or L["Nothing here yet"])
		home.EmptyNote:SetText(filter ~= "" and L["Try part of the name, such as \226\128\156caverns\226\128\157."] or L["No dungeon in this band is known yet."])
		y = 120
	end
	-- The chosen dungeons' bar, with room under the last cards for it.
	local chosen = DS.Picked()
	local bar = home.PickBar
	if #chosen >= 2 then
		local names = {}
		for i, k in ipairs(chosen) do
			local d = D().Get(k)
			names[i] = d and d.name or k
		end
		bar.Text:SetText(format(L["%d dungeons chosen: %s"], #chosen, concat(names, ", ")))
		bar:Show()
		y = y + DS.Choice.BAR_H
	else
		bar:Hide()
	end
	W.SetScrollContent(home.Scroll, y + 8)
	shown.view, shown.band, shown.cards, shown.heads, shown.painted = "home", key, #rows, nh, 0
	shown.picked = #chosen
	DS.PaintVisible()
end

---------------------------------------------------------------------------
-- A dungeon page
---------------------------------------------------------------------------

local function pageHeader(d)
	local art = pg.Art
	local e = d.entrance
	local painted = paintDungeon(art, d, 1, true)
	if painted == "entrance" then
		placeOn(art.Entrance, art, e.x, e.y)
		art.Entrance:Show()
	else
		art.Entrance:Hide()
	end
	art:Show()
	hub.Band:Hide()
	veilHeader(true)
	hub.Close:SetFrameLevel(pg.Over:GetFrameLevel() + 2)
	local facts = {}
	local lv = UI.LevelRange(d.minLevel, d.maxLevel)
	if lv then facts[#facts + 1] = format(L["Levels %s"], lv) end
	local best = bestAtFact(d)
	if best then facts[#facts + 1] = best end
	local zm = (e and e.map) or d.zone
	local z = d.zoneName or (zm and mapName(zm))
	if z then facts[#facts + 1] = z end
	if d.players then
		facts[#facts + 1] = (d.playersMax and d.playersMax > d.players) and format(L["%d-%d players"], d.players, d.playersMax) or format(L["%d players"], d.players)
	end
	if (d.bosses or 0) > 0 then facts[#facts + 1] = d.bosses == 1 and L["1 boss"] or format(L["%d bosses"], d.bosses) end
	local sub = concat(facts, DOT)
	W.ShellTitle(hub, d.name, sub)
	pg.Title:SetText(d.name)
	pg.Sub:SetText(sub)
	local MW = mainWidth()
	if d.forever then
		W.SetChip(pg.Forever, L["Forever"])
	else
		pg.Forever:Hide()
	end
	-- The levels chip: what the quests still to do are worth, after the
	-- Forever chip; none at 60 or with no XP to count. With the pick-up and
	-- hand-in plans, worked out once per page (memo).
	local Dg, LKm = D(), ns.Lookup
	local wings = Dg.Wings(Dg.ParentKey(d.key))
	pg.Wing:SetShown(wings ~= nil)
	if wings then
		local current = L["All"]
		for _, wing in ipairs(wings) do
			if wing.key == d.key then current = L[wing.name]; break end
		end
		local label = wings[1].entranceOnly and L["Entrance"] or wings[1].activity and L["Wing"] or L["Route"]
		local profile = Dg.Profile(d.key)
		if profile and profile.manualOnly then label = L["Route"] end
		W.SetButtonText(pg.Wing, label .. " · " .. current)
	end
	local m = memoFor(d.key, factionKey())
	local hd = m.header
	if not hd then
		local guided = LKm and LKm.Guide
		hd = { xs = Dg.QuestXP and Dg.QuestXP(d.key) or false,
			plan = guided and Dg.PickupPlan and Dg.PickupPlan(d.key) or false,
			keys = guided and Dg.KeyMissing and Dg.KeyMissing(d.key) and 1 or 0,
			hplan = guided and Dg.HandinPlan and Dg.HandinPlan(d.key) or false }
		m.header = hd
	end
	local xs = hd.xs or nil
	if UI.LevelTip.Set(pg.XP, xs, { head = L["If you finish the quests here"], need = L["You are level %d. Level %d is recommended for the quests here; from there:"] }) then
		pg.XP:ClearAllPoints()
		if d.forever then
			pg.XP:SetPoint("LEFT", pg.Forever, "RIGHT", 6, 0)
		else
			pg.XP:SetPoint("LEFT", pg.Title, "RIGHT", 12, 0)
		end
	end
	-- The actions, right to left: the primary first.
	local go = e ~= nil and ns.Nav ~= nil
	local plan = hd.plan or nil
	local hplan = hd.hplan or nil
	local take = plan and #plan.take or 0
	-- Quests in the log whose items wait at their giver (#4042) need the guide too.
	local fetch = plan and #(plan.fetch or {}) or 0
	local hand = hplan and #hplan.hand + #(hplan.errands or {}) or 0
	local logged = hplan and #hplan.hand + #hplan.unfinished + #hplan.inside + #hplan.unplaced or 0
	-- A key or attunement still missing is a pick-up too: the guide is its steps and the way in.
	local keys = hd.keys or 0
	local lead = hand > 0 and "handin" or (take > 0 or fetch > 0 or keys > 0) and "pickup" or "go"
	local side = SIDE[UI.PlayerFaction() or ""]
	local none = plan ~= nil and take == 0 and fetch == 0 and #Dg.Quests(d.key, side) > 0 and lead == "go"
	-- The quests that wait for a level say so on the button and in its tip
	-- (Dungeons.PickupLabel, WaitingLines: "3 now · 2 at level 16").
	local waiting = plan and Dg.WaitingLines and Dg.WaitingLines(plan) or {}
	local label = plan and Dg.PickupLabel and Dg.PickupLabel(plan) or L["Pick up the quests"]
	local function withWaiting(lines)
		if #waiting > 0 then
			lines[#lines + 1] = L["Waiting:"]
			for _, w in ipairs(waiting) do lines[#lines + 1] = w end
		end
		return lines
	end
	if take > 0 or fetch > 0 or keys > 0 then
		local lines
		if take > 0 then
			lines = { format(take == 1 and L["A guide to the 1 quest here you can take, with what comes before it, ending at the entrance."]
				or L["A guide to the %d quests here you can take, with what comes before them, ending at the entrance."], take) }
			local carried = #plan.carried
			if carried > 0 then lines[#lines + 1] = carried == 1 and L["1 more is in your log already."] or format(L["%d more are in your log already."], carried) end
		elseif fetch == 0 then
			lines = { L["A guide to the key or attunement you still need, ending at the entrance."] }
		else
			lines = { fetch == 1 and L["A guide to the items 1 quest in your log needs from where it is given, ending at the entrance."]
				or format(L["A guide to the items %d quests in your log need from where they are given, ending at the entrance."], fetch) }
		end
		withWaiting(lines)
		lines[#lines + 1] = L["It opens in a new tab."]
		for _, b in ipairs({ pg.Pickup, pg.PickupQuiet }) do
			W.SetButtonText(b, label)
			b.psTip, b.psTipLines = label, lines
		end
	elseif none then
		local text = #waiting > 0 and label or L["Nothing to pick up"]
		W.SetButtonText(pg.PickupNone, text)
		pg.PickupNone.psTip, pg.PickupNone.psTipLines = text, withWaiting({ DS.NothingText(plan) })
	end
	if logged > 0 then
		local lines
		if hand > 0 then
			lines = { format(hand == 1 and L["A guide to where the 1 finished quest here is turned in, and the follow-ups it opens there."]
				or L["A guide to where the %d finished quests here are turned in, and the follow-ups they open there."], hand) }
			if logged > hand then lines[#lines + 1] = Dg.HandinText(hplan) end
			lines[#lines + 1] = L["It opens in a new tab."]
		else
			lines = { Dg.HandinText(hplan) }
		end
		for _, b in ipairs({ pg.HandIn, pg.HandInQuiet }) do b.psTip, b.psTipLines = L["Hand in the quests"], lines end
	end
	pg.HandIn:SetShown(lead == "handin")
	pg.HandInQuiet:SetShown(lead ~= "handin" and logged > 0)
	pg.Pickup:SetShown(lead == "pickup")
	pg.PickupQuiet:SetShown(lead == "handin" and (take > 0 or fetch > 0 or keys > 0))
	pg.PickupNone:SetShown(none)
	pg.Go:SetShown(go and lead == "go")
	pg.GoQuiet:SetShown(go and lead ~= "go")
	pg.MapBtn:SetShown(e ~= nil and ns.Compat.CanOpenWorldMap())
	-- In priority order; three at most, so the facts keep their room (the
	-- Map tab shows the entrance too).
	local order = lead == "handin" and { pg.HandIn, pg.PickupQuiet, pg.GoQuiet, pg.MapBtn }
		or lead == "pickup" and { pg.Pickup, pg.HandInQuiet, pg.GoQuiet, pg.MapBtn }
		or { pg.Go, pg.HandInQuiet, pg.PickupNone, pg.MapBtn }
	local prev, used, n = nil, 0, 0
	for _, b in ipairs(order) do
		if b:IsShown() and n == 3 then b:Hide() end
		if b:IsShown() then
			n = n + 1
			b:ClearAllPoints()
			if prev then
				b:SetPoint("RIGHT", prev, "LEFT", -8, 0)
				used = used + 8
			else
				b:SetPoint("BOTTOMRIGHT", art, "BOTTOMRIGHT", -(PAD - 12), 14)
			end
			used = used + b:GetWidth()
			prev = b
		end
	end
	local titleLimit = MW - PAD * 2 - 140
	if wings then
		local chips = (pg.Forever:IsShown() and pg.Forever:GetWidth() + 12 or 0)
			+ (pg.XP:IsShown() and pg.XP:GetWidth() + 12 or 0)
		titleLimit = min(titleLimit, MW - PAD - pg.Wing:GetWidth() - 64 - chips)
	end
	pg.Title:SetWidth(max(1, min(floor(pg.Title:GetStringWidth() + 1), titleLimit)))
	local subW = MW - PAD - 24 - used - (PAD - 12)
	pg.Sub:SetWidth(subW)
	pg.Sub:SetText(factLines(pg.Sub, facts, subW))
end

-- Why a page has nothing to pick up, in one sentence.
function DS.NothingText(plan)
	local text = L["Nothing to pick up before the run: the quests here for you are done, already in your log, or start inside the dungeon or later in their chain."]
	local later = plan and plan.later or 0
	if later > 0 then
		text = text .. " " .. (later == 1 and L["1 more opens at a later level."] or format(L["%d more open at a later level."], later))
	end
	return text
end

local function emptyPage(title, text, y)
	pg.EmptyTitle:ClearAllPoints()
	pg.EmptyTitle:SetPoint("TOPLEFT", pg.Body, "TOPLEFT", PAD, -y)
	pg.EmptyTitle:SetText(title)
	pg.EmptyTitle:Show()
	pg.EmptyNote:SetText(text)
	pg.EmptyNote:Show()
	return y + 24 + 10 + pg.EmptyNote:GetStringHeight() + 24
end

-- Where each part of a quest block goes, from the data alone (the objective
-- measured on one shared string), so every block is placed before any is
-- drawn and only the ones in view are.
local function tilesPer()
	return max(1, floor((questWidth() - VALUE_X - PAD + TILE_GAP) / (TILE_W + TILE_GAP)))
end

local function tilesHeight(n)
	if n == 0 then return 0 end
	local per = tilesPer()
	return floor((n + per - 1) / per) * (TILE_H + 6) - 6
end

-- What drops the item that starts page quest q (Dungeons.StartDrops), inside
-- the dungeon or outside it (the Damp Note's Blackfathom Tide Priestesses,
-- in the tunnels before the portal, #1380), the likeliest first.
-- -> list | nil, insideOnly (every one of them inside)
local function dropsOf(q, key)
	local Dg = D()
	if not (key and Dg.StartDrops and (q.startItem or (q.start and q.start.kind == "item"))) then return nil, false end
	local d = Dg.StartDrops(key, q)
	if not d or #d.inside + #d.outside == 0 then return nil, false end
	local list = {}
	for _, s in ipairs(d.inside) do list[#list + 1] = s end
	for _, s in ipairs(d.outside) do list[#list + 1] = s end
	table.sort(list, function(a, b) return (a.chance or 0) > (b.chance or 0) end)
	return list, #d.outside == 0
end

-- Where a quest starts, and the line that says so: the giver or object, or
-- the item that starts it with what drops it: the boss, else the two
-- likeliest mobs or objects (dropsOf). -> point, text
local function startLine(q, key)
	local s = startOf(q, ns.PlayerPoint())
	if q.startItem and not (s and s.kind == "item") then s = { kind = "item", id = q.startItem.id, name = q.startItem.name, map = s and s.map, x = s and s.x, y = s and s.y, f = s and s.f, inside = s and s.inside } end
	local text = pointText(s)
	if s and s.kind == "item" and key then
		local from
		for _, boss in ipairs(D().Bosses(key)) do
			for _, t in ipairs(boss.quests or {}) do
				if t.id == q.id and t.how == "starts" then from = boss.name end
			end
		end
		if not from then
			local list = dropsOf(q, key)
			local a, b = list and list[1] and list[1].name, list and list[2] and list[2].name
			from = a and b and format(L["%s, %s"], a, b) or a
		end
		if from then
			text = "|c" .. Theme.Hex("item") .. ((type(s.id) == "number" and ns.Names.Item(s.id)) or s.name or "") .. "|r|c" .. Theme.Hex("textMuted") .. DOT .. "|r|c" .. Theme.Hex("textDim") .. format(L["drops from %s"], from) .. "|r"
		end
	end
	return s, text
end

function qpass.startTarget(q, key, start)
	local Dg = D()
	local target, name, first, turnIn, blocked
	if key and Dg.GiverTarget then target, name, first, turnIn, blocked = Dg.GiverTarget(key, q.id) end
	if not target and not blocked then
		start = start or startLine(q, key)
		target, name = start, start and start.name
	end
	if not canGuide(target) then
		return target, name, false, L["Not known"], { L["Where this quest starts is not known yet."] }
	end
	local tip = format(L["Set the arrow to %s"], name or L["the quest giver"])
	local line = first and format(turnIn and L["First turn in %s, which comes before this quest."] or L["First pick up %s, which comes before this quest."], ns.Quoted(first))
		or L["Where this quest starts."]
	return target, name, true, tip, { line }
end

local function plan(q, key)
	local VW = questWidth() - VALUE_X - PAD
	local p = {}
	local y = 74
	p.objective = D().ObjectiveText(q, key)
	if p.objective then
		p.objective = "\226\128\162  " .. p.objective:gsub("\n", "\n\226\128\162  ")
		p.obj = y
		local m = pg.Measure
		m:SetWidth(min(VW, 620))
		m:SetText(p.objective)
		y = y + max(16, m:GetStringHeight()) + 12
	end
	p.starts = y
	-- The start line wraps where it is too long for its half (paintQuest).
	local m = pg.MeasureStart
	m:SetWidth(floor((VW - 16) / 2) - 24)
	local _, startText = startLine(q, key)
	m:SetText(startText)
	y = y + max(22, 5 + m:GetStringHeight() + 5) + 12
	local nChain = #(q.chain or {})
	if nChain > 0 then
		p.chain = y
		y = y + nChain * CHAIN_H + 10
	end
	local rw = q.rewards or {}
	local nChoice, nGet = 0, 0
	for _, it in ipairs(rw.items or {}) do if it.choice then nChoice = nChoice + 1 else nGet = nGet + 1 end end
	if nChoice > 0 then
		p.choose = y
		y = y + tilesHeight(nChoice) + 10
	end
	if nGet > 0 then
		p.get = y
		y = y + tilesHeight(nGet) + 10
	end
	p.extras = rewardExtras(rw)
	-- The chain's worth, while one of its quests is still to do.
	local C, open = ns.Compat, false
	for _, cid in ipairs(q.chain or {}) do
		if not (C and C.IsQuestCompleted and C.IsQuestCompleted(cid)) then open = true end
	end
	local cs = open and D().ChainXP and D().ChainXP(key, q.id) or nil
	p.chainXP = cs and not cs.maxed and cs.xp > 0 and cs or nil
	if #p.extras > 0 or p.chainXP then
		p.more = y
		y = y + W.CHIP_H + 4
	end
	p.h = y + 14
	return p
end

-- Item tiles across the value column at y in the block; -> how many.
local function placeTiles(b, n0, items, choice, y)
	local per = tilesPer()
	local n = 0
	for _, it in ipairs(items) do
		if (it.choice and true or false) == choice then
			local t = tile(b, n0 + n + 1)
			local col, line = n % per, floor(n / per)
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", b, "TOPLEFT", VALUE_X + col * (TILE_W + TILE_GAP), -(y + line * (TILE_H + 6)))
			t.psID = it.id
			local icon = itemIcon(it.id)
			if icon then
				t.Icon:SetTexture(icon)
				t.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
				W.Uncolor(t.Icon)
				t.Icon:SetVertexColor(1, 1, 1, 1)
			else
				t.Icon:SetTexture(Theme.Media("icon-collect"))
				t.Icon:SetTexCoord(0, 1, 0, 1)
				W.Color(t.Icon, "textMuted")
			end
			paintTile(t, it.id, it.quality)
			local name = it.name or (L["Item"] .. " " .. tostring(it.id))
			if (it.count or 1) > 1 then name = format(L["%d x %s"], it.count, name) end
			t.Name:SetText(name)
			t:Show()
			n = n + 1
		end
	end
	return n
end

local function labelAt(fs, y)
	if not y then
		fs:Hide()
		return
	end
	fs:ClearAllPoints()
	fs:SetPoint("TOPLEFT", fs:GetParent(), "TOPLEFT", PAD, -y)
	fs:Show()
end

-- One quest block at top in the body, laid out by its plan p.
local function paintQuest(b, q, p, top, plevel, key, catalog)
	local MW = questWidth()
	local VW = MW - VALUE_X - PAD
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", pg.Body, "TOPLEFT", CARD_X, -top)
	b:SetWidth(MW)
	b:SetHeight(p and p.h or qpass.rowHeight)
	b.psQuest = q.id
	b.Chevron:SetTexture(Theme.Media(p and "chevron-down" or "chevron-right"))
	local state = questState(q, plevel)
	local g = STATE_GLYPH[state]
	b.Glyph:SetTexture(Theme.Media(g[1]))
	W.Color(b.Glyph, g[2])
	b.Title:SetText(q.title or (L["Quest"] .. " " .. tostring(q.id)))
	-- Done, or not for this character's class or race: the muted text colour
	-- (held legible), its chip says why; else the quest's difficulty colour,
	-- as on the Attunement tab and in the quest log.
	if state == "done" or state == "class" or state == "race" then W.Color(b.Title, "textMuted") else paintRGB(b.Title, difficulty(q.level, plevel)) end
	-- Right of the title line: actions, state, faction and catalog flags.
	local right = PAD + 20
	local compact = not p
	local hasChain = compact and #(q.chain or {}) > 0
	b.RowPin:SetShown(compact)
	b.RowChain:SetShown(hasChain)
	if compact then
		local pin = b.RowPin
		local target, name, go, tip, lines = qpass.startTarget(q, key)
		pin.psPoint, pin.psLabel, pin.psTip, pin.psTipLines = target, name, tip, lines
		W.SetIconState(pin, false, go)
		right = right + pin:GetWidth() + 6
		if hasChain then right = right + b.RowChain:GetWidth() + 4 end
	end
	local text, kind = stateChip(state, q)
	if text then
		local w = W.SetChip(b.State, text, kind)
		b.State:ClearAllPoints()
		b.State:SetPoint("RIGHT", b, "TOPRIGHT", -right, -28)
		right = right + w + 6
	else
		b.State:Hide()
	end
	if q.faction then
		local w = W.SetChip(b.Faction, ns.FactionName(q.faction == "A" and "A" or "H"))
		b.Faction:ClearAllPoints()
		b.Faction:SetPoint("RIGHT", b, "TOPRIGHT", -right, -28)
		right = right + w + 6
	else
		b.Faction:Hide()
	end
	local C = ns.Codex
	local rec = catalog and C and C.Quest(q.id)
	local badge = rawget(b, "Repeatable")
	if rec and rec.repeatable then
		badge = badge or W.Chip(b)
		b.Repeatable = badge
		local w = W.SetChip(badge, L["Repeatable"])
		badge:ClearAllPoints()
		badge:SetPoint("RIGHT", b, "TOPRIGHT", -right, -28)
		right = right + w + 6
	elseif badge then
		badge:Hide()
	end
	b.Title:SetWidth(max(80, min(floor(b.Title:GetStringWidth() + 1), MW - PAD - right - 12)))
	-- Level, requirement and flags.
	local meta = {}
	if q.level then meta[#meta + 1] = format(L["Level %d"], q.level) end
	if q.minLevel then meta[#meta + 1] = format(L["Requires level %d"], q.minLevel) end
	-- Who it is for: "Warlock only" in the class colour (#1730), races too.
	local who = whoText(q)
	if who then meta[#meta + 1] = who end
	-- An item that starts it: where it drops decides (dropsOf), else the page.
	if p then
		local drops, insideOnly = dropsOf(q, key)
		if (drops and insideOnly) or (not drops and q.inside) then meta[#meta + 1] = L["Picked up inside the dungeon"] end
		if q.shareable == true then meta[#meta + 1] = L["Shareable"] elseif q.shareable == false then meta[#meta + 1] = L["Not shareable"] end
	end
	b.Meta:SetText(concat(meta, DOT))
	b.Meta:SetWidth(MW - PAD * 2 - 20)
	b.Details:SetShown(p ~= nil)
	if not p then
		b:Show()
		return
	end
	-- Objective.
	labelAt(b.ObjLabel, p.obj and p.obj + 1)
	if p.obj then
		b.Obj:ClearAllPoints()
		b.Obj:SetPoint("TOPLEFT", b, "TOPLEFT", VALUE_X, -p.obj)
		b.Obj:SetWidth(min(VW, 620))
		b.Obj:SetText(p.objective)
		b.Obj:Show()
	else
		b.Obj:Hide()
	end
	-- Starts and ends, side by side.
	local y = p.starts
	local half = floor((VW - 16) / 2)
	local s, startText = startLine(q, key)
	labelAt(b.StartLabel, y + 4)
	b.StartPin:ClearAllPoints()
	b.StartPin:SetPoint("TOPLEFT", b, "TOPLEFT", VALUE_X - 4, -y)
	local target, tlabel, go, tip, lines = qpass.startTarget(q, key, s)
	b.StartPin.psPoint, b.StartPin.psLabel = target, tlabel
	b.StartPin.psTip, b.StartPin.psTipLines = tip, lines
	W.SetIconState(b.StartPin, false, go)
	local link = b.StartLink
	link.psPoint, link.psLabel = target, tlabel
	link.psTip, link.psTipLines = tip, lines
	link:SetEnabled(go)
	b.Start:ClearAllPoints()
	-- Its first line level with the pin's middle; a long one ("… drops from
	-- <boss>") wraps under it, and plan made the room.
	b.Start:SetPoint("TOPLEFT", b.StartPin, "TOPRIGHT", 4, -5)
	b.Start:SetWidth(half - 24)
	b.Start:SetText(startText)
	link:ClearAllPoints()
	link:SetPoint("LEFT", b.StartPin, "LEFT", 0, 0)
	link:SetWidth(26 + min(half - 24, floor(b.Start:GetStringWidth() + 1)))
	link:Show()
	local fin = endOf(q, ns.PlayerPoint())
	b.EndLabel:ClearAllPoints()
	b.EndLabel:SetPoint("TOPLEFT", b, "TOPLEFT", VALUE_X + half + 16, -(y + 4))
	b.EndPin:ClearAllPoints()
	b.EndPin:SetPoint("TOPLEFT", b, "TOPLEFT", VALUE_X + half + 16 + 40, -y)
	b.EndPin.psPoint, b.EndPin.psLabel = fin, fin and fin.name
	W.SetIconState(b.EndPin, false, canGuide(fin))
	b.End:ClearAllPoints()
	b.End:SetPoint("LEFT", b.EndPin, "RIGHT", 4, 0)
	b.End:SetWidth(half - 40 - 24)
	b.End:SetText(pointText(fin))
	-- The chain before it, oldest first, each with its own pin.
	local nChain = 0
	local nextStep = false
	labelAt(b.ChainLabel, p.chain and p.chain + 6)
	if p.chain then
		y = p.chain
		for _, id in ipairs(q.chain) do
			local cq = D().Quest(key, id) or { id = id }
			nChain = nChain + 1
			local r = chainRow(b, nChain)
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", b, "TOPLEFT", VALUE_X - 4, -y)
			r:SetWidth(VW + 4)
			local cs = questState(cq, plevel)
			local marked = cs ~= "done" and not nextStep
			if marked then nextStep = true end
			if marked then r.Highlight:Show() else r.Highlight:Hide() end
			if cs == "done" then
				r.Glyph:SetTexture(Theme.Media("check"))
				r.Glyph:SetSize(12, 12)
				W.Color(r.Glyph, "success")
				r.Glyph:Show()
				r.Number:Hide()
			else
				r.Glyph:Hide()
				r.Number:SetText(tostring(nChain))
				r.Number:Show()
			end
			r.Title:SetText(cq.title or (L["Quest"] .. " " .. tostring(id)))
			-- The next step is marked by its ground; titles keep the difficulty colour.
			if cs == "done" then W.Color(r.Title, "textMuted") else paintRGB(r.Title, difficulty(cq.level, plevel)) end
			local sub = {}
			if cq.level then sub[#sub + 1] = format(L["Level %d"], cq.level) end
			local cw = whoText(cq)
			if cw then sub[#sub + 1] = cw end
			local st = startOf(cq, ns.PlayerPoint())
			if st and st.name then
				local z = st.inside and L["inside the dungeon"] or mapName(st.map)
				sub[#sub + 1] = z and format(L["%s, %s"], st.name, z) or st.name
			end
			r.Sub:SetText(concat(sub, DOT))
			local room = VW + 4 - 24 - 30
			local tw = min(floor(r.Title:GetStringWidth() + 1), floor(room * 0.55))
			r.Title:SetWidth(tw)
			r.Sub:SetWidth(max(40, min(floor(r.Sub:GetStringWidth() + 1), room - tw - 10)))
			r.Pin.psPoint, r.Pin.psLabel = st, st and st.name
			r.psQuest, r.psLevel = cq, plevel
			W.SetIconState(r.Pin, false, canGuide(st))
			r:Show()
			y = y + CHAIN_H
		end
	end
	hidePool(b.Chains, nChain + 1)
	-- Rewards: the choice, the items you get, then XP, money and reputation.
	local items = (q.rewards or {}).items or {}
	local nTiles = 0
	labelAt(b.ChooseLabel, p.choose and p.choose + 10)
	if p.choose then nTiles = nTiles + placeTiles(b, nTiles, items, true, p.choose) end
	labelAt(b.GetLabel, p.get and p.get + 10)
	if p.get then nTiles = nTiles + placeTiles(b, nTiles, items, false, p.get) end
	hidePool(b.Tiles, nTiles + 1)
	labelAt(b.MoreLabel, p.more and p.more + 4 or nil)
	local x = VALUE_X
	for i, e in ipairs(p.extras) do
		local c = chip(b, i)
		local w = W.SetChip(c, e, "neutral")
		c:ClearAllPoints()
		c:SetPoint("TOPLEFT", b, "TOPLEFT", x, -p.more)
		x = x + w + 6
	end
	hidePool(b.Chips, #p.extras + 1)
	local cs = p.chainXP
	local cw = UI.LevelTip.Set(b.ChainXP, cs, cs and {
		head = L["If you finish this quest and the chain before it"],
		need = L["You are level %d. Level %d is recommended for the first quest in this chain; from there:"],
		chip = format(L["%s XP with its chain"], thousands(cs.xp)),
	} or nil)
	if cw then
		b.ChainXP:ClearAllPoints()
		b.ChainXP:SetPoint("TOPLEFT", b, "TOPLEFT", x, -p.more)
	end
	b:Show()
end

-- Draw the blocks in view (and a screen past it); the rest wait.
function DS.PaintQuests()
	if not (pg and pg:IsShown() and tab == "quests" and qpass.key) then return end
	local top = pg.Scroll:GetVerticalScroll() or 0
	local view = viewHeight()
	local n = 0
	for i, q in ipairs(qpass.quests) do
		local y, p = qpass.tops[i], qpass.plans[i]
		if not qpass.painted[i] and y < top + view * 2 and y + (p and p.h or qpass.rowHeight) > top - view / 2 then
			paintQuest(block(i), q, p, y, qpass.plevel, qpass.key, qpass.catalog)
			qpass.painted[i] = true
		end
		if qpass.painted[i] then n = n + 1 end
	end
	shown.blocks = n
end

local function renderQuests(key, side, plevel, m)
	hidePool(blocks)
	-- Measure the open quest's details and lay out the compact rows around it.
	local mq = m.quests
	if not mq or mq.expanded ~= qpass.expanded then
		local qs = m.journal
		local plans, tops = {}, {}
		local y = CARD_GAP
		for i, q in ipairs(qs) do
			local p = q.id == qpass.expanded and plan(q, key) or nil
			plans[i], tops[i] = p, y
			y = y + (p and p.h or qpass.rowHeight) + qpass.gap
		end
		mq = { qs = qs, plans = plans, tops = tops, y = y, expanded = qpass.expanded }
		m.quests = mq
	end
	local qs, y = mq.qs, mq.y
	qpass.quests, qpass.key, qpass.plevel = qs, key, plevel
	qpass.catalog = side == nil
	qpass.plans, qpass.tops, qpass.painted = mq.plans, mq.tops, {}
	if #qs == 0 then
		local text = ""
		if #D().Quests(key, side) == 0 then
			local otherSide = side and (side == "A" and "H" or "A")
			local other = otherSide and #D().Quests(key, otherSide) or 0
			text = L["No quests are known for this dungeon yet."]
			if other > 0 then
				local them = ns.FactionName(otherSide)
				text = other == 1 and format(L["1 quest here is for the %s. Switch the filter to All to see it."], them)
					or format(L["%d quests here are for the %s. Switch the filter to All to see them."], other, them)
			end
		end
		y = emptyPage(L["No quests for you here"], text, 28)
	end
	shown.quests = #qs
	return y + 16
end

local TIE = {
	kill = { "icon-kill", L["Kill it for %s"] },
	item = { "icon-collect", L["Drops %s for %s"] },
	starts = { "icon-accept", L["Drops %s, which starts %s"] },
	involved = { "icon-note", L["Part of %s"] },
}

local BOSS_ROLE = { rare = L["Rare"], event = L["Event"], optional = L["Optional"] }

-- The facts beside a boss's name: level, Chest (an object boss, under its
-- own key: "Chest" is also the gear slot), its role.
local function bossFacts(boss)
	local t = {}
	if boss.level then t[#t + 1] = format(L["Level %d"], boss.level) end
	if boss.object then t[#t + 1] = ns.LC("boss", "Chest") end
	if BOSS_ROLE[boss.role] then t[#t + 1] = BOSS_ROLE[boss.role] end
	return concat(t, DOT)
end

local function lootArea()
	if lootBlock then return lootBlock end
	lootBlock = CreateFrame("Frame", nil, pg.Body)
	lootBlock.Tiles = bossLootTiles
	lootBlock.Label = label(lootBlock, L["Drops"])
	lootBlock.Label:SetPoint("TOPLEFT", lootBlock, "TOPLEFT", PAD, -8)
	return lootBlock
end

local function renderBosses(key, f, plevel)
	if lootPage ~= key then lootPage, lootBoss = key, nil end
	if lootBlock then lootBlock:Hide() end
	local side = SIDE[f]
	local MW = mainWidth()
	local y, nt = 0, 0
	local Dg = D()
	local bosses = Dg.Bosses(key)
	local scoped = Dg.ParentKey(key) ~= key
	-- A Codex pack built before boss drops (#2718) has no `loot` at all: say
	-- "no drops known" only on a page whose pack carries them.
	local anyLoot = false
	for _, b in ipairs(bosses) do
		if b.loot and #b.loot > 0 then anyLoot = true; break end
	end
	for i, boss in ipairs(bosses) do
		local r = bossRow(i)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", pg.Body, "TOPLEFT", 0, -y)
		r:SetWidth(MW)
		r.Num:SetText(tostring(i))
		r.Name:SetText(boss.name or L["Boss"])
		r.Level:SetText(bossFacts(boss))
		local h = 48
		local n = 0
		for _, t in ipairs(boss.quests or {}) do
			local q = Dg.Quest(key, t.id, scoped)
			if q and (not side or not q.faction or q.faction == side) then
				nt = nt + 1
				n = n + 1
				local row = tie(nt)
				local spec = TIE[t.how] or TIE.involved
				row.Glyph:SetTexture(Theme.Media(spec[1]))
				local qh = "|c" .. hexOf(difficulty(q.level, plevel)) .. (ns.Quoted(q.title) or "") .. "|r"
				local ih = "|c" .. Theme.Hex("item") .. (t.itemName or L["an item"]) .. "|r"
				if t.how == "item" or t.how == "starts" then
					row.Text:SetText(format(spec[2], ih, qh))
				else
					row.Text:SetText(format(spec[2], qh))
				end
				row.psQuest, row.psTitle = q.id, q.title
				row:ClearAllPoints()
				row:SetPoint("TOPLEFT", pg.Body, "TOPLEFT", PAD - 4, -(y + h - 6))
				row:SetWidth(MW - PAD * 2 + 4)
				row.Text:SetWidth(MW - PAD * 2 - 24)
				row:Show()
				h = h + TIE_H
			end
		end
		if n > 0 then h = h + 10 end
		local loot = boss.loot or {}
		r.Loot:ClearAllPoints()
		r.Loot:SetPoint("TOPLEFT", r, "TOPLEFT", PAD, -h)
		r.Loot.psBoss = i
		r.NoLoot:ClearAllPoints()
		r.NoLoot:SetPoint("TOPLEFT", r, "TOPLEFT", PAD, -(h + 4))
		if #loot > 0 then
			local open = lootBoss == i
			W.SetButtonText(r.Loot, format(L["Drops (%d)"], #loot))
			W.SetIcon(r.Loot, open and "chevron-down" or "chevron-right")
			r.Loot.psTip = open and L["Collapse"] or L["Expand"]
			r.Loot:Show()
			r.NoLoot:Hide()
			h = h + 32
			if open then
				local area = lootArea()
				area:ClearAllPoints()
				area:SetPoint("TOPLEFT", pg.Body, "TOPLEFT", 0, -(y + h))
				area:SetWidth(MW)
				local items = {}
				local C = ns.Codex
				for _, id in ipairs(loot) do
					local item = C and C.Item(id)
					items[#items + 1] = { id = id, name = (item and item.name) or ns.Compat.GetItemName(id), quality = item and item.quality }
				end
				placeTiles(area, 0, items, false, 0)
				hidePool(bossLootTiles, #items + 1)
				local height = tilesHeight(#items) + 12
				area:SetHeight(height)
				area:Show()
				h = h + height
			end
		else
			r.Loot:Hide()
			if anyLoot then
				r.NoLoot:Show()
				h = h + 28
			else
				r.NoLoot:Hide()
			end
		end
		r:SetHeight(h)
		r:Show()
		y = y + h
	end
	hidePool(bossRows, #bosses + 1)
	hidePool(ties, nt + 1)
	if #bosses == 0 then
		y = emptyPage(L["No bosses known yet"], L["The sources Polestar reads list no bosses for this dungeon."], 28)
	end
	shown.bosses, shown.ties, shown.lootBoss = #bosses, nt, lootBoss
	return y + 16
end

local function renderMap(key, d, f)
	local art = pg.MapArt
	local e = d.entrance
	local side = SIDE[f]
	local painted = paintDungeon(art, d, 1)
	art:Show()
	pg.MapNote:Show()
	local n = 0
	if painted == "entrance" then
		placeOn(art.Entrance, art, e.x, e.y)
		art.Entrance:Show()
	else
		art.Entrance:Hide()
	end
	if painted == "entrance" or painted == "zone" then
		-- The quest givers on the zone shown, one marker per giver.
		local zm = (e and e.map) or d.zone
		local byGiver, order = {}, {}
		for _, q in ipairs(D().Quests(key, side)) do
			local s = startOf(q, e)
			if s and s.map == zm and s.x and s.y and not s.inside then
				local id = (s.kind or "") .. tostring(s.id or s.name)
				local gq = byGiver[id]
				if not gq then
					gq = { point = s, lines = {} }
					byGiver[id] = gq
					order[#order + 1] = gq
				end
				gq.lines[#gq.lines + 1] = q.title
			end
		end
		for _, gq in ipairs(order) do
			n = n + 1
			local g = giver(n)
			placeOn(g, art, gq.point.x, gq.point.y)
			g.psName, g.psLines = gq.point.name, gq.lines
			g:Show()
		end
	end
	hidePool(givers, n + 1)
	local text
	if e then
		local z = mapName(e.map) or d.zoneName or ""
		text = format(L["The entrance, on %s (%.1f, %.1f)."], z, e.x or 0, e.y or 0)
	elseif painted == "zone" then
		text = format(L["The entrance of this dungeon is not known yet; it lies in %s."], d.zoneName or mapName(d.zone) or "")
	else
		text = L["The entrance of this dungeon is not known yet."]
	end
	if n > 0 then text = text .. " " .. (n == 1 and L["The quest giver nearby is marked; hover for their quests."] or format(L["The %d quest givers nearby are marked; hover for their quests."], n)) end
	local warn = e and enemyWarning(d, f)
	if warn then text = warn .. "\n" .. text end
	local access = (e and e.access) or d.access
	if access then text = text .. "\n" .. L[access] end
	pg.MapNote:SetText(text)
	shown.map, shown.givers = painted or "none", n
	return 24 + MAP_H + 14 + pg.MapNote:GetStringHeight() + 24
end

---------------------------------------------------------------------------
-- Attunement: what lets a character in or opens the doors, with this
-- character's progress (Dungeons/Attune.lua) and "Guide me through it"
---------------------------------------------------------------------------

local ATT_GLYPH = {
	done = { "check", "success" }, ready = { "icon-turnin", "success" }, log = { "icon-turnin", "quest" },
	open = { "icon-accept", "quest" }, locked = { "circle", "textMuted" }, level = { "lock", "textMuted" },
	rep = { "lock", "textMuted" }, na = { "circle", "textMuted" }, skip = { "circle", "textMuted" },
}
-- An open step that is no quest wears its own verb's glyph.
local ITEM_GLYPH = { drop = "icon-kill", object = "icon-interact", rep = "icon-rep", gift = "icon-talk" }
local ATT_KIND = { attunement = L["Attunement"], key = L["Key"], item = L["Item"] }

local function colored(token, text)
	return "|c" .. Theme.Hex(token) .. (text or L["Not known"]) .. "|r"
end

-- The client's word for a standing; Neutral when the step names none.
local function standingName(n)
	return ns.StandingName(n) or ns.StandingName(4)
end

-- A step -> its line and the point its click sets the arrow to.
local function stepLine(s, plevel)
	if s.kind == "quest" then
		return "|c" .. hexOf(difficulty(s.level, plevel)) .. (s.title or "") .. "|r", s.start
	elseif s.kind == "drop" then
		return format(L["%s from %s"], colored("item", s.item.name), colored("npc", s.npc and s.npc.name)), s.npc
	elseif s.kind == "object" then
		-- A chest the Codex names no object for (the Black Tome's table): the item alone.
		if not (s.object and s.object.name) then return colored("item", s.item.name), s.object end
		return format(L["%s from %s"], colored("item", s.item.name), colored("object", s.object.name)), s.object
	elseif s.kind == "rep" then
		return format(L["Reach %s with %s"], standingName(s.standing), colored("faction", factionName(s.faction, s.name))), nil
	elseif s.kind == "gift" then
		return format(L["%s gives you %s"], colored("npc", s.npc and s.npc.name), colored("item", s.item.name)), s.npc
	elseif s.kind == "use" then
		return format(L["Use %s beside %s"], colored("item", s.from and s.from.name), colored("npc", s.at and s.at.name)), s.at
	end
	return "", nil
end

-- The words after a step: its state, who a quest is for (whoText), then
-- where (a quest's giver, a drop's chance and instance).
local function stepSub(s, state)
	local t = {}
	if state == "done" then t[#t + 1] = L["Done"]
	elseif state == "ready" then t[#t + 1] = L["Ready to turn in"]
	elseif state == "log" then t[#t + 1] = L["In your log"]
	elseif state == "locked" then t[#t + 1] = L["After the steps before it"]
	elseif state == "level" then t[#t + 1] = format(L["From level %d"], s.minLevel or 0)
	elseif state == "rep" and s.rep then t[#t + 1] = format(L["Needs %s with %s"], standingName(s.rep.standing), factionName(s.rep.faction, s.rep.name) or L["Not known"])
	elseif state == "skip" then t[#t + 1] = L["Not needed"]
	end
	if s.kind == "quest" then
		local who = whoText(s)
		if who then t[#t + 1] = who end
	end
	if s.kind == "quest" and s.start then
		t[#t + 1] = pointText(s.start)
	elseif (s.kind == "drop" or s.kind == "object") and s.chance then
		t[#t + 1] = format(L["%d%% chance"], floor(s.chance + 0.5))
	end
	if (s.kind == "drop" or s.kind == "object") and s.instance then
		local inst = D().Get(s.instance)
		if inst then t[#t + 1] = format(L["inside %s"], inst.name) end
	end
	return concat(t, DOT)
end

local function located(p)
	return type(p) == "table" and p.map ~= nil and p.x ~= nil and p.y ~= nil
end

local function renderAttune(key, f, plevel)
	local side = SIDE[f]
	local MW = mainWidth()
	local Dg = D()
	local mineCode = SIDE[UI.PlayerFaction() or ""]
	local list_ = Dg.Attunements(key, side)
	local y, nr = 0, 0
	-- Every attunement and key with this character's progress: the Attunements section (UI/Attunements.lua).
	if #list_ > 0 and UI.Attunements then
		if not rawget(pg, "AttLink") then
			pg.AttLink = W.Link(pg.Body, L["All attunements and keys"], function() UI.Attunements.Show() end)
			pg.AttLink.psTip = L["Every attunement and key, with how far you are"]
		end
		pg.AttLink:ClearAllPoints()
		pg.AttLink:SetPoint("TOPRIGHT", pg.Body, "TOPRIGHT", -PAD, -12)
		pg.AttLink:Show()
		y = 20
	end
	shown.attune = {}
	for i, a in ipairs(list_) do
		local st = Dg.AttunementState(a)
		local h = attHead(i)
		h:ClearAllPoints()
		h:SetPoint("TOPLEFT", pg.Body, "TOPLEFT", 0, -y)
		h:SetWidth(MW)
		W.Color(h.Title, a.kind == "attunement" and "quest" or "item")
		h.Title:SetText(a.name or "")
		-- This character's state: the other side's attunement has none.
		local mine = not a.faction or a.faction == mineCode
		local total, did = 0, 0
		for _, e in ipairs(st.steps) do
			if e.state ~= "na" and e.state ~= "skip" then
				total = total + 1
				if e.state == "done" then did = did + 1 end
			end
		end
		local glyph, chipText = { "icon-dungeon", "dungeon" }, nil
		if not mine then
			h.State:Hide()
		elseif st.done then
			chipText = L["Done"]
			W.SetChip(h.State, chipText, "success")
			glyph = { "check", "success" }
		elseif st.goalDone and a.item then
			chipText = L["Not in your bags"]
			W.SetChip(h.State, chipText, "warning")
		elseif did > 0 then
			chipText = format(L["%d of %d done"], did, total)
			W.SetChip(h.State, chipText)
		else
			h.State:Hide()
		end
		h.Glyph:SetTexture(Theme.Media(glyph[1]))
		W.Color(h.Glyph, glyph[2])
		local facts = { ATT_KIND[a.kind] or ATT_KIND.attunement }
		facts[#facts + 1] = a.need == "one" and L["One in the group is enough"] or L["Everyone entering needs it"]
		if a.level then facts[#facts + 1] = format(L["From level %d"], a.level) end
		if a.faction == "A" then facts[#facts + 1] = L["Alliance only"] elseif a.faction == "H" then facts[#facts + 1] = L["Horde only"] end
		if a.open == false then facts[#facts + 1] = L["Not open on Forever yet"] end
		h.Meta:SetText(concat(facts, DOT))
		local hy = 66
		if a.note then
			h.Note:SetWidth(MW - PAD * 2)
			h.Note:SetText(L[a.note]) -- the attunement table's notes are data keys (tools/lib/i18n/keys.js)
			h.Note:Show()
			hy = hy + floor(h.Note:GetStringHeight() + 0.5)
		else
			h.Note:Hide()
		end
		-- The item it gives (a key, the amulet), and whether it is owned.
		local t = h.Tiles[1]
		if a.item then
			t = tile(h, 1)
			hy = hy + 10
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", h, "TOPLEFT", PAD, -hy)
			t.psID = a.item.id
			local icon = itemIcon(a.item.id)
			if icon then
				t.Icon:SetTexture(icon)
				t.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
				W.Uncolor(t.Icon)
				t.Icon:SetVertexColor(1, 1, 1, 1)
			else
				t.Icon:SetTexture(Theme.Media("icon-collect"))
				t.Icon:SetTexCoord(0, 1, 0, 1)
				W.Color(t.Icon, "textMuted")
			end
			paintTile(t, a.item.id, a.item.quality)
			t.Name:SetText(a.item.name or (L["Item"] .. " " .. tostring(a.item.id)))
			t:Show()
			h.Owned:ClearAllPoints()
			h.Owned:SetPoint("LEFT", t, "RIGHT", 12, 0)
			if mine then
				h.Owned:SetText(st.owned and L["You have it"] or L["Not in your bags or bank"])
				W.Color(h.Owned, st.owned and "success" or "textMuted")
				h.Owned:Show()
			else
				h.Owned:Hide()
			end
			hy = hy + TILE_H
		else
			if t then t:Hide() end
			h.Owned:Hide()
		end
		-- "Guide me through it": while something is left for this character.
		local can = mine and not st.done and st.left > 0 and Dg.Attune ~= nil and ns.Lookup ~= nil
		h.Guide:SetShown(can)
		h.Guide.psAtt = a.id
		h.Guide.psTip = L["Guide me through it"]
		h.Guide.psTipLines = { st.left == 1 and L["A guide through the 1 step left, from where you stand."]
			or format(L["A guide through the %d steps left, from where you stand."], st.left), L["It opens in a new tab."] }
		hy = hy + 12
		-- The steps, this side's only.
		local states = {}
		for _, e in ipairs(st.steps) do
			local s = e.step
			if not side or not s.faction or s.faction == side then
				nr = nr + 1
				local r = attStep(nr)
				r:ClearAllPoints()
				r:SetPoint("TOPLEFT", pg.Body, "TOPLEFT", 0, -(y + hy))
				r:SetWidth(MW - PAD)
				local state = mine and e.state or "na"
				local g = ATT_GLYPH[state] or ATT_GLYPH.na
				local gname = (state == "open" and ITEM_GLYPH[s.kind]) or g[1]
				r.Glyph:SetTexture(Theme.Media(gname))
				r.Glyph:SetSize(gname == "circle" and 6 or 12, gname == "circle" and 6 or 12)
				W.Color(r.Glyph, (state == "open" and ITEM_GLYPH[s.kind]) and "textDim" or g[2])
				local text, point = stepLine(s, plevel)
				r.Text:SetText(text)
				r.Sub:SetText(stepSub(s, mine and e.state or nil))
				r.psPoint = located(point) and point or nil
				r.psLabel = point and point.name or nil
				r.psTip = r.psPoint and L["Set the arrow here"] or nil
				r:Show()
				states[#states + 1] = state
				hy = hy + TIE_H
			end
		end
		hy = hy + 14
		h:SetHeight(hy)
		h:Show()
		shown.attune[i] = { id = a.id, done = st.done, chip = chipText, guide = can, owned = st.owned, states = states }
		y = y + hy
	end
	hidePool(atts, #list_ + 1)
	hidePool(attSteps, nr + 1)
	if #list_ == 0 then
		y = emptyPage(L["Nothing to unlock"], L["Nothing the sources Polestar reads names opens this dungeon's way in or its doors."], 28)
	end
	return y + 16
end

local TABS = { { key = "quests" }, { key = "attune" }, { key = "bosses" }, { key = "map" } }

local function renderPage(key, plevel)
	local d = D().Get(key)
	if not d then
		page = nil
		return false
	end
	home:Hide()
	pg:Show()
	pageHeader(d)
	local f = factionKey()
	local side = SIDE[f]
	local m = memoFor(key, f)
	if not m.journal then m.journal = D().JournalQuests(key, side, qpass.focus) end
	local nq = #m.journal
	local nb = #D().Bosses(key)
	local att = D().Attunements(key, side)
	if tab == "attune" and #att == 0 then tab = "quests" end
	local list_ = { { key = "quests", label = nq > 0 and (L["Quests"] .. "  " .. nq) or L["Quests"] } }
	if #att > 0 then
		-- "Keys" when every one is a key, else "Attunement".
		local keys = true
		for _, a in ipairs(att) do keys = keys and a.kind == "key" end
		local word = keys and L["Keys"] or L["Attunement"]
		list_[#list_ + 1] = { key = "attune", label = #att > 1 and (word .. "  " .. #att) or word }
	end
	list_[#list_ + 1] = { key = "bosses", label = nb > 0 and (L["Bosses"] .. "  " .. nb) or L["Bosses"] }
	list_[#list_ + 1] = { key = "map", label = L["Map"] }
	W.ShellTabs(hub, list_, tab, function(k) DS.SetTab(k) end)
	-- Hide what the other tabs put up.
	pg.EmptyTitle:Hide()
	pg.EmptyNote:Hide()
	if tab ~= "quests" then
		hidePool(blocks)
		qpass.key = nil
	end
	if tab ~= "bosses" then
		hidePool(bossRows)
		hidePool(ties)
		if lootBlock then lootBlock:Hide() end
	end
	if tab ~= "attune" then
		hidePool(atts)
		hidePool(attSteps)
		if rawget(pg, "AttLink") then pg.AttLink:Hide() end
	end
	if tab ~= "map" then
		pg.MapArt:Hide()
		pg.MapNote:Hide()
		hidePool(givers)
	end
	local h
	if tab == "bosses" then
		h = renderBosses(key, f, plevel)
	elseif tab == "attune" then
		h = renderAttune(key, f, plevel)
	elseif tab == "map" then
		h = renderMap(key, d, f)
	else
		h = renderQuests(key, side, plevel, m)
	end
	W.SetScrollContent(pg.Scroll, h)
	if tab == "quests" then DS.PaintQuests() end
	shown.view, shown.page, shown.tab = "page", key, tab
	return true
end

---------------------------------------------------------------------------
-- Render
---------------------------------------------------------------------------

local REASON = {
	nodata = L["The Polestar_Codex addon is older than this Polestar: reinstall Polestar, then /reload."],
	missing = L["The Polestar_Codex addon is not installed. Get Polestar from CurseForge or the GitHub Releases page (the Polestar zip under Assets, not \"Source code\"), install it and restart the game."],
	disabled = L["The Polestar_Codex addon is turned off: enable it in the AddOns list, then /reload."],
}

local function renderEmpty(reason)
	home:Show()
	pg:Hide()
	restoreHeader()
	W.ShellTabs(hub, nil)
	hidePool(cards)
	hidePool(heads)
	home.psCount = 0
	W.ShellTitle(hub, L["Dungeons"], L["Every dungeon quest, where it starts and what it gives"])
	home.Watermark:Show()
	local text
	if reason == "off" then
		text = L["The Dungeons section is turned off. Turn it on under Settings > Discovery > Lookup."]
	else
		local LK = UI.Lookup
		text = REASON[reason] or (LK and LK.ReasonText and LK.ReasonText(reason)) or tostring(reason)
	end
	home.EmptyTitle:SetText(reason == "off" and L["Dungeons are off"] or L["Dungeons need the Codex"])
	home.EmptyNote:SetText(text)
	home.EmptyTitle:Show()
	home.EmptyNote:Show()
	W.SetScrollContent(home.Scroll, 160)
	shown.view, shown.empty = "empty", reason
end

-- A new search (or none) lists every match again: a band picked during the last one no longer narrows it.
local function setFilter(text)
	text = text or ""
	if text ~= filter then filter, searchBand = text, nil end
end

-- The hub's search is this section's filter, as Rares takes it: the hub empties its box when another section shows,
-- without telling this one, which kept its old search under an empty box and the bands dead (#2773).
local function syncFilter()
	local P = UI.Picker
	local s = P and P.ActiveSection and P.ActiveSection()
	if s and s.key == "Dungeons" and P.Query then setFilter(P.Query()) end
end

function DS.Render()
	if not root then return end
	syncFilter()
	for k in pairs(shown) do shown[k] = nil end
	local Dg = D()
	local loaded, reason
	if Dg then loaded, reason = Dg.Load() else loaded, reason = false, "missing" end
	for _, b in ipairs(segs) do b:SetShown(loaded and true or false) end
	if not loaded then
		renderEmpty(reason)
		return
	end
	segPaint(factionKey())
	local plevel = playerLevel()
	if page and renderPage(page, plevel) then return end
	home.EmptyTitle:Hide()
	home.EmptyNote:Hide()
	renderHome(plevel)
end

-- Re-render the whole hub while Dungeons is its section, so the sidebar
-- marks the band; else just this section.
local function refresh()
	local P = UI.Picker
	if P and P.Section and P.Section() == "Dungeons" and P.Render and hub and hub:IsShown() then
		P.Render()
	elseif root and root:IsVisible() then
		DS.Render()
	end
end

function DS.SetBossLoot(i)
	if not (page and tab == "bosses") then return end
	local boss = D().Bosses(page)[i]
	if not (boss and boss.loot and #boss.loot > 0) then return end
	if lootBoss == i then lootBoss = nil else lootBoss = i end
	refresh()
end

function DS.Nav()
	syncFilter()
	local Dg = D()
	if not (Dg and Dg.IsEnabled() and Dg.Load()) then return {}, nil end
	local plevel = playerLevel()
	local items = navItems(plevel, factionKey(), filter ~= "" and lower(filter) or nil)
	if filter ~= "" then return items, searchBand end
	return items, defaultBand(plevel)
end

-- While searching, a band narrows the results (and the band shown without a search stays as it was).
function DS.SetBand(key)
	if filter ~= "" then searchBand = key else band = key end
	page = nil
	if home then W.ScrollTo(home.Scroll, 0) end
	refresh()
end

function DS.SetTab(key)
	for _, t in ipairs(TABS) do
		if t.key == key then
			tab, qpass.focus = key, nil
			if pg then W.ScrollTo(pg.Scroll, 0) end
			refresh()
			return
		end
	end
end

function DS.SetFaction(f)
	qpass.focus, qpass.expanded = nil, nil
	uiState().dungeonsFaction = f
	refresh()
end

function DS.Open(key)
	key = D().ChoosePage(key)
	page, tab, qpass.focus, qpass.expanded = key, "quests", nil, nil
	lootBoss = nil
	if pg then W.ScrollTo(pg.Scroll, 0) end
	refresh()
end

function DS.SetWing(key)
	local Dg = D()
	local parent = Dg.ParentKey(key)
	if page == key or parent ~= Dg.ParentKey(page) then return end
	page, qpass.focus, qpass.expanded, lootBoss = key, nil, nil, nil
	Dg.SelectWing(parent, key ~= parent and key or nil)
	if pg then W.ScrollTo(pg.Scroll, 0) end
	refresh()
end

function DS.Home()
	page = nil
	refresh()
end

function qpass.topFor(id)
	if qpass.key ~= page then return nil end
	for i, q in ipairs(qpass.quests) do
		if q.id == id then return qpass.tops[i] end
	end
end

function qpass.scrollTo(id, offset)
	local top = qpass.topFor(id)
	if top then
		W.ScrollTo(pg.Scroll, max(0, top - offset))
		DS.PaintQuests()
	end
end

function DS.ToggleQuest(id)
	local top = qpass.topFor(id)
	if not top then return end
	local offset = top - (pg.Scroll:GetVerticalScroll() or 0)
	if qpass.expanded == id then qpass.expanded = nil else qpass.expanded = id end
	refresh()
	qpass.scrollTo(id, offset)
end

-- A link from the Bosses tab opens and scrolls to the quest's details.
function DS.ShowQuest(id)
	tab, qpass.focus, qpass.expanded = "quests", id, id
	refresh()
	qpass.scrollTo(id, 8)
end

do
	local function openEntrance(Dg, button, action)
		if not button then return action(page) end
		if W.MenuShown(button) then return W.HideMenu() end
		local parent = Dg.ParentKey(page)
		local items, seen = {}, {}
		local function add(key, name, entrance)
			local pos = format("%s/%s/%s/%s", entrance.map, entrance.x, entrance.y, entrance.z or "")
			if seen[pos] then return end
			seen[pos] = true
			items[#items + 1] = { text = L[entrance.name or name], onClick = function()
				DS.SetWing(key)
				return action(key, entrance)
			end }
		end
		for _, wing in ipairs(Dg.Wings(parent) or {}) do
			if wing.entrance and (page == parent or page == wing.key) then
				add(wing.key, wing.name, Dg.EntranceFor(wing.key) or wing.entrance)
				for _, entrance in ipairs(wing.entrance.doors or {}) do add(wing.key, wing.name, entrance) end
			end
		end
		if #items > 1 then return W.ShowMenu(button, items, { short = true }) end
		if items[1] then return items[1].onClick() end
		return action(page)
	end

	function DS.GuideThere(button)
		local Dg = D()
		if page and Dg then return openEntrance(Dg, button, Dg.GuideTo) end
	end

	-- In combat the map stays shut (Compat.OpenWorldMap: opening it then is
	-- blocked); the chat says so instead of the button doing nothing (review P3-13).
	function DS.ShowOnMap(button)
		local Dg = D()
		if not (page and Dg) then return end
		if ns.Compat.InCombat() then
			ns.Print(L["The map can't open in combat: press Show on map again when it ends."])
			return
		end
		return openEntrance(Dg, button, Dg.ShowOnMap)
	end
end

-- Open a dungeon's planned guide (open: Dungeons.PickUp or HandIn) in a new
-- tab; the hub steps aside, as Lookup's guides do. Nothing to plan says why
-- in chat (nothing(): the sentence).
local function openPlanned(open, key, nothing)
	local gid, reason = open(key)
	if gid then
		ns.Set("ui.shown", true)
		if hub then hub:Hide() end
		return gid
	end
	local text
	if reason == "nothing" then
		text = nothing()
	elseif reason == "tabs" then
		text = L["Six tabs is the limit. Close one to open another."]
	else
		text = format(L["No guide could be made for this (%s)."], tostring(reason))
	end
	ns.Print(text)
	refresh()
	return nil, reason
end

-- The page's pick-up guide; nothing to pick up says so instead.
function DS.PickUp()
	local Dg = D()
	if not (page and Dg and Dg.PickUp) then return nil end
	local key = page
	return openPlanned(Dg.PickUp, key, function() return DS.NothingText(Dg.PickupPlan(key)) end)
end

-- A dungeon's hand-in guide (the page's, or `key`'s from the finished
-- pick-up guide); nothing finished says what is still open instead.
function DS.HandIn(key)
	local Dg = D()
	key = key or page
	if not (key and Dg and Dg.HandIn) then return nil end
	return openPlanned(Dg.HandIn, key, function() return Dg.HandinText(Dg.HandinPlan(key)) end)
end

-- The dungeons chosen for one route (the cards' checkboxes, kept per character):
--   DS.Pick(key, on)  -- choose it (on) or not; Home shows its bar from two on
--   DS.Picked() -> { key, ... }   -- the chosen ones that have a page, in level order (Dungeons.List)
--   DS.ClearPicks()
--   DS.PickUpAll() / DS.HandInAll()   -- their pick-up or hand-in guide (Dungeons.PickUpAll, HandInAll),
--       in a new tab; nothing to do says so in chat. The choice stays: the hand-in after the runs is the
--       same dungeons'.
function DS.Pick(key, on)
	if type(key) ~= "string" then return end
	local chosen = DS.Choice.list()
	for i = #chosen, 1, -1 do
		if chosen[i] == key then
			table.remove(chosen, i)
		elseif chosen[i] == D().ParentKey(key) then
			local parent = table.remove(chosen, i)
			for _, wing in ipairs(D().Wings(parent)) do
				if wing.activity and wing.key ~= key then chosen[#chosen + 1] = wing.key end
			end
		end
	end
	if on then chosen[#chosen + 1] = key end
	refresh()
end

function DS.Picked()
	local set = {}
	for _, k in ipairs(DS.Choice.list()) do set[k] = true end
	local out = {}
	local Dg = D()
	if not (Dg and Dg.Load and Dg.Load()) then return out end
	for _, d in ipairs(list()) do
		local parent = Dg.ParentKey(d.key)
		if set[parent] then
			out[#out + 1], set[parent] = parent, nil
		elseif set[d.key] then
			out[#out + 1] = d.key
		end
	end
	return out
end

function DS.ClearPicks()
	local chosen = DS.Choice.list()
	for i = #chosen, 1, -1 do chosen[i] = nil end
	refresh()
end

function DS.PickUpAll()
	local Dg = D()
	local keys = DS.Picked()
	if not (Dg and Dg.PickUpAll and #keys > 0) then return nil end
	return openPlanned(Dg.PickUpAll, keys, function() return L["None of the chosen dungeons has a quest you can pick up now."] end)
end

function DS.HandInAll()
	local Dg = D()
	local keys = DS.Picked()
	if not (Dg and Dg.HandInAll and #keys > 0) then return nil end
	return openPlanned(Dg.HandInAll, keys, function() return L["None of the chosen dungeons' quests can be handed in yet."] end)
end

-- An attunement's guide (Dungeons.Attune), from the page's Attunement tab
-- (or `key`'s, from the Attunements section); nothing left says so instead.
function DS.Attune(id, key)
	local Dg = D()
	key = key or page
	if not (key and id and Dg and Dg.Attune) then return nil end
	return openPlanned(function(k)
		local gid, reason = Dg.Attune(k, id)
		if reason == "done" then reason = "nothing" end
		return gid, reason
	end, key, function() return L["Nothing is left to do for it."] end)
end

function DS.Search(text)
	setFilter(text)
	page = nil
	if home then W.ScrollTo(home.Scroll, 0) end
	refresh()
end

-- Enter opens the first card.
function DS.Enter()
	if page or not home then return end
	local c = cards[1]
	if c and c:IsShown() and c.psKey then DS.Open(c.psKey) end
end

-- SHOW_DUNGEON(key): the hub at the page (nil: Home), on tab `tabKey`
-- ("quests" when nil; "attune", "bosses", "map").
function DS.Show(key, tabKey)
	if key and tabKey ~= "attune" then key = D().ChoosePage(key) end
	page, tab, qpass.focus, qpass.expanded = key, tabKey or "quests", nil, nil
	setFilter("")
	local P = UI.Picker
	local win = PolestarPicker
	local was = win and win:IsShown()
	if win and win.Search then win.Search:SetText("") end
	if P and P.ShowSection then P.ShowSection("Dungeons") end
	if not was and UI.ShowPicker then UI.ShowPicker() end
	if pg then W.ScrollTo(pg.Scroll, 0) end
	if home then W.ScrollTo(home.Scroll, 0) end
end

function DS.Page() return page end
function DS.Tab() return tab end
function DS.Shown() return shown end
DS.cards, DS.blocks, DS.bossRows, DS.ties, DS.givers, DS.bossLootTiles = cards, blocks, bossRows, ties, givers, bossLootTiles
DS.atts, DS.attSteps = atts, attSteps
function DS.Frames() return root, home, pg, segs end

ns.On("SHOW_DUNGEON", function(key) DS.Show(key) end)
-- The dungeon list carries names: a late names pack sorts and names it anew.
local function listChanged()
	listCache = nil
	forget()
	if root and root:IsVisible() then DS.Render() end
end
ns.On("CODEX_LOADED", listChanged)
ns.On("NAMES_LOADED", listChanged)
Theme.OnChanged(function() if root and root:IsVisible() then DS.Render() end end)
-- Another font measures the quests' lines anew.
W.OnFontChanged(forget)
local function questsChanged()
	forget()
	if root and root:IsVisible() and page then DS.Render() end
end
ns.On("QUESTDB_LOADED", forget)
ns.RegisterEvent("SKILL_LINES_CHANGED", forget)
for _, ev in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "PLAYER_LEVEL_UP" }) do
	ns.RegisterEvent(ev, questsChanged)
end
-- An objective done (a quest ready to hand in) or XP gained changes the
-- plans; the page shows them with its next render.
for _, ev in ipairs({ "QUEST_LOG_UPDATE", "PLAYER_XP_UPDATE" }) do
	ns.RegisterEvent(ev, forget)
end
-- A key picked up or a standing reached changes the Attunement tab only.
local function ownedChanged()
	forget()
	if tab == "attune" and root and root:IsVisible() and page then DS.Render() end
end
for _, ev in ipairs({ "BAG_UPDATE_DELAYED", "UPDATE_FACTION" }) do
	ns.RegisterEvent(ev, ownedChanged)
end

if UI.RegisterSection then
	UI.RegisterSection({
		key = "Dungeons", label = L["Dungeons"], icon = "icon-dungeon", order = 30, lite = true,
		build = DS.Build,
		render = DS.Render,
		nav = DS.Nav,
		onNav = DS.SetBand,
		search = DS.Search,
		enter = DS.Enter,
		searchPlaceholder = L["Search dungeons"],
	})
end
