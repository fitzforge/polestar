'use strict';
// #6115: a Horde Hunter in Stranglethorn Vale asked Nearby Services for the class trainer and was sent to
// Ormak Grimshot in Orgrimmar: Kragg, the hunter trainer of Grom'gol Base Camp (npc 1404), had no entry in
// Core/ClassTrainers.lua's candidates (the list the nearest class trainer is picked from), though he was
// counted among the Hunter trainers. Reads the Lua and the curated name lists only, so it runs without data/forever.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.join(__dirname, '..');
const lua = fs.readFileSync(path.join(ROOT, 'addon', 'Polestar', 'Core', 'ClassTrainers.lua'), 'utf8');

test('Kragg is a Horde Hunter class trainer candidate in Stranglethorn Vale, beside Zudd in Grom\'gol', () => {
	const line = lua.split('\n').find((l) => /\{ npc = 1404,/.test(l));
	assert.ok(line, 'npc 1404 has a candidate entry');
	assert.match(line, /npcName = "Kragg"/);
	assert.match(line, /map = 1434,/);
	assert.match(line, /faction = "H"/);
	assert.match(line, /classes = \{ "HUNTER" \}/);
	// Grom'gol Base Camp (31.2, 28.7), not Orgrimmar's Ormak Grimshot (map 1454).
	const x = Number(/ x = ([\d.]+),/.exec(line)[1]);
	const y = Number(/ y = ([\d.]+),/.exec(line)[1]);
	assert.ok(Math.abs(x - 31.2) < 1 && Math.abs(y - 28.7) < 1, `${x},${y}`);
});

test('the curated trainer lists of the JavaScript and both Rust builders name Kragg, so a rebuild keeps him', () => {
	const js = fs.readFileSync(path.join(ROOT, 'tools', 'lib', 'dsl', 'trainers.js'), 'utf8');
	assert.match(js, /\['HUNTER', 'Kragg', STRANGLETHORN\]/);
	assert.match(js, /const STRANGLETHORN = 1434;/);
	const guideRs = fs.readFileSync(path.join(ROOT, 'rust', 'crates', 'forge-guide', 'src', 'trainers.rs'), 'utf8');
	assert.match(guideRs, /\("HUNTER", "Kragg", STRANGLETHORN\)/);
	const dataRs = fs.readFileSync(path.join(ROOT, 'rust', 'crates', 'forge-data', 'src', 'trainers.rs'), 'utf8');
	assert.match(dataRs, /\("HUNTER", "Kragg", 1434\)/);
});
