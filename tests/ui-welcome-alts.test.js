'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function login(accountSeen, skipAlts) {
	return runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `uistub.install()
			Polestar.DB().welcomeSeen = ${accountSeen ? '1' : 'nil'}
			Polestar.CharState().welcomeSeen = 0
			Polestar.Set("ui.installForAlts", ${skipAlts ? 'false' : 'true'})
			stub.login()
			stub.advance(3)
			local shown = PolestarWelcome ~= nil and PolestarWelcome:IsShown()
			Polestar.UI.Welcome.Show()
			emit({ login = shown, manual = PolestarWelcome:IsShown() })`,
	}).emitted[0];
}

test('the account can opt out of Install on later characters without removing manual Install', () => {
	assert.deepEqual(login(true, true), { login: false, manual: true });
	assert.deepEqual(login(false, true), { login: true, manual: true }, 'first account install is unaffected');
	assert.deepEqual(login(true, false), { login: true, manual: true }, 'the old per-character behaviour remains available');
});
