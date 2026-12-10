'use strict';
// QoL/Spells.lua, Spells.CheckLevel: a ding in combat waits for the fight to end, and a second ding in the same
// fight is told with it, as two dings in an instance are (#2930): the spells of every level reached since, in one
// notice.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = { name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] };

// A Human Priest: the trainer has Shadow Word: Pain 2, Renew 2 and Fade at 10, and Smite 2 (rank 1 not known) at 14.
const SCRIPT = `
	local q = stub.qol
	local C = Polestar.Compat
	Polestar.QoL.SetClassSpells({ PRIEST = "6=591:100:2:585;10=139:300:2:136,586:300:1,594:300:2:589;14=598:1200:3:591" })
	local KNOWN = { [589] = true, [136] = true, [585] = true }
	C.IsSpellKnown = function(id) return KNOWN[id] == true end
	IsPlayerSpell = function(id) return KNOWN[id] == true end
	C.GetPlayerInfo = function() return { name = "T", level = q.level, race = "Human", class = "PRIEST", faction = "Alliance" } end
	UnitRace = function() return "Human", "Human", 1 end
	local cards = {}
	Polestar.On("LEVELUP_SPELLS", function(n) cards[#cards + 1] = n end)
	local function levelUp(n)
		q.level = n
		stub.fire("PLAYER_LEVEL_UP", n, 0, 0, 0, 0, 0, 0, 0, 0)
		stub.advance(3)
	end
	q.combat(true)
	levelUp(10)
	levelUp(14)
	emit(#cards)
	q.combat(false)
	stub.advance(3)
	local ids = {}
	for i, s in ipairs(cards[1] and cards[1].spells or {}) do ids[i] = s.id end
	emit({ count = #cards, level = cards[1] and cards[1].level, ids = ids })
`;

test('two dings in one fight are told together once it ends', () => {
	const [during, told] = runAddon({ stubs: ['stub_qol.lua'], addons: [FILES], login: true, script: SCRIPT }).emitted;
	assert.equal(during, 0, 'nothing in combat');
	assert.deepEqual(told, { count: 1, level: 14, ids: [139, 586, 594, 598] });
});
