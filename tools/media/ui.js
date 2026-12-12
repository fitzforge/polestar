'use strict';
// The UI's textures: white glyphs the addon tints at runtime (one per goal verb,
// plus the controls), a soft glow, a soft shadow for window edges, a filled
// circle, a solid white, and the addon logo. Everything is drawn here from
// signed distance shapes, so the art stays editable and owned by the project.
//
// Glyphs are designed on a 24-unit grid (stroke 2.25) and rendered at 32 px:
// the guide window shows them at 14-16 UI units, so 32 px stays crisp from UI
// scale 0.64 up to 2x without mipmaps.

const path = require('node:path');
const { Canvas, sdf } = require('../lib/tga');

const SIZE = 32;
const K = SIZE / 24;
const STROKE = 2.25;

// Grid units -> pixels.
const g = (v) => v * K;

const line = (ax, ay, bx, by, w = STROKE) => sdf.segment(g(ax), g(ay), g(bx), g(by), g(w) / 2);
const poly = (pts) => sdf.polygon(pts.map(([x, y]) => [g(x), g(y)]));
const dot = (cx, cy, r) => sdf.circle(g(cx), g(cy), g(r));
const ring = (cx, cy, r, w = STROKE) => sdf.ring(g(cx), g(cy), g(r), g(w));
const box = (cx, cy, hw, hh, r = 0) => sdf.box(g(cx), g(cy), g(hw), g(hh), g(r));
const polyline = (pts, w = STROKE) => sdf.union(...pts.slice(1).map((p, i) => line(pts[i][0], pts[i][1], p[0], p[1], w)));
// The grid point at radius r and angle deg (screen space) from (cx, cy).
const polar = (cx, cy, r, deg) => [cx + r * Math.cos((deg * Math.PI) / 180), cy + r * Math.sin((deg * Math.PI) / 180)];

// An arc of a ring with round caps. Angles in degrees, screen space (y down):
// 0 = right, 90 = down, -90 = up; drawn from a0 to a1 increasing.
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

// Rotate a shape about a point (degrees, screen space).
function rotate(shape, deg, cx = 12, cy = 12) {
	const t = (-deg * Math.PI) / 180;
	const c = Math.cos(t), s = Math.sin(t);
	const [ox, oy] = [g(cx), g(cy)];
	return (x, y) => {
		const dx = x - ox, dy = y - oy;
		return shape(ox + dx * c - dy * s, oy + dx * s + dy * c);
	};
}

const { union, subtract } = sdf;

// A five-point star, outer radius r.
function star(cx, cy, r, inner = 0.45) {
	const pts = [];
	for (let i = 0; i < 10; i++) {
		const a = (-90 + i * 36) * (Math.PI / 180);
		const rr = i % 2 === 0 ? r : r * inner;
		pts.push([cx + rr * Math.cos(a), cy + rr * Math.sin(a)]);
	}
	return poly(pts);
}

// A leaf, upright, centred at (cx, cy): the lens of two circles, 2hl long and 2hw wide, pointed at both ends.
function leaf(cx, cy, hl, hw) {
	const r = (hl * hl + hw * hw) / (2 * hw);
	return sdf.intersect(dot(cx - (r - hw), cy, r), dot(cx + (r - hw), cy, r));
}

// A bird in flight: two shallow wing arcs meeting at the body.
const bird = (cx, cy, s = 1) =>
	union(arc(cx - 4.6 * s, cy + 1.5 * s, 4.6 * s, -160, -20, 2.4), arc(cx + 4.6 * s, cy + 1.5 * s, 4.6 * s, -160, -20, 2.4));

const chevron = (deg) => rotate(polyline([[7, 9.5], [12, 14.5], [17, 9.5]], 2.5), deg);

// A pushpin, upright: the flat cap, the body narrowing under it and the
// wide collar over the needle. The body runs on into the cap and the collar
// (from their middles), so the parts meet without a seam. Its outline
// (`open`): the head's inside cut out as one hollow, each part shrunk on its
// own.
function pushpin(open) {
	const cap = box(12, 4.2, 5.4, 2.4, 1);
	const collar = box(12, 12.8, 7, 2.2, 1);
	// The body's sides run from 8.8-15.2 wide at 6.4 down to 9.8-14.2 at 11.2.
	const side = (y) => 8.8 + (y - 6.4) / 4.8;
	const body = poly([[side(4.2), 4.2], [24 - side(4.2), 4.2], [24 - side(12.8), 12.8], [side(12.8), 12.8]]);
	let head = union(cap, body, collar);
	if (open) {
		const w = g(1.5);
		head = subtract(head, union(sdf.offset(cap, -w), sdf.offset(body, -w), sdf.offset(collar, -w)));
	}
	return union(head, line(12, 15, 12, 22, 1.8));
}

const GLYPHS = {
	// Quest verbs follow the game's own vocabulary where it has one: "!" offers a
	// quest, "?" takes it back.
	'icon-accept': union(line(12, 4, 12, 13.6, 3.4), dot(12, 19.4, 2)),
	'icon-turnin': union(arc(12, 8.6, 4.6, -180, 50, 3), line(14.96, 12.12, 12, 14.6, 3), line(12, 14.6, 12, 15.1, 3), dot(12, 19.6, 2)),
	'icon-complete': union(line(6, 3.5, 6, 21, 2.4), poly([[6.5, 4], [19.5, 4], [16, 8.5], [19.5, 13], [6.5, 13]])),
	'icon-kill': union(
		poly([[20.5, 3.5], [20, 7.2], [10.6, 16.6], [7.4, 13.4], [16.8, 4]]),
		line(5.6, 11.6, 12.4, 18.4, 2.4),
		line(8.6, 15.4, 5.2, 18.8, 2.6),
		dot(4.3, 19.7, 1.9),
	),
	// An elite, rare or boss (the target button): a skull, its eyes, nose
	// and the gaps between its teeth cut out.
	'icon-elite': subtract(
		union(dot(12, 10, 8.2), box(12, 17.6, 5, 3.6, 1.2)),
		union(dot(8.7, 10.6, 2.4), dot(15.3, 10.6, 2.4), poly([[12, 13.2], [13.4, 15.8], [10.6, 15.8]]), line(10.3, 18.8, 10.3, 22, 1.3), line(13.7, 18.8, 13.7, 22, 1.3)),
	),
	'icon-collect': union(
		subtract(dot(12, 15, 6.8), line(9, 9.2, 15, 9.2, 1)),
		poly([[9.6, 6.2], [14.4, 6.2], [15.2, 9.6], [8.8, 9.6]]),
		poly([[7, 3], [17, 3], [14.6, 6.6], [9.4, 6.6]]),
	),
	'icon-goto': subtract(union(dot(12, 9.5, 6.8), poly([[6.2, 13.1], [17.8, 13.1], [12, 21.8]])), dot(12, 9.5, 2.6)),
	// The location pin's outline: a place on offer that the arrow does not lead to (the profession window's area rows).
	'icon-goto-open': (() => {
		const tip = poly([[6.2, 13.1], [17.8, 13.1], [12, 21.8]]);
		const body = union(dot(12, 9.5, 6.8), tip);
		// The inside, each part shrunk on its own (a union's distance inside is not a true one).
		// The tip's inside reaches up into the circle's (its sides carried on), so the two inner parts meet.
		const inside = union(dot(12, 9.5, 6.8 - 1.8), sdf.offset(poly([[5.67, 12.3], [18.33, 12.3], [12, 21.8]]), -g(1.8)));
		return union(subtract(body, inside), dot(12, 9.5, 1.6));
	})(),
	'icon-talk': subtract(
		union(box(12, 10.5, 9, 6.8, 2.6), poly([[6.5, 15], [12, 15], [5.6, 21]])),
		union(dot(8, 10.5, 1.35), dot(12, 10.5, 1.35), dot(16, 10.5, 1.35)),
	),
	'icon-interact': poly([[6, 2.5], [6, 19.5], [10.2, 15.6], [13.2, 21.8], [16, 20.5], [13.1, 14.3], [18.6, 14.3]]),
	'icon-use': union(
		poly([[12, 2.5], [14, 10], [21.5, 12], [14, 14], [12, 21.5], [10, 14], [2.5, 12], [10, 10]]),
		poly([[19, 2.5], [19.8, 4.2], [21.5, 5], [19.8, 5.8], [19, 7.5], [18.2, 5.8], [16.5, 5], [18.2, 4.2]]),
	),
	'icon-sethome': subtract(union(poly([[12, 2.6], [22, 11.4], [2, 11.4]]), box(12, 15.6, 6.6, 5.6)), box(12, 18.2, 1.9, 3.1, 0.4)),
	'icon-hearth': subtract(box(12, 12.4, 7, 8.8, 6.2), union(arc(12, 12.4, 3.6, -200, 100, 1.8), dot(12, 12.4, 1))),
	'icon-getfp': union(bird(10.5, 13.5, 1), line(19, 2.8, 19, 9.2, 2.2), line(15.8, 6, 22.2, 6, 2.2)),
	'icon-fly': bird(12, 12.5, 1.15),
	// Boats, zeppelins and trams: a sailing ship (map pins for docks).
	'icon-boat': union(
		poly([[2.5, 15.4], [21.5, 15.4], [18.4, 20.4], [5.6, 20.4]]),
		line(12, 2.6, 12, 15, 1.8),
		poly([[13.4, 3.6], [20, 13.2], [13.4, 13.2]]),
		poly([[10.6, 5.4], [10.6, 13.2], [5, 13.2]]),
	),
	'icon-train': union(poly([[2.2, 5.6], [11, 7.4], [11, 20.6], [2.2, 18.8]]), poly([[21.8, 5.6], [13, 7.4], [13, 20.6], [21.8, 18.8]])),
	// Chokepoints a walk passes (route stops on the map): a gate with its
	// portcullis, a bridge over its arch, a cave mouth in a hill, a lift
	// between its up and down arrows, a pass between two cliffs.
	'icon-gate': union(
		line(5, 21, 5, 10.5), line(19, 21, 19, 10.5), arc(12, 10.5, 7, -180, 0),
		line(9.6, 8, 9.6, 21, 1.6), line(14.4, 8, 14.4, 21, 1.6), line(5, 14.4, 19, 14.4, 1.6),
	),
	'icon-bridge': union(line(2.5, 9.5, 21.5, 9.5, 2.6), arc(12, 20.5, 8.5, -180, 0), line(3.5, 9.5, 3.5, 20.5), line(20.5, 9.5, 20.5, 20.5)),
	'icon-cave': subtract(poly([[1.5, 20.5], [9.6, 4], [13.4, 9.4], [15.8, 6.8], [22.5, 20.5]]), union(dot(12, 20.5, 5), box(12, 21.5, 5, 1))),
	'icon-lift': union(line(4.5, 12, 19.5, 12, 2.6), poly([[12, 2.5], [17.5, 8.5], [6.5, 8.5]]), poly([[12, 21.5], [17.5, 15.5], [6.5, 15.5]])),
	'icon-pass': union(poly([[1.5, 21], [1.5, 4], [9.2, 9.4], [10.4, 21]]), poly([[22.5, 21], [22.5, 6], [15, 10.6], [13.6, 21]])),
	'icon-buy': union(
		polyline([[2.5, 4.5], [5.4, 4.5], [8, 15.6], [18.6, 15.6]], 2.2),
		poly([[6.4, 7], [21.4, 7], [19.4, 13.2], [7.8, 13.2]]),
		dot(9.2, 19.6, 1.9),
		dot(17.2, 19.6, 1.9),
	),
	'icon-vendor': union(
		subtract(dot(15, 9.4, 6.6), dot(9, 14.6, 8.4)),
		subtract(dot(9, 14.6, 6.6), ring(9, 14.6, 4.1, 1.3)),
	),
	// While you're here's sell and repair reminders: the signs the game shows for merchants and repairers (the
	// merchant's tied coin bag, the repair anvil), drawn our way. The bag: a round sack, its neck tied and the
	// cloth gathered above the tie, a coin before it.
	'icon-sell': union(
		subtract(
			union(
				dot(10.6, 14.6, 6.6),
				poly([[8.4, 9], [12.8, 9], [15.4, 11.6], [5.8, 11.6]]),
				box(10.6, 7.6, 3.2, 1.05, 0.5),
				poly([[7, 2], [9.4, 3.4], [10.6, 2.2], [11.8, 3.4], [14.2, 2], [13, 5.8], [8.2, 5.8]]),
			),
			dot(17.4, 17.6, 5.6),
		),
		subtract(dot(17.4, 17.6, 4.2), ring(17.4, 17.6, 2.2, 1.1)),
	),
	// The anvil, its horn to the left, and a hammer striking it.
	'icon-repair': union(
		poly([[2.4, 12.6], [16.6, 12.6], [16.6, 15], [13.6, 17.2], [10.4, 17.2], [7.6, 15], [5, 15]]),
		box(12, 18.8, 1.9, 1.8),
		box(12, 21, 5.6, 1.3, 0.5),
		rotate(union(box(14.6, 7, 4.8, 1.8, 0.4), line(14.6, 7, 14.6, -0.6, 1.9)), 42, 14.6, 7),
	),
	'icon-level': union(polyline([[6, 12.5], [12, 6.5], [18, 12.5]], 2.6), polyline([[6, 18.5], [12, 12.5], [18, 18.5]], 2.6)),
	'icon-note': subtract(dot(12, 12, 9.5), union(line(12, 10.6, 12, 17, 2.5), dot(12, 7.1, 1.6))),
	// Professions: rising bars for a skill rank, a scroll for a recipe to
	// learn, an anvil for crafting.
	'icon-skill': union(box(5.5, 16.5, 2.3, 4.5, 0.8), box(12, 13.5, 2.3, 7.5, 0.8), box(18.5, 10, 2.3, 11, 0.8)),
	'icon-learn': union(
		subtract(box(12, 12, 6.6, 7.4, 0.6), union(line(8.8, 9.6, 15.2, 9.6, 1.3), line(8.8, 12.6, 15.2, 12.6, 1.3), line(8.8, 15.6, 13, 15.6, 1.3))),
		box(12, 3.6, 8.6, 1.9, 1.9),
		box(12, 20.4, 8.6, 1.9, 1.9),
	),
	'icon-craft': union(
		poly([[2.5, 6], [16.5, 6], [16.5, 7.4], [21.5, 7.4], [18, 11.6], [16, 11.6], [14.2, 14.2], [9.8, 14.2], [8, 11.6], [6, 11.6]]),
		box(12, 16.4, 2.6, 2.4),
		box(12, 19.8, 6.2, 1.6, 0.6),
	),
	// Reputation: a heraldic shield with a chevron cut through it.
	'icon-rep': subtract(
		union(box(12, 7.6, 8, 4.6, 1.2), poly([[4, 9], [20, 9], [19.2, 14.2], [12, 21.8], [4.8, 14.2]])),
		polyline([[7.4, 11.6], [12, 15.2], [16.6, 11.6]], 2),
	),
	// Exploration: a compass rose.
	'icon-explore': union(
		ring(12, 12, 9, 1.8),
		subtract(poly([[12, 4.6], [15, 12], [12, 19.4], [9, 12]]), dot(12, 12, 1.1)),
	),
	// Free mode, your own way: a figure running to the right, the head
	// ahead of the body, one arm and one leg thrown forward, the others back.
	// Strokes a touch heavier than the line glyphs' so it holds at 16 px.
	'icon-freemode': union(
		dot(15.4, 4.3, 2.45),
		line(13.7, 8.6, 10.9, 13.9, 3.2),
		polyline([[13.2, 9.4], [9.5, 10.1], [7.1, 12.9]], 2.5),
		polyline([[13.3, 9.4], [16.4, 11.9], [19.2, 10.4]], 2.5),
		polyline([[10.9, 13.9], [14.9, 15.8], [14.1, 20.8]], 2.7),
		line(14.1, 20.8, 16.6, 20.8, 2.5),
		polyline([[10.9, 13.9], [8.7, 17.9], [4.4, 19.1]], 2.7),
	),
	// A dungeon or raid entrance: an archway open at the ground, a portal
	// spark inside it.
	'icon-dungeon': union(
		subtract(union(box(12, 15.6, 7.6, 6), dot(12, 9.6, 7.6)), union(box(12, 17.4, 4.4, 4.6), dot(12, 12.8, 4.4))),
		poly([[12, 10.4], [12.9, 13.2], [15.4, 14], [12.9, 14.8], [12, 17.6], [11.1, 14.8], [8.6, 14], [11.1, 13.2]]),
	),
	// Group content and hard fights (#3580): two heads side by side, the one
	// in front cut clear of the one behind. A party, not a skull (a kill
	// target) and not a sword (a fight): bring friends.
	'icon-group': (() => {
		const front = union(dot(8.4, 9.6, 3.7), sdf.intersect(dot(8.4, 22.6, 7.6), box(8.4, 18.8, 8, 3.4)));
		const back = union(dot(16, 7.2, 3.3), sdf.intersect(dot(16, 19.8, 6.8), box(16, 16.4, 7.4, 3.4)));
		return union(front, subtract(back, sdf.offset(front, g(1.5))));
	})(),
	// Attunements and keys (#3877): a key, its bow a ring on the left, two
	// teeth under the end of its shaft.
	key: union(
		ring(7.2, 12, 4.4, 2.6),
		line(11.4, 12, 21.6, 12, 2.6),
		line(17.2, 12, 17.2, 16.6, 2.4),
		line(20.6, 12, 20.6, 15.6, 2.4),
	),
	// Options in the hub rail: three tracks with their knobs (not the gear,
	// which is the Gear section's).
	sliders: union(
		line(4, 6.5, 20, 6.5, 1.9), line(4, 12, 20, 12, 1.9), line(4, 17.5, 20, 17.5, 1.9),
		dot(8.5, 6.5, 2.7), dot(15.5, 12, 2.7), dot(10.5, 17.5, 2.7),
	),
	// Achievement: a trophy cup.
	'icon-achieve': union(
		subtract(union(box(12, 5.4, 6.4, 1.9), dot(12, 7.6, 6.4)), box(12, 1.4, 7, 3)),
		arc(5.4, 8.4, 2.6, 90, 300, 1.8),
		arc(18.6, 8.4, 2.6, -120, 90, 1.8),
		box(12, 15.2, 1.4, 2.4),
		box(12, 19.6, 5.4, 1.8, 0.6),
	),
	// Guides, the hub rail's own section: an open book, its pages lined.
	guides: subtract(
		union(
			poly([[11.1, 7.2], [11.1, 20.6], [7, 18.8], [2.2, 19.4], [2.2, 5.4], [7, 4.8]]),
			poly([[12.9, 7.2], [12.9, 20.6], [17, 18.8], [21.8, 19.4], [21.8, 5.4], [17, 4.8]]),
		),
		union(line(4.8, 9.8, 8.8, 9.6, 1.2), line(4.8, 13.4, 8.8, 13.2, 1.2), line(15.2, 9.6, 19.2, 9.8, 1.2), line(15.2, 13.2, 19.2, 13.4, 1.2)),
	),
	// Mounts: a horseshoe, toe up, the heels cut flat and turned in, nailed.
	'icon-mount': subtract(
		ring(12, 12.4, 7, 4),
		union(
			poly([[12, 12.4], polar(12, 12.4, 20, 58), polar(12, 12.4, 20, 122)]),
			...[160, 212, 328, 20].map((a) => dot(...polar(12, 12.4, 7, a), 0.8)),
		),
	),
	// Treasure: a chest, its arched lid over the body, the clasp on the seam.
	'icon-treasure': union(
		subtract(
			union(sdf.intersect(dot(12, 18.6, 14), box(12, 8.4, 9, 4)), box(12, 16.2, 9, 4.8, 1)),
			union(line(2, 11.6, 22, 11.6, 1.3), box(12, 12.4, 2.6, 3.2, 0.8)),
		),
		box(12, 12.6, 1.4, 2, 0.4),
	),
	// The professions, for chrome (a guide's tab, its row in the guide lists, Lookup): one glyph each in the house
	// style, tinted by the look as the category glyphs are (the profession window's rows keep the game's own art).
	// Drawn for the tab's 14 px (9 at the 0.64 UI scale): one bold silhouette each, strokes no thinner than
	// icon-level's chevrons, no cut or detail under 2 units (it closes up at that size).
	// Mining: a pick upright, its heavy double-pointed head across the top, a stubby handle.
	'prof-mining': union(
		poly([[1.2, 13.2], [3.6, 6.8], [12, 2.8], [20.4, 6.8], [22.8, 13.2], [17.2, 9.8], [12, 8.8], [6.8, 9.8]]),
		box(12, 14.6, 1.9, 7.8, 0.6),
	),
	// Herbalism: a sprig, one stem and three leaves, one at its top and one out to each side (a lone leaf reads as a
	// flame or a bean at the tab's size).
	'prof-herbalism': union(
		line(12, 22, 12, 9, 2.6),
		leaf(12, 5.8, 5.4, 3.4),
		rotate(leaf(7.4, 12.6, 4.8, 3), -50, 7.4, 12.6),
		rotate(leaf(16.6, 14.2, 4.8, 3), 50, 16.6, 14.2),
	),
	// Skinning: a curved skinning knife on the diagonal, its edge sweeping up to the point, a clear gap to the grip.
	'prof-skinning': rotate(
		union(sdf.intersect(box(15.4, 12, 7.4, 4.2), dot(13, 2.6, 13.4)), box(3.6, 9.6, 3.6, 2.2, 1.2)),
		-35,
	),
	// Fishing: a fish, its body and forked tail.
	'prof-fishing': subtract(
		union(
			sdf.intersect(dot(10.4, 18.4, 11.4), dot(10.4, 5.6, 11.4)),
			poly([[16.4, 12], [22.4, 6.4], [21, 12], [22.4, 17.6]]),
		),
		dot(6.4, 10.6, 1.3),
	),
	// Tailoring: open scissors, their blades crossed over the two finger loops.
	'prof-tailoring': union(
		line(9, 15, 18.6, 2, 3), line(15, 15, 5.4, 2, 3),
		ring(7, 18.6, 3.2, 2.4), ring(17, 18.6, 3.2, 2.4),
	),
	// Blacksmithing: a smith's hammer upright, its heavy head across the top (icon-craft is the anvil).
	'prof-blacksmithing': union(
		box(11, 6.6, 9, 4, 0.8),
		box(21.2, 6.6, 1.6, 2.6, 0.4),
		box(11, 15.6, 2, 7.2, 0.8),
	),
	// Alchemy: a round-bottomed flask, its neck and rim.
	'prof-alchemy': union(
		box(12, 2.8, 4.2, 1.6, 0.8),
		box(12, 6.4, 2.8, 3.2),
		dot(12, 15, 7.6),
	),
	// Engineering: a cog of six teeth, its hub open.
	'prof-engineering': subtract(
		union(dot(12, 12, 7), ...[0, 60, 120].map((a) => rotate(box(12, 12, 2.8, 10.4, 0.6), a))),
		dot(12, 12, 3.4),
	),
	// First Aid: the medic's cross cut through a rounded square.
	'prof-first-aid': subtract(box(12, 12, 9.6, 9.6, 2.6), union(box(12, 12, 2.4, 6.4, 0.4), box(12, 12, 6.4, 2.4, 0.4))),
	// Cooking: a pot with its handles under its lid and the lid's knob.
	'prof-cooking': union(
		box(12, 15.4, 8, 5.8, 2.4),
		box(12, 8.4, 9.6, 1.8, 0.9),
		dot(12, 5.2, 2.2),
		box(12, 12.6, 11.2, 1.7, 0.85),
	),
	// Enchanting: a wand on the diagonal, a big five-point star at its tip (a five-point star: the four-point one is
	// Polestar's own emblem).
	'prof-enchanting': union(
		line(3.4, 20.6, 11, 13, 3.2),
		star(14.8, 9.6, 8.6, 0.48),
	),
	// Leatherworking: a stretched hide, its sides drawn in between the four pegged corners.
	'prof-leatherworking': union(
		subtract(box(12, 12, 8.4, 8.4, 1), union(dot(12, -2.6, 7), dot(12, 26.6, 7), dot(-2.6, 12, 7), dot(26.6, 12, 7))),
		dot(2.8, 2.8, 2.2), dot(21.2, 2.8, 2.2), dot(2.8, 21.2, 2.2), dot(21.2, 21.2, 2.2),
	),
	// Lockpicking: a padlock, its shackle over the body, the keyhole cut through it.
	'prof-lockpicking': union(
		subtract(box(12, 15.4, 8.4, 6.8, 1.6), union(dot(12, 13.8, 2), box(12, 17, 1.1, 2.6))),
		subtract(arc(12, 8.6, 5, 180, 360, 3.2), box(12, 12, 9, 1)),
		line(7, 8.6, 7, 9.6, 3.2), line(17, 8.6, 17, 9.6, 3.2),
	),
	// Camping: a tent, its door open, the ridge pole's tip above it (a campfire's flame and logs run together small).
	'prof-camping': union(
		subtract(poly([[1.6, 21], [12, 4.6], [22.4, 21]]), poly([[12, 11.4], [8.4, 21.4], [15.6, 21.4]])),
		line(12, 2.4, 12, 6, 2.4),
	),

	check: polyline([[5, 12.6], [10, 17.4], [19.2, 7]], 3),
	cross: union(line(6.5, 6.5, 17.5, 17.5, 2.8), line(17.5, 6.5, 6.5, 17.5, 2.8)),
	close: union(line(7.5, 7.5, 16.5, 16.5, 2.1), line(16.5, 7.5, 7.5, 16.5, 2.1)),
	'chevron-down': chevron(0),
	'chevron-up': chevron(180),
	'chevron-left': chevron(90),
	'chevron-right': chevron(-90),
	gear: subtract(
		union(dot(12, 12, 6.6), ...[0, 45, 90, 135].map((a) => rotate(box(12, 12, 1.9, 9.4, 0.6), a))),
		dot(12, 12, 2.7),
	),
	search: union(ring(10.5, 10.5, 6, 2.4), line(15, 15, 20.2, 20.2, 2.8)),
	lock: union(box(12, 15.4, 7.2, 5.6, 1.4), arc(12, 9, 4.2, -180, 0, 2.3), line(7.8, 9, 7.8, 10.4, 2.3), line(16.2, 9, 16.2, 10.4, 2.3)),
	// Pause (the guide window's menu bar, the minimap menu): two bars.
	pause: union(box(8.5, 12, 2.5, 7.6, 1), box(15.5, 12, 2.5, 7.6, 1)),
	// Move (a setting's frame, placed in Move frames): a cross with an
	// arrowhead at each of its four ends.
	move: union(
		line(12, 3.4, 12, 20.6, 2), line(3.4, 12, 20.6, 12, 2),
		polyline([[9.4, 6], [12, 3.4], [14.6, 6]], 2), polyline([[9.4, 18], [12, 20.6], [14.6, 18]], 2),
		polyline([[6, 9.4], [3.4, 12], [6, 14.6]], 2), polyline([[18, 9.4], [20.6, 12], [18, 14.6]], 2),
	),
	// A link to another page (the settings' cross-link rows): two chain
	// links, overlapping, on the diagonal.
	link: rotate(union(
		subtract(box(8, 12, 5.6, 3.6, 3.6), box(8, 12, 3.6, 1.6, 1.6)),
		subtract(box(16, 12, 5.6, 3.6, 3.6), box(16, 12, 3.6, 1.6, 1.6)),
	), -45),
	menu: union(dot(5.5, 12, 2), dot(12, 12, 2), dot(18.5, 12, 2)),
	skip: union(poly([[4.5, 5.5], [15, 12], [4.5, 18.5]]), line(18.5, 6, 18.5, 18, 2.6)),
	// Report a problem: a beetle from above, its shell split down the back,
	// the head apart from it, three legs a side.
	bug: union(
		subtract(box(12, 14.4, 5.6, 6.6, 5.6), line(12, 11.4, 12, 22, 1.3)),
		sdf.intersect(dot(12, 6.6, 3.2), box(12, 4.6, 4, 2)),
		line(7.2, 11.6, 3.4, 9.4, 2), line(6.8, 15, 2.8, 15, 2), line(7.2, 18.4, 3.6, 20.6, 2),
		line(16.8, 11.6, 20.6, 9.4, 2), line(17.2, 15, 21.2, 15, 2), line(16.8, 18.4, 20.4, 20.6, 2),
	),
	star: star(12, 12.8, 10),
	resize: union(line(20, 9, 9, 20, 1.8), line(20, 15, 15, 20, 1.8)),
	compact: union(line(5, 8, 19, 8, 2.4), line(5, 12, 19, 12, 2.4), line(5, 16, 13, 16, 2.4)),
	reset: union(arc(12, 12.5, 7.2, -150, 160, 2.4), poly([[2.2, 4.4], [9.4, 6.2], [4.4, 11.4]])),
	// New to the player (the settings' rows and sidebar): a ring, so it
	// differs from the changed dot in shape as well as colour.
	ring: ring(12, 12, 9, 6),
	circle: (x, y) => Math.hypot(x - SIZE / 2, y - SIZE / 2) - (SIZE / 2 - 1),
	// Options pages and shell controls.
	window: subtract(box(12, 12, 9.4, 8.4, 2), union(box(12, 13.9, 7.2, 4.3, 0.6), dot(6.6, 6.4, 0.9), dot(9.4, 6.4, 0.9))),
	bolt: poly([[13.6, 2.2], [5.2, 13.6], [11, 13.6], [9.8, 21.8], [18.8, 9.6], [12.8, 9.6]]),
	palette: union(ring(12, 12, 8.4, 2.2), (x, y) => Math.max(Math.hypot(x - g(12), y - g(12)) - g(8.4), g(12) - x)),
	record: union(ring(12, 12, 9, 2), dot(12, 12, 4.4)),
	info: subtract(dot(12, 12, 9.5), union(line(12, 10.6, 12, 17, 2.5), dot(12, 7.1, 1.6))),
	plus: union(line(12, 5, 12, 19, 2.4), line(5, 12, 19, 12, 2.4)),
	reload: union(arc(12, 12.5, 7.2, -60, 250, 2.4), poly([[19.6, 2.6], [20.4, 10], [13.2, 8.2]])),
	// Turn off (Free mode's Turn off Free mode): a power mark, the ring open at the top round the bar.
	power: union(arc(12, 13, 7.6, -50, 230, 2.4), line(12, 3, 12, 11.4, 2.4)),
	// A speaker and two waves: a sound you can hear before you pick it.
	speaker: union(
		box(5.4, 12, 2.6, 3.4, 0.6),
		poly([[7.6, 8.6], [13, 4.4], [13, 19.6], [7.6, 15.4]]),
		arc(13.4, 12, 4.4, -48, 48, 2.2),
		arc(13.4, 12, 8.2, -50, 50, 2.2),
	),
	// A bell, its knob on top and its clapper under the rim: the alerts and
	// toasts the guide puts up (the settings' Guide window tab on Alerts & toasts).
	bell: union(
		dot(12, 3.6, 1.4),
		dot(12, 9.6, 5.8),
		poly([[6.2, 9.6], [17.8, 9.6], [18.4, 15.2], [20, 17], [4, 17], [5.6, 15.2]]),
		dot(12, 19.6, 2.1),
	),
	// A bin, its lid and handle over a tapered body with two slots: delete
	// (a saved setup's card in the settings).
	trash: union(
		line(4.6, 6.6, 19.4, 6.6, 2.2),
		polyline([[9.4, 6.6], [9.4, 3.8], [14.6, 3.8], [14.6, 6.6]], 2),
		subtract(poly([[6.4, 9], [17.6, 9], [16.6, 20.6], [7.4, 20.6]]), union(line(10.2, 11.8, 10.2, 17.8, 1.6), line(13.8, 11.8, 13.8, 17.8, 1.6))),
	),
	// An eye: look through (the settings window's Peek).
	eye: union(
		subtract(sdf.intersect(dot(12, 21, 14), dot(12, 3, 14)), sdf.intersect(dot(12, 21, 12.1), dot(12, 3, 12.1))),
		dot(12, 12, 2.9),
	),
	layers: union(
		poly([[12, 3], [21, 8], [12, 13], [3, 8]]),
		polyline([[3.6, 12.2], [12, 16.8], [20.4, 12.2]], 2.1),
		polyline([[3.6, 16.2], [12, 20.8], [20.4, 16.2]], 2.1),
	),
	// Integrations (other addons Polestar works with): a plug, two prongs
	// over its body, the cable out of the bottom.
	plug: union(
		line(9, 2.8, 9, 7.6, 2.2), line(15, 2.8, 15, 7.6, 2.2),
		box(12, 11.2, 6.6, 3.8, 1.4),
		poly([[8.4, 14.4], [15.6, 14.4], [13.6, 18], [10.4, 18]]),
		line(12, 17.4, 12, 21.4, 2.25),
	),
	// Gamepad (UI/Gamepad.lua): the options page's controller, and the
	// PlayStation face buttons drawn as their shapes (Xbox's are letters, set
	// as text). The D-pad uses the chevrons.
	gamepad: subtract(
		union(
			box(12, 10.6, 9.6, 4.8, 3.4),
			rotate(box(5.6, 15.4, 2.8, 4.6, 2.6), 18, 5.6, 15.4),
			rotate(box(18.4, 15.4, 2.8, 4.6, 2.6), -18, 18.4, 15.4),
		),
		union(box(7.2, 10.6, 2.9, 0.8), box(7.2, 10.6, 0.8, 2.9), dot(16.2, 9, 1.15), dot(18.4, 11.4, 1.15)),
	),
	'pad-cross': union(line(6.5, 6.5, 17.5, 17.5, 2.6), line(17.5, 6.5, 6.5, 17.5, 2.6)),
	'pad-circle': ring(12, 12, 6.6, 2.6),
	'pad-square': subtract(box(12, 12, 6.8, 6.8), box(12, 12, 4.2, 4.2)),
	'pad-triangle': polyline([[12, 4.6], [19.4, 17.6], [4.6, 17.6], [12, 4.6]], 2.6),
	// A pushpin, leaning right (Free mode's pin: the quest it takes first),
	// its head, body and collar over the needle. Filled: pinned; its outline:
	// not pinned. Not the location pin of a place (icon-goto).
	pin: rotate(pushpin(false), 35),
	'pin-open': rotate(pushpin(true), 35),
};

function glyph(shape) {
	return new Canvas(SIZE, SIZE).fill(shape, [1, 1, 1, 1]);
}

// A glyph with a dark rim baked in, for art over the game world (the nameplate
// icons): the rim stays dark under SetVertexColor, so the tinted glyph reads
// on bright ground (snow, sand, sky) as well as dark.
function outlined(shape) {
	return new Canvas(SIZE, SIZE).fill(sdf.offset(shape, 1.7), [0.04, 0.03, 0.02, 0.9]).fill(shape, [1, 1, 1, 1]);
}

// The Discord mark, only ever beside the link to the Polestar Discord: the
// symbol from Discord's brand kit (discord.com/branding) exactly as it is
// published, scaled whole to 21 grid units wide and centred, filled white
// and tinted Discord's Blurple at runtime (the Theme token `discord`). It is
// Discord's trademark, the one mark Polestar ships that it did not draw
// (THIRD_PARTY.md).
const DISCORD_SYMBOL = 'M40.575 0C39.9562 1.09866 39.4006 2.2352 38.8954 3.397C34.0967 2.67719 29.2096 2.67719 24.3982 3.397C23.9057 2.2352 23.3374 1.09866 22.7186 0C18.2104 0.770324 13.8157 2.12155 9.64839 4.02841C1.38951 16.2652 -0.845688 28.1863 0.265599 39.9432C5.10222 43.517 10.5197 46.2447 16.2909 47.9874C17.5916 46.2447 18.7407 44.3883 19.7257 42.4562C17.8568 41.7616 16.0509 40.8903 14.3208 39.88C14.7755 39.5517 15.2175 39.2107 15.6468 38.8824C25.7873 43.6559 37.5316 43.6559 47.6847 38.8824C48.1141 39.236 48.5561 39.577 49.0107 39.88C47.2806 40.9029 45.4748 41.7616 43.5931 42.4688C44.5781 44.4009 45.7273 46.2573 47.028 48C52.7991 46.2573 58.2167 43.5422 63.0533 39.9684C64.3666 26.3299 60.8055 14.5099 53.6452 4.04104C49.4905 2.13418 45.0959 0.782952 40.5876 0.0252565L40.575 0ZM21.1401 32.7072C18.0209 32.7072 15.4321 29.8785 15.4321 26.3804C15.4321 22.8824 17.9199 20.041 21.1275 20.041C24.3351 20.041 26.886 22.895 26.8354 26.3804C26.7849 29.8658 24.3224 32.7072 21.1401 32.7072ZM42.1788 32.7072C39.047 32.7072 36.4834 29.8785 36.4834 26.3804C36.4834 22.8824 38.9712 20.041 42.1788 20.041C45.3864 20.041 47.9246 22.895 47.8741 26.3804C47.8236 29.8658 45.3611 32.7072 42.1788 32.7072Z';
const DISCORD_W = 64, DISCORD_H = 48; // the symbol's viewBox

// An SVG path of absolute M, L, C and Z commands -> its subpaths as point
// lists, each cubic flattened into `steps` segments. A point repeating the
// one before it (or a closing point on the first) is dropped: a zero-length
// edge has no direction, and the polygon closes itself.
function svgSubpaths(d, steps = 16) {
	const tokens = d.match(/[MLCZ]|-?(?:\d+\.?\d*|\.\d+)(?:e-?\d+)?/gi);
	const out = [];
	let pts = null, i = 0, cmd = null;
	const num = () => Number(tokens[i++]);
	const add = (x, y) => {
		const last = pts[pts.length - 1];
		if (!last || last[0] !== x || last[1] !== y) pts.push([x, y]);
	};
	while (i < tokens.length) {
		if (/^[MLCZ]$/i.test(tokens[i])) cmd = tokens[i++].toUpperCase();
		if (cmd === 'M') {
			pts = [];
			out.push(pts);
			add(num(), num());
			cmd = 'L';
		} else if (cmd === 'L') {
			add(num(), num());
		} else if (cmd === 'C') {
			const [x0, y0] = pts[pts.length - 1];
			const x1 = num(), y1 = num(), x2 = num(), y2 = num(), x3 = num(), y3 = num();
			for (let k = 1; k <= steps; k++) {
				const t = k / steps, u = 1 - t;
				add(u * u * u * x0 + 3 * u * u * t * x1 + 3 * u * t * t * x2 + t * t * t * x3, u * u * u * y0 + 3 * u * u * t * y1 + 3 * u * t * t * y2 + t * t * t * y3);
			}
		} else if (cmd === 'Z') {
			const [first, last] = [pts[0], pts[pts.length - 1]];
			if (pts.length > 1 && first[0] === last[0] && first[1] === last[1]) pts.pop();
			cmd = null;
		} else {
			throw new Error(`svgSubpaths: unsupported path data at "${tokens[i]}"`);
		}
	}
	return out;
}

// The symbol's first subpath is its outline, the other two its eyes.
function discordMark() {
	const s = 21 / DISCORD_W;
	const ox = 12 - (DISCORD_W * s) / 2, oy = 12 - (DISCORD_H * s) / 2;
	const [outline, ...eyes] = svgSubpaths(DISCORD_SYMBOL).map((pts) => poly(pts.map(([x, y]) => [ox + x * s, oy + y * s])));
	return subtract(outline, union(...eyes));
}

// A soft round glow: opaque-ish centre falling to nothing at the edge.
function glow() {
	return new Canvas(64, 64).fill(sdf.circle(32, 32, 6), [1, 1, 1, 1], { feather: 50 });
}

// A soft box for nine-slicing window shadows: the shape occupies the middle
// 24 px and fades to zero 16 px out. Slice at 20 px from each edge.
function shadow() {
	return new Canvas(64, 64).fill(sdf.box(32, 32, 12, 12, 2), [1, 1, 1, 1], { feather: 22 });
}

function white() {
	return new Canvas(8, 8).fill(() => -1, [1, 1, 1, 1]);
}

// The switch (Theme/Widgets.lua W.Toggle, W.Switch) and the slider's thumb,
// each part one texture drawn whole at its own shape, at three sizes. The
// client makes no mipmaps for these files, so a texture shrunk to under half
// its size aliases at its edge; Theme.SharpMedia picks the smallest size at
// or above the part's height on screen, so none is ever shrunk by two or
// more, from UI scale 0.64 on a 1080p screen to 1.5 on a 4K one.
//   disc-N            the knob and the thumb (N x N)
//   switch-edge-N     the 36x18 track's outline, filled (2N x N)
//   switch-fill-N     the track's fill, one unit (N/18 px) inside the edge
//   switch-focus-N    the focus ring: a 44x26 capsule ring 2 units wide, in
//                     a 52x26 texture (drawn 4 units round the track)
//   knob-shadow       one soft disc, blurred past any aliasing: the knob's
//                     edge sits at 14/18 of its radius, still about half
//                     strength there, fading out at the texture's edge
// A wider capsule (the knob held down, chips) is a disc's two halves with
// its middle column stretched between them (W.Capsule).
const SHARP_SIZES = [16, 32, 64];
function disc(n) {
	return new Canvas(n, n).fill(sdf.circle(n / 2, n / 2, n / 2 - 0.5), [1, 1, 1, 1]);
}
const capsuleShape = (cx, cy, hw, hh) => sdf.box(cx, cy, hw, hh, hh);
function switchEdge(n) {
	return new Canvas(2 * n, n).fill(capsuleShape(n, n / 2, n - 0.5, n / 2 - 0.5), [1, 1, 1, 1]);
}
function switchFill(n) {
	const e = n / 18;
	return new Canvas(2 * n, n).fill(capsuleShape(n, n / 2, n - 0.5 - e, n / 2 - 0.5 - e), [1, 1, 1, 1]);
}
function switchFocus(n) {
	const u = n / 26;
	const mid = capsuleShape(n, n / 2, 22 * u - 0.5 - u, 13 * u - 0.5 - u);
	return new Canvas(2 * n, n).fill((x, y) => Math.abs(mid(x, y)) - u, [1, 1, 1, 1]);
}
function knobShadow() {
	return new Canvas(32, 32).fill(sdf.circle(16, 16, 12.5), [1, 1, 1, 1], { feather: 7 });
}

// ---------------------------------------------------------------------------
// Identity. The Polestar emblem is a four-point guiding star set in a fine
// ring: long north/south rays that break through the ring, short east/west
// rays inside it. Provenance: drawn here, procedurally, licence-free.
// ---------------------------------------------------------------------------

const GOLD = [0.9, 0.73, 0.4];
const GOLD_LIGHT = [1, 0.93, 0.76];
const NAVY = [0.039, 0.051, 0.086];

// A four-point star: tips at (cx, cy -/+ ry) and (cx -/+ rx, cy), waist w.
function guideStar(cx, cy, rx, ry, w) {
	return sdf.polygon([[cx, cy - ry], [cx + w, cy - w], [cx + rx, cy], [cx + w, cy + w], [cx, cy + ry], [cx - w, cy + w], [cx - rx, cy], [cx - w, cy - w]]);
}

// The emblem on a canvas of side n (white, tintable).
function emblemShape(n) {
	const c = n / 2;
	const s = n / 128;
	const ring = sdf.subtract(sdf.ring(c, c, 44 * s, 2.6 * s), sdf.box(c, c, 7 * s, 60 * s));
	return sdf.union(ring, guideStar(c, c, 30 * s, 60 * s, 7.5 * s));
}

// The in-game emblem (emblem.tga): the same mark a touch bolder than the
// website's line art, a ring 4 units wide and fuller rays, so it still reads
// as the app icon does when the client draws it at 36-48px.
function emblem() {
	const n = 128, c = 64;
	const ring = sdf.subtract(sdf.ring(c, c, 44, 4), sdf.box(c, c, 10.5, 60));
	return new Canvas(n, n).fill(sdf.union(ring, guideStar(c, c, 34, 60, 10)), [1, 1, 1, 1]);
}

// The emblem's hot centre: the small bright star the website and the app
// icon draw over the gold one (polestar-site components/brand.tsx EMBLEM_HOT),
// white and tintable, on the same 128 canvas so it lies over emblem.tga 1:1.
function emblemHot() {
	return new Canvas(128, 128).fill(guideStar(64, 64, 10, 18, 2.8), [1, 1, 1, 1]);
}

// The same emblem as fine linework, for faint watermarks behind content:
// a hollow star and a double ring, so it reads as an engraving at 3% alpha.
function watermark() {
	const n = 256, c = 128;
	const star = guideStar(c, c, 62, 122, 15);
	const hollow = (x, y) => Math.abs(star(x, y)) - 1.1;
	const rings = sdf.union(sdf.ring(c, c, 90, 2), sdf.ring(c, c, 98, 1));
	const cut = sdf.box(c, c, 16, 124);
	return new Canvas(n, n).fill(sdf.union(hollow, sdf.subtract(rings, cut)), [1, 1, 1, 1]);
}

// The addon logo (TOC IconTexture): the gold emblem on a night tile.
function logo() {
	const c = new Canvas(64, 64);
	const tile = sdf.box(32, 32, 30, 30, 12);
	c.fill(tile, [...NAVY, 1]);
	c.fill(sdf.intersect(tile, sdf.circle(32, 32, 3)), [...GOLD, 0.35], { feather: 44 });
	c.fill(sdf.intersect(tile, emblemShape(64)), [...GOLD, 1]);
	c.fill(guideStar(32, 32, 5, 9, 1.4), [...GOLD_LIGHT, 1]);
	c.fill(sdf.ring(32, 32, 29.5, 1), [1, 1, 1, 0.07]);
	return c;
}

// Deterministic noise, so regenerating never churns the committed files.
function prng(seed) {
	let a = seed >>> 0;
	return () => {
		a = (a + 0x6d2b79f5) >>> 0;
		let t = a;
		t = Math.imul(t ^ (t >>> 15), t | 1);
		t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
		return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
	};
}

// The night-sky header band, 1024x128, drawn at 1:1 (the UI crops it with
// texcoords, never stretches it), as two layers so every colour scheme gets
// its own sky over its own ground (Polestar.Theme.Band):
// - band: the sky as a white alpha mask, opaque at the top and gone by 108px,
//   with fine grain; tinted with the scheme's sky colour over the window
//   ground, so it always fades into whatever ground sits under it. The curve
//   holds Night's old baked band (navy top, a darker middle, then the ground).
// - band-stars: scattered stars that thin out toward the bottom, one faint
//   constellation in the right third, clear of the title, and a faint lift
//   toward the upper right where it sits; white, tinted by the star token.
const SKY_H = 108;
function band() {
	const W = 1024, H = 128;
	const c = new Canvas(W, H);
	const rnd = prng(0x10de57a2);
	const px = c.px;
	const mid = 0.25; // how much sky is left halfway down
	for (let y = 0; y < H; y++) {
		const t = Math.min(1, y / SKY_H);
		const e = t * t * (3 - 2 * t);
		const w = e < 0.5 ? 1 - (1 - mid) * (e * 2) : mid * (1 - (e - 0.5) * 2);
		for (let x = 0; x < W; x++) {
			const i = (y * W + x) * 4;
			px[i] = px[i + 1] = px[i + 2] = 1;
			px[i + 3] = Math.max(0, Math.min(1, w * (1 + (rnd() - 0.5) * 0.12)));
		}
	}
	return c;
}

function bandStars() {
	const W = 1024, H = 128;
	const c = new Canvas(W, H);
	const px = c.px;
	for (let y = 0; y < H; y++) {
		const t = Math.min(1, y / SKY_H);
		const e = t * t * (3 - 2 * t);
		for (let x = 0; x < W; x++) {
			const glow = Math.max(0, 1 - Math.hypot((x - 760) / 520, (y - 10) / 120)) * 0.04 * (1 - e);
			const i = (y * W + x) * 4;
			px[i] = 0.86; px[i + 1] = 0.9; px[i + 2] = 1;
			px[i + 3] = glow;
		}
	}
	const stars = prng(0x5ea5);
	for (let n = 0; n < 230; n++) {
		const x = stars() * W, yy = Math.pow(stars(), 1.6) * 100;
		const b = stars();
		const r = 0.35 + b * b * 0.75;
		const a = (0.18 + b * 0.6) * (1 - yy / 125);
		c.fill(sdf.circle(x, yy, r), [0.86, 0.9, 1, a]);
		if (b > 0.93) c.fill(sdf.circle(x, yy, 0.5), [0.86, 0.9, 1, a * 0.35], { feather: 7 });
	}
	const pts = [[668, 30], [712, 18], [758, 38], [806, 28], [842, 52], [902, 44], [934, 70]];
	for (let i = 1; i < pts.length; i++) {
		c.fill(sdf.segment(pts[i - 1][0], pts[i - 1][1], pts[i][0], pts[i][1], 0.32), [0.8, 0.86, 1, 0.16]);
	}
	for (const [x, y] of pts) {
		c.fill(sdf.circle(x, y, 0.5), [0.95, 0.97, 1, 0.5], { feather: 6 });
		c.fill(sdf.circle(x, y, 1.05), [0.97, 0.98, 1, 0.95]);
	}
	return c;
}

// ---------------------------------------------------------------------------
// The wordmark: "POLESTAR" engraved in Cinzel (The Cinzel Project Authors,
// SIL Open Font License 1.1; tools/media/fonts/). Only these rendered images
// ship in the addon, not the font. Outlines come straight from the font's
// glyf table (its Regular master), filled with the non-zero rule at 4x4
// supersampling and grown by `bold` px on every side, so the hairlines and
// serifs hold at sidebar size instead of dissolving into the ground.
//
// Two cuts, each drawn 1:1 for where it shows, the ink starting at x 1 and
// centred on the canvas's middle line, so the UI places them by their box:
// - wordmark:       caps 22px (About, the game's Settings canvas), 256x32
// - wordmark-small: caps 15px (the shell sidebar), 256x32
// ---------------------------------------------------------------------------

function flatten(contours, scale, ox, oy) {
	const edges = [];
	for (const contour of contours) {
		const pts = contour.map((p) => ({ x: ox + p.x * scale, y: oy - p.y * scale, on: p.on }));
		if (pts.length < 2) continue;
		// Expand implied on-curve points between consecutive off-curve ones.
		const seq = [];
		for (let i = 0; i < pts.length; i++) {
			const p = pts[i], q = pts[(i + 1) % pts.length];
			seq.push(p);
			if (!p.on && !q.on) seq.push({ x: (p.x + q.x) / 2, y: (p.y + q.y) / 2, on: true });
		}
		const s = seq.findIndex((p) => p.on);
		if (s < 0) continue;
		const ring = seq.slice(s).concat(seq.slice(0, s));
		ring.push(ring[0]);
		const poly = [ring[0]];
		for (let i = 1; i < ring.length; i++) {
			const p = ring[i];
			if (p.on) poly.push(p);
			else {
				const a = poly[poly.length - 1], b = ring[i + 1];
				for (let k = 1; k <= 8; k++) {
					const t = k / 8, u = 1 - t;
					poly.push({ x: u * u * a.x + 2 * u * t * p.x + t * t * b.x, y: u * u * a.y + 2 * u * t * p.y + t * t * b.y });
				}
				i++;
			}
		}
		for (let i = 1; i < poly.length; i++) edges.push([poly[i - 1].x, poly[i - 1].y, poly[i].x, poly[i].y]);
	}
	return edges;
}

function winding(edges, x, y) {
	let w = 0;
	for (const [x0, y0, x1, y1] of edges) {
		if (y0 <= y) {
			if (y1 > y && (x1 - x0) * (y - y0) - (x - x0) * (y1 - y0) > 0) w++;
		} else if (y1 <= y && (x1 - x0) * (y - y0) - (x - x0) * (y1 - y0) < 0) w--;
	}
	return w;
}

// Is (x, y) within r of any edge?
function nearEdge(edges, x, y, r) {
	const r2 = r * r;
	for (const [x0, y0, x1, y1] of edges) {
		const dx = x1 - x0, dy = y1 - y0;
		const len = dx * dx + dy * dy;
		const t = len ? Math.max(0, Math.min(1, ((x - x0) * dx + (y - y0) * dy) / len)) : 0;
		const ex = x0 + t * dx - x, ey = y0 + t * dy - y;
		if (ex * ex + ey * ey <= r2) return true;
	}
	return false;
}

function engrave({ capH, bold, tracking, W = 256, H = 32 }) {
	const { Font } = require('../preview/font');
	const font = new Font(path.join(__dirname, 'fonts', 'Cinzel-Variable.ttf'));
	const text = 'POLESTAR';
	const scale = capH / 700; // Cinzel caps are 700 units tall
	const track = tracking * capH;
	let x = 1 + bold;
	const base = (H + capH) / 2;
	const edges = [];
	for (const ch of text) {
		const gid = font.glyphId(ch.codePointAt(0));
		edges.push(...flatten(font.contours(gid), scale, x, base));
		x += font.advance(gid) * scale + track;
	}
	const c = new Canvas(W, H);
	const S = 4;
	const reach = bold + 1;
	for (let py = 0; py < H; py++) {
		const row = edges.filter(([, y0, , y1]) => Math.max(y0, y1) >= py - reach && Math.min(y0, y1) <= py + 1 + reach);
		if (!row.length) continue;
		for (let pxl = 0; pxl < W; pxl++) {
			let hit = 0;
			for (let sy = 0; sy < S; sy++) {
				for (let sx = 0; sx < S; sx++) {
					const qx = pxl + (sx + 0.5) / S, qy = py + (sy + 0.5) / S;
					if (winding(row, qx, qy) !== 0 || (bold > 0 && nearEdge(row, qx, qy, bold))) hit++;
				}
			}
			if (!hit) continue;
			const i = (py * W + pxl) * 4;
			c.px[i] = 1;
			c.px[i + 1] = 1;
			c.px[i + 2] = 1;
			c.px[i + 3] = hit / (S * S);
		}
	}
	return c;
}

const wordmark = () => engrave({ capH: 22, bold: 0.8, tracking: 0.15 });
const wordmarkSmall = () => engrave({ capH: 15, bold: 0.6, tracking: 0.16 });

// The angled "LITE MODE" stamp shown beside the sidebar wordmark while Lite
// Mode is active: bold uppercase Inter inside a rounded stamp frame tilted
// -9 degrees, white-on-transparent so SetVertexColor(Theme.Accent()) tints it
// to match every skin. Drawn 256x128 with 4x4 supersampling so diagonals and
// small caps stay crisp across UI scales 0.64, 1.0 and 1.5.
function liteStamp(addonRoot) {
	const { Font } = require('../preview/font');
	const font = new Font(path.join(addonRoot || path.join(__dirname, '..', '..', 'addon', 'Polestar'), 'Media', 'Fonts', 'Inter-SemiBold.ttf'));
	const W = 256, H = 128;
	const text = 'LITE MODE';
	const capH = 24.5, bold = 0.9, tracking = 0.12;
	const scale = capH / 1490; // Inter cap height in 2048 UPM
	const track = tracking * capH;
	let minX = Infinity, maxX = -Infinity, minY = Infinity, maxY = -Infinity;
	let cx = 0;
	const rawEdges = [];
	for (const ch of text) {
		const gid = font.glyphId(ch.codePointAt(0));
		const adv = font.advance(gid) * scale;
		if (ch !== ' ') {
			const e = flatten(font.contours(gid), scale, cx, 0);
			for (const [x0, y0, x1, y1] of e) {
				if (x0 < minX) minX = x0; if (x0 > maxX) maxX = x0;
				if (x1 < minX) minX = x1; if (x1 > maxX) maxX = x1;
				if (y0 < minY) minY = y0; if (y0 > maxY) maxY = y0;
				if (y1 < minY) minY = y1; if (y1 > maxY) maxY = y1;
			}
			rawEdges.push(...e);
		}
		cx += adv + track;
	}
	const midX = (minX + maxX) / 2, midY = (minY + maxY) / 2;
	const textW = maxX - minX, textH = maxY - minY;
	const localEdges = rawEdges.map(([x0, y0, x1, y1]) => [x0 - midX, y0 - midY, x1 - midX, y1 - midY]);

	const hw = textW / 2 + capH * 0.62;
	const hh = textH / 2 + capH * 0.44;
	const borderW = 4.4, radius = 9.5, fillA = 0.16;
	const boxOuter = sdf.box(0, 0, hw, hh, radius);
	const boxInner = sdf.box(0, 0, hw - borderW, hh - borderW, radius - borderW);

	const ang = (-9 * Math.PI) / 180;
	const cosA = Math.cos(ang), sinA = Math.sin(ang);
	const ox = W / 2, oy = H / 2;
	const txLim = textW / 2 + bold + 2, tyLim = textH / 2 + bold + 2;

	const c = new Canvas(W, H);
	const S = 4, invS2 = 1 / (S * S);
	for (let py = 0; py < H; py++) {
		for (let px = 0; px < W; px++) {
			let acc = 0;
			for (let sy = 0; sy < S; sy++) {
				for (let sx = 0; sx < S; sx++) {
					const qx = px + (sx + 0.5) / S - ox;
					const qy = py + (sy + 0.5) / S - oy;
					const lx = qx * cosA + qy * sinA;
					const ly = -qx * sinA + qy * cosA;
					const dOut = boxOuter(lx, ly);
					if (dOut > 0.5) continue;
					let a = 0;
					if (dOut <= 0) a = boxInner(lx, ly) >= 0 ? 0.92 : fillA;
					if (lx >= -txLim && lx <= txLim && ly >= -tyLim && ly <= tyLim) {
						if (winding(localEdges, lx, ly) !== 0 || nearEdge(localEdges, lx, ly, bold)) a = 1;
					}
					acc += a;
				}
			}
			const alpha = acc * invS2;
			if (alpha > 0.001) {
				const i = (py * W + px) * 4;
				c.px[i] = 1;
				c.px[i + 1] = 1;
				c.px[i + 2] = 1;
				c.px[i + 3] = alpha > 1 ? 1 : alpha;
			}
		}
	}
	return c;
}

// The catch-up's hourglass, in place of the arrow while the guide window goes
// over the steps (Nav/Arrow.lua, Arrow.SetBusy): two white masks on a 64-unit
// grid drawn at 128 px, the glass tinted in text and its sand in the accent.
// Upright: sand left in the top bulb, a stream, a pile in the bottom one.
const HG = 128 / 64;
const hg = (pts) => pts.map(([x, y]) => [x * HG, y * HG]);
function hourglass() {
	const caps = [8, 56].map((y) => sdf.box(32 * HG, y * HG, 20 * HG, 3 * HG, 1.5 * HG));
	const glass = sdf.polygon(hg([[16, 11], [48, 11], [48, 17], [35, 31], [35, 33], [48, 47], [48, 53], [16, 53], [16, 47], [29, 33], [29, 31], [16, 17]]));
	const outline = (x, y) => Math.abs(glass(x, y)) - 1.5 * HG;
	return new Canvas(128, 128).fill(sdf.union(...caps, outline), [1, 1, 1, 1]);
}
function hourglassSand() {
	const top = sdf.polygon(hg([[23, 21], [41, 21], [33, 29], [31, 29]]));
	const stream = sdf.segment(32 * HG, 31 * HG, 32 * HG, 44 * HG, 0.6 * HG);
	const pile = sdf.polygon(hg([[20, 50], [44, 50], [32, 40]]));
	return new Canvas(128, 128).fill(sdf.union(top, stream, pile), [1, 1, 1, 1]);
}

// The "New in Forever" mark beside a quest's name: the ∞ sign in full
// colour, not tinted. Meant to be noticed when looked for and never to pull
// the eye from the step: a slim stroke in muted gold, paler at the top, at
// ~80% opacity; a thin dark rim so it reads on light and dark grounds; a glow
// inside it barely there. The curve is Gerono's lemniscate (x = a cos t,
// y = b sin t cos t): its loops narrow to the middle and the strokes cross
// there at a steep angle, so at 12-14 px it reads as ∞, never as two rings.
// 32x16, shown at 16x8 (a little under the cap height of the guide's and the
// tooltips' text), so the client shrinks it by about two at most and needs
// no mipmaps.
function forever() {
	const W = 32, H = 16;
	const [cx, cy, a, b] = [W / 2, H / 2, 13.6, 11];
	const pts = [];
	for (let i = 0; i <= 128; i++) {
		const t = (i / 128) * Math.PI * 2;
		pts.push([cx + a * Math.cos(t), cy + b * Math.sin(t) * Math.cos(t)]);
	}
	const curve = sdf.union(...pts.slice(1).map((p, i) => sdf.segment(pts[i][0], pts[i][1], p[0], p[1], 0)));
	const stroke = sdf.offset(curve, 1.05);
	const lo = [0.74, 0.58, 0.33], hi = [0.93, 0.84, 0.63];
	const gold = (x, y) => {
		const t = Math.max(0, Math.min(1, (y - (cy - 5)) / 10));
		return [hi[0] + (lo[0] - hi[0]) * t, hi[1] + (lo[1] - hi[1]) * t, hi[2] + (lo[2] - hi[2]) * t, 0.8];
	};
	const c = new Canvas(W, H);
	c.fill(sdf.offset(curve, 1.9), [0.07, 0.05, 0.03, 0.55]);
	c.fill(stroke, gold);
	c.fill(curve, [1, 0.95, 0.8, 0.12], { feather: 2.5 });
	return c;
}

function generate(addonRoot) {
	const dir = path.join(addonRoot, 'Media', 'UI');
	const written = [];
	for (const n of SHARP_SIZES) {
		written.push(disc(n).write(path.join(dir, `disc-${n}.tga`)));
		written.push(switchEdge(n).write(path.join(dir, `switch-edge-${n}.tga`)));
		written.push(switchFill(n).write(path.join(dir, `switch-fill-${n}.tga`)));
		written.push(switchFocus(n).write(path.join(dir, `switch-focus-${n}.tga`)));
	}
	written.push(knobShadow().write(path.join(dir, 'knob-shadow.tga')));
	for (const [name, shape] of Object.entries(GLYPHS)) written.push(glyph(shape).write(path.join(dir, `${name}.tga`)));
	written.push(outlined(GLYPHS['icon-kill']).write(path.join(dir, 'plate-kill.tga')));
	written.push(outlined(GLYPHS['icon-collect']).write(path.join(dir, 'plate-collect.tga')));
	written.push(glyph(discordMark()).write(path.join(dir, 'discord.tga')));
	written.push(glow().write(path.join(dir, 'glow.tga')));
	written.push(shadow().write(path.join(dir, 'shadow.tga')));
	written.push(white().write(path.join(dir, 'white.tga')));
	written.push(hourglass().write(path.join(dir, 'hourglass.tga')));
	written.push(hourglassSand().write(path.join(dir, 'hourglass-sand.tga')));
	written.push(logo().write(path.join(dir, 'logo.tga')));
	written.push(emblem().write(path.join(dir, 'emblem.tga')));
	written.push(emblemHot().write(path.join(dir, 'emblem-hot.tga')));
	written.push(forever().write(path.join(dir, 'icon-forever.tga')));
	written.push(watermark().write(path.join(dir, 'watermark.tga')));
	written.push(band().write(path.join(dir, 'band.tga')));
	written.push(bandStars().write(path.join(dir, 'band-stars.tga')));
	written.push(wordmark().write(path.join(dir, 'wordmark.tga')));
	written.push(wordmarkSmall().write(path.join(dir, 'wordmark-small.tga')));
	written.push(liteStamp(addonRoot).write(path.join(dir, 'lite-stamp.tga')));
	return written;
}

// GLYPHS (24-unit shapes in SIZE-pixel space), emblemShape, band and
// bandStars are also read by the route planner, which renders the same art
// at its own sizes for the browser (tools/planner/glyphs.js).
module.exports = { name: 'ui', generate, GLYPHS, SIZE, emblemShape, band, bandStars };
