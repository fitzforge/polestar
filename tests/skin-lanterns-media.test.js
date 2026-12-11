'use strict';
// Lanterns' pill art (tools/media/skin-addons.js): the cap's rim is stretched
// to its pill's height, so its line must come out close to the 1-unit edges
// the skin draws between the caps on Polestar's buttons and tabs (#5822).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { tool } = require('./helpers/commands');
const [media, skipMedia] = tool('media/skin-addons.js');
const { tmpdir } = require('./helpers/tmp');

function readTGA(file) {
	const b = fs.readFileSync(file);
	const width = b.readUInt16LE(12);
	const height = b.readUInt16LE(14);
	return { width, height, alpha: (x, y) => b[18 + (y * width + x) * 4 + 3] / 255 };
}

// The rim's line across the cap's middle row, in pixels of coverage.
function lineAcross(t) {
	const y = t.height / 2;
	let sum = 0;
	for (let x = 0; x < t.width; x++) sum += (t.alpha(x, y - 1) + t.alpha(x, y)) / 2;
	return sum;
}

test('the pill cap\'s rim draws about as thick as the 1-unit edges between the caps', { skip: skipMedia }, () => {
	const root = tmpdir('polestar-skin-media-');
	try {
		media.generate(path.join(root, 'Polestar'));
		const file = path.join(root, 'Polestar_Skins', 'Skins', 'Lanterns', 'Media', 'cap-rim.tga');
		const rim = readTGA(file);
		assert.equal(rim.width * 2, rim.height, 'the cap is half as wide as it is high');
		// Polestar's pills: a 28-unit button (buttonH) and a 40-unit settings tab (SHELL.tabs).
		for (const h of [28, 40]) {
			const units = (lineAcross(rim) * h) / rim.height;
			assert.ok(units >= 0.75 && units <= 1.3, `a ${h}-unit pill's cap rim is ${units.toFixed(2)} units, its edges 1`);
		}
	} finally {
		fs.rmSync(root, { recursive: true, force: true });
	}
});
