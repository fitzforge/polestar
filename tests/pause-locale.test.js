'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { ADDONS, runAddon } = require('./helpers/lua');

test('the pause expiry notice reads the duration in the selected addon language', () => {
	const locale = path.join(ADDONS, 'Polestar_zhCN', 'Interface.lua').replace(/\\/g, '/');
	const { emitted: [messages] } = runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		before: `
			GetLocale = function() return "enUS" end
			stub.packs.Polestar_zhCN = { ${JSON.stringify(locale)} }`,
		addons: ['Polestar'],
		saved: { Polestar: 'PolestarLanguage = "zhCN"' },
		script: `
			local ns, messages = Polestar, {}
			ns.Print = function(text) messages[#messages + 1] = text end
			for _, duration in ipairs({"1h", "2h", "4h", "8h"}) do
				ns.Set("pause.lasts", duration)
				ns.Fire("POLESTAR_PAUSED", nil, "expired")
			end
			emit(messages)`,
	});
	assert.deepEqual(messages, [1, 2, 4, 8].map(hours =>
		`已暂停 ${hours} 小时，期间未进入地下城。Polestar 已恢复。`));
});
