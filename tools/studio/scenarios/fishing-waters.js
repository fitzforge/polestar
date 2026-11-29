'use strict';
// The Fishing guide's waters in the real window, a level 27 Orc Warrior with Fishing 135 and Nightcrawlers in the bags,
// from the shipped Fishing guide's 75-150 step:
//   zeppelin        at Orgrimmar's zeppelin tower: the outdoor waters first, the city's canals last
//   travel          on the way to the picked water: no lure row (the lure goes on at the water)
//   arrived         at the stand the arrow led to, no lure on the pole: "Put Nightcrawlers on the pole", you're here
//   lured           the same, the lure on: no row
//   arrow-travel    the arrow on the way: the step's row's words and the water
//   arrow-arrived   the arrow at the stand: at rest, the Fishing glyph
// Studio shot names: fishing-waters/<shot>.

const skins = require('./skins');

const FISHING = 356;
const NIGHTCRAWLERS = 6530;
// The guide on its 75-150 step at the zeppelin tower (Durotar 50.8,13.8), the window laid out. The flight paths a
// level 27 Orc has: Orgrimmar, Thunder Bluff, the Crossroads, Camp Taurajo, Ratchet, Sun Rock, Splintertree Post.
const OPEN = `local w, E = stub.world, Polestar.Engine
local flags = Polestar.CharState().flags
flags.taxi = { [22] = true, [23] = true, [25] = true, [29] = true, [61] = true, [77] = true, [80] = true }
flags.taxiSeen = { [1] = true }
w.learnSkill(${FISHING}, "Fishing", 135, 150)
stub.fire("SKILL_LINES_CHANGED")
w.addItem(6256, 1)
w.addItem(${NIGHTCRAWLERS}, 10)
w.moveTo(1411, 50.8, 13.8); play.syncZone()
w.zone, w.subzone = "Durotar", ""
E.SetGuide("forever/professions/fishing")
stub.advance(2)
local G = E.GetGuide()
for i, s in ipairs(G.steps) do
	if type(s.title) == "string" and s.title:find("Fish lakes and coasts until 150", 1, true) == 1 then E.Goto(i) break end
end
stub.advance(10)
Polestar.Fire("AREA_CHANGED")
stub.advance(1)
studio.clearHeadsUps()
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)
Polestar.Nav.layers.Update()
stub.advance(0.5)`;

// Guide me on the first water: the journey starts. The step's area goal (the skill goal; the lure row is another).
const TRAVEL = `do
	local E = Polestar.Engine
	local si = E.GetStepIndex()
	local gi, v
	for g = 1, #E.GetStepView(si).goals do
		v = E.AreaChoices(si, g)
		if v then gi = g break end
	end
	assert(v, "no waters")
	AREA_GOAL = gi
	E.PickArea(si, gi, v.list[1].i)
	stub.advance(5)
	Polestar.UI.GuideFrame.Layout()
	stub.advance(0.5)
end`;

// At the stand the arrow leads to (the area goal's place in the step view: a fishing stand on the water's shore).
const ARRIVE = `do
	local E, w = Polestar.Engine, stub.world
	local g = E.GetStepView(E.GetStepIndex()).goals[AREA_GOAL]
	w.moveTo(g.map, g.x, g.y); play.syncZone()
	stub.advance(2)
	Polestar.Fire("AREA_CHANGED")
	stub.advance(2)
	Polestar.UI.GuideFrame.Layout()
	stub.advance(0.5)
end`;

// The lure on the pole (GetWeaponEnchantInfo's first return: a main-hand enchant).
const LURE_ON = `GetWeaponEnchantInfo = function() return true, 600000, 1, 263 end
stub.fire("UNIT_INVENTORY_CHANGED", "player")
stub.advance(2)
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)`;

const look = skins.pick('polestar', null);
const ARROW = 'Polestar.Set("ui.reduceMotion", true)\nstub.advance(2)';
const shots = {
	zeppelin: { title: 'At Orgrimmar\'s zeppelin tower: the outdoor waters first, the city\'s canals last', capture: ['PolestarGuideFrame'], lua: `${look}\n${OPEN}` },
	travel: { title: 'On the way to the picked water: no lure row', capture: ['PolestarGuideFrame'], lua: `${look}\n${OPEN}\n${TRAVEL}` },
	arrived: { title: 'At the stand the arrow led to, no lure on the pole: "Put Nightcrawlers on the pole"', capture: ['PolestarGuideFrame'], lua: `${look}\n${OPEN}\n${TRAVEL}\n${ARRIVE}` },
	lured: { title: 'At the stand, the lure on: no row', capture: ['PolestarGuideFrame'], lua: `${look}\n${OPEN}\n${TRAVEL}\n${ARRIVE}\n${LURE_ON}` },
	'arrow-travel': { title: 'The arrow on the way to the water', capture: ['PolestarNavArrow'], pad: 30, lua: `${look}\n${OPEN}\n${TRAVEL}\n${ARROW}` },
	'arrow-arrived': { title: 'The arrow at the stand: at rest, the Fishing glyph', capture: ['PolestarNavArrow'], pad: 30, lua: `${look}\n${OPEN}\n${TRAVEL}\n${ARRIVE}\n${ARROW}` },
};

module.exports = {
	title: 'Fishing waters: the zeppelin tower\'s list, the lure row travelling, at the stand and lured, the arrow',
	character: { race: 'Orc', cls: 'WARRIOR', faction: 'Horde', level: 27, money: 5000 },
	place: { map: 1411, x: 50.8, y: 13.8, zone: 'Durotar', subzone: '' },
	settings: { 'behavior.offerClassQuests': false, 'dungeons.headsUp': false },
	window: [1440, 690],
	stubs: skins.stubs,
	art: skins.art,
	data: { spells: [7620], items: [6256, 6530, 6358, 6361, 6303, 6289, 6291] },
	capture: ['PolestarGuideFrame'],
	shots,
};
