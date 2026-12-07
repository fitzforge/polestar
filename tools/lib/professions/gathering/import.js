'use strict';
// Herb, ore and fishing pool spawn points from another addon's MIT-licensed node table (THIRD_PARTY.md, "node spawn
// points"), for the merge of gathering-nodes.json (nodes.js):
//
//   node tools/polestar.js profession gathering import --from <Data.lua>
//
// The table lists its kinds (`{ key = "...", kind = "herb"|"ore"|"fish", name = "...", skill = N }`) and, per kind and
// uiMapID, the spawn points as normalised map coordinates (`[map]={x,y,x,y,...}`, 0-1). Most maps are in one frame (a
// map's Era frame, or its only one); where a map's two frames differ, the table mixes them (Mulgore and Redridge
// Mountains list some spawns in the Era frame, some in Forever's, a few in both), and the merge tells them apart
// (nodes.js importFrames). node-import.json keeps them as map percent with one decimal (the table's own precision),
// per map and kind name, and each kind's skill line and skill.

const fs = require('node:fs');
const path = require('node:path');

const FILE = path.join(__dirname, 'node-import.json');
const ABOUT = 'Herb, ore and fishing pool spawn points per zone map and kind ("x,y ...": map percent as the table gives them: a map\'s Era frame or its only one, both mixed on a map whose two frames differ, which `profession gathering nodes` tells apart) and each kind\'s skill line and skill. MIT-licensed third-party data: see THIRD_PARTY.md, "node spawn points". Written by `node tools/polestar.js profession gathering import` (tools/lib/professions/gathering/import.js); read by `profession gathering nodes` (nodes.js), which merges the points into gathering-nodes.json.';
const LINES = { herb: 182, ore: 186, fish: 356 };

const round1 = (v) => Math.round(v * 10) / 10;

// The table's text -> { kinds: { name: { line, skill } }, maps: { map: { name: [[x, y], ...] } } }.
function parse(text) {
	const keyName = new Map();
	const kinds = {};
	for (const m of text.matchAll(/\{\s*key\s*=\s*"(\w+)",\s*kind\s*=\s*"(\w+)",\s*name\s*=\s*"([^"]+)"[^}]*?skill\s*=\s*(\d+)\s*\}/g)) {
		const [, key, kind, name, skill] = m;
		if (!LINES[kind]) throw new Error(`node kind ${key}: unknown kind "${kind}"`);
		keyName.set(key, name);
		kinds[name] = { line: LINES[kind], skill: LINES[kind] === 356 ? 1 : Math.max(1, Number(skill)) };
	}
	const at = text.indexOf('.points');
	if (at < 0 || !keyName.size) throw new Error('no node kinds or points in the table');
	const maps = {};
	let name = null;
	for (const line of text.slice(at).split('\n')) {
		const head = line.match(/^\s*(\w+)\s*=\s*\{\s*$/);
		if (head) {
			name = keyName.get(head[1]);
			if (!name) throw new Error(`points for unknown node kind ${head[1]}`);
			continue;
		}
		const row = line.match(/^\s*\[(\d+)\]\s*=\s*\{([^}]*)\}/);
		if (!row || !name) continue;
		const v = row[2].split(',').map(Number);
		if (v.length % 2 || v.some((n) => !Number.isFinite(n) || n < 0 || n > 1)) throw new Error(`${name} on ${row[1]}: malformed points`);
		const z = (maps[row[1]] = maps[row[1]] || {});
		const list = (z[name] = z[name] || []);
		for (let i = 0; i < v.length; i += 2) list.push([round1(v[i] * 100), round1(v[i + 1] * 100)]);
	}
	return { kinds, maps };
}

// The file's text: kinds by name, then one line per map and kind, points sorted.
function render({ kinds, maps }) {
	const L = ['{', `\t"about": ${JSON.stringify(ABOUT)},`, '\t"kinds": {'];
	const names = Object.keys(kinds).sort();
	names.forEach((n, i) => L.push(`\t\t${JSON.stringify(n)}: ${JSON.stringify(kinds[n])}${i < names.length - 1 ? ',' : ''}`));
	L.push('\t},', '\t"maps": {');
	const ids = Object.keys(maps).sort((a, b) => a - b);
	ids.forEach((map, i) => {
		const z = maps[map];
		const ks = Object.keys(z).sort();
		L.push(`\t\t${JSON.stringify(map)}: {`);
		ks.forEach((n, j) => {
			const pts = z[n].slice().sort((a, b) => a[0] - b[0] || a[1] - b[1]);
			L.push(`\t\t\t${JSON.stringify(n)}: ${JSON.stringify(pts.map((p) => p.join(',')).join(' '))}${j < ks.length - 1 ? ',' : ''}`);
		});
		L.push(`\t\t}${i < ids.length - 1 ? ',' : ''}`);
	});
	L.push('\t}', '}', '');
	return L.join('\n');
}

let cached = null;
// The committed points: { kinds, maps: { map: { name: [[x, y], ...] } } }, empty without the file.
function load() {
	if (cached) return cached;
	if (!fs.existsSync(FILE)) return (cached = { kinds: {}, maps: {} });
	const raw = JSON.parse(fs.readFileSync(FILE, 'utf8'));
	const maps = {};
	for (const [map, z] of Object.entries(raw.maps || {})) {
		maps[map] = {};
		for (const [name, s] of Object.entries(z)) maps[map][name] = s ? s.split(' ').map((p) => p.split(',').map(Number)) : [];
	}
	return (cached = { kinds: raw.kinds || {}, maps });
}

module.exports = { FILE, ABOUT, LINES, parse, render, load };
