'use strict';
// `nav city --areas`: places outside the capitals matched the capitals' way (match.js on a box of a zone's map), for
// the trail layer (trails.js) beyond them.
//
//   floorwalkAreas({ geo, routes }) -> [{ id, maps, c, box: { wxMin, wxMax, wyMin, wyMax } }]: the buildings the
//     floor walk walks (pathing.json's routes with `walk`: #4953): per route, its ends' box plus PAD yd; maps: the
//     zone and city maps whose frames hold the box's middle (the maps nav city extract reads its sessions from: a
//     player's positions are recorded on the map they stand in)

const PAD = 60; // yd around a route's ends: the building, its doors and the ground players come in from

function floorwalkAreas({ geo, routes }) {
	const out = [];
	for (const r of routes) {
		if (!r.walk) continue;
		const end = (e) => (Array.isArray(e) ? { c: r.map, wx: e[0], wy: e[1] } : geo.toWorld(e.uiMap, e.x, e.y, e.f || 'l'));
		const from = end(r.from);
		const to = end(r.to);
		if (!from || !to || from.c !== to.c) throw new Error(`floorwalk area ${r.id}: its ends are not on one map`);
		const maps = geo.containing(from.c, (from.wx + to.wx) / 2, (from.wy + to.wy) / 2, 'l').map((m) => m.map);
		if (!maps.length) throw new Error(`floorwalk area ${r.id}: no zone map holds it`);
		out.push({
			id: r.id,
			maps,
			c: from.c,
			box: {
				wxMin: Math.min(from.wx, to.wx) - PAD,
				wxMax: Math.max(from.wx, to.wx) + PAD,
				wyMin: Math.min(from.wy, to.wy) - PAD,
				wyMax: Math.max(from.wy, to.wy) + PAD,
			},
		});
	}
	return out;
}

module.exports = { floorwalkAreas, PAD };
