'use strict';
// The Language setting's early copy (Polestar_Language, Core/Locale.lua): the
// language chosen last session is there while Polestar's files load, so what
// they read at load (here the key binding names, Core/Commands.lua) is in it
// too, which matters most for Turkish, which no client ships.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { ADDONS, runAddon } = require('./helpers/lua');

const TR = path.join(ADDONS, 'Polestar_trTR', 'Interface.lua').replace(/\\/g, '/');

function run({ early, language, withFolder = true, client = 'enUS' }) {
	const addons = withFolder ? ['Polestar_Language', 'Polestar'] : ['Polestar'];
	const saved = {};
	if (language) saved.Polestar = `PolestarLanguage = ${JSON.stringify(language)}`;
	if (withFolder && early) saved.Polestar_Language = `PolestarLanguageEarly = ${JSON.stringify(early)}`;
	return runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		before: `
			GetLocale = function() return ${JSON.stringify(client)} end
			stub.packs.Polestar_trTR = { ${JSON.stringify(TR)} }`,
		addons,
		saved,
		login: true,
		script: `
			local ns = Polestar
			emit({
				binding = BINDING_NAME_POLESTAR_TOGGLE,
				next = ns.L["Next step"],
				shown = ns.Names.Language(),
				native = ns.Names.Native(),
				early = PolestarLanguageEarly or false,
			})`,
	}).emitted[0];
}

test('Turkish chosen last session: what the files read at load is Turkish too', () => {
	const r = run({ early: 'trTR', language: 'trTR' });
	assert.equal(r.binding, 'Rehber penceresini aç/kapat');
	assert.equal(r.next, 'Sonraki adım');
	assert.equal(r.shown, 'trTR');
	assert.equal(r.native, false, "Turkish is not the client's language");
	assert.equal(r.early, 'trTR');
});

test('without Polestar_Language the rest still turns Turkish and the load-time texts stay English', () => {
	const r = run({ language: 'trTR', withFolder: false });
	assert.equal(r.binding, 'Toggle guide window');
	assert.equal(r.next, 'Sonraki adım');
	assert.equal(r.shown, 'trTR');
});

test('the first session after choosing Turkish writes the early copy for the next load', () => {
	const r = run({ language: 'trTR' });
	assert.equal(r.binding, 'Toggle guide window', 'this load came before the copy');
	assert.equal(r.early, 'trTR');
});

test("an early copy the setting no longer wants is undone at ADDON_LOADED: back to the client's language", () => {
	const r = run({ early: 'trTR' });
	assert.equal(r.shown, 'enUS');
	assert.equal(r.native, true);
	assert.equal(r.next, 'Next step');
	assert.equal(r.early, false, 'following the game keeps no copy');
});

test("English chosen on an English client is the client's own: its names stay in use", () => {
	const r = run({ early: 'enUS', language: 'enUS', client: 'enGB' });
	assert.equal(r.shown, 'enGB');
	assert.equal(r.native, true);
	assert.equal(r.early, 'enUS');
});

test('Language.Set writes the chosen language, English, and nothing for follow', () => {
	const { emitted: [set] } = runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		before: 'GetLocale = function() return "enUS" end',
		addons: ['Polestar_Language', 'Polestar'],
		login: true,
		script: `
			local ns, out = Polestar, {}
			out[1] = ns.Language.Set("deDE") and PolestarLanguageEarly
			out[2] = ns.Language.Set("enUS") and PolestarLanguageEarly
			out[3] = ns.Language.Set("game") and (PolestarLanguageEarly == nil)
			out[4] = ns.Language.Set("xxXX")
			emit(out)`,
	});
	assert.deepEqual(set, ['deDE', 'enUS', true, false]);
});
