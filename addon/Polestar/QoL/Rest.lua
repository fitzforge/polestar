-- Boosted Rest status (qol.boostedRest, on by default): how long the
-- campfire's Boosted Rest lasts ("Boosted Rest: 42m") and, when you carry
-- the Cozy Sleeping Bag, its cooldown ("Sleeping bag ready" / "Sleeping
-- bag: 12m"), on a short line of its own under the guide window's XP line.
-- Party members' Boosted Rest comes through party sync ("2B|",
-- Quests/Party.lua) and shows in the party panel.
--
--   Polestar.QoL.Rest.Left() -> seconds left, true (on, no end given) or nil (off)
--   Polestar.QoL.Rest.BagLeft() -> nil (no bag), 0 (ready) or seconds
--   Polestar.QoL.Rest.Parts() -> { text, ... } for that line; empty while the
--     setting is off or there is nothing to say. "Boosted Rest: off" only
--     beside the bag, so it never makes the line appear by itself.
--   message QOL_REST_UPDATED(changed): changed true when Boosted Rest starts,
--     ends or is renewed, the bag's cooldown starts or ends, or the setting
--     moves; false for the minute redraws
--
-- The client is read on UNIT_AURA (player, aura only), BAG_UPDATE_COOLDOWN and
-- BAG_UPDATE_DELAYED (bag and cooldown only), registered only while the setting
-- is on. While a minute count shows, one timer per minute redraws the line from
-- the times already read; it asks the client nothing.
--
-- Client: C_UnitAuras.GetPlayerAuraBySpellID (AuraData.expirationTime),
-- C_Container.GetItemCooldown and C_Item.GetItemCount through Compat
-- (Forever API docs: UnitAuraDocumentation, ContainerDocumentation).

local ADDON, ns = ...
local L = ns.L
local QoL = ns.QoL
local readable = ns.Compat.Readable

local abs, type, ceil, floor, format = math.abs, type, math.ceil, math.floor, string.format

local Rest = {}
QoL.Rest = Rest

Rest.SPELL = 1229451 -- Boosted Rest, from sitting by a campfire
Rest.BAG = 211527    -- Cozy Sleeping Bag
local GCD = 1.5      -- a cooldown this short is the global cooldown
local JITTER = 0.5   -- ignore sub-second float jitter in expirationTime / cooldown end
local RENEW_MIN = 5  -- shift needed before a renewal counts as a party-visible change

local expires        -- GetTime() when Boosted Rest ends; true: on without an end; nil: off
local bagEnds        -- GetTime() when the bag's cooldown ends; 0: ready; nil: no bag
local sharedExpires  -- last `expires` announced with QOL_REST_UPDATED(true)
local sharedBagEnds  -- last `bagEnds` announced with QOL_REST_UPDATED(true)

local function enabled() return QoL.On("boostedRest") end

local function readAura()
	local A = C_UnitAuras
	if not (A and A.GetPlayerAuraBySpellID) then return nil end
	local ok, aura = pcall(A.GetPlayerAuraBySpellID, Rest.SPELL)
	aura = ok and readable(aura) or nil
	if type(aura) ~= "table" then return nil end
	local at = readable(aura.expirationTime)
	if type(at) == "number" and at > 0 then return at end
	return true
end

local function readBag()
	local C = ns.Compat
	if (C.GetItemCount(Rest.BAG) or 0) <= 0 then return nil end
	local start, duration = C.GetItemCooldown(Rest.BAG)
	if duration <= GCD then return 0 end
	local ends = start + duration
	return ends > GetTime() and ends or 0
end

function Rest.Left()
	if expires == true or expires == nil then return expires end
	local left = expires - GetTime()
	return left > 0 and left or nil
end

function Rest.BagLeft()
	if bagEnds == nil or bagEnds == 0 then return bagEnds end
	local left = bagEnds - GetTime()
	return left > 0 and left or 0
end

-- "42m" for minutes left, rounded up: 30 seconds still reads "1m". To the
-- millisecond first: a frame clock a hair past the minute (59.9999999 s
-- gone) must not round a whole minute up.
local function minutes(left)
	local m = ceil(floor(left * 1000 + 0.5) / 60000)
	if left >= 60 and QoL.Duration then return QoL.Duration(m * 60) end
	return format(L["%dm"], m)
end
Rest.Minutes = minutes

local parts = {}
function Rest.Parts()
	for i = #parts, 1, -1 do parts[i] = nil end
	if not enabled() then return parts end
	local left = Rest.Left()
	if left == true then
		parts[1] = L["Boosted Rest: on"]
	elseif left then
		parts[1] = format(L["Boosted Rest: %s"], minutes(left))
	end
	local bag = Rest.BagLeft()
	if bag ~= nil and not parts[1] then parts[1] = L["Boosted Rest: off"] end
	if bag == 0 then
		parts[#parts + 1] = L["Sleeping bag ready"]
	elseif bag then
		parts[#parts + 1] = format(L["Sleeping bag: %s"], minutes(bag))
	end
	return parts
end

-- One redraw at the next whole minute of whichever count shows; a newer
-- schedule makes the older one a no-op.
local gen = 0
local function nextMinute()
	gen = gen + 1
	if not enabled() or not C_Timer then return end
	local soonest
	local left, bag = Rest.Left(), Rest.BagLeft()
	for _, s in ipairs({ type(left) == "number" and left or 0, bag or 0 }) do
		if s > 0 then
			local wait = s % 60
			if wait < 0.05 then wait = 60 end
			if not soonest or wait < soonest then soonest = wait end
		end
	end
	if not soonest then return end
	local mine = gen
	ns.After(soonest + 0.05, function()
		if mine ~= gen then return end
		ns.Fire("QOL_REST_UPDATED", false)
		nextMinute()
	end)
end

local function sameTime(a, b, tol)
	if a == b then return true end
	return type(a) == "number" and type(b) == "number" and a > 0 and b > 0 and abs(a - b) < tol
end

local function shownMinute(ends)
	if type(ends) ~= "number" or ends <= 0 then return nil end
	local left = ends - GetTime()
	return left > 0 and minutes(left) or nil
end

local function apply(e, b, force)
	local eMoved = not sameTime(e, expires, JITTER)
	local bMoved = not sameTime(b, bagEnds, JITTER)
	if not force and not eMoved and not bMoved then return end
	local oldMinE, oldMinB = shownMinute(expires), shownMinute(bagEnds)
	if eMoved or force then expires = e end
	if bMoved or force then bagEnds = b end
	if force or not sameTime(expires, sharedExpires, RENEW_MIN) or not sameTime(bagEnds, sharedBagEnds, RENEW_MIN) then
		sharedExpires, sharedBagEnds = expires, bagEnds
		ns.Fire("QOL_REST_UPDATED", true)
		nextMinute()
		return
	end
	if shownMinute(expires) ~= oldMinE or shownMinute(bagEnds) ~= oldMinB then
		ns.Fire("QOL_REST_UPDATED", false)
	end
	nextMinute()
end

local function refreshAura()
	apply(enabled() and readAura() or nil, bagEnds, false)
end

local function refreshBag()
	apply(expires, enabled() and readBag() or nil, false)
end

local function refresh(force)
	local on = enabled()
	apply(on and readAura() or nil, on and readBag() or nil, force)
end
Rest.Refresh = refresh

QoL.WhileOn("boostedRest", "UNIT_AURA", function(_, unit)
	if unit == "player" then refreshAura() end
end, "player")
QoL.WhileOn("boostedRest", "BAG_UPDATE_COOLDOWN", refreshBag)
QoL.WhileOn("boostedRest", "BAG_UPDATE_DELAYED", refreshBag)
ns.OnLogin(function() refresh(true) end)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol.boostedRest" or path == "qol" or path == "" then refresh(true) end
end)
