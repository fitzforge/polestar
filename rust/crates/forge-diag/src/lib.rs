//! The report of a Polestar Diagnostics session (addon/Polestar_Diagnostics, addon/README.md): from the
//! addon's saved variables (`WTF/Account/<account>/SavedVariables/Polestar_Diagnostics.lua`), the frame times,
//! every frame of 50 ms or more with its cause, how much of those frames was Polestar, other addons or the game,
//! and each addon's slow frames and memory. `forge diag report` prints it.
//!
//! A hitch's cause is the biggest share of its frame: Polestar (its addons together), another addon by name, this
//! addon itself, or the game (the frame's time less every addon's, as the client's addon profiler measured them).
//! The game's share is named by what the player was doing: a loading screen, a zone change, a flight, a fight.
//! Garbage collection runs inside the Lua code that allocates, so it is in an addon's share; a frame where it gave
//! back a megabyte or more says so.

use polestar_recording::lua::{self, Value as Lua};
use serde_json::{Map, Value};
use std::collections::BTreeMap;
use std::fmt::Write;

/// The addon's saved variables file, under `WTF/Account/<account>/SavedVariables/`.
pub const FILE_NAME: &str = "Polestar_Diagnostics.lua";
/// The addon's folder name: its own share of a frame is named apart from Polestar's.
pub const ADDON: &str = "Polestar_Diagnostics";
/// Garbage collection worth naming in a frame: this many KB given back.
const GC_NOTED_KB: f64 = 1024.0;

/// What the report shows.
#[derive(Clone, Debug)]
pub struct Options {
	/// The session (1 = the oldest kept); None: the last.
	pub session: Option<usize>,
	/// How many of the worst hitches are listed.
	pub worst: usize,
	/// Every hitch, not only the worst.
	pub all: bool,
}

impl Default for Options {
	fn default() -> Self {
		Options { session: None, worst: 20, all: false }
	}
}

/// A Lua value as JSON: a table with the keys 1..n an array, any other an object (number keys written whole).
fn json(v: &Lua) -> Value {
	match v {
		Lua::Nil => Value::Null,
		Lua::Bool(b) => Value::Bool(*b),
		Lua::Num(n) if n.fract() == 0.0 && n.abs() < 9.0e15 => Value::from(*n as i64),
		Lua::Num(n) => serde_json::Number::from_f64(*n).map_or(Value::Null, Value::Number),
		Lua::Str(s) => Value::String(s.clone()),
		Lua::Table(t) => {
			let seq = t.iter().enumerate().all(|(i, (k, _))| matches!(k, Lua::Num(n) if *n == (i + 1) as f64));
			if seq && !t.is_empty() {
				let mut items: Vec<(f64, Value)> = t.iter().map(|(k, v)| (k.as_num().unwrap_or(0.0), json(v))).collect();
				items.sort_by(|a, b| a.0.total_cmp(&b.0));
				return Value::Array(items.into_iter().map(|(_, v)| v).collect());
			}
			let mut m = Map::new();
			for (k, v) in t {
				let key = match k {
					Lua::Str(s) => s.clone(),
					Lua::Num(n) if n.fract() == 0.0 => format!("{}", *n as i64),
					Lua::Num(n) => n.to_string(),
					Lua::Bool(b) => b.to_string(),
					_ => continue,
				};
				m.insert(key, json(v));
			}
			Value::Object(m)
		}
	}
}

/// The sessions saved in the file's text, oldest first, as JSON.
pub fn sessions(text: &str) -> Result<Vec<Value>, String> {
	let vars = lua::parse_assignments(text).map_err(|e| format!("not a saved variables file: {e}"))?;
	let db = vars.iter().find(|(n, _)| n == "PolestarDiagnosticsDB").map(|(_, v)| json(v)).ok_or("no PolestarDiagnosticsDB in it: the addon has saved nothing yet")?;
	match &db["sessions"] {
		Value::Array(a) => Ok(a.clone()),
		Value::Object(o) if o.is_empty() => Ok(vec![]),
		_ => Err("PolestarDiagnosticsDB has no sessions".into()),
	}
}

fn num(v: &Value) -> f64 {
	v.as_f64().unwrap_or(0.0)
}

/// Why a hitch happened: who had the biggest share of its frame, and what the player was doing.
#[derive(Clone, Debug, PartialEq)]
pub struct Cause {
	/// "Polestar", an addon's name, "Polestar Diagnostics", "the game", or "unknown" (no profiler).
	pub who: String,
	/// What it was doing: "loading screen", "zone change (Stormwind City)", "Polestar_Nav 40 ms", ...
	pub detail: Option<String>,
	/// Its share of the frame, ms (0 when unknown).
	pub ms: f64,
}

impl Cause {
	pub fn text(&self) -> String {
		match &self.detail {
			Some(d) => format!("{}: {d}", self.who),
			None => self.who.clone(),
		}
	}
}

/// A hitch's shares, ms: Polestar's, this addon's, each other addon's the profiler named, the other addons'
/// rest, and the game's.
#[derive(Clone, Debug, Default)]
pub struct Shares {
	pub polestar: f64,
	pub own: f64,
	pub named: Vec<(String, f64)>,
	pub other_rest: f64,
	pub game: f64,
}

impl Shares {
	pub fn others(&self) -> f64 {
		self.named.iter().map(|(_, v)| v).sum::<f64>() + self.other_rest
	}
}

/// A hitch's shares, or None when the profiler measured nothing.
pub fn shares(h: &Value) -> Option<Shares> {
	let all = h.get("all").and_then(Value::as_f64)?;
	let ms = num(&h["ms"]);
	let polestar = num(&h["ps"]);
	let own = num(&h["own"]);
	let mut named: Vec<(String, f64)> = h["top"].as_object().map(|o| o.iter().filter(|(n, _)| !n.starts_with("Polestar")).map(|(n, v)| (n.clone(), num(v))).collect()).unwrap_or_default();
	named.sort_by(|a, b| b.1.total_cmp(&a.1).then_with(|| a.0.cmp(&b.0)));
	let others = (all - polestar - own).max(0.0);
	let named_sum: f64 = named.iter().map(|(_, v)| v).sum();
	Some(Shares { polestar, own, other_rest: (others - named_sum).max(0.0), named, game: (ms - all).max(0.0) })
}

/// The map names the session's zone marks gave: uiMapID -> name.
fn map_names(s: &Value) -> BTreeMap<i64, String> {
	let mut out = BTreeMap::new();
	for m in s["marks"].as_array().into_iter().flatten() {
		if m[1] == "zone" {
			if let Some((id, name)) = m[2].as_str().and_then(|d| d.split_once(' ')) {
				if let Ok(id) = id.parse() {
					if !name.is_empty() {
						out.insert(id, name.to_string());
					}
				}
			}
		}
	}
	out
}

/// What the player was doing in a hitch's frame, as the game's share is named.
fn doing(h: &Value, maps: &BTreeMap<i64, String>) -> Option<String> {
	let on = |k: &str| h[k] == true;
	if on("load") {
		return Some("loading screen".into());
	}
	if on("zone") {
		let name = h["map"].as_i64().and_then(|m| maps.get(&m));
		return Some(name.map_or("zone change".into(), |n| format!("zone change ({n})")));
	}
	if on("fly") {
		return Some("on a flight".into());
	}
	if on("combat") {
		return Some("in a fight".into());
	}
	None
}

/// A hitch's cause.
pub fn cause(h: &Value, maps: &BTreeMap<i64, String>) -> Cause {
	let gc = num(&h["gc"]);
	let gc_note = (gc >= GC_NOTED_KB).then(|| format!("garbage collection gave back {:.1} MB", gc / 1024.0));
	let Some(sh) = shares(h) else {
		return match doing(h, maps) {
			Some(d) => Cause { who: "the game".into(), detail: Some(d), ms: 0.0 },
			None => Cause { who: "unknown".into(), detail: Some("the addon profiler was off".into()), ms: 0.0 },
		};
	};
	let mut best = ("the game".to_string(), sh.game);
	let mut consider = |who: &str, ms: f64| {
		if ms > best.1 {
			best = (who.to_string(), ms);
		}
	};
	consider("Polestar", sh.polestar);
	consider("Polestar Diagnostics", sh.own);
	for (n, v) in &sh.named {
		consider(n, *v);
	}
	consider("other addons", sh.other_rest);
	let (who, ms) = best;
	let detail = match who.as_str() {
		"the game" => doing(h, maps),
		"Polestar" => {
			// Polestar's busiest addons apart from the main one, when they show.
			let mut parts: Vec<(String, f64)> =
				h["top"].as_object().map(|o| o.iter().filter(|(n, _)| n.starts_with("Polestar_") && n.as_str() != ADDON).map(|(n, v)| (n.clone(), num(v))).collect()).unwrap_or_default();
			parts.sort_by(|a, b| b.1.total_cmp(&a.1));
			let mut notes: Vec<String> = parts.iter().map(|(n, v)| format!("{n} {v:.0} ms")).collect();
			notes.extend(gc_note);
			(!notes.is_empty()).then(|| notes.join(", "))
		}
		_ => gc_note,
	};
	Cause { who, detail, ms }
}

/// "1,234,567".
fn thousands(n: u64) -> String {
	let s = n.to_string();
	let mut out = String::new();
	for (i, c) in s.chars().enumerate() {
		if i > 0 && (s.len() - i).is_multiple_of(3) {
			out.push(',');
		}
		out.push(c);
	}
	out
}

/// Seconds into the session as "m:ss" or "h:mm:ss".
fn clock(t: f64) -> String {
	let t = t.max(0.0) as u64;
	if t >= 3600 {
		format!("{}:{:02}:{:02}", t / 3600, t / 60 % 60, t % 60)
	} else {
		format!("{}:{:02}", t / 60, t % 60)
	}
}

fn seconds(ms: f64) -> String {
	if ms >= 10_000.0 {
		format!("{:.0} s", ms / 1000.0)
	} else {
		format!("{:.1} s", ms / 1000.0)
	}
}

fn mb(kb: f64) -> String {
	if kb >= 1024.0 * 1024.0 {
		format!("{:.1} GB", kb / 1024.0 / 1024.0)
	} else {
		format!("{:.1} MB", kb / 1024.0)
	}
}

/// A hitch's events, the most first: "QUEST_LOG_UPDATE x3, BAG_UPDATE".
fn events(h: &Value) -> String {
	let mut ev: Vec<(String, u64)> = h["ev"].as_object().map(|o| o.iter().map(|(k, v)| (k.clone(), v.as_u64().unwrap_or(1))).collect()).unwrap_or_default();
	ev.sort_by(|a, b| b.1.cmp(&a.1).then_with(|| a.0.cmp(&b.0)));
	let mut parts: Vec<String> = ev.iter().map(|(k, n)| if *n > 1 { format!("{k} x{n}") } else { k.clone() }).collect();
	if let Some(more) = h["evMore"].as_u64() {
		parts.push(format!("{more} more"));
	}
	parts.join(", ")
}

/// The report of a session of the file's text.
pub fn report(text: &str, opts: &Options) -> Result<String, String> {
	let all = sessions(text)?;
	if all.is_empty() {
		return Err("no session saved yet: play with the addon on, then /reload or log out".into());
	}
	let n = opts.session.unwrap_or(all.len());
	if n == 0 || n > all.len() {
		let kept = if all.len() == 1 { "there is one session".to_string() } else { format!("there are {} sessions (1 to {})", all.len(), all.len()) };
		return Err(format!("{kept}: no session {n}"));
	}
	Ok(session_report(&all[n - 1], n, all.len(), opts))
}

/// The report of one session (`n` of `of`).
pub fn session_report(s: &Value, n: usize, of: usize, opts: &Options) -> String {
	let mut out = String::new();
	let hitch_ms = s["hitchMs"].as_f64().unwrap_or(50.0);
	let frames = num(&s["frames"]);
	let secs = num(&s["seconds"]);
	let minutes = (secs / 60.0).max(1.0 / 60.0);
	let started = s["start"].as_i64().map(utc).unwrap_or_default();
	let polestar = s["polestar"].as_str().map(|v| format!(", Polestar {v}")).unwrap_or_default();
	let _ = writeln!(out, "Polestar Diagnostics, session {n} of {of}: {started} UTC, {} min {} s, client {}{polestar}", secs as u64 / 60, secs as u64 % 60, s["client"].as_str().unwrap_or("?"));
	if s.get("stop").is_none() {
		let _ = writeln!(out, "(This session did not end with a logout or a /reload: its last minutes, the addons' memory and slow-frame counts are missing.)");
	}
	if s["profiler"] != true {
		let _ = writeln!(out, "The client's addon profiler was off: no frame says which addon took its time.");
	}

	// Frames.
	let hist: Vec<f64> = s["hist"].as_array().map(|a| a.iter().map(num).collect()).unwrap_or_default();
	let bounds: Vec<f64> = s["bounds"].as_array().map(|a| a.iter().map(num).collect()).unwrap_or_default();
	let hitches: Vec<&Value> = s["hitches"].as_array().map(|a| a.iter().collect()).unwrap_or_default();
	let dropped = num(&s["dropped"]) as u64;
	let over = hitches.len() as u64 + dropped;
	let _ = writeln!(
		out,
		"\nFrames: {}, {:.1} a second on average; {} of {hitch_ms:.0} ms or more{}.",
		thousands(frames as u64),
		if secs > 0.0 { frames / secs } else { 0.0 },
		thousands(over),
		if frames > 0.0 && over > 0 { format!(" (1 in {})", thousands((frames / over as f64).round() as u64)) } else { String::new() }
	);
	if !hist.is_empty() && frames > 0.0 {
		let mut parts = vec![];
		for (i, c) in hist.iter().enumerate() {
			if *c == 0.0 {
				continue;
			}
			let label = match (i.checked_sub(1).and_then(|j| bounds.get(j)), bounds.get(i)) {
				(None, Some(hi)) => format!("under {hi:.0} ms"),
				(Some(lo), Some(hi)) => format!("{lo:.0}-{hi:.0} ms"),
				(Some(lo), None) => format!("{lo:.0} ms or more"),
				(None, None) => "all".into(),
			};
			parts.push(format!("{label} {}", thousands(*c as u64)));
		}
		let _ = writeln!(out, "  {}", parts.join(", "));
	}
	let _ = writeln!(
		out,
		"Lua heap: {} at its peak; {} made and {} given back by garbage collection ({} a minute).",
		mb(num(&s["peakKB"])),
		mb(num(&s["allocKB"])),
		mb(num(&s["freedKB"])),
		mb(num(&s["freedKB"]) / minutes)
	);
	let _ = writeln!(out, "Polestar Diagnostics' own work: {:.2} ms a minute ({:.4} ms a frame).", num(&s["own"]) / minutes, if frames > 0.0 { num(&s["own"]) / frames } else { 0.0 });

	// Hitches by cause.
	let maps = map_names(s);
	let causes: Vec<Cause> = hitches.iter().map(|h| cause(h, &maps)).collect();
	if !hitches.is_empty() {
		let total: f64 = hitches.iter().map(|h| num(&h["ms"])).sum();
		let slow = hitches.iter().filter(|h| num(&h["ms"]) >= 100.0).count();
		let _ = writeln!(out, "\nFrames of {hitch_ms:.0} ms or more: {} ({slow} of 100 ms or more), {} in all. Their causes:", hitches.len(), seconds(total));
		let mut by: BTreeMap<String, (usize, BTreeMap<String, usize>)> = BTreeMap::new();
		for c in &causes {
			let e = by.entry(c.who.clone()).or_default();
			e.0 += 1;
			if c.who == "the game" {
				let kind = c.detail.as_deref().map_or("other", |d| d.split(" (").next().unwrap_or(d));
				*e.1.entry(kind.to_string()).or_default() += 1;
			}
		}
		let mut order: Vec<_> = by.into_iter().collect();
		order.sort_by(|a, b| b.1 .0.cmp(&a.1 .0).then_with(|| a.0.cmp(&b.0)));
		for (who, (count, kinds)) in order {
			let detail = if kinds.is_empty() {
				String::new()
			} else {
				let mut k: Vec<_> = kinds.into_iter().collect();
				k.sort_by(|a, b| b.1.cmp(&a.1).then_with(|| a.0.cmp(&b.0)));
				format!(" ({})", k.iter().map(|(n, c)| format!("{n} {c}")).collect::<Vec<_>>().join(", "))
			};
			let _ = writeln!(out, "  {who}: {count}{detail}");
		}
		if dropped > 0 {
			let _ = writeln!(out, "  and {} lighter ones the addon did not keep (it keeps the worst {})", thousands(dropped), hitches.len());
		}
		// Time in those frames.
		let mut ps = 0.0;
		let mut own = 0.0;
		let mut game = 0.0;
		let mut others: BTreeMap<String, f64> = BTreeMap::new();
		let mut other_rest = 0.0;
		let mut measured = 0;
		for h in &hitches {
			if let Some(sh) = shares(h) {
				measured += 1;
				ps += sh.polestar;
				own += sh.own;
				game += sh.game;
				other_rest += sh.other_rest;
				for (n, v) in sh.named {
					*others.entry(n).or_default() += v;
				}
			}
		}
		if measured > 0 {
			let mut named: Vec<_> = others.into_iter().collect();
			named.sort_by(|a, b| b.1.total_cmp(&a.1).then_with(|| a.0.cmp(&b.0)));
			let other_total: f64 = named.iter().map(|(_, v)| v).sum::<f64>() + other_rest;
			let list: Vec<String> = named.iter().take(5).map(|(n, v)| format!("{n} {}", seconds(*v))).collect();
			let _ = writeln!(
				out,
				"Their time: the game {}, Polestar {}, other addons {}{}, Polestar Diagnostics {}.",
				seconds(game),
				seconds(ps),
				seconds(other_total),
				if list.is_empty() { String::new() } else { format!(" ({})", list.join(", ")) },
				seconds(own)
			);
		}

		// The worst.
		let mut idx: Vec<usize> = (0..hitches.len()).collect();
		if !opts.all {
			idx.sort_by(|&a, &b| num(&hitches[b]["ms"]).total_cmp(&num(&hitches[a]["ms"])).then(a.cmp(&b)));
			idx.truncate(opts.worst);
		}
		let _ = writeln!(out, "\n{}", if opts.all { "Every one, in order:".to_string() } else { format!("The worst {}:", idx.len()) });
		let _ = writeln!(out, "  {:>8}  {:>6}  {:<44} {:>8} {:>8} {:>8}  events", "at", "ms", "cause", "Polestar", "addons", "game");
		for i in idx {
			let h = hitches[i];
			let sh = shares(h);
			let col = |v: Option<f64>| v.map_or("-".to_string(), |v| format!("{v:.0}"));
			let _ = writeln!(
				out,
				"  {:>8}  {:>6.0}  {:<44} {:>8} {:>8} {:>8}  {}",
				clock(num(&h["t"])),
				num(&h["ms"]),
				causes[i].text(),
				col(sh.as_ref().map(|s| s.polestar)),
				col(sh.as_ref().map(Shares::others)),
				col(sh.as_ref().map(|s| s.game)),
				events(h)
			);
		}
	}

	// Addons.
	if let Some(addons) = s["addons"].as_object() {
		let mut rows: Vec<(&String, &Value)> = addons.iter().collect();
		let o = |a: &Value, k: &str| num(&a["over"][k]);
		rows.sort_by(|a, b| o(b.1, "50").total_cmp(&o(a.1, "50")).then_with(|| num(&b.1["kbMax"]).total_cmp(&num(&a.1["kbMax"]))).then_with(|| a.0.cmp(b.0)));
		let _ = writeln!(out, "\nAddons: frames over 50 / 100 / 500 ms in the session, then memory at the start, the end and the highest:");
		for (name, a) in rows.iter().take(15) {
			let memory = if a.get("kb").is_some() { format!("{} -> {} ({})", mb(num(&a["kb0"])), mb(num(&a["kb"])), mb(num(&a["kbMax"]))) } else { "-".into() };
			let frames = if a.get("over").is_some() { format!("{:.0} / {:.0} / {:.0}", o(a, "50"), o(a, "100"), o(a, "500")) } else { "-".into() };
			let _ = writeln!(out, "  {:<28} {:>16}   {memory}", name, frames);
		}
		if rows.len() > 15 {
			let _ = writeln!(out, "  and {} more", rows.len() - 15);
		}
	}
	out
}

/// A Unix time as "2026-12-02 14:03".
fn utc(t: i64) -> String {
	let days = t.div_euclid(86_400);
	let secs = t.rem_euclid(86_400);
	// Civil from days (Howard Hinnant's algorithm).
	let z = days + 719_468;
	let era = z.div_euclid(146_097);
	let doe = z.rem_euclid(146_097);
	let yoe = (doe - doe / 1460 + doe / 36_524 - doe / 146_096) / 365;
	let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
	let mp = (5 * doy + 2) / 153;
	let d = doy - (153 * mp + 2) / 5 + 1;
	let m = if mp < 10 { mp + 3 } else { mp - 9 };
	let y = yoe + era * 400 + i64::from(m <= 2);
	format!("{y:04}-{m:02}-{d:02} {:02}:{:02}", secs / 3600, secs / 60 % 60)
}

#[cfg(test)]
mod tests {
	use super::*;

	#[test]
	fn dates_and_clocks_read_as_written() {
		assert_eq!(utc(1_791_000_000), "2026-10-03 04:00");
		assert_eq!(utc(0), "1970-01-01 00:00");
		assert_eq!(clock(65.4), "1:05");
		assert_eq!(clock(3725.0), "1:02:05");
		assert_eq!(thousands(1_234_567), "1,234,567");
	}

	#[test]
	fn a_frame_is_put_down_to_its_biggest_share() {
		let maps = BTreeMap::from([(1453, "Stormwind City".to_string())]);
		let h = |v: Value| cause(&v, &maps);
		// Questie's 70 of 120 ms over Polestar's 20 and the game's 25.
		let c = h(serde_json::json!({ "ms": 120, "all": 95, "ps": 20, "own": 0.1, "top": { "Questie": 70, "Polestar": 15, "Polestar_Nav": 5 } }));
		assert_eq!((c.who.as_str(), c.ms.round()), ("Questie", 70.0));
		// Polestar's addons together, named apart; garbage collection noted.
		let c = h(serde_json::json!({ "ms": 90, "all": 70, "ps": 60, "own": 0, "gc": 3072, "top": { "Polestar": 20, "Polestar_Nav": 40, "Questie": 10 } }));
		assert_eq!(c.text(), "Polestar: Polestar_Nav 40 ms, garbage collection gave back 3.0 MB");
		// The game: named by what the player was doing.
		let c = h(serde_json::json!({ "ms": 400, "all": 5, "ps": 3, "own": 0, "zone": true, "map": 1453 }));
		assert_eq!(c.text(), "the game: zone change (Stormwind City)");
		let c = h(serde_json::json!({ "ms": 2400, "all": 300, "ps": 280, "own": 0, "load": true, "zone": true }));
		assert_eq!(c.text(), "the game: loading screen");
		// Addons the profiler did not name in its top list are "other addons".
		let c = h(serde_json::json!({ "ms": 60, "all": 55, "ps": 2, "own": 0, "top": { "Details": 8 } }));
		assert_eq!((c.who.as_str(), c.ms.round()), ("other addons", 45.0));
		// No profiler: the game when it was loading, else unknown.
		assert_eq!(h(serde_json::json!({ "ms": 900, "load": true })).text(), "the game: loading screen");
		assert_eq!(h(serde_json::json!({ "ms": 90 })).text(), "unknown: the addon profiler was off");
	}

	#[test]
	fn a_file_with_no_session_or_another_addon_s_says_so() {
		assert!(report("PolestarRecorderDB = {}", &Options::default()).unwrap_err().contains("no PolestarDiagnosticsDB"));
		assert!(report("PolestarDiagnosticsDB = { sessions = {} }", &Options::default()).unwrap_err().contains("no session saved yet"));
		let one = "PolestarDiagnosticsDB = { sessions = { { frames = 10, seconds = 1, hitches = {} } } }";
		assert!(report(one, &Options { session: Some(2), ..Options::default() }).unwrap_err().contains("no session 2"));
		assert!(report(one, &Options::default()).unwrap().starts_with("Polestar Diagnostics, session 1 of 1"));
	}
}
