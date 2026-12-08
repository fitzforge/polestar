'use strict';
// The game's fonts (the tooltips', the settings', the guide window's) have no dingbats or miscellaneous symbols:
// a string the addon shows with one draws a missing-glyph box. The Settings tooltip for "Fold finished goals" read
// "� N done" for its "✓" (seen on #5303); the guide window draws its checks as textures.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ADDON = path.join(__dirname, '..', 'addon');
const NO_GLYPH = /[\u2600-\u27BF]/u;

function luaFiles(dir) {
	return fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => {
		const p = path.join(dir, e.name);
		if (e.isDirectory()) return luaFiles(p);
		return e.name.endsWith('.lua') && !/^(Interface|Texts|Guides)\.lua$/.test(e.name) ? [p] : [];
	});
}

test('no English string the addon shows has a dingbat or symbol the game\'s fonts lack', () => {
	const found = [];
	for (const file of luaFiles(ADDON)) {
		fs.readFileSync(file, 'utf8').split('\n').forEach((line, i) => {
			if (/^\s*--/.test(line)) return;
			for (const m of line.matchAll(/L\["((?:[^"\\]|\\.)*)"\]/g)) {
				if (NO_GLYPH.test(m[1])) found.push(`${path.relative(ADDON, file)}:${i + 1}: ${m[1].slice(0, 60)}`);
			}
		});
	}
	assert.deepEqual(found, []);
});
