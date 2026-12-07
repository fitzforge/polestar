//! The questing hub's bind (Fitz, 2026-12-03: "levelling guides bind the hearthstone at the hub you're questing
//! from, and use it to get back"). A levelling guide binds the Hearthstone at its main questing hub on the first
//! visit there; the arrow then takes the Hearthstone back to the hub wherever that saves a long walk, with the hour's
//! cooldown counted (docs/ARCHITECTURE.md, the Hearthstone in the travel planner).
//!
//! [`hubs`] finds a guide's hubs: the towns with an inn of the guide's side (neutral inns for both) that the steps for
//! everyone (no class `only`, no `when group` or `when dungeon`) come back to. A visit is a run of steps with a point
//! within [`NEAR_YD`] of the innkeeper; the next one starts after a step with every point more than [`AWAY_YD`] away. A
//! hub has [`HUB_VISITS`] visits or more and [`HUB_STOPS`] steps or more; the capitals, which the route passes for
//! training and rides, are not questing hubs. The main hub has the most visits, then the most steps.
//!
//! [`check_hub_binds`] is `forge guide lint`'s rule for Polestar's own guides: the main hub has a `sethome` for
//! everyone on one of the steps of its first visit (an already bound player never sees it: the goal is done), or the
//! guide says in a `# Hearthstone:` (or `# Hearth:`) header line why the bind stays elsewhere: a bind kept for a later
//! hearth, such as the next guide's start.

use rustc_hash::FxHashMap;

use crate::data::Data;
use crate::diag::Diagnostics;
use crate::js::V;
use crate::project::Source;

/// Yards from the innkeeper that count as being in the town.
pub const NEAR_YD: f64 = 200.0;
/// Yards from the innkeeper that end a visit.
pub const AWAY_YD: f64 = 450.0;
/// Visits and steps that make a town a hub.
pub const HUB_VISITS: usize = 2;
pub const HUB_STOPS: usize = 4;
/// The capitals' bind locations: passed for training, flights and rides, never a questing hub.
const CAPITALS: [&str; 6] = ["Stormwind City", "Ironforge", "Orgrimmar", "Undercity", "Thunder Bluff", "Craftsmen's Terrace"];

/// A point in the world: continent, world x and y (yards).
pub type Pt = (i64, f64, f64);

#[derive(Debug, Clone)]
pub struct Inn {
	/// The bind location and its other names.
	pub names: Vec<String>,
	pub at: Pt,
	/// The innkeeper's side: "A", "H", or both.
	pub side: String,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Hub {
	/// The inn's bind location.
	pub inn: String,
	/// Each visit's steps (indexes into the guide's steps).
	pub visits: Vec<Vec<usize>>,
}

impl Hub {
	pub fn stops(&self) -> usize {
		self.visits.iter().map(Vec::len).sum()
	}
}

fn dist(a: Pt, b: Pt) -> f64 {
	if a.0 != b.0 {
		return f64::INFINITY;
	}
	(a.1 - b.1).hypot(a.2 - b.2)
}

/// The inns of the data (travel.json), with their innkeeper's side.
pub fn inns(data: &Data) -> Vec<Inn> {
	data.inns()
		.items()
		.iter()
		.filter_map(|i| {
			let (c, wx, wy) = (i.get("c").num(), i.get("wx").num(), i.get("wy").num());
			if !(c.is_finite() && wx.is_finite() && wy.is_finite()) {
				return None;
			}
			let mut names: Vec<String> = i.get("names").items().iter().filter_map(|n| n.as_str().map(str::to_string)).collect();
			if let Some(l) = i.get("location").as_str() {
				if !names.iter().any(|n| n == l) {
					names.insert(0, l.to_string());
				}
			}
			let side = data.npc(&i.get("npc")).get("faction").as_str().unwrap_or("AH").to_string();
			Some(Inn { names, at: (c as i64, wx, wy), side })
		})
		.collect()
}

/// The world points of a step's goals: a goal's map point, a flight's landing node.
pub fn step_points(data: &Data, nodes: &FxHashMap<i64, Pt>, step: &V) -> Vec<Pt> {
	let mut out = Vec::new();
	for g in step.get("goals").items() {
		if g.get("t").as_str() == Some("fly") {
			if let Some(p) = nodes.get(&(g.get("node").num() as i64)) {
				out.push(*p);
			}
			continue;
		}
		let (x, y) = (g.get("x").num(), g.get("y").num());
		if !(x.is_finite() && y.is_finite()) {
			continue;
		}
		let fr = data.frame(&g.get("map"));
		if !fr.truthy() {
			continue;
		}
		let (top, bottom, left, right) = (fr.get("top").num(), fr.get("bottom").num(), fr.get("left").num(), fr.get("right").num());
		out.push((fr.get("c").num() as i64, top + (bottom - top) * y / 100.0, left + (right - left) * x / 100.0));
	}
	out
}

/// The flight nodes of the data by id.
pub fn flight_nodes(data: &Data) -> FxHashMap<i64, Pt> {
	data.flight_nodes()
		.items()
		.iter()
		.filter_map(|n| {
			let (c, wx, wy) = (n.get("c").num(), n.get("wx").num(), n.get("wy").num());
			(c.is_finite() && wx.is_finite() && wy.is_finite()).then(|| (n.get("id").num() as i64, (c as i64, wx, wy)))
		})
		.collect()
}

/// Whether every player of the guide plays step `s`: no class or race `only`, no group or dungeon choice. (A race's
/// own stop, such as the Humans' flight from Westfall to Stormwind and back, is no visit of the others.)
fn for_everyone(s: &V) -> bool {
	let only = s.get("only");
	if !only.get("classes").items().is_empty() || !only.get("races").items().is_empty() {
		return false;
	}
	!s.get("when").items().iter().any(|w| matches!(w.get("k").as_str(), Some("group" | "dungeon")))
}

/// The hubs of a guide whose steps' points are `points` (by step), main hub first.
pub fn hubs(guide: &V, points: &[Vec<Pt>], inns: &[Inn]) -> Vec<Hub> {
	let side = match guide.get("faction").as_str() {
		Some("Horde") => Some('H'),
		Some("Alliance") => Some('A'),
		_ => None,
	};
	let steps = guide.get("steps").items();
	let mut out: Vec<Hub> = Vec::new();
	for inn in inns {
		if side.is_some_and(|c| !inn.side.contains(c)) || inn.names.iter().any(|n| CAPITALS.contains(&n.as_str())) {
			continue;
		}
		let mut visits: Vec<Vec<usize>> = Vec::new();
		let mut inside = false;
		for (k, s) in steps.iter().enumerate() {
			let ps = points.get(k).map(Vec::as_slice).unwrap_or_default();
			if !for_everyone(s) || ps.is_empty() {
				continue;
			}
			let d = ps.iter().map(|p| dist(*p, inn.at)).fold(f64::INFINITY, f64::min);
			if d <= NEAR_YD {
				if inside {
					visits.last_mut().expect("a visit").push(k);
				} else {
					visits.push(vec![k]);
					inside = true;
				}
			} else if d > AWAY_YD {
				inside = false;
			}
		}
		let hub = Hub { inn: inn.names[0].clone(), visits };
		if hub.visits.len() >= HUB_VISITS && hub.stops() >= HUB_STOPS {
			out.push(hub);
		}
	}
	out.sort_by(|a, b| b.visits.len().cmp(&a.visits.len()).then(b.stops().cmp(&a.stops())));
	out
}

/// The step indexes with a `sethome` for everyone at the inn named `names`.
fn binds_at(guide: &V, names: &[String]) -> Vec<usize> {
	let mut out = Vec::new();
	for (k, s) in guide.get("steps").items().iter().enumerate() {
		if !s.get("only").get("classes").items().is_empty() {
			continue;
		}
		let at = s.get("goals").items().iter().any(|g| {
			g.get("t").as_str() == Some("sethome") && g.get("only").get("classes").items().is_empty() && g.get("location").as_str().is_some_and(|l| names.iter().any(|n| n.eq_ignore_ascii_case(l)))
		});
		if at {
			out.push(k);
		}
	}
	out
}

/// Whether a guide's text says why its Hearthstone stays bound elsewhere: a `# Hearthstone:` or `# Hearth:` line (an
/// issue may come before the colon: `# Hearthstone (#4479): ...`).
pub fn says_why(text: &str) -> bool {
	text.lines().any(|l| crate::re!(r"^#\s*Hearth(stone)?\b[^:]{{0,40}}:").is_match(l.trim_start()))
}

/// `forge guide lint`'s hub rule (see the module's notes) over the leveling guides in `guides`.
pub fn check_hub_binds(guides: &[V], sources: &[Source], data: &Data, diag: &mut Diagnostics) {
	let inns = inns(data);
	let nodes = flight_nodes(data);
	let texts: FxHashMap<&str, &str> = sources.iter().map(|s| (s.file.as_str(), s.text.as_str())).collect();
	for g in guides {
		let c = g.get("category");
		if c.truthy() && c.as_str() != Some("Leveling") {
			continue;
		}
		let points: Vec<Vec<Pt>> = g.get("steps").items().iter().map(|s| step_points(data, &nodes, s)).collect();
		let Some(main) = hubs(g, &points, &inns).into_iter().next() else { continue };
		let names = inns.iter().find(|i| i.names[0] == main.inn).map(|i| i.names.clone()).unwrap_or_else(|| vec![main.inn.clone()]);
		let first = &main.visits[0];
		let (from, to) = (first[0], *first.last().expect("a step"));
		if binds_at(g, &names).iter().any(|&k| k >= from && k <= to) {
			continue;
		}
		let file = g.hidden("_ast").get("file").to_js_string();
		if texts.get(file.as_str()).is_some_and(|t| says_why(t)) {
			continue;
		}
		let steps = g.get("steps").items();
		let title = steps.get(from).map(|s| s.get("title").to_js_string()).unwrap_or_default();
		let line = steps.get(from).map(|s| s.hidden("_line").num()).filter(|n| n.is_finite()).unwrap_or(0.0);
		diag.error(
			&file,
			line,
			format!(
				"the guide's main questing hub is {} ({} visits, {} steps) and no step binds the Hearthstone there on the first visit (step {}, \"{title}\")",
				main.inn,
				main.visits.len(),
				main.stops(),
				from + 1
			),
			Some(format!("add `sethome \"{}\"` to a step of that visit, or say why the bind stays elsewhere in a `# Hearthstone:` header line", main.inn)),
		);
	}
}

#[cfg(test)]
mod tests {
	use super::*;
	use crate::js::parse_json;

	fn inn(name: &str, x: f64, side: &str) -> Inn {
		Inn { names: vec![name.to_string()], at: (0, x, 0.0), side: side.to_string() }
	}

	fn guide(json: &str) -> V {
		parse_json(json).expect("json")
	}

	// Steps at x yards on continent 0: the town at 0, the fields at 1000, another town at 5000.
	fn pts(xs: &[Option<f64>]) -> Vec<Vec<Pt>> {
		xs.iter().map(|x| x.map(|x| vec![(0, x, 0.0)]).unwrap_or_default()).collect()
	}

	#[test]
	fn a_town_the_steps_come_back_to_is_a_hub_and_a_one_pass_town_is_not() {
		let g = guide(
			r#"{ "faction": "Horde", "steps": [ { "goals": [] }, { "goals": [] }, { "goals": [] }, { "goals": [] }, { "goals": [] }, { "goals": [] }, { "goals": [] } ] }"#,
		);
		// Town, town, fields, town, fields, town, the other town once.
		let p = pts(&[Some(0.0), Some(50.0), Some(1000.0), Some(10.0), Some(1000.0), Some(0.0), Some(5000.0)]);
		let found = hubs(&g, &p, &[inn("Tarren Mill", 0.0, "H"), inn("Undercity", 5000.0, "H"), inn("Southshore", 0.0, "A")]);
		assert_eq!(found, vec![Hub { inn: "Tarren Mill".into(), visits: vec![vec![0, 1], vec![3], vec![5]] }], "the Alliance inn and the capital are no Horde hub");
	}

	#[test]
	fn steps_for_one_class_or_a_group_choice_make_no_visit() {
		let g = guide(
			r#"{ "steps": [ { "goals": [] }, { "goals": [] }, { "only": { "classes": ["SHAMAN"] }, "goals": [] }, { "when": [ { "k": "group", "q": 541 } ], "goals": [] }, { "goals": [] } ] }"#,
		);
		let p = pts(&[Some(0.0), Some(1000.0), Some(0.0), Some(0.0), Some(1000.0)]);
		assert!(hubs(&g, &p, &[inn("Tarren Mill", 0.0, "H")]).is_empty(), "one visit for everyone");
	}

	#[test]
	fn the_lint_wants_the_bind_on_the_first_visit_or_a_hearthstone_line() {
		let g = |bind_at: usize| -> V {
			let steps: Vec<String> = (0..6)
				.map(|k| if k == bind_at { r#"{ "goals": [ { "t": "sethome", "location": "Tarren Mill" } ] }"#.to_string() } else { r#"{ "goals": [] }"#.to_string() })
				.collect();
			guide(&format!(r#"{{ "faction": "Horde", "steps": [ {} ] }}"#, steps.join(", ")))
		};
		let p = pts(&[Some(0.0), Some(20.0), Some(1000.0), Some(0.0), Some(1000.0), Some(0.0)]);
		let inns = [inn("Tarren Mill", 0.0, "H")];
		let first = |g: &V| hubs(g, &p, &inns)[0].visits[0].clone();
		let bound = |g: &V| binds_at(g, &inns[0].names).iter().any(|k| first(g).contains(k));
		assert!(bound(&g(1)), "bound on the first visit");
		assert!(!bound(&g(3)), "bound on the second visit only");
		assert!(says_why("guide x\n# Hearthstone: kept at Freewind Post for the next guide's flight\nstep A"));
		assert!(says_why("# Hearth: bound at Camp Taurajo on the first stop"));
		assert!(says_why("# Hearthstone (#4479): no bind at Nijel's Point."));
		assert!(!says_why("# Hearthstones and flight paths are the route's"), "a word, not the decision line");
		assert!(!says_why("  tip Hearth to Shadowprey: it is bound there"));
	}
}
