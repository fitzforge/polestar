//! The fix pass: the checkout's `data/places.json` and `data/guide-fixes.json` applied to the written
//! guides after every write, by anchor (a quest and its goal, never a line or a step number), so a fix
//! survives a re-cut, a re-seed or a new writer. Each record comes back with its state for this start.
//!
//! - **places**: where an objective is done, or where the arrow leads for a quest's giver or ender:
//!   `{ id, quest, objective: N | "giver" | "ender" | "complete", at: { map, x, y, frame: "era" | "live" } }`, or
//!   `path: { map, frame, points: [[x, y], ...] }` for a target that walks a road (written as a
//!   `loop` of `goto`s before the goal). The point goes on the goal line (`@x,y map M frame`), or on
//!   the `goto` right before it when the step leads the arrow there with one. An objective without a
//!   line of its own lands on the quest's bare `complete`; with `write: true` the objective gets its
//!   own goal line from the data (`kill`, `talk`, `interact` or `collect` with `quest Q.N`) before
//!   that `complete`, which goes once every objective has its line. `at` is optional then: the
//!   compiler places a written objective from the data. `label` sets the objective line's goal text.
//!   `"complete"` anchors on the quest's `complete` line itself, for a quest finished away from the
//!   line that claims its objective (Corrupted Sabers, #4095: the kitten is let go at the moonwell,
//!   `use … quest 4506.1`, and the saber is clicked beside Winna).
//! - **guide-fixes**: step content that is neither data nor route, at a goal's step:
//!   `{ id, at: { quest, goal: "accept" | "turnin" | "complete" | "objective", objective? }, tip }`
//!   A `collect` anchor names `quest` and `item` for a `goalNote` or `rows` on that item's collection line
//!   (`collect <item> … quest <quest>`; for a quest handed in straight from the bags, `turnin <quest>
//!   direct`, with no such line: the item's lines that name no quest, as the Scourgestones', #3917).
//!   The `tip` field sets the step's `tip`; `goalNote` replaces only the goal's inline note; `optional: true` marks
//!   only the goal optional, including its along copies (each change uses a separate record).
//!   `level: N` puts a `level N` gate right before the anchor goal (with `after: true`, right after
//!   it: the hand-ins at the anchor count towards the level; with `only`, a
//!   class or race list, the gate holds only those players: `level N only Priest`). `background` (on an objective,
//!   #1135) makes a slow, zone-wide collection a goal of the whole stay: listed on the way from the
//!   quest's accept to its hand-in, with a finish step before the hand-in (apply_background).
//!   `at: { guide, goal: "fly", fly }` anchors on a flight step instead (`fly "<fly>"` in the guide
//!   whose `guide` line is `guide`; #1676): a `when` there shows the flight only while it holds
//!   (`when onquest 1094,874`: the trip is for those quests).
//!   `at: { goal: "sethome", sethome, guide? }` anchors a `goalNote` on binds at that inn.
//!   `races` sets who a goal is for by race: the race part of each anchored goal line's own `only`
//!   list (`"all"`: every race, so the race part goes; `"Dwarf,Gnome"`: those races; classes stay). A
//!   line with no race in its own `only` keeps none: its step's `only` decides. `at: { quest, goal:
//!   "quest" }` anchors it on every goal line of the quest (the old per-race filters left on the
//!   Balloo letters, 637 and 683, and MacKreel's Moonshine, 647, which every Alliance race takes). It
//!   is applied here, again after the shared adopt re-gates the shared guides (shared::adopt) and last
//!   on every written guide ([`apply_races`]), so no later pass brings an old race list back.
//!   Three records move what a step holds, applied after the others (a tip or `when` set on a goal's
//!   step goes with it): `follows: { quest, goal, objective? }` puts the anchored goal line right
//!   after that goal's line in the guide (in-step order); `split: { title, tip? }` makes the anchored
//!   goal and the lines after it in its step a step of their own (a town stop split in walking
//!   order, or hand-ins cut off a later stop); `step: { after: { quest, goal, objective? }, guide?,
//!   copy?, way?, tip? }` moves the anchored goal's whole step, or a copy of it (`copy: true`), to
//!   right after `after`'s step in the guide `guide` names ([`apply_step`]). `way: { at: { map, x, y,
//!   frame? }, label?, title? }`, applied after those, moves the end of the walk right before the
//!   anchored goal's step (a travel-only step for the same players): off a town of the other faction,
//!   which the writer warns about (travel::hostile_town_ways), or to a camp's edge. `at.guide` narrows
//!   any record to the guide with that id.
//!
//! A record with `faction` ("Alliance" or "Horde") applies only to that faction's routes (a quest both
//! sides do whose fix holds for one). Every record carries `source` ({ kind, ref }), `issue` and `note`;
//! `forge data check-corrections`
//! checks them. States: `applied` (this write changed a line for it), `redundant` (the written guides
//! already say it: the seed carries the fix), `not for this start` (no line to anchor it on, and its
//! quest is not in the route), `stale` (the quest is in the route but the written guides have no line
//! to anchor it on) and
//! `conflicting` (two records disagree on one anchor, or a path would replace another goal’s loop).

use std::collections::{BTreeMap, HashSet};

use rustc_hash::FxHashSet;

use serde::Serialize;
use serde_json::Value;

use crate::guide::{has_keyword, loop_goal};
use crate::input::Data;
use crate::jsre::{is_step, split_comment, trim, trim_end};
use crate::re;

/// The records: the documents of data/places.json and data/guide-fixes.json (None: no file).
#[derive(Clone, Copy, Default)]
pub struct Records<'a> {
	pub places: Option<&'a Value>,
	pub guide_fixes: Option<&'a Value>,
}

/// One record and what the fix pass did with it.
#[derive(Clone, Debug, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct FixRow {
	/// `places` or `guide-fixes`.
	pub file: String,
	pub id: String,
	pub state: String,
	pub detail: String,
	pub issues: Vec<u32>,
	/// The lines it applies to, `<guide>:<line>` (1-based, in the written guide).
	pub lines: Vec<String>,
}

/// What a goal anchor names.
#[derive(Clone, Debug, PartialEq, Eq, Hash)]
enum Anchor {
	Collect(u32, u32),
	Giver(u32),
	Ender(u32),
	/// A bare `complete Q` (or `complete Q.N`).
	Complete(u32),
	Objective(u32, u32),
	/// Every goal line of the quest (a `races` record's `goal: "quest"`).
	Quest(u32),
	/// A `fly "<place>"` step (in the record's `at.guide` only).
	Fly(String),
	/// A hearthstone bind at the named inn.
	SetHome(String),
	/// The guide's header `levels` line (a `levels` record, in its `at.guide`).
	Levels,
}

impl Anchor {
	/// The anchor's quest (None: a flight step, a guide's header).
	fn quest(&self) -> Option<u32> {
		match *self {
			Anchor::Collect(q, _) | Anchor::Giver(q) | Anchor::Ender(q) | Anchor::Complete(q) | Anchor::Objective(q, _) | Anchor::Quest(q) => Some(q),
			Anchor::Fly(_) | Anchor::SetHome(_) | Anchor::Levels => None,
		}
	}
	fn describe(&self) -> String {
		match self {
			Anchor::Collect(q, item) => format!("collect {item} quest {q}"),
			Anchor::Giver(q) => format!("accept {q}"),
			Anchor::Ender(q) => format!("turnin {q}"),
			Anchor::Complete(q) => format!("complete {q}"),
			Anchor::Objective(q, n) => format!("objective {q}.{n}"),
			Anchor::Quest(q) => format!("quest {q}"),
			Anchor::Fly(p) => format!("fly \"{p}\""),
			Anchor::SetHome(p) => format!("sethome \"{p}\""),
			Anchor::Levels => "levels".into(),
		}
	}
}

fn issues_of(r: &Value) -> Vec<u32> {
	let mut v: Vec<u32> = r["issue"].as_u64().map(|n| n as u32).into_iter().collect();
	v.extend(r["issues"].as_array().into_iter().flatten().filter_map(|n| n.as_u64().map(|n| n as u32)));
	v
}

fn place_anchor(r: &Value) -> Option<Anchor> {
	let q = r["quest"].as_u64()? as u32;
	match &r["objective"] {
		Value::String(s) if s == "giver" => Some(Anchor::Giver(q)),
		Value::String(s) if s == "ender" => Some(Anchor::Ender(q)),
		Value::String(s) if s == "complete" => Some(Anchor::Complete(q)),
		Value::Number(n) => Some(Anchor::Objective(q, n.as_u64()? as u32)),
		_ => None,
	}
}

fn fix_anchor(r: &Value) -> Option<Anchor> {
	let at = &r["at"];
	if at["goal"].as_str() == Some("fly") {
		return at["fly"].as_str().filter(|p| !p.is_empty()).map(|p| Anchor::Fly(p.to_string()));
	}
	if at["goal"].as_str() == Some("sethome") {
		return at["sethome"].as_str().filter(|p| !p.is_empty()).map(|p| Anchor::SetHome(p.to_string()));
	}
	if at["goal"].as_str() == Some("levels") {
		return at["guide"].as_str().filter(|g| !g.is_empty()).map(|_| Anchor::Levels);
	}
	let q = at["quest"].as_u64()? as u32;
	match at["goal"].as_str()? {
		"collect" => Some(Anchor::Collect(q, at["item"].as_u64()? as u32)),
		"accept" => Some(Anchor::Giver(q)),
		"turnin" => Some(Anchor::Ender(q)),
		"complete" => Some(Anchor::Complete(q)),
		"objective" => Some(Anchor::Objective(q, at["objective"].as_u64()? as u32)),
		"quest" => Some(Anchor::Quest(q)),
		_ => None,
	}
}

/// Whether a guide's text is the record's `at.guide` (any guide when the record names none).
fn guide_is(text: &str, r: &Value) -> bool {
	match r["at"]["guide"].as_str() {
		Some(id) => text.lines().any(|l| l.trim_end().strip_prefix("guide ").is_some_and(|g| g.trim() == id)),
		None => true,
	}
}

/// The goal lines (0-based indices) of `lines` that `a` names.
fn anchor_lines(lines: &[String], a: &Anchor) -> Vec<usize> {
	let code = |l: &String| split_comment(l).0.to_string();
	let find = |f: &dyn Fn(&str) -> bool| -> Vec<usize> { lines.iter().enumerate().filter(|(_, l)| f(&code(l))).map(|(i, _)| i).collect() };
	match a {
		Anchor::Collect(q, item) => {
			let exact = find(&|c| re!(r"^\s+collect\s+(\d+)\b.*?\bquest\s+(\d+)(?:\.\d+)?(?:\s|$)").captures(c).is_some_and(|m| m[1] == item.to_string() && m[2] == q.to_string()));
			// A quest handed in straight from the bags (`turnin Q direct`, never in the log) has its items
			// gathered on lines that name no quest (the Scourgestones, #3917): in a guide with that hand-in
			// and no line naming the quest, the item's quest-less lines.
			let direct = !find(&|c| re!(r"^\s+turnin\s+(\d+)\b.*\bdirect\b").captures(c).is_some_and(|m| m[1] == q.to_string())).is_empty();
			if !exact.is_empty() || !direct {
				return exact;
			}
			find(&|c| re!(r"^\s+collect\s+(\d+)(?:\s|$)").captures(c).is_some_and(|m| m[1] == item.to_string()) && !re!(r"\bquest\s+\d").is_match(c))
		}
		Anchor::Giver(q) => find(&|c| re!(r"^\s+accept\s+(\d+)(?:\s|$)").captures(c).is_some_and(|m| m[1] == *q.to_string())),
		Anchor::Ender(q) => find(&|c| re!(r"^\s+turnin\s+(\d+)(?:\s|$)").captures(c).is_some_and(|m| m[1] == *q.to_string())),
		Anchor::Complete(q) => find(&|c| re!(r"^\s+complete\s+(\d+)(?:\.\d+)?(?:\s|$)").captures(c).is_some_and(|m| m[1] == *q.to_string())),
		Anchor::Fly(p) => find(&|c| re!(r#"^\s+fly\s+"([^"]*)""#).captures(c).is_some_and(|m| m[1] == **p)),
		Anchor::SetHome(p) => find(&|c| re!(r#"^\s+sethome\s+"([^"]*)"(?:\s|$)"#).captures(c).is_some_and(|m| m[1] == **p)),
		Anchor::Levels => lines.iter().take_while(|l| !is_step(l.as_str())).position(|l| l.starts_with("levels ")).into_iter().collect(),
		&Anchor::Quest(q) => find(&|c| crate::guide::is_goal(c) && crate::apply::quest_of(c) == Some(q)),
		&Anchor::Objective(q, n) => {
			let (qs, full) = (q.to_string(), format!("{q}.{n}"));
			// The objective's own goal lines; else the quest's bare `complete`; else, for the first
			// objective, the quest's goal lines without an objective number.
			let exact = find(&|c| {
				re!(r"^\s+(?:kill|collect|interact|use|talk|complete)\b.*?\bquest\s+(\d+\.\d+)(?:\s|$)").captures(c).is_some_and(|m| m[1] == *full)
					|| re!(r"^\s+complete\s+(\d+\.\d+)(?:\s|$)").captures(c).is_some_and(|m| m[1] == *full)
			});
			if !exact.is_empty() {
				return exact;
			}
			let bare = find(&|c| re!(r"^\s+complete\s+(\d+)(?:\s|$)").captures(c).is_some_and(|m| m[1] == *qs));
			if !bare.is_empty() || n != 1 {
				return bare;
			}
			find(&|c| re!(r"^\s+(?:kill|collect|interact|use)\b.*?\bquest\s+(\d+)(?:\s|$)").captures(c).is_some_and(|m| m[1] == *qs))
		}
	}
}

/// The step holding line `i`: (title line, one past its last line).
fn step_of(lines: &[String], i: usize) -> Option<(usize, usize)> {
	let start = (0..=i).rev().find(|&k| is_step(&lines[k]))?;
	let end = (i + 1..lines.len()).find(|&k| is_step(&lines[k]) || (!lines[k].is_empty() && !lines[k].starts_with(|c: char| c.is_whitespace()) && !lines[k].starts_with('#'))).unwrap_or(lines.len());
	Some((start, end))
}

/// The goal line right before `i` in its step, skipping blank and comment lines.
fn prev_goal(lines: &[String], step: (usize, usize), i: usize) -> Option<usize> {
	(step.0 + 1..i).rev().find(|&k| !trim(&lines[k]).is_empty() && !trim(&lines[k]).starts_with('#'))
}

/// `code` without its typed place (`@x,y[ z]`, `map M`, `era`/`live`), outside quoted text.
fn strip_place(code: &str) -> String {
	code.split('"')
		.enumerate()
		.map(|(i, seg)| {
			if i % 2 == 1 {
				return seg.to_string();
			}
			let s = re!(r"\s@\s*[\d.]+\s*,\s*[\d.]+(\s+[\d.]+)?").replace_all(seg, "");
			let s = re!(r"\s+map\s+\d+").replace_all(&s, "");
			re!(r"\s+(live|era)\b").replace_all(&s, "").into_owned()
		})
		.collect::<Vec<_>>()
		.join("\"")
}

fn num(x: f64) -> String {
	let s = format!("{x}");
	s.strip_suffix(".0").map(str::to_string).unwrap_or(s)
}

/// A place: its map, frame and point (None for a path).
struct At {
	map: u64,
	frame: String,
	x: f64,
	y: f64,
}

fn at_of(v: &Value) -> Option<At> {
	Some(At { map: v["map"].as_u64()?, frame: v["frame"].as_str().unwrap_or("era").to_string(), x: v["x"].as_f64()?, y: v["y"].as_f64()? })
}

/// The point typed on a line (`@x,y` on a goal, `x,y` after `goto`).
fn typed_point(line: &str) -> Option<(f64, f64)> {
	let code = split_comment(line).0;
	let m = re!(r"^\s+(?i:goto)\s+([\d.]+)\s*,\s*([\d.]+)").captures(code).or_else(|| re!(r"\s@\s*([\d.]+)\s*,\s*([\d.]+)").captures(code))?;
	Some((m[1].parse().ok()?, m[2].parse().ok()?))
}

fn close(a: (f64, f64), b: (f64, f64)) -> bool {
	(a.0 - b.0).abs() < 0.005 && (a.1 - b.1).abs() < 0.005
}

/// The map typed on a line's code (`map M`), outside quoted text.
fn typed_map(line: &str) -> Option<u64> {
	let code = split_comment(line).0;
	let outside: String = code.split('"').step_by(2).collect::<Vec<_>>().join(" ");
	re!(r"\smap\s+(\d+)\b").captures(&outside).and_then(|m| m[1].parse().ok())
}

/// The line with `at` as its typed place.
fn placed(line: &str, at: &At) -> String {
	let (code, rest) = split_comment(line);
	let suffix = format!(" map {} {}", at.map, at.frame);
	if let Some(m) = re!(r"^(\s+goto\s+)[\d.]+\s*,\s*[\d.]+(.*)$").captures(code) {
		// A goto keeps its label: `goto x,y map M frame "label"`.
		let tail = strip_place(&m[2]);
		return format!("{}{},{}{suffix}{}{rest}", &m[1], num(at.x), num(at.y), trim_end(&tail));
	}
	format!("{} @{},{}{suffix}{rest}", trim_end(&strip_place(code)), num(at.x), num(at.y))
}

/// `quest Q.N` on a goal line's code.
fn objective_line(line: &str, q: u32, n: u32) -> bool {
	let code = split_comment(line).0;
	let full = format!("{q}.{n}");
	re!(r"\bquest\s+(\d+\.\d+)(?:\s|$)").captures(code).is_some_and(|m| m[1] == *full) || re!(r"^\s+complete\s+(\d+\.\d+)(?:\s|$)").captures(code).is_some_and(|m| m[1] == *full)
}

/// A place with `write: true`: the objective's own goal line, from the data, before each bare
/// `complete` of the quest among `found`; the bare `complete` goes once every objective with a
/// target has its line in that step. -> (the lines the place now applies to, the changed lines).
fn write_objective(lines: &mut Vec<String>, found: &[usize], q: u32, n: u32, data: Option<&Data>) -> (Vec<usize>, Vec<usize>) {
	if found.iter().all(|&i| objective_line(&lines[i], q, n)) {
		return (found.to_vec(), Vec::new());
	}
	let Some(quest) = data.and_then(|d| d.quests.get(&q)) else { return (found.to_vec(), Vec::new()) };
	let verb = |k: Option<&str>| match k {
		Some("kill") => Some("kill"),
		Some("talk") => Some("talk"),
		Some("object") => Some("interact"),
		Some("item") => Some("collect"),
		_ => None,
	};
	let Some(o) = quest.objective(n as usize - 1) else { return (found.to_vec(), Vec::new()) };
	let (Some(v), Some(id)) = (verb(o.kind.as_deref()), o.id) else { return (found.to_vec(), Vec::new()) };
	let (mut now, mut changed) = (Vec::new(), Vec::new());
	for &i in found.iter().rev() {
		if objective_line(&lines[i], q, n) {
			now.push(i);
			continue;
		}
		let Some(step) = step_of(lines, i) else { continue };
		let ind = lines[i][..lines[i].len() - lines[i].trim_start().len()].to_string();
		// In the objectives' order: before the step's first line of a later objective of the quest
		// (Desperate Times' Ayessa before Elaadrin), else before the complete.
		let later = |l: &String| re!(r"\bquest\s+(\d+)\.(\d+)(?:\s|$)").captures(split_comment(l).0).is_some_and(|m| m[1] == *q.to_string() && m[2].parse::<u32>().is_ok_and(|k| k > n));
		let at = (step.0 + 1..i).find(|&j| later(&lines[j])).unwrap_or(i);
		lines.insert(at, format!("{ind}{v} {} quest {q}.{n}", id as u64));
		let complete = i + 1;
		let step = (step.0, step.1 + 1);
		// Every objective with a target has its own line in the step: the bare complete goes.
		let all = quest.objectives().enumerate().filter(|(_, o)| verb(o.kind.as_deref()).is_some() && o.id.is_some()).count() == quest.objectives().count()
			&& (1..=quest.objectives().count() as u32).all(|k| (step.0..step.1).any(|j| objective_line(&lines[j], q, k)));
		if all {
			lines.remove(complete);
		}
		now.push(at);
		changed.push(at);
	}
	(now, changed)
}

/// `line` (a goal line's code and comment) with `label` as its goal text: the quoted text replaced, or
/// put right after `quest Q.N`.
fn labelled(line: &str, label: &str) -> String {
	let (code, rest) = split_comment(line);
	let quoted = format!("\"{label}\"");
	let code = if code.contains('"') {
		re!(r#""[^"]*""#).replace(code, regex::NoExpand(&quoted)).into_owned()
	} else {
		re!(r"\bquest\s+\d+\.\d+").replace(code, |m: &regex::Captures| format!("{} {quoted}", &m[0])).into_owned()
	};
	format!("{code}{rest}")
}

/// Compare each point in its map and frame. None if a point's map is unknown.
fn same_loop(lines: &[String], step: (usize, usize), pts: &[(f64, f64)], map: u64, frame: &str, data: Option<&Data>) -> Option<bool> {
	let mut zone = None;
	let mut coords = "era".to_string();
	let mut points = pts.iter();
	let mut same = true;
	for (i, line) in lines[..step.1].iter().enumerate() {
		let tokens = forge_guide::lexer::lex_line(line).tokens;
		let Some(word) = tokens.first().filter(|t| !t.quoted).map(|t| t.text.to_ascii_lowercase()) else { continue };
		match word.as_str() {
			"zone" => {
				let text = format!("guide forge/loop\n{}", line.trim_start());
				let guide = forge_guide::parse::parse_guide(&text, "", &mut Default::default());
				let spec = guide.get("header").get("zone");
				zone = spec.get("map").as_num().map(|m| m as u64).or_else(|| {
					let name = spec.get("name");
					let name = name.as_str()?.to_lowercase();
					data?.zones.iter().find(|(_, z)| z.name.to_lowercase() == name).map(|(&m, _)| u64::from(m))
				});
			}
			"coords" => coords = tokens.get(1).map_or_else(String::new, |t| t.text.to_ascii_lowercase()),
			"goto" if i > step.0 => {
				let point_map = tokens.windows(2).find(|p| !p[0].quoted && p[0].text.eq_ignore_ascii_case("map")).and_then(|p| p[1].text.parse::<u64>().ok()).or(zone)?;
				let point_frame = tokens.iter().find(|t| !t.quoted && (t.text.eq_ignore_ascii_case("live") || t.text.eq_ignore_ascii_case("era"))).map_or(coords.as_str(), |t| &t.text);
				let point = points.next().zip(typed_point(line));
				same &= point_map == map && point_frame.eq_ignore_ascii_case(frame) && point.is_some_and(|(p, v)| close(*p, v));
			}
			_ => {}
		}
	}
	Some(same && points.next().is_none())
}

/// A roaming giver followed immediately by its own search work needs two steps:
/// search goals take the loop ahead of NPC goals. Keep the first step's tip and
/// copy the circuit verbatim, including its radii, for the following work.
fn split_giver_road(lines: &mut Vec<String>, step: (usize, usize), giver: usize, quest: u32) -> bool {
	let bare = |line: &str| line.trim().is_empty() || line.trim_start().starts_with('#');
	let circuit = |line: &str| has_keyword(line, "loop") || has_keyword(line, "goto");
	let before = &lines[step.0 + 1..giver];
	let after = &lines[giver + 1..step.1];
	if split_comment(&lines[giver]).0.trim() != format!("accept {quest}")
		|| !before.iter().all(|l| bare(l) || circuit(l) || has_keyword(l, "zone") || has_keyword(l, "tip"))
		|| !after.iter().filter(|l| !bare(l)).all(|l| loop_goal(l) == Some((crate::guide::LoopGoal::Search, true)) && crate::apply::quest_of(l) == Some(quest))
	{
		return false;
	}
	let mut next = vec![String::new(), lines[step.0].clone()];
	next.extend(before.iter().filter(|l| circuit(l) || has_keyword(l, "zone")).cloned());
	lines.splice(giver + 1..giver + 1, next);
	true
}

fn apply_place(lines: &mut Vec<String>, found: &[usize], r: &Value, data: Option<&Data>, conflicts: &mut Vec<String>) -> Vec<usize> {
	let mut changed = Vec::new();
	let mut found = found.to_vec();
	if r["write"] == true {
		if let (Some(q), Some(n)) = (r["quest"].as_u64(), r["objective"].as_u64()) {
			let (now, ch) = write_objective(lines, &found, q as u32, n as u32, data);
			found = now;
			changed = ch;
		}
	}
	if let (Some(label), Some(q), Some(n)) = (r["label"].as_str(), r["quest"].as_u64(), r["objective"].as_u64()) {
		for &i in &found {
			if !objective_line(&lines[i], q as u32, n as u32) {
				continue;
			}
			let new = labelled(&lines[i], label);
			if new != lines[i] {
				lines[i] = new;
				if !changed.contains(&i) {
					changed.push(i);
				}
			}
		}
	}
	if let Some(at) = at_of(&r["at"]) {
		for &i in found.iter().rev() {
			let step = step_of(lines, i);
			// The step leads the arrow with a goto right before the goal: that goto is the place.
			let target = match step.and_then(|s| prev_goal(lines, s, i)) {
				Some(p) if typed_point(&lines[i]).is_none() && re!(r"^\s+goto\s").is_match(&lines[p]) => p,
				_ => i,
			};
			// (Redundant only with the record's map typed too: the same numbers on the step's zone map
			// are another place, Narm Faulk's 78.32,58.09 read in Ironforge's Tinker Town, #303.)
			if typed_point(&lines[target]).is_some_and(|p| close(p, (at.x, at.y))) && typed_map(&lines[target]) == Some(at.map) {
				continue;
			}
			lines[target] = placed(&lines[target], &at);
			changed.push(target);
		}
	} else if let Some(path) = r["path"].as_object() {
		found.sort_unstable();
		let (map, frame) = (path.get("map").and_then(Value::as_u64).unwrap_or(0), path.get("frame").and_then(Value::as_str).unwrap_or("era"));
		let pts: Vec<(f64, f64)> = path.get("points").and_then(Value::as_array).into_iter().flatten().filter_map(|p| Some((p[0].as_f64()?, p[1].as_f64()?))).collect();
		let indent = |l: &str| l[..l.len() - l.trim_start().len()].to_string();
		let points = |ind: &str| pts.iter().map(|&(x, y)| format!("{ind}goto {},{} map {map} {frame}", num(x), num(y))).collect::<Vec<_>>();
		let unplace = |line: &str| {
			let (code, rest) = split_comment(line);
			format!("{}{rest}", trim_end(&strip_place(code)))
		};
		let mut handled = lines.len();
		for &i in found.iter().rev() {
			if i >= handled {
				continue;
			}
			let Some(step) = step_of(lines, i) else { continue };
			let body = step.0 + 1..step.1;
			let mut from = i;
			while from > body.start && has_keyword(&lines[from - 1], "goto") {
				from -= 1;
			}
			// The adjacent points already satisfy a path when no map comparison is possible.
			let adjacent_matches = || {
				let old = lines[from..i].iter().filter_map(|l| typed_point(l)).collect::<Vec<_>>();
				old.len() == pts.len() && old.iter().zip(&pts).all(|(a, b)| close(*a, *b)) && typed_point(&lines[i]).is_none()
			};
			let circuit = body.clone().find(|&k| has_keyword(&lines[k], "loop"));
			let restricted = |line: &str| forge_guide::lexer::lex_line(line).tokens.iter().any(|t| !t.quoted && (t.text.eq_ignore_ascii_case("only") || t.text.eq_ignore_ascii_case("optional")));
			if circuit.is_none() && adjacent_matches() && !lines[from..i].iter().any(|l| restricted(l)) && same_loop(lines, (from - 1, i), &pts, map, frame, data) == Some(true) {
				// Plain waypoints can already lead to the objective, including a non-search goal.
				continue;
			}
			let same = circuit.and_then(|_| same_loop(lines, step, &pts, map, frame, data));
			let targets = body.clone().filter_map(|k| loop_goal(&lines[k]).map(|(kind, uses)| (k, kind, uses))).collect::<Vec<_>>();
			let top = targets.iter().map(|&(_, kind, _)| kind).max();
			let takes_path = |line: &str| loop_goal(&unplace(line)).is_some_and(|(kind, uses)| Some(kind) == top && uses);
			if !takes_path(&lines[i]) {
				if same == Some(true) && circuit.is_some() && r["objective"] == "giver" && r["quest"].as_u64().is_some_and(|q| split_giver_road(lines, step, i, q as u32)) {
					changed.push(i);
				} else {
					conflicts.push(format!("the target cannot use the search path in {}", lines[step.0]));
				}
				continue;
			}
			if let Some(circuit) = circuit {
				if same.is_none() && adjacent_matches() {
					continue;
				}
				let unpin = |lines: &mut [String], k: usize| {
					let goal = unplace(&lines[k]);
					if loop_goal(&goal).is_some_and(|(kind, uses)| Some(kind) == top && uses) && goal != lines[k] {
						lines[k] = goal;
						true
					} else {
						false
					}
				};
				if same == Some(true) {
					if typed_point(&lines[i]).is_some() && unpin(lines, i) {
						changed.push(i);
					}
					continue;
				}
				handled = step.0;
				let gotos = body.filter(|&k| has_keyword(&lines[k], "goto")).collect::<Vec<_>>();
				if same.is_some() && targets.iter().any(|&(k, kind, uses)| uses && Some(kind) == top && !found.contains(&k)) {
					let first = gotos.first().map_or("", |&k| lines[k].trim());
					conflicts.push(format!("the path conflicts with the loop in {} starting at {first}", lines[step.0]));
					continue;
				}
				for &k in found.iter().filter(|&&k| k > step.0 && k < step.1) {
					unpin(lines, k);
				}
				let first = gotos.first().copied().unwrap_or(circuit + 1);
				let replacement = points(&indent(&lines[circuit]));
				for k in gotos.into_iter().rev() {
					lines.remove(k);
				}
				lines.splice(first..first, replacement);
				changed.push(first);
				continue;
			}
			// A new loop consumes every goto in the step. Only replace an adjacent
			// unrestricted run; other waypoints must keep their travel semantics.
			if body.filter(|&k| has_keyword(&lines[k], "goto")).any(|k| !(from..i).contains(&k) || restricted(&lines[k])) {
				conflicts.push(format!("the path would take a travel waypoint in {}", lines[step.0]));
				continue;
			}
			let ind = indent(&lines[i]);
			let mut block = vec![format!("{ind}loop")];
			block.extend(points(&ind));
			let goal = unplace(&lines[i]);
			let n = block.len();
			lines.splice(from..=i, block.into_iter().chain(std::iter::once(goal)));
			changed.push(from + n);
		}
	}
	changed
}

/// Whether the step `s` is an `along` step.
fn along_step(lines: &[String], s: (usize, usize)) -> bool {
	(s.0 + 1..s.1).any(|k| re!(r"^\s+along\b").is_match(&lines[k]))
}

fn apply_fix(lines: &mut Vec<String>, found: &[usize], r: &Value) -> Vec<usize> {
	let mut changed = Vec::new();
	// Goal modifiers and notes cover every copy, including one listed along the way; unlike a
	// step tip they must not change the other quests that happen to share this step.
	if r["optional"] == true || r["goalNote"].is_string() {
		for &i in found {
			let (code, rest) = split_comment(&lines[i]);
			let line = if let Some(note) = r["goalNote"].as_str() {
				format!("{} -- {note}", trim_end(code))
			} else {
				if code.split('"').step_by(2).any(|s| re!(r"(?:^|\s)optional(?:\s|$)").is_match(s)) {
					continue;
				}
				format!("{} optional{rest}", trim_end(code))
			};
			if lines[i] != line {
				lines[i] = line;
				changed.push(i);
			}
		}
		return changed;
	}
	// A tip or gate is for the goal's own step: an along step's copy of it (an `early` take) keeps its
	// own, unless the goal has no other line.
	let own: Vec<usize> = found.iter().copied().filter(|&i| !step_of(lines, i).is_some_and(|s| along_step(lines, s))).collect();
	let found = if own.is_empty() { found } else { &own[..] };
	for &i0 in found.iter().rev() {
		let mut i = i0;
		let Some(mut step) = step_of(lines, i) else { continue };
		let ind = lines[i][..lines[i].len() - lines[i].trim_start().len()].to_string();
		if let Some(tip) = r["tip"].as_str() {
			// (The fix's tip is the step's: it replaces the first, and the step's other tips go, a
			// stale second tip a merged step brought from v1, review S4.)
			let line = format!("{ind}tip {tip}");
			let tips: Vec<usize> = (step.0 + 1..step.1).filter(|&k| re!(r"^\s+tip\s").is_match(&lines[k])).collect();
			match tips.first() {
				Some(&k) => {
					let extra = &tips[1..];
					if lines[k] != line || !extra.is_empty() {
						// (Marked here, dropped at the end: the found lines' indices hold till then.)
						for &x in extra {
							lines[x] = GONE.to_string();
						}
						lines[k] = line;
						changed.push(k);
					}
				}
				None => {
					// After the title and the step's own `only`/`zone` lines.
					let mut k = step.0 + 1;
					while k < step.1 && re!(r"^\s+(only|zone)\s").is_match(&lines[k]) {
						k += 1;
					}
					lines.insert(k, line);
					changed.push(k);
					// (The anchor and the step's end move down with it: a level gate of the same record.)
					i += 1;
					step.1 += 1;
				}
			}
		}
		// (A `when`: the goal's step shows only from that level, after its title and `only`/`zone`.)
		if let Some(w) = r["when"].as_str() {
			let line = format!("{ind}when {w}");
			if !(step.0 + 1..step.1).any(|k| trim(&lines[k]) == trim(&line)) {
				let mut k = step.0 + 1;
				while k < step.1 && re!(r"^\s+(only|zone|when)\s").is_match(&lines[k]) {
					k += 1;
				}
				lines.insert(k, line);
				changed.push(k);
				i += 1;
				step.1 += 1;
			}
		}
		if let Some(lv) = r["level"].as_u64() {
			let gate = format!("{ind}level {lv}{}", r["only"].as_str().map_or(String::new(), |o| format!(" only {o}")));
			if r["after"] == true {
				// Right after the anchor goal (the hand-ins before it count towards the level).
				let next = (i + 1..step.1).find(|&k| !trim(&lines[k]).is_empty() && !trim(&lines[k]).starts_with('#'));
				if next.is_some_and(|n| trim(split_comment(&lines[n]).0) == trim(&gate)) {
					continue;
				}
				lines.insert(i + 1, gate);
				changed.push(i + 1);
				continue;
			}
			let prev = prev_goal(lines, step, i);
			if prev.is_some_and(|p| trim(split_comment(&lines[p]).0) == trim(&gate)) {
				continue;
			}
			lines.insert(i, gate);
			changed.push(i);
		}
	}
	lines.retain(|l| l != GONE);
	// (A `when` on an accept: the quest's later hand-ins hold only the players who took it.)
	if r["when"].is_string() && r["at"]["goal"] == "accept" {
		if let Some(q) = r["at"]["quest"].as_u64() {
			changed.extend(guard_hand_ins(lines, q));
		}
	}
	changed
}

/// A `when` on an accept leaves some players without the quest: its later hand-ins in this guide hold
/// only players who have it (`when onquest Q`), the way the writer's R3 holds an optional accept's
/// (#1705: Old Habits' hand-in beside Red Jack Flint's accept at Menethil held a player the
/// spellbook's `when` had passed). A step whose other lines are only `goto`s (not a ride everyone
/// takes) and `note`s gets the `when` itself; in one with other work, the quest's hand-ins move together
/// to a step of their own just before it, with the step's title, `only`/`zone` lines and tips. A
/// hand-in `optional` or `direct` (never in the log), or in a step with a `when` or `along`, is left
/// as it is. -> the changed lines.
fn guard_hand_ins(lines: &mut Vec<String>, q: u64) -> Vec<usize> {
	let mut changed = Vec::new();
	let number = |l: &str, verb: &str| -> Option<u64> {
		let code = split_comment(l).0;
		let mut w = code.split_whitespace();
		(w.next() == Some(verb)).then(|| w.next().and_then(|n| n.parse::<u64>().ok())).flatten()
	};
	let held = |l: &str| number(l, "turnin") == Some(q) && !split_comment(l).0.split('"').step_by(2).any(|s| re!(r"(?:^|\s)(?:optional|direct)(?:\s|$)").is_match(s));
	let Some(accept) = lines.iter().position(|l| number(l, "accept") == Some(q)) else { return changed };
	let mut i = accept + 1;
	while i < lines.len() {
		if !held(&lines[i]) {
			i += 1;
			continue;
		}
		let Some(step) = step_of(lines, i) else {
			i += 1;
			continue;
		};
		if step.0 <= accept || along_step(lines, step) || (step.0 + 1..step.1).any(|k| re!(r"^\s+when\s").is_match(&lines[k])) {
			i = step.1.max(i + 1);
			continue;
		}
		let hand: Vec<usize> = (i..step.1).filter(|&k| held(&lines[k])).collect();
		let ind = lines[i][..lines[i].len() - lines[i].trim_start().len()].to_string();
		let when = format!("{ind}when onquest {q}");
		let goal = |k: usize| !trim(&lines[k]).is_empty() && !trim(&lines[k]).starts_with('#') && !header_key(&lines[k]);
		let travel = |k: usize| re!(r"^\s+(goto|note)\s").is_match(&lines[k]) && !crate::engine::ride_goto(&lines[k]);
		let others = (step.0 + 1..step.1).any(|k| !hand.contains(&k) && goal(k) && !travel(k));
		if !others {
			let mut k = step.0 + 1;
			while k < step.1 && re!(r"^\s+(only|zone)\s").is_match(&lines[k]) {
				k += 1;
			}
			lines.insert(k, when);
			changed.push(k);
			i = step.1 + 1;
			continue;
		}
		let pick = |re: &regex::Regex| -> Vec<String> { (step.0 + 1..step.1).filter(|&k| re.is_match(&lines[k])).map(|k| lines[k].clone()).collect() };
		let head = pick(re!(r"^\s+(only|zone)\s"));
		let tips = pick(re!(r"^\s+(tip|image)\s"));
		changed.push(step.0 + 1 + head.len());
		let mut block = vec![lines[step.0].clone()];
		block.extend(head);
		block.push(when);
		block.extend(tips);
		let moved: Vec<String> = hand.iter().rev().map(|&k| lines.remove(k)).collect();
		block.extend(moved.into_iter().rev());
		block.push(String::new());
		let n = block.len();
		lines.splice(step.0..step.0, block);
		// (The step they left lost the hand-ins' lines and starts `n` lines later.)
		i = step.1 - hand.len() + n;
	}
	changed
}

/// An `early` guide fix (#798): right after the step holding `early.after` (its last line before the
/// anchor's step), an `along until <label>` step with the record's title, `when` and tip lists the
/// anchor step's lines for the quest (its accept and objectives, without their notes) on the way
/// there; the anchor's step gets `label q<quest>` when it has no label. -> the changed lines.
fn apply_early(lines: &mut Vec<String>, found: &[usize], r: &Value) -> Vec<usize> {
	let e = &r["early"];
	let (Some(q), Some(title)) = (r["at"]["quest"].as_u64(), e["title"].as_str()) else { return Vec::new() };
	let Some(from) = fix_anchor(&serde_json::json!({ "at": e["after"] })) else { return Vec::new() };
	// The quest's own step: its first accept outside an along step (the early step is one).
	let Some((i, step)) = found.iter().filter_map(|&i| step_of(lines, i).map(|s| (i, s))).find(|&(_, s)| !along_step(lines, s)) else { return Vec::new() };
	let Some(astep) = anchor_lines(lines, &from).into_iter().rev().find(|&k| k < step.0).and_then(|a| step_of(lines, a)) else { return Vec::new() };
	let ind = lines[i][..lines[i].len() - lines[i].trim_start().len()].to_string();
	let qs = q.to_string();
	let goals: Vec<String> = (step.0 + 1..step.1)
		.filter_map(|k| {
			let code = split_comment(&lines[k]).0.trim_end().to_string();
			let accept = re!(r"^\s+accept\s+(\d+)(?:\s|$)").captures(&code).is_some_and(|m| m[1] == *qs);
			let work = re!(r"^\s+(?:kill|collect|interact|use)\b.*?\bquest\s+(\d+)(?:\.\d+)?(?:\s|$)").captures(&code).is_some_and(|m| m[1] == *qs);
			(accept || work).then_some(code)
		})
		.collect();
	let label_line = (step.0 + 1..step.1).find(|&k| re!(r"^\s+label\s+\S").is_match(&lines[k]));
	let label = label_line.map_or_else(|| format!("q{q}"), |k| lines[k].trim()["label".len()..].trim().to_string());
	let mut block = vec![format!("step {title}"), format!("{ind}along until {label}")];
	block.extend(e["when"].as_str().map(|w| format!("{ind}when {w}")));
	block.extend(e["tip"].as_str().map(|t| format!("{ind}tip {t}")));
	block.extend(goals);
	let written = lines.windows(block.len()).any(|w| w.iter().zip(&block).all(|(a, b)| a.trim_end() == b));
	if written && label_line.is_some() {
		return Vec::new();
	}
	let mut changed = Vec::new();
	if label_line.is_none() {
		lines.insert(step.0 + 1, format!("{ind}label {label}"));
		changed.push(step.0 + 1);
	}
	if !written {
		// After the step's last line, before the blank and comment lines that close it.
		let mut at = astep.1;
		while at > astep.0 + 1 && (lines[at - 1].trim().is_empty() || lines[at - 1].trim_start().starts_with('#')) {
			at -= 1;
		}
		let n = block.len();
		lines.splice(at..at, std::iter::once(String::new()).chain(block));
		changed.extend(at + 1..at + 1 + n);
	}
	changed
}

/// How near (in map percent) a step's point must lie to a spawn of a background fix's `mobs` for the
/// step to get its `mention` tip.
const MENTION_NEAR: f64 = 2.0;

/// The step's header keys a tip goes after (fixes::apply_background's mention).
fn header_key(line: &str) -> bool {
	re!(r"^\s+(zone|only|when|label|along|background|tip|image|loop|skipto)\b").is_match(line)
}

/// A `background` guide fix (#1135): a zone-wide, slow collection, worked on the way instead of in a
/// step of its own. Between the quest's accept and the step that hands it in (in the same guide), the
/// objective's lines leave the work steps (a step left with no goal goes, unless it carries a label);
/// right after the accept's step an `along until <label>` step marked `background`, with the record's
/// title and tip, lists the objective until that hand-in step (labelled `q<quest>` when it has no
/// label); right before it a finish step with the finish's title and tip leads to its point for
/// whoever is still short (the engine passes it at once when the count is reached); and each step in
/// between with a point within MENTION_NEAR of a spawn of `mobs` on the finish's map gets the tip
/// `mention`. Points without a typed map count on the finish's map unless the step's `zone` names
/// another zone than the guide's. -> the changed lines.
fn apply_background(lines: &mut Vec<String>, r: &Value, data: Option<&Data>) -> Vec<usize> {
	let b = &r["background"];
	let (Some(q), Some(n), Some(title)) = (r["at"]["quest"].as_u64(), r["at"]["objective"].as_u64(), b["title"].as_str()) else { return Vec::new() };
	let (q, n) = (q as u32, n as u32);
	let f = &b["finish"];
	let (Some(ftitle), Some(map), Some(fx), Some(fy)) = (f["title"].as_str(), f["map"].as_u64(), f["x"].as_f64(), f["y"].as_f64()) else { return Vec::new() };
	let qs = q.to_string();
	let is_accept = |l: &String| re!(r"^\s+accept\s+(\d+)(?:\s|$)").captures(split_comment(l).0).is_some_and(|m| m[1] == *qs);
	let is_turnin = |l: &String| re!(r"^\s+turnin\s+(\d+)(?:\s|$)").captures(split_comment(l).0).is_some_and(|m| m[1] == *qs);
	// The step that hands the quest in (the first after its first accept outside an along step), and
	// the last accept's step before it (a race's own lead-in may take the quest earlier).
	let ends = |lines: &[String]| -> Option<((usize, usize), (usize, usize))> {
		let first = (0..lines.len()).filter(|&i| is_accept(&lines[i])).filter_map(|i| step_of(lines, i)).find(|&s| !along_step(lines, s))?;
		let t = (first.1..lines.len()).find(|&i| is_turnin(&lines[i])).and_then(|i| step_of(lines, i))?;
		let a = (first.0..t.0).rev().filter(|&i| is_accept(&lines[i])).filter_map(|i| step_of(lines, i)).find(|&s| !along_step(lines, s))?;
		Some((a, t))
	};
	if ends(lines.as_slice()).is_none() {
		return Vec::new();
	}
	let ind = "  ".to_string();
	// The objective's goal line, from the data (as places' `write`), else from a written line.
	let verb = |k: Option<&str>| match k {
		Some("kill") => Some("kill"),
		Some("object") => Some("interact"),
		Some("item") => Some("collect"),
		_ => None,
	};
	let from_data = data.and_then(|d| d.quests.get(&q)).and_then(|qd| qd.objective(n as usize - 1)).and_then(|o| Some(format!("{} {} quest {q}.{n}", verb(o.kind.as_deref())?, o.id? as u64)));
	let from_line = || lines.iter().find(|l| objective_line(l, q, n)).map(|l| trim(&strip_place(split_comment(l).0)).to_string());
	let Some(goal) = from_data.or_else(from_line) else { return Vec::new() };
	let finish_title = format!("step {ftitle}");
	let mut changed_any = false;
	// 1. The objective's lines leave the work steps between the accept and the hand-in (not the
	//    finish step's, nor along steps').
	let next_hit = |lines: &[String]| -> Option<usize> {
		let (a, t) = ends(lines)?;
		(a.1..t.0).find(|&i| objective_line(&lines[i], q, n) && step_of(lines, i).is_some_and(|s| !along_step(lines, s) && lines[s.0].trim_end() != finish_title))
	};
	while let Some(i) = next_hit(lines.as_slice()) {
		let s = step_of(lines, i).unwrap_or((i, i + 1));
		lines.remove(i);
		changed_any = true;
		let body = &lines[s.0 + 1..s.1 - 1];
		let has_goal = body.iter().any(|l| trim(l).split_whitespace().next().is_some_and(|w| forge_guide::parse::VERBS.contains(&w)));
		if !has_goal && !body.iter().any(|l| re!(r"^\s+label\s").is_match(l)) {
			// (Through its last line and the blank after it: a section comment that follows stays.)
			let end = s.1 - 1;
			let last = (s.0..end).rev().find(|&k| !lines[k].trim().is_empty() && !lines[k].trim_start().starts_with('#')).unwrap_or(s.0);
			let to = if last + 1 < end && lines[last + 1].trim().is_empty() { last + 2 } else { last + 1 };
			lines.drain(s.0..to);
		}
	}
	let Some((a, t)) = ends(lines.as_slice()) else { return Vec::new() };
	// 2. The hand-in step's label.
	let label_line = (t.0 + 1..t.1).find(|&k| re!(r"^\s+label\s+\S").is_match(&lines[k]));
	let label = label_line.map_or_else(|| format!("q{q}"), |k| lines[k].trim()["label".len()..].trim().to_string());
	if label_line.is_none() {
		lines.insert(t.0 + 1, format!("{ind}label {label}"));
		changed_any = true;
	}
	// 3. The background step after the accept's step.
	let mut block = vec![format!("step {title}"), format!("{ind}along until {label}"), format!("{ind}background")];
	block.extend(b["tip"].as_str().map(|t| format!("{ind}tip {t}")));
	block.push(format!("{ind}{goal}"));
	let has_block = |lines: &[String], block: &[String]| lines.windows(block.len()).any(|w| w.iter().zip(block).all(|(x, y)| x.trim_end() == y));
	if !has_block(lines.as_slice(), block.as_slice()) {
		let mut at = a.1;
		while at > a.0 + 1 && (lines[at - 1].trim().is_empty() || lines[at - 1].trim_start().starts_with('#')) {
			at -= 1;
		}
		lines.splice(at..at, std::iter::once(String::new()).chain(block));
		changed_any = true;
	}
	// 4. The finish step right before the hand-in step.
	let Some((_, t)) = ends(lines.as_slice()) else { return Vec::new() };
	let mut fblock = vec![finish_title.clone()];
	// (An item objective: the step applies only while the bags hold fewer than the count, so a player
	// who has them never sees it; the condition also keeps the engine's merges off it.)
	let item_count = data.and_then(|d| d.quests.get(&q)).and_then(|qd| qd.objective(n as usize - 1)).filter(|o| o.kind.as_deref() == Some("item")).and_then(|o| Some((o.id? as u64, o.count? as u64)));
	fblock.extend(item_count.map(|(id, c)| format!("{ind}when !has {id} x{c}")));
	fblock.extend(f["tip"].as_str().map(|t| format!("{ind}tip {t}")));
	fblock.push(format!("{ind}{goal} @{},{} map {map} era", num(fx), num(fy)));
	if !has_block(lines.as_slice(), fblock.as_slice()) {
		// Before the blank and comment lines that open the hand-in step.
		let mut at = t.0;
		while at > 0 && (lines[at - 1].trim().is_empty() || lines[at - 1].trim_start().starts_with('#')) {
			at -= 1;
		}
		lines.splice(at..at, std::iter::once(String::new()).chain(fblock));
		changed_any = true;
	}
	// 5. The steps in between whose points lie near the droppers get the mention.
	if let (Some(mention), Some(d)) = (b["mention"].as_str(), data) {
		let spawns: Vec<(f64, f64)> = b["mobs"]
			.as_array()
			.into_iter()
			.flatten()
			.filter_map(|m| d.npcs.get(&(m.as_u64()? as u32)))
			.filter_map(|e| e.spawns.get(&(map as u32)))
			.flat_map(|s| s.pts.iter().filter_map(|p| Some((p.first().copied().flatten()?, p.get(1).copied().flatten()?))))
			.collect();
		let header_zone = lines.iter().find_map(|l| l.strip_prefix("zone ").map(|z| z.trim().to_string()));
		let tip = format!("{ind}tip {mention}");
		let bg_title = format!("step {title}");
		let bg_start = (0..lines.len()).find(|&i| lines[i].trim_end() == bg_title);
		let fin_start = (0..lines.len()).rev().find(|&i| lines[i].trim_end() == finish_title);
		if let (Some(from), Some(to)) = (bg_start, fin_start) {
			let mut k = from + 1;
			let mut to = to;
			while k < to {
				if !is_step(&lines[k]) {
					k += 1;
					continue;
				}
				let Some(s) = step_of(lines, k) else { break };
				let other_zone = (s.0 + 1..s.1).any(|j| re!(r"^\s+zone\s").is_match(&lines[j]) && header_zone.as_deref().is_none_or(|z| trim(&lines[j])["zone".len()..].trim() != z));
				let near = (s.0 + 1..s.1).any(|j| {
					let Some(p) = typed_point(&lines[j]) else { return false };
					let on = match typed_map(&lines[j]) {
						Some(m) => m == map,
						None => !other_zone,
					};
					on && spawns.iter().any(|&(x, y)| (x - p.0).hypot(y - p.1) <= MENTION_NEAR)
				});
				if near && !along_step(lines, s) && !(s.0 + 1..s.1).any(|j| lines[j].trim_end() == tip) {
					let mut at = s.0 + 1;
					while at < s.1 && header_key(&lines[at]) {
						at += 1;
					}
					lines.insert(at, tip.clone());
					changed_any = true;
					to += 1;
				}
				k = s.1;
			}
		}
	}
	if !changed_any {
		return Vec::new();
	}
	// The lines the record now stands on: the background, finish and mention lines.
	let mention_tip = b["mention"].as_str().map(|m| format!("tip {m}"));
	(0..lines.len()).filter(|&i| objective_line(&lines[i], q, n) || mention_tip.as_deref() == Some(lines[i].trim())).collect()
}

/// A `races` record's races: None for `"all"` (every race), else the list. Not a `races` record:
/// None outside.
fn races_value(r: &Value) -> Option<Option<Vec<String>>> {
	let v = r["races"].as_str()?.trim();
	if v.eq_ignore_ascii_case("all") {
		return Some(None);
	}
	Some(Some(v.split(',').map(|x| x.trim().to_string()).filter(|x| !x.is_empty()).collect()))
}

/// Whether a name in an `only` list is a race's (Scourge is the Undead's file name).
fn is_race(name: &str) -> bool {
	crate::apply::ALL_RACES.iter().any(|r| r.eq_ignore_ascii_case(name)) || name.eq_ignore_ascii_case("Scourge")
}

/// A goal `line` with the race part of its own `only` list set to `races` (None: every race, so the
/// race part goes); its classes and factions stay, and a list left empty goes with its `only`. None
/// when the line's own `only` names no race: its step's `only` decides who sees it.
pub fn with_races(line: &str, races: Option<&[String]>) -> Option<String> {
	let (code, rest) = split_comment(line);
	let m = re!(r"^(.*?)\s+only\s+([!A-Za-z,]+)(\s+optional)?\s*$").captures(code)?;
	let names: Vec<&str> = m[2].split(',').map(str::trim).filter(|x| !x.is_empty()).collect();
	if !names.iter().any(|x| is_race(x)) {
		return None;
	}
	let list: Vec<String> = races.unwrap_or(&[]).iter().cloned().chain(names.iter().filter(|x| !is_race(x)).map(|x| x.to_string())).collect();
	let (head, optional) = (&m[1], m.get(3).map_or("", |x| x.as_str()));
	Some(if list.is_empty() { format!("{head}{optional}{rest}") } else { format!("{head} only {}{optional}{rest}", list.join(",")) })
}

/// A `races` record on the anchored lines `found`. -> the changed lines.
fn apply_races_fix(lines: &mut [String], found: &[usize], r: &Value) -> Vec<usize> {
	let Some(races) = races_value(r) else { return Vec::new() };
	let mut changed = Vec::new();
	for &i in found {
		let Some(new) = with_races(&lines[i], races.as_deref()) else { continue };
		if new != lines[i] {
			lines[i] = new;
			changed.push(i);
		}
	}
	changed
}

/// This side's `races` records on `text` (no state kept): run on the shared guides after the shared
/// adopt's re-gating (shared::tag_audiences writes each quest's lines with its accept's or its
/// starts' races, the old filter among them) and last on every written guide.
pub fn apply_races(text: &str, rec: &Records, faction: Option<&str>) -> String {
	let recs: Vec<&Value> = rec
		.guide_fixes
		.and_then(|d| d["fixes"].as_array())
		.into_iter()
		.flatten()
		.filter(|r| r.get("races").is_some() && guide_is(text, r))
		.filter(|r| !r["faction"].as_str().zip(faction).is_some_and(|(a, b)| !a.eq_ignore_ascii_case(b)))
		.collect();
	if recs.is_empty() {
		return text.to_string();
	}
	let mut lines: Vec<String> = text.split('\n').map(str::to_string).collect();
	let mut changed = false;
	for r in recs {
		let Some(a) = fix_anchor(r) else { continue };
		let found = anchor_lines(&lines, &a);
		changed |= !apply_races_fix(&mut lines, &found, r).is_empty();
	}
	if changed {
		lines.join("\n")
	} else {
		text.to_string()
	}
}

/// The step holding line `i` less the blank and comment lines after its last line: (title line, one
/// past its last line).
fn step_body(lines: &[String], i: usize) -> Option<(usize, usize)> {
	let (s, mut e) = step_of(lines, i)?;
	while e > s + 1 && (trim(&lines[e - 1]).is_empty() || trim(&lines[e - 1]).starts_with('#')) {
		e -= 1;
	}
	Some((s, e))
}

/// The goal lines of a step body.
fn goals_in(lines: &[String], (s, e): (usize, usize)) -> Vec<usize> {
	(s + 1..e).filter(|&k| crate::guide::is_goal(split_comment(&lines[k]).0)).collect()
}

/// A step's own `only` line (before its first goal), trimmed.
fn step_only_line(lines: &[String], (s, e): (usize, usize)) -> Option<String> {
	(s + 1..e).take_while(|&k| !crate::guide::is_goal(split_comment(&lines[k]).0)).find(|&k| re!(r"^\s+only\s").is_match(&lines[k])).map(|k| trim(&lines[k]).to_string())
}

/// Whether a step only travels: every goal a `goto`, `fly` or `hearth`, and one at least.
fn travel_only(lines: &[String], st: (usize, usize)) -> bool {
	let goals = goals_in(lines, st);
	!goals.is_empty() && goals.iter().all(|&k| re!(r"^\s+(goto|fly|hearth)\s").is_match(&lines[k]))
}

/// The travel-only steps right before the step `st` for the same players (its `only`): the walk to
/// it, first first.
fn ways_before(lines: &[String], st: (usize, usize)) -> Vec<(usize, usize)> {
	let only = step_only_line(lines, st);
	let mut out = Vec::new();
	let mut s = st.0;
	while let Some(prev) = (0..s).rev().find(|&k| !trim(&lines[k]).is_empty() && !trim(&lines[k]).starts_with('#')) {
		let Some(p) = step_body(lines, prev).filter(|p| p.1 == prev + 1 && travel_only(lines, *p) && step_only_line(lines, *p) == only) else { break };
		out.insert(0, p);
		s = p.0;
	}
	out
}

/// The travel-only step right before the step `st`, whoever it is for (a `way.keep`), or None.
fn walk_right_before(lines: &[String], st: (usize, usize)) -> Option<(usize, usize)> {
	let prev = (0..st.0).rev().find(|&k| !trim(&lines[k]).is_empty() && !trim(&lines[k]).starts_with('#'))?;
	step_body(lines, prev).filter(|p| p.1 == prev + 1 && travel_only(lines, *p))
}

/// A step's lines (`step` title first) with `tip` its one tip: in place of its tips, else after its
/// `only`, `zone` and `when` lines.
fn with_tip(mut step: Vec<String>, tip: &str) -> Vec<String> {
	let first_goal = (1..step.len()).find(|&k| crate::guide::is_goal(split_comment(&step[k]).0)).unwrap_or(step.len());
	let ind = step.get(first_goal).map_or("  ".to_string(), |l| l[..l.len() - l.trim_start().len()].to_string());
	let line = format!("{ind}tip {tip}");
	let tips: Vec<usize> = (1..first_goal).filter(|&k| re!(r"^\s+tip\s").is_match(&step[k])).collect();
	match tips.split_first() {
		Some((&k, rest)) => {
			step[k] = line;
			for &x in rest.iter().rev() {
				step.remove(x);
			}
		}
		None => {
			let mut k = 1;
			while k < first_goal && re!(r"^\s+(only|zone|when)\s").is_match(&step[k]) {
				k += 1;
			}
			step.insert(k, line);
		}
	}
	step
}

/// Drops the steps whose titles are at `titles` and that are left with no goal and no label, each
/// with the blank line before it.
fn drop_emptied(lines: &mut Vec<String>, titles: &[usize]) {
	let mut ts = titles.to_vec();
	ts.sort_unstable();
	ts.dedup();
	for &t in ts.iter().rev() {
		let Some((s, e)) = step_body(lines, t) else { continue };
		if goals_in(lines, (s, e)).is_empty() && !(s + 1..e).any(|k| re!(r"^\s+label\s").is_match(&lines[k])) {
			let from = if s > 0 && trim(&lines[s - 1]).is_empty() { s - 1 } else { s };
			lines.drain(from..e);
		}
	}
}

/// Lines with each run of blank lines cut to one.
fn one_blank(lines: Vec<String>) -> Vec<String> {
	let mut out: Vec<String> = Vec::with_capacity(lines.len());
	for l in lines {
		if trim(&l).is_empty() && out.last().is_some_and(|p| trim(p).is_empty()) {
			continue;
		}
		out.push(l);
	}
	out
}

/// A goal anchor `{ quest, goal, objective? }` (a `follows` or `step.after`).
fn goal_anchor(v: &Value) -> Option<Anchor> {
	fix_anchor(&serde_json::json!({ "at": v }))
}

/// A `follows` record: each anchored line goes right after the first line of the `follows` goal in
/// the guide, in their order (in-step goal order: Commander Althea's optional hand-in after Sirra Von'Indi's
/// chain, not between it); a step a line leaves with no goal goes. -> the changed lines.
fn apply_follows(lines: &mut Vec<String>, found: &[usize], r: &Value) -> Vec<usize> {
	let Some(t) = goal_anchor(&r["follows"]).and_then(|a| anchor_lines(lines, &a).first().copied()) else { return Vec::new() };
	let moving: Vec<usize> = found.iter().copied().filter(|&i| i != t).collect();
	if moving.is_empty() || moving.iter().enumerate().all(|(n, &i)| i == t + 1 + n) {
		return Vec::new();
	}
	let target_step = step_body(lines, t).map(|s| s.0);
	let left: FxHashSet<usize> = moving.iter().filter_map(|&i| step_body(lines, i).map(|s| s.0)).filter(|&s| Some(s) != target_step).collect();
	let (mut out, mut titles, mut at) = (Vec::with_capacity(lines.len()), Vec::new(), Vec::new());
	for (k, l) in lines.iter().enumerate() {
		if moving.contains(&k) {
			continue;
		}
		if left.contains(&k) {
			titles.push(out.len());
		}
		out.push(l.clone());
		if k == t {
			for &i in &moving {
				at.push(out.len());
				out.push(lines[i].clone());
			}
		}
	}
	*lines = out;
	drop_emptied(lines, &titles);
	at
}

/// A `split` record: in each step holding an anchored line (its first), that line and the lines after
/// it become a step of their own right after it, titled `split.title` with `split.tip`, repeating the
/// step's `only` and `when` lines and the `zone` it is read in there (the pieces of a split step
/// repeat them). An anchored line that already opens its step gets the title and tip. -> the changed
/// lines.
fn apply_split(lines: &mut Vec<String>, found: &[usize], r: &Value) -> Vec<usize> {
	let sp = &r["split"];
	let Some(title) = sp["title"].as_str() else { return Vec::new() };
	let tip = sp["tip"].as_str();
	let mut seen: FxHashSet<usize> = FxHashSet::default();
	let firsts: Vec<usize> = found.iter().copied().filter(|&i| step_body(lines, i).is_some_and(|s| seen.insert(s.0))).collect();
	let mut changed = Vec::new();
	// (From the last, so the lines before keep their places.)
	for &i in firsts.iter().rev() {
		let Some((s, e)) = step_body(lines, i) else { continue };
		let first_goal = goals_in(lines, (s, e)).first().copied();
		if first_goal == Some(i) {
			let mut step: Vec<String> = lines[s..e].to_vec();
			step[0] = format!("step {title}");
			if let Some(t) = tip {
				step = with_tip(step, t);
			}
			if step[..] != lines[s..e] {
				lines.splice(s..e, step);
				changed.push(s);
			}
			continue;
		}
		let mut piece = vec![format!("step {title}")];
		piece.extend((s + 1..i).filter(|&k| first_goal.is_none_or(|g| k < g) && re!(r"^\s+(only|when)\s").is_match(&lines[k])).map(|k| lines[k].clone()));
		piece.extend((s + 1..i).rev().find(|&k| re!(r"^\s+zone\s").is_match(&lines[k])).map(|k| lines[k].clone()));
		piece.extend(lines[i..e].iter().cloned());
		if let Some(t) = tip {
			piece = with_tip(piece, t);
		}
		lines.splice(i..e, std::iter::once(String::new()).chain(piece));
		changed.push(i + 1);
	}
	changed
}

/// A `step` record: the anchored goal's whole step goes right after the step of `step.after`'s goal
/// in the guide `step.guide` (its id; with none, the step's own guide), with `step.tip` its tip; with
/// `copy: true` a copy goes and the step stays (a Paladin's class step on an earlier walk that passes
/// the same NPC, the later one kept for whoever still carries the quest). The source is the first
/// anchored step, in the guide `at.guide` when the record names one; a copy is not taken from the
/// guide it goes to. The travel-only steps right before it for the same players (the walk to it) go
/// with it with `way: true`; else they go when it moves (they led to where it was). Where the step
/// already follows `after`'s step (past such walks), only its tip is set. -> (found, changed, guide
/// here).
fn apply_step(tree: &mut BTreeMap<String, String>, files: &[String], r: &Value, anchor: &Anchor) -> (bool, bool, bool) {
	let sp = &r["step"];
	let Some(after) = goal_anchor(&sp["after"]) else { return (false, false, false) };
	let (copy, way, tip) = (sp["copy"] == true, sp["way"] == true, sp["tip"].as_str());
	let split = |f: &String| -> Vec<String> { tree[f].split('\n').map(str::to_string).collect() };
	let has_id = |f: &String, id: &str| tree.get(f).is_some_and(|t| t.lines().any(|l| l.trim_end().strip_prefix("guide ").is_some_and(|g| g.trim() == id)));
	let target_of = |src: &String| sp["guide"].as_str().map_or(Some(src.clone()), |id| files.iter().find(|f| has_id(f, id)).cloned());
	let mut guide_here = false;
	let mut candidates: Vec<(String, usize)> = Vec::new();
	for f in files {
		let Some(text) = tree.get(f) else { continue };
		if !guide_is(text, r) {
			continue;
		}
		guide_here = true;
		if let Some(&i) = anchor_lines(&split(f), anchor).first() {
			candidates.push((f.clone(), i));
		}
	}
	let pick = candidates.iter().find(|(f, _)| !copy || target_of(f).as_ref() != Some(f)).or(candidates.first()).cloned();
	let Some((sf, si)) = pick else { return (false, false, guide_here) };
	let Some(tf) = target_of(&sf) else { return (false, false, guide_here) };
	let mut sl = split(&sf);
	let mut tl = split(&tf);
	let Some(src) = step_body(&sl, si) else { return (false, false, guide_here) };
	let only = step_only_line(&sl, src);
	// (`after` in the step that would move is no place for it.)
	let afters = anchor_lines(&tl, &after);
	if afters.is_empty() || (sf == tf && !copy && afters.iter().all(|&a| (src.0..src.1).contains(&a))) {
		return (false, false, guide_here);
	}
	// Already there: the step after `after`'s step, past walks for the same players, holds the anchor.
	let there = |lines: &[String]| -> Option<(usize, usize)> {
		let a = *anchor_lines(lines, &after).first()?;
		let mut k = step_body(lines, a)?.1;
		loop {
			let st = step_body(lines, (k..lines.len()).find(|&j| is_step(&lines[j]))?)?;
			if !anchor_lines(&lines[st.0..st.1], anchor).is_empty() {
				return Some(st);
			}
			if !(travel_only(lines, st) && step_only_line(lines, st) == only) {
				return None;
			}
			k = st.1;
		}
	};
	if let Some(st) = there(&tl) {
		let Some(t) = tip else { return (true, false, true) };
		let step = with_tip(tl[st.0..st.1].to_vec(), t);
		if step[..] == tl[st.0..st.1] {
			return (true, false, true);
		}
		tl.splice(st.0..st.1, step);
		tree.insert(tf, tl.join("\n"));
		return (true, true, true);
	}
	let ways = ways_before(&sl, src);
	let mut block: Vec<String> = Vec::new();
	if way {
		for &(a, b) in &ways {
			block.push(String::new());
			block.extend(sl[a..b].iter().cloned());
		}
	}
	block.push(String::new());
	let body = sl[src.0..src.1].to_vec();
	block.extend(match tip {
		Some(t) => with_tip(body, t),
		None => body,
	});
	if !copy {
		let from = ways.first().map_or(src.0, |w| w.0);
		sl.drain(from..src.1);
		if sf == tf {
			tl = sl.clone();
		} else {
			tree.insert(sf, one_blank(sl).join("\n"));
		}
	}
	let Some(a) = anchor_lines(&tl, &after).first().copied() else { return (false, false, guide_here) };
	let Some(at) = step_body(&tl, a).map(|s| s.1) else { return (false, false, guide_here) };
	tl.splice(at..at, block);
	tree.insert(tf, one_blank(tl).join("\n"));
	(true, true, true)
}

/// A `way` record: the travel-only step right before the anchored goal's step (the walk to it, for the
/// same players) ends at `way.at` (its last `goto` takes the point, with `way.label`), with `way.title`
/// as its title: a walk kept out of a town of the other faction (from Tarren Mill to Sorrow Hill, not
/// into the Alliance's Chillwind Camp), or stopped at a camp's edge (the Dalaran crater's eastern rim,
/// not Ricter's spawn among linked guards). With `way.when` (a condition, or a list) every travel-only
/// step of that walk gets the conditions, after its `only` and `when` lines: a class's walk to a class
/// quest taken in an earlier guide, made only by whoever carries it (`onquest 94774`, Laurena in
/// Stormwind's cathedral). With `way.keep` ({ kind, reason }) the travel-only step right before the goal's
/// step, whoever it is for, stays a step of its own: a `keep <kind> <reason>` line after its `only` and
/// `when` lines (#4467: the compiler makes every other leveling step of places only a hidden via; a
/// door the walking maps can't see, an NPC's teleport, a spot to pull to stay steps).
/// -> the changed lines.
fn apply_way(lines: &mut Vec<String>, found: &[usize], r: &Value) -> Vec<usize> {
	let w = &r["way"];
	let at = at_of(&w["at"]);
	let when: Vec<&str> = match &w["when"] {
		Value::Array(a) => a.iter().filter_map(Value::as_str).collect(),
		v => v.as_str().into_iter().collect(),
	};
	let keep = w["keep"]["kind"].as_str().zip(w["keep"]["reason"].as_str());
	let mut seen: FxHashSet<usize> = FxHashSet::default();
	// (From the last step, so a `when` put in leaves the steps before where they are.)
	let mut steps: Vec<(usize, usize)> = found.iter().filter_map(|&i| step_body(lines, i)).filter(|st| seen.insert(st.0)).collect();
	steps.sort_unstable_by(|a, b| b.cmp(a));
	let mut changed = Vec::new();
	for mut st in steps {
		if let Some((kind, reason)) = keep {
			if let Some((s, e)) = walk_right_before(lines, st).filter(|&(s, e)| !(s + 1..e).any(|k| re!(r"^\s+keep\s").is_match(&lines[k]))) {
				let ind = goals_in(lines, (s, e)).first().map_or("  ".to_string(), |&k| lines[k][..lines[k].len() - lines[k].trim_start().len()].to_string());
				let mut k = s + 1;
				while k < e && re!(r"^\s+(only|when)\s").is_match(&lines[k]) {
					k += 1;
				}
				lines.insert(k, format!("{ind}keep {kind} {reason}"));
				changed.push(k);
				st = (st.0 + 1, st.1 + 1);
			}
		}
		let walks = ways_before(lines, st);
		if let (Some(at), Some(&walk)) = (&at, walks.last()) {
			if let Some(g) = (walk.0 + 1..walk.1).rev().find(|&k| re!(r"^\s+goto\s").is_match(&lines[k])) {
				let mut line = lines[g].clone();
				if !(typed_point(&line).is_some_and(|p| close(p, (at.x, at.y))) && typed_map(&line) == Some(at.map)) {
					line = placed(&line, at);
				}
				if let Some(label) = w["label"].as_str() {
					let (code, rest) = split_comment(&line);
					line = if code.contains('"') { labelled(&line, label) } else { format!("{} \"{label}\"{rest}", trim_end(code)) };
				}
				if line != lines[g] {
					lines[g] = line;
					changed.push(g);
				}
				if let Some(title) = w["title"].as_str().map(|t| format!("step {t}")).filter(|t| *t != lines[walk.0]) {
					lines[walk.0] = title;
					changed.push(walk.0);
				}
			}
		}
		for &(s, e) in walks.iter().rev() {
			let ind = goals_in(lines, (s, e)).first().map_or("  ".to_string(), |&k| lines[k][..lines[k].len() - lines[k].trim_start().len()].to_string());
			let mut e = e;
			for cond in &when {
				let line = format!("{ind}when {cond}");
				if (s + 1..e).any(|k| trim(&lines[k]) == trim(&line)) {
					continue;
				}
				let mut k = s + 1;
				while k < e && re!(r"^\s+(only|when)\s").is_match(&lines[k]) {
					k += 1;
				}
				lines.insert(k, line);
				changed.push(k);
				e += 1;
			}
		}
	}
	changed
}

/// A `levels` record: the guide's header `levels A-B` reads `A-<levels.top>` when that top is above B:
/// the level players are at when they leave the guide, above where the route ends it (the guide window
/// calls a guide outgrown at its top + 3 and offers another). -> the changed lines.
fn apply_levels(lines: &mut [String], found: &[usize], r: &Value) -> Vec<usize> {
	let Some(top) = r["levels"]["top"].as_u64() else { return Vec::new() };
	let mut changed = Vec::new();
	for &i in found {
		let Some((lo, hi)) = re!(r"^levels\s+(\d+)\s*-\s*(\d+)\s*$").captures(&lines[i]).and_then(|m| Some((m[1].parse::<u64>().ok()?, m[2].parse::<u64>().ok()?))) else { continue };
		if top > hi {
			lines[i] = format!("levels {lo}-{top}");
			changed.push(i);
		}
	}
	changed
}

/// A `rows` record: its goal lines right before (`before`) and right after (`after`) the anchored goal line,
/// in the anchor's own step (an along step's copy keeps its lines unless the goal has no other), at the
/// anchor's indent; a line the step already holds (its code, the note aside) is not added again. The
/// action a tip used to describe as a goal of its own: Tanaris Field Sampling's untested samples looted
/// and used before each sample count. -> the changed lines.
fn apply_rows(lines: &mut Vec<String>, found: &[usize], r: &Value) -> Vec<usize> {
	let list = |k: &str| -> Vec<String> { r["rows"][k].as_array().into_iter().flatten().filter_map(|v| v.as_str()).map(|s| trim(s).to_string()).filter(|s| !s.is_empty()).collect() };
	let (before, after) = (list("before"), list("after"));
	let own: Vec<usize> = found.iter().copied().filter(|&i| !step_of(lines, i).is_some_and(|s| along_step(lines, s))).collect();
	let found = if own.is_empty() { found.to_vec() } else { own };
	let mut changed = Vec::new();
	for &i in found.iter().rev() {
		let Some(step) = step_of(lines, i) else { continue };
		let ind = lines[i][..lines[i].len() - lines[i].trim_start().len()].to_string();
		let held: Vec<String> = (step.0 + 1..step.1).map(|k| trim(split_comment(&lines[k]).0).to_string()).collect();
		let new = |rows: &[String]| -> Vec<String> { rows.iter().filter(|l| !held.iter().any(|h| *h == trim(split_comment(l).0))).map(|l| format!("{ind}{l}")).collect() };
		let (b, a) = (new(&before), new(&after));
		let (nb, na) = (b.len(), a.len());
		for (k, l) in a.into_iter().enumerate() {
			lines.insert(i + 1 + k, l);
		}
		for (k, l) in b.into_iter().enumerate() {
			lines.insert(i + k, l);
		}
		changed.extend(i..i + nb);
		changed.extend(i + nb + 1..i + nb + 1 + na);
	}
	changed
}

/// A line apply_fix drops once every found line is done.
const GONE: &str = "\u{0}";

/// The objectives (quest, objective number) guide-fixes.json never lets the engine list on the way
/// (`along: false`), for this start's side.
pub fn no_along(rec: &Records, faction: Option<&str>) -> rustc_hash::FxHashSet<(u32, u32)> {
	rec.guide_fixes
		.and_then(|d| d["fixes"].as_array())
		.into_iter()
		.flatten()
		.filter(|r| r["along"] == serde_json::Value::Bool(false))
		.filter(|r| !r["faction"].as_str().zip(faction).is_some_and(|(a, b)| !a.eq_ignore_ascii_case(b)))
		.filter_map(|r| Some((r["at"]["quest"].as_u64()? as u32, r["at"]["objective"].as_u64()? as u32)))
		.collect()
}

/// Objective lines follow the data's objectives (#859): the game's own objective list makes the
/// data's talk credits `talk` objectives and drops those the game does not count (forge-data
/// recordings::game_objectives), and a guide line written before says otherwise. A `kill <npc>
/// quest Q.N` whose objective N is a `talk` on that NPC becomes `talk <npc> quest Q.N` (a `"Talk to
/// …"` text it carried goes: a talk reads so itself; any other text stays); a `kill` or `talk` line
/// of an objective past the quest's last, on an NPC none of its objectives has, goes, and so does a
/// step it leaves without a goal (one with a `label` stays: another step may name it). -> whether a
/// line changed.
fn follow_objectives(lines: &mut Vec<String>, data: &Data) -> bool {
	let mut changed = false;
	let mut i = 0;
	while i < lines.len() {
		let (code, rest) = split_comment(&lines[i]);
		let Some(m) = re!(r"^(\s+)(kill|talk)\s+(\d+)\b").captures(code) else {
			i += 1;
			continue;
		};
		let Some(qm) = re!(r"\bquest\s+(\d+)\.(\d+)(?:\s|$)").captures(code) else {
			i += 1;
			continue;
		};
		let (verb, npc) = (m[2].to_string(), m[3].parse::<f64>().unwrap_or(f64::NAN));
		let (Ok(q), Ok(n)) = (qm[1].parse::<u32>(), qm[2].parse::<usize>()) else {
			i += 1;
			continue;
		};
		let Some(quest) = data.quests.get(&q) else {
			i += 1;
			continue;
		};
		let count = quest.objectives().count();
		if count > 0 && n > count && !quest.objectives().any(|o| o.id == Some(npc)) {
			let step = step_of(lines, i);
			lines.remove(i);
			changed = true;
			if let Some((start, end)) = step.map(|(s, e)| (s, e - 1)) {
				let body = &lines[start + 1..end];
				let goal = |l: &String| trim(l).split_whitespace().next().is_some_and(|w| forge_guide::parse::VERBS.contains(&w));
				if !body.iter().any(goal) && !body.iter().any(|l| re!(r"^\s+label\s").is_match(l)) {
					lines.drain(start..end);
					i = start;
				}
			}
			continue;
		}
		let want = match quest.objective(n.wrapping_sub(1)) {
			Some(o) if o.id == Some(npc) && o.kind.as_deref() == Some("talk") => "talk",
			_ => verb.as_str(),
		};
		if want != verb {
			let mut code = format!("{}{want}{}", &m[1], &code[m[2].len() + m[1].len()..]);
			if want == "talk" {
				code = re!(r#"\s+"Talk to [^"]*""#).replace(&code, "").into_owned();
			}
			lines[i] = format!("{code}{rest}");
			changed = true;
		}
		i += 1;
	}
	changed
}

/// Applies the records to `files` of `tree` (the guides the route was written into); `quests`: the
/// route's quests (a record for another quest is not for this start).
pub fn apply(tree: &mut BTreeMap<String, String>, files: &[String], quests: &HashSet<u32>, faction: Option<&str>, rec: Records, data: Option<&Data>) -> Vec<FixRow> {
	struct Rec<'a> {
		file: &'static str,
		r: &'a Value,
		anchor: Option<Anchor>,
		/// What a conflict compares: the same kind of change on the same anchor.
		slot: String,
		want: String,
	}
	if let Some(d) = data {
		for f in files {
			let Some(text) = tree.get(f) else { continue };
			let mut lines: Vec<String> = text.split('\n').map(str::to_string).collect();
			if follow_objectives(&mut lines, d) {
				tree.insert(f.clone(), lines.join("\n"));
			}
		}
	}
	let mut recs: Vec<Rec> = Vec::new();
	for r in rec.places.and_then(|d| d["places"].as_array()).into_iter().flatten() {
		let anchor = place_anchor(r);
		recs.push(Rec { file: "places", r, slot: format!("{anchor:?}"), want: format!("{}{}{}{}", r["at"], r["path"], r["write"], r["label"]), anchor });
	}
	for r in rec.guide_fixes.and_then(|d| d["fixes"].as_array()).into_iter().flatten() {
		let anchor = fix_anchor(r);
		let kind = if r.get("background").is_some() {
			"background"
		} else if r.get("early").is_some() {
			"early"
		} else if r.get("tip").is_some() {
			"tip"
		} else if r.get("along").is_some() {
			"along"
		} else if r.get("when").is_some() {
			"when"
		} else if r.get("optional").is_some() {
			"optional"
		} else if r.get("goalNote").is_some() {
			"goalNote"
		} else if r.get("races").is_some() {
			"races"
		} else if r.get("follows").is_some() {
			"follows"
		} else if r.get("split").is_some() {
			"split"
		} else if r.get("step").is_some() {
			"step"
		} else if r.get("way").is_some() {
			"way"
		} else if r.get("levels").is_some() {
			"levels"
		} else if r.get("rows").is_some() {
			"rows"
		} else {
			"level"
		};
		// (A step copied into two guides is two places.)
		let to = r["step"]["guide"].as_str().map_or(String::new(), |g| format!(" to {g}"));
		recs.push(Rec {
			file: "guide-fixes",
			r,
			slot: format!("{anchor:?} {kind}{}{to}", r["at"]["guide"].as_str().map_or(String::new(), |g| format!(" in {g}"))),
			want: format!(
				"{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}",
				r["tip"],
				r["level"],
				r["only"],
				r["along"],
				r["early"],
				r["when"],
				r["background"],
				r["optional"],
				r["goalNote"],
				r["races"],
				r["follows"],
				r["split"],
				r["step"],
				r["way"],
				r["levels"],
				r["rows"]
			),
			anchor,
		});
	}
	// Records that move goals or steps after the others, so a tip or `when` set on a goal's step goes
	// with it (a copied class step keeps its `when`); a step's walk once the steps stand where they go;
	// background records last: their mention tips join the tips the other records set (a tip record
	// replaces every tip of its step).
	recs.sort_by_key(|x| {
		if x.r.get("background").is_some() {
			3
		} else if x.r.get("way").is_some() {
			2
		} else if ["follows", "split", "step"].iter().any(|k| x.r.get(*k).is_some()) {
			1
		} else {
			0
		}
	});
	let mut rows = Vec::new();
	for (k, x) in recs.iter().enumerate() {
		let id = x.r["id"].as_str().unwrap_or("").to_string();
		let mut row = FixRow { file: x.file.into(), id, state: String::new(), detail: String::new(), issues: issues_of(x.r), lines: Vec::new() };
		let Some(anchor) = &x.anchor else {
			row.state = "stale".into();
			row.detail = "no anchor (check-corrections names the error)".into();
			rows.push(row);
			continue;
		};
		let other_side = |r: &Value| r["faction"].as_str().zip(faction).is_some_and(|(a, b)| !a.eq_ignore_ascii_case(b));
		if other_side(x.r) {
			row.state = "not for this start".into();
			row.detail = format!("for the {} only", x.r["faction"].as_str().unwrap_or(""));
			rows.push(row);
			continue;
		}
		if let Some(o) = recs.iter().enumerate().find(|(j, y)| *j != k && y.file == x.file && y.slot == x.slot && y.want != x.want && !other_side(y.r)) {
			row.state = "conflicting".into();
			row.detail = format!("{} also sets {}: neither is applied", o.1.r["id"].as_str().unwrap_or("?"), anchor.describe());
			rows.push(row);
			continue;
		}
		let (mut found_any, mut changed_any, mut guide_here) = (false, false, false);
		let mut conflicts = Vec::new();
		if x.r.get("step").is_some() {
			// (Across guides: its source in one, its place in another.)
			(found_any, changed_any, guide_here) = apply_step(tree, files, x.r, anchor);
		}
		for f in files.iter().filter(|_| x.r.get("step").is_none()) {
			let Some(text) = tree.get(f) else { continue };
			if !guide_is(text, x.r) {
				continue;
			}
			guide_here = true;
			let mut lines: Vec<String> = text.split('\n').map(str::to_string).collect();
			let mut found = anchor_lines(&lines, anchor);
			// (A `follows` needs its goal in the same guide; a `way`, a walk right before the goal's step.)
			if goal_anchor(&x.r["follows"]).is_some_and(|a| anchor_lines(&lines, &a).is_empty()) {
				found.clear();
			}
			let keeps = x.r.get("way").is_some_and(|w| w.get("keep").is_some());
			if x.r.get("way").is_some() && !found.iter().any(|&i| step_body(&lines, i).is_some_and(|st| !ways_before(&lines, st).is_empty() || (keeps && walk_right_before(&lines, st).is_some()))) {
				found.clear();
			}
			if found.is_empty() {
				continue;
			}
			found_any = true;
			// `along: false` changes no line here: the engine reads it (no_along).
			if x.r.get("along").is_some() {
				changed_any = true;
				continue;
			}
			let changed = if x.file == "places" {
				let first = conflicts.len();
				let changed = apply_place(&mut lines, &found, x.r, data, &mut conflicts);
				for detail in &mut conflicts[first..] {
					detail.push_str(&format!(" ({f})"));
				}
				changed
			} else if x.r.get("background").is_some() {
				apply_background(&mut lines, x.r, data)
			} else if x.r.get("early").is_some() {
				apply_early(&mut lines, &found, x.r)
			} else if x.r.get("races").is_some() {
				apply_races_fix(&mut lines, &found, x.r)
			} else if x.r.get("follows").is_some() {
				apply_follows(&mut lines, &found, x.r)
			} else if x.r.get("split").is_some() {
				apply_split(&mut lines, &found, x.r)
			} else if x.r.get("way").is_some() {
				apply_way(&mut lines, &found, x.r)
			} else if x.r.get("levels").is_some() {
				apply_levels(&mut lines, &found, x.r)
			} else if x.r.get("rows").is_some() {
				apply_rows(&mut lines, &found, x.r)
			} else {
				apply_fix(&mut lines, &found, x.r)
			};
			if !changed.is_empty() {
				changed_any = true;
				tree.insert(f.clone(), lines.join("\n"));
			}
		}
		// A missing anchor is stale when its quest is in the route or its named guide was written.
		// An inn without a named guide can be absent from a start that binds elsewhere.
		let in_route = match anchor.quest() {
			Some(q) => quests.is_empty() || quests.contains(&q),
			None => guide_here && x.r["at"]["guide"].is_string(),
		};
		row.state = if !conflicts.is_empty() {
			"conflicting"
		} else if !found_any && !in_route {
			"not for this start"
		} else if !found_any {
			"stale"
		} else if changed_any {
			"applied"
		} else {
			"redundant"
		}
		.into();
		if !conflicts.is_empty() {
			row.detail = conflicts.join("; ");
		} else if !found_any && !in_route {
			row.detail = match anchor.quest() {
				Some(q) => format!("quest {q} is not in the route"),
				None => x.r["at"]["guide"].as_str().map_or_else(|| format!("{} is not in this start", anchor.describe()), |guide| format!("guide {guide} is not written here")),
			};
		} else if !found_any {
			row.detail = format!("the written guides have no {} line", anchor.describe());
		} else if !changed_any {
			row.detail = "the written guides already say it".into();
		}
		rows.push(row);
	}
	// The anchor lines as the guides stand after every record (a later record may move them).
	for (row, x) in rows.iter_mut().zip(&recs) {
		let Some(anchor) = x.anchor.as_ref().filter(|_| row.state == "applied" || row.state == "redundant") else { continue };
		for f in files {
			let Some(text) = tree.get(f) else { continue };
			if !guide_is(text, x.r) {
				continue;
			}
			let lines: Vec<String> = text.split('\n').map(str::to_string).collect();
			row.lines.extend(anchor_lines(&lines, anchor).iter().map(|i| format!("{f}:{}", i + 1)));
		}
	}
	rows
}

#[cfg(test)]
mod tests {
	use super::*;
	use serde_json::json;

	fn run(text: &str, places: Value, fixes: Value, quests: &[u32]) -> (String, Vec<FixRow>) {
		run_on(text, places, fixes, quests, json!([{ "type": "kill", "id": 251903 }, { "type": "kill", "id": 254089 }]))
	}

	/// `run` with quest 93461's data objectives `objectives`.
	fn run_on(text: &str, places: Value, fixes: Value, quests: &[u32], objectives: Value) -> (String, Vec<FixRow>) {
		let mut tree = BTreeMap::from([("forever/a.guide".to_string(), text.to_string())]);
		let quest: crate::input::Quest = serde_json::from_value(json!({ "objectives": objectives })).unwrap();
		let zones = serde_json::from_value(json!({"1432":{"name":"Loch Modan"}})).unwrap();
		let data = Data { quests: BTreeMap::from([(93461, quest)]), zones, ..Default::default() };
		let rows = apply(&mut tree, &["forever/a.guide".into()], &quests.iter().copied().collect(), Some("Horde"), Records { places: Some(&places), guide_fixes: Some(&fixes) }, Some(&data));
		(tree["forever/a.guide"].clone(), rows)
	}

	const SEED: &str = "guide forever/a\nzone Azshara\n\nstep Magus Rimtori's camp\n  accept 3505\n  complete 3505\n  turnin 3505                 -- Magus\n\nstep Injured Deathguard\n  only Paladin\n  tip Old tip.\n  goto 31.8,63.9 \"Injured Deathguard\"\n  complete 90902\n\nstep Gordo\n  collect 286202 quest 99141.3 npc 10666 @43.1,54.7 -- Ask Gordo for his report\n";

	#[test]
	fn path_records_reuse_the_steps_loop() {
		let seed = "guide forever/a\nzone map 1\nstep Camps\n  loop\n  goto 10,20 r 60\n  goto 30,40 r 50\n  kill 3\n  kill 5\n  collect 4 quest 1.1 @11,22\n";
		let record = |frame| json!({"places":[{"id":"camp", "quest":1, "objective":1, "path":{"map":1, "frame":frame, "points":[[10,20],[30,40]]}}]});
		for (text, frame, same) in [
			(seed.to_string(), "era", true),
			(seed.replace("step Camps", "step Camps\n  zone map 2"), "era", false),
			(seed.replace("step Camps", "coords live\nstep Camps"), "era", false),
			(seed.to_string(), "live", false),
			(seed.replace("step Camps", "coords live\nstep Camps"), "live", true),
		] {
			let expected = if same { text.replace(" @11,22", "") } else { text.clone() };
			assert_eq!(run(&text, record(frame), json!({}), &[1]).0, expected);
		}
	}

	#[test]
	fn path_records_resolve_named_zones() {
		let seed = "guide forever/a\nzone map 1\nstep First\n  ZoNe\t\"Loch Modan\" # map in force after this step\n  kill 3\nstep Camps\n  loop\n  goto 50,60 r 60\n  goto 70,80 r 50\n  kill 5\n  kill 6 quest 1.3\n";
		let places = json!({"places":[{"id":"camp", "quest":1, "objective":3, "path":{"map":1432, "points":[[50,60],[70,80]]}}]});
		let (out, rows) = run(seed, places, json!({}), &[1]);
		assert_eq!(out, seed);
		assert_eq!(rows[0].state, "redundant", "{rows:?}");
	}

	#[test]
	fn path_records_with_unknown_maps_keep_the_previous_status() {
		let seed = "guide forever/a\nzone Unknown\nstep Camps\n  kill 5\n  loop\n  goto 50,60 r 60\n  goto 70,80 r 50\n  kill 6 quest 1.3\n";
		let places = json!({"places":[{"id":"camp", "quest":1, "objective":3, "path":{"map":1432, "points":[[50,60],[70,80]]}}]});
		let (out, rows) = run(seed, places, json!({}), &[1]);
		assert_eq!(out, seed);
		assert_eq!(rows[0].state, "redundant", "{rows:?}");
	}

	#[test]
	fn path_records_keep_the_point_of_a_goal_outside_the_loop() {
		let seed = "guide forever/a\nzone map 1432\nstep Camps\n  loop\n  goto 50,60 r 60\n  goto 70,80 r 50\n  accept 1 \"Quest\" @11,22\n  kill 6 quest 1.3\n";
		let places = json!({"places":[{"id":"camp", "quest":1, "objective":"giver", "path":{"map":1432, "points":[[50,60],[70,80]]}}]});
		let (out, rows) = run(seed, places, json!({}), &[1]);
		assert_eq!(out, seed);
		assert_eq!(rows[0].state, "conflicting", "{rows:?}");
	}

	#[test]
	fn path_records_leave_matching_waypoints_without_a_loop() {
		let seed = "guide forever/a\nzone map 1432\nstep Camps\n  goto 50,60 r 60\n  goto 70,80 r 50\n  kill 6 quest 1.3\n";
		let places = json!({"places":[{"id":"camp", "quest":1, "objective":3, "path":{"map":1432, "points":[[50,60],[70,80]]}}]});
		let (out, rows) = run(seed, places, json!({}), &[1]);
		assert_eq!(out, seed);
		assert_eq!(rows[0].state, "redundant", "{rows:?}");
	}

	#[test]
	fn path_records_leave_unrelated_or_restricted_travel_alone() {
		let record = json!({"places":[{"id":"camp","quest":33,"objective":1,"path":{"map":1429,"points":[[50,60],[70,80]]}}]});
		for travel in ["  goto 45,45 map 1426\n  accept 33", "  goto 45,45 optional", "  goto 45,45 only Human"] {
			let seed = format!("guide t/a\nzone map 1429\nstep Camp\n{travel}\n  collect 750 quest 33.1\n");
			let (out, rows) = run(&seed, record.clone(), json!({}), &[33]);
			assert_eq!(rows[0].state, "conflicting");
			assert_eq!(out, seed);
		}
	}

	#[test]
	fn path_records_compare_the_map_and_frame_of_plain_waypoints() {
		let record = json!({"places":[{"id":"camp","quest":33,"objective":1,"path":{"map":1429,"points":[[50,60],[70,80]]}}]});
		for place in ["map 1426 era", "map 1429 live"] {
			let seed = format!("guide t/a\nzone map 1429\nstep Camp\n  goto 50,60 {place}\n  goto 70,80 {place}\n  collect 750 quest 33.1\n");
			let (out, rows) = run(&seed, record.clone(), json!({}), &[33]);
			assert_eq!(rows[0].state, "applied");
			assert!(out.contains("  loop\n  goto 50,60 map 1429 era\n  goto 70,80 map 1429 era\n"));
			assert_eq!(run(&out, record.clone(), json!({}), &[33]).1[0].state, "redundant");
		}
	}

	#[test]
	fn path_records_give_a_roaming_giver_and_its_collect_the_same_road() {
		let road = "  loop\n  goto 10,20 r 45\n  goto 30,40 r 60\n";
		let seed = format!("guide t/a\nzone map 1420\nstep Gordo\n{road}  accept 5481\n  collect 12737 quest 5481.1\n");
		let record = json!({"places":[{"id":"gordo","quest":5481,"objective":"giver","path":{"map":1420,"points":[[10,20],[30,40]]}}]});
		let (out, rows) = run(&seed, record.clone(), json!({}), &[5481]);
		assert_eq!(rows[0].state, "applied");
		assert_eq!(out, seed.replace("  collect", &format!("\nstep Gordo\n{road}  collect")));
		let (again, rows) = run(&out, record.clone(), json!({}), &[5481]);
		assert_eq!(again, out);
		assert_eq!(rows[0].state, "redundant");
		let guarded = seed.replace("step Gordo\n", "step Gordo\n  when onquest 33\n");
		let (out, rows) = run(&guarded, record, json!({}), &[5481]);
		assert_eq!(out, guarded);
		assert_eq!(rows[0].state, "conflicting");
	}

	#[test]
	fn path_records_keep_the_first_circuit() {
		let seed = "guide forever/a\nzone map 1\nstep Camps\n  kill 2 quest 1.1\n  kill 3 quest 1.2 @55,65\n";
		let places = json!({"places": [
			{"id":"south", "quest":1, "objective":1, "path":{"map":1, "points":[[10,20],[30,40]]}},
			{"id":"north", "quest":1, "objective":2, "path":{"map":1, "points":[[50,60],[70,80]]}}
		]});
		let expected = seed.replace("  kill 2", "  loop\n  goto 10,20 map 1 era\n  goto 30,40 map 1 era\n  kill 2");
		for (input, state) in [(seed, "applied"), (expected.as_str(), "redundant")] {
			let (out, rows) = run(input, places.clone(), json!({}), &[1]);
			assert_eq!(out, expected);
			assert_eq!(rows[0].state, state);
			assert_eq!(rows[1].state, "conflicting", "{rows:?}");
			assert!(rows[1].detail.contains("step Camps") && rows[1].detail.contains("goto 10,20"), "{rows:?}");
		}
	}

	#[test]
	fn path_records_replace_a_loop_used_only_by_the_matching_goals() {
		let seed = "guide forever/a\nzone map 1\nstep Camps\n  LOOP # search\n  GOTO 10,20\n  goto 30,40\n  kill 2 quest 1.1\n";
		let places = json!({"places":[{"id":"camp", "quest":1, "objective":1, "path":{"map":1, "points":[[50,60],[70,80]]}}]});
		let expected = seed.replace("  GOTO 10,20\n  goto 30,40", "  goto 50,60 map 1 era\n  goto 70,80 map 1 era");
		let (out, rows) = run(seed, places.clone(), json!({}), &[1]);
		assert_eq!(out, expected);
		assert_eq!(rows[0].state, "applied");
		assert_eq!(run(&out, places, json!({}), &[1]).1[0].state, "redundant");
	}

	#[test]
	fn places_put_the_point_on_the_goal_or_its_goto() {
		let places = json!({ "places": [
			{ "id": "646-3505", "quest": 3505, "objective": 1, "at": { "map": 1447, "x": 59.53, "y": 31.47, "frame": "era" }, "issue": 703 },
			{ "id": "672-deathguard", "quest": 90902, "objective": 1, "at": { "map": 1420, "x": 31.6, "y": 65.8, "frame": "era" }, "issue": 672 },
			{ "id": "674-gordo", "quest": 99141, "objective": 3, "path": { "map": 1420, "frame": "era", "points": [[53.8, 53.1], [43.1, 54.7]] }, "issue": 674 },
			{ "id": "elsewhere", "quest": 1, "objective": 1, "at": { "map": 1, "x": 1.0, "y": 1.0 } },
			{ "id": "alliance-only", "quest": 3505, "objective": 1, "faction": "Alliance", "at": { "map": 1447, "x": 1.0, "y": 1.0 } }
		] });
		// 90902 (a class quest) is not in the route, but the written guides keep its step: it is fixed.
		let (out, rows) = run(SEED, places.clone(), json!({}), &[3505, 99141]);
		assert!(out.contains("  complete 3505 @59.53,31.47 map 1447 era\n"), "{out}");
		assert!(out.contains("  goto 31.6,65.8 map 1420 era \"Injured Deathguard\"\n  complete 90902\n"), "{out}");
		assert!(out.contains("  loop\n  goto 53.8,53.1 map 1420 era\n  goto 43.1,54.7 map 1420 era\n  collect 286202 quest 99141.3 npc 10666 -- Ask Gordo for his report"), "{out}");
		let st: Vec<(&str, &str)> = rows.iter().map(|r| (r.id.as_str(), r.state.as_str())).collect();
		assert_eq!(st, [("646-3505", "applied"), ("672-deathguard", "applied"), ("674-gordo", "applied"), ("elsewhere", "not for this start"), ("alliance-only", "not for this start")]);
		// Applied again: nothing left to do.
		let (again, rows) = run(&out, places, json!({}), &[3505, 90902, 99141, 1]);
		assert_eq!(again, out);
		assert_eq!(rows.iter().map(|r| r.state.as_str()).collect::<Vec<_>>(), ["redundant", "redundant", "redundant", "stale", "not for this start"]);
	}

	// Corrupted Sabers (#4095): the kitten is let go at the moonwell by a `use` that claims the quest's only
	// objective, and the saber is clicked beside Winna. A record for objective 1 lands on that `use`; one for
	// "complete" puts the point on the quest's `complete` line, where the arrow leads once the kitten is free.
	#[test]
	fn a_complete_place_lands_on_the_complete_line_not_the_line_claiming_the_objective() {
		let seed = "guide forever/w\nzone Felwood\n\nstep Winna's kitten\n  use 12565 quest 4506.1 @32.3,66.6 map 1448 -- Winna's Kitten Carrier\n  complete 4506 -- Bring the Corrupted Saber to Winna Hazzard\n\nstep Winna Hazzard\n  turnin 4506\n";
		let at = json!({ "map": 1448, "x": 34.26, "y": 52.32, "frame": "era" });
		let (out, rows) = run(seed, json!({ "places": [{ "id": "4095-winna", "quest": 4506, "objective": "complete", "at": at }] }), json!({}), &[4506]);
		assert!(
			out.contains("  use 12565 quest 4506.1 @32.3,66.6 map 1448 -- Winna's Kitten Carrier\n  complete 4506 @34.26,52.32 map 1448 era -- Bring the Corrupted Saber to Winna Hazzard\n"),
			"{out}"
		);
		assert_eq!(rows.iter().map(|r| r.state.as_str()).collect::<Vec<_>>(), ["applied"]);
		let (objective, _) = run(seed, json!({ "places": [{ "id": "4095-objective", "quest": 4506, "objective": 1, "at": at }] }), json!({}), &[4506]);
		assert!(objective.contains("  use 12565 quest 4506.1 @34.26,52.32 map 1448 era"), "objective 1 is the use's: {objective}");
		// The checkout's record on the seed's copy of the step (Felwood 50-60/02): the guide already says it.
		let all: Value = serde_json::from_str(include_str!("../../../../data/places.json")).unwrap();
		let places = json!({ "places": all["places"].as_array().unwrap().iter().filter(|r| r["quest"] == 4506).collect::<Vec<_>>() });
		let (shipped, rows) = run(include_str!("../../../../forge/seed/guides/forever/horde/50-60/02-felwood.guide"), places, json!({}), &[4506]);
		assert_eq!(rows.iter().map(|r| r.state.as_str()).collect::<Vec<_>>(), ["redundant"], "{shipped}");
		assert!(shipped.lines().any(|l| l.starts_with("  complete 4506 @34.26,52.32 map 1448 era")), "{shipped}");
	}

	#[test]
	fn panther_and_horde_tiger_pins_keep_the_existing_hunt_order() {
		let all: Value = serde_json::from_str(include_str!("../../../../data/places.json")).unwrap();
		let places = json!({ "places": all["places"].as_array().unwrap().iter().filter(|r| r["quest"] == 190 || r["quest"] == 186).collect::<Vec<_>>() });
		let records = Records { places: Some(&places), ..Records::default() };
		for (faction, guide) in [
			("Alliance", include_str!("../../../../forge/seed/guides/forever/alliance/30-40/04-stranglethorn-vale.guide")),
			("Horde", include_str!("../../../../forge/seed/guides/forever/horde/30-40/03-stranglethorn-vale.guide")),
		] {
			let file = "stranglethorn-vale.guide".to_string();
			let mut tree = BTreeMap::from([(file.clone(), guide.to_string())]);
			apply(&mut tree, std::slice::from_ref(&file), &HashSet::from([186, 190]), Some(faction), records, None);
			let out = &tree[&file];
			assert!(out.lines().any(|l| l.starts_with("  kill 683 quest 190 @39.81,11 map 1434 era")), "{faction}: Young Panthers should point across the river");
			let tiger_pin = out.lines().any(|l| l.starts_with("  kill 682 quest 186 @45,15 map 1434 era"));
			assert_eq!(tiger_pin, faction == "Horde", "only the Horde tiger arrow changes; Alliance keeps its south/west tip");
			let goals = |text: &str| {
				text.lines()
					.filter(|l| l.starts_with("  ") && !l.trim_start().starts_with("tip "))
					.map(|l| l.split("--").next().unwrap().split(" @").next().unwrap().trim_end().to_string())
					.collect::<Vec<_>>()
			};
			assert_eq!(goals(guide), goals(out), "{faction}: arrow records must preserve goal order");
		}
	}

	// Exercise the route repair with the checkout's actual cat-quest pairs, not just the place pass.
	#[test]
	fn cat_hunt_overrides_preserve_the_combined_horde_trips() {
		use forge_sim::eval::Step;
		use forge_sim::order::{keep_pairs, Order, Pair};
		use forge_sim::run::{K_ACCEPT, K_TASK, K_TURNIN};
		let all: Value = serde_json::from_str(include_str!("../../../../data/route-fixes.json")).unwrap();
		let cats = [185, 186, 190, 191];
		let kind = |v: &Value| match v.as_str().unwrap() {
			"accept" => K_ACCEPT,
			"task" => K_TASK,
			_ => K_TURNIN,
		};
		let pairs = all["overrides"]["pairs"]
			.as_array()
			.unwrap()
			.iter()
			.filter(|r| matches!(r["faction"].as_str(), None | Some("Horde")))
			.filter_map(|r| {
				let a = r["a"][1].as_u64()? as u32;
				let b = r["b"][1].as_u64()? as u32;
				(cats.contains(&a) && cats.contains(&b)).then(|| Pair::new(kind(&r["a"][0]), a, kind(&r["b"][0]), b))
			})
			.collect::<Vec<_>>();
		// First trip: both young cats. Return: hand in 190 before taking 191.
		// Later trip: adult tigers with 191's panthers; 186's accept stays after the young cats.
		let steps = [(K_TASK, 185), (K_TASK, 190), (K_TURNIN, 185), (K_ACCEPT, 186), (K_TURNIN, 190), (K_ACCEPT, 191), (K_TASK, 186), (K_TASK, 191)]
			.into_iter()
			.map(|(kind, q)| Step { kind, q, task: -1, pt: 0 })
			.collect::<Vec<_>>();
		let seed = Order { origin: (0..steps.len() as i64).collect(), steps };
		let repaired = keep_pairs(&seed, &pairs, &|follow, prerequisite| follow == 191 && prerequisite == 190);
		let goals = |o: &Order| o.steps.iter().map(|s| (s.kind, s.q)).collect::<Vec<_>>();
		assert_eq!(goals(&repaired), goals(&seed), "hard pairs must not split the combined hunts or delay the 190 hand-in");
	}

	#[test]
	fn fyuries_krazek_report_1550_is_kept_by_the_checkout_records() {
		let all: Value = serde_json::from_str(include_str!("../../../../data/guide-fixes.json")).unwrap();
		let fixes = json!({ "fixes": all["fixes"].as_array().unwrap().iter().filter(|r| r["issue"] == 1550).cloned().collect::<Vec<_>>() });
		let mut tree = BTreeMap::from([
			("pickup.guide".to_string(), include_str!("../../../../guides/forever/alliance/30-40/04b-stranglethorn-vale.guide").to_string()),
			("gorge.guide".to_string(), include_str!("../../../../guides/forever/alliance/30-40/05-arathi-highlands.guide").to_string()),
			("handin.guide".to_string(), include_str!("../../../../guides/forever/alliance/40-50/01-stranglethorn-vale.guide").to_string()),
		]);
		let files: Vec<_> = tree.keys().cloned().collect();
		let quests = HashSet::from([627, 642]);
		let records = Records { guide_fixes: Some(&fixes), ..Records::default() };
		let rows = apply(&mut tree, &files, &quests, Some("Alliance"), records, None);
		let out = tree.values().cloned().collect::<Vec<_>>().join("\n");
		assert!(rows.iter().all(|r| ["applied", "redundant"].contains(&r.state.as_str())), "{rows:?}");
		for verb in ["accept", "collect", "turnin"] {
			let found: Vec<_> =
				out.lines().filter(|l| l.trim_start().starts_with(verb) && if verb == "collect" { l.contains("quest 627") } else { l.split_whitespace().nth(1) == Some("627") }).collect();
			assert!(!found.is_empty(), "{verb}: the optional quest stays in the guide");
			assert!(found.iter().all(|l| split_comment(l).0.contains("optional")), "{found:?}");
		}
		assert!(out.lines().any(|l| l.contains("collect 4435 quest 642") && !split_comment(l).0.contains("optional")), "Myzrael remains required");
		assert!(!out.contains("the ore drops from Drywhisker kobolds"));
		assert!(!out.contains("They drop both the motes and Krazek's ore"));
		assert!(out.contains("Kobolds at 30%, Surveyors and Diggers at 15%"));
		let before = tree.clone();
		let rows = apply(&mut tree, &files, &quests, Some("Alliance"), records, None);
		assert_eq!(tree, before);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn xabraxxis_collection_note_survives_rebuilds_without_changing_the_use() {
		let seed = "step Camp\n  use 12347 quest 4763.1 @52.5,33.4\n  collect 12355 quest 4763 -- old note\n  collect 12355 quest 999\n";
		let records: Value = serde_json::from_str(include_str!("../../../../data/guide-fixes.json")).unwrap();
		let record = records["fixes"].as_array().unwrap().iter().find(|r| r["id"] == "2107-xabraxxis-demon-bag").unwrap();
		let fixes = json!({ "fixes": [record] });
		let write = |text: &str, faction: &str| {
			let mut tree = BTreeMap::from([("a.guide".to_string(), text.to_string())]);
			let records = Records { guide_fixes: Some(&fixes), ..Records::default() };
			let rows = apply(&mut tree, &["a.guide".into()], &HashSet::from([4763]), Some(faction), records, None);
			(tree["a.guide"].clone(), rows)
		};
		let (out, rows) = write(seed, "Alliance");
		assert_eq!(rows[0].state, "applied");
		assert!(out.contains("  use 12347 quest 4763.1 @52.5,33.4\n"));
		assert!(out.contains(&format!("  collect 12355 quest 4763 -- {}\n", record["goalNote"].as_str().unwrap())));
		assert!(out.contains("  collect 12355 quest 999\n"));
		let (again, rows) = write(&out, "Alliance");
		assert_eq!(again, out);
		assert_eq!(rows[0].state, "redundant");
		let (horde, rows) = write(seed, "Horde");
		assert_eq!(horde, seed);
		assert_eq!(rows[0].state, "not for this start");
	}

	#[test]
	fn a_goal_note_fix_replaces_only_the_anchored_goals_note() {
		let seed = "step Booty Bay\n  tip Keep the tavern directions.\n  accept 627 -- The ore drops from kobolds.\n  accept 600 -- Crank Fizzlebub\n";
		let fixes = json!({ "fixes": [{ "id": "pickup", "at": { "quest": 627, "goal": "accept" }, "goalNote": "The deposits need Mining 75; buy four ore or ask a miner otherwise." }] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[627]);
		assert_eq!(out, "step Booty Bay\n  tip Keep the tavern directions.\n  accept 627 -- The deposits need Mining 75; buy four ore or ask a miner otherwise.\n  accept 600 -- Crank Fizzlebub\n");
		assert_eq!(rows[0].state, "applied");
		let (again, rows) = run(&out, json!({}), fixes, &[627]);
		assert_eq!(again, out);
		assert_eq!(rows[0].state, "redundant");
	}

	#[test]
	fn booty_bay_bind_goals_point_downstairs() {
		let all: Value = serde_json::from_str(include_str!("../../../../data/guide-fixes.json")).unwrap();
		let record = all["fixes"].as_array().unwrap().iter().find(|r| r["id"] == "booty-bay-innkeeper-floor").unwrap();
		let fixes = json!({ "fixes": [record] });
		for seed in [
			include_str!("../../../../forge/seed/guides/forever/alliance/30-40/04-stranglethorn-vale.guide"),
			include_str!("../../../../forge/seed/guides/forever/alliance/40-50/01-stranglethorn-vale.guide"),
		] {
			let (out, rows) = run(seed, json!({}), fixes.clone(), &[]);
			let old = seed.lines().find(|l| l.starts_with("  sethome \"Booty Bay\"")).unwrap();
			let new = "  sethome \"Booty Bay\" -- Innkeeper Skindle, at the bar on the Salty Sailor's main floor, one floor below Krazek and Kebok";
			assert_eq!(out, seed.replace(old, new));
			assert_eq!(rows[0].state, "applied");
		}
		let seed = "step On the docks\n  getfp \"Booty Bay\"\n  sethome \"Ratchet\" only Human -- At the inn\n";
		let (out, rows) = run(seed, json!({}), fixes, &[]);
		assert_eq!(out, seed);
		assert_eq!(rows[0].state, "not for this start");
	}

	#[test]
	fn booty_bay_hand_in_note_names_the_main_floor() {
		let all: Value = serde_json::from_str(include_str!("../../../../data/guide-fixes.json")).unwrap();
		let record = all["fixes"].as_array().unwrap().iter().find(|r| r["id"] == "booty-bay-nixxrax-floor").unwrap();
		let seed = include_str!("../../../../forge/seed/guides/forever/alliance/30-40/04-stranglethorn-vale.guide");
		let (out, rows) = run(seed, json!({}), json!({ "fixes": [record] }), &[]);
		let line = out.lines().find(|l| l.starts_with("  turnin 98463 ")).unwrap();
		assert!(line.ends_with("-- Nixxrax Fillamug, at the bar on the Salty Sailor's main floor, one floor below Krazek and Kebok"), "{line}");
		assert_eq!(rows[0].state, "applied");
	}

	#[test]
	fn a_rows_fix_adds_its_goal_lines_around_the_anchor_once() {
		// Tanaris Field Sampling: each untested sample is looted and used before its acceptable sample's count.
		let seed = "step Tanaris Field Sampling\n  tip Old tip.\n  accept 654\n  collect 9441 quest 654.2 @50.2,31.6 map 1446\n  collect 9440 quest 654.1 @49.4,31.0 map 1446\n\nstep Gadgetzan\n  turnin 654\n";
		let fixes = json!({ "fixes": [
			{ "id": "hyena", "at": { "quest": 654, "goal": "objective", "objective": 2 }, "rows": { "before": ["collect 9439 @50.2,31.6 map 1446", "use 9439 quest 654.2 @50.2,31.6 map 1446 -- Untested Hyena Sample"] } },
			{ "id": "kit", "at": { "quest": 654, "goal": "turnin" }, "rows": { "after": ["note The kit goes back."] } }
		] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[654]);
		assert!(
			out.contains("  accept 654\n  collect 9439 @50.2,31.6 map 1446\n  use 9439 quest 654.2 @50.2,31.6 map 1446 -- Untested Hyena Sample\n  collect 9441 quest 654.2 @50.2,31.6 map 1446\n  collect 9440 quest 654.1"),
			"{out}"
		);
		assert!(out.contains("  turnin 654\n  note The kit goes back.\n"), "{out}");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, json!({}), fixes, &[654]);
		assert_eq!(again, out, "each line once");
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn scourgestone_steps_ask_for_the_commission_worn() {
		// #3917: Scourgestones drop only while the Argent Dawn Commission (12846) is worn. Their collect lines
		// name no quest (each is handed in straight from the bags, `turnin Q direct`), so the records' collect
		// anchors land on the item's quest-less lines; the Commission's hand-in gets the trinket put on.
		let all: Value = serde_json::from_str(include_str!("../../../../data/guide-fixes.json")).unwrap();
		let fixes = json!({ "fixes": all["fixes"].as_array().unwrap().iter().filter(|r| r["issue"] == 3917).cloned().collect::<Vec<_>>() });
		let data = Data::default();
		let run_as = |text: &str, faction: &str| {
			let mut tree = BTreeMap::from([("g.guide".to_string(), text.to_string())]);
			let rows = apply(&mut tree, &["g.guide".into()], &[5401, 5402, 5403, 5405, 5510].into_iter().collect(), Some(faction), Records { places: None, guide_fixes: Some(&fixes) }, Some(&data));
			(tree["g.guide"].clone(), rows.into_iter().filter(|r| r.state != "not for this start").collect::<Vec<_>>())
		};
		let alliance = "guide forever/alliance/50-60/04-western-plaguelands\n\nstep Argent Officer Pureheart\n  when !turnedin 5503\n  tip No Argent Dawn Commission yet? Pureheart gives you one here: the scourgestone quests need it.\n  turnin 5401 direct\n\nstep Sorrow Hill: kill these as you meet them\n  zone Western Plaguelands\n  collect 12840 x20 -- Minion's Scourgestone\n\nstep The Writhing Haunt: kill these as you meet them\n  zone Western Plaguelands\n  collect 12841 x10 -- Invader's Scourgestone\n  kill 1817 quest 4984.1\n\nstep Argent Officer Pureheart\n  when has 12840 x20\n  turnin 5402 direct\n\nstep Argent Officer Pureheart\n  when has 12841 x10\n  turnin 5403 direct\n";
		let (out, rows) = run_as(alliance, "Alliance");
		assert!(out.contains("  tip No Argent Dawn Commission yet? Pureheart gives you one here. Wear it in a trinket slot: the Scourge drop Scourgestones only while it is worn.\n  turnin 5401 direct\n  equip 12846\n"), "{out}");
		assert!(out.contains("  zone Western Plaguelands\n  equip 12846 -- Scourgestones drop only while you wear it\n  collect 12840 x20 -- Minion's Scourgestone\n"), "{out}");
		assert!(out.contains("  equip 12846 -- Scourgestones drop only while you wear it\n  collect 12841 x10 -- Invader's Scourgestone\n  kill 1817"), "{out}");
		assert_eq!(rows.len(), 4, "{rows:?}");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run_as(&out, "Alliance");
		assert_eq!(again, out, "each line once");
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");

		let horde = "guide forever/horde/50-60/05-eastern-plaguelands\n\nstep Pestilent Scar\n  collect 12840 x20 optional\n\nstep Back to Light's Hope Chapel\n  turnin 5510 direct optional\n\nstep Terrordale: kill these as you meet them\n  collect 15043 quest 5901\n  collect 12840 x20 optional -- Minion's Scourgestones\n";
		let (out, rows) = run_as(horde, "Horde");
		assert_eq!(out.matches("  equip 12846 optional -- Scourgestones drop only while you wear it\n  collect 12840 x20 optional").count(), 2, "{out}");
		assert!(rows.iter().any(|r| r.id == "3917-horde-minions-scourgestones-equip" && r.state == "applied"), "{rows:?}");
		// A guide without the direct hand-in keeps its quest-less collect lines as they are.
		let (out, _) = run_as(&horde.replace("turnin 5510 direct optional", "turnin 5510"), "Horde");
		assert!(!out.contains("equip 12846"), "{out}");
	}

	#[test]
	fn optional_fixes_leave_other_goals_required_and_cover_along_copies() {
		let seed = "step On the way\n  along until gorge\n  collect 4278 quest 627\n\nstep Booty Bay\n  accept 627 only Alliance -- Krazek\n  accept 600\n\nstep Gorge\n  label gorge\n  collect 4278 \"optional ore\" quest 627 -- Mine it\n  collect 4435 quest 642\n\nstep Return\n  turnin 627\n  turnin 669\n";
		let fixes = json!({ "fixes": [
			{ "id": "take", "at": { "quest": 627, "goal": "accept" }, "optional": true },
			{ "id": "ore", "at": { "quest": 627, "goal": "objective", "objective": 1 }, "optional": true },
			{ "id": "hand", "at": { "quest": 627, "goal": "turnin" }, "optional": true }
		] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[627, 642]);
		assert!(out.contains("  collect 4278 quest 627 optional\n"), "{out}");
		assert!(out.contains("  accept 627 only Alliance optional -- Krazek\n  accept 600\n"), "{out}");
		assert!(out.contains("  collect 4278 \"optional ore\" quest 627 optional -- Mine it\n  collect 4435 quest 642\n"), "{out}");
		assert!(out.contains("  turnin 627 optional\n  turnin 669\n"), "{out}");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, json!({}), fixes, &[627, 642]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn guide_fixes_set_tips_and_gates() {
		let fixes = json!({ "fixes": [
			{ "id": "tip", "at": { "quest": 90902, "goal": "complete" }, "tip": "New tip." },
			{ "id": "gate", "at": { "quest": 3505, "goal": "turnin" }, "level": 52 },
			{ "id": "tip2", "at": { "quest": 3505, "goal": "accept" }, "tip": "Rimtori's camp." }
		] });
		let (out, rows) = run(SEED, json!({}), fixes.clone(), &[]);
		assert!(out.contains("step Injured Deathguard\n  only Paladin\n  tip New tip.\n"), "{out}");
		assert!(out.contains("step Magus Rimtori's camp\n  tip Rimtori's camp.\n  accept 3505\n  complete 3505\n  level 52\n  turnin 3505"), "{out}");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, json!({}), fixes, &[]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn a_level_gate_after_its_anchor_lets_the_hand_ins_count() {
		// #617: the grind to 28 for Pilot Longbeard comes after the Menethil hand-ins, in their step.
		let seed = "step Menethil\n  turnin 484\n  turnin 98282                 -- Caitlin\n  vendor nearest\n\nstep Ironforge\n  accept 1179\n";
		let fixes = json!({ "fixes": [
			{ "id": "gate", "at": { "quest": 98282, "goal": "turnin" }, "level": 28, "after": true },
			{ "id": "tip", "at": { "quest": 98282, "goal": "turnin" }, "tip": "Level 28 first." }
		] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[]);
		assert_eq!(out, "step Menethil\n  tip Level 28 first.\n  turnin 484\n  turnin 98282                 -- Caitlin\n  level 28\n  vendor nearest\n\nstep Ironforge\n  accept 1179\n");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, json!({}), fixes, &[]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn a_level_gate_with_only_holds_those_players_alone() {
		// Level sweep (2026-11-08): Desperate Prayer needs level 10, and Kharanos is passed at 9.5; only
		// the Priests wait for it, the step's other classes go on.
		let seed = "step Kharanos\n  accept 94449 only Shaman\n  accept 5637 only Priest,Dwarf          -- Maxan Anvol\n";
		let fixes = json!({ "fixes": [{ "id": "gate", "at": { "quest": 5637, "goal": "accept" }, "level": 10, "only": "Priest" }] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[]);
		assert_eq!(out, "step Kharanos\n  accept 94449 only Shaman\n  level 10 only Priest\n  accept 5637 only Priest,Dwarf          -- Maxan Anvol\n");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, json!({}), fixes, &[]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn a_when_fix_shows_the_goals_step_only_from_its_level() {
		// #977: the Rogues' Venture Co. tower (Mission: Possible But Not Probable, drones 25 and Gallywix
		// a 23 elite) at the route's 20.3: shown from 23; the class guide Poisons (Horde) holds it before.
		let seed = "step Mission: Possible But Not Probable\n  only Rogue\n  zone The Barrens\n  collect 8072 quest 2478.5 optional\n  kill 7310 quest 2478.1 optional\n";
		let fixes = json!({ "fixes": [{ "id": "977-tower", "at": { "quest": 2478, "goal": "objective", "objective": 1 }, "when": "level>=23" }] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[]);
		assert_eq!(out, "step Mission: Possible But Not Probable\n  only Rogue\n  zone The Barrens\n  when level>=23\n  collect 8072 quest 2478.5 optional\n  kill 7310 quest 2478.1 optional\n");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, json!({}), fixes, &[]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn a_when_fix_on_a_flight_step_gates_that_guides_flight_only() {
		// #1676: the Barrens' last flight to Ratchet is for Sputtervalve's and Mahren's quests; without
		// them the player flew there and straight back through the Crossroads for the next guide.
		let seed = "guide forever/a\nzone The Barrens\n\nstep Fly to Ratchet\n  zone The Barrens\n  goto 51.5,30.4 \"Crossroads flight master\"\n  fly \"Ratchet\"\n\nstep Sputtervalve\n  when onquest 1094\n  turnin 1094\n";
		let rec = |guide: &str| json!({ "fixes": [{ "id": "1676", "at": { "guide": guide, "goal": "fly", "fly": "Ratchet" }, "when": "onquest 1094,874,873" }] });
		let (out, rows) = run(seed, json!({}), rec("forever/a"), &[1094]);
		assert_eq!(out, seed.replace("  zone The Barrens\n  goto", "  zone The Barrens\n  when onquest 1094,874,873\n  goto"));
		assert_eq!(rows.iter().map(|r| (r.state.as_str(), r.lines.clone())).collect::<Vec<_>>(), [("applied", vec!["forever/a.guide:8".to_string()])]);
		let (again, rows) = run(&out, json!({}), rec("forever/a"), &[1094]);
		assert_eq!(again, out);
		assert_eq!(rows[0].state, "redundant");
		// Another guide's flight to Ratchet is left alone.
		let (other, rows) = run(seed, json!({}), rec("forever/b"), &[1094]);
		assert_eq!(other, seed);
		assert_eq!((rows[0].state.as_str(), rows[0].detail.as_str()), ("not for this start", "guide forever/b is not written here"));
	}

	#[test]
	fn a_when_fix_on_an_accept_holds_its_hand_in_beside_other_work_only_for_players_with_the_quest() {
		// #1705: the Tattered Spellbook shows only while Nek'rosh's Gambit or Defeat Nek'rosh is in the
		// log; a player without either never takes Old Habits, and its hand-in at Menethil, beside Red Jack
		// Flint's accept, held that player there. The hand-in gets a step of its own, `when onquest`.
		let seed = "guide forever/a\nzone Wetlands\n\nstep Angerfang Encampment\n  accept 98223 object 671518          -- Tattered Spellbook\n\nstep Angerfang Encampment\n  turnin 465                          -- Dragonmaw Catapult\n\nstep Menethil Harbor\n  zone Wetlands\n  tip West along the road to Menethil.\n  turnin 98223                        -- On the top floor\n  accept 1132                         -- Red Jack Flint\n";
		let fixes = json!({ "fixes": [{ "id": "1705", "at": { "quest": 98223, "goal": "accept" }, "when": "onquest 465,474" }] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[98223]);
		assert_eq!(
			out,
			"guide forever/a\nzone Wetlands\n\nstep Angerfang Encampment\n  when onquest 465,474\n  accept 98223 object 671518          -- Tattered Spellbook\n\nstep Angerfang Encampment\n  turnin 465                          -- Dragonmaw Catapult\n\nstep Menethil Harbor\n  zone Wetlands\n  when onquest 98223\n  tip West along the road to Menethil.\n  turnin 98223                        -- On the top floor\n\nstep Menethil Harbor\n  zone Wetlands\n  tip West along the road to Menethil.\n  accept 1132                         -- Red Jack Flint\n"
		);
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, json!({}), fixes, &[98223]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn a_when_fix_on_an_accept_gates_a_hand_in_step_of_its_own() {
		// A hand-in alone in its step (a goto beside it) gets the `when onquest` on that step.
		let seed = "step Camping 101\n  accept 96044\n\nstep Tognus Flintfire\n  goto 45.3,51.9 \"Cellar\"\n  turnin 96044                -- below ground\n";
		let fixes = json!({ "fixes": [{ "id": "1867", "at": { "quest": 96044, "goal": "accept" }, "when": "!knows 1230171" }] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[96044]);
		assert_eq!(
			out,
			"step Camping 101\n  when !knows 1230171\n  accept 96044\n\nstep Tognus Flintfire\n  when onquest 96044\n  goto 45.3,51.9 \"Cellar\"\n  turnin 96044                -- below ground\n"
		);
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, _) = run(&out, json!({}), fixes, &[96044]);
		assert_eq!(again, out);
	}

	#[test]
	fn a_when_fix_leaves_hand_ins_that_are_already_guarded_or_not_its_accepts() {
		// Unchanged: a hand-in whose step already has a `when`, an `optional` one, and the hand-ins after a
		// `when` on an objective (the player has the quest there).
		let seed = "step Camping 101\n  accept 96044\n\nstep Tognus Flintfire\n  when onquest 96044\n  turnin 96044\n\nstep Tower\n  only Rogue\n  collect 8072 quest 2478.5\n\nstep Silithid Harvesters\n  turnin 2478                 -- Mission\n  accept 1062\n\nstep Again\n  turnin 96044 optional\n  accept 1063\n";
		let fixes = json!({ "fixes": [
			{ "id": "1867", "at": { "quest": 96044, "goal": "accept" }, "when": "!knows 1230171" },
			{ "id": "977", "at": { "quest": 2478, "goal": "objective", "objective": 5 }, "when": "level>=23" }
		] });
		let (out, _) = run(seed, json!({}), fixes, &[96044, 2478]);
		assert_eq!(out, seed.replace("step Camping 101\n", "step Camping 101\n  when !knows 1230171\n").replace("  only Rogue\n", "  only Rogue\n  when level>=23\n"));
	}

	#[test]
	fn a_when_fix_on_an_accept_leaves_a_direct_hand_in_alone() {
		// A `direct` hand-in is never in the log, so `when onquest` could never hold for it (R3 skips it too).
		let seed = "step Camping 101\n  accept 96044\n\nstep Tognus Flintfire\n  turnin 96044 direct\n";
		let fixes = json!({ "fixes": [{ "id": "1867", "at": { "quest": 96044, "goal": "accept" }, "when": "!knows 1230171" }] });
		let (out, _) = run(seed, json!({}), fixes, &[96044]);
		assert_eq!(out, "step Camping 101\n  when !knows 1230171\n  accept 96044\n\nstep Tognus Flintfire\n  turnin 96044 direct\n");
	}

	#[test]
	fn a_when_fix_on_an_accept_splits_a_hand_in_from_a_ride_everyone_takes() {
		// A boat, zeppelin, ship or tram `goto` is travel for everyone: the hand-in gets a step of its own
		// rather than gating the ride (R3's ride_goto).
		let seed = "step Camping 101\n  accept 96044\n\nstep Menethil Harbor\n  turnin 96044\n  goto 4.6,57.1 \"The Boat to Theramore\"\n";
		let fixes = json!({ "fixes": [{ "id": "1867", "at": { "quest": 96044, "goal": "accept" }, "when": "!knows 1230171" }] });
		let (out, _) = run(seed, json!({}), fixes, &[96044]);
		assert_eq!(
			out,
			"step Camping 101\n  when !knows 1230171\n  accept 96044\n\nstep Menethil Harbor\n  when onquest 96044\n  turnin 96044\n\nstep Menethil Harbor\n  goto 4.6,57.1 \"The Boat to Theramore\"\n"
		);
	}

	#[test]
	fn a_when_fix_on_an_accept_moves_every_hand_in_of_the_step_with_its_only_lines() {
		// Every hand-in of the quest in a step moves together, and the new step keeps the step's `only`.
		let seed = "step Camping 101\n  accept 96044\n\nstep Captain Stoutfist\n  only Human\n  turnin 96044              -- first\n  accept 1132\n  turnin 96044              -- second\n";
		let fixes = json!({ "fixes": [{ "id": "1867", "at": { "quest": 96044, "goal": "accept" }, "when": "!knows 1230171" }] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[96044]);
		assert_eq!(
			out,
			"step Camping 101\n  when !knows 1230171\n  accept 96044\n\nstep Captain Stoutfist\n  only Human\n  when onquest 96044\n  turnin 96044              -- first\n  turnin 96044              -- second\n\nstep Captain Stoutfist\n  only Human\n  accept 1132\n"
		);
		let (again, rows2) = run(&out, json!({}), fixes, &[96044]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "applied") && rows2.iter().all(|r| r.state == "redundant"), "{rows:?} {rows2:?}");
	}

	#[test]
	fn a_when_fix_on_an_accept_leaves_a_hand_in_listed_along_the_way() {
		// An `along` step only lists work on the way; its hand-in line is the engine's to place.
		let seed = "step Camping 101\n  accept 96044\n\nstep On the way\n  along until q96044\n  turnin 96044\n  accept 1132\n";
		let fixes = json!({ "fixes": [{ "id": "1867", "at": { "quest": 96044, "goal": "accept" }, "when": "!knows 1230171" }] });
		let (out, _) = run(seed, json!({}), fixes, &[96044]);
		assert_eq!(out, seed.replace("step Camping 101\n", "step Camping 101\n  when !knows 1230171\n"));
	}
	#[test]
	fn a_when_fix_on_an_accept_listed_early_along_the_way_gates_its_own_step_and_holds_the_later_hand_in() {
		// The accept is listed first in an `along` step (an early take) and then in its own step: the gate
		// goes on its own step only, and the hand-in after both is held for players who took the quest.
		let seed = "step On the way\n  along until q96044\n  accept 96044\n\nstep Camping 101\n  label q96044\n  accept 96044\n\nstep Tognus Flintfire\n  turnin 96044\n  accept 1132\n";
		let fixes = json!({ "fixes": [{ "id": "1867", "at": { "quest": 96044, "goal": "accept" }, "when": "!knows 1230171" }] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[96044]);
		assert_eq!(
			out,
			"step On the way\n  along until q96044\n  accept 96044\n\nstep Camping 101\n  when !knows 1230171\n  label q96044\n  accept 96044\n\nstep Tognus Flintfire\n  when onquest 96044\n  turnin 96044\n\nstep Tognus Flintfire\n  accept 1132\n"
		);
		let (again, rows2) = run(&out, json!({}), fixes, &[96044]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "applied") && rows2.iter().all(|r| r.state == "redundant"), "{rows:?} {rows2:?}");
	}
	#[test]
	fn a_place_with_the_same_numbers_on_another_map_is_still_applied() {
		// #303: Narm Faulk's 78.32,58.09 is on Dun Morogh's map; typed bare in an Ironforge step it read
		// as Tinker Town, and the record counted as already written.
		let seed = "step The Tome of Divinity\n  zone Ironforge\n  complete 1783 @78.32,58.09 only Paladin -- Narm Faulk\n";
		let places = json!({ "places": [{ "id": "narm", "quest": 1783, "objective": 1, "at": { "map": 1426, "x": 78.32, "y": 58.09, "frame": "era" } }] });
		let (out, rows) = run(seed, places.clone(), json!({}), &[]);
		assert!(out.contains("  complete 1783 only Paladin @78.32,58.09 map 1426 era -- Narm Faulk\n"), "{out}");
		assert_eq!(rows[0].state, "applied");
		let (again, rows) = run(&out, places, json!({}), &[]);
		assert_eq!(again, out);
		assert_eq!(rows[0].state, "redundant");
	}

	#[test]
	fn a_fix_tip_replaces_every_tip_of_its_step() {
		// Review S4: a step merged from two of v1's kept its second (stale) tip beside the fix's.
		let seed = "step Shen'dar\n  tip Old first tip.\n  accept 3505\n  tip Old second tip.\n  complete 3505\n";
		let fixes = json!({ "fixes": [{ "id": "tip", "at": { "quest": 3505, "goal": "complete" }, "tip": "New tip." }] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[]);
		assert_eq!(out, "step Shen'dar\n  tip New tip.\n  accept 3505\n  complete 3505\n");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, json!({}), fixes, &[]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn an_objective_gets_its_own_line_and_the_bare_complete_goes() {
		let seed = "step Shen'dar\n  accept 93461\n  complete 93461                 -- Speak with both\n  turnin 93461\n";
		let places = json!({ "places": [
			{ "id": "703-a", "quest": 93461, "objective": 1, "write": true },
			{ "id": "703-b", "quest": 93461, "objective": 2, "write": true, "at": { "map": 2521, "x": 43.05, "y": 43.3, "frame": "era" } }
		] });
		let (out, rows) = run(seed, places.clone(), json!({}), &[]);
		assert_eq!(out, "step Shen'dar\n  accept 93461\n  kill 251903 quest 93461.1\n  kill 254089 quest 93461.2 @43.05,43.3 map 2521 era\n  turnin 93461\n");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, places, json!({}), &[]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn an_objective_the_game_counts_as_a_talk_gets_a_talk_line() {
		// #859: the data build gives talk credits the type `talk` (forge-data
		// recordings::game_objectives), so a written objective line talks to the NPC.
		let seed = "step Shen'dar\n  accept 93461\n  complete 93461\n  turnin 93461\n";
		let places = json!({ "places": [
			{ "id": "703-a", "quest": 93461, "objective": 1, "write": true },
			{ "id": "703-b", "quest": 93461, "objective": 2, "write": true }
		] });
		let (out, rows) = run_on(seed, places, json!({}), &[], json!([{ "type": "talk", "id": 251903 }, { "type": "talk", "id": 254089 }]));
		assert_eq!(out, "step Shen'dar\n  accept 93461\n  talk 251903 quest 93461.1\n  talk 254089 quest 93461.2\n  turnin 93461\n");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
	}

	#[test]
	fn kill_lines_of_talk_objectives_become_talks_and_lines_the_game_does_not_count_go() {
		// #859: lines written before the data knew (a kill labelled "Talk to", one with its own
		// text) follow the data's talks; a kill line past the quest's last objective (a credit the
		// game never counts, The Cult of the Damned's Darkhounds) goes.
		let seed = "step Shen'dar\n  accept 93461\n  kill 251903 quest 93461.1 \"Talk to Rathiril Sunlance\" -- Upstairs\n  kill 254089 quest 93461.2 \"Tell her you're ready\" @43.05,43.3 map 2521 live\n  kill 1547 quest 93461.3           -- Darkhounds\n  turnin 93461\n";
		let (out, rows) = run_on(seed, json!({}), json!({}), &[], json!([{ "type": "talk", "id": 251903 }, { "type": "talk", "id": 254089 }]));
		assert_eq!(out, "step Shen'dar\n  accept 93461\n  talk 251903 quest 93461.1 -- Upstairs\n  talk 254089 quest 93461.2 \"Tell her you're ready\" @43.05,43.3 map 2521 live\n  turnin 93461\n");
		assert!(rows.is_empty(), "{rows:?}");
		// Kill objectives keep their kill lines.
		let kills = "step Shen'dar\n  kill 251903 quest 93461.1\n  kill 254089 quest 93461.2\n";
		assert_eq!(run(kills, json!({}), json!({}), &[]).0, kills);
		// An along step left with no goal goes; one with a label stays.
		let along = "step Hadric\n  accept 93461\n\nstep Darkhounds on the way\n  along until q1\n  kill 1547 quest 93461.3\n\nstep Farm\n  label q1\n  kill 1547 quest 93461.3 @68.4,57.8 map 1420\n\nstep Back\n  turnin 93461\n";
		let (out, _) = run_on(along, json!({}), json!({}), &[], json!([{ "type": "kill", "id": 267006 }, { "type": "kill", "id": 275437 }]));
		assert_eq!(out, "step Hadric\n  accept 93461\n\nstep Farm\n  label q1\n\nstep Back\n  turnin 93461\n");
	}

	#[test]
	fn a_written_talk_goes_in_the_objectives_order() {
		// #859, Desperate Times: the step had Valennia's and Elaadrin's lines; Ayessa's, written for
		// her place, goes between them (the game reveals Elaadrin's only after hers), and with every
		// objective on a line the bare complete goes.
		let seed = "step Desperate Times\n  kill 252383 quest 93461.1           -- Upstairs\n  kill 252475 quest 93461.3\n  complete 93461 @59.15,79.73 map 2521 live -- Rally them\n  turnin 93461\n";
		let places = json!({ "places": [
			{ "id": "859-ayessa", "quest": 93461, "objective": 2, "write": true, "at": { "map": 2521, "x": 59.15, "y": 79.73, "frame": "live" } }
		] });
		let talks = json!([{ "type": "talk", "id": 252383 }, { "type": "talk", "id": 251968 }, { "type": "talk", "id": 252475 }]);
		let (out, rows) = run_on(seed, places, json!({}), &[], talks);
		assert_eq!(
			out,
			"step Desperate Times\n  talk 252383 quest 93461.1           -- Upstairs\n  talk 251968 quest 93461.2 @59.15,79.73 map 2521 live\n  talk 252475 quest 93461.3\n  turnin 93461\n"
		);
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
	}

	#[test]
	fn a_talk_objective_the_data_counts_as_a_kill_reads_talk_to() {
		// Visur's report (#802): Welcome to Shen'dar Village's "Speak with" objectives were written as
		// bare kills ("Kill Coriella Calmbreeze"); the label goes on the written line, before its point.
		let seed = "step Shen'dar\n  accept 93461\n  complete 93461                 -- Speak with both\n  turnin 93461\n";
		let places = json!({ "places": [
			{ "id": "703-a", "quest": 93461, "objective": 1, "write": true, "label": "Talk to Rathiril Sunlance" },
			{ "id": "703-b", "quest": 93461, "objective": 2, "write": true, "label": "Talk to Coriella Calmbreeze", "at": { "map": 2521, "x": 43.05, "y": 43.3, "frame": "live" } }
		] });
		let (out, rows) = run(seed, places.clone(), json!({}), &[]);
		assert_eq!(out, "step Shen'dar\n  accept 93461\n  kill 251903 quest 93461.1 \"Talk to Rathiril Sunlance\"\n  kill 254089 quest 93461.2 \"Talk to Coriella Calmbreeze\" @43.05,43.3 map 2521 live\n  turnin 93461\n");
		assert!(rows.iter().all(|r| r.state == "applied"), "{rows:?}");
		let (again, rows) = run(&out, places.clone(), json!({}), &[]);
		assert_eq!(again, out);
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
		// A guide written before the label: the label joins the line; a different label is replaced.
		let old = "step Shen'dar\n  kill 251903 quest 93461.1           -- Rathiril\n  kill 254089 quest 93461.2 \"Coriella\" @43.05,43.3 map 2521 live\n";
		let (out, _) = run(old, places, json!({}), &[]);
		assert_eq!(
			out,
			"step Shen'dar\n  kill 251903 quest 93461.1 \"Talk to Rathiril Sunlance\"           -- Rathiril\n  kill 254089 quest 93461.2 \"Talk to Coriella Calmbreeze\" @43.05,43.3 map 2521 live\n"
		);
	}

	#[test]
	fn two_records_on_one_anchor_conflict() {
		let places = json!({ "places": [
			{ "id": "a", "quest": 3505, "objective": 1, "at": { "map": 1447, "x": 59.53, "y": 31.47 } },
			{ "id": "b", "quest": 3505, "objective": 1, "at": { "map": 1447, "x": 60.0, "y": 30.0 } }
		] });
		let (out, rows) = run(SEED, places, json!({}), &[]);
		assert_eq!(out, SEED);
		assert!(rows.iter().all(|r| r.state == "conflicting"), "{rows:?}");
	}

	#[test]
	fn an_early_take_lists_the_quest_on_the_way_to_its_own_step() {
		// petllama (#798): a level 5 player walks past Gordo from Calvin to Brill; the route meets him
		// later. An along step after Calvin's lists Gordo's Task until its own step, for level 5 and up.
		let seed = "step Calvin Montague\n  accept 8\n\nstep Brill\n  turnin 8\n\n# ---- Brill\n\nstep Gordo\n  tip Gordo walks the road.\n  accept 5481\n  collect 12737 quest 5481.1          -- Gloom Weed\n\nstep Brill\n  turnin 5481\n";
		let fixes = json!({ "fixes": [
			{ "id": "674-gordo-tip", "at": { "quest": 5481, "goal": "accept" }, "tip": "Gordo walks the road." },
			{ "id": "798", "at": { "quest": 5481, "goal": "accept" }, "early": { "after": { "quest": 8, "goal": "accept" }, "title": "Gordo on the road to Brill", "when": "level>=5", "tip": "Take Gordo's Task if you pass him." } }
		] });
		let (out, rows) = run(seed, json!({}), fixes.clone(), &[]);
		assert_eq!(
			out,
			"step Calvin Montague\n  accept 8\n\nstep Gordo on the road to Brill\n  along until q5481\n  when level>=5\n  tip Take Gordo's Task if you pass him.\n  accept 5481\n  collect 12737 quest 5481.1\n\nstep Brill\n  turnin 8\n\n# ---- Brill\n\nstep Gordo\n  label q5481\n  tip Gordo walks the road.\n  accept 5481\n  collect 12737 quest 5481.1          -- Gloom Weed\n\nstep Brill\n  turnin 5481\n"
		);
		let st: Vec<(&str, &str)> = rows.iter().map(|r| (r.id.as_str(), r.state.as_str())).collect();
		assert_eq!(st, [("674-gordo-tip", "redundant"), ("798", "applied")]);
		let (again, rows) = run(&out, json!({}), fixes, &[]);
		assert_eq!(again, out, "applied again: nothing left to do, the early step's own tip kept");
		assert!(rows.iter().all(|r| r.state == "redundant"), "{rows:?}");
	}

	#[test]
	fn along_false_is_applied_and_listed_for_the_engine() {
		let fixes = json!({ "fixes": [
			{ "id": "621-oats", "at": { "quest": 99141, "goal": "objective", "objective": 3 }, "along": false, "issue": 621 },
			{ "id": "other-side", "at": { "quest": 3505, "goal": "objective", "objective": 1 }, "along": false, "faction": "Alliance" }
		] });
		let (out, rows) = run(SEED, json!({}), fixes.clone(), &[3505, 99141]);
		assert_eq!(out, SEED, "no line changes");
		let st: Vec<(&str, &str)> = rows.iter().map(|r| (r.id.as_str(), r.state.as_str())).collect();
		assert_eq!(st, vec![("621-oats", "applied"), ("other-side", "not for this start")]);
		let recs = Records { places: None, guide_fixes: Some(&fixes) };
		assert_eq!(no_along(&recs, Some("Horde")).into_iter().collect::<Vec<_>>(), vec![(99141, 3)]);
	}

	#[test]
	fn a_background_objective_is_listed_on_the_way_to_its_hand_in_with_a_finish_step_before_it() {
		// #1135: the Plainstrider Beaks (about one in four plainstriders, ~27 kills, plainstriders all over
		// the Barrens) were a step of their own; they are worked on the way until the hand-in, with a
		// finish step for whoever is still short and a word in the steps that pass plainstriders.
		let seed = "guide forever/a\nzone The Barrens\n\nstep The Crossroads\n  accept 844\n  accept 869\n\nstep Raptors\n  tip Raptors.\n  collect 5062 quest 869.1\n  collect 5087 quest 844.1 @53.0,23.7\n\nstep Razormane camp\n  goto 55.0,26.0 \"Razormane camp\"\n  kill 3267 quest 871.1\n\nstep The Crossroads\n  turnin 844\n  accept 845\n";
		let fixes = json!({ "fixes": [{ "id": "1135-beaks", "at": { "quest": 844, "goal": "objective", "objective": 1 }, "background": {
			"title": "Plainstrider Beaks as you go", "tip": "Plainstriders roam the whole Barrens.", "mobs": [3244], "mention": "Plainstriders here count for the beaks.",
			"finish": { "title": "Finish the beaks", "tip": "Plainstriders north of town.", "map": 1413, "x": 53.4, "y": 26.5 }
		}, "issue": 1135 }] });
		let quest: crate::input::Quest = serde_json::from_value(json!({ "objectives": [{ "type": "item", "id": 5087, "count": 7 }] })).unwrap();
		let strider: crate::input::Entity = serde_json::from_value(json!({ "name": "Greater Plainstrider", "spawns": { "1413": { "pts": [[55.2, 26.5], [80.0, 80.0]] } } })).unwrap();
		let data = Data { quests: BTreeMap::from([(844, quest)]), npcs: BTreeMap::from([(3244, strider)]), ..Default::default() };
		let go = |text: &str| {
			let mut tree = BTreeMap::from([("forever/a.guide".to_string(), text.to_string())]);
			let rows = apply(&mut tree, &["forever/a.guide".into()], &HashSet::new(), Some("Horde"), Records { places: None, guide_fixes: Some(&fixes) }, Some(&data));
			(tree["forever/a.guide"].clone(), rows)
		};
		let (out, rows) = go(seed);
		assert_eq!(
			out,
			"guide forever/a\nzone The Barrens\n\nstep The Crossroads\n  accept 844\n  accept 869\n\nstep Plainstrider Beaks as you go\n  along until q844\n  background\n  tip Plainstriders roam the whole Barrens.\n  collect 5087 quest 844.1\n\nstep Raptors\n  tip Raptors.\n  collect 5062 quest 869.1\n\nstep Razormane camp\n  tip Plainstriders here count for the beaks.\n  goto 55.0,26.0 \"Razormane camp\"\n  kill 3267 quest 871.1\n\nstep Finish the beaks\n  when !has 5087 x7\n  tip Plainstriders north of town.\n  collect 5087 quest 844.1 @53.4,26.5 map 1413 era\n\nstep The Crossroads\n  label q844\n  turnin 844\n  accept 845\n"
		);
		assert_eq!(rows.iter().map(|r| r.state.as_str()).collect::<Vec<_>>(), ["applied"]);
		let (again, rows) = go(&out);
		assert_eq!(again, out, "applied again: nothing left to do");
		assert_eq!(rows.iter().map(|r| r.state.as_str()).collect::<Vec<_>>(), ["redundant"]);
	}

	#[test]
	fn a_work_step_a_background_objective_leaves_empty_goes_and_the_section_comment_after_it_stays() {
		// #1135: the Raptor Heads' own step held only the heads and its tips.
		let seed = "guide forever/a\nzone The Barrens\n\nstep The Crossroads\n  accept 869\n\nstep The Barrens: kill these as you meet them\n  tip Raptors roam the plains.\n  collect 5062 quest 869.1\n\n# ---- East\n\nstep Echeyakee\n  goto 55.8,17.1\n\nstep The Crossroads\n  turnin 869\n";
		let fixes = json!({ "fixes": [{ "id": "1135-heads", "at": { "quest": 869, "goal": "objective", "objective": 1 }, "background": {
			"title": "Raptor Heads as you go", "mobs": [3255], "finish": { "title": "Finish the Raptor Heads", "map": 1413, "x": 56, "y": 15 }
		} }] });
		let quest: crate::input::Quest = serde_json::from_value(json!({ "objectives": [{ "type": "item", "id": 5062, "count": 12 }] })).unwrap();
		let data = Data { quests: BTreeMap::from([(869, quest)]), ..Default::default() };
		let mut tree = BTreeMap::from([("forever/a.guide".to_string(), seed.to_string())]);
		let rows = apply(&mut tree, &["forever/a.guide".into()], &HashSet::new(), Some("Horde"), Records { places: None, guide_fixes: Some(&fixes) }, Some(&data));
		assert_eq!(
			tree["forever/a.guide"],
			"guide forever/a\nzone The Barrens\n\nstep The Crossroads\n  accept 869\n\nstep Raptor Heads as you go\n  along until q869\n  background\n  collect 5062 quest 869.1\n\n# ---- East\n\nstep Echeyakee\n  goto 55.8,17.1\n\nstep Finish the Raptor Heads\n  when !has 5062 x12\n  collect 5062 quest 869.1 @56,15 map 1413 era\n\nstep The Crossroads\n  label q869\n  turnin 869\n"
		);
		assert_eq!(rows.iter().map(|r| r.state.as_str()).collect::<Vec<_>>(), ["applied"]);
	}

	#[test]
	fn a_races_fix_sets_who_a_quests_goals_are_for() {
		// Sully Balloo's Letter and Sara Balloo's Plea (637, 683) kept per-race filters from an old
		// export (Humans never saw 637, only Skyborne 683), though every Alliance race takes them (race
		// masks, players' recordings). Report to Gryan Stoutmantle (109): Night Elves and Skyborne take it
		// from Farmer Furlbrow, whose accept carries a list; Marshal Dughan's, in a Dwarf and Gnome step,
		// carries none and keeps it so.
		let seed = "guide forever/a\nzone Westfall\n\nstep Goldshire\n  only Dwarf,Gnome\n  accept 109\n\nstep The Jansen Stead\n  accept 109 npc 237 only Human -- Farmer Furlbrow\n\nstep The Cache of Explosives\n  accept 637 optional only Dwarf,Gnome,NightElf,Skyborne\n\nstep Historian Karnik\n  turnin 637 only Dwarf,Gnome,NightElf,Skyborne\n  accept 683 only Skyborne\n  turnin 683 only Skyborne\n";
		let fixes = json!({ "fixes": [
			{ "id": "balloo-637", "faction": "Alliance", "at": { "quest": 637, "goal": "quest" }, "races": "all" },
			{ "id": "balloo-683", "faction": "Alliance", "at": { "quest": 683, "goal": "quest" }, "races": "all" },
			{ "id": "gryan-109", "faction": "Alliance", "at": { "quest": 109, "goal": "accept" }, "races": "Human,NightElf,Skyborne" }
		] });
		let records = Records { places: None, guide_fixes: Some(&fixes) };
		let go = |text: &str| {
			let mut tree = BTreeMap::from([("forever/a.guide".to_string(), text.to_string())]);
			let rows = apply(&mut tree, &["forever/a.guide".into()], &HashSet::new(), Some("Alliance"), records, None);
			(tree["forever/a.guide"].clone(), rows.into_iter().map(|r| r.state).collect::<Vec<_>>())
		};
		let (out, states) = go(seed);
		assert_eq!(
			out,
			"guide forever/a\nzone Westfall\n\nstep Goldshire\n  only Dwarf,Gnome\n  accept 109\n\nstep The Jansen Stead\n  accept 109 npc 237 only Human,NightElf,Skyborne -- Farmer Furlbrow\n\nstep The Cache of Explosives\n  accept 637 optional\n\nstep Historian Karnik\n  turnin 637\n  accept 683\n  turnin 683\n"
		);
		assert_eq!(states, ["applied", "applied", "applied"]);
		let (again, states) = go(&out);
		assert_eq!(again, out, "applied again: nothing left to do");
		assert_eq!(states, ["redundant", "redundant", "redundant"]);
		// The last pass on every written guide does the same, for its side only.
		assert_eq!(apply_races(seed, &records, Some("Alliance")), out);
		assert_eq!(apply_races(seed, &records, Some("Horde")), seed);
		// A class in the list stays; a list left empty goes with its `only`.
		assert_eq!(with_races("  turnin 1786 only Human,Paladin -- Henze Faulk", None).as_deref(), Some("  turnin 1786 only Paladin -- Henze Faulk"));
		assert_eq!(with_races("  train class only Paladin", None), None);
	}

	/// The guide fix records `fixes` on the files `texts` (path, text) for an Alliance start. -> the
	/// files as written, and each record's state.
	fn fix_all(texts: &[(&str, &str)], fixes: &Value) -> (Vec<String>, Vec<String>) {
		let mut tree: BTreeMap<String, String> = texts.iter().map(|(f, t)| (f.to_string(), t.to_string())).collect();
		let files: Vec<String> = texts.iter().map(|(f, _)| f.to_string()).collect();
		let rows = apply(&mut tree, &files, &HashSet::new(), Some("Alliance"), Records { places: None, guide_fixes: Some(fixes) }, None);
		(files.iter().map(|f| tree[f].clone()).collect(), rows.into_iter().map(|r| r.state).collect())
	}

	#[test]
	fn a_follows_fix_puts_a_goal_right_after_another() {
		// The last Darkshire stop: Commander Althea's optional hand-in (227, the town hall) sat between
		// Sirra Von'Indi's goals (the house behind it), so the stop went town hall, Sirra, town hall,
		// Sirra; after Ello's hand-in (252) it goes with Althea's own (58), town hall once.
		let seed = "guide forever/a\nzone Duskwood\n\nstep Back to Darkshire\n  turnin 251                              -- Sirra Von'Indi\n  accept 227 optional\n  turnin 227 optional                         -- Commander Althea Ebonlocke\n  turnin 96138 optional                   -- Sirra Von'Indi\n  accept 252\n  turnin 252                              -- Lord Ello Ebonlocke\n  turnin 58                               -- Commander Althea Ebonlocke\n\nstep Raven Hill\n  turnin 7\n\nstep Viktori Prism'Antras\n  turnin 8\n";
		let fixes = json!({ "fixes": [
			{ "id": "althea-227", "at": { "quest": 227, "goal": "turnin" }, "follows": { "quest": 252, "goal": "turnin" } },
			{ "id": "raven-7", "at": { "quest": 7, "goal": "turnin" }, "follows": { "quest": 8, "goal": "turnin" } },
			{ "id": "elsewhere", "at": { "quest": 9, "goal": "turnin" }, "follows": { "quest": 8, "goal": "turnin" } }
		] });
		let (out, states) = fix_all(&[("forever/a.guide", seed)], &fixes);
		assert_eq!(
			out[0],
			"guide forever/a\nzone Duskwood\n\nstep Back to Darkshire\n  turnin 251                              -- Sirra Von'Indi\n  accept 227 optional\n  turnin 96138 optional                   -- Sirra Von'Indi\n  accept 252\n  turnin 252                              -- Lord Ello Ebonlocke\n  turnin 227 optional                         -- Commander Althea Ebonlocke\n  turnin 58                               -- Commander Althea Ebonlocke\n\nstep Viktori Prism'Antras\n  turnin 8\n  turnin 7\n"
		);
		// (A step a goal leaves with nothing to do goes; a goal the guides lack is stale.)
		assert_eq!(states, ["applied", "applied", "stale"]);
		let (again, states) = fix_all(&[("forever/a.guide", &out[0])], &fixes);
		assert_eq!(again[0], out[0]);
		assert_eq!(states, ["redundant", "redundant", "stale"]);
	}

	#[test]
	fn split_and_step_fixes_hand_in_on_the_pass_through_a_town() {
		// Ashenvale: from Dal Bloodclaw's camp the walk to Ilkrud passes through Astranaar with Raene's
		// and Pelturas's hand-ins ready (1025, 1054, 1034); the step left them for the last Astranaar
		// stop, which the route needs only for Shindrell (1008) and the flight.
		let seed = "guide forever/a\nzone Ashenvale\n\nstep Dal Bloodclaw\n  tip Dal Bloodclaw leads the furbolgs north of Astranaar.\n  collect 5544 quest 1054                 -- Dal Bloodclaw's Skull\n\n# ---- West\n\nstep Ilkrud Magthrull\n  collect 5533 quest 973\n\nstep Astranaar\n  tip Follow the road back to Astranaar: Shindrell by the flight master, Raene in the inn.\n  turnin 1008                         -- Shindrell Swiftfire\n  turnin 1025                             -- Raene Wolfrunner\n  turnin 1054                             -- Raene Wolfrunner\n  turnin 1034                             -- Pelturas Whitemoon, inside\n  vendor nearest\n\nstep Fly to Auberdine\n  goto 34.5,48.0 \"Astranaar flight master\"\n  fly \"Auberdine\"\n";
		let fixes = json!({ "fixes": [
			{ "id": "pass-split", "at": { "quest": 1025, "goal": "turnin" }, "split": { "title": "Astranaar", "tip": "South from Dal Bloodclaw's camp, Astranaar is on the way west." } },
			{ "id": "pass-step", "at": { "quest": 1025, "goal": "turnin" }, "step": { "after": { "quest": 1054, "goal": "objective", "objective": 1 } } },
			{ "id": "last-stop-tip", "at": { "quest": 1008, "goal": "turnin" }, "tip": "Follow the road back to Astranaar: Shindrell stands by the flight master." }
		] });
		let (out, states) = fix_all(&[("forever/a.guide", seed)], &fixes);
		assert_eq!(
			out[0],
			"guide forever/a\nzone Ashenvale\n\nstep Dal Bloodclaw\n  tip Dal Bloodclaw leads the furbolgs north of Astranaar.\n  collect 5544 quest 1054                 -- Dal Bloodclaw's Skull\n\nstep Astranaar\n  tip South from Dal Bloodclaw's camp, Astranaar is on the way west.\n  turnin 1025                             -- Raene Wolfrunner\n  turnin 1054                             -- Raene Wolfrunner\n  turnin 1034                             -- Pelturas Whitemoon, inside\n  vendor nearest\n\n# ---- West\n\nstep Ilkrud Magthrull\n  collect 5533 quest 973\n\nstep Astranaar\n  tip Follow the road back to Astranaar: Shindrell stands by the flight master.\n  turnin 1008                         -- Shindrell Swiftfire\n\nstep Fly to Auberdine\n  goto 34.5,48.0 \"Astranaar flight master\"\n  fly \"Auberdine\"\n"
		);
		// (Records that move goals apply after the others: the tip record ran first.)
		assert_eq!(states, ["applied", "applied", "applied"]);
		let (again, states) = fix_all(&[("forever/a.guide", &out[0])], &fixes);
		assert_eq!(again[0], out[0]);
		assert_eq!(states, ["redundant", "redundant", "redundant"]);
	}

	#[test]
	fn step_fixes_move_and_copy_class_steps_onto_an_earlier_visit() {
		// Westfall: Thor's free flight takes every Human to Stormwind at about 13; the stop is split in
		// walking order, Human Warriors' Defensive Stance moves there from the end of the guide (its walk
		// to Ilsa Corbin goes), and Human Priests' Divine Grace is copied there with its walk (the end of
		// the guide keeps it for a Priest still carrying it). Loch Modan: Human Paladins' Henze Faulk is
		// copied from Redridge onto Loch Modan's walk east through Elwynn, its tip its own, its `when`
		// the one the record before gives the Redridge step.
		let westfall = "guide forever/w\nzone Westfall\n\nstep Osric Strang\n  only Human\n  zone Stormwind City\n  turnin 6281                                 -- Osric Strang\n  accept 6261\n  accept 399                                  -- Baros Alexston\n  turnin 6261                                 -- Dungar Longdrink\n  accept 6285\n  getfp \"Stormwind\"\n  fly \"Sentinel Hill\"\n\nstep Sentinel Hill\n  turnin 6285\n\n# ---- Stormwind and the boat\n\nstep Stormwind City\n  only Human,Warrior\n  zone Stormwind City\n  goto 80.4,59.8 \"Ilsa Corbin\" live\n\nstep Defensive Stance\n  only Human,Warrior\n  zone Stormwind City\n  accept 1638 npc 5480 only Human -- Ilsa Corbin\n  turnin 1665 only Human -- Harry Burlguard\n\nstep Stormwind City\n  only Human,Priest\n  when onquest 94774\n  zone Stormwind City\n  goto 49.5,44.6 \"High Priestess Laurena\" live\n\nstep High Priestess Laurena\n  only Human,Priest\n  zone Stormwind City\n  tip Walk to Stormwind. High Priestess Laurena is in the Cathedral of Light.\n  turnin 94774 only Human -- Divine Grace\n\nstep Boat to Auberdine\n  zone Stormwind City\n  goto 22.71,56.69 \"Boat to Auberdine\" live\n";
		let loch = "guide forever/l\nzone Elwynn Forest\n\nstep Guard Thomas\n  turnin 35                                   -- Guard Thomas, on the bridge\n\nstep Three Corners\n  zone Redridge Mountains\n  accept 20\n";
		let redridge = "guide forever/r\nzone Redridge Mountains\n\nstep Theocritus\n  accept 21\n\nstep Henze Faulk\n  only Human,Paladin\n  zone Elwynn Forest\n  tip On the road east, head north from the bridge to Stone Cairn Lake.\n  turnin 1786 only Human -- Henze Faulk\n  accept 1787 only Human\n";
		let fixes = json!({ "fixes": [
			{ "id": "baros", "at": { "quest": 399, "goal": "accept" }, "split": { "title": "Baros Alexston" } },
			{ "id": "dungar", "at": { "quest": 6261, "goal": "turnin" }, "split": { "title": "Dungar Longdrink" } },
			{ "id": "stance", "at": { "quest": 1665, "goal": "turnin" }, "step": { "after": { "quest": 6281, "goal": "turnin" } } },
			{ "id": "grace", "at": { "quest": 94774, "goal": "turnin" }, "step": { "copy": true, "way": true, "after": { "quest": 399, "goal": "accept" }, "tip": "High Priestess Laurena is in the Cathedral of Light, across Cathedral Square from Baros." } },
			{ "id": "henze-copy", "at": { "quest": 1786, "goal": "turnin", "guide": "forever/r" }, "step": { "copy": true, "guide": "forever/l", "after": { "quest": 35, "goal": "turnin" }, "tip": "From the bridge, head north to Stone Cairn Lake." } },
			{ "id": "henze-when", "at": { "quest": 1786, "goal": "turnin", "guide": "forever/r" }, "when": "onquest 1786,1787" }
		] });
		let files = [("forever/w.guide", westfall), ("forever/l.guide", loch), ("forever/r.guide", redridge)];
		let (out, states) = fix_all(&files, &fixes);
		assert_eq!(
			out[0],
			"guide forever/w\nzone Westfall\n\nstep Osric Strang\n  only Human\n  zone Stormwind City\n  turnin 6281                                 -- Osric Strang\n  accept 6261\n\nstep Defensive Stance\n  only Human,Warrior\n  zone Stormwind City\n  accept 1638 npc 5480 only Human -- Ilsa Corbin\n  turnin 1665 only Human -- Harry Burlguard\n\nstep Baros Alexston\n  only Human\n  zone Stormwind City\n  accept 399                                  -- Baros Alexston\n\nstep Stormwind City\n  only Human,Priest\n  when onquest 94774\n  zone Stormwind City\n  goto 49.5,44.6 \"High Priestess Laurena\" live\n\nstep High Priestess Laurena\n  only Human,Priest\n  zone Stormwind City\n  tip High Priestess Laurena is in the Cathedral of Light, across Cathedral Square from Baros.\n  turnin 94774 only Human -- Divine Grace\n\nstep Dungar Longdrink\n  only Human\n  zone Stormwind City\n  turnin 6261                                 -- Dungar Longdrink\n  accept 6285\n  getfp \"Stormwind\"\n  fly \"Sentinel Hill\"\n\nstep Sentinel Hill\n  turnin 6285\n\n# ---- Stormwind and the boat\n\nstep Stormwind City\n  only Human,Priest\n  when onquest 94774\n  zone Stormwind City\n  goto 49.5,44.6 \"High Priestess Laurena\" live\n\nstep High Priestess Laurena\n  only Human,Priest\n  zone Stormwind City\n  tip Walk to Stormwind. High Priestess Laurena is in the Cathedral of Light.\n  turnin 94774 only Human -- Divine Grace\n\nstep Boat to Auberdine\n  zone Stormwind City\n  goto 22.71,56.69 \"Boat to Auberdine\" live\n"
		);
		assert_eq!(
			out[1],
			"guide forever/l\nzone Elwynn Forest\n\nstep Guard Thomas\n  turnin 35                                   -- Guard Thomas, on the bridge\n\nstep Henze Faulk\n  only Human,Paladin\n  zone Elwynn Forest\n  when onquest 1786,1787\n  tip From the bridge, head north to Stone Cairn Lake.\n  turnin 1786 only Human -- Henze Faulk\n  accept 1787 only Human\n\nstep Three Corners\n  zone Redridge Mountains\n  accept 20\n"
		);
		assert!(out[2].contains("step Henze Faulk\n  only Human,Paladin\n  zone Elwynn Forest\n  when onquest 1786,1787\n  tip On the road east"), "{}", out[2]);
		// (The `when` ran before the records that move steps.)
		assert_eq!(states, ["applied"; 6]);
		let files2: Vec<(&str, &str)> = files.iter().zip(&out).map(|((f, _), t)| (*f, t.as_str())).collect();
		let (again, states) = fix_all(&files2, &fixes);
		assert_eq!(again, out);
		assert_eq!(states, ["redundant"; 6]);
	}

	#[test]
	fn a_way_fix_moves_the_end_of_the_walk_to_a_step() {
		// The walk from Tarren Mill to Sorrow Hill ended in the middle of the Alliance's Chillwind Camp
		// (43.0,83.5); it ends at Sorrow Hill itself. A goal with no walk right before its step is stale.
		let seed = "guide forever/a\nzone Hillsbrad Foothills\n\nstep Fly to Tarren Mill\n  fly \"Tarren Mill\"\n  zone Hillsbrad Foothills\n\nstep Western Plaguelands\n  zone Western Plaguelands\n  goto 43.0,83.5 \"Western Plaguelands\"\n\nstep Sorrow Hill\n  turnin 5152                         -- Marlene Redpath, upstairs\n\nstep Chromie\n  turnin 5153\n";
		let fixes = json!({ "fixes": [
			{ "id": "sorrow-hill", "at": { "quest": 5152, "goal": "turnin" }, "way": { "at": { "map": 1422, "x": 49.2, "y": 78.6, "frame": "era" }, "label": "Sorrow Hill", "title": "To Sorrow Hill" } },
			{ "id": "no-walk", "at": { "quest": 5153, "goal": "turnin" }, "way": { "at": { "map": 1422, "x": 1, "y": 1 } } }
		] });
		let (out, states) = fix_all(&[("forever/a.guide", seed)], &fixes);
		assert_eq!(
			out[0],
			"guide forever/a\nzone Hillsbrad Foothills\n\nstep Fly to Tarren Mill\n  fly \"Tarren Mill\"\n  zone Hillsbrad Foothills\n\nstep To Sorrow Hill\n  zone Western Plaguelands\n  goto 49.2,78.6 map 1422 era \"Sorrow Hill\"\n\nstep Sorrow Hill\n  turnin 5152                         -- Marlene Redpath, upstairs\n\nstep Chromie\n  turnin 5153\n"
		);
		assert_eq!(states, ["applied", "stale"]);
		let (again, states) = fix_all(&[("forever/a.guide", &out[0])], &fixes);
		assert_eq!(again[0], out[0]);
		assert_eq!(states, ["redundant", "stale"]);
	}

	#[test]
	fn a_way_fix_holds_a_class_walk_for_whoever_carries_the_quest() {
		// Human Priests walked to High Priestess Laurena in Stormwind's cathedral with or without Divine
		// Grace (94774) in their log; the walk is only for whoever carries it, on both visits that have
		// it. A walk that already has the condition keeps one.
		let seed = "guide forever/a\nzone Westfall\n\nstep Stormwind City\n  only Human,Priest\n  zone Stormwind City\n  goto 49.5,44.6 \"High Priestess Laurena\" live\n\nstep High Priestess Laurena\n  only Human,Priest\n  turnin 94774 only Human -- Divine Grace\n\nstep Sentinel Hill\n  turnin 109\n\nstep Stormwind City\n  only Human,Priest\n  when onquest 94774\n  zone Stormwind City\n  goto 49.5,44.6 \"High Priestess Laurena\" live\n\nstep High Priestess Laurena\n  only Human,Priest\n  turnin 94774 only Human -- Divine Grace\n";
		let fixes = json!({ "fixes": [
			{ "id": "laurena-walk", "faction": "Alliance", "at": { "quest": 94774, "goal": "turnin" }, "way": { "when": "onquest 94774" } }
		] });
		let (out, states) = fix_all(&[("forever/a.guide", seed)], &fixes);
		assert_eq!(out[0], seed.replacen("  only Human,Priest\n  zone Stormwind City", "  only Human,Priest\n  when onquest 94774\n  zone Stormwind City", 1));
		assert_eq!(states, ["applied"]);
		let (again, states) = fix_all(&[("forever/a.guide", &out[0])], &fixes);
		assert_eq!(again[0], out[0]);
		assert_eq!(states, ["redundant"]);
	}

	#[test]
	fn a_way_fix_keeps_the_door_before_a_hand_in_a_step_of_its_own() {
		// #4467: the compiler makes a leveling step of places only a hidden via; the druids' building's south
		// door before Mathrengyl, upstairs where the walking maps have no way, stays a step (`keep door`), for
		// whoever it is for, after its `only` line. A door already kept is left as it is.
		let seed = "guide forever/a\nzone Darnassus\n\nstep Darnassus\n  only NightElf,Druid\n  zone Darnassus\n  goto 35.8,11.6 \"Mathrengyl Bearwalker\"\n\nstep Mathrengyl Bearwalker\n  only Druid\n  turnin 5061\n";
		let fixes = json!({ "fixes": [
			{ "id": "enclave-door", "at": { "quest": 5061, "goal": "turnin" }, "way": { "keep": { "kind": "door", "reason": "the walking maps have no way up inside the druids' building: its south door first (#1338)" } } }
		] });
		let (out, states) = fix_all(&[("forever/a.guide", seed)], &fixes);
		assert_eq!(
			out[0],
			seed.replacen("  only NightElf,Druid\n", "  only NightElf,Druid\n  keep door the walking maps have no way up inside the druids' building: its south door first (#1338)\n", 1)
		);
		assert_eq!(states, ["applied"]);
		let (again, states) = fix_all(&[("forever/a.guide", &out[0])], &fixes);
		assert_eq!(again[0], out[0]);
		assert_eq!(states, ["redundant"]);
	}

	#[test]
	fn a_levels_fix_raises_a_guides_top_level() {
		// Players leave Hillsbrad & Arathi at 33 while the route ends it at 32: the header says 29-33, so
		// the guide window does not call it outgrown a level early. A top at or under the route's leaves
		// the header; a guide not written here is not this start's.
		let seed = "guide forever/a\ntitle Hillsbrad Foothills & Arathi Highlands\nlevels 29-32\n\nstep Tarren Mill\n  accept 509\n";
		let fixes = json!({ "fixes": [
			{ "id": "top-33", "at": { "goal": "levels", "guide": "forever/a" }, "levels": { "top": 33 } },
			{ "id": "elsewhere", "at": { "goal": "levels", "guide": "forever/b" }, "levels": { "top": 40 } }
		] });
		let (out, states) = fix_all(&[("forever/a.guide", seed)], &fixes);
		assert_eq!(out[0], seed.replace("levels 29-32", "levels 29-33"));
		assert_eq!(states, ["applied", "not for this start"]);
		let low = json!({ "fixes": [{ "id": "top-31", "at": { "goal": "levels", "guide": "forever/a" }, "levels": { "top": 31 } }] });
		let (same, states) = fix_all(&[("forever/a.guide", seed)], &low);
		assert_eq!((same[0].as_str(), states), (seed, vec!["redundant".to_string()]));
	}
}
