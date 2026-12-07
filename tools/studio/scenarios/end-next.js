'use strict';
// The end of a guide and what comes next: the guide window's Guide complete
// page (UI/GuideFrame.lua, UI/GuideFramePlayNext.lua) with the next-zone card
// (UI/NextCard.lua) and the quests carried on as rows, and Guides › Home's
// Play next under the active tab's card (UI/Picker.lua). A level 29 Orc
// Warrior who finished Ashenvale & Thousand Needles (27-29) on the shipped
// Horde route, Hillsbrad Foothills (29-31) next. Shots:
//   page-standard  the page with 8 quests carried on (three rows and "+5 more")
//   page-compact   compact, 1 carried
//   page-atlas     the Atlas layout, none carried
//   page-long      Azshara (49-51) done, Un'Goro Crater, Badlands, Searing
//                  Gorge & Burning Steppes next, 3 carried (render with
//                  --locale deDE for the German)
//   page-noart     the next guide without a zone painting (the night band)
//   page-choice    Badlands done: Stranglethorn Vale or Riverglades to choose
//   page-last      Felwood, Moonglade & Winterspring (59-60): the route's end
//   page-passed    Ashenvale passed whole by the catch-up with 4 quests not
//                  done (#5389): "You're past this guide"
//   home           Guides › Home: the active tab's card, then Play next
//   list-passed    Guides › Leveling: Durotar and Silverpine done, The
//                  Barrens passed (muted check, "Passed", its tooltip)
//   window         the end window over the page: the moment and the decision
const skins = require('./skins');

const ASHENVALE = 'forever/horde/07-ashenvale';

// The quests guide `id` takes and leaves for a later one, the first `n` of
// them in the log (each it hands in itself done): Engine.CarriedQuests lists
// those a later guide of the route hands in, as at the end of the guide.
const carried = (n) => `local w, g = stub.world, Polestar.Engine.GetGuide()
local turned, kept, done = {}, {}, {}
for _, st in ipairs(g.steps) do
	for _, goal in ipairs(st.goals) do
		if goal.quest and goal.t == "turnin" then turned[goal.quest] = true end
	end
end
for _, st in ipairs(g.steps) do
	for _, goal in ipairs(st.goals) do
		if goal.quest and goal.t == "accept" and not turned[goal.quest] and not done[goal.quest] then
			done[goal.quest] = true
			kept[#kept + 1] = goal
		end
	end
end
local d = {}
for q in pairs(turned) do d[#d + 1] = q end
w.complete(d)
local n = 0
for _, goal in ipairs(kept) do
	if n < ${n} and Polestar.RoutePlan.KeptFor ~= nil then
		w.onQuest(goal.quest, { 0 }, goal.title)
		n = n + 1
	end
end
-- More from the guides after it: the quests they hand in that an earlier guide gives.
local G, id = Polestar.Guides, g.next
for _ = 1, 4 do
	local h = id and G.Get(id)
	if not h or n >= ${n} then break end
	local took = {}
	for _, st in ipairs(h.steps) do
		for _, goal in ipairs(st.goals) do
			if goal.quest and goal.t == "accept" then took[goal.quest] = true end
			if goal.quest and goal.t == "turnin" and not took[goal.quest] and not done[goal.quest] and n < ${n} then
				done[goal.quest] = true
				w.onQuest(goal.quest, { 0 }, goal.title)
				n = n + 1
			end
		end
	end
	id = h.next
end
stub.fire("QUEST_LOG_UPDATE")
stub.advance(1)`;

// Guide `id` finished in play: the window on its complete page (read as done,
// not passed: the shot's quest log is set up at once, as no play gets there).
const DONE = (id, level, extra = '') => `local w, E = stub.world, Polestar.Engine
w.level = ${level}
E.SetGuide(${JSON.stringify(id)})
stub.advance(1)
local doneState = E.GetGuideState
E.GetGuideState = function(gid) if gid == ${JSON.stringify(id)} then return "done" end return doneState(gid) end
${extra}
E.GetStepIndex = function() return nil end
E.GetLiveStep = function() return nil end
E.SkippedOut = function() return nil end
studio.clearHeadsUps()
Polestar.UI.GuideFrame.Render()
stub.advance(0.5)`;

const LAYOUTS = {
	standard: '',
	atlas: `${skins.loadSkin('Polestar_Skins')}\nPolestar.Set("ui.layout", "atlas")\nstub.advance(0.5)`,
	compact: 'Polestar.Set("ui.compact", true)\nstub.advance(0.5)',
};

// The Badlands' choice as the Engine builds it with the experimental guides in (route-choice.js's).
const CHOICE = `E.PendingRouteChoice = function() return "forever/horde/30-40/06-badlands" end
E.GetRouteChoice = function() return { from = "forever/horde/30-40/06-badlands", recommended = "forever/horde/40-50/01-stranglethorn-vale", options = {
	{ id = "forever/horde/40-50/01-stranglethorn-vale", title = "Stranglethorn Vale & Swamp of Sorrows", zoneName = "Stranglethorn Vale", minLevel = 39, maxLevel = 43, recommended = true, zone = 1434 },
	{ id = "polestar-experimental/riverglades-horde-1", title = "Riverglades", zoneName = "Riverglades", minLevel = 40, maxLevel = 43, zone = 2548 } } } end`;

const PAGES = {
	standard: { layout: 'standard', lua: DONE(ASHENVALE, 29, carried(8)) },
	compact: { layout: 'compact', lua: DONE(ASHENVALE, 29, carried(1)) },
	atlas: { layout: 'atlas', lua: DONE(ASHENVALE, 29, carried(0)) },
	long: { layout: 'standard', lua: DONE('forever/horde/40-50/06-azshara', 51, carried(3)) },
	noart: { layout: 'standard', lua: DONE(ASHENVALE, 29, `${carried(0)}\nPolestar.Guides.Get("forever/horde/30-40/01-hillsbrad-foothills").zone = nil`) },
	choice: { layout: 'standard', lua: DONE('forever/horde/30-40/06-badlands', 39, `${carried(1)}\n${CHOICE}`) },
	last: { layout: 'standard', lua: DONE('forever/horde/50-60/07-felwood', 60, carried(0)) },
	passed: { layout: 'standard', lua: DONE(ASHENVALE, 30, `${carried(0)}
local state = E.GetGuideState
E.GetGuideState = function(id) if id == ${JSON.stringify(ASHENVALE)} then return "passed", 40, 40, 4 end return state(id) end`) },
};

// Guides › Home with Ashenvale in the active tab, finished, at level 30: Hillsbrad Foothills suggested next.
const HOME = `local E = Polestar.Engine
E.SetGuide(${JSON.stringify(ASHENVALE)})
stub.advance(1)
Polestar.CharState().guideDone[${JSON.stringify(ASHENVALE)}] = true
stub.world.level = 30
if PolestarNavArrow then PolestarNavArrow:Hide() end
if PolestarGuideFrame then PolestarGuideFrame:Hide() end
Polestar.UI.ShowPicker()
stub.advance(0.5)
Polestar.UI.Picker.SetView("home")
Polestar.UI.Picker.Render()
stub.advance(0.5)`;

// Guides › Leveling at level 30: Durotar and Silverpine Forest done, The Barrens (02) passed whole with its quests
// not done; the passed row hovered.
const BARRENS = 'forever/horde/02-the-barrens';
const LIST = `local P, s = Polestar.UI.Picker, Polestar.CharState()
s.guideDone["forever/horde/orc/01-durotar"] = true
s.guideDone["forever/horde/03-silverpine-forest"] = true
s.guidePassed[${JSON.stringify(BARRENS)}] = true
stub.world.level = 30
if PolestarNavArrow then PolestarNavArrow:Hide() end
if PolestarGuideFrame then PolestarGuideFrame:Hide() end
Polestar.UI.ShowPicker()
stub.advance(0.5)
P.SetView("browse")
P.SetCategory("Leveling")
P.Select(${JSON.stringify(BARRENS)})
P.Render()
stub.advance(0.5)
local function find(f)
	for _, c in ipairs({ f:GetChildren() }) do
		if c.psGuide and c.psGuide.id == ${JSON.stringify(BARRENS)} and c:IsShown() then return c end
		local hit = find(c)
		if hit then return hit end
	end
end
local row = find(PolestarPicker)
if not row then error("no row for The Barrens") end
studio.hover(row)
return Polestar.Engine.GetGuideState(${JSON.stringify(BARRENS)})`;

const shots = {};
for (const [name, p] of Object.entries(PAGES)) {
	shots[`page-${name}`] = {
		title: `The Guide complete page (${name})`,
		capture: p.layout === 'atlas' ? ['PolestarGuideFrame', 'PolestarGuideFrameCards'] : ['PolestarGuideFrame'],
		lua: `${skins.pick('polestar', null)}\n${LAYOUTS[p.layout]}\n${p.lua}`,
	};
}
shots.home = {
	title: "Guides › Home: the active tab's card, then Play next",
	capture: ['PolestarPicker'],
	lua: `${skins.pick('polestar', null)}\n${HOME}`,
};
shots['list-passed'] = {
	title: 'Guides › Leveling: a guide passed whole by the catch-up',
	capture: ['PolestarPicker'],
	lua: `${skins.pick('polestar', null)}\n${LIST}`,
};
shots.window = {
	title: 'The end window over the Guide complete page',
	capture: ['PolestarGuideEnd', 'PolestarGuideFrame'],
	lua: `${skins.pick('polestar', null)}\n${PAGES.standard.lua}
Polestar.Fire("GUIDE_END", ${JSON.stringify(ASHENVALE)}, { guideId = ${JSON.stringify(ASHENVALE)}, next = "forever/horde/30-40/01-hillsbrad-foothills" })
stub.advance(1)`,
};

module.exports = {
	title: 'The end of a guide and what comes next: the Guide complete page and Guides › Home',
	character: { race: 'Orc', cls: 'WARRIOR', faction: 'Horde', level: 29, money: 42000 },
	place: { map: 1440, x: 73.6, y: 60.0, zone: 'Ashenvale', subzone: 'Splintertree Post' },
	guide: { id: ASHENVALE },
	settings: { 'behavior.offerClassQuests': false, 'dungeons.headsUp': false },
	window: [1440, 860],
	art: skins.art,
	capture: ['PolestarGuideFrame'],
	shots,
};
