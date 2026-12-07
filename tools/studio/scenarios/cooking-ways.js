'use strict';
// The Cooking guide's choice of ways (#4942; docs/GUIDE_FORMAT.md, "Ways"; UI/GuideFrameKindCraft.lua's "choice"
// region): a level 12 Orc who just learned Cooking opens the shipped Cooking 1-300 guide on its first step, "Cook
// what you kill while leveling" or "Fish / Auction House", each row with its item's icon and its line; then the
// meat way picked, the route on its first step (the boars' meat to get, its farm or the Auction House). In the house
// look, standard, Atlas and compact.
const skins = require('./skins');

const COOKING = 185;

const OPEN = (extra = '') => `local w, E = stub.world, Polestar.Engine
w.learnSkill(${COOKING}, "Cooking", 1, 75)
stub.fire("SKILL_LINES_CHANGED")
E.SetGuide("forever/professions/cooking")
stub.advance(2)
${extra}
studio.clearHeadsUps()
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)`;

// The meat row clicked, as the player picks it.
const PICK_MEAT = 'E.ToggleGoal(1, 1)\nstub.advance(1)';

const LAYOUTS = {
	standard: '',
	atlas: `${skins.loadSkin('Polestar_Skins')}\nPolestar.Set("ui.layout", "atlas")\nstub.advance(0.5)`,
	compact: 'Polestar.Set("ui.compact", true)\nstub.advance(0.5)',
};

const shots = {};
for (const [layout, set] of Object.entries(LAYOUTS)) {
	shots[`choice-${layout}`] = {
		title: `Cooking step 1: Choose how you get your ingredients, a row per way (${layout})`,
		capture: layout === 'atlas' ? ['PolestarGuideFrame', 'PolestarGuideFrameCards'] : ['PolestarGuideFrame'],
		lua: `${skins.pick('polestar', null)}\n${set}\n${OPEN()}`,
	};
	shots[`meat-${layout}`] = {
		title: `Cooking, the meat way picked: Get 55 Chunks of Boar Meat, its farm or the Auction House (${layout})`,
		capture: layout === 'atlas' ? ['PolestarGuideFrame', 'PolestarGuideFrameCards'] : ['PolestarGuideFrame'],
		lua: `${skins.pick('polestar', null)}\n${set}\n${OPEN(PICK_MEAT)}`,
	};
}

module.exports = {
	title: 'Cooking: how you get your ingredients, asked first, then the meat way (cooking-ways)',
	character: { race: 'Orc', cls: 'WARRIOR', faction: 'Horde', level: 12, money: 50000 },
	place: { map: 1411, x: 52.0, y: 41.0, zone: 'Durotar', subzone: 'Razor Hill' },
	settings: { 'behavior.offerClassQuests': false, 'dungeons.headsUp': false },
	window: [1440, 690],
	art: skins.art,
	// The ways' icons and the meat way's first material: Chunk of Boar Meat, Raw Brilliant Smallfish.
	data: { items: [769, 6291] },
	capture: ['PolestarGuideFrame'],
	shots,
};
