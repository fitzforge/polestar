'use strict';
// Every herb, ore and fishing pool spawn point, and every spawn of the beasts Skinning's areas hunt, for the node
// spawn markers of the gathering guides (addon/Polestar/Nav/Nodes.lua):
//
//   node tools/polestar.js profession gathering spawns           # rewrite addon/Polestar/Core/NodeData.lua
//   node tools/polestar.js profession gathering spawns --check   # exit 1 when it is out of date (writes nothing)
//
// Nodes from gathering-nodes.json (nodes.js: the world database's spawns merged with node-import.json's and players'
// recorded gathers, points within 10 yards of one already taken left out). Each kind carries what the markers need:
// its skill line and skill, the kind it is a variant of (Poor Copper Vein of Copper Vein, an ooze-covered vein of
// its vein: the window's line names the kind it shares), the item whose icon marks it, the items its nodes give
// (players' gathers, a quarter of a node or more each; else the item named after it) and an objects.json id (its
// name in the player's language). Beasts: each creature of skinning.js's zone lists the world database lets a player
// skin (skinnable.json; plain, hostile to both sides) with its level and its npcs.json spawns, by creature id (the
// guides' area lines name creatures by id: `beasts`).

const path = require('node:path');
const { ROOT } = require('../../paths');
const { header } = require('../../generated');
const N = require('./nodes');
const { DIGITS } = require('./spots');
const S = require('./skinning');

// The beasts: [{ id, name, level, maps: [{ map, f, pts: [[x, y], …] }] }], by id.
function beastsOf(ctx) {
	const ids = new Set(Object.values(S.BEASTS).flat());
	const can = S.skinnable();
	const out = [];
	for (const n of Object.values(ctx.data.npcs || {})) {
		if (!n || !ids.has(Number(n.id)) || !can.has(Number(n.id))) continue;
		if (n.faction !== null && n.faction !== undefined) continue;
		if (n.rank && n.rank !== 'normal' && n.rank !== 0) continue;
		const maps = [];
		for (const [map, s] of Object.entries(n.spawns || {})) {
			const pts = [];
			let f = 'e';
			for (const [x, y] of [...(s.pts || []), ...(s.more || [])]) {
				const pt = ctx.project.point(Number(map), x, y, s.f);
				f = pt.f === 'l' ? 'l' : 'e';
				pts.push([pt.x, pt.y]);
			}
			if (pts.length) maps.push({ map: Number(map), f, pts });
		}
		if (maps.length) out.push({ id: Number(n.id), name: n.name, level: n.level, maps: maps.sort((a, b) => a.map - b.map) });
	}
	return out.sort((a, b) => a.id - b.id);
}

const OUT_DIR = path.join(ROOT, 'addon', 'Polestar', 'Core');
const OUT_FILE = 'NodeData.lua';
const LINE_ORDER = [186, 182, 356];
const MIN_SHARE = 0.25;
// A pool's catch (its icon and item), by name; a pool not listed wears the fishing pole's.
const POOL_ITEMS = {
	'Firefin Snapper School': 6359,
	'Oily Blackmouth School': 6358,
	'Sagefish School': 21071,
	'Greater Sagefish School': 21153,
	'Stonescale Eel Swarm': 13422,
	'School of Deviate Fish': 6522,
	'Patch of Elemental Water': 7070,
	'School of Tastyfish': 19807,
};
const FISHING_POLE = 6256;

// The kind a variant shares: "Poor Copper Vein" -> "Copper Vein", "Ooze Covered Thorium Vein" -> "Thorium Vein"
// when that kind exists ("Small Thorium Vein" for an ooze-covered "Thorium Vein").
function baseOf(name, names) {
	const tries = [name.replace(/^Ooze Covered /, ''), name.replace(/^(Poor|Wilted|Stunted|Large) /, '')];
	for (const t of tries) {
		if (t === name) continue;
		if (names.has(t)) return t;
		const small = `Small ${t}`;
		if (names.has(small)) return small;
	}
	return null;
}

// An item named after a kind: a herb's own name, an ore's "<metal> Ore" ("Small Thorium Vein" -> "Thorium Ore"),
// a formation's stone ("Greater Moonstone Formation" -> "Greater Moonstone").
function namedItem(name, byName) {
	const bare = name.replace(/^(Ooze Covered|Poor|Wilted|Stunted|Large|Small|Rich|Heavy) /, '');
	const metal = bare.replace(/ (Mineral Vein|Vein|Deposit|Formation|Chunk)$/, '');
	for (const n of [name, bare, `${metal} Ore`, metal, `${name.replace(/ (Mineral Vein|Vein|Deposit)$/, '')} Ore`]) {
		const ids = byName.get(n);
		if (ids) return Math.min(...ids);
	}
	return null;
}

// The kinds with points: [{ name, line, skill, base, icon, items, object }], in the file's order (Mining, then
// Herbalism, then Fishing; by skill, then name).
function kindsOf(table, objects, items, kinds) {
	const seen = new Set();
	for (const z of Object.values(table.maps)) for (const [name, k] of Object.entries(z.kinds)) if (k.pts && kinds.has(name)) seen.add(name);
	const byName = new Map();
	for (const [id, it] of Object.entries(items || {})) {
		if (!it || !it.name) continue;
		if (!byName.has(it.name)) byName.set(it.name, []);
		byName.get(it.name).push(Number(id));
	}
	const objectOf = new Map();
	for (const o of Object.values(objects)) if (o && o.name && seen.has(o.name) && (!objectOf.has(o.name) || Number(o.id) < objectOf.get(o.name))) objectOf.set(o.name, Number(o.id));
	const list = [...seen].map((name) => {
		const k = kinds.get(name);
		const y = table.yields[name] || table.yields[name.replace(/^Ooze Covered /, '')];
		let gives = y ? Object.entries(y.items).filter(([, n]) => n >= MIN_SHARE).sort((a, b) => b[1] - a[1] || a[0] - b[0]).map(([id]) => Number(id)) : [];
		if (k.line === 356) gives = POOL_ITEMS[name] ? [POOL_ITEMS[name]] : [];
		if (!gives.length && k.line !== 356) {
			const own = namedItem(name, byName);
			if (own) gives = [own];
		}
		const icon = k.line === 356 ? POOL_ITEMS[name] || FISHING_POLE : gives[0] || null;
		return { name, line: k.line, skill: k.skill, icon, items: gives, object: objectOf.get(name) || 0 };
	});
	list.sort((a, b) => LINE_ORDER.indexOf(a.line) - LINE_ORDER.indexOf(b.line) || a.skill - b.skill || (a.name < b.name ? -1 : a.name > b.name ? 1 : 0));
	const names = new Set(list.map((k) => k.name));
	const index = new Map(list.map((k, i) => [k.name, i + 1]));
	for (const k of list) {
		const b = baseOf(k.name, names);
		k.base = b ? index.get(b) : 0;
		if (!k.icon && b) k.icon = list[index.get(b) - 1].icon;
		if (!k.items.length && b) k.items = list[index.get(b) - 1].items;
	}
	return list;
}

// The frame a map's points are written in, `kinds` = [{ pts: [[x, y], …] }] changed in place: four digits hold 0-100 only,
// so a map whose points leave its Era frame (Forever's Mulgore reaches farther north) is written in Forever's frame when
// that holds them all; a point no frame holds is left out (it would show on the map's edge).
function encodable(ctx, map, f, kinds) {
	const inside = ([x, y]) => x >= 0 && x <= 100 && y >= 0 && y <= 100;
	if (kinds.every((k) => k.pts.every(inside))) return f;
	const frames = ctx.data.mapFrames || ctx.data['map-frames'] || {};
	const eb = frames.era && frames.era[map];
	const lb = frames.forever && frames.forever[map];
	if (f === 'e' && eb && lb && eb.c === lb.c) {
		const live = kinds.map((k) =>
			k.pts.map(([x, y]) => {
				const wx = eb.top + ((eb.bottom - eb.top) * y) / 100;
				const wy = eb.left + ((eb.right - eb.left) * x) / 100;
				return [((wy - lb.left) / (lb.right - lb.left)) * 100, ((wx - lb.top) / (lb.bottom - lb.top)) * 100];
			}),
		);
		if (live.every((pts) => pts.every(inside))) {
			kinds.forEach((k, j) => {
				k.pts = live[j];
			});
			return 'l';
		}
	}
	for (const k of kinds) k.pts = k.pts.filter(inside);
	return f;
}

function quantize(v) {
	return Math.max(0, Math.min(3599, Math.round((v / 100) * 3599)));
}

function pushPoints(buf, pts) {
	for (const [px, py] of pts) {
		const x = quantize(px);
		const y = quantize(py);
		buf.push(x >> 4, ((x & 0x0f) << 4) | (y >> 8), y & 0xff);
	}
}

function luaBinStr(bytes) {
	let out = '"';
	for (let i = 0; i < bytes.length; i++) {
		const b = bytes[i];
		if (b >= 32 && b <= 126 && b !== 34 && b !== 92) out += String.fromCharCode(b);
		else out += '\\' + String(b).padStart(3, '0');
	}
	return out + '"';
}

function longBrackets(text) {
	let eq = 1;
	while (text.includes(']' + '='.repeat(eq) + ']')) eq++;
	const s = '='.repeat(eq);
	return [`[${s}[`, `]${s}]`];
}

// The file's text.
function render(ctx, table = N.load(), kinds = N.nodeKinds(ctx.data.objects || {})) {
	const beasts = beastsOf(ctx);
	let beastPoints = 0;
	const beastsBuf = [];
	for (const b of beasts) {
		const mapEntries = [];
		for (const m of b.maps) {
			const rows = [{ pts: m.pts }];
			const f = encodable(ctx, String(m.map), m.f, rows);
			if (!rows[0].pts.length) continue;
			beastPoints += rows[0].pts.length;
			mapEntries.push({ map: m.map, f, pts: rows[0].pts });
		}
		const level = Array.isArray(b.level) ? b.level[0] : Number(b.level) || 0;
		const nameBytes = Buffer.from(b.name, 'utf8');
		beastsBuf.push((b.id >>> 24) & 0xff, (b.id >>> 16) & 0xff, (b.id >>> 8) & 0xff, b.id & 0xff);
		beastsBuf.push(level & 0xff, nameBytes.length & 0xff);
		for (const byte of nameBytes) beastsBuf.push(byte);
		beastsBuf.push(mapEntries.length & 0xff);
		for (const e of mapEntries) {
			beastsBuf.push((e.map >> 8) & 0xff, e.map & 0xff, e.f === 'e' ? 0 : 1, (e.pts.length >> 8) & 0xff, e.pts.length & 0xff);
			pushPoints(beastsBuf, e.pts);
		}
	}
	const list = kindsOf(table, ctx.data.objects || {}, ctx.data.items || {}, kinds);
	const index = new Map(list.map((k, i) => [k.name, i + 1]));
	const mapsBuf = [];
	let mapCount = 0;
	let points = 0;
	for (const map of Object.keys(table.maps).sort((a, b) => a - b)) {
		const z = table.maps[map];
		const rows = [];
		for (const [name, k] of Object.entries(z.kinds)) {
			const i = index.get(name);
			if (i && k.pts) rows.push({ i, pts: k.pts.split(' ').map((s) => s.split(',').map(Number)) });
		}
		const f = encodable(ctx, map, z.f === 'l' ? 'l' : 'e', rows);
		const parts = [];
		for (const { i, pts } of rows) {
			if (!pts.length) continue;
			points += pts.length;
			parts.push({ i, pts });
		}
		if (parts.length) {
			parts.sort((a, b) => a.i - b.i);
			const mid = Number(map);
			mapsBuf.push((mid >> 8) & 0xff, mid & 0xff, f === 'e' ? 0 : 1, parts.length & 0xff);
			for (const p of parts) {
				mapsBuf.push(p.i & 0xff, (p.pts.length >> 8) & 0xff, p.pts.length & 0xff);
				pushPoints(mapsBuf, p.pts);
			}
			mapCount++;
		}
	}
	const kindsPayload = list.map((k) => `${k.name}|${k.line}|${k.skill}|${k.base}|${k.icon || 0}|${k.items.join(',')}|${k.object}`).join('\n');
	const [ko, kc] = longBrackets(kindsPayload);
	const L = [
		header('lua', 'profession gathering spawns', 'tools/lib/professions/gathering/gathering-nodes.json (the world database\'s spawns merged with node-import.json\'s and players\' recorded gathers; MIT parts: LICENSE-NODES.txt) and data/forever'),
		`-- Every herb, ore and fishing pool spawn point (${points} on ${mapCount} maps) and every spawn of the beasts Skinning hunts (${beastPoints} of ${beasts.length} creatures), for the node spawn markers (Nav/Nodes.lua).`,
		'',
		'local _, ns = ...',
		'',
		'do',
		'\tlocal byte, sub, floor, concat = string.byte, string.sub, math.floor, table.concat',
		`\tlocal DIGITS = "${DIGITS}"`,
		`\tlocal kindsSrc = ${ko}`,
		kindsPayload,
		kc,
		`\tlocal mapsSrc = ${luaBinStr(mapsBuf)}`,
		`\tlocal beastsSrc = ${luaBinStr(beastsBuf)}`,
		'\tlocal function decodePoints(s, pos, n, d)',
		'\t\tlocal out = {}',
		'\t\tfor j = 1, n do',
		'\t\t\tlocal b1, b2, b3 = byte(s, pos, pos + 2)',
		'\t\t\tpos = pos + 3',
		'\t\t\tlocal x = b1 * 16 + floor(b2 / 16)',
		'\t\t\tlocal y = (b2 % 16) * 256 + b3',
		'\t\t\tout[j] = d[floor(x / 60)] .. d[x % 60] .. d[floor(y / 60)] .. d[y % 60]',
		'\t\tend',
		'\t\treturn concat(out), pos',
		'\tend',
		'\tlocal function digitChars()',
		'\t\tlocal d = {}',
		'\t\tfor i = 0, 59 do d[i] = sub(DIGITS, i + 1, i + 1) end',
		'\t\treturn d',
		'\tend',
		'\tns.NodeData = setmetatable({}, {',
		'\t\t__index = function(self, key)',
		'\t\t\tif key == "kinds" and kindsSrc then',
		'\t\t\t\tlocal out, s = {}, kindsSrc',
		'\t\t\t\tkindsSrc = nil',
		'\t\t\t\tfor line in s:gmatch("[^\\n]+") do',
		'\t\t\t\t\tlocal name, lineId, skill, base, icon, items, obj = line:match("^([^|]*)|(%d+)|(%d+)|(%d+)|(%d+)|([^|]*)|(%d+)$")',
		'\t\t\t\t\tif name then',
		'\t\t\t\t\t\tout[#out + 1] = { name, tonumber(lineId), tonumber(skill), tonumber(base), tonumber(icon), items, tonumber(obj) }',
		'\t\t\t\t\tend',
		'\t\t\t\tend',
		'\t\t\t\trawset(self, "kinds", out)',
		'\t\t\t\treturn out',
		'\t\t\telseif key == "maps" and mapsSrc then',
		'\t\t\t\tlocal out, s, d = {}, mapsSrc, digitChars()',
		'\t\t\t\tmapsSrc = nil',
		'\t\t\t\tlocal pos, len = 1, #s',
		'\t\t\t\twhile pos <= len do',
		'\t\t\t\t\tlocal m1, m2, fr, nk = byte(s, pos, pos + 3)',
		'\t\t\t\t\tpos = pos + 4',
		'\t\t\t\t\tlocal parts = { fr == 0 and "e" or "l" }',
		'\t\t\t\t\tfor k = 1, nk do',
		'\t\t\t\t\t\tlocal ki, n1, n2 = byte(s, pos, pos + 2)',
		'\t\t\t\t\t\tpos = pos + 3',
		'\t\t\t\t\t\tlocal pts',
		'\t\t\t\t\t\tpts, pos = decodePoints(s, pos, n1 * 256 + n2, d)',
		'\t\t\t\t\t\tparts[k + 1] = ki .. ":" .. pts',
		'\t\t\t\t\tend',
		'\t\t\t\t\tout[m1 * 256 + m2] = concat(parts, ";")',
		'\t\t\t\tend',
		'\t\t\t\trawset(self, "maps", out)',
		'\t\t\t\treturn out',
		'\t\t\telseif key == "beasts" and beastsSrc then',
		'\t\t\t\tlocal out, s, d = {}, beastsSrc, digitChars()',
		'\t\t\t\tbeastsSrc = nil',
		'\t\t\t\tlocal pos, len = 1, #s',
		'\t\t\t\twhile pos <= len do',
		'\t\t\t\t\tlocal i1, i2, i3, i4, lvl, nlen = byte(s, pos, pos + 5)',
		'\t\t\t\t\tpos = pos + 6',
		'\t\t\t\t\tlocal name = sub(s, pos, pos + nlen - 1)',
		'\t\t\t\t\tpos = pos + nlen',
		'\t\t\t\t\tlocal nm = byte(s, pos)',
		'\t\t\t\t\tpos = pos + 1',
		'\t\t\t\t\tlocal parts = {}',
		'\t\t\t\t\tfor k = 1, nm do',
		'\t\t\t\t\t\tlocal m1, m2, fr, n1, n2 = byte(s, pos, pos + 4)',
		'\t\t\t\t\t\tpos = pos + 5',
		'\t\t\t\t\t\tlocal pts',
		'\t\t\t\t\t\tpts, pos = decodePoints(s, pos, n1 * 256 + n2, d)',
		'\t\t\t\t\t\tparts[k] = (m1 * 256 + m2) .. (fr == 0 and "e:" or "l:") .. pts',
		'\t\t\t\t\tend',
		'\t\t\t\t\tout[((i1 * 256 + i2) * 256 + i3) * 256 + i4] = { name, lvl, concat(parts, ";") }',
		'\t\t\t\tend',
		'\t\t\t\trawset(self, "beasts", out)',
		'\t\t\t\treturn out',
		'\t\t\tend',
		'\t\tend,',
		'\t})',
		'end',
		'',
	];
	return L.join('\n');
}

module.exports = { OUT_DIR, OUT_FILE, POOL_ITEMS, baseOf, namedItem, kindsOf, beastsOf, render };
