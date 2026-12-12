'use strict';
// `/polestar toggle <setting>` and `/polestar set <setting> on|off` (Core/Commands.lua): a switch by its key, for a
// macro or a key bind. Anything else is refused with a line, and nothing is stored.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const USAGE = 'Usage: /polestar toggle <setting>, or /polestar set <setting> on or off. A switch, by the key /polestar report lists among the settings you changed.';
const KEY = 'behavior.autoAccept'; // a switch Core registers, on by default

// Core on the stub world. `said`: what the commands printed, in order; `value`: the switch's value; `stored`:
// what the saved settings hold under a path (nil for none).
function run(script) {
	return runAddon({
		stubs: ['stub_world.lua'],
		saved: { Polestar: 'PolestarCharDB = { schema = 1 }' },
		addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
		script: `said = {}
			Polestar.Print = function(text) said[#said + 1] = text end
			stub.login()
			-- What the login itself said (Core alone: the install is incomplete) is not looked at.
			said = {}
			${script}`,
	}).emitted;
}

test('toggle switches a setting and says how it is now; set sets it, or says how it is with no value', () => {
	const [out] = run(`
		Polestar.RunCommand("toggle ${KEY}")
		local a = { said[1], Polestar.Get("${KEY}") }
		Polestar.RunCommand("toggle ${KEY}")
		local b = { said[2], Polestar.Get("${KEY}") }
		Polestar.RunCommand("set ${KEY} off")
		Polestar.RunCommand("set ${KEY} ON")
		local c = { said[3], said[4], Polestar.Get("${KEY}") }
		Polestar.RunCommand("set ${KEY}")
		local d = { said[5], Polestar.Get("${KEY}") }
		emit({ a = a, b = b, c = c, d = d, total = #said })`);
	assert.deepEqual([out.a, out.b], [[`${KEY}: off`, false], [`${KEY}: on`, true]]);
	assert.deepEqual(out.c, [`${KEY}: off`, `${KEY}: on`, true], 'on and off in any case');
	assert.deepEqual(out.d, [`${KEY}: on`, true], 'no value: said, not changed');
	assert.equal(out.total, 5);
});

test('a change made by the commands is a change like any other, and the commands are quiet while Polestar is hidden', () => {
	const [out] = run(`
		local changes = {}
		Polestar.On("SETTING_CHANGED", function(path, value) changes[#changes + 1] = path .. "=" .. tostring(value) end)
		Polestar.RunCommand("set ${KEY} off")
		local changed = table.concat(changes, " ")
		Polestar.SetHidden(true)
		Polestar.RunCommand("toggle ${KEY}")
		emit({ changed = changed, hidden = Polestar.Hidden(), back = Polestar.Get("${KEY}") })`);
	assert.equal(out.changed, `${KEY}=false`, 'SETTING_CHANGED once, with the new value');
	assert.deepEqual([out.hidden, out.back], [true, true], 'setting from a macro does not show a hidden Polestar');
});

test('a key that is no setting, or not a switch, is refused with a line and nothing is stored', () => {
	const [out] = run(`
		local before = Polestar.Get("behavior.routeChoice")
		Polestar.RunCommand("toggle no.such.key")
		Polestar.RunCommand("set behavior.routeChoice off")
		Polestar.RunCommand("toggle behavior")
		Polestar.RunCommand("toggle ui")
		local stored = (PolestarCharDB.settings or {}).no == nil and "none" or "a table"
		-- A value under a key Polestar never registered is not a setting either.
		Polestar.Set("no.junk", true)
		Polestar.RunCommand("toggle no.junk")
		emit({ said = { said[1], said[2], said[3], said[4], said[5] }, total = #said,
			choice = Polestar.Get("behavior.routeChoice") == before, stored = stored,
			junk = Polestar.GetStored("no.junk") })`);
	assert.deepEqual(out.said, [
		"No setting 'no.such.key'.",
		'behavior.routeChoice is not a switch: set it in the settings window.',
		'behavior is not a switch: set it in the settings window.',
		'ui is not a switch: set it in the settings window.',
		"No setting 'no.junk'.",
	]);
	assert.equal(out.total, 5);
	assert.deepEqual([out.choice, out.stored, out.junk], [true, 'none', true], 'the choice is as it was; the unknown key stored nothing; a value under an unregistered key is not a setting');
});

test('a word that is not on or off, or no setting at all, prints the usage and changes nothing', () => {
	const [out] = run(`
		Polestar.RunCommand("toggle")
		Polestar.RunCommand("set ${KEY} maybe")
		Polestar.RunCommand("set ${KEY} off now")
		Polestar.RunCommand("toggle ${KEY} please")
		emit({ said = said, value = Polestar.Get("${KEY}") })`);
	assert.deepEqual(out.said, [USAGE, USAGE, USAGE, USAGE]);
	assert.equal(out.value, true);
});
