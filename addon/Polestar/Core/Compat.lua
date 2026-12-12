-- Every quest, map and unit client call goes through this table, so Forever
-- specifics live in one file and other modules' tests can swap it for a fake.
-- Contract: docs/ARCHITECTURE.md, "Compat". Each function was checked against
-- the Forever (1.60.1) API declarations and FrameXML; anything that may be
-- missing is guarded and degrades to nil/false.

local ADDON, ns = ...

local Compat = {}
ns.Compat = Compat

-- Era map frames, filled by Polestar.RegisterMapFrames (Core/Guides.lua).
ns.MapFrames = ns.MapFrames or { era = {} }

local type, tonumber = type, tonumber

-- One reusable vector for map/world conversions, so the arrival ticker and
-- the arrow do not allocate on every call. The client only reads .x/.y.
local scratch
local function vec(x, y)
	if not scratch then
		scratch = CreateVector2D and CreateVector2D(0, 0) or {}
	end
	scratch.x, scratch.y = x, y
	return scratch
end

local function xyOf(v)
	if not v then return nil end
	if v.GetXY then return v:GetXY() end
	return v.x, v.y
end

---------------------------------------------------------------------------
-- Player
---------------------------------------------------------------------------

-- Forever has retail-style combat restrictions: unit APIs can return secret
-- values, and comparing, indexing or parsing one throws. Every module checks
-- with these two: IsSecret(v) is true for a secret value, and Readable(v)
-- passes a value through, a secret one reading as unknown (nil).
local function isSecret(v)
	return v ~= nil and issecretvalue ~= nil and issecretvalue(v) and true or false
end
Compat.IsSecret = isSecret

local function readable(v)
	if isSecret(v) then return nil end
	return v
end
Compat.Readable = readable

-- Seconds since the epoch on the server clock (stable across sessions and alts).
function Compat.Now()
	if GetServerTime then return GetServerTime() end
	return time and time() or 0
end

-- The player's faction: "Alliance", "Horde", or nil (neutral, unread or secret).
-- Compat's one reader of UnitFactionGroup; the walking router prices the
-- other faction's towns by it (Nav/Walk.lua).
function Compat.GetPlayerFaction()
	local faction = readable(UnitFactionGroup and UnitFactionGroup("player"))
	if faction == "Alliance" or faction == "Horde" then return faction end
	return nil
end

-- Unlike the display fallback in GetPlayerInfo, nil is not a level-one player.
function Compat.GetPlayerLevel()
	local level = readable(UnitLevel and UnitLevel("player"))
	if type(level) == "number" and level >= 1 and level < math.huge and level == math.floor(level) then return level end
end

-- The realm's name, or nil when the client does not give it. Forever's
-- client stopped telling addons the realm in 1.60.1 (a hotfix in November
-- 2026): GetRealmName and GetNormalizedRealmName read "", GetRealmID 0.
-- Compat's one reader of them. Saved data filed by realm (the Characters
-- page, Materials' prices, Instances, Transit, Rares) then falls back to a
-- realm-less key and takes over the entry filed under the old realm once
-- (docs/ARCHITECTURE.md, "Unknown realm").
local function realmText(fn)
	local v = fn and readable(fn())
	if type(v) == "string" and v ~= "" then return v end
	return nil
end

function Compat.RealmName() return realmText(GetRealmName) end
function Compat.NormalizedRealmName() return realmText(GetNormalizedRealmName) end

function Compat.GetPlayerInfo()
	local _, race = UnitRace("player")
	local _, class = UnitClass("player")
	local faction = Compat.GetPlayerFaction() or "Neutral"
	return {
		name = readable(UnitName("player")),
		realm = Compat.RealmName(),
		guid = readable(UnitGUID and UnitGUID("player")),
		level = Compat.GetPlayerLevel() or 1,
		xp = readable(UnitXP and UnitXP("player")) or 0,
		xpMax = readable(UnitXPMax and UnitXPMax("player")) or 0,
		race = readable(race),
		class = readable(class),
		faction = faction,
	}
end

-- Character names. Forever's characters carry a surname. Its client gives
-- a party member's as UnitName's second return, where other clients give
-- the realm (Forever's FrameXML: Blizzard_FrameXMLUtil/Camelot/NameUtil.lua,
-- `local name, surname = UnitName(unit)`); the player's own name comes
-- either complete ("Ana Smith") or split the same way, and
-- UnitNameUnmodified("player") splits it. Chat and addon-message senders
-- read "Ana Smith" (Constants.CharacterNameSeparatorConsts'
-- CHARACTERNAME_SURNAME_SEPARATOR, a space), with "-Realm" from another
-- realm. RegionalUniqueNamesEnabled() is no guide (other addons on Forever
-- found it off there). Other clients never name a realm for the player nor
-- put a space in a name, so either of those for "player" means surnames.
local function surnameSeparator()
	local c = Constants and Constants.CharacterNameSeparatorConsts
	local sep = c and c.CHARACTERNAME_SURNAME_SEPARATOR
	return type(sep) == "string" and sep ~= "" and sep or " "
end

local function surnames()
	for _, fn in ipairs({ UnitNameUnmodified or false, UnitName or false }) do
		if fn then
			local name, second = fn("player")
			name, second = readable(name), readable(second)
			if type(second) == "string" and second ~= "" then return true end
			if type(name) == "string" and name:find(surnameSeparator(), 1, true) then return true end
		end
	end
	return false
end

-- A unit's character name as chat senders give it once Ambiguate(sender,
-- "none") has run: "Ana Smith" on Forever, "Ana" or "Ana-OtherRealm"
-- (the realm without spaces or hyphens) elsewhere; and its first name, to
-- show. nil while the client does not know it, false while it keeps it
-- secret (identity restricted).
function Compat.UnitFullName(unit)
	if not UnitName then return nil end
	local name, second = UnitName(unit)
	if isSecret(name) or isSecret(second) then return false end
	if type(name) ~= "string" or name == "" or name == UNKNOWNOBJECT then return nil end
	local sep = surnameSeparator()
	-- Already complete (Forever's player name).
	local first = name:find(sep, 1, true) and name:sub(1, name:find(sep, 1, true) - 1)
	if first and first ~= "" then return name, first end
	if type(second) ~= "string" or second == "" then return name, name end
	if surnames() then return name .. sep .. second, name end
	return name .. "-" .. second:gsub("[%s%-]", ""), name
end

-- A chat or addon-message sender in Compat.UnitFullName's form, or nil.
-- Forever's UnitName gives no realm, so there a sender's realm is left off.
function Compat.SenderName(sender)
	if type(sender) ~= "string" or isSecret(sender) or sender == "" then return nil end
	local name = Ambiguate and Ambiguate(sender, "none") or sender
	if type(name) ~= "string" or isSecret(name) then return nil end
	if surnames() then name = name:match("^([^%-]+)") or name end
	return name
end

-- Whether the client says a sender is `unit`: a group member's name is a
-- unit id (other addons on Forever ask UnitInParty and UnitIsUnit with the
-- "Ana Smith" sender). False when it cannot say or keeps the answer secret.
function Compat.SenderIsUnit(sender, unit)
	if type(sender) ~= "string" or isSecret(sender) or not UnitIsUnit then return false end
	local name = Ambiguate and Ambiguate(sender, "none") or sender
	if type(name) ~= "string" or isSecret(name) then return false end
	local ok, same = pcall(UnitIsUnit, name, unit)
	if not ok or isSecret(same) then return false end
	return same and true or false
end

-- Whether a sender is the player (the game echoes group messages back).
function Compat.SenderIsMe(sender)
	local name = Compat.SenderName(sender)
	if name ~= nil and name == Compat.UnitFullName("player") then return true end
	return Compat.SenderIsUnit(sender, "player")
end

function Compat.GetPlayerFacing()
	return GetPlayerFacing and GetPlayerFacing() or nil
end

function Compat.GetZoneText()
	local zone = GetZoneText and GetZoneText() or (GetRealZoneText and GetRealZoneText())
	local sub = GetSubZoneText and GetSubZoneText() or nil
	if zone == "" then zone = nil end
	if sub == "" then sub = nil end
	return zone, sub
end

function Compat.GetBindLocation()
	local loc = GetBindLocation and GetBindLocation() or nil
	if loc == "" then return nil end
	return loc
end

-- The character's money in copper (0 when the client cannot say).
function Compat.GetMoney()
	return readable(GetMoney and GetMoney()) or 0
end

-- Whether the open merchant repairs (false with no merchant window, or a
-- client without the call).
function Compat.CanMerchantRepair()
	return readable(CanMerchantRepair and CanMerchantRepair()) and true or false
end

function Compat.IsOnTaxi()
	return readable(UnitOnTaxi and UnitOnTaxi("player")) and true or false
end

-- How the client gives the player's height this session (Compat.PlayerHeight):
-- "real", or why there is none to use: "none" (no height, or a secret one),
-- "zero" (exactly 0: Forever's client has given a height of 0 where the ground
-- is at 12 yd, Ratchet; a real height is never exactly 0) or "fixed" (the same
-- height to the last digit at FIXED_COUNT readings in a row, each FIXED_STEP
-- yards or more from the one before it and taken on foot, 200 yd in all: a
-- placeholder, not where the player stands; a different height ends it. A
-- level floor may keep one height to the last digit along a street or a hall,
-- hence the long run).
-- Swimming at the water's level or carried on a deck, the height stays
-- put for real: such readings neither count nor end it. nil before the first
-- reading.
local FIXED_STEP, FIXED_COUNT = 5, 40
local heightMode
local hInstance, hX, hY, hZ, hSame = nil, nil, nil, nil, 0

-- Whether the player moves by their own speed and is not swimming. Unknown counts as on foot.
local function onFoot()
	if IsSwimming then
		local ok, swimming = pcall(IsSwimming)
		if not ok or isSecret(swimming) or swimming then return false end
	end
	if GetUnitSpeed then
		local ok, speed = pcall(GetUnitSpeed, "player")
		if not ok or isSecret(speed) or (type(speed) == "number" and speed <= 0) then return false end
	end
	return true
end

-- z as a height to use (nil when it is none of use), noting what the client gives.
local function usableHeight(x, y, z, instance)
	if type(z) ~= "number" then heightMode = "none"; return nil end
	if z == 0 then heightMode = "zero"; return nil end
	if hInstance ~= instance or hX == nil then
		hInstance, hX, hY, hZ, hSame = instance, x, y, z, 0
	elseif z ~= hZ then
		hX, hY, hZ, hSame = x, y, z, 0
	elseif (x - hX) * (x - hX) + (y - hY) * (y - hY) >= FIXED_STEP * FIXED_STEP then
		hX, hY = x, y
		if onFoot() then hSame = hSame + 1 end
	end
	if hSame >= FIXED_COUNT then heightMode = "fixed"; return nil end
	heightMode = "real"
	return z
end

-- The player's world position from UnitPosition: wx (north), wy (west), z
-- (nil when there is no height to use: see heightMode above) and the instance
-- map id, or nil while the client keeps it secret or hides it. The one place
-- its height is read (Compat.PlayerSpot reads the rest).
function Compat.GetPlayerUnitPosition()
	if not UnitPosition then return nil end
	local ok, x, y, z, instance = pcall(UnitPosition, "player")
	if not ok then return nil end
	x, y, z, instance = readable(x), readable(y), readable(z), readable(instance)
	if type(x) ~= "number" or type(y) ~= "number" or instance == nil then return nil end
	return x, y, usableHeight(x, y, z, instance), instance
end

-- UnitPosition's wx, wy and instance map id as they are, no height kept
-- (above): for telling whether the player moved since a reading, with no map
-- position read (each of those makes a table). nil while the client keeps
-- it secret or hides it (an instance).
function Compat.PlayerSpot()
	if not UnitPosition then return nil end
	local ok, x, y, _, instance = pcall(UnitPosition, "player")
	if not ok then return nil end
	x, y, instance = readable(x), readable(y), readable(instance)
	if type(x) ~= "number" or type(y) ~= "number" or instance == nil then return nil end
	return x, y, instance
end

-- What the last UnitPosition reading gave for the height: "real", "none",
-- "zero" or "fixed" (above); nil before any reading.
function Compat.PlayerHeight()
	return heightMode
end

-- The player's run speed in yd/s (GetUnitSpeed's second value), or nil while
-- the client keeps it secret or does not say: the travel planner's arithmetic
-- on a secret speed was blocked and logged as Polestar's taint (#2533).
function Compat.GetRunSpeed()
	if not GetUnitSpeed then return nil end
	local ok, _, run = pcall(GetUnitSpeed, "player")
	if not ok then return nil end
	run = readable(run)
	return type(run) == "number" and run or nil
end

-- The player's current movement speed in yd/s (GetUnitSpeed's first value: 0
-- while standing still, including on a moving ship or lift), or nil when the
-- client keeps it secret or does not say.
function Compat.GetPlayerSpeed()
	if not GetUnitSpeed then return nil end
	local ok, speed = pcall(GetUnitSpeed, "player")
	if not ok then return nil end
	speed = readable(speed)
	return type(speed) == "number" and speed or nil
end

-- A spell's cooldown as GetTime start and duration; 0, 0 when it is ready
-- or the client keeps it secret.
function Compat.GetSpellCooldown(spellID)
	local start, duration
	if C_Spell and C_Spell.GetSpellCooldown then
		local ok, info = pcall(C_Spell.GetSpellCooldown, spellID)
		if ok and type(info) == "table" then start, duration = info.startTime, info.duration end
	elseif GetSpellCooldown then
		local ok, s, d = pcall(GetSpellCooldown, spellID)
		if ok then start, duration = s, d end
	end
	start, duration = readable(start), readable(duration)
	if type(start) ~= "number" or type(duration) ~= "number" then return 0, 0 end
	return start, duration
end

-- A spell's full cooldown in seconds as the client tells it (its base
-- cooldown, cooling down now or not), or nil when it tells none.
function Compat.GetSpellBaseCooldown(spellID)
	local fn = GetSpellBaseCooldown
	if not fn then return nil end
	local ok, ms = pcall(fn, spellID)
	ms = ok and readable(ms) or nil
	if type(ms) == "number" and ms > 0 then return ms / 1000 end
	return nil
end

-- An item's full cooldown in seconds: its use spell's
-- (Compat.GetSpellBaseCooldown), or nil.
function Compat.GetItemBaseCooldown(itemID)
	local fn = (C_Item and C_Item.GetItemSpell) or GetItemSpell
	if not fn then return nil end
	local ok, _, spellID = pcall(fn, itemID)
	if ok and type(spellID) == "number" then return Compat.GetSpellBaseCooldown(spellID) end
	return nil
end

-- An item's cooldown, as Compat.GetSpellCooldown.
function Compat.GetItemCooldown(itemID)
	local fn = (C_Container and C_Container.GetItemCooldown) or GetItemCooldown
	if not fn then return 0, 0 end
	local ok, start, duration = pcall(fn, itemID)
	if not ok then return 0, 0 end
	start, duration = readable(start), readable(duration)
	if type(start) ~= "number" or type(duration) ~= "number" then return 0, 0 end
	return start, duration
end

function Compat.InCombat()
	if InCombatLockdown and InCombatLockdown() then return true end
	return readable(UnitAffectingCombat and UnitAffectingCombat("player")) and true or false
end

-- -> inside, instanceType ("party", "raid", "pvp", ...; nil outside)
function Compat.IsInInstance()
	if not IsInInstance then return false end
	local inside, kind = IsInInstance()
	if not inside then return false end
	return true, kind
end

-- The instance the player is in: its map ID (GetInstanceInfo's 8th value,
-- Map.csv's ID, as the Codex's instance records carry it), or nil outside or
-- while the client keeps it secret.
function Compat.GetInstanceMapID()
	if not (Compat.IsInInstance() and GetInstanceInfo) then return nil end
	local id = readable((select(8, GetInstanceInfo())))
	return type(id) == "number" and id or nil
end

-- The client's indoor state (the minimap's indoor zoom): true indoors, false
-- outdoors, nil when the client lacks IsIndoors, it errors, or keeps it secret.
-- Nav/Walk.lua seeds the walking floor with it.
function Compat.IsIndoors()
	if not IsIndoors then return nil end
	local ok, inside = pcall(IsIndoors)
	if not ok or (inside ~= nil and readable(inside) == nil) then return nil end
	return inside and true or false
end

-- The client's swimming state: true swimming, false not, nil when the client lacks IsSwimming, it errors, or keeps it
-- secret. Nav/Walk.lua's floor follow takes a water surface for the floor only while swimming.
function Compat.IsSwimming()
	if not IsSwimming then return nil end
	local ok, swimming = pcall(IsSwimming)
	if not ok or (swimming ~= nil and readable(swimming) == nil) then return nil end
	return swimming and true or false
end

function Compat.IsShiftKeyDown()
	return IsShiftKeyDown and IsShiftKeyDown() and true or false
end

-- "Creature-0-4372-0-17-6-0000123456" -> 6. GameObject GUIDs carry their
-- object ID in the same field; players and pets give nil.
function Compat.GetNpcID(unit)
	local guid = UnitGUID and UnitGUID(unit or "npc")
	if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then return nil end
	local kind, _, _, _, _, id = strsplit("-", guid)
	if kind == "Creature" or kind == "Vehicle" or kind == "GameObject" then
		return tonumber(id)
	end
	return nil
end

-- Name of the flight master node the open taxi map is at.
function Compat.GetCurrentTaxiNode()
	if NumTaxiNodes and TaxiNodeGetType and TaxiNodeName then
		for i = 1, NumTaxiNodes() or 0 do
			if TaxiNodeGetType(i) == "CURRENT" then return TaxiNodeName(i) end
		end
	end
	return nil
end

-- Another addon installed and enabled: loaded, or loadable when it loads
-- after Polestar. C_AddOns.IsAddOnLoaded / DoesAddOnExist / GetAddOnInfo /
-- GetAddOnEnableState (AddOnsDocumentation.lua). GetAddOnInfo's loadable stays
-- true for an addon the AddOns list turned off for this character only, so
-- the enable state for the player decides too, as UI/Packs.lua reads it.
function Compat.AddOnPresent(name)
	local A = C_AddOns
	if not A then return false end
	if A.IsAddOnLoaded and A.IsAddOnLoaded(name) then return true end
	if not (A.DoesAddOnExist and A.GetAddOnInfo) or not A.DoesAddOnExist(name) then return false end
	if not select(4, A.GetAddOnInfo(name)) then return false end
	if A.GetAddOnEnableState then
		local ok, state = pcall(A.GetAddOnEnableState, name, readable(UnitGUID and UnitGUID("player")))
		if ok and state == 0 then return false end
	end
	return true
end

-- The trait configs that can hold the player's talents, most trusted first:
-- the active spec group's combat config, the one Forever's talent frame
-- shows (Blizzard_PlayerSpells Camelot, ClassTalentsFrameMixin:SetTab), then
-- C_ClassTalents.GetActiveConfigID, which that frame only starts from and
-- falls back past when it is nil (ClassTalentsFrameMixin:RefreshConfigID).
-- -> { configID, ... } (distinct; empty while the client has none), the
-- active spec group, that group's config, the active config (each nil when
-- the client gives none)
function Compat.TalentConfigs()
	local out, group, groupConfig, activeConfig = {}, nil, nil, nil
	local S = C_SpecializationInfo
	if S and S.GetActiveSpecGroup and S.GetCombatConfigIDForSpecGroup then
		local ok, g = pcall(S.GetActiveSpecGroup)
		g = ok and readable(g) or nil
		if type(g) == "number" then
			group = g
			local ok2, c = pcall(S.GetCombatConfigIDForSpecGroup, g)
			c = ok2 and readable(c) or nil
			if type(c) == "number" then groupConfig, out[1] = c, c end
		end
	end
	local CT = C_ClassTalents
	if CT and CT.GetActiveConfigID then
		local ok, c = pcall(CT.GetActiveConfigID)
		c = ok and readable(c) or nil
		if type(c) == "number" then
			activeConfig = c
			if c ~= groupConfig then out[#out + 1] = c end
		end
	end
	return out, group, groupConfig, activeConfig
end

---------------------------------------------------------------------------
-- Quests
---------------------------------------------------------------------------

function Compat.IsQuestCompleted(questID)
	if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then
		return C_QuestLog.IsQuestFlaggedCompleted(questID) and true or false
	end
	return false
end

function Compat.IsOnQuest(questID)
	if C_QuestLog and C_QuestLog.IsOnQuest then
		return C_QuestLog.IsOnQuest(questID) and true or false
	end
	return false
end

-- Whether questID is in the log and ready to hand in: the game's flag, and
-- no counted item or kill line short of its count. The flag alone has been
-- seen set with a line still at 0/1 (The Witch Doctor's Head with no
-- Zum'rah's Head, #3639), which counted it among the hand-ins waiting
-- elsewhere. Only those lines: their counts are the bag's and the kills';
-- other kinds the client reports oddly (a skill line, #1952; an event the
-- game ticks without a count), and there the flag stays the word. A quest
-- with no lines (talk to someone, deliver an item) has only the flag.
local COUNTED = { item = true, monster = true }
function Compat.IsQuestReadyForTurnIn(questID)
	if not (C_QuestLog and C_QuestLog.IsOnQuest and C_QuestLog.IsOnQuest(questID)) then return false end
	if not ((C_QuestLog.ReadyForTurnIn and C_QuestLog.ReadyForTurnIn(questID))
		or (C_QuestLog.IsComplete and C_QuestLog.IsComplete(questID))) then return false end
	local objs = Compat.GetQuestObjectives(questID)
	for i = 1, objs and #objs or 0 do
		local o = objs[i]
		if COUNTED[o.type] and not o.finished and o.numFulfilled < o.numRequired then return false end
	end
	return true
end

-- Whether questID is in the log and failed (an escort lost, a timer run out,
-- an event's NPC killed): C_QuestLog.IsFailed, which Forever's client answers
-- (the Recorder's `fail` events come from it). False without the API.
function Compat.IsQuestFailed(questID)
	local QL = C_QuestLog
	if not (QL and QL.IsFailed and QL.IsOnQuest and QL.IsOnQuest(questID)) then return false end
	return QL.IsFailed(questID) and true or false
end

-- The game's internal placeholder names (#2614; forge-guide's placeholder.rs,
-- the same list): "[DNT] Kill Credit", a bare "Credit", "PvP Tower Credit
-- Marker", Alterac Valley's "Trigger Ichman", "<UNUSED>". A player never reads
-- one: the data and the compiler give such objectives their own words, and a
-- quest-log line the game words with one reads as a line with no name yet.
local PLACEHOLDER_TAGS = { "[DNT]", "(DNT)", "[PH]", "(DND)", "<UNUSED>", "<TEST>", "Credit Marker", "Kill Credit" }
function Compat.Placeholder(name)
	if type(name) ~= "string" then return false end
	local s = name:match("^%s*(.-)%s*$")
	if s == "Credit" or s:sub(1, 8) == "Trigger " or s:sub(1, 8) == "DND FLAG" then return true end
	for i = 1, #PLACEHOLDER_TAGS do
		if s:find(PLACEHOLDER_TAGS[i], 1, true) then return true end
	end
	return false
end

-- A quest's lines, read once per moment (ns.Moment, Core/Init.lua: the same
-- number in the same frame means nothing Polestar knows of has changed, so
-- neither has the log): a step's view, an evaluation or the arrival poll asks
-- for the same quest once per goal on its line. The lines are read-only for
-- every caller (one table per quest per moment, no longer one per call).
local objMemo, objAt, objMoment = {}, nil, nil
-- Whether an objective line's text names a placeholder (ObjectiveLabel, then
-- Placeholder: some 15 string operations), kept per text: a line's text
-- changes only with its count. Started over past PLACEHOLDER_KEEP texts.
local placeholderOf, placeholderN, PLACEHOLDER_KEEP = {}, 0, 512
local function placeholderText(text)
	local hit = placeholderOf[text]
	if hit == nil then
		hit = Compat.Placeholder(Compat.ObjectiveLabel(text))
		if placeholderN >= PLACEHOLDER_KEEP then placeholderOf, placeholderN = {}, 0 end
		placeholderOf[text], placeholderN = hit, placeholderN + 1
	end
	return hit
end
function Compat.GetQuestObjectives(questID)
	if not (C_QuestLog and C_QuestLog.GetQuestObjectives) then return nil end
	local now, moment = GetTime and GetTime(), ns.Moment and ns.Moment()
	local memo = now ~= nil and moment ~= nil and questID ~= nil
	if memo then
		if now ~= objAt or moment ~= objMoment then
			for q in pairs(objMemo) do objMemo[q] = nil end
			objAt, objMoment = now, moment
		end
		local hit = objMemo[questID]
		if hit ~= nil then return hit or nil end
		objMemo[questID] = false
	end
	local raw = C_QuestLog.GetQuestObjectives(questID)
	if type(raw) ~= "table" or #raw == 0 then return nil end
	local out = {}
	for i = 1, #raw do
		local o = raw[i]
		local finished = o.finished and true or false
		local req = tonumber(o.numRequired) or 0
		local cur = tonumber(o.numFulfilled) or 0
		if req <= 0 then
			-- Event objectives report 0/0; finished is the truth.
			req, cur = 1, finished and 1 or 0
		elseif cur >= req and not finished then
			-- A skill objective ("Raise your alchemy skill to 20", Camping 101,
			-- #1952) counts past its 1 while unfinished; finished is the truth.
			cur = req - 1
		end
		local text = o.text or ""
		if placeholderText(text) then text = "" end
		out[i] = { text = text, type = o.type or "", finished = finished, numFulfilled = cur, numRequired = req }
	end
	if memo then objMemo[questID] = out end
	return out
end

-- A quest-log objective line's label: its text without the counts
-- ("Kobold Vermin slain: 3/10", "Linen Cloth: 2/6", on some clients "3/10
-- Kobold Vermin slain"), the name an objective is matched on (the guide's
-- objective goals, Engine; the quest tracker's lines). A line of counts alone
-- (" slain: 0/8", ": 0/1") has no name yet: "". The frFR client writes kill
-- lines "%s : %d/%d |4personnage tué:personnages tués;" (a grammar escape the
-- log resolves by the count; the space before the colon at times a no-break
-- one): the escape is not part of the name, the no-break space is a space.
-- keepSlain: the line's words to show, "Gnolls slain" kept whole (#5945).
function Compat.ObjectiveLabel(text, keepSlain)
	if type(text) ~= "string" then return "" end
	local s = text:gsub("|4[^|;]*;", ""):gsub("\194\160", " ")
	s = s:gsub("^%s*%d+%s*/%s*%d+%s+", ""):gsub("[%s:]+%d+%s*/%s*%d+%s*$", "")
	s = s:gsub("^%s+", ""):gsub("%s+$", "")
	if s == "slain" or s:match("^%d+%s*/%s*%d+$") then return "" end
	return keepSlain and s or (s:gsub("%s+slain$", ""))
end

function Compat.GetQuestTitle(questID)
	if C_QuestLog and C_QuestLog.GetTitleForQuestID then
		local t = C_QuestLog.GetTitleForQuestID(questID)
		if t and t ~= "" then return t end
	end
	return nil
end

-- The quests in the log, in log order (headers and hidden entries left out).
-- An optional set of quest IDs lets a reader interested in one quest use its
-- index without asking the client for every entry.
function Compat.GetLogQuests(only, out)
	if out then
		for i = #out, 1, -1 do out[i] = nil end
	else
		out = {}
	end
	local QL = C_QuestLog
	if not (QL and QL.GetNumQuestLogEntries and QL.GetInfo) then return out end
	if only then
		local quest = next(only)
		if not quest then return out end
		if QL.GetLogIndexForQuestID and not next(only, quest) then
			local i = readable(QL.GetLogIndexForQuestID(quest))
			if type(i) == "number" and i > 0 then
				local info = QL.GetInfo(i)
				if info and readable(info.questID) == quest then
					if not info.isHeader and not info.isHidden then out[1] = quest end
					return out
				end
			elseif QL.IsOnQuest and not Compat.IsOnQuest(quest) then
				return out
			end
		end
	end
	for i = 1, QL.GetNumQuestLogEntries() or 0 do
		local info = QL.GetInfo(i)
		local q = info and not info.isHeader and not info.isHidden and Compat.Readable(info.questID)
		if type(q) == "number" and q > 0 and (not only or only[q]) then out[#out + 1] = q end
	end
	return out
end

-- Whether a quest in the log runs its timer now: one with time allowed
-- (C_QuestLog.GetTimeAllowed, the quest log's clock; the old GetQuestTimers
-- where the client has it) that is neither ready to hand in nor failed.
-- Nil-safe on any client; no tables of its own (the client's GetInfo makes
-- one per entry). The walk over the log is kept until the quest log changes
-- (logTimer): a timer starts with an accept and stops with a hand-in, a
-- failure, its objectives done or an abandon, and the client says each of
-- those with QUEST_LOG_UPDATE; While-here's poll asks every 0.5 s and the
-- travel planner on every plan. The old timer list is read live.
local logTimer -- the walk's answer since the last quest-log change (nil: walk again)
local timedIds, timedN, timedValid, timedEvents = {}, 0, false, false -- quest IDs with GetTimeAllowed > 0 since the last quest-log change

local function scanTimed(QL, out)
	timedN = 0
	local complete = timedEvents
	local rawN = QL.GetNumQuestLogEntries()
	if isSecret(rawN) then complete = false end
	local n = readable(rawN)
	if type(n) == "number" then
		for i = 1, n do
			local rawInfo = QL.GetInfo(i)
			if isSecret(rawInfo) then
				complete = false
			elseif rawInfo then
				local rawHeader = rawInfo.isHeader
				if isSecret(rawHeader) then
					complete = false
				elseif not rawHeader then
					local rawQ = rawInfo.questID
					if isSecret(rawQ) then
						complete = false
					else
						local q = readable(rawQ)
						if type(q) == "number" and q > 0 then
							local ok, rawTotal, rawElapsed = pcall(QL.GetTimeAllowed, q)
							if ok then
								if isSecret(rawTotal) then
									complete = false
								else
									local total = readable(rawTotal)
									if type(total) == "number" and total > 0 then
										timedN = timedN + 1
										timedIds[timedN] = q
										if out and out[q] == nil then
											local elapsed = readable(rawElapsed)
											local left = total - (type(elapsed) == "number" and elapsed or 0)
											out[q] = left > 0 and left or 0
										end
									end
								end
							end
						end
					end
				end
			end
		end
	end
	timedValid = complete
end

function Compat.QuestTimerRunning()
	if GetQuestTimers and GetQuestTimers() then return true end
	if logTimer ~= nil then return logTimer end
	local QL = C_QuestLog
	if not (QL and QL.GetTimeAllowed and QL.GetNumQuestLogEntries and QL.GetInfo) then return false end
	if not timedValid then scanTimed(QL) end
	local running = false
	for i = 1, timedN do
		local q = timedIds[i]
		if not Compat.IsQuestReadyForTurnIn(q) and not (QL.IsFailed and readable(QL.IsFailed(q))) then
			running = true
			break
		end
	end
	if timedValid then logTimer = running end
	return running
end
if ns.RegisterEvent then
	local function logChanged() logTimer, timedValid = nil, false end
	local function unitLogChanged(_, unit)
		local u = readable(unit)
		if u == nil or u == "player" then logChanged() end
	end
	for _, event in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "PLAYER_ENTERING_WORLD" }) do
		if ns.RegisterEvent(event, logChanged) ~= false then timedEvents = true end
	end
	if ns.RegisterEvent("UNIT_QUEST_LOG_CHANGED", unitLogChanged, "player") ~= false then timedEvents = true end
end

-- The timers running in the quest log: out[questID] = seconds left, for each
-- quest whose clock runs and has not failed, whether or not its objectives
-- are done (the hand-in is timed too). The old GetQuestTimers (seconds left,
-- one per timer; GetQuestIndexForTimer names its log entry) where the client
-- has it, else C_QuestLog.GetTimeAllowed's total less its elapsed (Forever's
-- client: #1327). Which quests carry a timer is kept from the last quest-log
-- change (timedIds); their remaining seconds are still read live. Fills and
-- returns `out` (a new table when nil), wiped first. Nil-safe on any client.
function Compat.QuestTimers(out)
	out = out or {}
	for q in pairs(out) do out[q] = nil end
	local QL = C_QuestLog
	if not (QL and QL.GetNumQuestLogEntries and QL.GetInfo) then return out end
	if GetQuestTimers and GetQuestIndexForTimer then
		for i = 1, select("#", GetQuestTimers()) do
			local left = readable(select(i, GetQuestTimers()))
			local index = readable(GetQuestIndexForTimer(i))
			local info = type(index) == "number" and readable(QL.GetInfo(index))
			local q = info and readable(info.questID)
			if type(q) == "number" and q > 0 and type(left) == "number" then out[q] = left > 0 and left or 0 end
		end
	end
	if QL.GetTimeAllowed then
		if not timedValid then
			scanTimed(QL, out)
		else
			for i = 1, timedN do
				local q = timedIds[i]
				if out[q] == nil then
					local ok, total, elapsed = pcall(QL.GetTimeAllowed, q)
					total = ok and readable(total) or nil
					if type(total) == "number" and total > 0 then
						elapsed = readable(elapsed)
						local left = total - (type(elapsed) == "number" and elapsed or 0)
						out[q] = left > 0 and left or 0
					end
				end
			end
		end
	end
	if QL.IsFailed then
		for q in pairs(out) do
			if readable(QL.IsFailed(q)) then out[q] = nil end
		end
	end
	return out
end

-- How many quests the log holds: the client's word, else Forever's 40
-- (QuestLogConstsMainlineCamelot.MAXIMUM_NUM_QUESTS_LOG_CAN_ACCEPT).
function Compat.GetLogCap()
	local QL = C_QuestLog
	local n = QL and QL.GetMaxNumQuestsCanAccept and tonumber(QL.GetMaxNumQuestsCanAccept())
	return n and n > 0 and n or 40
end

-- Ask to abandon a quest the way the quest log's own button does: select it,
-- mark it for abandoning, and show the game's confirmation, whose Accept
-- abandons it. False when the client offers no way, and with the gamepad
-- interface, whose focus owns the game's dialogs (abandon from the quest log
-- there).
function Compat.AskAbandonQuest(questID)
	local QL, show = C_QuestLog, StaticPopup_Show
	if ns.GamepadUI() or not (QL and QL.SetSelectedQuest and QL.SetAbandonQuest and show) then return false end
	QL.SetSelectedQuest(questID)
	QL.SetAbandonQuest()
	show("ABANDON_QUEST", Compat.GetQuestTitle(questID) or "")
	return true
end

-- Abandon questID directly on an explicit player click from the quest-log
-- tidy list (UI/QuestRoom.lua, #5077). False when the client offers no way or
-- the quest is not in the log.
function Compat.AbandonQuest(questID)
	local QL = C_QuestLog
	if not (questID and Compat.IsOnQuest(questID) and QL and QL.SetSelectedQuest and QL.SetAbandonQuest and QL.AbandonQuest) then return false end
	QL.SetSelectedQuest(questID)
	QL.SetAbandonQuest()
	QL.AbandonQuest()
	return true
end

-- Share a quest with the party, as the quest log's Share button does. False
-- when the client offers no way or says it cannot be shared.
function Compat.ShareQuest(questID)
	local QL = C_QuestLog
	if not (QL and QL.SetSelectedQuest and QuestLogPushQuest) then return false end
	if QL.IsPushableQuest and not QL.IsPushableQuest(questID) then return false end
	QL.SetSelectedQuest(questID)
	QuestLogPushQuest()
	return true
end

-- Quests the open NPC window offers, as a list of quest IDs, or nil when the
-- client cannot say. source: "gossip" (C_GossipInfo.GetAvailableQuests, as
-- GossipFrameShared.lua reads it), "greeting" (GetNumAvailableQuests /
-- GetAvailableQuestInfo's 5th return, as QuestFrame.lua's greeting panel
-- does) or "detail" (GetQuestID of the quest being offered).
function Compat.GetOfferedQuests(source)
	local out = {}
	if source == "gossip" then
		local G = C_GossipInfo
		if not (G and G.GetAvailableQuests) then return nil end
		local list = G.GetAvailableQuests() or {}
		for i = 1, #list do
			local q = list[i].questID
			if q then out[#out + 1] = q end
		end
	elseif source == "greeting" then
		if not (GetNumAvailableQuests and GetAvailableQuestInfo) then return nil end
		for i = 1, GetNumAvailableQuests() or 0 do
			local q = select(5, GetAvailableQuestInfo(i))
			if q then out[#out + 1] = q end
		end
	elseif source == "detail" then
		local q = GetQuestID and GetQuestID()
		if not q or q == 0 then return nil end
		out[1] = q
	else
		return nil
	end
	return out
end

-- Quests the open gossip or greeting window lists as active (in the log, or
-- just accepted: the window refreshes a moment before the quest log does), as
-- a list of quest IDs, or nil when the client cannot say. source: "gossip"
-- (C_GossipInfo.GetActiveQuests) or "greeting" (GetNumActiveQuests /
-- GetActiveQuestID, as QuestFrame.lua's greeting panel reads them).
function Compat.GetActiveQuests(source)
	local out = {}
	if source == "gossip" then
		local G = C_GossipInfo
		if not (G and G.GetActiveQuests) then return nil end
		local list = G.GetActiveQuests() or {}
		for i = 1, #list do
			local q = list[i].questID
			if q then out[#out + 1] = q end
		end
	elseif source == "greeting" then
		if not (GetNumActiveQuests and GetActiveQuestID) then return nil end
		for i = 1, GetNumActiveQuests() or 0 do
			local q = GetActiveQuestID(i)
			if q then out[#out + 1] = q end
		end
	else
		return nil
	end
	return out
end

-- Whether the open gossip window has an option that is no service: neither
-- the goods (VendorGossipIcon, fileID 132060), training (TrainerGossipIcon,
-- 132058), the inn's bind (BinderGossipIcon, 132052) nor the flight map
-- (TaxiGossipIcon, 132057), told by the option's icon, never its text. Such
-- a chat option can lead to a quest the window's list leaves out: Sovik
-- gives Chief Engineer Scooty only from his (#1762). False when the client
-- cannot say.
local SERVICE_ICONS = { [132060] = true, [132058] = true, [132052] = true, [132057] = true }
function Compat.GossipHasChat()
	local G = C_GossipInfo
	if not (G and G.GetOptions) then return false end
	for _, o in ipairs(G.GetOptions() or {}) do
		if not SERVICE_ICONS[o.overrideIconID or o.icon] then return true end
	end
	return false
end

-- Classic grey level (no XP from quests at or below it), used when the
-- client gives no trivial range.
local function greyLevel(level)
	if level <= 5 then return 0 end
	if level <= 39 then return level - 5 - math.floor(level / 10) end
	if level <= 59 then return level - 1 - math.floor(level / 5) end
	return level - 9
end

-- Whether a quest of level qlvl is grey (trivial) for a character of the
-- given level. Forever's nameplates use C_QuestLog.GetTrivialRange() the
-- same way: trivial when more than that many levels below.
function Compat.IsQuestTrivial(qlvl, level)
	if not (qlvl and level) then return false end
	if C_QuestLog and C_QuestLog.GetTrivialRange then
		local range = C_QuestLog.GetTrivialRange()
		if type(range) == "number" then return level - qlvl > range end
	end
	return qlvl <= greyLevel(level)
end

-- A quest's level as the game shows it (the "[12]" before its title in the
-- log: C_QuestLog.GetQuestDifficultyLevel), or nil when the client can't say.
function Compat.GetQuestLevel(questID)
	local QL = C_QuestLog
	local level = QL and QL.GetQuestDifficultyLevel and Compat.Readable(QL.GetQuestDifficultyLevel(questID))
	return type(level) == "number" and level > 0 and level or nil
end

-- The count of each item in one container (bag id), read through
-- C_Container; an empty table where the client has no such container or API.
local function containerCounts(bag, into)
	local C = C_Container
	if not (C and C.GetContainerNumSlots and (C.GetContainerItemID or C.GetContainerItemInfo)) then return into end
	local ok, slots = pcall(C.GetContainerNumSlots, bag)
	if not ok or type(slots) ~= "number" then return into end
	for slot = 1, slots do
		local info = C.GetContainerItemInfo and C.GetContainerItemInfo(bag, slot)
		local id = type(info) == "table" and info.itemID or (C.GetContainerItemID and C.GetContainerItemID(bag, slot))
		if type(id) == "number" then
			local n = type(info) == "table" and tonumber(info.stackCount) or 1
			into[id] = (into[id] or 0) + n
		end
	end
	return into
end

-- Recognize the client's own loot receipts, including stack counts.
local personalLootPatterns
function Compat.PersonalLoot(message)
	message = readable(message)
	if type(message) ~= "string" then return nil end
	if not personalLootPatterns then
		personalLootPatterns = {}
		for _, key in ipairs({ "LOOT_ITEM_SELF_MULTIPLE", "LOOT_ITEM_SELF" }) do
			local fmt = _G[key]
			if type(fmt) == "string" then
				local linkAt, countAt = fmt:find("%%[%d$]*s"), fmt:find("%%[%d$]*d")
				if linkAt then
					local pattern = fmt:gsub("%%(%d+)%$([sd])", "%%%2"):gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
					pattern = pattern:gsub("%%%%s", "(.-)", 1):gsub("%%%%d", "(%%d+)", 1)
					personalLootPatterns[#personalLootPatterns + 1] = {
						pattern = "^" .. pattern .. "$", countFirst = countAt and countAt < linkAt,
					}
				end
			end
		end
	end
	for _, p in ipairs(personalLootPatterns) do
		local first, second = message:match(p.pattern)
		local link, count = first, second
		if p.countFirst then link, count = second, first end
		local item = link and tonumber(link:match("|Hitem:(%d+)"))
		if item then return item, link, tonumber(count) or 1 end
	end
	return nil
end

-- The keyring's items (KEYRING_CONTAINER, bag -2): quest keys go there on
-- their own when looted (the Durnholde jailors' keys, #2512). Read once per
-- moment (ns.Moment, as GetQuestObjectives).
local KEYRING = KEYRING_CONTAINER or -2
local keyring, keyringAt, keyringMoment, bagScratch = {}, nil, nil, {}
local function keyringCounts()
	local now, moment = GetTime and GetTime(), ns.Moment and ns.Moment()
	if now == nil or moment == nil or now ~= keyringAt or moment ~= keyringMoment then
		for id in pairs(keyring) do keyring[id] = nil end
		containerCounts(KEYRING, keyring)
		keyringAt, keyringMoment = now, moment
	end
	return keyring
end

-- includeBank: the bank's too (a key left there still counts as owned).
-- An item on the keyring counts as in the bags: clients differ on whether
-- GetItemCount counts the keyring, so when the keyring holds the item, the
-- bags' own slots are read too and the keyring's count is added only when
-- GetItemCount left it out (never counted twice).
local function itemCount(itemID, includeBank)
	local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
	if not fn then return 0 end
	local n = fn(itemID, includeBank and true or nil) or 0
	local keys = keyringCounts()[itemID]
	if not keys then return n end
	local bags = bagScratch
	for id in pairs(bags) do bags[id] = nil end
	for bag = 0, NUM_BAG_SLOTS or 4 do containerCounts(bag, bags) end
	local inBags = includeBank and (fn(itemID) or 0) or n
	if inBags >= (bags[itemID] or 0) + keys then return n end
	return n + keys
end

-- What Polestar has read of the bags: each item's count (in the bags; with
-- the bank) and whether it is worn, as first read, or as Compat.ItemsChanged
-- last found it. Whatever Polestar worked out from the bags stands on these
-- answers alone, so a bag change that leaves every one of them as it was
-- changes none of it (the Engine weighs the guide again only after a change
-- that does: a looted item no step asks about costs no evaluation).
local seenBags, seenBank, seenWorn = {}, {}, {}
local UNSAID = {} -- a worn state the client would not give

function Compat.GetItemCount(itemID, includeBank)
	local n = itemCount(itemID, includeBank)
	local seen = includeBank and seenBank or seenBags
	if itemID ~= nil and seen[itemID] == nil then seen[itemID] = n end
	return n
end

-- Whether any answer read so far (above) reads differently now; each one is
-- kept as it reads now. Asked once for each bag change (BAG_UPDATE_DELAYED).
function Compat.ItemsChanged()
	local changed = false
	for id, n in pairs(seenBags) do
		local now = itemCount(id)
		if now ~= n then seenBags[id], changed = now, true end
	end
	for id, n in pairs(seenBank) do
		local now = itemCount(id, true)
		if now ~= n then seenBank[id], changed = now, true end
	end
	for id, worn in pairs(seenWorn) do
		local now = Compat.IsItemEquipped(id)
		if now == nil then now = UNSAID end
		if now ~= worn then seenWorn[id], changed = now, true end
	end
	return changed
end

-- Whether an item does something when used (it has a spell): Tharnariun's
-- Hope, a quest's trap. True where the client cannot tell.
function Compat.ItemUsable(itemID)
	local fn = (C_Item and C_Item.GetItemSpell) or GetItemSpell
	if not fn then return true end
	return fn(itemID) ~= nil
end

-- The spell an item casts when used (the Filled Cleansing Bowl's summon),
-- matched against UNIT_SPELLCAST_SUCCEEDED; nil where the client cannot tell.
function Compat.GetItemSpellID(itemID)
	local fn = (C_Item and C_Item.GetItemSpell) or GetItemSpell
	if not fn then return nil end
	local _, spell = fn(itemID)
	return readable(spell)
end

-- The client's quality for an item (0 poor .. 7 heirloom), or nil while the
-- item is not cached.
function Compat.GetItemQuality(itemID)
	if type(itemID) ~= "number" then return nil end
	local byId = C_Item and C_Item.GetItemQualityByID
	if byId then
		local ok, q = pcall(byId, itemID)
		if ok and type(q) == "number" then return q end
	end
	local info = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	if info then
		local ok, _, _, q = pcall(info, itemID)
		if ok and type(q) == "number" then return q end
	end
	return nil
end

-- The colour the game's tooltip gives an item's name (r, g, b), or nil where
-- the client has no C_TooltipInfo or the item is not loaded yet: its first
-- line is then the red "Retrieving item information". Kept for the session.
local itemTipColors = {}
function Compat.ItemTipColor(itemID)
	if type(itemID) ~= "number" then return nil end
	local known = itemTipColors[itemID]
	if known then return known[1], known[2], known[3] end
	local get = C_TooltipInfo and C_TooltipInfo.GetItemByID
	if not get then return nil end
	local ok, data = pcall(get, itemID)
	local line = ok and type(data) == "table" and type(data.lines) == "table" and data.lines[1]
	if type(line) ~= "table" then return nil end
	local text, c = line.leftText, line.leftColor
	if type(text) ~= "string" or isSecret(text) or text == "" or text == RETRIEVING_ITEM_INFO then return nil end
	if type(c) ~= "table" or type(c.r) ~= "number" or isSecret(c.r) then return nil end
	itemTipColors[itemID] = { c.r, c.g, c.b }
	return c.r, c.g, c.b
end

-- The client's colour for an item quality as "ffrrggbb" (|c escapes), or nil.
function Compat.ItemQualityHex(quality)
	local colors = type(quality) == "number" and ITEM_QUALITY_COLORS
	local c = type(colors) == "table" and colors[quality]
	if type(c) ~= "table" or type(c.r) ~= "number" then return nil end
	return string.format("ff%02x%02x%02x", math.floor(c.r * 255 + 0.5), math.floor(c.g * 255 + 0.5), math.floor(c.b * 255 + 0.5))
end

-- An item's icon (file id or path) from its id; the client knows it without
-- the item being cached. nil when unknown.
function Compat.ItemIcon(itemID)
	local fn = type(itemID) == "number" and ((C_Item and C_Item.GetItemIconByID) or GetItemIcon)
	if not fn then return nil end
	local ok, icon = pcall(fn, itemID)
	if ok and icon and not isSecret(icon) then return icon end
	return nil
end

-- A spell's icon from its id (or, for a spell the player knows, its name: a profession's), or nil.
function Compat.SpellIcon(spellID)
	local fn = (type(spellID) == "number" or (type(spellID) == "string" and spellID ~= "")) and ((C_Spell and C_Spell.GetSpellTexture) or GetSpellTexture)
	if not fn then return nil end
	local ok, icon = pcall(fn, spellID)
	if ok and icon and not isSecret(icon) then return icon end
	return nil
end

-- A spell's name in the client's language from its id, or nil when the client does not know it.
function Compat.SpellName(spellID)
	if type(spellID) ~= "number" then return nil end
	local fn = (C_Spell and C_Spell.GetSpellName) or (GetSpellInfo and function(id) return (GetSpellInfo(id)) end)
	if not fn then return nil end
	local ok, name = pcall(fn, spellID)
	if ok and type(name) == "string" and name ~= "" and not isSecret(name) then return name end
	return nil
end

-- An item's link ("|cff...|Hitem:...|h[Name]|h|r"), or nil while the item
-- is not cached (C_Item.GetItemInfo answers only from the cache).
function Compat.ItemLink(itemID)
	local fn = type(itemID) == "number" and ((C_Item and C_Item.GetItemInfo) or GetItemInfo)
	if not fn then return nil end
	local ok, _, link = pcall(fn, itemID)
	if ok and type(link) == "string" and not isSecret(link) then return link end
	return nil
end

-- An item's class, subclass and equip slot ("INVTYPE_BODY"; "" when it is
-- not worn) (C_Item.GetItemInfoInstant: the client knows them without the
-- item being cached), or nil when it does not know the item.
function Compat.ItemKind(itemID)
	local fn = type(itemID) == "number" and C_Item and C_Item.GetItemInfoInstant
	if not fn then return nil end
	local ok, id, _, _, equipLoc, _, classID, subclassID = pcall(fn, itemID)
	if not (ok and id) then return nil end
	if type(equipLoc) ~= "string" or isSecret(equipLoc) then equipLoc = "" end
	return classID, subclassID, equipLoc
end

-- An item's level (C_Item.GetItemInfo's itemLevel) from its id or link, or
-- nil while the item is not cached.
function Compat.ItemLevel(item)
	local fn = (type(item) == "number" or type(item) == "string") and ((C_Item and C_Item.GetItemInfo) or GetItemInfo)
	if not fn then return nil end
	local ok, name, _, _, level = pcall(fn, item)
	if not (ok and name and type(level) == "number" and not isSecret(level)) then return nil end
	return level
end

-- How an item binds (C_Item.GetItemInfo's bindType: 0 not at all, 1 when
-- picked up, 2 when equipped, 3 when used, 4 as a quest item), or nil while
-- the item is not cached (RequestItem asks for it).
function Compat.ItemBinding(itemID)
	local fn = type(itemID) == "number" and ((C_Item and C_Item.GetItemInfo) or GetItemInfo)
	if not fn then return nil end
	local ok, name, _, _, _, _, _, _, _, _, _, _, _, _, bind = pcall(fn, itemID)
	if not (ok and name) then return nil end
	return tonumber(bind) or 0
end

-- true when the item is in the client's cache; otherwise asks the server for
-- it (GET_ITEM_INFO_RECEIVED fires with the item ID when it arrives) and
-- returns false.
function Compat.RequestItem(itemID)
	if type(itemID) ~= "number" or not C_Item then return false end
	local cached = C_Item.IsItemDataCachedByID
	if cached then
		local ok, yes = pcall(cached, itemID)
		if ok and yes == true then return true end
	end
	if C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, itemID) end
	return false
end

-- An item's name from its id in the client's language, or nil while the item
-- is not cached (RequestItem asks for it).
function Compat.GetItemName(itemID)
	local fn = type(itemID) == "number" and C_Item and C_Item.GetItemNameByID
	if not fn then return nil end
	local ok, name = pcall(fn, itemID)
	if ok and type(name) == "string" and not isSecret(name) and name ~= "" then return name end
	return nil
end

-- Asks the server for a quest's data (QUEST_DATA_LOAD_RESULT fires with the
-- quest ID when it arrives); GetQuestTitle answers for it from then on.
function Compat.RequestQuest(questID)
	local fn = type(questID) == "number" and C_QuestLog and C_QuestLog.RequestLoadQuestByID
	if fn then pcall(fn, questID) end
end

-- A spell's chat link, or nil.
function Compat.SpellLink(spellID)
	local fn = type(spellID) == "number" and ((C_Spell and C_Spell.GetSpellLink) or GetSpellLink)
	if not fn then return nil end
	local ok, link = pcall(fn, spellID)
	if ok and type(link) == "string" and not isSecret(link) then return link end
	return nil
end

-- The spell twin of RequestItem: true when cached, else asks for it
-- (SPELL_DATA_LOAD_RESULT fires with the spell ID) and returns false.
function Compat.RequestSpell(spellID)
	if type(spellID) ~= "number" or not C_Spell then return false end
	local cached = C_Spell.IsSpellDataCached
	if cached then
		local ok, yes = pcall(cached, spellID)
		if ok and yes == true then return true end
	end
	if C_Spell.RequestLoadSpellData then pcall(C_Spell.RequestLoadSpellData, spellID) end
	return false
end

-- Whether the client has a creature in its cache, which PlayerModel's
-- SetCreature draws from (an uncached one draws nothing): true when the
-- tooltip of its unit link names it; false otherwise, and asking for that
-- tooltip has the client ask the server (no event follows the answer: ask
-- again later). nil when the client cannot tell (no C_TooltipInfo). Kept
-- for the session once true.
local creaturesCached = {}
function Compat.CreatureCached(npcID)
	if type(npcID) ~= "number" then return false end
	if creaturesCached[npcID] then return true end
	local get = C_TooltipInfo and C_TooltipInfo.GetHyperlink
	if not get then return nil end
	local ok, data = pcall(get, ("unit:Creature-0-0-0-0-%d-0000000000"):format(npcID))
	local line = ok and type(data) == "table" and type(data.lines) == "table" and data.lines[1]
	local text = type(line) == "table" and line.leftText
	if type(text) ~= "string" or isSecret(text) or text == "" or text == UNKNOWNOBJECT or text == RETRIEVING_DATA then return false end
	creaturesCached[npcID] = true
	return true
end

---------------------------------------------------------------------------
-- Maps and world coordinates
---------------------------------------------------------------------------

function Compat.GetMapName(uiMapID)
	if not (uiMapID and C_Map and C_Map.GetMapInfo) then return nil end
	local info = C_Map.GetMapInfo(uiMapID)
	return info and info.name or nil
end

-- An AreaTable area's name in the client's language (C_Map.GetAreaInfo),
-- as GetZoneText, GetSubZoneText and GetBindLocation name it there; nil
-- without the API, for an unknown area or while the value is secret.
function Compat.GetAreaName(areaID)
	if type(areaID) ~= "number" or not (C_Map and C_Map.GetAreaInfo) then return nil end
	local ok, name = pcall(C_Map.GetAreaInfo, areaID)
	if not ok or isSecret(name) or type(name) ~= "string" or name == "" then return nil end
	return name
end

-- A map's name to show: the client's, else the Codex zone's; nil when
-- neither knows the map. Asks ns.Compat, so a stand-in Compat answers too.
function Compat.MapName(uiMapID)
	if not uiMapID then return nil end
	local C = ns.Compat
	local ok, name = pcall(C.GetMapName, uiMapID)
	if ok and type(name) == "string" and not isSecret(name) and name ~= "" then return name end
	local X = ns.Codex
	local z = X and X.IsLoaded and X.IsLoaded() and X.Zone and X.Zone(uiMapID)
	return z and z.name or nil
end

-- Opening the world map at a map: C_Map.OpenWorldMap, the client's own
-- opener, when it has one. The global OpenWorldMap called from addon code
-- leaves the map frame tainted, so every later open in combat is blocked and
-- the quest pins are lost until a reload (Shortest Path Forever 1.8.0, #92;
-- docs/NAV_QA.md C3); it is only the
-- fallback on a client without C_Map.OpenWorldMap. Never in combat, and
-- never with the gamepad interface (ns.GamepadUI): the map opened from
-- addon code joins the gamepad's focus in Polestar's name, and its close
-- is blocked. The button that would open it is not shown then.
--   Compat.CanOpenWorldMap() -> bool ; Compat.OpenWorldMap(uiMapID) -> opened
local function worldMapOpener()
	if ns.GamepadUI() then return nil end
	if C_Map and C_Map.OpenWorldMap then return C_Map.OpenWorldMap end
	return OpenWorldMap
end

function Compat.CanOpenWorldMap()
	return worldMapOpener() ~= nil
end

function Compat.OpenWorldMap(uiMapID)
	local open = worldMapOpener()
	if not open or Compat.InCombat() then return false end
	return pcall(open, uiMapID) and true or false
end

-- Opening the quest log at a quest, without tainting the map: the quest
-- selected (C_QuestLog.SetSelectedQuest) and the world map opened through the
-- client's C opener (C_Map.OpenWorldMap) at the zone the game shows the quest
-- on (GetQuestUiMapID), else the player's own; the quest's details are the
-- player's click on it in the log. Never the client's Lua openers
-- (QuestMapFrame_OpenToQuestDetails, OpenQuestLog, the global OpenWorldMap):
-- called from addon code they write the quest's page into the map's tables
-- in Polestar's name, and while that page stays open every quest pin the map
-- lays out in combat is blocked (#2924: 62 blocked SetPassThroughButtons
-- calls). So there is no fallback on a client without C_Map.OpenWorldMap.
-- Never in combat, never with the gamepad interface (as Compat.OpenWorldMap).
-- Callers check the quest is in the log (Compat.IsOnQuest).
--   Compat.CanOpenQuestLog() -> bool ; Compat.OpenQuestLog(questID) -> opened
local function questLogOpener()
	if ns.GamepadUI() then return nil end
	local QL = C_QuestLog
	if not (C_Map and C_Map.OpenWorldMap and QL and QL.SetSelectedQuest) then return nil end
	return C_Map.OpenWorldMap
end

function Compat.CanOpenQuestLog()
	return questLogOpener() ~= nil
end

function Compat.OpenQuestLog(questID)
	local open = questLogOpener()
	if not open or type(questID) ~= "number" or Compat.InCombat() then return false end
	local map = type(GetQuestUiMapID) == "function" and Compat.Readable(GetQuestUiMapID(questID)) or nil
	if type(map) ~= "number" or map <= 0 then map = nil end
	pcall(C_QuestLog.SetSelectedQuest, questID)
	return pcall(open, map) and true or false
end

-- The continent-type uiMap (Enum.UIMapType.Continent = 2) a map belongs to,
-- found through C_Map.GetMapInfo's parentMapID chain; nil when unknown.
-- Works for maps with no world bounds (no registered Era frame).
local CONTINENT_TYPE = 2
local continentCache = {}
function Compat.GetContinentMap(uiMapID)
	if not (uiMapID and C_Map and C_Map.GetMapInfo) then return nil end
	local cached = continentCache[uiMapID]
	if cached ~= nil then return cached or nil end
	local result = false
	local map = uiMapID
	for _ = 1, 12 do
		local info = C_Map.GetMapInfo(map)
		if not info then break end
		if info.mapType == CONTINENT_TYPE then
			result = info.mapID or map
			break
		end
		if not info.parentMapID or info.parentMapID == 0 or info.parentMapID == map then break end
		map = info.parentMapID
	end
	continentCache[uiMapID] = result
	return result or nil
end

-- Whether a map is a continent or wider (Enum.UIMapType Continent = 2, World = 1, Cosmic = 0): the views where
-- dense layers (rare and treasure pins, spawn markers) stay off. False for a zone or narrower, and when the client
-- does not say.
local ZONE_MAP_TYPE = 3
function Compat.IsWideMap(uiMapID)
	local info = uiMapID and C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(uiMapID)
	local mapType = info and info.mapType
	return type(mapType) == "number" and mapType < ZONE_MAP_TYPE
end

-- A unit's position on its best map (map, x and y in 0-100); nil where the
-- client does not say or keeps the map or the position secret (#2533: the
-- percent was worked out on a secret value, which the client blocks and logs
-- as Polestar's taint).
local function mapPosition(unit)
	if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return nil end
	local map = readable(C_Map.GetBestMapForUnit(unit))
	if not map then return nil end
	local pos = C_Map.GetPlayerMapPosition(map, unit)
	if isSecret(pos) then return nil end
	local x, y = xyOf(pos)
	x, y = readable(x), readable(y)
	if type(x) ~= "number" or type(y) ~= "number" or (x == 0 and y == 0) then return nil end
	return map, x * 100, y * 100
end

function Compat.GetPlayerMapPosition()
	return mapPosition("player")
end

-- Where a party unit stands on its best map, as GetPlayerMapPosition gives
-- it (map, x and y in 0-100); nil where the client does not say (an
-- instance, a member out of the world, a client without party positions).
function Compat.GetUnitMapPosition(unit)
	return mapPosition(unit)
end

-- The zone (Enum.UIMapType.Zone = 3) a unit is in: its best map, climbed
-- through the parentMapID chain past caves, towns and other micro maps; nil
-- when the client does not say (an instance, no C_Map).
local ZONE_TYPE = 3
function Compat.GetUnitZone(unit)
	local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit(unit)
	if not map then return nil end
	for _ = 1, 12 do
		local info = C_Map.GetMapInfo and C_Map.GetMapInfo(map)
		if not info or (info.mapType or ZONE_TYPE) <= ZONE_TYPE or not info.parentMapID or info.parentMapID == 0 then break end
		map = info.parentMapID
	end
	return map
end

-- Where the player stands, as guide lines ready to paste into a step: the
-- map (`zone map <uiMapID>`) and a goal there (`goto x,y live`, two decimals
-- like the compiler writes), then `x,y live` for the hint; nil where the
-- game gives no position. The client reports live-frame coordinates, and
-- typed coordinates are read in the Era frame unless marked, so the goal
-- modifier `live` goes with them (Forever moved some zones). /polestar where
-- and the report window's right spot (UI/Report.lua).
-- Not in the Compat table: it reads ns.Compat at the call, so a test's fake
-- Compat gives it the position.
function ns.WhereLines()
	local C = ns.Compat
	local map, x, y
	if C and C.GetPlayerMapPosition then map, x, y = C.GetPlayerMapPosition() end
	if not (map and x and y) then return nil end
	local xy = ("%.2f,%.2f live"):format(x, y)
	return { ("zone map %d"):format(map), "goto " .. xy }, xy
end

local function liveToWorld(map, x, y)
	if not (C_Map and C_Map.GetWorldPosFromMapPos) then return nil end
	local c, pos = C_Map.GetWorldPosFromMapPos(map, vec(x / 100, y / 100))
	if isSecret(c) or isSecret(pos) then return nil end
	local wx, wy = xyOf(pos)
	wx, wy = readable(wx), readable(wy)
	if not c or type(wx) ~= "number" or type(wy) ~= "number" then return nil end
	return c, wx, wy
end

-- Live bounds per map from corner world positions, computed once per map
-- (reset if C_Map.GetWorldPosFromMapPos is replaced in tests). A third corner
-- confirms axis-aligned linearity; non-linear, rotated or unmapped maps cache
-- false and fall back to liveToWorld.
local liveBounds, liveBoundsFn = {}, nil
local function boundsOf(map)
	local fn = C_Map and C_Map.GetWorldPosFromMapPos
	if fn ~= liveBoundsFn then
		liveBounds = {}
		liveBoundsFn = fn
	end
	local b = liveBounds[map]
	if b == nil then
		b = false
		local c1, top, left = liveToWorld(map, 0, 0)
		local c2, bottom, right = liveToWorld(map, 100, 100)
		if c1 and c1 == c2 and top ~= bottom and left ~= right then
			local c3, top2, right2 = liveToWorld(map, 100, 0)
			local c4, midX, midY = liveToWorld(map, 50, 50)
			if c3 == c1 and c4 == c1
				and math.abs(top2 - top) < 0.05 and math.abs(right2 - right) < 0.05
				and math.abs(midX - (top + bottom) * 0.5) < 0.05
				and math.abs(midY - (left + right) * 0.5) < 0.05 then
				b = { c = c1, top = top, bottom = bottom, left = left, right = right }
			end
		end
		liveBounds[map] = b
	end
	return b or nil
end

function Compat.MapToWorld(uiMapID, x, y, frame)
	if not (uiMapID and x and y) then return nil end
	if frame == "e" then
		local b = ns.MapFrames.era[uiMapID]
		if not b then return nil end
		return b.c, b.top + (b.bottom - b.top) * y / 100, b.left + (b.right - b.left) * x / 100
	end
	local b = boundsOf(uiMapID)
	if b then
		return b.c, b.top + (b.bottom - b.top) * y / 100, b.left + (b.right - b.left) * x / 100
	end
	return liveToWorld(uiMapID, x, y)
end

-- Outdoors with a readable UnitPosition matching the current map's continent
-- (verified once per continent against C_Map), GetPlayerWorldPosition returns
-- directly with zero Vector2D allocations. Indoors, in instances, when secret,
-- or when a test replaces Compat/C_Map position readers, it falls back to C_Map.
local spotVerified, spotUnitFn, spotMapPosFn = {}, nil, nil
local defaultMapPos = Compat.GetPlayerMapPosition
local defaultMapToWorld = Compat.MapToWorld

function Compat.GetPlayerWorldPosition()
	if Compat.GetPlayerMapPosition == defaultMapPos and Compat.MapToWorld == defaultMapToWorld
		and not Compat.IsInInstance() and Compat.IsIndoors() == false then
		local wx, wy, instance = Compat.PlayerSpot()
		if wx then
			local map = C_Map and C_Map.GetBestMapForUnit and readable(C_Map.GetBestMapForUnit("player"))
			if map then
				local b = boundsOf(map)
				if b and b.c == instance then
					local mapPosFn = C_Map.GetPlayerMapPosition
					if UnitPosition ~= spotUnitFn or mapPosFn ~= spotMapPosFn then
						spotVerified = {}
						spotUnitFn, spotMapPosFn = UnitPosition, mapPosFn
					end
					local ok = spotVerified[instance]
					if ok == true then
						return instance, wx, wy
					end
					if ok == nil then
						local pm, px, py = defaultMapPos()
						if pm then
							local mc, mwx, mwy = defaultMapToWorld(pm, px, py)
							if mc == instance and math.abs(wx - mwx) <= 5 and math.abs(wy - mwy) <= 5 then
								spotVerified[instance] = true
								return instance, wx, wy
							end
							spotVerified[instance] = false
							return mc, mwx, mwy
						end
						return nil
					end
				end
			end
		end
	end
	local map, x, y = Compat.GetPlayerMapPosition()
	if not map then return nil end
	return Compat.MapToWorld(map, x, y)
end

function Compat.WorldToMap(continentID, wx, wy, uiMapID)
	if not (continentID and wx and wy and uiMapID) then return nil end
	if C_Map and C_Map.GetMapPosFromWorldPos then
		local map, pos = C_Map.GetMapPosFromWorldPos(continentID, vec(wx, wy), uiMapID)
		local x, y = xyOf(pos)
		if map == uiMapID and x then return x * 100, y * 100 end
	end
	local b = boundsOf(uiMapID)
	if not b or b.c ~= continentID then return nil end
	return (wy - b.left) / (b.right - b.left) * 100, (wx - b.top) / (b.bottom - b.top) * 100
end

---------------------------------------------------------------------------
-- Professions, spells, reputation, exploration, achievements
--
-- Each returns nil when the client cannot answer. Compat.Supports(feature)
-- tells "this client lacks the API" apart from "no data yet", so the Engine
-- can fall back to a manual check-off instead of a goal that never finishes.
---------------------------------------------------------------------------

-- Classic profession skill lines (SkillLine.db2), so a guide's skill name
-- works on any client locale and on collapsed skill headers. Riding (762) is
-- Forever's single riding skill.
local SKILL_LINES = {
	alchemy = 171, blacksmithing = 164, enchanting = 333, engineering = 202,
	herbalism = 182, leatherworking = 165, mining = 186, skinning = 393,
	tailoring = 197, cooking = 185, fishing = 356, ["first aid"] = 129,
	riding = 762, lockpicking = 633,
}
Compat.SKILL_LINES = SKILL_LINES

local AURA_FILTERS = { "HELPFUL", "HARMFUL" }

function Compat.Supports(feature)
	if feature == "skill" then
		return (C_SkillInfo and (C_SkillInfo.GetSkillLineInfoByID or C_SkillInfo.GetSkillLineInfo)
			or (GetProfessions and GetProfessionInfo)) and true or false
	elseif feature == "spell" then
		return ((C_SpellBook and C_SpellBook.IsSpellKnown) or IsPlayerSpell or IsSpellKnown
			or (C_TradeSkillUI and C_TradeSkillUI.GetRecipeInfo)) and true or false
	elseif feature == "faction" then
		return ((C_Reputation and C_Reputation.GetFactionDataByID) or GetFactionInfoByID) and true or false
	elseif feature == "explore" then
		return (C_MapExplorationInfo and C_MapExplorationInfo.GetExploredAreaIDsAtPosition) and true or false
	elseif feature == "achievement" then
		return GetAchievementInfo and true or false
	elseif feature == "aura" then
		return ((C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID) or UnitAura) and true or false
	elseif feature == "equipment" then
		return ((C_Item and C_Item.IsEquippedItem) or IsEquippedItem) and true or false
	end
	return false
end

-- Whether the player has the aura of that spell (a buff or a debuff), by spell id;
-- nil when the client will not say (the call is refused: QoL/Rest.lua reads its aura the same way).
function Compat.PlayerHasAura(spellID)
	if not spellID then return false end
	if C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID then
		local ok, aura = pcall(C_UnitAuras.GetPlayerAuraBySpellID, spellID)
		if not ok then return nil end
		return type(aura) == "table"
	end
	if UnitAura then
		for _, filter in ipairs(AURA_FILTERS) do
			for i = 1, 255 do
				local name, _, _, _, _, _, _, _, _, id = UnitAura("player", i, filter)
				if not name then break end
				if id == spellID then return true end
			end
		end
	end
	return false
end

-- Whether the player wears the item; nil when the client cannot say.
function Compat.IsItemEquipped(itemID)
	local fn = (C_Item and C_Item.IsEquippedItem) or IsEquippedItem
	if not (fn and itemID) then return nil end
	local ok, r = pcall(fn, itemID)
	local worn
	if ok then worn = r and true or false end
	if seenWorn[itemID] == nil then
		if worn == nil then seenWorn[itemID] = UNSAID else seenWorn[itemID] = worn end
	end
	return worn
end

-- Whether the main hand wears a temporary enchant (a fishing lure on the pole, a poison, a sharpening stone):
-- GetWeaponEnchantInfo's first return; nil when the client cannot say.
function Compat.MainHandEnchanted()
	if not GetWeaponEnchantInfo then return nil end
	local ok, has = pcall(GetWeaponEnchantInfo)
	if not ok then return nil end
	return has and true or false
end

local function learnedRank(info)
	if not info or info.isHeader then return nil end
	local rank, maxRank = tonumber(info.rank) or 0, tonumber(info.maxRank) or 0
	if rank == 0 and maxRank == 0 then return nil end -- not learned
	return rank, maxRank
end

-- skillLineOrName: a skill line ID or a profession name ("Alchemy", "First Aid").
function Compat.GetSkillRank(skillLineOrName)
	local id, name = nil, nil
	if type(skillLineOrName) == "number" then
		id = skillLineOrName
	elseif type(skillLineOrName) == "string" then
		name = skillLineOrName:lower()
		id = SKILL_LINES[name]
	else
		return nil
	end
	local S = C_SkillInfo
	if id and S and S.GetSkillLineInfoByID then
		local rank, maxRank = learnedRank(S.GetSkillLineInfoByID(id))
		if rank then return rank, maxRank end
	end
	if GetProfessions and GetProfessionInfo then
		local profs = { GetProfessions() }
		for i = 1, 5 do
			local index = profs[i]
			if index then
				local pname, _, rank, maxRank, _, _, skillLine = GetProfessionInfo(index)
				if (id and skillLine == id) or (name and pname and pname:lower() == name) then
					return rank or 0, maxRank or 0
				end
			end
		end
	end
	if S and S.GetNumSkillLines and S.GetSkillLineInfo then
		for i = 1, S.GetNumSkillLines() or 0 do
			local info = S.GetSkillLineInfo(i)
			if info and ((id and info.skillID == id) or (name and info.name and info.name:lower() == name)) then
				local rank, maxRank = learnedRank(info)
				if rank then return rank, maxRank end
			end
		end
	end
	return nil
end

-- A spell the character has, weapon skills included (Forever's spellbook
-- check says no for those; IsPlayerSpell answers): true, false, or nil when
-- the client cannot tell.
function Compat.IsPlayerSpell(spellID)
	if not (spellID and IsPlayerSpell) then return nil end
	local ok, known = pcall(IsPlayerSpell, spellID)
	if not ok then return nil end
	return known and true or false
end

-- Whether the game lets the character cast the spell, its reagents and power
-- included (a talent can do away with a reagent: a mage's Reagent Economy,
-- #3815): true, false, or nil when the client cannot tell; then true when it
-- is only the mana that is short.
function Compat.IsSpellUsable(spellID)
	local fn = (C_Spell and C_Spell.IsSpellUsable) or IsUsableSpell
	if not (spellID and fn) then return nil end
	local ok, usable, noMana = pcall(fn, spellID)
	if not ok or (issecretvalue and (issecretvalue(usable) or issecretvalue(noMana))) then return nil end
	return usable and true or false, noMana and true or false
end

-- Spells in the spellbook, and profession recipes (which are not).
function Compat.IsSpellKnown(spellID)
	if not spellID then return false end
	if C_SpellBook and C_SpellBook.IsSpellKnown then
		if C_SpellBook.IsSpellKnown(spellID) then return true end
	elseif IsPlayerSpell then
		if IsPlayerSpell(spellID) then return true end
	elseif IsSpellKnown and IsSpellKnown(spellID) then
		return true
	end
	if C_TradeSkillUI and C_TradeSkillUI.GetRecipeInfo then
		local recipe = C_TradeSkillUI.GetRecipeInfo(spellID)
		if recipe and recipe.learned then return true end
	end
	return false
end

-- Whether the spellbook holds a spell named `name` (the client's language),
-- whatever its id: one ability can come under several ids (#3020: Tame Beast
-- from a Highborne hunter's own chain; #1935: Bear Form from Zephras Isle's
-- Strength and Mercy). The names are read once per spellbook change
-- (SPELLS_CHANGED, LEARNED_SPELL_IN_TAB). False when the client lists none.
local bookNames -- name -> true; nil: read again
function Compat.KnowsSpellNamed(name)
	if type(name) ~= "string" or name == "" then return false end
	if not bookNames then
		bookNames = {}
		local SB = C_SpellBook
		local spellName = (C_Spell and C_Spell.GetSpellName) or (GetSpellInfo and function(id) return (GetSpellInfo(id)) end)
		local function add(id)
			local n = id and spellName and readable(spellName(id))
			if type(n) == "string" then bookNames[n] = true end
		end
		if SB and SB.GetNumSpellBookSkillLines and SB.GetSpellBookSkillLineInfo and SB.GetSpellBookItemInfo then
			local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
			for i = 1, SB.GetNumSpellBookSkillLines() or 0 do
				local line = SB.GetSpellBookSkillLineInfo(i)
				local off = line and line.itemIndexOffset or 0
				for k = off + 1, off + (line and line.numSpellBookItems or 0) do
					local info = SB.GetSpellBookItemInfo(k, bank)
					if info then add(info.spellID) end
				end
			end
		elseif GetNumSpellTabs and GetSpellTabInfo and GetSpellBookItemInfo then
			for i = 1, GetNumSpellTabs() or 0 do
				local _, _, off, n = GetSpellTabInfo(i)
				for k = (off or 0) + 1, (off or 0) + (n or 0) do
					local kind, id = GetSpellBookItemInfo(k, "spell")
					if kind == "SPELL" then add(id) end
				end
			end
		end
	end
	return bookNames[name] == true
end
if ns.RegisterEvent then
	for _, event in ipairs({ "SPELLS_CHANGED", "LEARNED_SPELL_IN_TAB", "PLAYER_ENTERING_WORLD" }) do
		ns.RegisterEvent(event, function() bookNames = nil end)
	end
end

-- Whether the character knows spell `id`: by its id, else by its name in the
-- spellbook (KnowsSpellNamed: another race's chain teaches the same ability
-- under another id). `english`: the name to look for when the client has none
-- for the id.
function Compat.KnowsSpell(id, english)
	if Compat.IsSpellKnown(id) then return true end
	local name = C_Spell and C_Spell.GetSpellName and readable(C_Spell.GetSpellName(id))
	if type(name) ~= "string" or name == "" then name = english end
	return Compat.KnowsSpellNamed(name)
end

-- A skill line's name in the client's language (C_SkillInfo by ID, else the
-- character's professions), or nil when the client does not say.
function Compat.GetSkillLineName(skillLine)
	if type(skillLine) ~= "number" then return nil end
	local S = C_SkillInfo
	if S and S.GetSkillLineInfoByID then
		local ok, info = pcall(S.GetSkillLineInfoByID, skillLine)
		local name = ok and type(info) == "table" and readable(info.name)
		if type(name) == "string" and name ~= "" then return name end
	end
	if GetProfessions and GetProfessionInfo then
		local profs = { GetProfessions() }
		for i = 1, 5 do
			if profs[i] then
				local pname, _, _, _, _, _, line = GetProfessionInfo(profs[i])
				if line == skillLine and type(pname) == "string" and pname ~= "" then return pname end
			end
		end
	end
	return nil
end

-- standingID (1 Hated .. 8 Exalted), value, barMin, barMax, name; nil for a
-- faction the character has no data for.
function Compat.GetFactionStanding(factionID)
	if not factionID then return nil end
	if C_Reputation and C_Reputation.GetFactionDataByID then
		local d = C_Reputation.GetFactionDataByID(factionID)
		if not (d and d.reaction) then return nil end
		return d.reaction, d.currentStanding or 0, d.currentReactionThreshold or 0, d.nextReactionThreshold or 0, d.name
	end
	if GetFactionInfoByID then
		local name, _, standingID, barMin, barMax, barValue = GetFactionInfoByID(factionID)
		if not standingID then return nil end
		return standingID, barValue or 0, barMin or 0, barMax or 0, name
	end
	return nil
end

-- Whether the map area at (x, y) in live-frame percent is discovered.
function Compat.IsAreaExploredAt(uiMapID, x, y)
	local M = C_MapExplorationInfo
	if not (M and M.GetExploredAreaIDsAtPosition and uiMapID and x and y) then return nil end
	local ids = M.GetExploredAreaIDsAtPosition(uiMapID, vec(x / 100, y / 100))
	return type(ids) == "table" and #ids > 0
end

-- The name of an area the character has explored at (x, y) on uiMapID (a
-- subzone: Roguefeather Den), in the client's language; nil where none is
-- explored or the client can't tell (Free mode names a stop of several
-- quests by it).
function Compat.ExploredAreaName(uiMapID, x, y)
	local M = C_MapExplorationInfo
	if not (M and M.GetExploredAreaIDsAtPosition and uiMapID and x and y) then return nil end
	local ids = M.GetExploredAreaIDsAtPosition(uiMapID, vec(x / 100, y / 100))
	for _, id in ipairs(type(ids) == "table" and ids or {}) do
		local name = Compat.GetAreaName(id)
		if name then return name end
	end
	return nil
end

-- Achievements, including Forever's Legacy Challenges (achievements under
-- the hood, read the same way by Blizzard_LegacySystem).
function Compat.GetAchievement(id)
	if not (id and GetAchievementInfo) then return nil end
	-- Completed counts only when this character earned it (the 13th return),
	-- as Forever's Legacy UI does; account-wide completion is not enough.
	local aid, name, _, completed, _, _, _, _, _, _, _, _, earnedByMe = GetAchievementInfo(id)
	if earnedByMe ~= nil then completed = completed and earnedByMe end
	if not aid then return nil end
	local criteria = {}
	local n = GetAchievementNumCriteria and GetAchievementNumCriteria(id) or 0
	if GetAchievementCriteriaInfo then
		for i = 1, n do
			local text, _, done, cur, max = GetAchievementCriteriaInfo(id, i)
			done = done and true or false
			cur, max = tonumber(cur) or 0, tonumber(max) or 0
			if max <= 0 then cur, max = done and 1 or 0, 1 end
			criteria[i] = { text = text or "", completed = done, cur = cur, max = max }
		end
	end
	return { completed = completed and true or false, name = name, criteria = criteria }
end
