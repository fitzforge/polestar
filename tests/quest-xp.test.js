'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const before = String.raw`
local q = stub.qol
q.xp, q.rested = 500, 200
q.ids = { 11, 12, 13, 14 }
q.ready = { [11] = true, [13] = true, [14] = true }
q.rewards = { [11] = 250, [12] = 800, [13] = 0, [14] = 100 }
for _, id in ipairs(q.ids) do q.log[id] = true end
function C_QuestLog.GetNumQuestLogEntries() return #q.ids end
function C_QuestLog.GetInfo(i) return { questID = q.ids[i], title = "Quest " .. q.ids[i] } end
function C_QuestLog.ReadyForTurnIn(id) return q.ready[id] == true end
function C_QuestLog.GetTitleForQuestID(id) return "Quest " .. id end
q.rewardReads = 0
function GetQuestLogRewardXP(id) q.rewardReads = q.rewardReads + 1; return q.rewards[id] end
function GetAppropriateTooltip() return GameTooltip end
`;

// options: the settings window's QoL rows too (Polestar_Options/QoL/Options.lua: the rows load with the
// settings window, not at login).
// opts.saved: PolestarCharDB as a /reload restores it; opts.alloc: the allocation counter (stub_alloc.lua).
function run(script, options, opts = {}) {
	const addons = [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] }];
	if (options) addons.push({ name: 'Polestar_Options', files: ['UI/Kit.lua', 'QoL/Options.lua'] });
	return runAddon({
		stubs: opts.alloc ? ['stub_qol.lua', 'stub_alloc.lua'] : ['stub_qol.lua'],
		before,
		addons,
		saved: opts.saved ? { Polestar: opts.saved } : undefined,
		login: true,
		script: String.raw`
local q, P = stub.qol, Polestar.QoL.QuestXP
local bar = q.xpBar()
bar.ExhaustionTick = CreateFrame("Button", nil, bar)
bar.StatusBar:SetValue(0.5)
local function native()
	GameTooltip:SetOwner(UIParent, "ANCHOR_NONE")
	GameTooltip:SetText("Experience: 500 / 1000")
	GameTooltip:AddLine("Rested XP: 200")
	GameTooltip:Show()
end
bar:SetScript("OnEnter", native)
bar.ExhaustionTick:SetScript("OnEnter", native)
P.Refresh()
local f = P.frame
f:SetSize(565, 11) -- stub does not derive width from SetAllPoints
P.Refresh()
` + script,
	}).emitted;
}

test('projects only ready positive quest rewards and appends once after the native tooltip', () => {
	const [state, barTip, tickTip] = run(String.raw`
local f = P.frame
local _, _, _, left, bottom = f.Tint:GetPoint(1)
q.engine.levelTarget = 11
q.step({ { t = "level", level = 11 } })
local mark = Polestar.QoL.XPMark.frame
emit({ total = P.total, count = P.count, left = left, bottom = bottom, width = f.Tint:GetWidth(),
	fillHeight = f.Tint:GetHeight(), mask = f.Tint.mask:GetAtlas(),
	alpha = f:GetAlpha(), nativeValue = bar.StatusBar:GetValue(), nativeRested = q.rested,
	shown = f:IsShown(), level = f.LevelLabel:IsShown(), belowGuide = f:GetFrameLevel() < bar.OverlayFrame:GetFrameLevel(),
	guide = mark and mark.Label:GetText() })
stub.RunScript(bar, "OnEnter")
emit(GameTooltip.lines)
stub.RunScript(bar.ExhaustionTick, "OnEnter")
emit(GameTooltip.lines)
`);
	assert.deepEqual(state, { total: 350, count: 2, left: 282.5, bottom: 1.5, width: 196.75, fillHeight: 7,
		mask: 'UI-HUD-ExperienceBar-Fill-Experience', alpha: 0.8,
		nativeValue: 0.5, nativeRested: 200, shown: true, level: false, belowGuide: true, guide: 'Guide: 11' });
	assert.deepEqual(barTip, tickTip);
	assert.equal(barTip[0], 'Experience: 500 / 1000');
	assert.equal(barTip[1], 'Rested XP: 200');
	assert.equal(barTip.filter((line) => line.includes('Pending quest XP')).length, 1);
	assert.ok(barTip.some((line) => line.includes('850 / 1000 (85.0%)')));
});

test('clamps level-up projection and removes handed-in or abandoned rewards immediately', () => {
	const [overflow, tip, turned, abandoned, off, maxed] = run(String.raw`
local reads = q.rewardReads
q.xp = 900
stub.fire("PLAYER_XP_UPDATE", "player"); stub.runTimers()
local f = P.frame
local _, _, _, left = f.Tint:GetPoint(1)
emit({ total = P.total, right = left + f.Tint:GetWidth(), level = f.LevelLabel:IsShown(), label = f.LevelLabel:GetText(), rescanned = q.rewardReads ~= reads })
stub.RunScript(bar, "OnEnter")
emit(GameTooltip.lines)
stub.fire("QUEST_TURNED_IN", 11, 250, 0); stub.runTimers()
emit({ total = P.total, count = P.count })
stub.fire("QUEST_REMOVED", 14); stub.runTimers()
emit({ total = P.total, shown = f:IsShown() })
Polestar.Set("qol.questXPOverlay", false); stub.runTimers()
q.ready[12] = true -- newly ready, its reward has not been read
reads = q.rewardReads
stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
emit({ shown = f:IsShown(), rewardReads = q.rewardReads - reads })
Polestar.Set("qol.questXPOverlay", true); stub.runTimers()
q.level, q.rested = q.maxLevel, nil
stub.fire("PLAYER_LEVEL_UP", q.level); stub.runTimers()
emit({ total = P.total, shown = f:IsShown(), rested = q.rested or 0 })
`);
	assert.deepEqual(overflow, { total: 350, right: 562, level: true, label: '+1 level', rescanned: false });
	assert.ok(tip.some((line) => line.includes('at least +1 level')));
	assert.ok(!tip.some((line) => line.includes('XP after turn-ins')));
	assert.deepEqual(turned, { total: 100, count: 1 });
	assert.deepEqual(abandoned, { total: 0, shown: false });
	assert.deepEqual(off, { shown: false, rewardReads: 0 });
	assert.deepEqual(maxed, { total: 0, shown: false, rested: 0 });
});

test('one toggle controls the overlay and the quest lines in the native tooltip', () => {
	const [none, disabled, enabled] = run(String.raw`
q.ready = {}
stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
stub.RunScript(bar, "OnEnter")
emit({ total = P.total, shown = P.frame:IsShown(), lines = GameTooltip.lines })
Polestar.Set("qol.questXPOverlay", false); stub.runTimers()
q.ready[11] = true
stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
P.frame:SetSize(450, 11); stub.RunScript(P.frame, "OnSizeChanged")
stub.RunScript(bar, "OnEnter")
emit({ shown = P.frame:IsShown(), lines = GameTooltip.lines })
Polestar.Set("qol.questXPOverlay", true); stub.runTimers()
stub.RunScript(bar, "OnEnter")
emit({ total = P.total, shown = P.frame:IsShown(), lines = GameTooltip.lines })
`);
	assert.deepEqual(none, { total: 0, shown: false, lines: ['Experience: 500 / 1000', 'Rested XP: 200'] });
	assert.deepEqual(disabled, { shown: false, lines: ['Experience: 500 / 1000', 'Rested XP: 200'] });
	assert.equal(enabled.total, 250);
	assert.equal(enabled.shown, true);
	assert.ok(enabled.lines.some((line) => line.includes('Pending quest XP')));
});

test('the blue rested marker follows the native marker above the quest fill', () => {
	const [active, hidden, restored, disabled] = run(String.raw`
local tick = bar.ExhaustionTick
tick:SetFrameLevel(6)
P.Refresh()
local marker = f.Rested
local pip = marker:GetRegions()
local _, relativeTo = marker:GetPoint(1)
local r, _, b = pip:GetVertexColor()
emit({ shown = marker:IsVisible(), followsTick = relativeTo == tick, blue = b > r,
	above = marker:GetFrameStrata() == f:GetFrameStrata() and marker:GetFrameLevel() > math.max(f:GetFrameLevel(), tick:GetFrameLevel()),
	mouse = marker:IsMouseEnabled() })
tick:Hide(); stub.runTimers()
emit(not marker:IsVisible())
tick:Show(); stub.runTimers()
emit(marker:IsVisible())
Polestar.Set("qol.questXPOverlay", false); stub.runTimers()
emit({ marker = marker:IsVisible(), native = tick:IsShown() })
`);
	assert.deepEqual(active, { shown: true, followsTick: true, blue: true, above: true, mouse: false });
	assert.equal(hidden, true);
	assert.equal(restored, true);
	assert.deepEqual(disabled, { marker: false, native: true });
});

test('missing reward data contributes nothing until it becomes available', () => {
	const [missing, loaded] = run(String.raw`
local reward = GetQuestLogRewardXP
GetQuestLogRewardXP = nil
stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
emit({ total = P.total, shown = P.frame:IsShown() })
GetQuestLogRewardXP = reward
stub.fire("QUEST_DATA_LOAD_RESULT", 11, true); stub.runTimers()
emit({ total = P.total, shown = P.frame:IsShown() })
`);
	assert.deepEqual(missing, { total: 0, shown: false });
	assert.deepEqual(loaded, { total: 350, shown: true });
});

test('shows quest XP on hover when the native tooltip is absent and hides it on leave', () => {
	const [barTip, barHidden, tickTip, tickHidden, otherTip] = run(String.raw`
bar:SetScript("OnEnter", nil)
bar.ExhaustionTick:SetScript("OnEnter", nil)
GameTooltip:Hide()
stub.RunScript(bar, "OnEnter")
emit({ shown = GameTooltip:IsShown(), lines = GameTooltip.lines, owner = GameTooltip:GetOwner() == bar })
stub.RunScript(bar, "OnLeave")
emit(not GameTooltip:IsShown())
stub.RunScript(bar.ExhaustionTick, "OnEnter")
emit({ shown = GameTooltip:IsShown(), lines = GameTooltip.lines, owner = GameTooltip:GetOwner() == bar.ExhaustionTick })
stub.RunScript(bar.ExhaustionTick, "OnLeave")
emit(not GameTooltip:IsShown())
GameTooltip:SetOwner(CreateFrame("Frame"), "ANCHOR_TOP")
GameTooltip:SetText("Another tooltip")
GameTooltip:Show()
stub.RunScript(bar, "OnEnter")
emit(GameTooltip.lines)
`);
	assert.deepEqual(barTip, tickTip);
	assert.equal(barTip.shown, true);
	assert.equal(barTip.owner, true);
	assert.ok(barTip.lines.includes('Current XP | 500 / 1000 (50.0%)'));
	assert.ok(barTip.lines.some((line) => line.includes('Pending quest XP')));
	assert.equal(barHidden, true);
	assert.equal(tickHidden, true);
	assert.deepEqual(otherTip, ['Another tooltip']);
});

test('updates while the interface is hidden and follows the native bar to another container', () => {
	const [hidden, moved] = run(String.raw`
UIParent:Hide()
q.ready = {}
stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
UIParent:Show()
emit({ total = P.total, shown = P.frame:IsShown() })
q.ready[11] = true
stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
local nextBar = StatusTrackingBarManager.barContainers[2].bars[StatusTrackingBarInfo.BarsEnum.Experience]
bar:Hide()
nextBar:Show(); stub.runTimers()
emit({ total = P.total, moved = P.frame:GetParent() == nextBar, shown = P.frame:IsShown() })
`);
	assert.deepEqual(hidden, { total: 0, shown: false });
	assert.deepEqual(moved, { total: 250, moved: true, shown: true });
});

test('Hide All suppresses the projection and quest tooltip lines until Polestar is shown', () => {
	const [hidden, barTip, tickTip, restored] = run(String.raw`
Polestar.SetHidden(true)
assert(not f:IsShown(), "Hide All must hide the overlay immediately")
stub.RunScript(f, "OnSizeChanged")
q.ready[14] = false
stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
emit({ overlay = f:IsShown(), marker = f.Rested:IsVisible(), native = bar:IsShown() })
stub.RunScript(bar, "OnEnter")
emit(GameTooltip.lines)
stub.RunScript(bar.ExhaustionTick, "OnEnter")
emit(GameTooltip.lines)
Polestar.SetHidden(false); stub.runTimers()
stub.RunScript(bar, "OnEnter")
emit({ total = P.total, shown = f:IsShown(), marker = f.Rested:IsVisible(), lines = GameTooltip.lines })
`);
	assert.deepEqual(hidden, { overlay: false, marker: false, native: true });
	assert.deepEqual(barTip, ['Experience: 500 / 1000', 'Rested XP: 200']);
	assert.deepEqual(tickTip, barTip);
	assert.equal(restored.total, 250);
	assert.equal(restored.shown, true);
	assert.equal(restored.marker, true);
	assert.ok(restored.lines.some((line) => line.includes('Pending quest XP')));
});
test('registers only one quest XP toggle in Leveling / Experience', () => {
	const [settings] = run(String.raw`
dofile("addon/Polestar_Options/QoL/Options.lua")
local found = {}
for _, spec in ipairs(Polestar.Widgets.OptionsRegistry) do
	for _, control in ipairs(spec.controls) do
		if control.key and control.key:find("^qol.questXP") then
			found[control.key] = { tab = spec.tab, section = spec.section, kind = control.kind, help = type(control.help) == "string" and control.help ~= "",
				default = Polestar.GetDefault(control.key) }
		end
	end
end
emit(found)
`, true);
	assert.deepEqual(settings, {
		'qol.questXPOverlay': { tab: 'Leveling', section: 'Experience', kind: 'toggle', help: true, default: true },
	});
});

test('a repeatable quest can be turned in and accepted again while quest XP is off', () => {
	const [ready] = run(String.raw`
stub.fire("QUEST_TURNED_IN", 11, 250, 0); stub.runTimers()
Polestar.Set("qol.questXPOverlay", false)
stub.runTimers()
q.log[11] = nil
q.log[11], q.ready[11] = true, true
Polestar.Set("qol.questXPOverlay", true); stub.runTimers()
emit({ total = P.total, count = P.count, shown = P.frame:IsShown() })
`);
	assert.deepEqual(ready, { total: 350, count: 2, shown: true });
});

// A player request (nox1zero): finished dungeon quests that can't be handed in yet are left out by a right-click
// on the bar, so it shows what the player will really get. Ready here: 11 (250 XP) and 14 (100 XP); 13 gives none.
test('a quest left out from the right-click menu drops from the bar and the totals, and the tooltip says so', () => {
	const [menu, after, tip, back] = run(String.raw`
local W = Polestar.Widgets
local seen = {}
local show = W.ShowMenu
W.ShowMenu = function(owner, items, opts) seen[#seen + 1] = owner; return show(owner, items, opts) end
stub.RunScript(bar, "OnMouseUp", "LeftButton")
local left = #seen
stub.RunScript(bar, "OnMouseUp", "RightButton")
local rows = {}
for _, it in ipairs(P.MenuItems()) do rows[#rows + 1] = (it.heading and "#" or (it.checked and "x " or "- ")) .. it.text end
emit({ left = left, opened = #seen, owner = seen[1] == bar, rows = rows })
P.MenuItems()[2].onClick()
local row = P.MenuItems()[2]
emit({ total = P.total, count = P.count, left = P.left, off = PolestarCharDB.questXPOff[11] == true, reopened = #seen, shown = P.frame:IsShown(),
	row = { text = row.text, checked = row.checked, color = row.color } })
stub.RunScript(bar, "OnEnter")
emit(GameTooltip.lines)
P.MenuItems()[2].onClick()
emit({ total = P.total, count = P.count, left = P.left, off = PolestarCharDB.questXPOff[11] == nil })
`);
	assert.deepEqual(menu, { left: 0, opened: 1, owner: true,
		rows: ['#Quests that count on the XP bar', 'x Quest 11  |cff5b9550+250|r', 'x Quest 14  |cff5b9550+100|r'] });
	// A left-out row reads apart at a glance: all in textDim, no tick (its slot stays).
	assert.deepEqual(after, { total: 100, count: 1, left: 1, off: true, reopened: 2, shown: true,
		row: { text: 'Quest 11  +250', checked: false, color: 'textDim' } });
	assert.ok(tip.some((line) => line.includes('Completed quests') && line.includes('1')), tip.join('\n'));
	assert.ok(tip.some((line) => line.includes('+100')), tip.join('\n'));
	assert.ok(tip.includes('1 left out'), tip.join('\n'));
	assert.ok(tip.includes('Right-click to choose which quests count'), tip.join('\n'));
	assert.deepEqual(back, { total: 350, count: 2, left: 0, off: true });
});

test('with every ready quest left out the bar shows none, and the tooltip still offers the menu', () => {
	const [state, tip] = run(String.raw`
P.SetCounted(11, false); P.SetCounted(14, false)
emit({ total = P.total, left = P.left, shown = P.frame:IsShown() })
stub.RunScript(bar, "OnEnter")
emit(GameTooltip.lines)
`);
	assert.deepEqual(state, { total: 0, left: 2, shown: false });
	assert.ok(tip.includes('2 left out') && tip.includes('Right-click to choose which quests count'), tip.join('\n'));
});

test('a quest left out stays out after a /reload, and is forgotten once it leaves the log', () => {
	const [saved] = run(String.raw`
P.SetCounted(11, false)
emit(stub.serialize(PolestarCharDB))
`);
	const [reloaded, removed] = run(String.raw`
emit({ total = P.total, count = P.count, left = P.left, off = PolestarCharDB.questXPOff[11] == true })
q.log[11] = nil
stub.fire("QUEST_REMOVED", 11); stub.runTimers()
emit({ off = PolestarCharDB.questXPOff[11] == nil, left = P.left })
`, false, { saved: `PolestarCharDB = ${saved}` });
	assert.deepEqual(reloaded, { total: 100, count: 1, left: 1, off: true });
	assert.deepEqual(removed, { off: true, left: 0 });
});

test('a choice for a quest that left the log while Polestar was off goes at the next listing, not before the log is read', () => {
	const [kept, gone] = run(String.raw`
PolestarCharDB.questXPOff[99] = true
-- A log not read yet (no entries, as at login) forgets nothing.
local ids = q.ids
q.ids = {}
stub.fire("QUEST_DATA_LOAD_RESULT", 1, true); stub.runTimers()
emit({ kept = PolestarCharDB.questXPOff[99] == true })
q.ids = ids
stub.fire("QUEST_DATA_LOAD_RESULT", 1, true); stub.runTimers()
emit({ gone = PolestarCharDB.questXPOff[99] == nil })
`);
	assert.deepEqual([kept, gone], [{ kept: true }, { gone: true }]);
});

test('a quest log update allocates no more with a quest left out than without', () => {
	const [kib] = run(String.raw`
local function updates()
	for _ = 1, 50 do stub.fire("QUEST_LOG_UPDATE"); stub.runTimers() end
end
updates()
local _, plain = stub.alloc.measure(updates)
P.SetCounted(11, false)
updates()
local _, out = stub.alloc.measure(updates)
emit({ plain = plain, out = out, left = P.left })
`, false, { alloc: true });
	assert.equal(kib.left, 1);
	assert.ok(kib.out <= kib.plain + 0.1, `${kib.out} KiB with one left out, ${kib.plain} KiB without (50 updates)`);
});

test('hooks EllesmereUI Action Bars XP bar (EllesmereEAB_XPBar) for overlay, guide mark, tooltip, right-click, vertical fill, click-through, and Lite Mode', () => {
	const [attached, tip, menu, clickThrough, vertical, hidden, liteOff, liteBack] = run(String.raw`
MainStatusTrackingBarContainer:Hide()
local eui = CreateFrame("Frame", "EllesmereEAB_XPBar", UIParent)
eui:SetFrameStrata("MEDIUM")
eui:SetFrameLevel(10)
eui:SetSize(400, 18)
eui._bar = CreateFrame("StatusBar", "EllesmereEAB_XPBar_Bar", eui)
eui._bar:SetFrameLevel(11)
eui._bar:SetSize(398, 16)
eui._textHost = CreateFrame("Frame", nil, eui._bar)
eui._textHost:SetFrameLevel(13)
local euiClickThrough = false
eui.IsMouseClickEnabled = function() return not euiClickThrough end
eui:SetScript("OnEnter", function(self)
	if euiClickThrough then return end
	GameTooltip:SetOwner(self, "ANCHOR_CURSOR")
	GameTooltip:SetText("Experience")
	GameTooltip:AddDoubleLine("XP", "500 / 1,000 (50.0%)")
	GameTooltip:Show()
end)
eui:SetScript("OnLeave", function(self)
	if GameTooltip:GetOwner() == self then GameTooltip:Hide() end
end)

q.engine.levelTarget = 12
q.step({ { t = "level", level = 12 } })
P.Refresh()
local qf = P.frame
qf:SetSize(398, 16)
stub.RunScript(qf, "OnSizeChanged")
local mf = Polestar.QoL.XPMark.frame
local _, qRel = qf:GetPoint(1)
local _, mRel = mf:GetPoint(1)
local _, _, _, qLeft = qf.Tint:GetPoint(1)
emit({
	barMatch = Polestar.QoL.XPMark.Bar() == eui,
	qShown = qf:IsShown(),
	qParent = qf:GetParent() == eui,
	qSpansInner = qRel == eui._bar,
	qAboveBar = qf:GetFrameLevel() > eui._bar:GetFrameLevel(),
	qBelowText = qf:GetFrameLevel() < eui._textHost:GetFrameLevel(),
	qLeft = qLeft,
	qWidth = qf.Tint:GetWidth(),
	mShown = mf:IsShown(),
	mParent = mf:GetParent() == eui,
	mSpansInner = mRel == eui._bar,
	mAboveText = mf:GetFrameLevel() > eui._textHost:GetFrameLevel(),
	mText = mf.Label:GetText(),
})

GameTooltip:Hide()
stub.RunScript(eui, "OnEnter")
emit(GameTooltip.lines)

local W = Polestar.Widgets
local seen = {}
local show = W.ShowMenu
W.ShowMenu = function(owner, items, opts) seen[#seen + 1] = owner; return show(owner, items, opts) end
stub.RunScript(eui, "OnMouseUp", "LeftButton")
local leftClicks = #seen
stub.RunScript(eui, "OnMouseUp", "RightButton")
W.ShowMenu = show
emit({ leftClicks = leftClicks, opened = #seen, ownerMatch = seen[1] == eui })

-- Click-through mouseover mode: Ellesmere suppresses its tooltip and clicks are disabled,
-- so Polestar must not pop a fallback Experience tooltip either.
euiClickThrough = true
GameTooltip:Hide()
stub.RunScript(eui, "OnEnter")
emit({ tipShown = GameTooltip:IsShown() })
euiClickThrough = false

-- Vertical StatusBar orientation fills from bottom to top instead of left to right.
eui._bar.GetOrientation = function() return "VERTICAL" end
qf:SetSize(16, 200)
P.Refresh()
local _, _, _, vLeft, vBottom = qf.Tint:GetPoint(1)
emit({ vLeft = vLeft, vBottom = vBottom, vWidth = qf.Tint:GetWidth(), vHeight = qf.Tint:GetHeight() })
eui._bar.GetOrientation = nil
qf:SetSize(398, 16)
P.Refresh()

-- Hiding Ellesmere's bar hides both overlays; showing it again restores them via OnShow hook.
eui:Hide()
P.Refresh()
Polestar.QoL.XPMark.Refresh()
local whileHidden = { qShown = qf:IsShown(), mShown = mf:IsShown() }
eui:Show()
stub.runTimers()
emit({ whileHidden = whileHidden, afterShow = { qShown = qf:IsShown(), mShown = mf:IsShown() } })

-- Lite Mode suppresses both overlays immediately and restores them on Full Mode.
Polestar.SetLiteMode(true)
stub.runTimers()
emit({ qShown = qf:IsShown(), mShown = mf:IsShown() })
Polestar.SetLiteMode(false)
stub.runTimers()
emit({ qShown = qf:IsShown(), mShown = mf:IsShown() })

EllesmereEAB_XPBar, EllesmereEAB_XPBar_Bar = nil, nil
`);
	assert.deepEqual(attached, {
		barMatch: true,
		qShown: true,
		qParent: true,
		qSpansInner: true,
		qAboveBar: true,
		qBelowText: true,
		qLeft: 199,
		qWidth: 138.3,
		mShown: true,
		mParent: true,
		mSpansInner: true,
		mAboveText: true,
		mText: 'Guide: 12 (2 levels)',
	});
	assert.equal(tip[0], 'Experience');
	assert.ok(tip.some((line) => line.includes('Pending quest XP')));
	assert.ok(tip.includes('Right-click to choose which quests count'));
	assert.deepEqual(menu, { leftClicks: 0, opened: 1, ownerMatch: true });
	assert.deepEqual(clickThrough, { tipShown: false });
	assert.deepEqual(vertical, { vLeft: 2, vBottom: 100, vWidth: 12, vHeight: 69 });
	assert.deepEqual(hidden, {
		whileHidden: { qShown: false, mShown: false },
		afterShow: { qShown: true, mShown: true },
	});
	assert.deepEqual(liteOff, { qShown: false, mShown: false });
	assert.deepEqual(liteBack, { qShown: true, mShown: true });
});

test('hooks ElvUI, Bartender4, and NDui XP bars and ignores inactive ElvUI holders', () => {
	const [elvActive, elvInactive, bt4, ndui] = run(String.raw`
MainStatusTrackingBarContainer:Hide()
local W = Polestar.Widgets
local seen = {}
local show = W.ShowMenu
W.ShowMenu = function(owner, items, opts) seen[#seen + 1] = owner; return show(owner, items, opts) end

-- 1. ElvUI: ElvUI_ExperienceBarHolder + ElvUI_ExperienceBar
local elvHolder = CreateFrame("Frame", "ElvUI_ExperienceBarHolder", UIParent)
elvHolder:SetFrameStrata("MEDIUM")
elvHolder:SetFrameLevel(4)
local elvBar = CreateFrame("StatusBar", "ElvUI_ExperienceBar", elvHolder)
elvBar:SetFrameLevel(5)
elvHolder:SetScript("OnEnter", function(self)
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText("ElvUI Experience")
	GameTooltip:Show()
end)
P.Refresh()
P.frame:SetSize(300, 12)
stub.RunScript(P.frame, "OnSizeChanged")
local _, elvRel = P.frame:GetPoint(1)
GameTooltip:Hide()
stub.RunScript(elvHolder, "OnEnter")
local elvTip = GameTooltip.lines
stub.RunScript(elvHolder, "OnMouseUp", "RightButton")
emit({
	shown = P.frame:IsShown(),
	parentMatch = P.frame:GetParent() == elvHolder,
	fillMatch = elvRel == elvBar,
	aboveFill = P.frame:GetFrameLevel() > elvBar:GetFrameLevel(),
	hasPending = table.concat(elvTip, "\n"):find("Pending quest XP", 1, true) ~= nil,
	menuOwner = seen[#seen] == elvHolder,
})
-- When ElvUI hides its Experience StatusBar, holder hover/right-click stays quiet.
elvBar:Hide()
P.Refresh()
local prevMenus = #seen
GameTooltip:Hide()
stub.RunScript(elvHolder, "OnEnter")
local inactiveTip = table.concat(GameTooltip.lines, "\n")
stub.RunScript(elvHolder, "OnMouseUp", "RightButton")
emit({ shown = P.frame:IsShown(), hasPending = inactiveTip:find("Pending quest XP", 1, true) ~= nil, menusAdded = #seen - prevMenus })
elvHolder:Hide()
ElvUI_ExperienceBarHolder, ElvUI_ExperienceBar = nil, nil

-- 2. Bartender4: BT4StatusTrackingBarManager
local bt4Mgr = CreateFrame("Frame", "BT4StatusTrackingBarManager", UIParent)
local bt4Cont = CreateFrame("Frame", nil, bt4Mgr)
local bt4Bar = CreateFrame("Frame", nil, bt4Cont)
bt4Bar:SetFrameLevel(2)
bt4Bar.StatusBar = CreateFrame("StatusBar", nil, bt4Bar)
bt4Bar.OverlayFrame = CreateFrame("Frame", nil, bt4Bar)
bt4Bar.OverlayFrame:SetFrameLevel(5)
bt4Bar:SetScript("OnEnter", function(self)
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText("BT4 Experience")
	GameTooltip:Show()
end)
bt4Cont.bars = { [StatusTrackingBarInfo.BarsEnum.Experience] = bt4Bar }
bt4Mgr.barContainers = { bt4Cont }
P.Refresh()
P.frame:SetSize(500, 11)
stub.RunScript(P.frame, "OnSizeChanged")
GameTooltip:Hide()
stub.RunScript(bt4Bar, "OnEnter")
local bt4Tip = GameTooltip.lines
stub.RunScript(bt4Bar, "OnMouseUp", "RightButton")
emit({
	shown = P.frame:IsShown(),
	parentMatch = P.frame:GetParent() == bt4Bar,
	belowOverlay = P.frame:GetFrameLevel() < bt4Bar.OverlayFrame:GetFrameLevel(),
	hasPending = table.concat(bt4Tip, "\n"):find("Pending quest XP", 1, true) ~= nil,
	menuOwner = seen[#seen] == bt4Bar,
})
bt4Mgr:Hide()
BT4StatusTrackingBarManager = nil

-- 3. NDui: NDuiExpRepBar
local nduiBar = CreateFrame("StatusBar", "NDuiExpRepBar", UIParent)
nduiBar:SetFrameLevel(3)
nduiBar:SetScript("OnEnter", function(self)
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText("NDui Experience")
	GameTooltip:Show()
end)
P.Refresh()
P.frame:SetSize(180, 6)
stub.RunScript(P.frame, "OnSizeChanged")
GameTooltip:Hide()
stub.RunScript(nduiBar, "OnEnter")
local nduiTip = GameTooltip.lines
stub.RunScript(nduiBar, "OnMouseUp", "RightButton")
emit({
	shown = P.frame:IsShown(),
	parentMatch = P.frame:GetParent() == nduiBar,
	aboveBar = P.frame:GetFrameLevel() > nduiBar:GetFrameLevel(),
	hasPending = table.concat(nduiTip, "\n"):find("Pending quest XP", 1, true) ~= nil,
	menuOwner = seen[#seen] == nduiBar,
})
W.ShowMenu = show
NDuiExpRepBar = nil
`);
	assert.deepEqual(elvActive, {
		shown: true, parentMatch: true, fillMatch: true, aboveFill: true, hasPending: true, menuOwner: true,
	});
	assert.deepEqual(elvInactive, { shown: false, hasPending: false, menusAdded: 0 });
	assert.deepEqual(bt4, {
		shown: true, parentMatch: true, belowOverlay: true, hasPending: true, menuOwner: true,
	});
	assert.deepEqual(ndui, {
		shown: true, parentMatch: true, aboveBar: true, hasPending: true, menuOwner: true,
	});
});

test('discovers EllesmereEAB_XPBar created on its post-login timer without waiting for an XP event', () => {
	const [beforeTimer, afterTimer] = runAddon({
		stubs: ['stub_qol.lua'],
		before: before + String.raw`
C_AddOns = C_AddOns or {}
local origLoaded = C_AddOns.IsAddOnLoaded
C_AddOns.IsAddOnLoaded = function(name)
	if name == "EllesmereUIActionBars" then return true, true end
	return origLoaded and origLoaded(name)
end
`,
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] }],
		login: false,
		script: String.raw`
local q, P = stub.qol, Polestar.QoL.QuestXP
q.xpBar()
MainStatusTrackingBarContainer:Hide()
stub.login()
-- EllesmereUIActionBars builds EllesmereEAB_XPBar 0.5s after PLAYER_LOGIN.
local b0 = Polestar.QoL.XPMark.Bar()
emit({ barVisible = b0 ~= nil and b0:IsVisible() or false, qShown = P.frame ~= nil and P.frame:IsShown() })
local eui = CreateFrame("Frame", "EllesmereEAB_XPBar", UIParent)
eui._bar = CreateFrame("StatusBar", "EllesmereEAB_XPBar_Bar", eui)
eui._textHost = CreateFrame("Frame", nil, eui._bar)
eui._textHost:SetFrameLevel(13)
stub.advance(1.1)
if P.frame then P.frame:SetSize(398, 16); stub.RunScript(P.frame, "OnSizeChanged") end
emit({ bar = Polestar.QoL.XPMark.Bar() == eui, qShown = P.frame ~= nil and P.frame:IsShown(), parent = P.frame ~= nil and P.frame:GetParent() == eui })
EllesmereEAB_XPBar, EllesmereEAB_XPBar_Bar = nil, nil
`,
	}).emitted;
	assert.deepEqual(beforeTimer, { barVisible: false, qShown: false });
	assert.deepEqual(afterTimer, { bar: true, qShown: true, parent: true });
});
