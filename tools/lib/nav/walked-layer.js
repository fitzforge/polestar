'use strict';
// The walked layer of the walking maps (#4960): per cell of a map cluster (one ADT tile of `cells` x `cells`), whether
// MIN_VOTERS+ established players walked it, from the walked ground (walked.js, PRIVATE input). What it publishes is
// that aggregate only: a cell walked by fewer people reads as not walked, and no path, count or player is kept.
// The router prices a step onto ground nobody walks a little higher (Routing/Costs.lua WALKED), so a walk follows the
// ways players take. A cluster with fewer than MIN_CELLS walked cells gets no field: too few recordings there to
// tell an untrodden slope from ground nobody happened to record, and its steps cost as without the layer. A lift's
// landing (Nav/Chokepoints.lua, LIFT_YD round it) counts as walked: players stand there for the car, but a ride's
// breadcrumbs are no walk (walked.rs), so the platform's edge read as ground nobody walks and the walk to the car
// cost more than a fall off the scaffold beside it (the Cauldron's lifts).
//
//   buildLayer(open, { c, cx0, cy0, nx, ny, cells, lifts }) -> { clusters: Map(k -> Uint8Array(cells * cells) of 0/1),
//     walkedCells, clusterCount }: open() -> the walked ground (walked.js openWalked), opened again for each column
//     of clusters so the tiles read stay few
//   readMeta(navDir, c) -> { cx0, cy0, nx, ny, cells, lifts: [[wx, wy]] } of the maps' Nav<c>.lua and the lift
//     landings of their Chokepoints.lua
//   layerFile(layer, c) -> the walked/<c>.json document `forge nav pack` reads
//   encodeCluster(bits) -> string: run lengths, alternately not walked and walked (starting with not walked), each a
//     base-32 number little-endian in the maps' base64 alphabet: a symbol below 32 is its last digit, one from 32 on
//     a digit (symbol - 32) with more to follow. Cells in local order (lx * cells + ly, as the grid field).
//   decodeCluster(s, cells) -> Uint8Array (tests)

const { ADT } = require('./grid/format');
const { MIN_VOTERS } = require('./walked');

const ALPHABET = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
const MIN_CELLS = 200;
const LIFT_YD = 12;

function buildLayer(open, { c, cx0, cy0, nx, ny, cells, lifts = [] }) {
	const cs = ADT / cells;
	const clusters = new Map();
	let walkedCells = 0;
	const q = cs / 4;
	for (let tx = 0; tx < nx; tx++) {
		const walked = open();
		for (let ty = 0; ty < ny; ty++) {
			const bits = new Uint8Array(cells * cells);
			let n = 0;
			for (let lx = 0; lx < cells; lx++) {
				const wx = (cx0 + tx) * ADT + (lx + 0.5) * cs;
				for (let ly = 0; ly < cells; ly++) {
					const wy = (cy0 + ty) * ADT + (ly + 0.5) * cs;
					// the cell's four walked-ground columns (2.08 yd: half a 4.17 yd cell)
					let best = 0;
					for (const [dx, dy] of [[-q, -q], [-q, q], [q, -q], [q, q]]) best = Math.max(best, walked.at(c, wx + dx, wy + dy).ground);
					if (best >= MIN_VOTERS || lifts.some(([x, y]) => Math.hypot(wx - x, wy - y) <= LIFT_YD)) {
						bits[lx * cells + ly] = 1;
						n++;
					}
				}
			}
			if (n >= MIN_CELLS) {
				clusters.set(tx * ny + ty, bits);
				walkedCells += n;
			}
		}
	}
	return { clusters, walkedCells, clusterCount: clusters.size };
}

function encodeCluster(bits) {
	let out = '';
	const put = (n) => {
		while (n >= 32) {
			out += ALPHABET[32 + (n % 32)];
			n = Math.floor(n / 32);
		}
		out += ALPHABET[n];
	};
	let value = 0;
	let run = 0;
	for (let i = 0; i < bits.length; i++) {
		if (bits[i] === value) run++;
		else {
			put(run);
			value = bits[i];
			run = 1;
		}
	}
	put(run);
	return out;
}

function decodeCluster(s, cells) {
	const bits = new Uint8Array(cells * cells);
	let i = 0;
	let at = 0;
	let value = 0;
	while (i < s.length) {
		let n = 0;
		let scale = 1;
		for (;;) {
			const d = ALPHABET.indexOf(s[i++]);
			if (d < 32) {
				n += d * scale;
				break;
			}
			n += (d - 32) * scale;
			scale *= 32;
		}
		bits.fill(value, at, at + n);
		at += n;
		value = 1 - value;
	}
	return bits;
}

function readMeta(navDir, c) {
	const text = require('node:fs').readFileSync(require('node:path').join(navDir, 'Nav', `Nav${c}.lua`), 'utf8');
	const num = (k) => {
		const m = text.match(new RegExp(`\\b${k} = (-?\\d+),`));
		if (!m) throw new Error(`walked layer: no ${k} in Nav${c}.lua`);
		return Number(m[1]);
	};
	// the lift landings of map c: Chokepoints.lua's `PolestarNavChokepoints[c] = { ... }` block, its kind = "lift" rows
	const chokes = require('node:fs').readFileSync(require('node:path').join(navDir, 'Nav', 'Chokepoints.lua'), 'utf8');
	const block = chokes.split(/^PolestarNavChokepoints\[/m).find((b) => b.startsWith(`${c}] = {`)) || '';
	const lifts = [...block.matchAll(/wx = (-?[\d.]+), wy = (-?[\d.]+),[^\n]*kind = "lift"/g)].map((m) => [Number(m[1]), Number(m[2])]);
	return { cx0: num('cx0'), cy0: num('cy0'), nx: num('nx'), ny: num('ny'), cells: num('cells'), lifts };
}

function layerFile(layer, c, cells) {
	return {
		note: [
			`The walked layer of map ${c} (#4960; node tools/polestar.js nav walked layer): per cluster of ${cells} x ${cells} cells, where ${MIN_VOTERS}+ established players walked (players' recordings, aggregated: no path, count or player). forge nav pack writes it as the walked field (pack/encode.rs) and prices the graph with it (pack/leffe.rs our_walked).`,
		],
		map: c,
		cells,
		clusters: Object.fromEntries([...layer.clusters].map(([k, bits]) => [k, encodeCluster(bits)])),
	};
}

module.exports = { buildLayer, encodeCluster, decodeCluster, readMeta, layerFile, MIN_CELLS };
