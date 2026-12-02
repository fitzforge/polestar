//! Leffe's navigation maps as Polestar's walking maps (`forge nav pack --leffe <dir>`, maps format 5): his surfaces,
//! floors, classes, zones, jumps and drops and his entrance graph, read with `crate::f4` and written in the encodings
//! the in-game engine (addon/Polestar_Nav Routing/) reads (docs/forge/nav.md, "The walking maps"). Credit: Leffe's
//! navigation maps.
//!
//! His cell fields (grid, height, floor, class, zone) already are the in-game encodings and pass through, except the
//! few steps his flags leave open past the walkable slope (his reader closes them; ours reads only the flags), which
//! are closed here, the floors no walk can use, which are dropped (`isolated`), and, given the fixed places, the
//! ground no walk from one reaches (pack/reach.rs: its floors dropped, its base cells without a surface, the entrances
//! on it gone), and the class's hub bits, which are ours (`our_hubs`, #3830). What changes:
//! - **floor**: his records as format 5's columns (`floor_columns`): half the bytes after zlib.
//! - **arc**: at the in-game cell size every arc of his motion stream is a step inside one surface, a step his cells
//!   already make, a jump (kind 1), or a drop or climb (kind 0 rising or falling past the walkable slope), each to the
//!   same or a neighbouring cell. The jumps, drops and climbs inside a cluster become its arc field (one way, between
//!   the surfaces owning their ends, once per pair: the shortest); those across a border are already his graph's.
//! - **graph**: his PMG4 entrance graph in the in-game encoding: an entrance on a refined port becomes the surface
//!   owning it, costs and yards are rounded, an entrance keeps its 63 cheapest edges. His edges may be one way.
//! - **area**: his maps have none; each surface takes the WMOAreaTable row of our grid's surface in the same cell
//!   nearest in height (within MATCH_YD): the Undercity's floors keep their names.

use super::cells::{CellGrid, ZQ};
use super::drops;
use super::encode::{encode_areas, encode_heights, run_length, Maps, COST_MAX, YARDS_MAX};
use super::ingame::{self, cost_value, Row, HERE};
use super::joins::{Geo, JoinStats, JoinWay};
use super::reach::{self, Place};
use super::spawns;
use super::{b32, enc, js_round, zigzag, B64, HUB_ALLIANCE, HUB_HORDE, NONE};
use crate::f4::pack::{self, Assembly, Cluster, Graph, Meta, Span, TILE, WALK_TAN};
use crate::f4::{NavDir, PackSource};
use rayon::prelude::*;
use rustc_hash::FxHashMap;
use std::collections::{BTreeMap, BTreeSet};
use std::path::Path;

/// A surface of his takes the area of ours when their heights are within this (our base heights are stored to 2 yd).
pub const MATCH_YD: f64 = 6.0;
/// An entrance keeps at most this many edges (the graph field's degree symbol).
const DEGREE: usize = 63;

/// What the conversion found, for the log and PACK.json.
#[derive(Clone, Debug, Default)]
pub struct LeffeStats {
	pub clusters: usize,
	pub floors: usize,
	pub entrances: usize,
	pub edges: usize,
	/// Floors no walk can use, dropped (isolated).
	pub dropped_floors: usize,
	/// Edges past an entrance's 63 (the most costly dropped).
	pub dropped: usize,
	pub jumps: usize,
	pub drops: usize,
	pub climbs: usize,
	pub arcs: usize,
	/// Steps his flags left open past the walkable slope, closed.
	pub closed: usize,
	/// Surfaces given an area of ours.
	pub areas: usize,
	/// Ground no walk from a fixed place reaches (pack/reach.rs): floors dropped, base cells left without a surface,
	/// entrances gone.
	pub unreached_floors: usize,
	pub unreached_bases: usize,
	pub unreached_entrances: usize,
	/// Fixed places on this map, and those with no surface within reach of their height.
	pub places: usize,
	pub unplaced: usize,
	/// Our grid's ledge drops added as arcs (pack/drops.rs).
	pub ledge_drops: usize,
	/// Spawns given a height in the spawn field (pack/spawns.rs).
	pub spawn_heights: usize,
	/// Nodes whose hub bits ours changed (our_hubs), in how many clusters, and the entrance edges priced again there.
	pub hub_nodes: usize,
	pub hub_clusters: usize,
	pub hub_edges: usize,
	/// Clusters given the walked layer (our_walked), and the entrance edges priced again there.
	pub walked_clusters: usize,
	pub walked_edges: usize,
}

/// What the walking maps take from the fixed places and from our grid besides his maps.
#[derive(Clone, Copy, Default)]
pub struct Extras<'a> {
	/// The fixed places (pack/reach.rs fixed_places, every map's): only the ground a walk from one of this map's
	/// reaches is kept. None: all of it.
	pub places: Option<&'a [Place]>,
	/// With the places: where (world x, y of this map) ground no walk from one reaches is dropped; elsewhere all of it
	/// stays (`forge nav pack --ground cities`: the capitals only). None: everywhere.
	pub only: Option<&'a (dyn Fn(f64, f64) -> bool + Sync)>,
	/// Our grid's ledge drops of this map, by cluster (pack/drops.rs): one-way arcs. None: his drops only.
	pub drops: Option<&'a FxHashMap<u32, Vec<drops::GridDrop>>>,
	/// The NPC and quest object spawns (pack/spawns.rs spawn_points, every map's): the spawn field holds the heights of
	/// those where floors overlap. None: no spawn field.
	pub spawns: Option<&'a [Place]>,
	/// The walked layer of this map (the ground layers' walked/<map>.json, `nav walked layer`): per cluster its walked
	/// field. None: no walked field.
	pub walked: Option<&'a BTreeMap<u32, String>>,
}

fn read_field(src: &NavDir, meta: &Meta, field: &str, k: u32) -> Result<Option<Vec<u8>>, String> {
	let Some(spans) = meta.spans(field, k) else { return Ok(None) };
	let mut parts = Vec::new();
	for &Span { part, start, end } in spans {
		let buf = src.read(meta.map, part as usize, start, end)?;
		pack::inflate_blocks(&buf, &mut parts)?;
	}
	Ok(Some(parts.concat()))
}

fn text(b: Vec<u8>) -> Result<String, String> {
	String::from_utf8(b).map_err(|e| format!("leffe: a field is not text: {e}"))
}

/// A node's surface: itself, or the cell or floor owning a refined port.
fn owner(c: &Cluster, node: usize) -> usize {
	if c.owner[node] >= 0 {
		c.owner[node] as usize
	} else {
		node
	}
}

/// The area of our surface in global cell (gx, gy) nearest height z, 0 for none within MATCH_YD.
fn our_area(cg: &CellGrid, gx: i64, gy: i64, z: f64) -> u32 {
	let Some((_, l)) = cg.at(gx, gy) else { return 0 };
	let cell = (gx as usize * cg.gh + gy as usize) as u32;
	let Some(cl) = cg.cluster(cg.cluster_of_cell(cell)) else { return 0 };
	let mut best = (0u32, f64::INFINITY);
	if cl.val[l] != 0 {
		best = (cl.area.as_ref().map_or(0, |a| a[l]), (cl.zq[l] as f64 * ZQ as f64 - z).abs());
	}
	if let Some(&f0) = cg.floor_at.get(&cell) {
		let mut f = f0 as usize;
		while f < cg.floor_cell.len() && cg.floor_cell[f] == cell {
			let g = (cg.floor_z[f] - z).abs();
			if g < best.1 {
				best = (cg.floor_area[f], g);
			}
			f += 1;
		}
	}
	if best.1 <= MATCH_YD {
		best.0
	} else {
		0
	}
}

/// One cluster's fields (pack/joins.rs edits the clusters a join crosses).
#[derive(Default)]
pub(super) struct Out {
	pub(super) grid: Option<String>,
	pub(super) height: Option<String>,
	pub(super) floor: Option<String>,
	pub(super) class: Option<String>,
	pub(super) area: Option<String>,
	pub(super) arc: Option<String>,
	pub(super) graph: Option<String>,
	pub(super) spawn: Option<String>,
	pub(super) walked: Option<String>,
	pub(super) areas: BTreeSet<u32>,
	pub(super) stats: LeffeStats,
	pub(super) max_degree: usize,
	pub(super) clamped: usize,
}

/// His grid field with the steps past the walkable slope closed (flag 1: +x, 2: +y), and how many; a base cell in
/// `gone` (ground no walk from a fixed place reaches, pack/reach.rs) loses its surface. -> the field and, when any
/// base cell went, the cells' value codes (for the height field, which holds a height per base surface).
fn close_steep(meta: &Meta, c: &Cluster, s: &str, gone: &[bool]) -> Result<(String, usize, Option<Vec<u8>>), String> {
	let cc = meta.c as usize;
	let n = cc * cc;
	let mut vals: Vec<u8> = Vec::with_capacity(n);
	let (mut last, b) = (0u8, s.as_bytes());
	for &ch in b {
		let sym = pack::B64[ch as usize];
		if sym < 0 {
			return Err("leffe: grid symbol off the alphabet".into());
		}
		if sym < 48 {
			last = sym as u8;
			vals.push(last);
		} else {
			for _ in 48..=sym {
				vals.push(last);
			}
		}
	}
	if vals.len() != n {
		return Err(format!("leffe: grid holds {} cells, not {n}", vals.len()));
	}
	let straight = (meta.cs * WALK_TAN) as f32;
	let mut closed = 0;
	for a in 0..n {
		if vals[a] / 16 == 0 {
			continue;
		}
		if a + cc < n && vals[a + cc] / 16 != 0 && vals[a] & 1 == 0 && (c.z[a + cc] - c.z[a]).abs() > straight {
			vals[a] |= 1;
			closed += 1;
		}
		if a % cc < cc - 1 && vals[a + 1] / 16 != 0 && vals[a] & 2 == 0 && (c.z[a + 1] - c.z[a]).abs() > straight {
			vals[a] |= 2;
			closed += 1;
		}
	}
	let mut went = false;
	for (a, v) in vals.iter_mut().enumerate() {
		if gone[a] && *v / 16 != 0 {
			*v = 0;
			went = true;
		}
	}
	let codes = went.then(|| vals.iter().map(|v| v / 16).collect());
	Ok((if closed == 0 && !went { s.to_string() } else { run_length(&vals) }, closed, codes))
}

/// Floors no walk can use: no step or link out of them, none into them from the cluster's surfaces, no jump, drop or
/// entrance at them, and not on the cluster's border (where a neighbour's links may land). About a fifth of his
/// floors; a player standing on one is snapped to a surface beside it as on any spot the maps lack.
fn isolated(meta: &Meta, c: &Cluster, g: &Graph) -> Vec<bool> {
	let cc = meta.c;
	let n2 = (cc * cc) as usize;
	let mut used = vec![false; c.n0];
	for r in 0..g.rows {
		used[owner(c, g.row_node[r] as usize)] = true;
	}
	for a in 0..c.a_from.len() {
		for o in [owner(c, c.a_from[a] as usize)].into_iter().chain((c.a_dx[a] == 0 && c.a_dy[a] == 0).then(|| owner(c, c.a_to[a] as usize))) {
			if o < c.n0 {
				used[o] = true;
			}
		}
	}
	for u in 0..c.n0 {
		let lc = if u < n2 { u as i64 } else { c.at_cell[u] as i64 };
		for e in c.link_off[u] as usize..c.link_off[u + 1] as usize {
			let l = c.link_val[e] as usize;
			let (tx, ty) = (lc / cc + pack::DX[l % 8], lc % cc + pack::DY[l % 8]);
			if tx < 0 || ty < 0 || tx >= cc || ty >= cc {
				continue;
			}
			let t = (tx * cc + ty) as usize;
			let layer = (l / 8) as i64 - 1;
			let first = c.first_floor[t] as i64;
			let target = if layer > 0 {
				(first >= 0).then(|| (first + layer - 1) as usize)
			} else if layer < 0 {
				let h = c.z[u];
				let mut best = (None, if c.val[t] != 0 { (c.z[t] - h).abs() } else { f32::INFINITY });
				let mut f = first;
				while f >= 0 && (f as usize) < c.n0 && c.at_cell[f as usize] as usize == t {
					let d = (c.z[f as usize] - h).abs();
					if d < best.1 {
						best = (Some(f as usize), d);
					}
					f += 1;
				}
				best.0
			} else {
				None
			};
			if let Some(t) = target.filter(|&t| t >= n2 && t < c.n0) {
				used[t] = true;
			}
		}
	}
	(0..c.n0)
		.map(|f| {
			if f < n2 || used[f] || c.link_off[f + 1] > c.link_off[f] {
				return false;
			}
			let lc = c.at_cell[f] as i64;
			let (x, y) = (lc / cc, lc % cc);
			x > 0 && y > 0 && x < cc - 1 && y < cc - 1
		})
		.collect()
}

/// His floor field (rows: n(3) | n x [cell(3) count(1) count x [value(1) height + 2048(2) steps(2)]] | m(3) | m x
/// [node(3) direction(1) layer(1)]) without the `dead` floors, as format 5's columns: their records gone, the floors
/// after them renumbered, and an explicit link's layer in this cluster lowered by the dead floors under it in its
/// cell (links across the border land on border cells, where nothing is dropped). The columns, each a run of b32
/// numbers or fixed symbols: n | n cell gaps (cell - previous cell - 1, from -1) | n counts (1) | the floors' values
/// (1) | their heights (zigzag: against the floor below in the cell, a cell's first against the previous cell's
/// first, from 0) | their steps (2) | m | m link nodes (zigzag against the previous link's, from 0) | m directions
/// (1) | m layers (1). Half the bytes of the rows after zlib: like values sit together. The explicit links of a dead
/// floor or of a base cell in `gone` (it lost its surface) go with them.
fn floor_columns(s: &str, cc: usize, dead: &[bool], gone: &[bool]) -> Result<String, String> {
	let b = s.as_bytes();
	let num = |i: usize, w: usize| -> usize { (0..w).fold(0, |v, j| v * 64 + pack::B64[b[i + j] as usize] as usize) };
	let n2 = cc * cc;
	let mut p = 3;
	let mut cells: Vec<(usize, Vec<(usize, usize, i64, usize)>)> = Vec::new(); // (cell, [(old node, val, z, steps)])
	let mut node = n2;
	let mut cell_of: Vec<usize> = Vec::new(); // a floor node's cell, by node - n2
	for _ in 0..num(0, 3) {
		let (cell, count) = (num(p, 3), num(p + 3, 1));
		p += 4;
		let mut fl = Vec::with_capacity(count);
		for _ in 0..count {
			fl.push((node, num(p, 1), num(p + 1, 2) as i64 - 2048, num(p + 3, 2)));
			cell_of.push(cell);
			p += 5;
			node += 1;
		}
		cells.push((cell, fl));
	}
	let dead = |n: usize| dead.get(n).copied().unwrap_or(false);
	// old node -> new node; per cell, its dead floors' old layers
	let mut renum = vec![0usize; node];
	let mut next = n2;
	let mut dead_layers: FxHashMap<usize, Vec<usize>> = FxHashMap::default();
	for (cell, fl) in &mut cells {
		for (i, f) in fl.iter().enumerate() {
			if dead(f.0) {
				dead_layers.entry(*cell).or_default().push(i + 1);
			} else {
				renum[f.0] = next;
				next += 1;
			}
		}
		fl.retain(|f| !dead(f.0));
	}
	cells.retain(|(_, fl)| !fl.is_empty());
	let mut out = String::new();
	b32(cells.len() as u64, &mut out);
	let mut last = -1i64;
	for (cell, _) in &cells {
		b32((*cell as i64 - last - 1) as u64, &mut out);
		last = *cell as i64;
	}
	for (_, fl) in &cells {
		out.push_str(&enc(fl.len() as f64, 1)?);
	}
	for f in cells.iter().flat_map(|(_, fl)| fl) {
		out.push_str(&enc(f.1 as f64, 1)?);
	}
	let mut first = 0;
	for (_, fl) in &cells {
		let mut below = first;
		for (i, f) in fl.iter().enumerate() {
			b32(zigzag(f.2 - below), &mut out);
			if i == 0 {
				first = f.2;
			}
			below = f.2;
		}
	}
	for f in cells.iter().flat_map(|(_, fl)| fl) {
		out.push_str(&enc(f.3 as f64, 2)?);
	}
	let m = num(p, 3);
	p += 3;
	let mut links = Vec::with_capacity(m);
	for _ in 0..m {
		let (u, d, layer) = (num(p, 3), num(p + 3, 1), num(p + 4, 1));
		p += 5;
		if if u < n2 { gone[u] } else { dead(u) } {
			continue;
		}
		let lc = if u < n2 { u } else { cell_of[u - n2] };
		let (tx, ty) = ((lc / cc) as i64 + pack::DX[d], (lc % cc) as i64 + pack::DY[d]);
		let mut layer2 = layer;
		if layer > 0 && tx >= 0 && ty >= 0 && tx < cc as i64 && ty < cc as i64 {
			let t = (tx as usize) * cc + ty as usize;
			layer2 -= dead_layers.get(&t).map_or(0, |v| v.iter().filter(|&&l| l < layer).count());
		}
		links.push((if u < n2 { u } else { renum[u] }, d, layer2));
	}
	if p != b.len() {
		return Err(format!("leffe: floor field has {} symbols past its records", b.len() - p));
	}
	// the links kept (a link out of ground no walk reaches went with it)
	b32(links.len() as u64, &mut out);
	let mut prev = 0i64;
	for &(u, _, _) in &links {
		b32(zigzag(u as i64 - prev), &mut out);
		prev = u as i64;
	}
	for &(_, d, _) in &links {
		out.push_str(&enc(d as f64, 1)?);
	}
	for &(_, _, layer) in &links {
		out.push_str(&enc(layer as f64, 1)?);
	}
	Ok(out)
}

/// His class field (per node, run-length; missing tail 0) without the `dead` nodes, a base cell in `gone` (it lost
/// its surface) as class 0.
fn drop_classes(s: &str, n0: usize, dead: &[bool], gone: &[bool]) -> String {
	let mut v: Vec<u8> = Vec::with_capacity(n0);
	let mut last = 0u8;
	for &ch in s.as_bytes() {
		let sym = pack::B64[ch as usize] as u8;
		if sym < 48 {
			last = sym;
			v.push(last);
		} else {
			v.extend(std::iter::repeat_n(last, (sym - 47) as usize));
		}
	}
	v.resize(n0, 0);
	for (a, x) in v.iter_mut().enumerate().take(gone.len()) {
		if gone[a] {
			*x = 0;
		}
	}
	let kept: Vec<u8> = v.iter().zip(dead).filter(|(_, &d)| !d).map(|(&x, _)| x).collect();
	run_length(&kept)
}

/// What pack/reach.rs found, for one cluster: per surface whether a walk from a fixed place reaches it, and every
/// cluster's entrances as they stay (old -> new, u32::MAX for one on ground no walk reaches).
pub struct Reached<'a> {
	pub seen: &'a [bool],
	pub rows: &'a FxHashMap<u32, Vec<u32>>,
}

/// The edges entrance r of cluster k keeps (indices into his edge list): those into a populated cluster with an
/// entrance of that number, at most DEGREE: the cheapest (no profile) when more, in his order. -> them and how many
/// past DEGREE were left out.
fn kept_edges(meta: &Meta, k: u32, g: &Graph, r: usize, has: &dyn Fn(u32) -> bool, layers: &FxHashMap<u32, Vec<u8>>) -> (Vec<usize>, usize) {
	let (kx, ky) = (k as i64 / meta.ny, k as i64 % meta.ny);
	let mut list: Vec<usize> = (g.row_out[r] as usize..g.row_out[r + 1] as usize)
		.filter(|&e| {
			let q = (kx + g.e_dx[e] as i64) * meta.ny + ky + g.e_dy[e] as i64;
			has(q as u32) && (g.e_ent[e] as usize) < layers.get(&(q as u32)).map_or(0, |v| v.len())
		})
		.collect();
	let mut past = 0;
	if list.len() > DEGREE {
		list.sort_by(|&p, &q| g.e_cost[3 * p + NONE].total_cmp(&g.e_cost[3 * q + NONE]).then(p.cmp(&q)));
		past = list.len() - DEGREE;
		list.truncate(DEGREE);
		list.sort_unstable();
	}
	(list, past)
}

/// His links inside cluster c as (from surface, to surface): a base's, a floor's or the surface nearest the link's
/// own height in the cell it points to (PathGrid.lua surface: the base first on a tie); links across the border are
/// his graph's.
fn link_pairs(meta: &Meta, c: &Cluster) -> Vec<(u32, u32)> {
	let n2 = (meta.c * meta.c) as usize;
	let n0 = c.n0;
	let mut pairs: Vec<(u32, u32)> = Vec::new();
	for u in 0..n0 {
		let lc = if u < n2 { u as i64 } else { c.at_cell[u] as i64 };
		for e in c.link_off[u] as usize..c.link_off[u + 1] as usize {
			let l = c.link_val[e] as usize;
			let (tx, ty) = (lc / meta.c + pack::DX[l % 8], lc % meta.c + pack::DY[l % 8]);
			if tx < 0 || ty < 0 || tx >= meta.c || ty >= meta.c {
				continue;
			}
			let t = (tx * meta.c + ty) as usize;
			let layer = (l / 8) as i64 - 1;
			let first = c.first_floor[t] as i64;
			let floor_ok = |f: i64| f >= n2 as i64 && (f as usize) < n0 && c.at_cell[f as usize] as usize == t;
			let target = if layer == 0 {
				(c.val[t] != 0).then_some(t)
			} else if layer > 0 {
				(first >= 0 && floor_ok(first + layer - 1)).then(|| (first + layer - 1) as usize)
			} else {
				let h = c.z[u];
				let mut best = (if c.val[t] != 0 { Some(t) } else { None }, if c.val[t] != 0 { (c.z[t] - h).abs() } else { f32::INFINITY });
				let mut f = first;
				while f >= 0 && floor_ok(f) {
					let d = (c.z[f as usize] - h).abs();
					if d < best.1 {
						best = (Some(f as usize), d);
					}
					f += 1;
				}
				best.0
			};
			if let Some(t) = target {
				pairs.push((u as u32, t as u32));
			}
		}
	}
	pairs
}

/// Cluster c's ledge drops (pack/drops.rs, our grid's `drops` of this cluster) as arcs between his surfaces.
fn ledge_arcs(meta: &Meta, c: &Cluster, drops: Option<&Vec<drops::GridDrop>>) -> Vec<(usize, usize, f64)> {
	match drops {
		Some(d) if !d.is_empty() => {
			let links: rustc_hash::FxHashSet<(u32, u32)> = link_pairs(meta, c).into_iter().collect();
			drops::drop_arcs(c, meta.c as usize, d, &links)
		}
		_ => Vec::new(),
	}
}

/// Cluster k as pack/reach.rs walks it: its surfaces, their open steps, links, arcs and ledge drops inside the
/// cluster, and its entrances with the edges they keep (`index`: a cluster's place in the map's populated clusters).
#[allow(clippy::too_many_arguments)]
pub fn walks(meta: &Meta, k: u32, c: &Cluster, g: &Graph, has: &dyn Fn(u32) -> bool, layers: &FxHashMap<u32, Vec<u8>>, index: &FxHashMap<u32, usize>, ledges: &[(usize, usize, f64)]) -> reach::Local {
	let cc = meta.c as usize;
	let n2 = cc * cc;
	let n0 = c.n0;
	let mut pairs = link_pairs(meta, c);
	for a in 0..c.a_from.len() {
		if c.a_dx[a] != 0 || c.a_dy[a] != 0 {
			continue;
		}
		let (fa, fb) = (owner(c, c.a_from[a] as usize), owner(c, c.a_to[a] as usize));
		if fa != fb && fa < n0 && fb < n0 {
			pairs.push((fa as u32, fb as u32));
		}
	}
	pairs.extend(ledges.iter().map(|&(a, b, _)| (a as u32, b as u32)));
	pairs.sort_unstable();
	pairs.dedup();
	let mut out_off = vec![0u32; n0 + 1];
	for &(u, _) in &pairs {
		out_off[u as usize + 1] += 1;
	}
	for u in 0..n0 {
		out_off[u + 1] += out_off[u];
	}
	let (kx, ky) = (k as i64 / meta.ny, k as i64 % meta.ny);
	let mut edge_off = vec![0u32];
	let mut edges = Vec::new();
	for r in 0..g.rows {
		for e in kept_edges(meta, k, g, r, has, layers).0 {
			let q = ((kx + g.e_dx[e] as i64) * meta.ny + ky + g.e_dy[e] as i64) as u32;
			edges.push((index[&q] as u32, g.e_ent[e]));
		}
		edge_off.push(edges.len() as u32);
	}
	reach::Local {
		c: cc,
		val: c.val[..n0].to_vec(),
		z: c.z[..n0].to_vec(),
		moves: c.moves[..n2].iter().map(|m| m & 15).collect(),
		first: c.first_floor[..n2].to_vec(),
		at: c.at_cell[n2..n0].iter().map(|&a| a as u32).collect(),
		out_off,
		out: pairs.into_iter().map(|p| p.1).collect(),
		rows: (0..g.rows).map(|r| owner(c, g.row_node[r] as usize) as u32).collect(),
		edge_off,
		edges,
	}
}

#[allow(clippy::too_many_arguments)]
fn cluster(
	meta: &Meta,
	k: u32,
	c: &Cluster,
	g: &Graph,
	fields: &FxHashMap<&str, String>,
	cg: &CellGrid,
	has: &dyn Fn(u32) -> bool,
	layers: &FxHashMap<u32, Vec<u8>>,
	reach: Option<&Reached>,
	ledges: &[(usize, usize, f64)],
	spawned: Option<(&reach::Frame, &[Place])>,
) -> Result<Out, String> {
	let cc = meta.c as usize;
	let n2 = cc * cc;
	let mut o = Out::default();
	// Ground no walk from a fixed place reaches (pack/reach.rs): a base cell loses its surface, a floor goes.
	let unreached = |n: usize| reach.is_some_and(|r| !r.seen[n]);
	let gone: Vec<bool> = (0..n2).map(|a| c.val[a] != 0 && unreached(a)).collect();
	let (grid, closed, codes) = close_steep(meta, c, &fields["grid"], &gone)?;
	o.stats.closed = closed;
	o.grid = Some(grid);
	o.height = match codes {
		// The height field holds a height per base surface, each against its neighbour's: written again.
		Some(codes) => Some(encode_heights(&codes, &c.z[..n2].iter().map(|&z| (z as f64 / meta.zstep).round() as i32).collect::<Vec<_>>(), cc)?),
		None => fields.get("height").cloned(),
	};
	o.stats.unreached_bases = gone.iter().filter(|&&g| g).count();
	// The floors no walk can use are dropped, and those no walk from a fixed place reaches; every node after one
	// moves down.
	let mut dead = isolated(meta, c, g);
	o.stats.dropped_floors = dead.iter().filter(|&&d| d).count();
	for (f, d) in dead.iter_mut().enumerate().skip(n2) {
		if !*d && unreached(f) {
			*d = true;
			o.stats.unreached_floors += 1;
		}
	}
	let mut renum = vec![u32::MAX; c.n0];
	let mut layer_of = vec![0usize; c.n0];
	let mut next = 0u32;
	let mut run = (usize::MAX, 0usize);
	for node in 0..c.n0 {
		if dead[node] {
			continue;
		}
		renum[node] = next;
		next += 1;
		if node >= n2 {
			let cell = c.at_cell[node] as usize;
			run = if run.0 == cell { (cell, run.1 + 1) } else { (cell, 1) };
			layer_of[node] = run.1;
		}
	}
	o.floor = fields.get("floor").map(|f| floor_columns(f, cc, &dead, &gone)).transpose()?;
	let thinned = o.stats.dropped_floors + o.stats.unreached_floors + o.stats.unreached_bases > 0;
	o.class = fields.get("class").map(|s| if thinned { drop_classes(s, c.n0, &dead, &gone) } else { s.clone() });
	o.stats.clusters = 1;
	o.stats.floors = c.n0 - n2 - o.stats.dropped_floors - o.stats.unreached_floors;
	// The spawn field (pack/spawns.rs): the spawns standing where floors overlap, on surfaces that stay.
	if let Some((f, list)) = spawned {
		let kept = |s: usize| if s < n2 { c.val[s] != 0 && !gone[s] } else { !dead[s] };
		if let Some((field, n)) = spawns::spawn_field(c, k, f, list, &kept) {
			o.spawn = Some(field);
			o.stats.spawn_heights = n;
		}
	}
	// area: per surface, ours in the same cell nearest in height
	let (kx, ky) = (k as i64 / meta.ny, k as i64 % meta.ny);
	let mut av = Vec::with_capacity(c.n0);
	for node in 0..c.n0 {
		if dead[node] {
			continue;
		}
		let lc = if node < n2 { node } else { c.at_cell[node] as usize };
		let a = if node < n2 && (c.val[node] == 0 || gone[node]) { 0 } else { our_area(cg, kx * cc as i64 + (lc / cc) as i64, ky * cc as i64 + (lc % cc) as i64, c.z[node] as f64) };
		if a != 0 {
			o.areas.insert(a);
			o.stats.areas += 1;
		}
		av.push(a);
	}
	if av.iter().any(|&a| a != 0) {
		o.area = Some(encode_areas(&av)?);
	}
	// arc: the jumps, drops and climbs inside the cluster, between the surfaces owning their ends
	let mut arcs: BTreeMap<(usize, usize), f64> = BTreeMap::new();
	for a in 0..c.a_from.len() {
		if c.a_dx[a] != 0 || c.a_dy[a] != 0 {
			continue;
		}
		let (from, to) = (c.a_from[a] as usize, c.a_to[a] as usize);
		if c.a_kind[a] == 1 {
			o.stats.jumps += 1;
		} else {
			let (ga, gb) = (geometry(meta, k, c, from), geometry(meta, k, c, to));
			let h = ((gb[0] - ga[0]).powi(2) + (gb[1] - ga[1]).powi(2)).sqrt();
			let slope = h * WALK_TAN + pack::SLOPE_EPS;
			let dz = gb[2] - ga[2];
			if dz < -slope {
				o.stats.drops += 1;
			} else if dz > slope {
				o.stats.climbs += 1;
			} else {
				continue;
			}
		}
		let (fa, fb) = (owner(c, from), owner(c, to));
		if fa == fb || fa >= c.n0 || fb >= c.n0 || dead[fa] || dead[fb] || (fa < n2 && gone[fa]) || (fb < n2 && gone[fb]) {
			continue;
		}
		let (fa, fb) = (renum[fa] as usize, renum[fb] as usize);
		let y = c.a_yards[a] as f64;
		let e = arcs.entry((fa, fb)).or_insert(y);
		if y < *e {
			*e = y;
		}
	}
	// Our grid's ledge drops (pack/drops.rs), one way, where his maps lack the walk.
	for &(fa, fb, y) in ledges {
		if dead[fa] || dead[fb] || (fa < n2 && gone[fa]) || (fb < n2 && gone[fb]) {
			continue;
		}
		let key = (renum[fa] as usize, renum[fb] as usize);
		if !arcs.contains_key(&key) {
			o.stats.ledge_drops += 1;
		}
		let e = arcs.entry(key).or_insert(y);
		if y < *e {
			*e = y;
		}
	}
	// As columns (b32, see floor_columns): n | n from gaps (from - previous from, from 0) | n ends (zigzag: to - from) |
	// n yards * 4.
	if !arcs.is_empty() {
		let mut s = String::new();
		b32(arcs.len() as u64, &mut s);
		let mut last = 0;
		for &(a, _) in arcs.keys() {
			b32((a - last) as u64, &mut s);
			last = a;
		}
		for &(a, b) in arcs.keys() {
			b32(zigzag(b as i64 - a as i64), &mut s);
		}
		for &y in arcs.values() {
			b32(js_round(y * 4.0).clamp(1.0, YARDS_MAX) as u64, &mut s);
		}
		o.stats.arcs = arcs.len();
		o.arc = Some(s);
	}
	// graph: his entrances and edges in the in-game encoding, without the entrances on ground no walk from a fixed
	// place reaches (an edge from one kept leads only to kept ones: the walk followed it)
	if g.rows > 0 {
		if g.rows >= 4096 {
			return Err(format!("leffe: cluster {k} has {} entrances (at most 4095)", g.rows));
		}
		let kept_row = |q: u32, r: usize| -> Option<u32> {
			match reach {
				Some(re) => re.rows.get(&q).and_then(|m| m.get(r).copied()).filter(|&n| n != u32::MAX),
				None => Some(r as u32),
			}
		};
		let rows: Vec<usize> = (0..g.rows).filter(|&r| kept_row(k, r).is_some()).collect();
		o.stats.unreached_entrances = g.rows - rows.len();
		let mut rec = enc(rows.len() as f64, 2)?;
		let mut erec = String::new();
		for r in rows {
			let o0 = owner(c, g.row_node[r] as usize);
			let (lc, layer) = if o0 < n2 { (o0, 0) } else { (c.at_cell[o0] as usize, layer_of[o0]) };
			if layer >= 64 {
				return Err(format!("leffe: cluster {k} entrance {r} on floor {layer} (at most 63)"));
			}
			let (list, past) = kept_edges(meta, k, g, r, has, layers);
			o.stats.edges += list.len() + past;
			o.stats.dropped += past;
			let list: Vec<(usize, u32)> = list
				.into_iter()
				.filter_map(|e| {
					let q = ((kx + g.e_dx[e] as i64) * meta.ny + ky + g.e_dy[e] as i64) as u32;
					kept_row(q, g.e_ent[e] as usize).map(|ent| (e, ent))
				})
				.collect();
			o.max_degree = o.max_degree.max(list.len());
			rec.push_str(&enc(lc as f64, 3)?);
			rec.push_str(&enc(layer as f64, 1)?);
			rec.push_str(&enc((g.row_comp[r] as f64).min(4095.0), 2)?);
			rec.push_str(&enc(list.len() as f64, 1)?);
			for (e, ent) in list {
				edge_record(g, e, ent, &mut o.clamped, &mut erec)?;
			}
		}
		rec.push_str(&erec);
		o.stats.entrances = g.rows - o.stats.unreached_entrances;
		o.graph = Some(rec);
	}
	Ok(o)
}

/// Edge `e` of his graph as the in-game graph field's record (PathGrid.lua's edgeValue, format 2): the cluster offset,
/// the entrance (`ent`: its number once entrances on unreached ground are gone), the three profiles' costs, then the
/// yards. His PMG4 keeps a cost and a yards for each profile
/// (`3 * e + profile`); the record has one yards, the profile-free way's, as our grid's maps take theirs (hpa.rs: the
/// none profile's search). The engine's walk search stops a way past 8 times the straight line plus 2,000 yd of these
/// yards. A value past its field is clamped and counted.
fn edge_record(g: &Graph, e: usize, ent: u32, clamped: &mut usize, out: &mut String) -> Result<(), String> {
	out.push_str(&enc(((g.e_dx[e] + 1) * 3 + g.e_dy[e] + 1) as f64, 1)?);
	out.push_str(&enc(ent as f64, 2)?);
	for s in 0..3 {
		let w = js_round(g.e_cost[3 * e + s] as f64);
		if w > COST_MAX {
			*clamped += 1;
		}
		out.push_str(&enc(w.clamp(0.0, COST_MAX), 3)?);
	}
	let y = js_round(g.e_yards[3 * e + NONE] as f64);
	if y > YARDS_MAX {
		*clamped += 1;
	}
	out.push_str(&enc(y.clamp(0.0, YARDS_MAX), 2)?);
	Ok(())
}

/// A node's exact place: his f32 geometry where the motion refines it, else its cell's centre and height.
fn geometry(meta: &Meta, k: u32, c: &Cluster, node: usize) -> [f64; 3] {
	let s = c.spec_idx[node];
	if s >= 0 {
		let s = s as usize;
		return [c.spec_x[s], c.spec_y[s], c.spec_z[s] as f64];
	}
	let cc = meta.c;
	let o = owner(c, node);
	let lc = if (o as i64) < cc * cc { o as i64 } else { c.at_cell[o] as i64 };
	[meta.x0 + ((k as i64 / meta.ny * cc + lc / cc) as f64 + 0.5) * meta.cs, meta.y0 + ((k as i64 % meta.ny * cc + lc % cc) as f64 + 0.5) * meta.cs, c.z[o] as f64]
}

/// Marks every surface outside `only` (a cell's centre, world x and y) as reached, so the reach rule drops ground
/// inside it alone: `seen` is reach::reached's, per cluster of `keys` (and `locals`), base cells first, then floors.
fn keep_outside(frame: &reach::Frame, keys: &[u32], locals: &[reach::Local], seen: &mut [Vec<bool>], only: &(dyn Fn(f64, f64) -> bool + Sync)) {
	keys.par_iter().zip(locals).zip(seen.par_iter_mut()).for_each(|((&k, l), s)| {
		let (c, ki) = (l.c, k as i64);
		let (kx, ky) = (ki / frame.ny, ki % frame.ny);
		let inside: Vec<bool> = (0..c * c)
			.map(|lc| {
				let (gx, gy) = (kx * frame.c + (lc / c) as i64, ky * frame.c + (lc % c) as i64);
				only(frame.x0 + (gx as f64 + 0.5) * frame.cs, frame.y0 + (gy as f64 + 0.5) * frame.cs)
			})
			.collect();
		for (n, r) in s.iter_mut().enumerate() {
			let lc = if n < c * c { n } else { l.at[n - c * c] as usize };
			*r |= !inside[lc];
		}
	});
}

/// Map `map` of Leffe's Nav folder `dir` as the in-game fields (maps format 5), with `cg` (our grid's cells, the same
/// frame and cells) for the areas, `extras`: our grid's ledge drops as one-way arcs, and, given the fixed places,
/// only the ground a walk from one of this map's reaches (the ends of the map's grid joins with a height among
/// them), and our grid's ways of the map's joins put in (pack/joins.rs). -> the fields, the area rows they use, and
/// the counts.
pub fn leffe_maps(dir: &Path, map: u32, cg: &CellGrid, extras: &Extras, ways: &[JoinWay], log: &(dyn Fn(&str) + Sync)) -> Result<(Maps, BTreeSet<u32>, LeffeStats, JoinStats), String> {
	let src = NavDir::open(dir)?;
	let text_meta = src.meta(map)?.ok_or_else(|| format!("leffe: {} has no map {map}", dir.display()))?;
	let mut meta = pack::parse_meta(&text_meta, map)?;
	let mut asm = Assembly::default();
	for part in 0..src.parts(map) {
		let name = format!("Nav{map}_{}.lua", part + 1);
		let mut res = Ok(());
		src.with_part(map, part, &mut |bytes| res = pack::scan_part(bytes, part as u32, &mut meta.index, &mut asm, &name))?;
		res?;
	}
	if meta.c as usize != cg.c
		|| meta.nx as usize != cg.nx
		|| meta.ny as usize != cg.ny
		|| (meta.x0 / TILE).round() as i32 != cg.cx0
		|| (meta.y0 / TILE).round() as i32 != cg.cy0
		|| meta.zstep != ZQ as f64
	{
		return Err(format!("leffe: map {map}'s frame, cells or height step differ from the grid's (his {} cells, {}x{}; ours {}, {}x{})", meta.c, meta.nx, meta.ny, cg.c, cg.nx, cg.ny));
	}
	let mut keys: Vec<u32> = meta.index.get("grid").map(|m| m.keys().copied().collect()).unwrap_or_default();
	keys.sort_unstable();
	let populated: rustc_hash::FxHashSet<u32> = keys.iter().copied().collect();
	let has = |k: u32| populated.contains(&k);
	let (meta, src) = (&meta, &src);
	// Every populated cluster's entrance count, for edges into it.
	let rows: FxHashMap<u32, Vec<u8>> = keys
		.par_iter()
		.map(|&k| -> Result<(u32, Vec<u8>), String> {
			let g = read_field(src, meta, "graph", k)?.unwrap_or_default();
			// PMG4's row count is the first u32 after its 4-byte magic.
			let n = if g.len() >= 8 { u32::from_le_bytes(g[4..8].try_into().unwrap()) as usize } else { 0 };
			Ok((k, vec![0; n]))
		})
		.collect::<Result<_, String>>()?;
	// Where a world point lies in this map's cells (pack/reach.rs, pack/spawns.rs).
	let frame = reach::Frame { x0: meta.x0, y0: meta.y0, cs: meta.cs, ny: meta.ny, c: meta.c, gx: meta.nx * meta.c, gy: meta.ny * meta.c };
	// The ground a walk from a fixed place reaches: every cluster's walks, the places on their surfaces, the walk.
	let mut placed = (0, 0);
	let reached: Option<(FxHashMap<u32, Vec<bool>>, FxHashMap<u32, Vec<u32>>)> = match extras.places {
		None => None,
		Some(all) => {
			let index: FxHashMap<u32, usize> = keys.iter().enumerate().map(|(i, &k)| (k, i)).collect();
			let locals: Vec<reach::Local> = keys
				.par_iter()
				.map(|&k| -> Result<reach::Local, String> {
					let mut read = |f: &str, k: u32| read_field(src, meta, f, k);
					let c = pack::decode_cluster(meta, k, &mut read)?.ok_or_else(|| format!("leffe: map {map} cluster {k} does not decode"))?;
					let g = pack::decode_graph(k, &mut read, Some(&c))?;
					let ledges = ledge_arcs(meta, &c, extras.drops.and_then(|d| d.get(&k)));
					Ok(walks(meta, k, &c, &g, &has, &rows, &index, &ledges))
				})
				.collect::<Result<_, String>>()?;
			// Each way of a grid join starts and ends where players stand (on our grid's surface): the ground a join
			// leads to, a cave his maps cut off from its mouth, is reached through it and kept.
			let ends: Vec<Place> = ways.iter().flat_map(|w| [w.cells.first(), w.cells.last()]).flatten().map(|c| Place { map, x: c.x, y: c.y, z: c.z }).collect();
			let mine: Vec<&Place> = all.iter().filter(|p| p.map == map).chain(&ends).collect();
			let starts: Vec<(usize, usize)> = mine.iter().filter_map(|p| reach::stand(&locals, &index, &frame, p)).collect();
			placed = (mine.len(), mine.len() - starts.len());
			if starts.is_empty() && !mine.is_empty() {
				return Err(format!("leffe: map {map}: none of its {} fixed places stands on a surface (is the grid the same client build?)", mine.len()));
			}
			let mut seen = reach::reached(&locals, &starts);
			if let Some(only) = extras.only {
				keep_outside(&frame, &keys, &locals, &mut seen, only);
			}
			let rows_map: FxHashMap<u32, Vec<u32>> = keys.iter().zip(&locals).zip(&seen).map(|((&k, l), s)| (k, reach::row_map(l, s))).collect();
			let seen: FxHashMap<u32, Vec<bool>> = keys.iter().copied().zip(seen).collect();
			// A map with no fixed place keeps all its ground (a crop, a map Polestar has no places on yet).
			(!mine.is_empty()).then_some((seen, rows_map))
		}
	};
	let spawned: Option<FxHashMap<u32, Vec<Place>>> = extras.spawns.map(|s| spawns::by_cluster(s, map, &frame));
	let mut outs: Vec<(u32, Out)> = keys
		.par_iter()
		.map(|&k| -> Result<(u32, Out), String> {
			let mut read = |f: &str, k: u32| read_field(src, meta, f, k);
			let c = pack::decode_cluster(meta, k, &mut read)?.ok_or_else(|| format!("leffe: map {map} cluster {k} does not decode"))?;
			let g = pack::decode_graph(k, &mut read, Some(&c))?;
			let mut fields: FxHashMap<&str, String> = FxHashMap::default();
			for f in ["grid", "height", "floor", "class"] {
				if let Some(b) = read(f, k)? {
					fields.insert(f, text(b)?);
				}
			}
			if g.rows != rows[&k].len() {
				return Err(format!("leffe: map {map} cluster {k}: {} entrance rows, the header says {}", g.rows, rows[&k].len()));
			}
			let re = reached.as_ref().map(|(seen, rows_map)| Reached { seen: &seen[&k], rows: rows_map });
			let ledges = ledge_arcs(meta, &c, extras.drops.and_then(|d| d.get(&k)));
			let sp = spawned.as_ref().map(|b| (&frame, b.get(&k).map_or(&[][..], Vec::as_slice)));
			Ok((k, cluster(meta, k, &c, &g, &fields, cg, &has, &rows, re.as_ref(), &ledges, sp)?))
		})
		.collect::<Result<_, String>>()?;
	let geo = Geo { c: meta.c as usize, cs: meta.cs, zstep: meta.zstep, x0: meta.x0, y0: meta.y0, ny: meta.ny, swim: meta.swim };
	let (mut joined, join_areas) = super::joins::apply(&geo, &mut outs, ways, cg, log)?;
	joined.cuts = super::cuts::apply(&geo, &mut outs, map, log)?;
	let hubbed = our_hubs(&geo, &mut outs, cg)?;
	let walked = extras.walked.map(|w| our_walked(&geo, &mut outs, w)).transpose()?;
	let mut maps = Maps {
		class: Some(BTreeMap::new()),
		zone: Some(BTreeMap::new()),
		area: Some(BTreeMap::new()),
		arc: Some(BTreeMap::new()),
		spawn: extras.spawns.map(|_| BTreeMap::new()),
		walked: walked.map(|_| BTreeMap::new()),
		..Default::default()
	};
	let mut used = join_areas;
	let mut st = LeffeStats::default();
	let mut comps = BTreeSet::new();
	for (k, o) in outs {
		let put = |m: &mut BTreeMap<u32, String>, v: Option<String>| {
			if let Some(v) = v {
				m.insert(k, v);
			}
		};
		put(&mut maps.grid, o.grid);
		put(&mut maps.height, o.height);
		put(&mut maps.floor, o.floor);
		put(maps.class.as_mut().unwrap(), o.class);
		put(maps.area.as_mut().unwrap(), o.area);
		put(maps.arc.as_mut().unwrap(), o.arc);
		put(&mut maps.graph, o.graph);
		if let Some(m) = maps.spawn.as_mut() {
			put(m, o.spawn);
		}
		if let Some(m) = maps.walked.as_mut() {
			put(m, o.walked);
		}
		used.extend(o.areas);
		maps.max_degree = maps.max_degree.max(o.max_degree);
		maps.clamped += o.clamped;
		let s = o.stats;
		st.clusters += s.clusters;
		st.floors += s.floors;
		st.entrances += s.entrances;
		st.edges += s.edges;
		st.dropped += s.dropped;
		st.dropped_floors += s.dropped_floors;
		st.jumps += s.jumps;
		st.drops += s.drops;
		st.climbs += s.climbs;
		st.arcs += s.arcs;
		st.closed += s.closed;
		st.areas += s.areas;
		st.unreached_floors += s.unreached_floors;
		st.unreached_bases += s.unreached_bases;
		st.unreached_entrances += s.unreached_entrances;
		st.ledge_drops += s.ledge_drops;
		st.spawn_heights += s.spawn_heights;
	}
	(st.places, st.unplaced) = placed;
	(st.hub_nodes, st.hub_clusters, st.hub_edges) = hubbed;
	(st.walked_clusters, st.walked_edges) = walked.unwrap_or((0, 0));
	// zone: his, as stored
	if let Some(z) = &meta.zone {
		for (k, s) in z.iter().enumerate() {
			if let Some(s) = s {
				if populated.contains(&(k as u32)) {
					maps.zone.as_mut().unwrap().insert(k as u32, text(s.clone())?);
				}
			}
		}
	}
	// components: count the distinct ids his graph names
	for s in maps.graph.values() {
		let b = s.as_bytes();
		let num = |i: usize, w: usize| (0..w).fold(0usize, |v, j| v * 64 + B64.iter().position(|&c| c == b[i + j]).unwrap());
		let n = num(0, 2);
		for r in 0..n {
			comps.insert(num(2 + r * 7 + 4, 2));
		}
	}
	maps.components = comps.len();
	if maps.area.as_ref().unwrap().is_empty() {
		return Err(format!("leffe: map {map}: no surface matched an area of ours (is the grid the same client build?)"));
	}
	Ok((maps, used, st, joined))
}

/// #3830: the hub bits of his class field (8 inside an Alliance town, 16 inside a Horde one: Costs.lua prices them for
/// the other side's walks) are ours, from the ground layers' hubs.json (cells.rs mark_hubs: every cell a hub's disk
/// touches, every surface of it), so the walk keeps out of the towns hubs.json lists, Forever's new ones among them,
/// and no longer out of a town it no longer lists. In a cluster whose bits change, each entrance edge inside it is
/// priced again for the two sides' profiles by what the change adds to or takes off its walk (the profile-free cost and
/// the yards stay). -> (nodes changed, clusters, entrance edges priced again).
fn our_hubs(g: &Geo, outs: &mut [(u32, Out)], cg: &CellGrid) -> Result<(usize, usize, usize), String> {
	const BITS: u8 = HUB_ALLIANCE | HUB_HORDE;
	let per: Vec<(usize, usize)> = outs
		.par_iter_mut()
		.map(|(k, o)| -> Result<(usize, usize), String> {
			let (Some(grid), Some(height)) = (o.grid.as_deref(), o.height.as_deref()) else { return Ok((0, 0)) };
			let before = ingame::Cluster::decode(g.c, g.cs, g.zstep, grid, height, o.floor.as_deref(), o.class.as_deref(), o.area.as_deref(), o.arc.as_deref())
				.map_err(|e| format!("leffe: hubs: cluster {k}: {e}"))?;
			let (kx, ky) = ((*k as i64 / g.ny) as usize, (*k as i64 % g.ny) as usize);
			let mut after = before.clone();
			let mut nodes = 0;
			for u in 0..after.t() {
				let lc = after.cell(u);
				let cell = ((kx * g.c + lc / g.c) * cg.gh + ky * g.c + lc % g.c) as u32;
				let cls = (after.cls[u] & !BITS) | cg.hub_cells.get(&cell).copied().unwrap_or(0);
				if cls != after.cls[u] {
					after.cls[u] = cls;
					nodes += 1;
				}
			}
			if nodes == 0 {
				return Ok((0, 0));
			}
			o.class = Some(after.class_field());
			let mut edges = 0;
			if let Some(s) = o.graph.as_deref() {
				let mut rows = ingame::decode_graph(s).map_err(|e| format!("leffe: hubs: cluster {k}: {e}"))?;
				edges = reprice_hubs(&before, &after, &mut rows, g.swim);
				o.graph = Some(ingame::encode_graph(&rows)?);
			}
			Ok((nodes, edges))
		})
		.collect::<Result<_, String>>()?;
	Ok(per.iter().fold((0, 0, 0), |(n, c, e), &(dn, de)| (n + dn, c + usize::from(dn > 0), e + de)))
}

/// #4960: the walked layer (the ground layers' walked/<map>.json, from players' recordings: where 3+ established
/// players walked, `nav walked layer`) on the clusters it covers: the walked field, and each entrance edge inside such
/// a cluster priced again for every profile by what the layer adds to its walk (a step onto ground nobody walks costs
/// WALKED_OFF times; the yards stay), so the graph keeps to the ways players take as the router's grid searches do.
/// -> (clusters, entrance edges priced again).
fn our_walked(g: &Geo, outs: &mut [(u32, Out)], layer: &BTreeMap<u32, String>) -> Result<(usize, usize), String> {
	let per: Vec<(usize, usize)> = outs
		.par_iter_mut()
		.map(|(k, o)| -> Result<(usize, usize), String> {
			let Some(field) = layer.get(k) else { return Ok((0, 0)) };
			let (Some(grid), Some(height)) = (o.grid.as_deref(), o.height.as_deref()) else { return Ok((0, 0)) };
			let walk = walked_cells(field, g.c * g.c).map_err(|e| format!("leffe: walked: cluster {k}: {e}"))?;
			// the field: a byte a cell, as the router reads it (zlib packs the runs)
			o.walked = Some(walk.iter().map(|&b| b as char).collect());
			let Some(s) = o.graph.as_deref() else { return Ok((1, 0)) };
			let before = ingame::Cluster::decode(g.c, g.cs, g.zstep, grid, height, o.floor.as_deref(), o.class.as_deref(), o.area.as_deref(), o.arc.as_deref())
				.map_err(|e| format!("leffe: walked: cluster {k}: {e}"))?;
			let mut after = before.clone();
			after.walk = Some(walk);
			let mut rows = ingame::decode_graph(s).map_err(|e| format!("leffe: walked: cluster {k}: {e}"))?;
			let edges = reprice(&before, &after, &mut rows, g.swim, 0..=NONE);
			o.graph = Some(ingame::encode_graph(&rows)?);
			Ok((1, edges))
		})
		.collect::<Result<_, String>>()?;
	Ok(per.iter().fold((0, 0), |(c, e), &(dc, de)| (c + dc, e + de)))
}

/// A walked layer's runs (`nav walked layer`) as one byte a cell: 1 walked, 0 not.
fn walked_cells(s: &str, n: usize) -> Result<Vec<u8>, String> {
	let mut out = Vec::with_capacity(n);
	let mut b = s.bytes();
	let mut value = 0u8;
	while let Some(first) = b.next() {
		let (mut run, mut scale, mut d) = (0usize, 1usize, first);
		loop {
			let v = B64.iter().position(|&c| c == d).ok_or_else(|| format!("walked field: symbol {}", d as char))?;
			if v < 32 {
				run += v * scale;
				break;
			}
			run += (v - 32) * scale;
			scale *= 32;
			d = b.next().ok_or("walked field: a run cut short")?;
		}
		out.extend(std::iter::repeat_n(value, run));
		value ^= 1;
	}
	if out.len() != n {
		return Err(format!("walked field: {} cells, not {n}", out.len()));
	}
	Ok(out)
}

/// Each entrance edge inside the cluster whose walk the hub bits changed for a side's profile (Alliance, Horde: the
/// profile-free walk prices no hub), its cost moved by the change (cuts.rs reprice's way, both ways). -> edges changed.
fn reprice_hubs(before: &ingame::Cluster, after: &ingame::Cluster, rows: &mut [Row], swim: f64) -> usize {
	reprice(before, after, rows, swim, 0..=NONE - 1)
}

/// Each entrance edge inside the cluster whose walk changed from before to after for a profile of `profiles`, its
/// cost moved by the change. -> edges changed.
fn reprice(before: &ingame::Cluster, after: &ingame::Cluster, rows: &mut [Row], swim: f64, profiles: std::ops::RangeInclusive<usize>) -> usize {
	let ends: Vec<Option<usize>> = rows.iter().map(|r| before.surface(r.cell as usize, r.layer as i32, 0.0)).collect();
	let mut changed = 0;
	for (r, row) in rows.iter_mut().enumerate() {
		let Some(s) = ends[r] else { continue };
		if !row.edges.iter().any(|e| e.off == HERE) {
			continue;
		}
		let costs: Vec<(usize, Vec<f64>, Vec<f64>)> = profiles.clone().map(|p| (p, before.dijkstra(&[(s, 0.0, 0.0)], p, swim, false).0, after.dijkstra(&[(s, 0.0, 0.0)], p, swim, false).0)).collect();
		for e in &mut row.edges {
			let Some(Some(t)) = (e.off == HERE).then(|| ends.get(e.ent as usize).copied().flatten()) else { continue };
			let mut moved = false;
			for (p, b, a) in &costs {
				let p = *p;
				let add = a[t] - b[t];
				if add.is_finite() && add.abs() > 1.0 {
					e.cost[p] = cost_value(e.cost[p] as f64 + add);
					moved = true;
				}
			}
			changed += usize::from(moved);
		}
	}
	changed
}

#[cfg(test)]
mod tests {
	use super::*;

	/// `--ground cities`: ground no walk reaches is dropped inside the capitals only. A cluster of 2x2 cells whose first
	/// column lies in a capital (world x under 1) and second outside, with a floor in an outside cell: nothing was
	/// reached; the outside cells' surfaces and the floor count as reached (kept), the capital's do not.
	/// A walked field reads back cell by cell: runs alternately not walked and walked, a run of 32 or more in two
	/// symbols (100 = 4 + 3 * 32: "k" then "D"), and a field whose runs miss the cluster's cells is refused.
	#[test]
	fn a_walked_field_reads_back_its_runs() {
		let cells = walked_cells("FDI", 16).unwrap();
		assert_eq!(cells, [vec![0; 5], vec![1; 3], vec![0; 8]].concat());
		assert_eq!(walked_cells("kDA", 100).unwrap(), vec![0; 100], "100 not walked, then 0 walked");
		assert!(walked_cells("FD", 16).is_err(), "8 cells, not 16");
	}

	#[test]
	fn ground_outside_the_capitals_is_kept_whatever_the_walks_reach() {
		let frame = reach::Frame { x0: 0.0, y0: 0.0, cs: 1.0, ny: 1, c: 2, gx: 2, gy: 2 };
		let local = reach::Local { c: 2, val: vec![1; 5], z: vec![0.0; 5], first: vec![-1, -1, -1, 4], at: vec![3], ..Default::default() };
		let mut seen = vec![vec![false; 5]];
		keep_outside(&frame, &[0], &[local], &mut seen, &|x, _| x < 1.0);
		assert_eq!(seen[0], vec![false, false, true, true, true], "cells 0, 1 (x 0.5) in the capital; 2, 3 (x 1.5) and the floor out");
	}

	/// A record's values as PathGrid.lua's edgeValue reads them: offset(1), entrance(2), the costs (3 each), yards(2).
	fn values(rec: &str) -> Vec<u64> {
		let n = |a: usize, w: usize| rec.as_bytes()[a..a + w].iter().fold(0u64, |v, &c| v * 64 + B64.iter().position(|&b| b == c).unwrap() as u64);
		vec![n(0, 1), n(1, 2), n(3, 3), n(6, 3), n(9, 3), n(12, 2)]
	}

	/// The yards of a record were his edge list's `e`-th yards, another edge's (he keeps three a edge), so every walk's
	/// yards were wrong and the walk search's detour cutoff dropped ways that exist (#1238: from Old Town to the
	/// Stormwind flight master, "unreachable").
	#[test]
	fn an_edge_record_carries_its_own_profile_free_yards() {
		// Two edges, a cost and a yards for each profile (Alliance, Horde, none), as his PMG4 keeps them.
		let g =
			Graph { e_dx: vec![0, 1], e_dy: vec![1, 0], e_ent: vec![7, 9], e_cost: vec![10.0, 11.0, 12.0, 40.0, 41.0, 42.0], e_yards: vec![13.0, 14.0, 15.0, 43.0, 44.0, 45.0], ..Default::default() };
		let mut clamped = 0;
		for (e, want) in [(0, [5, 7, 10, 11, 12, 15]), (1, [7, 9, 40, 41, 42, 45])] {
			let mut rec = String::new();
			edge_record(&g, e, g.e_ent[e], &mut clamped, &mut rec).unwrap();
			assert_eq!(rec.len(), 14, "a format 2 record");
			assert_eq!(values(&rec), want, "edge {e}: offset, entrance, the three costs, the none profile's yards");
		}
		assert_eq!(clamped, 0);
	}

	/// With --ground reached, a floor no walk reaches goes, and so do the explicit links out of it: the floor field
	/// counts the links it keeps. It wrote the count it read, so a reader took the next symbols for more links (the
	/// router's floorColumns reads the field the same way as pack/ingame.rs).
	#[test]
	fn a_dropped_floors_link_goes_and_the_floor_field_counts_the_links_kept() {
		const CC: usize = 8;
		let e = |v: usize, w: u32| enc(v as f64, w).unwrap();
		// his rows: one cell (local cell 9) with two floors (nodes 64 and 65, heights 10 and 20), a link +x from each
		let mut his = e(1, 3) + &e(9, 3) + &e(2, 1);
		for z in [10, 20] {
			his += &(e(1, 1) + &e(z + 2048, 2) + &e(0, 2));
		}
		his += &e(2, 3);
		for u in [64, 65] {
			his += &(e(u, 3) + &e(0, 1) + &e(0, 1));
		}
		let mut dead = vec![false; CC * CC + 2];
		dead[CC * CC + 1] = true;
		let field = floor_columns(&his, CC, &dead, &[false; CC * CC]).unwrap();
		let val = vec![1u8; CC * CC];
		let grid = run_length(&val.iter().map(|v| v * 16).collect::<Vec<u8>>());
		let height = encode_heights(&val, &[0; CC * CC], CC).unwrap();
		let c = crate::pack::ingame::Cluster::decode(CC, TILE / 128.0, 2.0, &grid, &height, Some(&field), None, None, None).unwrap();
		assert_eq!(c.t(), CC * CC + 1, "the floor at height 10 stays");
		assert_eq!(c.links, vec![(64, 0, 0)], "its link stays, the dropped floor's goes");
	}

	/// #3830: his class's hub bits are ours. A flat 8x8 cluster with an entrance on x-row 0 and one on x-row 7; his
	/// class has a Horde town across x-row 2 that hubs.json no longer lists, ours an Alliance one across x-row 4.
	/// Afterwards x-row 4 is the Alliance's and x-row 2 no one's, and the edge between the entrances costs the Horde
	/// more (its walk crosses an enemy town now), the Alliance less (no longer), the profile-free walk the same.
	#[test]
	fn issue_3830_his_hub_bits_are_ours_and_the_edges_inside_follow() {
		const C: usize = 8;
		let cs = TILE / 128.0;
		let geo = Geo { c: C, cs, zstep: 2.0, x0: 0.0, y0: 0.0, ny: 1, swim: 3.0 };
		let val = vec![1u8; C * C];
		let his: Vec<u8> = (0..C * C).map(|a| if a / C == 2 { HUB_HORDE } else { 0 }).collect();
		let edge = |ent: u32| ingame::Edge { off: HERE, ent, cost: [100; 3], yards: 30 };
		let rows = vec![Row { cell: 3, layer: 0, comp: 1, edges: vec![edge(1)] }, Row { cell: (7 * C + 3) as u32, layer: 0, comp: 1, edges: vec![edge(0)] }];
		let out = Out {
			grid: Some(run_length(&val.iter().map(|v| v * 16).collect::<Vec<u8>>())),
			height: Some(encode_heights(&val, &[0; C * C], C).unwrap()),
			class: Some(run_length(&his)),
			graph: Some(ingame::encode_graph(&rows).unwrap()),
			..Default::default()
		};
		let mut cg = CellGrid::new(C, 1, 1, 0, 0);
		for y in 0..C {
			cg.hub_cells.insert((4 * cg.gh + y) as u32, HUB_ALLIANCE);
		}
		let mut outs = vec![(0u32, out)];
		assert_eq!(our_hubs(&geo, &mut outs, &cg).unwrap(), (2 * C, 1, 2), "x-rows 2 and 4 changed, both edges priced again");
		let o = &outs[0].1;
		let c = ingame::Cluster::decode(C, cs, 2.0, o.grid.as_deref().unwrap(), o.height.as_deref().unwrap(), None, o.class.as_deref(), None, None).unwrap();
		assert_eq!((c.cls[2 * C + 3], c.cls[4 * C + 3], c.cls[3]), (0, HUB_ALLIANCE, 0));
		for r in ingame::decode_graph(o.graph.as_deref().unwrap()).unwrap() {
			let e = &r.edges[0];
			assert!(e.cost[0] < 100 && e.cost[1] > 100 && e.cost[NONE] == 100 && e.yards == 30, "row at cell {}: costs {:?}, yards {}", r.cell, e.cost, e.yards);
		}
		assert_eq!(our_hubs(&geo, &mut outs, &cg).unwrap(), (0, 0, 0), "a second pass finds them ours already");
	}
}
