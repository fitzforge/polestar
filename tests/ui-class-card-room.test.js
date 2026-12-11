'use strict';
// The heads-up card (UI/ClassToast.lua) and the guide window share the
// height cap: the card sits a small gap off the window's edge, counts against
// ui.maxHeight while it shows, and the goals area under the cap scrolls in
// whole rows (UI/GuideFrame.lua). Against the real Core + Theme + UI manifests
// and the fake Engine (tests/lua/stub_ui.lua).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const PRE = `
uistub.install()
stub.login()
local GF = Polestar.UI.GuideFrame
local CT = Polestar.UI.ClassToast
-- A heads-up as the dungeon one says it (UI/DungeonToast.lua).
local CARD = { head = "LEVEL 18 · DUNGEON", title = "Ragefire Chasm is open to you", giver = "4 quests to pick up · Orgrimmar",
	icon = "Interface\\\\Icons\\\\INV_Misc_QuestionMark", iconColor = "dungeon", titleColor = "text",
	act = { label = "Pick up the quests", run = function() end }, quiet = true }
local F = PolestarGuideFrame
GetSpellTexture = function(id) return "Interface\\\\Icons\\\\spell-" .. id end
Polestar.Compat.GetMapName = function(id) return ({ [1411] = "Durotar", [1454] = "Orgrimmar" })[id] end
IsPlayerSpell = function() return false end
GetItemCount = function() return 0 end
Polestar.Compat.IsQuestCompleted = function() return false end
Polestar.Compat.IsOnQuest = function() return false end
local function G(t, f) f.t = t; return f end
local function q(t, id, title, npc, status) return G(t, { verb = t == "accept" and "Accept" or "Turn in", subject = title, subjectKind = "quest", quest = id, npcName = npc, status = status or "pending" }) end
local function add(g) uistub.guides[g.id] = g; table.insert(uistub.order, g.id) end
add({ id = "test/class/warlock", pack = "guides", title = "Warlock demons", category = "Class", classes = { "WARLOCK" }, minLevel = 1, maxLevel = 30,
	zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = {
	{ title = "Ophek", goals = { q("accept", 1506, "Gan'rul's Summons", "Ophek") } },
	{ title = "Creature of the Void", goals = { q("turnin", 1506, "Gan'rul's Summons", "Gan'rul Bloodeye") } },
} })
-- A busy step: goals of mixed heights (one wraps), so a fixed scroll step lands mid-row.
local busy = {}
for i = 1, 14 do
	local subject = i % 4 == 0 and ("Scorpid Worker of the long dry gully past the ridge " .. i) or ("Mottled Boar " .. i)
	busy[#busy + 1] = G("kill", { verb = "Kill", subject = subject, subjectKind = "npc", npc = 3098 + i, progress = { cur = 0, max = 8 }, status = i == 12 and "active" or "pending" })
end
add({ id = "test/durotar", pack = "guides", title = "Durotar", faction = "Horde", category = "Leveling", minLevel = 1, maxLevel = 12,
	zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = { { title = "Valley of Trials", goals = busy } } })
uistub.player.class, uistub.player.race, uistub.player.faction, uistub.player.level = "WARLOCK", "Orc", "Horde", 10
Polestar.Set("ui.wholeStep", true)
Polestar.Set("ui.maxHeight", 0.4)
uistub.setGuide("test/durotar", 1)
stub.advance(1)
local goals = GF.parts.goals
-- Every item top of the goals area, as a set.
local function tops()
	local out = {}
	for _, f in ipairs(GF.CardItems()) do out[#out + 1] = GF.ItemTop(f) end
	return out
end
local function onTop(y)
	for _, t in ipairs(tops()) do if math.abs(t - y) < 0.5 then return true end end
	return false
end
`;

function run(script) {
	return runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: PRE + script,
	}).emitted;
}

test('the heads-up card sits a gap off the window edge and counts against the height cap only while it shows', () => {
	const [before, shown, gone] = run(`
		emit({ h = F:GetHeight(), cap = GF.CapHeight(), over = goals.psOver })
		CT.ShowCard(CARD)
		stub.advance(1)
		local point, rel, relPoint, x, y = CT.frame:GetPoint(1)
		emit({ shown = CT.frame:IsShown(), side = CT.side, point = point, relPoint = relPoint, y = y, rel = rel == F,
			card = CT.frame:GetHeight(), h = F:GetHeight(), cap = GF.CapHeight() })
		CT.frame.Later:Click()
		stub.advance(1)
		emit({ shown = CT.frame:IsShown(), h = F:GetHeight() })`);
	assert.equal(before.over, true, 'the busy step is over the cap');
	assert.ok(before.h <= before.cap + 0.5, `the window keeps to the cap: ${JSON.stringify(before)}`);
	assert.equal(shown.shown, true, JSON.stringify(shown));
	assert.equal(shown.rel, true, 'the card is anchored to the window');
	if (shown.side === 'above') {
		assert.deepEqual([shown.point, shown.relPoint], ['BOTTOMLEFT', 'TOPLEFT']);
		assert.ok(shown.y >= 4, `a gap above the window, not an overlap: ${shown.y}`);
	} else {
		assert.deepEqual([shown.point, shown.relPoint], ['TOPLEFT', 'BOTTOMLEFT']);
		assert.ok(shown.y <= -4, `a gap below the window, not an overlap: ${shown.y}`);
	}
	const together = shown.h + Math.abs(shown.y) + shown.card;
	assert.ok(together <= shown.cap + 0.5, `window, gap and card keep to the cap together: ${together} > ${shown.cap}`);
	assert.ok(shown.h < before.h - 0.5, 'the goals give up the room the card takes');
	assert.equal(gone.shown, false);
	assert.ok(Math.abs(gone.h - before.h) < 0.5, `dismissed, the window takes its room back: ${JSON.stringify(gone)}`);
});

// Super compact's goal bar (GF.PillBare): the card on the window is text on the world, as the window's lines are
// (only the goal stands on a ground), the window's art and its stripe gone, the Pill bar on or off; on its own
// spot, or out of super compact, it keeps its look.
test('in super compact the heads-up card on the window is bare text; on its own spot it keeps its look', () => {
	const [out] = run(`
		local function look()
			local c = CT.frame
			local p = rawget(c, "psPill")
			return { pill = p ~= nil and p.rim.top:IsShown(), bare = c.psBare or false, stripe = c.Stripe:IsShown() }
		end
		CT.ShowCard(CARD)
		stub.advance(1)
		local res = { plain = look() }
		Polestar.Set("ui.minimal", true)
		Polestar.Set("ui.minimalPill", true)
		stub.advance(1)
		res.pill = look()
		Polestar.Set("toasts.headsup.place", "free")
		CT.Place(false)
		res.free = look()
		Polestar.Set("toasts.headsup.place", "above")
		CT.Place(false)
		res.back = look()
		Polestar.Set("ui.minimalPill", false)
		stub.advance(1)
		res.slim = look()
		Polestar.Set("ui.minimal", false)
		stub.advance(1)
		res.full = look()
		emit(res)`);
	assert.deepEqual([out.plain.pill, out.plain.bare], [false, false], 'the full window: the card in its own look');
	assert.deepEqual(out.pill, { pill: false, bare: true, stripe: false }, 'the pill bar: no pill, no window art, no stripe');
	assert.deepEqual(out.free, out.plain, 'on its own spot: its own look');
	assert.deepEqual(out.back, out.pill, 'back on the window: bare again');
	assert.deepEqual(out.slim, out.pill, 'the square bar: bare text too');
	assert.deepEqual(out.full, out.plain, 'out of super compact: its own look again, without a new placing');
});

// A skin's card hook draws marks of its own over the card (Hairline's corner ticks, Sheen's glass). On the bare
// card they stand over the world with the ground gone, so they come off with it; out of super compact they are
// drawn again, not left off until the next theme change. A skin with no window painter (Hairline) leaves them
// where the hook drew them; one whose painter hides its pieces on a bare frame (Sheen, Umbra) lost them for good.
test('a skin\'s card marks come off the bare heads-up card and are drawn again with the ground', () => {
	const [out] = run(`
		local T = Polestar.Theme
		local function hook(frame)
			local own = T.SkinKit.store(frame)
			if not own.mark then
				own.mark = frame:CreateTexture(nil, "OVERLAY")
				own.mark:SetTexture(T.Media("white"))
			end
			own.mark:Show()
		end
		T.RegisterSkin("marked", { name = "Marked", addon = "Test_Marked", api = 2, base = "polestar", hooks = { card = hook } })
		T.RegisterSkin("glazed", { name = "Glazed", addon = "Test_Glazed", api = 2, base = "polestar", hooks = { card = hook },
			paint = { window = function(frame, base, kit)
				base(frame)
				if frame.psBare then kit.bare(frame) end
			end } })
		local function mark()
			local own = T.SkinKit.store(CT.frame)
			return own.mark ~= nil and own.mark:IsShown()
		end
		local res = {}
		for _, skin in ipairs({ "marked", "glazed" }) do
			Polestar.Set("ui.minimal", false)
			Polestar.Set("ui.skin", skin)
			stub.advance(0.3)
			CT.ShowCard(CARD)
			stub.advance(1)
			local r = { plain = mark() }
			Polestar.Set("ui.minimal", true)
			Polestar.Set("ui.minimalPill", true)
			stub.advance(1)
			r.bare, r.isBare = mark(), CT.frame.psBare or false
			Polestar.Set("ui.minimal", false)
			stub.advance(1)
			r.back = mark()
			r.failed = T.SkinInfo(skin).failed or false
			res[skin] = r
		end
		emit(res)`);
	for (const skin of ['marked', 'glazed']) {
		const r = out[skin];
		assert.equal(r.plain, true, `${skin}: the full window, the skin marks the card`);
		assert.deepEqual([r.isBare, r.bare], [true, false], `${skin}: the bare card has no marks`);
		assert.equal(r.back, true, `${skin}: out of super compact the marks are back`);
		assert.equal(r.failed, false, `${skin}: no hook failed`);
	}
});

// The compact card (toasts.headsup.compact): a long action label is cut short at 45% of the card, so the title
// keeps the rest of the line; a short one keeps its own width.
test('the compact heads-up card caps a long button and leaves a short one as it is', () => {
	const [out] = run(`
		Polestar.Set("toasts.headsup.compact", true)
		local function show(label)
			local card = {}
			for k, v in pairs(CARD) do card[k] = v end
			card.act = { label = label, run = function() end }
			CT.ShowCard(card)
			stub.advance(1)
			return { w = CT.frame.Act:GetWidth(), card = CT.frame:GetWidth(), label = CT.frame.Act.Label:GetWidth() }
		end
		local res = { long = show("Show me the auctioneer and the rest of the long way there") }
		CT.frame.Later:Click()
		stub.advance(1)
		res.short = show("Go")
		emit(res)`);
	const cap = Math.floor(out.long.card * 0.45);
	assert.ok(out.long.w <= cap, `a long label is cut short at 45% of the card (${out.long.w} > ${cap})`);
	assert.ok(out.long.label > 0 && out.long.label < out.long.w, `its label fits inside the button (${out.long.label} / ${out.long.w})`);
	assert.ok(out.short.w < cap && out.short.w > 0, `a short label keeps its own width (${out.short.w})`);
});

// On super compact's window the compact card's action is the accent link (as the window's notices show theirs),
// cut short as the button is; on its own spot, or off super compact, the gold button again.
test("on super compact's window the compact card's action is a link; elsewhere the gold button", () => {
	const [out] = run(`
		Polestar.Set("toasts.headsup.compact", true)
		local function look()
			local l = CT.frame.ActLink
			return { button = CT.frame.Act:IsShown(), link = l:IsShown(), text = l.Label:GetText(), w = l:GetWidth(),
				card = CT.frame:GetWidth() }
		end
		local card = {}
		for k, v in pairs(CARD) do card[k] = v end
		card.act = { label = "Show me the auctioneer and the rest of the long way there", run = function() end }
		CT.ShowCard(card)
		stub.advance(1)
		local res = { plain = look() }
		Polestar.Set("ui.minimal", true)
		stub.advance(1)
		res.mini = look()
		Polestar.Set("toasts.headsup.place", "free")
		stub.advance(1)
		res.free = look()
		emit(res)`);
	assert.deepEqual([out.plain.button, out.plain.link], [true, false], 'the full window: the gold button');
	assert.deepEqual([out.mini.button, out.mini.link, out.mini.text], [false, true, 'Show me the auctioneer and the rest of the long way there'], 'super compact: the link, the same words');
	assert.ok(out.mini.w <= Math.floor(out.mini.card * 0.45), `cut short at 45% of the card (${out.mini.w} / ${out.mini.card})`);
	assert.deepEqual([out.free.button, out.free.link], [true, false], 'on its own spot: the gold button again');
});

test('under the cap the goals scroll in whole rows: every stop and the last one start on a row', () => {
	const [first, stops] = run(`
		local last = goals.psContentH - goals.psViewH
		emit({ over = goals.psOver, scroll = goals:GetVerticalScroll(), onTop = onTop(goals:GetVerticalScroll()), last = last, lastOnTop = onTop(last) })
		local seen = {}
		stub.RunScript(goals, "OnMouseWheel", 1)
		for i = 1, 6 do
			stub.RunScript(goals, "OnMouseWheel", -1)
			local s = goals:GetVerticalScroll()
			seen[#seen + 1] = { s = s, onTop = onTop(s) or math.abs(s - last) < 0.5 }
		end
		for i = 1, 6 do
			stub.RunScript(goals, "OnMouseWheel", 1)
			local s = goals:GetVerticalScroll()
			seen[#seen + 1] = { s = s, onTop = onTop(s) }
		end
		emit(seen)`);
	assert.equal(first.over, true, JSON.stringify(first));
	assert.ok(first.scroll > 0, 'scrolled down to the current goal');
	assert.equal(first.onTop, true, `the current goal's scroll starts on a row: ${JSON.stringify(first)}`);
	assert.equal(first.lastOnTop, true, `the last stop starts on a row: ${JSON.stringify(first)}`);
	for (const s of stops) assert.equal(s.onTop, true, `every wheel stop starts on a row: ${JSON.stringify(stops)}`);
	assert.ok(stops.some((s, i) => i > 0 && s.s !== stops[i - 1].s), 'the wheel moves');
});

test('with Grow upward the window still ends exactly at the top of the screen, not on the last whole row (#666)', () => {
	const out = run(`
		Polestar.Set("ui.maxHeight", 0.9)
		Polestar.Set("ui.growUp", true)
		Polestar.Set("ui.barsBottom", true)
		Polestar.Set("ui.pos", { 1500, 100 })
		local full = F:GetHeight()
		local top = UIParent:GetTop()
		-- Walk the pin up so the screen's top is what limits the window, at
		-- every offset a wrapped row could cut it short.
		local worst = 0
		for d = 10, 60 do
			Polestar.Set("ui.pos", { 1500, top - full + d })
			local _, _, _, _, y = F:GetPoint(1)
			worst = math.max(worst, math.abs(F:GetHeight() - (top - y)))
		end
		emit({ full = full, worst = worst })`)[0];
	assert.equal(out.worst, 0, `the window ends at the top of the screen: ${JSON.stringify(out)}`);
});

test('while the goals scroll, they take no click on the scroll bar\'s strip, so the bar stays draggable; a step that fits gives it back', () => {
	const [over, fits] = run(`
		local function strips()
			local out = {}
			for _, f in ipairs(GF.CardItems()) do out[#out + 1] = (f.hitInsets or { 0, 0 })[2] end
			return out
		end
		emit({ over = goals.psOver, room = Polestar.Widgets.ScrollBarRoom(goals), strips = strips() })
		Polestar.Set("ui.maxHeight", 0.9)
		uistub.setGuide(uistub.elwynn, 3)
		stub.advance(1)
		emit({ over = goals.psOver, n = #strips(), strips = strips() })`);
	assert.equal(over.over, true);
	assert.ok(over.room > 0);
	for (const s of over.strips) assert.equal(s, over.room, JSON.stringify(over));
	assert.equal(fits.over, false);
	assert.ok(fits.n > 0, JSON.stringify(fits));
	for (const s of fits.strips) assert.equal(s, 0, JSON.stringify(fits));
});

// Placed under the window, the card stands clear of what the layout hangs
// there (F.psBelow, GF.Below: Atlas's Journey card, its cards with
// guideWindow.cardsPlace "below", #4269), not over it.
test('under the window the heads-up card stands clear of the layout\'s room below it', () => {
	const [plain, room, grown] = run(`
		Polestar.Set("toasts.headsup.place", "below")
		-- Room under the window for the card and the layout's parts.
		F.y = 600
		CT.ShowCard(CARD)
		stub.advance(1)
		local function at()
			local point, rel, relPoint, _, y = CT.frame:GetPoint(1)
			return { side = CT.side, point = point, relPoint = relPoint, rel = rel == F, y = y, reserved = CT.Reserved() }
		end
		CT.Place()
		emit(at())
		F.psBelow = 120
		CT.Place()
		emit(at())
		-- The layout's room grows (more cards): a layout pass moves the card on.
		F.psBelow = 200
		GF.Layout()
		emit(at())`);
	assert.equal(plain.side, 'below', JSON.stringify(plain));
	assert.equal(room.side, 'below', JSON.stringify(room));
	assert.equal(room.rel, true);
	assert.ok(room.y <= plain.y - 120 + 0.5, `the card under the layout's room: ${JSON.stringify({ plain, room })}`);
	assert.equal(room.reserved, plain.reserved, 'the cap counts the card\'s own room, not the layout\'s');
	assert.ok(Math.abs(grown.y - (room.y - 80)) < 0.5, `a layout pass follows the room: ${JSON.stringify({ room, grown })}`);
});
