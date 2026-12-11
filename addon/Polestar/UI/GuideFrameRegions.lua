-- The guide window's kind regions (docs/ARCHITECTURE.md, "Guide kinds"): a
-- guide kind with regions (Core/Guides.lua, GuideKinds) shows them where the
-- card's header and goal rows sit, in order, after the banner and before
-- Then:, Up next and the foot. A kind without regions (leveling, class,
-- collectible, exploration, misc) keeps the card as it is.
--
--   GF.REGIONS[kind] = { id, ... }        the kind's regions, in order; "step" (no region of its
--       own) puts the card's header and goal rows there, the leveling view's: the regions
--       before it over them, those after it under them (and under the step's tip)
--   GF.RegionOverride(view, kind) -> { id, ... } | nil
--       set by a part that takes the card for any kind (the docked dungeon
--       tracker inside its instance); nil leaves the kind's own
--   GF.RegionsFor(view, kind) -> { id, ... } | nil
--   GF.RegisterRegion(id, {
--     build  = function(parent) -> frame,          once per window (live, settings copy)
--     model  = function(view, kind) -> model | nil, nil: the region and its height are left out
--     paint  = function(frame, model, mode),      optional: text and colours, on a render only
--     layout = function(frame, model, width, mode) -> height,  measures and anchors only
--   })                                             mode "standard" | "compact"
--
--   GF.REGIONS_TOP[kind] = { [id] = true }  regions that head the card, over the steps before (a
--       profession guide's skill line: it always shows, the step under it)
--   GF.LayoutRegions(width, y[, top]) -> y   the regions before "step" (all of them without it); `top`:
--       those of GF.REGIONS_TOP alone, else the others
--   GF.TitleRow() -> row | nil              the step's title row: the head row of the first region under
--       the top ones, painted with GF.PaintGoalRow's `title`; with no such region, the step's one row its
--       header folds into (a craft, a station, a tool to buy) (a layout's rail node goes on it)
--   GF.LayoutRegionsAfter(width, y, below) -> y   those after it, under the frame `below`
--
-- A model may name the step's goals it stands for (`covers`: their indexes,
-- as a list or a set): their rows leave the card. With every open goal of
-- the step covered, the step's header goes too, unless a model shown says
-- `header = true` (the hand-in trip's next-run choice: the NPC is where the
-- choice is taken). Models come from
-- Engine.KindModel(id, view, kind) (pure data: the tests and the preview read
-- the same); a region's frame is a part in Theme.GuideParts() by its id and is
-- offered to the layout's guidePlace hook by its id (true: the layout places
-- it, Atlas's cards).

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local max = math.max

	GF.REGIONS = {
		profession = { "meter", "stretch", "get", "areas", "disenchant", "choice", "step", "shopping" },
		reputation = { "meter", "turnin", "step", "more" },
		dungeon = { "brief", "ready", "skipped", "step" },
		handin = { "step", "nextrun" },
	}
	GF.REGIONS_TOP = { profession = { meter = true } }

	function GF.RegionsFor(view, kind)
		return (GF.RegionOverride and GF.RegionOverride(view, kind)) or GF.REGIONS[kind]
	end

	local defs = {}
	function GF.RegisterRegion(id, def)
		if type(id) ~= "string" or type(def) ~= "table" or type(def.build) ~= "function" or type(def.model) ~= "function"
			or type(def.layout) ~= "function" then
			error("GF.RegisterRegion: id and { build, model, layout } expected", 2)
		end
		defs[id] = def
	end

	local card
	GF.Bind(function(p) card = p.card end)

	-- This window's region frames, built on first use; the regions the step
	-- shows now, in order: { { id, def, frame, model, after } }; the goals they cover.
	local frames, active = {}, { n = 0 }
	local covered, coveredView = {}, nil

	local function frameOf(id, def)
		local f = frames[id]
		if f then return f end
		f = def.build(card)
		f.psRegion = id
		frames[id] = f
		local parts = GF.SkinParts and GF.SkinParts()
		if parts and parts[id] == nil then parts[id] = f end
		return f
	end

	local function mode() return GF.Compact() and "compact" or "standard" end

	local function cover(model)
		local c = type(model) == "table" and model.covers
		if type(c) ~= "table" then return end
		for k, v in pairs(c) do
			if type(k) == "number" and v == true then covered[k] = true end
			if type(v) == "number" then covered[v] = true end
		end
	end

	-- Works out the regions for `view` (the step on the card) and paints them;
	-- every other region frame hides. A guide kind without regions allocates
	-- nothing here (it runs on every render). -> true when some region shows
	local EMPTY = {}
	function GF.FillRegions(view)
		local E = GF.Engine()
		local kind = E and E.GuideKind and E.GuideKind() or "leveling"
		local list = view and GF.RegionsFor(view, kind) or EMPTY
		if next(covered) then wipe(covered) end
		coveredView = view
		local hadRow = GF.SkillInRow()
		active.n = 0
		local n, m = 0, mode()
		local after = false
		local tops = GF.REGIONS_TOP[kind] or EMPTY
		for _, id in ipairs(list) do
			if id == "step" then after = true end
			local def = defs[id]
			local model = def and def.model(view, kind)
			if model ~= nil then
				local f = frameOf(id, def)
				n = n + 1
				local a = active[n] or {}
				active[n] = a
				a.id, a.def, a.frame, a.model, a.after, a.top = id, def, f, model, after, tops[id] or nil
				-- A later region may read an earlier one's model as it paints (GF.RegionModel).
				active.n = n
				cover(model)
				if def.paint then def.paint(f, model, m) end
			end
		end
		for i = n + 1, #active do active[i] = nil end
		active.n = n
		-- The XP row takes the skill over from the meter, and gives it back (UI/GuideFrameStatus.lua).
		if hadRow ~= GF.SkillInRow() and GF.UpdateXP then GF.UpdateXP() end
		for id, f in pairs(frames) do
			if not GF.RegionShown(id) then f:Hide() end
		end
		return n > 0
	end

	-- Whether goal `index` of `view` stands in a region (its row leaves the card).
	function GF.RegionCovers(view, index)
		return view ~= nil and view == coveredView and covered[index] == true
	end
	-- Whether the regions shown stand for any goal of the step on the card.
	function GF.RegionsCoverAny() return next(covered) ~= nil end
	-- Whether a region shown keeps the step's header over the goals it covers (its model's `header`).
	function GF.RegionsKeepHeader()
		for i = 1, active.n do
			local m = active[i].model
			if type(m) == "table" and m.header == true then return true end
		end
		return false
	end

	-- Whether region `id` shows now; its model.
	function GF.RegionShown(id)
		for i = 1, active.n do
			if active[i].id == id then return true end
		end
		return false
	end
	function GF.RegionModel(id)
		for i = 1, active.n do
			if active[i].id == id then return active[i].model end
		end
		return nil
	end

	-- Whether the XP row says the skill: no meter shows (a paired guide's two skills stand in the meter, as a single
	-- guide's one, in every layout).
	function GF.SkillInRow()
		return GF.RegionModel("meter") == nil
	end

	function GF.RegionFrame(id) return frames[id] end
	function GF.RegionsActive() return active.n > 0 end

	-- The regions super compact lifts out of the card this layout (GF.LiftRegions).
	local lifting, lifted = nil, { n = 0 }

	-- Lays region a out `width` wide; one the layout places itself (guidePlace by
	-- its id) takes no room, nor one super compact lifts out of the card (`full` wide, the card's width, then).
	-- -> its height in the card (0: none)
	local function measure(a, width, m, full)
		local f = a.frame
		local lift = lifting and lifting[a.id] or nil
		local h = a.def.layout(f, a.model, lift and full or width, m) or 0
		if h <= 0 then
			f:Hide()
			return 0
		end
		f:SetHeight(h)
		f:Show()
		local hosted = GF.Claimed(a.id, f, width, h) or nil
		-- A region on a card of the layout's own draws no card of its own (UI/GuideFrameKindCraft.lua).
		if f.psHosted ~= hosted then
			f.psHosted = hosted
			local own = rawget(f, "Card")
			if own then
				own.psBare = (hosted or GF.Transparent()) and true or nil
				ns.Theme.Repaint(own)
			end
		end
		if hosted then
			f.psLifted = nil
			return 0
		end
		f:ClearAllPoints()
		-- One super compact lifts out of the card, right over it (GF.LiftRegions): no room in the card.
		f.psLifted = lift
		if lift then
			lifted.n = lifted.n + 1
			lifted[lifted.n] = f
			return 0
		end
		return h
	end

	-- Super compact's regions out of the card for one layout (GF.Layout): `set`, { [id] = true } or nil, before
	-- the card's layout; GF.Lifted, after it, the frames of those shown, in order, each its height set.
	function GF.LiftRegions(set)
		lifting = set
		lifted.n = 0
	end
	function GF.Lifted() return lifted end

	-- Whether a region shown stands in the card (not one the layout hosts).
	function GF.RegionsInCard()
		for i = 1, active.n do
			local f = active[i].frame
			if f:IsShown() and not f.psHosted and not f.psLifted then return true end
		end
		return false
	end

	-- Lays the regions before the step's own rows out in the card from y down,
	-- `width` wide (GF.Layout's layoutCard); in from the right by the star's room (GF.RegionInset). -> y under the
	-- last region
	function GF.LayoutRegions(width, y, top)
		local m = mode()
		local inset = GF.RegionInset()
		top = top and true or nil
		for i = 1, active.n do
			local a = active[i]
			if not a.after and a.top == top then
				local h = measure(a, width - inset, m, width)
				if h > 0 then
					a.frame:SetPoint("TOPLEFT", card, "TOPLEFT", 0, -y)
					a.frame:SetPoint("TOPRIGHT", card, "TOPRIGHT", -inset, -y)
					y = y + h
				end
			end
		end
		return max(0, y)
	end

	-- Lays the regions after the step's own rows out under `below` (the goals
	-- area, or the step's tip under it), each under the one before; y grows by
	-- their heights (the card's height without the goals area). -> y
	function GF.LayoutRegionsAfter(width, y, below)
		local m = mode()
		local inset = GF.RegionInset()
		local off = 0
		for i = 1, active.n do
			local a = active[i]
			if a.after then
				local h = measure(a, width - inset, m)
				if h > 0 then
					a.frame:SetPoint("TOPLEFT", below, "BOTTOMLEFT", 0, -off)
					a.frame:SetPoint("TOPRIGHT", below, "BOTTOMRIGHT", -inset, -off)
					off = off + h
				end
			end
		end
		return y + off
	end

	-- The shown regions in the card, for GF.Placed: { id, frame, after, top } in order; after: under the step (after
	-- "step"); top: over the steps before (GF.REGIONS_TOP).
	function GF.PlacedRegions()
		local out = {}
		for i = 1, active.n do
			local f = active[i].frame
			if f:IsShown() and not f.psLifted and f:GetParent() == card then out[#out + 1] = { active[i].id, f, active[i].after, active[i].top or false } end
		end
		return out
	end

	-- The step's title row: the first region under the top ones, shown in the card, when its head row was painted
	-- as the title (GF.PaintGoalRow's `title`); with none, the step's own row its header folded into (UI/GuideFrame.lua).
	function GF.TitleRow()
		for i = 1, active.n do
			local a = active[i]
			if not a.top and not a.after then
				local f = a.frame
				if not (f:IsShown() and f:GetParent() == card) then return nil end
				local r = rawget(f, "Row") or (rawget(f, "List") and f.List[1])
				local info = r and r.psRowInfo
				if r and r:IsShown() and info and info.title then return r end
				return nil
			end
		end
		local r = GF.rows[1]
		local info = r and r.psRowInfo
		if r and r:IsShown() and info and info.title then return r end
		return nil
	end
end)
