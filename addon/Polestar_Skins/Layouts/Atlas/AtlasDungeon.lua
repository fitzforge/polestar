-- Atlas's dungeon parts (docs/DESIGN.md, "The Dungeon Tracker";
-- Polestar/UI/DungeonTracker.lua): the floating dungeon tracker's loot and
-- quests as two stacked cards, with no head of the tracker's over them
-- (their headings say what it would; the tracker's frame shrinks to the cards'
-- anchor and the cards move it). Loaded before Atlas.lua, which hands each part
-- in S.atlasParts its hook registry, its leave list and its Core.

local _, S = ...
S.atlasParts = S.atlasParts or {}

S.atlasParts[#S.atlasParts + 1] = function(on, onLeave, Core)
	local P = Polestar
	local Theme = P and P.Theme
	if not (Theme and Core.capsLabel and Core.cardDress) then return end
	local tr = Core.tr

	---------------------------------------------------------------------------
	-- The floating tracker: two cards under its head
	---------------------------------------------------------------------------

	local holders = setmetatable({}, { __mode = "k" }) -- tracker frame -> { holder, cards = { name -> card } }
	local flat = setmetatable({}, { __mode = "k" }) -- the tracker's own amber cards, flattened into their Atlas card
	local HEAD_H = 28
	local FOOT = 4 -- under a card's last row
	local GAP = 6
	local ORDER = { loot = 1, quests = 2 }

	local function holderOf(tracker)
		local h = holders[tracker]
		if h then return h end
		h = { cards = {}, placed = {}, tracker = tracker, ground = {} }
		h.frame = CreateFrame("Frame", tracker:GetName() == "PolestarDungeonTracker" and "PolestarAtlasDungeonCards" or nil, tracker)
		h.frame:SetHeight(1)
		holders[tracker] = h
		return h
	end

	-- The cards start at the frame's top where the quests stand on one (the tracker has no head then), else
	-- under its head.
	local function anchorHolder(h)
		local t = h.tracker
		local up = h.placed.quests and h.placed.quests:IsShown()
		h.frame:ClearAllPoints()
		if up then
			h.frame:SetPoint("TOPLEFT", t, "TOPLEFT", 0, 0)
			h.frame:SetPoint("TOPRIGHT", t, "TOPRIGHT", 0, 0)
		else
			h.frame:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -GAP)
			h.frame:SetPoint("TOPRIGHT", t, "BOTTOMRIGHT", 0, -GAP)
		end
	end

	-- The tracker's ground as the player set it (opacity, colour, border; bare with its Transparent style,
	-- psClear: UI/Trackers.lua), for its cards: never its own frame's bareness, which also says that frame is
	-- only the cards' anchor (UI/DungeonTracker.lua).
	local function groundOf(h)
		local t, g = h.tracker, h.ground
		g.psBare, g.psBgAlpha, g.psBgColor, g.psNoBorder = t.psClear, t.psBgAlpha, t.psBgColor, t.psNoBorder
		return g
	end

	local function cardOf(h, name, tracker)
		local c = h.cards[name]
		if not c then
			c = CreateFrame("Frame", nil, h.frame)
			Core.cardDress(c, groundOf(h))
			c.Head = c:CreateFontString(nil, "OVERLAY")
			Theme.Font(c.Head, "caption")
			c.Head:SetPoint("TOPLEFT", c, "TOPLEFT", 12, -8)
			c.Right = c:CreateFontString(nil, "OVERLAY")
			Theme.Font(c.Right, "small")
			c.Right:SetPoint("TOPRIGHT", c, "TOPRIGHT", -12, -9)
			-- The cards move the tracker as its frame does (the frame itself is a line without its head).
			if tracker.psDrag and P.DragWindow then P.DragWindow(c, tracker, tracker.psDrag) end
			h.cards[name] = c
		end
		Core.cardDress(c, groundOf(h))
		-- Their headings outlined on no ground, as the tracker's own text is.
		local clear = tracker.psClear and true or false
		Theme.SetOutline(c.Head, clear)
		Theme.SetOutline(c.Right, clear)
		return c
	end

	-- The tracker's own frame for a section (its parent's parent chain): the floating one only.
	local function trackerOf(part)
		local p = part:GetParent()
		if p and p.GetName and p:GetName() == "PolestarDungeonTracker" then return p end
		return nil
	end

	-- Lays the cards out in order, each the height its section asked.
	local function stackCards(h)
		anchorHolder(h)
		local y = 0
		for _, name in ipairs({ "loot", "quests" }) do
			local c, part = h.cards[name], h.placed[name]
			if c and part and part:IsShown() then
				-- The card's heading stands in the room the section kept over its rows for its own
				-- (part.psHeadH, UI/DungeonTracker.lua's layout: none with Only what's left), so the rows start
				-- under it.
				local up = HEAD_H - (rawget(part, "psHeadH") or 0)
				local ch = up + (part.psCardH or 0) + FOOT
				c:ClearAllPoints()
				c:SetPoint("TOPLEFT", h.frame, "TOPLEFT", 0, -y)
				c:SetPoint("TOPRIGHT", h.frame, "TOPRIGHT", 0, -y)
				c:SetHeight(ch)
				c:Show()
				part:ClearAllPoints()
				part:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -up)
				part:SetPoint("TOPRIGHT", c, "TOPRIGHT", 0, -up)
				part:SetFrameLevel(c:GetFrameLevel() + 2)
				y = y + ch + GAP
			elseif c then
				c:Hide()
			end
		end
		h.frame:SetHeight(math.max(1, y))
		h.frame:Show()
	end

	-- The reminder's own amber card, flat on the Atlas card: its ground, wash and bar go (a card in a card);
	-- the Atlas card carries the 2px warning bar, and the entries stand where the other cards' rows do.
	local function flatten(c, part)
		if not c.psWarnBar then
			c.psWarnBar = P.Widgets.Tex(c, "ARTWORK", nil, "warning")
			c.psWarnBar:SetWidth(2)
			c.psWarnBar:SetPoint("TOPLEFT", c, "TOPLEFT", 0, 0)
			c.psWarnBar:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
		end
		c.psWarnBar:Show()
		local y = 0
		for _, ic in ipairs(rawget(part, "Cards") or {}) do
			if ic:IsShown() then
				flat[ic] = true
				ic.Face:Hide()
				ic.Face:SetAlpha(0) -- and clear: the skin's repaints must not bring its pieces back
				ic:ClearAllPoints()
				ic:SetPoint("TOPLEFT", part, "TOPLEFT", 0, -y)
				ic:SetPoint("TOPRIGHT", part, "TOPRIGHT", 0, -y)
				y = y + ic:GetHeight() + 4
			end
		end
	end

	on("trackerPlace", function(name, part, width, height)
		if not ORDER[name] then return nil end
		local tracker = trackerOf(part)
		if not tracker then return nil end
		-- An emptied part (hidden: nothing left in it): its card goes, and the tracker's head comes back.
		if not part:IsShown() then
			local h = holders[tracker]
			if h and h.placed[name] then
				h.placed[name] = nil
				stackCards(h)
			end
			return nil
		end
		local h = holderOf(tracker)
		local c = cardOf(h, name, tracker)
		local DT = P.UI and P.UI.DungeonTracker
		local m = DT and DT.Model and DT.Model() or {}
		local HEADS = DT and DT.CARD_HEADS or {}
		-- The section's own heading gives way to the card's.
		local label, right, rule = rawget(part, "Label"), rawget(part, "Right"), rawget(part, "Rule")
		if name == "quests" then
			c.Head:SetText(Core.upper(string.format(tr(HEADS.quests or "%s"), m.name or "")))
			c.Right:SetText(right and right:GetText() or "")
		else
			c.Head:SetText(Core.upper(tr(HEADS.loot or "")))
			c.Right:SetText("")
			flatten(c, part)
		end
		for _, r in ipairs({ label, right, rule }) do r:Hide() end
		Core.capsLabel(c.Head)
		if name == "loot" then c.Head:SetTextColor(Theme.Color("warning")) end
		c.Right:SetTextColor(Theme.Color("textDim"))
		part.psCardH = height
		h.placed[name] = part
		stackCards(h)
		return true
	end)

	onLeave(function()
		for tracker, h in pairs(holders) do
			h.frame:Hide()
			h.placed = {}
			local loot = h.cards.loot
			if loot and loot.psWarnBar then loot.psWarnBar:Hide() end
		end
		for ic in pairs(flat) do
			ic.Face:Show()
			ic.Face:SetAlpha(1)
			flat[ic] = nil
		end
		local DT = P.UI and P.UI.DungeonTracker
		if DT and DT.Refresh then DT.Refresh() end
	end)
end
