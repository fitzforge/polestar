'use strict';
// The riding reminder banner (addon/Polestar/UI/GuideFrameBanner.lua): with
// enough gold it lists the balance; short of the price it says how much more
// it takes. Against the real Core, Theme and UI and tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function bannerText(copper) {
	return runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `uistub.install()
			stub.login()
			local GF = Polestar.UI.GuideFrame
			uistub.setGuide(uistub.elwynn, 3)
			function GetMoney() return ${copper} end
			Polestar.Fire("RIDING_DUE", { tier = 1, cost = 1000000 })
			GF.Layout()
			emit({ text = GF.parts.banner.Text:GetText() })`,
	}).emitted[0].text;
}

test('short of the riding price, the banner says how many gold more it takes', () => {
	assert.match(bannerText(430000), /You have 43 g: 57 g more to go\./);
});

test('with the price in hand, the banner keeps the plain balance', () => {
	const t = bannerText(1120000);
	assert.match(t, /You have 112 g\./);
	assert.doesNotMatch(t, /more to go/);
});
