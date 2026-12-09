'use strict';
// A flight master's point written from the travel data (its taxi node, in the
// Era map frame) must read in that frame. In a guide whose typed coordinates
// are live (`coords live`) such a point needs `era`, or the arrow leads to the
// same numbers on the live frame: in Stormwind, whose frames differ, the
// Riverglades guide sent players about 100 yards off to an empty corner of the
// Trade District (#5188). Data-free: the taxi nodes from Nav/TravelData.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.join(__dirname, '..');
const NEAR = 0.15; // map percent: the same point, rounded

function taxiNodes() {
	const text = fs.readFileSync(path.join(ROOT, 'addon/Polestar/Nav/TravelData.lua'), 'utf8');
	const nodes = [];
	const re = /\{(\d+),\d,-?[\d.]+,-?[\d.]+,(\d+),([\d.]+),([\d.]+),\d+,"([^"]+)"/g;
	for (let m; (m = re.exec(text));) {
		nodes.push({ id: +m[1], map: +m[2], x: +m[3], y: +m[4], short: m[5].split(',')[0] });
	}
	return nodes;
}

function guideFiles(dir) {
	const out = [];
	for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
		const p = path.join(dir, e.name);
		if (e.isDirectory()) out.push(...guideFiles(p));
		else if (e.name.endsWith('.guide')) out.push(p);
	}
	return out;
}

test('a flight master point from the taxi nodes reads in the Era frame in every guide (#5188)', () => {
	const nodes = taxiNodes();
	assert.ok(nodes.length > 50, 'the taxi nodes are read');
	const wrong = [];
	for (const file of guideFiles(path.join(ROOT, 'guides'))) {
		const lines = fs.readFileSync(file, 'utf8').split('\n');
		const live = lines.some((l) => /^coords live\b/.test(l));
		lines.forEach((line, i) => {
			const m = /^\s+goto ([\d.]+),([\d.]+)(?: (era|live))? "([^"]+) flight master"(?: (era|live))?/.exec(line);
			if (!m) return;
			const frame = m[3] || m[5] || (live ? 'live' : 'era');
			const node = nodes.find((n) => n.short === m[4] && Math.abs(n.x - +m[1]) <= NEAR && Math.abs(n.y - +m[2]) <= NEAR);
			if (node && frame !== 'era') wrong.push(`${path.relative(ROOT, file)}:${i + 1}`);
		});
	}
	assert.deepEqual(wrong, []);
});
