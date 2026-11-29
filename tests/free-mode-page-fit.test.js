'use strict';
// The Free mode section's Your quests page at the main window's narrowest (860 wide, a screen too narrow for its
// default size): a row's title never runs under its progress (try11: "Gnoll TroReady"); the zone column gives way and
// the zone ends the why line, so the row still says where. And a why line never repeats the reason the row right
// above shows (Gnoll Trouble and Gnoll Bounty, two hand-ins at one stop: said once).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const P = require('../tools/commands/preview');
const { svg, measure, TextureCache } = require('../tools/preview/render');

const fonts = P.loadFonts();
const prelude = P.metricsLua(fonts);
const textures = new TextureCache(path.join(__dirname, '..', 'addon', 'Polestar', 'Media', 'UI'));
const scene = P.SCENES.find((s) => s.file === 'free-mode.svg');
// Panel 3: Your quests with Free mode on.
const ON = scene.panels[3];
const NARROW = 'function UIParent:GetWidth() return 892 end\nPolestar.UI.ShowPicker()';
const TITLES = ['Gnoll Trouble', 'Gnoll Bounty', 'Boar Hunt', 'Lurkers in the Marsh', "Merrow's Errand"];

function layout(panel) {
	try {
		const dump = P.dumpPanel(panel, prelude);
		return { dump, pic: svg(dump, { fonts, textures, roots: panel.roots, prefix: 'p', shared: { glyphs: new Set(), defs: [] } }) };
	} finally {
		P.cleanupPacks();
	}
}

function strings(dump, pic) {
	return dump.objects.filter((o) => o.kind === 'FontString' && o.shown && o.text).map((o) => {
		const r = pic.layout.rects.get(o.id);
		const text = String(o.text).replace(/\|c[0-9a-fA-F]{8}|\|r/g, '');
		return { text, x: r.x, y: r.y, w: r.w, h: r.h, drawn: Math.min(r.w, measure(fonts, o.font, text)), right: o.justifyH === 'RIGHT' };
	});
}

test('Your quests at the narrowest window: no title runs under its progress, the zone moves to the why line', () => {
	const { dump, pic } = layout({ ...ON, script: ON.script.replace('Polestar.UI.ShowPicker()', NARROW) });
	const all = strings(dump, pic);
	const over = [];
	let rows = 0;
	for (const t of all.filter((s) => TITLES.includes(s.text))) {
		rows++;
		const end = t.x + t.drawn;
		for (const c of all.filter((s) => (s.text === 'Ready' || /^\d+\/\d+$/.test(s.text)) && Math.abs(s.y - t.y) < 8)) {
			const start = c.right ? c.x + c.w - c.drawn : c.x;
			if (end > start) over.push(`"${t.text}" ends at ${end.toFixed(1)}, its progress "${c.text}" starts at ${start.toFixed(1)}`);
		}
	}
	assert.equal(rows, TITLES.length, 'every route row drawn');
	assert.deepEqual(over, [], 'a title under its progress');
	assert.ok(all.some((s) => /\u00b7 Hale's Reach$/.test(s.text)), "the zone ends a why line: Hale's Reach");
});

test('a why line never repeats the reason the row above shows', () => {
	const { dump, pic } = layout(ON);
	const lines = strings(dump, pic).filter((s) => /hand-ins? at one stop/.test(s.text));
	assert.equal(lines.length, 1, `"2 hand-ins at one stop" said once: ${JSON.stringify(lines.map((l) => l.text))}`);
});
