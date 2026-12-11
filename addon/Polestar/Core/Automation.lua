-- Quest automation: accept and turn in the quests the guide wants right now.
-- Contract: docs/ARCHITECTURE.md, "Engine" (Automation).
--
-- Rules: settings behavior.autoAccept / behavior.autoTurnin; holding Shift
-- suppresses both; only `accept`/`turnin` goals of the live step qualify
-- (never one the player only looks at), a hand-in the While-you're-here
-- panel shows (Engine.WantsQuest, #1408) and an accept of the route's next
-- steps, or of the guides after the loaded one, at the NPC the player talks
-- to (Engine.WantsQuest: Own.aheadWants, with its guards: gates, level,
-- timers, the log's room); a reward with
-- several choices is always
-- left to the player, as are quests that cost money or flag for PvP, and
-- (behavior.warnClosing) quests that close another one for good.
--
-- After an accept or turn-in of its own, the game often opens the NPC's next
-- window by itself: the follow-up of the quest just handed in, or the NPC's
-- other quests again (#360). With behavior.closeSkipped (on by default),
-- that window is closed when it shows only quests the guide is not taking
-- now: only the first quest window the game opens at the same NPC within
-- FOLLOW seconds of Polestar's own accept or turn-in, never one the player
-- opened, never with Shift held or in combat, and never a gossip window that
-- also offers the NPC's other services.
--
-- With a voiceover addon installed (Spoken Quests, or Wayfarer's Russian
-- voiceover, WayfarerRU) and behavior.spokenDelay on (its default), each
-- window waits SPOKEN_DELAY before automation acts on it. Both load after
-- Polestar and record a quest page in their own handler of the event that
-- opened it, and an accept made in Polestar's handler, which runs first,
-- leaves them nothing to record, so they never read the page. Everything is
-- decided when the wait ends, so Shift held then skips the action, and it is
-- dropped if the window closed or changed meanwhile.
--
-- Quest frame functions are the Forever (Mainline-family) ones used by
-- Blizzard_UIPanels_Game/Mainline/QuestFrame.lua: GetQuestID, AcceptQuest,
-- AcknowledgeAutoAcceptQuest, QuestGetAutoAccept, QuestFlagsPVP,
-- IsQuestCompletable, CompleteQuest, GetNumQuestChoices, GetQuestMoneyToGet,
-- GetQuestReward, GetNumActiveQuests, GetActiveTitle, GetActiveQuestID,
-- SelectActiveQuest, GetNumAvailableQuests, GetAvailableQuestInfo,
-- SelectAvailableQuest, CloseQuest; gossip uses C_GossipInfo (select by
-- questID, as GossipFrameShared.lua does; GetOptions, CloseGossip).

local ADDON, ns = ...

local L = ns.L

local Automation = {}
ns.Automation = Automation

local function suppressed()
	return ns.Compat.IsShiftKeyDown()
end

-- behavior.spokenDelay's wait, in seconds.
local SPOKEN_DELAY = 0.2

-- The voiceover addons the wait is for, in the order the Options section
-- names them: each reads the quest page in its own handler of the window's
-- event, and loads after Polestar.
local VOICE_ADDONS = { "Spoken_Quests", "WayfarerRU" }

-- The installed voiceover addon automation waits for, nil for none.
function Automation.VoiceAddon()
	for _, name in ipairs(VOICE_ADDONS) do
		if ns.Compat.AddOnPresent(name) then return name end
	end
	return nil
end

-- The seconds to wait before an automatic quest action, nil for none. Never
-- without a voiceover addon: the setting is on by default, and shows only
-- with one installed. Rewards.lua's reward pick waits for it too.
function Automation.Delay()
	if not ns.Get("behavior.spokenDelay") or not Automation.VoiceAddon() then return nil end
	return SPOKEN_DELAY
end

-- Paused with "No quest automation while paused" on (pause.automation,
-- Core/Init.lua): no accept, turn-in or close until Polestar resumes.
local function automationPaused()
	return ns.PauseHides("automation")
end

local function canAccept()
	return not (ns.LiteMode and ns.LiteMode()) and ns.Get("behavior.autoAccept") and not suppressed() and not automationPaused()
end

local function canTurnIn()
	return not (ns.LiteMode and ns.LiteMode()) and ns.Get("behavior.autoTurnin") and not suppressed() and not automationPaused()
end

local function wantsAccept(q)
	return q and q ~= 0 and ns.Engine.WantsQuest("accept", q)
end

-- A `turnin ... direct`: handed in straight from the giver's window with no
-- accept, so the NPC lists it among the quests it offers, not the ones in the
-- log. Picking it there opens the progress window, which onProgress finishes.
-- Wanted only while its goal is not done (a repeatable's giver keeps offering it).
local function wantsDirect(q)
	return q and q ~= 0 and ns.Engine.WantsQuest("direct", q)
end

-- A quest in the log by its `turnin` goal; one not in the log (its progress or
-- reward panel opened from the giver's offers) only by a `direct` goal not done.
local function wantsTurnIn(q)
	if not (q and q ~= 0) then return false end
	if ns.Compat.IsOnQuest(q) then return ns.Engine.WantsQuest("turnin", q) end
	return wantsDirect(q)
end

-- The debug log's lines for the quests a window offers that auto-accept
-- leaves (ns.Debug: chat only with /polestar debug on; a report carries the
-- last lines, so one short line per quest), each with why
-- (Engine.AcceptRefusal): the setting off, Shift held, or the guide's
-- reason. `list`: quest ids; nothing logged for none.
local function noteLeft(kind, list)
	if #list == 0 then return end
	local npc = tostring(ns.Compat.GetNpcID("npc"))
	for _, q in ipairs(list) do
		local why
		if not ns.Get("behavior.autoAccept") then
			why = "auto-accept off"
		elseif suppressed() then
			why = "Shift held"
		elseif automationPaused() then
			why = "paused"
		else
			why = ns.Engine.AcceptRefusal(q) or "wanted"
		end
		ns.Debug(("auto-accept left %s (%s %s): %s"):format(tostring(q), kind, npc, why))
	end
end

local function questID()
	return GetQuestID and GetQuestID() or nil
end

---------------------------------------------------------------------------
-- The window the game opens after Polestar's accept or turn-in (#360)
---------------------------------------------------------------------------

-- The game opens its next window at the NPC as soon as the server answers;
-- a window later than this is one the player opened.
local FOLLOW = 2
local acted -- { npc, at }: the NPC of Polestar's last accept or turn-in, and when

-- Called just before Polestar's own accept or turn-in, while the NPC is open.
local function noteActed()
	local npc = ns.Compat.GetNpcID("npc")
	acted = npc and { npc = npc, at = GetTime() } or nil
end

-- Whether the quest window just opened is the one the game opened by itself
-- after Polestar's accept or turn-in at this NPC. Only the first window after
-- it counts: whatever opens next, the player opened.
local function gameFollowUp()
	local a = acted
	acted = nil
	if not a then return false end
	return a.npc == ns.Compat.GetNpcID("npc") and GetTime() - a.at <= FOLLOW
end

-- A quest the guide takes now: one to accept that is not taken yet, one in
-- the log to hand in, or one to hand in `direct`, whatever the automation
-- settings (with one of them off, the player does it). The guide's step can
-- lag the accept just made, so the log decides between accept and turn-in.
local function guideTakes(q)
	if not (q and q ~= 0) then return false end
	local C, E = ns.Compat, ns.Engine
	if C.IsOnQuest(q) then return E.WantsQuest("turnin", q) end
	if E.WantsQuest("direct", q) then return true end
	return E.WantsQuest("accept", q) and not C.IsQuestCompleted(q)
end

local function anyTaken(list, key)
	for i = 1, #list do
		if guideTakes(list[i][key or "questID"]) then return true end
	end
	return false
end

local function mayClose()
	return ns.Get("behavior.closeSkipped") and not suppressed() and not automationPaused() and not ns.Compat.InCombat()
end

-- The quest window ("detail" or "greeting") or gossip window the game opened
-- after Polestar's accept or turn-in: closed when it shows nothing the guide
-- takes. An unknown quest (id 0) is left open.
local function closeSkipped(kind)
	if not mayClose() then return end
	if kind == "detail" then
		local q = questID()
		if not (q and q ~= 0) or guideTakes(q) then return end
	elseif kind == "greeting" then
		local list = {}
		for i = 1, GetNumActiveQuests and GetNumActiveQuests() or 0 do list[#list + 1] = { questID = GetActiveQuestID(i) } end
		for i = 1, GetNumAvailableQuests and GetNumAvailableQuests() or 0 do
			list[#list + 1] = { questID = select(5, GetAvailableQuestInfo(i)) }
		end
		if anyTaken(list) then return end
	else
		local G = C_GossipInfo
		if not (G and G.CloseGossip and G.GetOptions) then return end
		if #(G.GetOptions() or {}) > 0 then return end -- a vendor, trainer, innkeeper...: the player may want it
		if anyTaken(G.GetActiveQuests and G.GetActiveQuests() or {}) then return end
		if anyTaken(G.GetAvailableQuests and G.GetAvailableQuests() or {}) then return end
		G.CloseGossip()
		return
	end
	if CloseQuest then CloseQuest() end
end

-- The quest window functions return true when they acted.

---------------------------------------------------------------------------
-- Quest frame
---------------------------------------------------------------------------

-- An escort taken in a group (#2708): the escorted NPC sets off the moment
-- one player takes it, before the others have taken it or handed in the
-- quest that opens it. In a group its accept is left to the player, with a
-- word in chat once per quest a session.
local escortTold = {}
local function groupEscort(q)
	if not (IsInGroup and IsInGroup() and ns.Engine.EscortQuest and ns.Engine.EscortQuest(q)) then return false end
	ns.Debug(("auto-accept left %s (detail): an escort, in a group"):format(tostring(q)))
	if not escortTold[q] then
		escortTold[q] = true
		local title = GetTitleText and GetTitleText()
		ns.Print(L["%s is an escort: it starts as soon as it is taken. Accept it yourself when your group is ready."]:format(ns.Quoted(title ~= "" and title or tostring(q))))
	end
	return true
end

local function onDetail()
	local q = questID()
	if not (canAccept() and wantsAccept(q)) then
		noteLeft("detail", { q or 0 })
		return false
	end
	if ns.Closes.HoldsOffer() then -- closes another quest for good: the player chooses
		ns.Debug(("auto-accept left %s (detail): closes another quest for good"):format(tostring(q)))
		return false
	end
	if QuestFlagsPVP and QuestFlagsPVP() then -- needs the PvP confirmation
		ns.Debug(("auto-accept left %s (detail): needs the PvP confirmation"):format(tostring(q)))
		return false
	end
	if groupEscort(q) then return false end
	noteActed()
	-- Taken for a guide later on the route: say why as it is taken (the
	-- loaded guide's own accepts stay silent).
	local later, named
	if ns.Engine.LaterAcceptGuide then later, named = ns.Engine.LaterAcceptGuide(q) end
	if QuestGetAutoAccept and QuestGetAutoAccept() then
		if AcknowledgeAutoAcceptQuest then AcknowledgeAutoAcceptQuest() end
	elseif AcceptQuest then
		AcceptQuest()
	end
	if later then
		local title = GetTitleText and GetTitleText()
		if not title or title == "" then title = named or tostring(q) end
		ns.Print(L["Took %s now for %s, later on your route: this saves a trip back."]:format(ns.Quoted(title), later.title or later.id))
	end
	return true
end

local function onProgress()
	if not canTurnIn() then return end
	local q = questID()
	if not wantsTurnIn(q) then return end
	if IsQuestCompletable and IsQuestCompletable() and CompleteQuest then CompleteQuest() end
end

local function onComplete()
	if not canTurnIn() then return end
	local q = questID()
	if not wantsTurnIn(q) then return end
	local choices = GetNumQuestChoices and GetNumQuestChoices() or 0
	if choices > 1 then
		ns.Notice(L["Choose a reward to finish the turn-in."])
		return
	end
	local money = GetQuestMoneyToGet and GetQuestMoneyToGet() or 0
	if money and money > 0 then return end -- costs gold: leave the confirmation to the player
	noteActed()
	if GetQuestReward then GetQuestReward(choices == 1 and 1 or 0) end
end

-- The quest ids a greeting panel offers.
local function greetingOffers()
	local list = {}
	if not GetAvailableQuestInfo then return list end
	for i = 1, GetNumAvailableQuests and GetNumAvailableQuests() or 0 do list[i] = select(5, GetAvailableQuestInfo(i)) or 0 end
	return list
end

-- Of the n quests a window offers (idAt(i) -> quest id): the first the guide
-- accepts, else the first it hands in `direct`, else nil. Accepts come first:
-- a direct hand-in whose items are not in the bags opens a progress window
-- that cannot finish, and picked first it hid the accept behind it at every
-- visit (#2914: Feathers for Grazle before Speak to Nafien at Grazle).
local function availablePick(n, idAt, accept, turnin)
	if accept then
		for i = 1, n do
			if wantsAccept(idAt(i)) then return i end
		end
	end
	if turnin then
		for i = 1, n do
			if wantsDirect(idAt(i)) then return i end
		end
	end
	return nil
end

-- Greeting panel (several quests from one NPC/object): turn-ins first, since
-- they often unlock the follow-up to accept.
local function onGreeting()
	local turnin, accept = canTurnIn(), canAccept()
	if not (turnin or accept) then
		noteLeft("greeting", greetingOffers())
		return false
	end
	local numActive = GetNumActiveQuests and GetNumActiveQuests() or 0
	if turnin and GetActiveTitle and GetActiveQuestID and SelectActiveQuest then
		for i = 1, numActive do
			local _, isComplete = GetActiveTitle(i)
			if isComplete and wantsTurnIn(GetActiveQuestID(i)) then
				SelectActiveQuest(i)
				return true
			end
		end
	end
	local numAvailable = GetNumAvailableQuests and GetNumAvailableQuests() or 0
	if (accept or turnin) and GetAvailableQuestInfo and SelectAvailableQuest then
		local i = availablePick(numAvailable, function(k) return (select(5, GetAvailableQuestInfo(k))) end, accept, turnin)
		if i then
			SelectAvailableQuest(i)
			return true
		end
	end
	noteLeft("greeting", greetingOffers())
	return false
end

---------------------------------------------------------------------------
-- Gossip
---------------------------------------------------------------------------

local function onGossip()
	local G = C_GossipInfo
	if not G then return false end
	local turnin, accept = canTurnIn(), canAccept()
	if turnin and G.GetActiveQuests and G.SelectActiveQuest then
		local active = G.GetActiveQuests() or {}
		for i = 1, #active do
			local info = active[i]
			if info.isComplete and wantsTurnIn(info.questID) then
				G.SelectActiveQuest(info.questID)
				return true
			end
		end
	end
	local available = G.GetAvailableQuests and G.GetAvailableQuests() or {}
	if (accept or turnin) and G.SelectAvailableQuest then
		local i = availablePick(#available, function(k) return available[k].questID end, accept, turnin)
		if i then
			G.SelectAvailableQuest(available[i].questID)
			return true
		end
	end
	local ids = {}
	for i, info in ipairs(available) do ids[i] = info.questID or 0 end
	noteLeft("gossip", ids)
	return false
end

-- Exposed for tests and for a future "do it now" button.
Automation.OnQuestDetail = onDetail
Automation.OnQuestProgress = onProgress
Automation.OnQuestComplete = onComplete
Automation.OnQuestGreeting = onGreeting
Automation.OnGossipShow = onGossip

-- The Engine handles the same events (talk tracking); it does not depend on
-- the order. Automation needs the Engine's current step, which is fresh as
-- of the last evaluation.
--
-- A window the game opens after Polestar's accept or turn-in that automation
-- does not act on is closed when it shows nothing the guide takes. The close
-- waits for the next frame, so the Engine reads the window first (it notes
-- the quests an NPC offers), and is dropped if the window has changed since.
local windows = 0 -- quest and gossip windows opened or closed so far

-- The wait of Automation.Delay: only the newest window's action runs. Only its
-- own kind of window closing drops it, unlike `windows`: picking a quest in a
-- gossip window ends that window, and its GOSSIP_CLOSED must not drop the wait
-- of the quest window it opened, whichever of the two events comes first.
local waits = 0
local waitIsGossip = false

-- kind: "detail", "greeting" or "gossip"; nil for the progress and reward
-- windows, never closed (they are a turn-in under way).
local function follow(handler, kind)
	return function()
		if ns.LiteMode and ns.LiteMode() then return end
		windows = windows + 1
		waits = waits + 1
		local after = gameFollowUp()
		local function act()
			if handler() or not (after and kind) then return end
			local mine = windows
			local function close() if windows == mine then closeSkipped(kind) end end
			if C_Timer and C_Timer.After then ns.After(0, close) else close() end
		end
		local delay = Automation.Delay()
		if not delay then return act() end
		local mine = waits
		waitIsGossip = kind == "gossip"
		ns.After(delay, function() if waits == mine then act() end end)
	end
end

local function questClosed()
	windows = windows + 1
	if not waitIsGossip then waits = waits + 1 end
end

local function gossipClosed()
	windows = windows + 1
	if waitIsGossip then waits = waits + 1 end
end

ns.RegisterEvent("QUEST_DETAIL", follow(onDetail, "detail"))
ns.RegisterEvent("QUEST_PROGRESS", follow(onProgress))
ns.RegisterEvent("QUEST_COMPLETE", follow(onComplete))
ns.RegisterEvent("QUEST_GREETING", follow(onGreeting, "greeting"))
ns.RegisterEvent("GOSSIP_SHOW", follow(onGossip, "gossip"))
ns.RegisterEvent("QUEST_FINISHED", questClosed)
ns.RegisterEvent("GOSSIP_CLOSED", gossipClosed)

---------------------------------------------------------------------------
-- Play styles: how much Polestar does at the NPC, as a set of settings
-- ({ [key] = value }). Install's "How do you play?" page and the Questing
-- settings pick one. Picking one puts every key any style names back to its
-- default, then writes its own values, in one batch (only what changes is
-- written). Guided is the defaults, so it also undoes the others; Free mode
-- leaves accepting, turning in and the NPCs' chat to the player, for Free
-- mode's own quests. Settings are the profile's: a style reaches every
-- character on it. A key with no default (its module not loaded) is left
-- alone.
--
--   Automation.STYLES                      { { value, set }, ... }, Guided first
--   Automation.StyleText(value) -> name, desc
--   Automation.StyleOf() -> value | nil     the style the settings match (nil: the player's own)
--   Automation.ApplyStyle(value)            pick one (nil: Guided)
---------------------------------------------------------------------------

Automation.STYLES = {
	{ value = "guided", set = {} },
	{ value = "free", set = {
		["behavior.autoAccept"] = false,
		["behavior.autoTurnin"] = false,
		["behavior.closeSkipped"] = false,
		["qol.skipGossip"] = false,
		["qol.stepGossip"] = false,
		["qol.instantQuestText"] = false,
	} },
}

function Automation.StyleText(value)
	if value == "free" then
		return L["Free mode"], L["You pick your own quests and Polestar plans them. Accepting, turning in and the NPCs' chat stay yours to do. For every character on this profile."]
	end
	return L["Guided"], L["Follow a guide's route. Polestar accepts and turns in its quests and skips the chat it can."]
end

-- The keys any style names, sorted (one order, so a batch writes the same way each time).
local function styleKeys()
	local seen, keys = {}, {}
	for _, s in ipairs(Automation.STYLES) do
		for k in pairs(s.set) do
			if not seen[k] then seen[k], keys[#keys + 1] = true, k end
		end
	end
	table.sort(keys)
	return keys
end

-- What style s makes key k: its value, else the default.
local function styleTarget(s, k)
	local v = s.set[k]
	if v == nil then return ns.GetDefault(k) end
	return v
end

function Automation.StyleOf()
	local keys = styleKeys()
	for _, s in ipairs(Automation.STYLES) do
		local match = true
		for _, k in ipairs(keys) do
			if ns.GetDefault(k) ~= nil and ns.Get(k) ~= styleTarget(s, k) then
				match = false
				break
			end
		end
		if match then return s.value end
	end
	return nil
end

function Automation.ApplyStyle(value)
	local style = Automation.STYLES[1]
	for _, s in ipairs(Automation.STYLES) do
		if s.value == value then style = s end
	end
	local keys = styleKeys()
	ns.Batch(function()
		for _, k in ipairs(keys) do
			local def = ns.GetDefault(k)
			if def ~= nil then
				local want = style.set[k]
				if want == nil then
					if ns.Get(k) ~= def then ns.Set(k, nil) end
				elseif ns.Get(k) ~= want then
					ns.Set(k, want)
				end
			end
		end
	end)
end
