'use strict';
// Temporary (not committed): the pick-up guide's runs heads-up, first step, polestar and Atlas.
const skins = require('./skins');
const ATLAS = `${skins.loadSkin('Polestar_Skins')}\nPolestar.Set("ui.layout", "atlas")\nstub.advance(0.5)`;
const OPEN = (key) => `Polestar.Set("ui.skin", "polestar")
Polestar.Dungeons.Load()
Polestar.Dungeons.PickUp(${JSON.stringify(key)})
stub.advance(1)
studio.clearHeadsUps()
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)`;
const shots = {};
for (const [name, key] of [['brd', 'blackrock-depths'], ['gnomer', 'gnomeregan'], ['scholo', 'scholomance']]) {
	shots[`${name}-polestar`] = { title: `${key} pick-up, polestar`, lua: OPEN(key) };
	shots[`${name}-atlas`] = { title: `${key} pick-up, Atlas`, lua: `${ATLAS}\n${OPEN(key)}`, capture: ['PolestarGuideFrame', 'PolestarGuideFrameCards'] };
}
const build = (fac) => ({
	title: `Runs heads-up, ${fac}`,
	character: fac === 'Horde' ? { race: 'Orc', cls: 'WARRIOR', faction: 'Horde', level: 60 } : { race: 'Human', cls: 'WARRIOR', faction: 'Alliance', level: 60 },
	place: fac === 'Horde' ? { map: 1454, x: 50, y: 50, zone: 'Orgrimmar', subzone: 'Valley of Strength' } : { map: 1453, x: 60, y: 70, zone: 'Stormwind City', subzone: 'Trade District' },
	settings: { 'dungeons.headsUp': false, 'behavior.offerClassQuests': false },
	capture: ['PolestarGuideFrame'],
	shots,
});
module.exports = build;
