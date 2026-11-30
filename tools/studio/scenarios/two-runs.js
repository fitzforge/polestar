'use strict';
// DesignRun044 (not committed): the dungeon two-run chain surfaces. The pick-up guide's first step (the heads-up)
// and the hand-in trip's stop where the follow-up that needs another run is offered (the choice), in polestar,
// blizzard and Atlas, at the default width (340) and the narrowest (260), standard and compact.
//   Shots: <case>-<part>-<look>-<layout>-<width>, part pickup | handin.
const skins = require('./skins');

const CASES = {
	brd: { faction: 'Alliance', race: 'Human', key: 'blackrock-depths', log: ['4361!'], follow: 4362, level: 58 },
	brdh: { faction: 'Horde', race: 'Orc', key: 'blackrock-depths', log: ['4001!'], follow: 4003, level: 58 },
	gnomer: { faction: 'Alliance', race: 'Human', key: 'gnomeregan', log: ['2947!'], follow: 2948, level: 30 },
	brdk: { faction: 'Horde', race: 'Orc', key: 'blackrock-depths', log: ['4081!'], follow: 4082, level: 58 },
	scholo: { faction: 'Horde', race: 'Orc', key: 'scholomance', log: ['5382!'], follow: 5515, level: 58 },
	rfk: { faction: 'Horde', race: 'Orc', key: 'razorfen-kraul', log: ['1109!'], follow: 1113, level: 30 },
	brsa: { faction: 'Alliance', race: 'Human', key: 'blackrock-spire', log: ['4903!'], follow: 4974, level: 58 },
	brs: { faction: 'Horde', race: 'Orc', key: 'blackrock-spire', log: ['4903!'], follow: 4974, level: 58 },
};

const WORLD = (c) => `local w = stub.world
w.race, w.raceName, w.faction = "${c.race}", "${c.race}", "${c.faction}"
w.setLevel(${c.level})
stub.advance(1)
local D, C = Polestar.Dungeons, Polestar.Codex
D.Load()
local e = D.Get("${c.key}").entrance
w.moveTo(e.map, e.x, e.y)
stub.advance(1)`;

const PICKUP = (c) => `${WORLD(c)}
local E = Polestar.Engine
local ok, err = D.PickUp("${c.key}")
stub.advance(1)
assert(E.GetGuide(), "no pick-up guide: " .. tostring(err))
E.Goto(1)
stub.advance(0.5)
studio.clearHeadsUps()
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)`;

const HANDIN = (c) => `${WORLD(c)}
for tok in string.gmatch(${JSON.stringify(c.log.join(','))}, "[^,]+") do
	local id, fin = tonumber(tok:match("^%d+")), tok:sub(-1) == "!"
	local r = C.Quest(id)
	local objs = {}
	for i, o in ipairs(r.objectives or {}) do objs[i] = { required = o.count or 1, fulfilled = fin and (o.count or 1) or 0, text = o.text } end
	w.onQuest(id, #objs > 0 and objs or nil, r.title)
end
stub.advance(1)
local E = Polestar.Engine
local ok, err = D.HandIn("${c.key}")
stub.advance(1)
local g = E.GetGuide()
assert(g, "no hand-in guide: " .. tostring(err))
local at
for i, s in ipairs(g.steps or {}) do
	for _, x in ipairs(s.goals or {}) do if x.t == "accept" and x.quest == ${c.follow} then at = at or i end end
end
E.Goto(at or 1)
stub.advance(0.5)
studio.clearHeadsUps()
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)`;

const LAYOUTS = {
	standard: '',
	atlas: `${skins.loadSkin('Polestar_Skins')}\nPolestar.Set("ui.layout", "atlas")\nstub.advance(0.5)`,
	compact: 'Polestar.Set("ui.compact", true)\nstub.advance(0.5)',
};
const WIDTH = (w) => `Polestar.Set("ui.width", ${w})\nstub.advance(0.5)\nPolestar.UI.GuideFrame.Layout()\nstub.advance(0.5)`;

const shots = {};
for (const [name, c] of Object.entries(CASES)) {
	for (const [part, lua] of [['pickup', PICKUP], ['handin', HANDIN]]) {
		for (const look of ['polestar', 'blizzard']) {
			for (const [layout, set] of Object.entries(LAYOUTS)) {
				for (const [tag, w] of [['340', 340], ['260', 'Polestar.UI.MIN_WIDTH']]) {
					if (layout === 'compact' && tag === '260') continue;
					shots[`${name}-${part}-${look}-${layout}-${tag}`] = {
						title: `${name} ${part} (${look}, ${layout}, ${tag})`,
						character: { race: c.race, cls: 'WARRIOR', faction: c.faction, level: c.level, money: 500000 },
						capture: layout === 'atlas' ? ['PolestarGuideFrame', 'PolestarGuideFrameCards'] : ['PolestarGuideFrame'],
						lua: `${skins.pick(look, null)}\n${set}\n${lua(c)}\n${WIDTH(w)}`,
					};
				}
			}
		}
	}
}

// The choice clicked: Pick (the accept row comes back with its note) and Done ("Left out:" with Unskip it); a hover on Pick.
const CLICK = (which) => `local f = Polestar.UI.GuideFrame.RegionFrame("nextrun")
assert(f and f[${JSON.stringify(which)}]:IsShown(), "no choice on this stop")
f[${JSON.stringify(which)}]:GetScript("OnClick")(f[${JSON.stringify(which)}], "LeftButton")
stub.advance(0.5)
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)`;
for (const [name, c] of Object.entries(CASES)) {
	for (const look of ['polestar', 'blizzard']) {
		for (const layout of ['standard', 'atlas']) {
			for (const [state, which] of [['pick', 'Pick'], ['done', 'Done']]) {
				shots[`${name}-handin-${look}-${layout}-340-${state}`] = {
					title: `${name} handin after ${which} (${look}, ${layout})`, character: {},
					capture: layout === 'atlas' ? ['PolestarGuideFrame', 'PolestarGuideFrameCards'] : ['PolestarGuideFrame'],
					lua: `${skins.pick(look, null)}\n${LAYOUTS[layout]}\n${HANDIN(c)}\n${WIDTH(340)}\n${CLICK(which)}`,
				};
			}
		}
	}
	shots[`${name}-handin-hover`] = {
		title: `${name} handin: Pick hovered`, character: {}, capture: ['PolestarGuideFrame', 'GameTooltip'],
		lua: `${skins.pick('polestar', null)}\n${HANDIN(c)}\nstudio.hover(Polestar.UI.GuideFrame.RegionFrame("nextrun").Pick)`,
	};
}

for (const [name, idx] of [['brsa', 4], ['brdh', 1]]) {
	const c = CASES[name];
	shots[`${name}-pickup-hover`] = {
		title: `${name} pick-up: a chain line hovered`, character: {}, capture: ['PolestarGuideFrame', 'GameTooltip'],
		lua: `${skins.pick('polestar', null)}\n${PICKUP(c)}\nstudio.hover(Polestar.UI.GuideFrame.RegionFrame("runs").Lines[${idx}])`,
	};
}

// Places with no zone map of their own (on the continent map): Maraudon's outer caves, Techbot outside Gnomeregan.
const PLACE = (c, n) => `${PICKUP(c).replace('E.Goto(1)', `local seen, at = 0, 1
for i, st in ipairs(E.GetGuide().steps) do
	local cont = false
	for _, g in ipairs(st.goals or {}) do if g.map == 1414 or g.map == 1415 then cont = true end end
	if cont then seen = seen + 1; if seen == ${n} then at = i end end
end
E.Goto(at)`)}`;
for (const [tag, c, n] of [['maraudon-h1', { faction: 'Horde', race: 'Orc', key: 'maraudon', level: 50 }, 1],
	['maraudon-h2', { faction: 'Horde', race: 'Orc', key: 'maraudon', level: 50 }, 2],
	['deadmines-a1', { faction: 'Alliance', race: 'Human', key: 'the-deadmines', level: 20 }, 1],
	['gnomer-a1', { faction: 'Alliance', race: 'Human', key: 'gnomeregan', level: 30 }, 1]]) {
	for (const [layout, set] of [['standard', ''], ['atlas', LAYOUTS.atlas]]) {
		shots[`place-${tag}-${layout}`] = {
			title: `${tag}: a place on the continent map (${layout})`, character: {},
			capture: layout === 'atlas' ? ['PolestarGuideFrame', 'PolestarGuideFrameCards', 'PolestarNavArrow'] : ['PolestarGuideFrame', 'PolestarNavArrow'],
			lua: `${skins.pick('polestar', null)}\n${set}\n${PLACE(c, n)}`,
		};
	}
}

module.exports = {
	title: 'Two-run dungeon chains: the pick-up heads-up and the hand-in choice',
	character: { race: 'Human', cls: 'WARRIOR', faction: 'Alliance', level: 58, money: 500000 },
	place: { map: 1428, x: 33.0, y: 85.0, zone: 'Burning Steppes', subzone: '' },
	settings: { 'behavior.offerClassQuests': false, 'dungeons.headsUp': false },
	window: [1440, 900],
	art: skins.art,
	capture: ['PolestarGuideFrame'],
	shots,
};
