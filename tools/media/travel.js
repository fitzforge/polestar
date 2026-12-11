'use strict';
// The arrow's travel glyphs (Nav/Arrow.lua: a leg to act on wears its way of travel in the dial, never the game's
// item or spell icon). White masks the addon tints in the arrow's colour, the dial's glow behind them.
// "Carved" (picked by Fitz, 0.4.5): solid silhouettes with
// the detail cut out, the family of the verb glyphs (tools/media/ui.js, icon-sell, icon-repair), drawn on the same
// 24-unit grid but rendered at 64 px: the dial draws them at 38 units, 76 on screen at nav.arrowScale 2.
//
//   travel-hearth     the Hearthstone: a smooth stone, its swirl carved in
//   travel-recall     a Shaman's Astral Recall: a smaller stone and the arrow that brings you back round
//   travel-teleport   a class teleport: the arcane circle, the house's four-point star in it
//   travel-moonglade  a Druid's Teleport: Moonglade: the crescent moon and a star
//   travel-portal     a portal: the standing ring, its swirl inside
//   travel-fly        a flight: a gryphon's or wyvern's spread wings, head and tail
//   travel-boat       a boat: hull, mast, two sails and a pennant
//   travel-zeppelin   a zeppelin: the long envelope, its tail fin, the gondola under it
//   travel-airship    an airship: a ship's hull under its balloon
//   travel-tram       the Deeprun Tram: the car's front, window and lamp, on its rail
//   travel-lift       a lift: the platform on its cables from the wheel, and up and down
//
//   node tools/polestar.js media travel

const path = require('node:path');
const { Canvas, sdf } = require('../lib/tga');

const SIZE = 64;
const K = SIZE / 24;
const STROKE = 2.25;
const g = (v) => v * K;

const { union, subtract } = sdf;
const line = (ax, ay, bx, by, w = STROKE) => sdf.segment(g(ax), g(ay), g(bx), g(by), g(w) / 2);
const poly = (pts) => sdf.polygon(pts.map(([x, y]) => [g(x), g(y)]));
const dot = (cx, cy, r) => sdf.circle(g(cx), g(cy), g(r));
const ring = (cx, cy, r, w = STROKE) => sdf.ring(g(cx), g(cy), g(r), g(w));
const box = (cx, cy, hw, hh, r = 0) => sdf.box(g(cx), g(cy), g(hw), g(hh), g(r));
const polyline = (pts, w = STROKE) => union(...pts.slice(1).map((p, i) => line(pts[i][0], pts[i][1], p[0], p[1], w)));

// An arc of a ring with round caps, degrees in screen space (y down), from a0 to a1 increasing.
function arc(cx, cy, r, a0, a1, w = STROKE) {
	const [px, py, pr, half] = [g(cx), g(cy), g(r), g(w) / 2];
	const t0 = (a0 * Math.PI) / 180;
	const t1 = (a1 * Math.PI) / 180;
	const e0 = [px + pr * Math.cos(t0), py + pr * Math.sin(t0)];
	const e1 = [px + pr * Math.cos(t1), py + pr * Math.sin(t1)];
	return (x, y) => {
		let a = Math.atan2(y - py, x - px);
		while (a < t0) a += Math.PI * 2;
		if (a <= t1) return Math.abs(Math.hypot(x - px, y - py) - pr) - half;
		return Math.min(Math.hypot(x - e0[0], y - e0[1]), Math.hypot(x - e1[0], y - e1[1])) - half;
	};
}

// Rotate a shape about a grid point (degrees, screen space).
function rotate(shape, deg, cx = 12, cy = 12) {
	const t = (-deg * Math.PI) / 180;
	const c = Math.cos(t), s = Math.sin(t);
	const [ox, oy] = [g(cx), g(cy)];
	return (x, y) => {
		const dx = x - ox, dy = y - oy;
		return shape(ox + dx * c - dy * s, oy + dx * s + dy * c);
	};
}

// Mirror a shape about the grid's middle column.
const mirror = (shape) => (x, y) => shape(g(24) - x, y);

// An ellipse (a scaled circle's distance: exact enough for a filled shape's edge).
const ellipse = (cx, cy, rx, ry) => (x, y) => {
	const dx = (x - g(cx)) / g(rx), dy = (y - g(cy)) / g(ry);
	return (Math.hypot(dx, dy) - 1) * Math.min(g(rx), g(ry));
};

// A spiral stroke from radius r0 to r1 over `turns`, starting at `start` degrees.
function spiral(cx, cy, r0, r1, turns, start, w = STROKE) {
	const pts = [];
	const n = Math.ceil(turns * 48);
	for (let i = 0; i <= n; i++) {
		const t = i / n, a = ((start + t * turns * 360) * Math.PI) / 180, r = r0 + (r1 - r0) * t;
		pts.push([cx + r * Math.cos(a), cy + r * Math.sin(a)]);
	}
	return polyline(pts, w);
}

// The house's guiding star: four points, the north and south ones long (ui.js guideStar).
const guideStar = (cx, cy, rx, ry, w) => poly([[cx, cy - ry], [cx + w, cy - w], [cx + rx, cy], [cx + w, cy + w], [cx, cy + ry], [cx - w, cy + w], [cx - rx, cy], [cx - w, cy - w]]);

// A wing, the left one: shoulder, the leading edge out to the tip, the fingered primaries back to the body.
const wing = poly([[10.8, 9.4], [6.4, 6], [0.8, 4.2], [2.4, 6.8], [0.8, 7.4], [2.8, 9], [1.4, 10.2], [4.2, 11], [3.6, 12.6], [7.2, 12.4], [10.8, 14.4]]);

const GLYPHS = {
	'travel-hearth': subtract(rotate(ellipse(12, 12.4, 8.2, 9.6), -18), spiral(12, 12.4, 1, 5.4, 1.35, -90, 1.9)),
	'travel-recall': union(
		subtract(rotate(ellipse(13.4, 14.4, 5.8, 6.8), -18, 13.4, 14.4), spiral(13.4, 14.4, 0.8, 3.6, 1.2, -90, 1.7)),
		arc(12, 12, 9.4, 150, 300, 2.4),
		poly([[14.2, 0.8], [19.4, 3.4], [14.6, 7.2]]),
	),
	'travel-teleport': union(
		subtract(ring(12, 12, 9.4, 2.6), union(line(12, 1.6, 12, 4, 1), line(12, 20, 12, 22.4, 1), line(1.6, 12, 4, 12, 1), line(20, 12, 22.4, 12, 1))),
		guideStar(12, 12, 5.4, 7.6, 1.6),
	),
	'travel-moonglade': union(subtract(dot(11, 13, 9), dot(15.4, 10, 7.6)), guideStar(17.4, 6.4, 2.6, 3.8, 0.9)),
	'travel-portal': union(subtract(ellipse(12, 12, 7.8, 10.2), ellipse(12, 12, 5.4, 7.8)), spiral(12, 12, 0.6, 4.2, 1.1, 90, 1.8)),
	'travel-fly': union(wing, mirror(wing), ellipse(12, 11.6, 2.4, 5), dot(12, 5.8, 2), poly([[12, 14], [16, 20.6], [12, 19.4], [8, 20.6]])),
	'travel-boat': union(
		poly([[2, 15], [22, 15], [18.4, 20.8], [5.6, 20.8]]),
		line(11.4, 2.4, 11.4, 15, 1.8),
		poly([[12.8, 3.4], [20.4, 13.4], [12.8, 13.4]]),
		poly([[10, 5.2], [10, 13.4], [4.2, 13.4]]),
		poly([[11.4, 1.4], [15.4, 2.6], [11.4, 3.8]]),
	),
	'travel-zeppelin': union(
		subtract(ellipse(11, 9.6, 9, 5.2), line(5.6, 9.6, 16.4, 9.6, 1)),
		poly([[18.4, 9.6], [22.6, 5], [22.6, 14.2]]),
		box(11, 18.6, 4.2, 1.9, 0.8),
		line(8, 14.4, 8.4, 16.8, 1.3),
		line(14, 14.4, 13.6, 16.8, 1.3),
	),
	'travel-airship': union(
		ellipse(12, 7.4, 8.4, 5),
		line(7, 11.6, 7.8, 15, 1.3),
		line(17, 11.6, 16.2, 15, 1.3),
		poly([[3, 15], [21, 15], [17.6, 20.4], [6.4, 20.4]]),
	),
	'travel-tram': union(
		subtract(box(12, 11.4, 7.2, 8, 2.6), union(box(12, 8.4, 4.6, 3, 0.8), dot(12, 15.4, 1.3))),
		line(2.4, 21.6, 21.6, 21.6, 1.6),
		line(8, 19.4, 6.6, 21.6, 1.6),
		line(16, 19.4, 17.4, 21.6, 1.6),
	),
	'travel-lift': union(
		subtract(dot(12, 3.6, 2.6), dot(12, 3.6, 1)),
		line(12, 5, 5.6, 11.6, 1.3),
		line(12, 5, 18.4, 11.6, 1.3),
		box(12, 12.8, 8, 1.7, 0.6),
		poly([[12, 15.2], [16.2, 18.8], [7.8, 18.8]]),
		poly([[12, 23.2], [16.2, 19.6], [7.8, 19.6]]),
	),
};

// Each glyph drawn at FIT of the grid about its middle: the size picked on the comparison sheet (0.4.5), the wings and
// hulls clear of the texture's edge.
const FIT = 0.88;
const fit = (shape) => (x, y) => shape(g(12) + (x - g(12)) / FIT, g(12) + (y - g(12)) / FIT) * FIT;

function generate(addonRoot) {
	const dir = path.join(addonRoot, 'Media', 'UI');
	const written = [];
	for (const [name, shape] of Object.entries(GLYPHS)) written.push(new Canvas(SIZE, SIZE).fill(fit(shape), [1, 1, 1, 1]).write(path.join(dir, `${name}.tga`)));
	return written;
}

module.exports = { name: 'travel', generate, GLYPHS, SIZE };
