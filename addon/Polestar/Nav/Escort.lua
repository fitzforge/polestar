-- The escorted NPC in sight (#5009). While the arrow's target is an escort under way (the Engine's waypoint with
-- `escort`, the NPC's id: Own.escortAim), the arrow asks here whether that NPC is in sight: then it says to stay with
-- it ("Stay with her") instead of pointing, since the client gives no NPC's position (UnitPosition answers for the
-- player and the group only); out of sight it points at where the walk ends.
--
-- Seen: its nameplate up, or it is the target (and visible), the mouseover or the soft target (the Interact Key's,
-- "softinteract", or a friendly one, "softfriend"). Nameplates may be off: the target, mouseover and soft-target
-- paths stand on their own. In sight until nothing has seen it for LOST seconds; each state holds HOLD seconds at
-- least, so a turn of the camera or a plate blinking does not make the arrow flicker between the two.
--
--   Escort.InSight(npc) -> bool: whether NPC `npc` counts as in sight now (the arrow's sample, only while its target
--     is an escort: the units are looked at every CHECK seconds at most; the nameplate events note only that NPC)
--   Escort.Sex() -> UnitSex of the NPC when it was last seen (2 male, 3 female), or nil
--   Escort.Stop(): the arrow's target is no escort any more (Arrow:OnTarget): nothing is watched

local ADDON, ns = ...
local Nav = ns.Nav

local GetTime = GetTime

local Escort = {}
Nav.escort = Escort

Escort.LOST = 3     -- seconds unseen before the NPC is out of sight
Escort.HOLD = 2     -- seconds each state holds at least
Escort.CHECK = 0.25 -- seconds between looks at the target, mouseover and soft targets
Escort.PLATES = 40  -- nameplate units looked over when a watch starts

local watched                    -- the NPC id being watched
local plates, plateCount = {}, 0 -- nameplate unit -> true while it shows the watched NPC
local seenAt, sex                -- GetTime when it was last seen; UnitSex then
local shown, since               -- in sight as the arrow says it, and since when
local checkedAt                  -- GetTime of the last look at the units

-- Whether `unit` is the watched NPC, alive.
local function isWatched(unit)
	local C = ns.Compat
	if not (watched and C and C.GetNpcID(unit) == watched) then return false end
	return not (UnitIsDead and C.Readable(UnitIsDead(unit)))
end

local function saw(unit, now)
	seenAt = now
	local s = UnitSex and ns.Compat.Readable(UnitSex(unit))
	if s == 2 or s == 3 then sex = s end
end

local function plateAdded(unit)
	if type(unit) ~= "string" or plates[unit] or not isWatched(unit) then return end
	plates[unit], plateCount = true, plateCount + 1
	saw(unit, GetTime())
end

local function forget()
	for unit in pairs(plates) do plates[unit] = nil end
	plateCount = 0
end

-- A new NPC to watch: its plates already up are counted (they showed before the watch began).
local function watch(npc)
	watched, seenAt, sex, shown, since, checkedAt = npc, nil, nil, nil, nil, nil
	forget()
	for i = 1, Escort.PLATES do plateAdded("nameplate" .. i) end
end

local LOOK = { "target", "mouseover", "softinteract", "softfriend" }
local function lookAround(now)
	checkedAt = now
	if plateCount > 0 then seenAt = now end
	for _, unit in ipairs(LOOK) do
		if isWatched(unit) and (unit ~= "target" or not UnitIsVisible or ns.Compat.Readable(UnitIsVisible(unit))) then
			saw(unit, now)
			return
		end
	end
end

function Escort.InSight(npc)
	if npc ~= watched then watch(npc) end
	local now = GetTime()
	if not checkedAt or now - checkedAt >= Escort.CHECK then lookAround(now) end
	local want = seenAt ~= nil and now - seenAt <= Escort.LOST
	if shown == nil or (want ~= shown and now - since >= Escort.HOLD) then shown, since = want, now end
	return shown
end

function Escort.Sex()
	return sex
end

function Escort.Stop()
	if not watched then return end
	watched = nil
	forget()
end

ns.RegisterEvent("NAME_PLATE_UNIT_ADDED", function(_, unit)
	if watched then plateAdded(unit) end
end)
ns.RegisterEvent("NAME_PLATE_UNIT_REMOVED", function(_, unit)
	if plates[unit] then plates[unit], plateCount = nil, plateCount - 1 end
end)
-- A mouseover is a moment: noted as it comes (the next look may find the cursor gone).
ns.RegisterEvent("UPDATE_MOUSEOVER_UNIT", function()
	if watched and isWatched("mouseover") then saw("mouseover", GetTime()) end
end)
