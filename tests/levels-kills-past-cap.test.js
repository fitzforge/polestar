'use strict';
// Core/Levels.lua, Levels.Run: kills the route asks after the character reaches level 60 give no XP and are not
// counted, as a quest after it is not (the cap: "none counts").

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = { name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Core/Hooks.lua', 'Core/Levels.lua'] };

test('kills after the level cap are not counted', () => {
	const [reach, capped] = runAddon({
		addons: [FILES],
		script: `
			local Levels = Polestar.Levels
			-- One XP short at 59: the first kill reaches 60, the nine after it give nothing.
			local s = Levels.Run({ { kind = "kill", n = 10, mob = 60 } }, { level = 59, xp = Levels.LEVEL_XP[59] - 1 })
			emit({ kills = s.kills, killXP = s.killXP, xp = s.xp, level = s.to.level, one = Levels.MobXP(59, 60) })
			local m = Levels.Run({ { kind = "kill", n = 10, mob = 60 } }, { level = 60, xp = 0 })
			emit({ kills = m.kills, killXP = m.killXP })`,
	}).emitted;
	assert.equal(reach.level, 60);
	assert.equal(reach.kills, 1, 'only the kill that reaches 60 counts');
	assert.equal(reach.killXP, reach.one);
	assert.equal(reach.xp, reach.one);
	assert.deepEqual(capped, { kills: 0, killXP: 0 });
});
