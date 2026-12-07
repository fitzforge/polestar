'use strict';
// The guide window's Guide complete page in a narrow window (#4835): every
// line stays inside the window, whole. "1 quest in your log carries on to a
// later guide" and "1 quest isn't part of your route" wrap at the page's width
// instead of running past its edges, and the Play next card stacks (its zone
// art above, the text and Start under it) when the text has no room beside
// the art, so the next guide's name, why and steps are never cut. At the
// default width the card keeps its art at the left. Laid out through the
// preview's frame dump in Open Sans, the game font and Inter, every glyph
// measured 15% wider, as in tests/text-fit.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const P = require('../tools/commands/preview');
const { audit, describe, fontsFor, PASSES, interfaceFile, localeCodepoints, localeLua } = require('../tools/preview/fit');
const { LOCALES } = require('../tools/lib/i18n/locales');
const { resolve } = require('../tools/preview/render');

const fonts = fontsFor(1.15);
const prelude = P.metricsLua(fonts);
const ROOTS = ['PolestarGuideFrame'];

// Elwynn Forest finished, Westfall next under another name; a level 41
// player with one quest carried on and one off the route.
function complete(width, title) {
	return `uistub.openTabs({ { uistub.elwynn, 3 } }, 1)
UnitLevel = function() return 41 end
Polestar.Set("guideWindow.questLogNotices", true)
Polestar.Engine.CarriedQuests = function() return { { quest = 1 } } end
Polestar.RoutePlan.OffRoute = function() return { { quest = 2 } } end
Polestar.Engine.StepTotalOf = function() return 104 end
local g = Polestar.Guides.Get("forever/alliance/02-westfall")
g.title, g.minLevel, g.maxLevel = ${JSON.stringify(title)}, 41, 44
uistub.complete()
Polestar.UI.GuideFrame.frame:SetWidth(${width})
Polestar.UI.GuideFrame.Render()`;
}

function layout(script) {
	const found = [];
	const dumps = [];
	try {
		for (const [font, prefix] of PASSES) {
			const dump = P.dumpPanel({ roots: ROOTS, script: prefix + script }, prelude);
			dumps.push(dump);
			for (const f of audit(dump, ROOTS, fonts)) found.push(`${font}: ${describe(f)}`);
		}
	} finally {
		P.cleanupPacks();
	}
	return { found, dump: dumps[0] };
}

// The Play next card's art and its "Play next" eyebrow, on screen.
function card(dump) {
	const { rects } = resolve(dump.objects, fonts);
	const eyebrow = dump.objects.find((o) => o.kind === 'FontString' && o.shown && /^play next$/i.test(o.plain || ''));
	assert.ok(eyebrow, 'the Play next card is shown');
	const cardFrame = dump.objects.find((o) => o.id === eyebrow.parent);
	const art = dump.objects.find((o) => o.parent === cardFrame.id && o.kind === 'Frame' && o.clips);
	assert.ok(art, 'the card has its zone art');
	return { art: rects.get(art.id), eyebrow: rects.get(eyebrow.id), card: rects.get(cardFrame.id) };
}

function shown(dump, re) {
	return dump.objects.some((o) => o.kind === 'FontString' && o.shown && re.test(o.plain || ''));
}

test('Guide complete at the narrowest window: every line wraps inside it and Play next stacks', () => {
	const { found, dump } = layout(complete('Polestar.UI.MIN_WIDTH', 'Riverglades'));
	assert.ok(shown(dump, /^1 quest in your log carries on to a later guide$/), 'the carried line is shown');
	assert.ok(shown(dump, /^1 quest isn't part of your route$/), 'the off-route line is shown');
	assert.ok(shown(dump, /^Next in your route · your level 41$/), 'the why line is shown');
	assert.ok(shown(dump, /^104 steps$/), 'the steps line is shown');
	assert.deepEqual(found, [], `text cut or outside the window:\n${found.join('\n')}`);
	const c = card(dump);
	assert.ok(c.art.y + c.art.h <= c.eyebrow.y + 0.5, 'the art above the text');
	assert.ok(c.art.w > c.card.w * 0.9, 'the art across the card');
});

test('Guide complete at the default width: a long next guide name wraps, the art stays at the left', () => {
	const { found, dump } = layout(complete(340, 'Stranglethorn Vale & Swamp of Sorrows'));
	assert.deepEqual(found, [], `text cut or outside the window:\n${found.join('\n')}`);
	const c = card(dump);
	assert.ok(c.art.x + c.art.w <= c.eyebrow.x + 0.5, 'the art at the left of the text');
});

// #4836: arrived in the zone of the guide the page offers next, its heading is
// "You're in <zone>": at the narrowest window, in English and every shipped
// language, in each font, it wraps inside the page and nothing is cut.
test("You're in <zone> at the narrowest window, in every language: nothing cut", () => {
	const codepoints = localeCodepoints(Object.keys(LOCALES).map(interfaceFile));
	const script = `Polestar.Compat.GetUnitZone = function() return 4242 end
local g = Polestar.Guides.Get("forever/alliance/02-westfall")
g.zone, g.zoneName = 4242, "Hillsbrad Foothills"
${complete('Polestar.UI.MIN_WIDTH', 'Hillsbrad Foothills & Arathi Highlands')}`;
	const found = [];
	let heading = false;
	try {
		for (const locale of ['enUS', ...Object.keys(LOCALES)]) {
			const before = `${P.metricsLua(fonts, codepoints)}\n${localeLua(locale)}`;
			for (const [font, prefix] of PASSES) {
				const dump = P.dumpPanel({ roots: ROOTS, script: prefix + script }, before);
				for (const f of audit(dump, ROOTS, fonts)) found.push(`${locale} (${font}): ${describe(f)}`);
				if (locale === 'enUS') heading = heading || shown(dump, /^You're in Hillsbrad Foothills$/);
			}
		}
	} finally {
		P.cleanupPacks();
	}
	assert.ok(heading, 'the heading names the zone');
	assert.deepEqual(found, [], `text cut or outside the window:\n${found.join('\n')}`);
});
