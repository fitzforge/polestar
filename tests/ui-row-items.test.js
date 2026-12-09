'use strict';
// The item a guide row names (#4991, UI/RowItems.lua): its icon, its tooltip, its link, and a click on a Use row's
// icon that uses it through a secure button, in and out of combat. Real UI + QoL's combat protection (a protected
// call on a secure frame in combat is an error) against the UI Engine contract (tests/lua/stub_ui.lua).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// Step 3 of the sample Elwynn guide gets a Use row (the Toxin Extractor, item 900); the client knows the items'
// icons and counts what the test puts in the bags (q.have).
const HELPERS = `
local GF, RI, q, C = Polestar.UI.GuideFrame, Polestar.UI.RowItems, stub.qol, Polestar.Compat
local F = PolestarGuideFrame
q.have = {}
C.ItemIcon = function(id) return "item" .. id end
C.GetItemCount = function(id) return q.have[id] or 0 end
function IsModifiedClick(kind) return stub.keys.shift and (kind == nil or kind == "CHATLINK") or false end
local linked = {}
Polestar.Widgets.ItemClick = function(id) linked[#linked + 1] = id; return true end
local step = uistub.guides[uistub.elwynn].steps[3]
table.insert(step.goals, 4, { t = "use", verb = "Use", subject = "Toxin Extractor", subjectKind = "item", item = 900, quest = 7,
	text = "Use Toxin Extractor", progress = { cur = 0, max = 5 }, map = 1429, x = 47.0, y = 36.0, status = "active" })
local function settle() stub.advance(0.1) end
local function rowFor(subject)
	for _, row in ipairs(GF.rows) do if row:IsShown() and row.psGoal and row.psGoal.subject == subject then return row end end
end
local function shown()
	local out = {}
	for _, b in ipairs(RI.buttons) do if b:IsShown() then out[#out + 1] = b end end
	return out
end
local function callCount(name)
	local n = 0
	for _, c in ipairs(uistub.calls) do if c[1] == name then n = n + 1 end end
	return n
end
local function tipText() return table.concat(GameTooltip.lines or {}, " / ") end
local function hover(f) stub.RunScript(f, "OnEnter") end
-- The client's order: PLAYER_REGEN_DISABLED comes before the lockdown, PLAYER_REGEN_ENABLED after it.
local function fightStarts() stub.fire("PLAYER_REGEN_DISABLED"); stub.inCombat = true end
local function fightEnds() stub.inCombat = false; stub.fire("PLAYER_REGEN_ENABLED") end
local function postClick(b, mouse) stub.RunScript(b, "PostClick", mouse, false) end
`;

function run(script, { stubs = [] } = {}) {
	return runAddon({
		stubs: ['stub_ui.lua', 'stub_qol.lua', ...stubs],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `uistub.install()\nstub.login()\n${HELPERS}\n${script}`,
	}).emitted;
}

test('Use and collect rows wear their item\'s icon and tooltip; one not in the bags is greyed, says so, and its click does nothing', () => {
	const [out] = run(`
		uistub.setGuide(uistub.elwynn, 3)
		settle()
		local use, collect = rowFor("Toxin Extractor"), rowFor("Tough Wolf Meat")
		hover(use.ItemHit)
		local tip = tipText()
		local aimed = callCount("AimGoal")
		q.mouseClick(use.ItemHit)
		local after = callCount("AimGoal")
		q.mouseClick(collect.ItemHit)
		local plain = function(s) return (s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") end
		local missing = { icon = use.Icon:GetTexture(), grey = use.Icon.desaturated, alpha = use.Icon:GetAlpha(), hit = use.ItemHit:IsShown(),
			sub = use.Sub:IsShown() and plain(use.Sub:GetText()) or false }
		local collectSub = collect.Sub:GetText() or ""
		-- The item arrives: the icon lights up and the line goes.
		q.have[900] = 1
		stub.fire("BAG_UPDATE_DELAYED")
		use = rowFor("Toxin Extractor")
		local arrived = { grey = use.Icon.desaturated, alpha = use.Icon:GetAlpha(), sub = use.Sub:IsShown() and plain(use.Sub:GetText()) or false }
		emit({ use = missing, arrived = arrived, collectSays = collectSub:find("Not in your bags", 1, true) ~= nil,
			collect = { icon = collect.Icon:GetTexture(), grey = collect.Icon.desaturated },
			kill = rowFor("Kobold Vermin").Icon:GetTexture(), tip = tip, buttons = #shown(), ran = #q.ran,
			useClickAims = after - aimed, collectClickAims = callCount("AimGoal") - after })`);
	assert.equal(out.use.icon, 'item900');
	assert.equal(out.use.grey, true);
	assert.ok(Math.abs(out.use.alpha - 0.45) < 0.001, 'greyed and faint');
	assert.equal(out.use.hit, true);
	assert.match(out.use.sub, /^Not in your bags/, 'the Use row says it under its line');
	assert.equal(out.arrived.grey, false);
	assert.equal(out.arrived.alpha, 1);
	assert.ok(!out.arrived.sub || !/Not in your bags/.test(out.arrived.sub), 'the line goes with the item in the bags');
	assert.equal(out.collectSays, false, 'a collect row does not: collecting it is the goal');
	assert.deepEqual(out.collect, { icon: 'item750', grey: true });
	assert.match(out.kill, /icon-kill$/, 'a kill keeps its verb glyph');
	assert.match(out.tip, /Not in your bags/);
	assert.match(out.tip, /Shift-click: link in chat\./);
	assert.doesNotMatch(out.tip, /Click to use it/);
	assert.equal(out.buttons, 0, 'no secure button over an item not in the bags');
	assert.equal(out.ran, 0);
	assert.equal(out.useClickAims, 0, 'a click on the greyed icon does nothing');
	assert.equal(out.collectClickAims, 1, 'a collect\'s icon does not use its item: the click is the row\'s');
});

test('with the item in the bags the icon\'s secure button uses it; right-click, shift-click and the rest of the row keep theirs', () => {
	const [out] = run(`
		q.have[900] = 3
		uistub.setGuide(uistub.elwynn, 3)
		settle()
		local row = rowFor("Toxin Extractor")
		local grey = row.Icon.desaturated
		hover(row.ItemHit)
		local b = shown()[1]
		local attrs = b and { type = b:GetAttribute("type1"), item = b:GetAttribute("item1"), level = b:GetFrameLevel() > row.ItemHit:GetFrameLevel(),
			root = select(2, b:GetPoint(1)) == UIParent, owner = GameTooltip.owner == b }
		local tip = tipText()
		local aimed = callCount("AimGoal")
		q.mouseClick(b)
		local used = { ran = q.ran[1], aims = callCount("AimGoal") - aimed }
		stub.keys.shift = true
		postClick(b, "LeftButton")
		row:GetScript("OnClick")(row, "LeftButton")
		stub.keys.shift = false
		postClick(b, "RightButton")
		local menu = PolestarMenu and PolestarMenu:IsShown() or false
		stub.RunScript(b, "OnLeave")
		local left = #shown()
		row:GetScript("OnClick")(row, "LeftButton")
		emit({ grey = grey, attrs = attrs, tip = tip, used = used, linked = linked, menu = menu, left = left, rowAims = callCount("AimGoal") - aimed })`);
	assert.equal(out.grey, false);
	assert.deepEqual(out.attrs, { type: 'item', item: 'item:900', level: true, root: true, owner: true });
	assert.match(out.tip, /Click to use it\./);
	assert.doesNotMatch(out.tip, /Not in your bags/);
	assert.deepEqual(out.used, { ran: ['item', 'item:900'], aims: 0 }, 'the click uses the item and leaves the arrow');
	assert.deepEqual(out.linked, [900, 900], 'shift-click on the icon and on the name link the item, not the quest');
	assert.equal(out.menu, true, 'a right-click on the icon is the row\'s menu');
	assert.equal(out.left, 0, 'out of combat the button goes with the pointer');
	assert.equal(out.rowAims, 1, 'a click on the rest of the row points the arrow');
});

test('in a fight the Use row\'s button stays and uses the item; once the row moves on it is blocked; no protected call in combat', () => {
	const [out] = run(`
		q.have[900] = 3
		uistub.setGuide(uistub.elwynn, 3)
		settle()
		local row = rowFor("Toxin Extractor")
		fightStarts()
		local b = shown()[1]
		local placed = b and b.psHit == row.ItemHit
		q.mouseClick(b)
		local ran = #q.ran
		-- Kills count in the fight: the same row repaints, the button stays usable.
		uistub.goal(3, 4).progress = { cur = 2, max = 5 }
		uistub.update()
		settle()
		local blockedSame = b.psBlock ~= nil and b.psBlock:IsShown()
		-- The step moves on in the fight: the icon under the button is no longer the Toxin Extractor's.
		uistub.setStep(4)
		settle()
		local blocked = b.psBlock ~= nil and b.psBlock:IsShown()
		local level = blocked and b.psBlock:GetFrameLevel() > b:GetFrameLevel()
		fightEnds()
		settle()
		emit({ placed = placed, ran = ran, blockedSame = blockedSame, blocked = blocked, level = level,
			after = #shown(), blockAfter = b.psBlock ~= nil and b.psBlock:IsShown() })`);
	assert.equal(out.placed, true, 'the button covers the icon before the lockdown');
	assert.equal(out.ran, 1, 'the click in the fight uses the item');
	assert.equal(out.blockedSame, false);
	assert.equal(out.blocked, true, 'a stale button is covered');
	assert.equal(out.level, true);
	assert.equal(out.after, 0, 'the fight over, the buttons go back to the pointer');
	assert.equal(out.blockAfter, false);
});

test('a click on a blocked button reaches the row now under it, never the old item', () => {
	const [out] = run(`
		q.have[900] = 3
		uistub.setGuide(uistub.elwynn, 3)
		settle()
		fightStarts()
		local b = shown()[1]
		uistub.setStep(4)
		settle()
		local row = rowFor("Kobold Camp Cleanup")
		row.IsMouseOver = function() return true end
		local aimed = callCount("AimGoal")
		b.psBlock:Click("LeftButton")
		emit({ ran = #q.ran, aims = callCount("AimGoal") - aimed })`);
	assert.deepEqual(out, { ran: 0, aims: 1 });
});

test('a fight already locked down, or a window that hides in combat, makes no button; the icon\'s click is the row\'s until the fight ends', () => {
	const [out] = run(`
		q.have[900] = 3
		uistub.setGuide(uistub.elwynn, 3)
		settle()
		local row = rowFor("Toxin Extractor")
		q.combat(true)
		hover(row.ItemHit)
		local during = #shown()
		local aimed = callCount("AimGoal")
		q.mouseClick(row.ItemHit)
		local aims = callCount("AimGoal") - aimed
		q.combat(false)
		Polestar.Set("ui.combat", "hide")
		fightStarts()
		local hidden = #shown()
		fightEnds()
		emit({ during = during, ran = #q.ran, aims = aims, hidden = hidden })`);
	assert.deepEqual(out, { during: 0, ran: 0, aims: 1, hidden: 0 });
});

test('the accept of a quest an item starts uses the item from its icon; the collect standing for it shows the item greyed', () => {
	const [out] = run(`
		local s = uistub.guides[uistub.elwynn].steps[3]
		s.goals = {
			{ t = "collect", verb = "Collect", subject = "Shadumbra's Head", subjectKind = "item", item = 16304, starterOf = 2,
				starter = { item = "Shadumbra's Head" }, text = "Kill Shadumbra for Shadumbra's Head", status = "active", map = 1429, x = 40, y = 40 },
			{ t = "accept", verb = "Accept", subject = "Shadumbra's Head", subjectKind = "quest", quest = 24, item = 16304, folded = true, status = "active" },
		}
		uistub.setGuide(uistub.elwynn, 3)
		settle()
		local before = { icon = rowFor("Shadumbra's Head").Icon:GetTexture(), grey = rowFor("Shadumbra's Head").Icon.desaturated, use = rowFor("Shadumbra's Head").ItemHit.psUse }
		q.have[16304] = 1
		s.goals[1].status, s.goals[1].folded, s.goals[1].starterOf = "done", true, nil
		s.goals[2].folded, s.goals[2].starter = nil, { item = "Shadumbra's Head", held = true }
		uistub.update()
		settle()
		local row = rowFor("Shadumbra's Head")
		hover(row.ItemHit)
		local b = shown()[1]
		emit({ before = before, icon = row.Icon:GetTexture(), item = b and b:GetAttribute("item1") })`);
	assert.deepEqual(out.before, { icon: 'item16304', grey: true, use: false });
	assert.equal(out.icon, 'item16304');
	assert.equal(out.item, 'item:16304', 'a click on the icon right-clicks the item: the quest opens');
});

test('the compact window\'s rows use the item the same way', () => {
	const [out] = run(`
		q.have[900] = 1
		Polestar.Set("ui.compact", true)
		uistub.setGuide(uistub.elwynn, 3)
		settle()
		local row = rowFor("Toxin Extractor")
		hover(row.ItemHit)
		q.mouseClick(shown()[1])
		emit({ icon = row.Icon:GetTexture(), ran = q.ran[1] })`);
	assert.deepEqual(out, { icon: 'item900', ran: ['item', 'item:900'] });
});

test('gamepad focus mode: A on a Use row clicks that row\'s own item button; with the item gone, A points the arrow', () => {
	const [out] = run(`
		q.have[900] = 2
		Polestar.Set("gamepad.withMouse", true)
		uistub.setGuide(uistub.elwynn, 3)
		local G = Polestar.Gamepad
		G.StartFocus()
		local line
		for _ = 1, 6 do
			local w = G.Focused(F)
			if w and w.psGoal and w.psGoal.subject == "Toxin Extractor" then line = w; break end
			stub.press("PADDDOWN")
		end
		local with = stub.overrides().PAD1
		local pad = _G.PolestarRowItemPad
		local item = pad and pad:GetAttribute("item1")
		stub.press("PADDUP")
		q.have[900] = nil
		uistub.update()
		stub.press("PADDDOWN")
		emit({ line = line ~= nil, with = with, item = item, without = stub.overrides().PAD1 or false })`, { stubs: ['stub_gamepad.lua'] });
	assert.deepEqual({ line: out.line, with: out.with, item: out.item }, { line: true, with: 'PolestarRowItemPad', item: 'item:900' });
	assert.notEqual(out.without, 'PolestarRowItemPad', 'no item: A is the line\'s own again');
});

// Atlas's Optional card draws its own rows: an optional Use goal there wears the item the same way.
const ATLAS = { name: 'Polestar_Skins', files: ['Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua'] };

test('Atlas: an optional Use row on the Optional card wears the item\'s icon and uses it from there; its other clicks stay the card\'s', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', ATLAS],
		script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/use", pack = "test", title = "Use", minLevel = 1, maxLevel = 20,
	steps = { { goals = {
		{ t = "goto", map = 1429, x = 0.40, y = 0.30, text = "Go to the hill" },
		{ t = "use", item = 900, itemName = "Toxin Extractor", optional = true, map = 1429, x = 0.497, y = 0.394 },
	} }, { goals = { { t = "goto", map = 1429, x = 0.2, y = 0.2 } } } } })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local T, GF, RI = Polestar.Theme, Polestar.UI.GuideFrame, Polestar.UI.RowItems
local have = 0
Polestar.Compat.ItemIcon = function(id) return "item" .. id end
Polestar.Compat.GetItemCount = function(id) return id == 900 and have or 0 end
Polestar.Set("ui.shown", true)
T.SetLayout("atlas")
local function draw() GF.Layout(); GF.Render(); GF.Layout(); stub.advance(1); GF.Layout() end
draw()
local stack
for _, c in ipairs({ T.GuideParts().window:GetChildren() }) do if rawget(c, "cards") then stack = c end end
local r = stack.opt.Rows[1]
local hit = rawget(r, "ItemHit")
local missing = { icon = r.Icon:GetTexture(), grey = r.Icon.desaturated }
have = 2
Polestar.Fire("STEP_UPDATED"); draw()
stub.RunScript(hit, "OnEnter")
local b
for _, f in ipairs(RI.buttons) do if f:IsShown() then b = f end end
local target = Polestar.Nav.GetTarget()
stub.RunScript(hit, "OnClick", "RightButton")
emit({ missing = missing, grey = r.Icon.desaturated, item = b and b:GetAttribute("item1") or false,
	rightAims = Polestar.Nav.GetTarget() ~= target })`,
	}).emitted;
	assert.deepEqual(out.missing, { icon: 'item900', grey: true });
	assert.equal(out.grey, false);
	assert.equal(out.item, 'item:900');
	assert.equal(out.rightAims, false, 'a right-click on the icon does not point the arrow: the card takes the left button only');
});

test('a Use row scrolled out of the goals area\'s sight gets no button as the fight starts', () => {
	const [out] = run(`
		q.have[900] = 3
		uistub.setGuide(uistub.elwynn, 3)
		settle()
		local row = rowFor("Toxin Extractor")
		local area = row:GetParent()
		area.DoesClipChildren = function() return true end
		area.x, area.y = 0, 0
		area:SetSize(300, 100)
		row.ItemHit.x, row.ItemHit.y = 10, -200
		fightStarts()
		local hidden = #shown()
		fightEnds()
		row.ItemHit.x, row.ItemHit.y = 10, 40
		fightStarts()
		emit({ hidden = hidden, inSight = #shown() })`);
	assert.deepEqual(out, { hidden: 0, inSight: 1 });
});
