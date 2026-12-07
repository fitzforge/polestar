//! A release check over every addon folder's Lua: nothing registers an event Forever closes to addons, calls a
//! function the game refuses addon code, or calls one it refuses in combat without a combat check before it.
//! Each came from a hotfix: the combat log registered on entering a dungeon (0.4.4.1, #4862), SetRaidTarget from
//! the target button (#4201, #4449) and SetPassThroughButtons on spawn markers made in a fight (0.4.4.2, #4819).
//!
//! The lists come from Forever's own API documentation (Blizzard_APIDocumentationGenerated in the client):
//!
//! - [`FORBIDDEN_EVENTS`]: every event marked `CallbackEvent = true`. Registering one from addon code draws the
//!   game's "blocked from an action only available to the Blizzard UI" popup and registers nothing
//!   (tests/lua/wow_stub.lua fakes the same list at run time). Any string naming one fails, so an event name
//!   kept in a variable or a table is caught too.
//! - [`REFUSED`]: functions marked `HasRestrictions = true` that act on a unit or a raid mark for the player:
//!   the game refused SetRaidTarget from addon code in a fight and out of one (#4449), so no call is allowed.
//! - [`COMBAT_RESTRICTED`]: functions the game refuses addon code during combat lockdown: the script region
//!   methods marked `IsProtectedFunction = true` with `HasRestrictions = true` (SetPassThroughButtons,
//!   SetPropagateMouseClicks, SetPropagateMouseMotion), the frame's SetPropagateKeyboardInput
//!   (`HasRestrictions = true`), and the key binding functions (refused in combat, as tests/lua/stub_gamepad.lua
//!   fakes them). A call needs a combat check before it.
//!
//! A combat check is a call of InCombatLockdown, or of a function whose body makes one (found across every
//! file: `Compat.InCombat`, `QoL.Secure`, which queues its function until the fight ends, and a file's own
//! `local function combat()`), earlier in the same function. A function handed to one
//! (`QoL.Secure("key", function() ... end)`) or to the end of a fight
//! (`ns.RegisterEvent("PLAYER_REGEN_ENABLED", function() ... end)`) is checked; a handler, a timer's function or
//! a named function counts only its own checks, as it runs whenever it is called, unless it is a file's local
//! function that is only ever called, and every call of it is checked (a helper whose callers check first). A
//! call that can only run out
//! of combat for a reason the check cannot see says so on its line or the line above:
//! `-- out of combat: <why>`.

use forge_addontest::run::{addons_dir, root};
use std::collections::{BTreeSet, HashMap, HashSet};
use std::fs;
use std::path::{Path, PathBuf};

/// Every event Forever's API documentation marks `CallbackEvent = true`.
pub const FORBIDDEN_EVENTS: &[&str] = &[
	"CLASS_TALENTS_SWITCH_TO_LOADOUT_BY_INDEX",
	"CLASS_TALENTS_SWITCH_TO_LOADOUT_BY_NAME",
	"CLASS_TALENTS_SWITCH_TO_SPECIALIZATION_BY_INDEX",
	"CLASS_TALENTS_SWITCH_TO_SPECIALIZATION_BY_NAME",
	"COMBAT_LOG_APPLY_FILTER_SETTINGS",
	"COMBAT_LOG_EVENT",
	"COMBAT_LOG_EVENT_INTERNAL_UNFILTERED",
	"COMBAT_LOG_EVENT_UNFILTERED",
	"COMBAT_LOG_REFILTER_ENTRIES",
	"ENCOUNTER_STATE_CHANGED",
	"MINIMAP_PING",
	"TOOLTIP_SHOW_ITEM_COMPARISON",
];

/// Functions addon code may not call at all: raid marks and the targeting functions (`HasRestrictions = true`;
/// only the game's own buttons and macros reach them). The target button marks through its macro (`/tm`).
pub const REFUSED: &[&str] = &["SetRaidTarget", "RemoveRaidTargets", "PlaceRaidMarker", "ClearRaidMarker", "TargetUnit", "AssistUnit", "FocusUnit", "TargetToggle"];

/// Functions and frame methods the game refuses addon code in combat.
pub const COMBAT_RESTRICTED: &[&str] = &[
	"SetPassThroughButtons",
	"SetPropagateMouseClicks",
	"SetPropagateMouseMotion",
	"SetPropagateKeyboardInput",
	"SetBinding",
	"SetBindingClick",
	"SetBindingItem",
	"SetBindingMacro",
	"SetBindingSpell",
	"SetOverrideBinding",
	"SetOverrideBindingClick",
	"SetOverrideBindingItem",
	"SetOverrideBindingMacro",
	"SetOverrideBindingSpell",
	"ClearOverrideBindings",
];

/// The marker of a call that runs only out of combat for a reason the check cannot see.
const OUT_OF_COMBAT: &str = "-- out of combat:";

#[derive(Clone, Debug, PartialEq)]
enum Tok {
	Name(String),
	Str(String),
	Op(String),
	Num,
}

struct Lexed {
	toks: Vec<(Tok, usize)>,
	/// Lines carrying the out-of-combat marker.
	marked: HashSet<usize>,
}

/// The level of a long bracket opening at `at` (`[[` 0, `[==[` 2), or None.
fn long_open(b: &[u8], at: usize) -> Option<usize> {
	if b.get(at) != Some(&b'[') {
		return None;
	}
	let mut i = at + 1;
	while b.get(i) == Some(&b'=') {
		i += 1;
	}
	(b.get(i) == Some(&b'[')).then_some(i - at - 1)
}

/// From a long bracket's opening at `at` of level `level`: (its text, the index after its close).
fn long_body(b: &[u8], at: usize, level: usize) -> (String, usize) {
	let start = at + level + 2;
	let close: Vec<u8> = std::iter::once(b']').chain(std::iter::repeat_n(b'=', level)).chain(std::iter::once(b']')).collect();
	let end = b[start..].windows(close.len()).position(|w| w == close.as_slice()).map_or(b.len(), |p| start + p);
	(String::from_utf8_lossy(&b[start..end]).into_owned(), (end + close.len()).min(b.len()))
}

fn lex(src: &str) -> Lexed {
	let b = src.as_bytes();
	let (mut toks, mut marked) = (Vec::new(), HashSet::new());
	let (mut i, mut line) = (0, 1);
	let lines_in = |s: &[u8]| s.iter().filter(|&&c| c == b'\n').count();
	while i < b.len() {
		let c = b[i];
		match c {
			b'\n' => {
				line += 1;
				i += 1;
			}
			_ if c.is_ascii_whitespace() => i += 1,
			b'-' if b.get(i + 1) == Some(&b'-') => {
				if let Some(level) = long_open(b, i + 2) {
					let (_, end) = long_body(b, i + 2, level);
					line += lines_in(&b[i..end]);
					i = end;
				} else {
					let end = b[i..].iter().position(|&c| c == b'\n').map_or(b.len(), |p| i + p);
					if src[i..end].starts_with(OUT_OF_COMBAT) {
						marked.insert(line);
					}
					i = end;
				}
			}
			b'"' | b'\'' => {
				let (start, mut j, mut v) = (line, i + 1, Vec::new());
				while j < b.len() && b[j] != c && b[j] != b'\n' {
					if b[j] == b'\\' && j + 1 < b.len() {
						if b[j + 1] == b'\n' {
							line += 1;
						}
						v.push(b[j + 1]);
						j += 2;
					} else {
						v.push(b[j]);
						j += 1;
					}
				}
				toks.push((Tok::Str(String::from_utf8_lossy(&v).into_owned()), start));
				i = j + 1;
			}
			b'[' if long_open(b, i).is_some() => {
				let level = long_open(b, i).unwrap();
				let (text, end) = long_body(b, i, level);
				toks.push((Tok::Str(text), line));
				line += lines_in(&b[i..end]);
				i = end;
			}
			_ if c.is_ascii_alphabetic() || c == b'_' => {
				let end = b[i..].iter().position(|&c| !(c.is_ascii_alphanumeric() || c == b'_')).map_or(b.len(), |p| i + p);
				toks.push((Tok::Name(src[i..end].to_string()), line));
				i = end;
			}
			_ if c.is_ascii_digit() || (c == b'.' && b.get(i + 1).is_some_and(u8::is_ascii_digit)) => {
				let mut j = i + 1;
				while j < b.len() && (b[j].is_ascii_alphanumeric() || b[j] == b'.' || ((b[j] == b'-' || b[j] == b'+') && matches!(b[j - 1], b'e' | b'E'))) {
					j += 1;
				}
				toks.push((Tok::Num, line));
				i = j;
			}
			_ => {
				let three = src.get(i..i + 3).unwrap_or("");
				let two = src.get(i..i + 2).unwrap_or("");
				let op = if three == "..." {
					three
				} else if matches!(two, ".." | "==" | "~=" | "<=" | ">=") {
					two
				} else {
					&src[i..i + 1]
				};
				toks.push((Tok::Op(op.to_string()), line));
				i += op.len();
			}
		}
	}
	Lexed { toks, marked }
}

fn is_op(t: Option<&(Tok, usize)>, op: &str) -> bool {
	matches!(t, Some((Tok::Op(o), _)) if o == op)
}

fn is_name(t: Option<&(Tok, usize)>, name: &str) -> bool {
	matches!(t, Some((Tok::Name(n), _)) if n == name)
}

fn name_of(t: Option<&(Tok, usize)>) -> Option<&str> {
	match t {
		Some((Tok::Name(n), _)) => Some(n),
		_ => None,
	}
}

/// Whether the token at `i` starts a call's arguments: `(`, a string or a table constructor.
fn call_args(toks: &[(Tok, usize)], i: usize) -> bool {
	matches!(toks.get(i), Some((Tok::Op(o), _)) if o == "(" || o == "{") || matches!(toks.get(i), Some((Tok::Str(_), _)))
}

/// For a function starting at `i` that is an argument of a call (`f(a, function() end)`): the `(` opening the
/// call's arguments.
fn call_opening(toks: &[(Tok, usize)], i: usize) -> Option<usize> {
	if !(is_op(toks.get(i.checked_sub(1)?), "(") || is_op(toks.get(i - 1), ",")) {
		return None;
	}
	let mut depth = 0;
	let mut j = i - 1;
	loop {
		match &toks[j].0 {
			Tok::Op(o) if o == ")" || o == "]" || o == "}" => depth += 1,
			Tok::Op(o) if o == "(" || o == "[" || o == "{" => {
				if depth == 0 {
					let callee = j.checked_sub(1).map(|c| &toks[c].0);
					let is_call = o == "(" && matches!(callee, Some(Tok::Name(n)) if !BLOCK_KEYWORDS.contains(&n.as_str()));
					return is_call.then_some(j);
				}
				depth -= 1;
			}
			_ => {}
		}
		j = j.checked_sub(1)?;
	}
}

/// A function's scope in a file's tokens.
#[derive(Clone, Debug)]
struct Func {
	/// Its first token (the `function` keyword; 0 for the main chunk), the first of its body (after its
	/// parameters) and its last (`end`).
	start: usize,
	body: usize,
	end: usize,
	/// Passed as an argument to a call: the `(` opening that call's arguments.
	argument: Option<usize>,
	/// Its name when it has one: (`local`, the dotted name: "QoL.Secure", "combat").
	name: Option<(bool, String)>,
}

const BLOCK_KEYWORDS: &[&str] =
	&["and", "break", "do", "else", "elseif", "end", "false", "for", "function", "if", "in", "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while"];

/// The functions of a file (index 0: the main chunk), and for each token the innermost function holding it.
fn functions(toks: &[(Tok, usize)]) -> (Vec<Func>, Vec<usize>) {
	let mut funcs = vec![Func { start: 0, body: 0, end: toks.len(), argument: None, name: None }];
	let mut owner = vec![0; toks.len()];
	// The open blocks: Some(function index) for a function, None for do/if/repeat.
	let mut blocks: Vec<Option<usize>> = vec![];
	let current = |blocks: &[Option<usize>]| blocks.iter().rev().find_map(|b| *b).unwrap_or(0);
	let mut i = 0;
	while i < toks.len() {
		owner[i] = current(&blocks);
		match &toks[i].0 {
			Tok::Name(n) if n == "function" => {
				let argument = call_opening(toks, i);
				// function a.b:c( / local function c( / x = function( / local x = function( / a.b = function(
				let mut name = None;
				if let Some(first) = name_of(toks.get(i + 1)) {
					let mut dotted = first.to_string();
					let mut j = i + 2;
					while (is_op(toks.get(j), ".") || is_op(toks.get(j), ":")) && name_of(toks.get(j + 1)).is_some() {
						dotted.push('.');
						dotted.push_str(name_of(toks.get(j + 1)).unwrap());
						j += 2;
					}
					name = Some((i > 0 && is_name(toks.get(i - 1), "local"), dotted));
				} else if i >= 2 && is_op(toks.get(i - 1), "=") {
					// Back over the assigned name: x / a.b.c / local x.
					let mut j = i - 2;
					let mut parts = vec![];
					while let Some(n) = name_of(toks.get(j)) {
						if BLOCK_KEYWORDS.contains(&n) {
							break;
						}
						parts.push(n.to_string());
						if j >= 2 && (is_op(toks.get(j - 1), ".") || is_op(toks.get(j - 1), ":")) {
							j -= 2;
						} else {
							break;
						}
					}
					if !parts.is_empty() {
						parts.reverse();
						let local = j > 0 && is_name(toks.get(j - 1), "local");
						name = Some((local, parts.join(".")));
					}
				}
				let body = (i..toks.len()).find(|&j| is_op(toks.get(j), ")")).map_or(toks.len(), |j| j + 1);
				funcs.push(Func { start: i, body, end: toks.len(), argument, name });
				blocks.push(Some(funcs.len() - 1));
			}
			Tok::Name(n) if n == "do" || n == "if" || n == "repeat" => blocks.push(None),
			Tok::Name(n) if n == "end" || n == "until" => {
				if let Some(Some(f)) = blocks.pop() {
					funcs[f].end = i;
				}
			}
			_ => {}
		}
		i += 1;
	}
	(funcs, owner)
}

/// The names that make a combat check when called: InCombatLockdown, and every function whose body calls one
/// (`global`: by dotted name, the last two parts compared, "Compat.InCombat"; `local`: a file's own locals).
#[derive(Default)]
struct Guards {
	global: HashSet<String>,
	local: HashMap<PathBuf, HashSet<String>>,
}

/// The dotted name a call at `i` (its last name) is made through: `ns.Compat.InCombat` -> "ns.Compat.InCombat".
fn dotted_at(toks: &[(Tok, usize)], i: usize) -> String {
	let mut parts = vec![name_of(toks.get(i)).unwrap_or_default().to_string()];
	let mut j = i;
	while j >= 2 && (is_op(toks.get(j - 1), ".") || is_op(toks.get(j - 1), ":")) {
		match name_of(toks.get(j - 2)) {
			Some(n) => parts.push(n.to_string()),
			None => break,
		}
		j -= 2;
	}
	parts.reverse();
	parts.join(".")
}

fn tail2(dotted: &str) -> String {
	let parts: Vec<&str> = dotted.split('.').collect();
	parts[parts.len().saturating_sub(2)..].join(".")
}

impl Guards {
	/// Whether the token at `i` calls a combat check.
	fn is_check(&self, file: &Path, toks: &[(Tok, usize)], i: usize) -> bool {
		let Some(n) = name_of(toks.get(i)) else { return false };
		if !call_args(toks, i + 1) {
			return false;
		}
		let bare = !(i > 0 && (is_op(toks.get(i - 1), ".") || is_op(toks.get(i - 1), ":")));
		if bare && (n == "InCombatLockdown" || self.local.get(file).is_some_and(|l| l.contains(n))) {
			return true;
		}
		self.global.contains(&tail2(&dotted_at(toks, i)))
	}
}

struct Source {
	file: PathBuf,
	lexed: Lexed,
	funcs: Vec<Func>,
	owner: Vec<usize>,
}

fn source(file: &Path, text: &str) -> Source {
	let lexed = lex(text);
	let (funcs, owner) = functions(&lexed.toks);
	Source { file: file.to_path_buf(), lexed, funcs, owner }
}

/// InCombatLockdown and every function that calls a combat check, across all the files.
fn guards(sources: &[Source]) -> Guards {
	let mut g = Guards::default();
	loop {
		let mut grew = false;
		for s in sources {
			let toks = &s.lexed.toks;
			for (fi, f) in s.funcs.iter().enumerate() {
				let Some((local, name)) = &f.name else { continue };
				let known = if *local { g.local.get(&s.file).is_some_and(|l| l.contains(name)) } else { g.global.contains(&tail2(name)) };
				if known {
					continue;
				}
				let checks = (f.body..f.end.min(toks.len())).any(|i| s.owner[i] == fi && g.is_check(&s.file, toks, i));
				if checks {
					if *local {
						g.local.entry(s.file.clone()).or_default().insert(name.clone());
					} else {
						g.global.insert(tail2(name));
					}
					grew = true;
				}
			}
		}
		// Aliases: `QoL.InLockdown = inLockdown`, `local inCombat = Compat.InCombat`.
		for s in sources {
			let toks = &s.lexed.toks;
			for i in 1..toks.len().saturating_sub(1) {
				if !is_op(toks.get(i), "=") || name_of(toks.get(i + 1)).is_none() {
					continue;
				}
				// The right side: a name chain ending before anything but a call or another part.
				let mut end = i + 1;
				while (is_op(toks.get(end + 1), ".") || is_op(toks.get(end + 1), ":")) && name_of(toks.get(end + 2)).is_some() {
					end += 2;
				}
				if call_args(toks, end + 1) || is_op(toks.get(end + 1), "[") {
					continue;
				}
				let right = dotted_at(toks, end);
				let right_is_guard = if right.contains('.') { g.global.contains(&tail2(&right)) } else { right == "InCombatLockdown" || g.local.get(&s.file).is_some_and(|l| l.contains(&right)) };
				if !right_is_guard {
					continue;
				}
				let left = dotted_at(toks, i - 1);
				if name_of(toks.get(i - 1)).is_none() || left.is_empty() {
					continue;
				}
				let local = !left.contains('.');
				let added = if local { g.local.entry(s.file.clone()).or_default().insert(left) } else { g.global.insert(tail2(&left)) };
				grew |= added;
			}
		}
		if !grew {
			return g;
		}
	}
}

/// Whether a combat check is called before token `i` in its function, or the function holding it is handed to a
/// combat check (`QoL.Secure("key", function() ... end)`) or to the end of a fight
/// (`ns.RegisterEvent("PLAYER_REGEN_ENABLED", function() ... end)`), its own checks before it first.
fn checked_before(s: &Source, g: &Guards, i: usize) -> bool {
	let toks = &s.lexed.toks;
	let f = s.owner[i];
	let func = &s.funcs[f];
	if (func.body..i).any(|j| s.owner[j] == f && g.is_check(&s.file, toks, j)) {
		return true;
	}
	let Some(open) = func.argument else { return false };
	g.is_check(&s.file, toks, open - 1) || toks[open..func.start].iter().any(|(t, _)| matches!(t, Tok::Str(v) if v == "PLAYER_REGEN_ENABLED"))
}

/// Whether the call at `i` is covered: a combat check before it (checked_before), or it is in a file's local
/// function that is only ever called, each call covered in turn (a helper whose callers check: QuickBind's
/// setBinding under takeKey's lockdown()); `depth` calls up at most.
fn covered(s: &Source, g: &Guards, i: usize, depth: usize) -> bool {
	if checked_before(s, g, i) {
		return true;
	}
	let toks = &s.lexed.toks;
	let Some((true, name)) = &s.funcs[s.owner[i]].name else { return false };
	if depth == 0 || name.contains('.') {
		return false;
	}
	let mut calls = vec![];
	for (j, (t, _)) in toks.iter().enumerate() {
		if !matches!(t, Tok::Name(n) if n == name) || (j > 0 && (is_op(toks.get(j - 1), ".") || is_op(toks.get(j - 1), ":") || is_name(toks.get(j - 1), "function"))) {
			continue;
		}
		if is_op(toks.get(j + 1), "=") && j > 0 && is_name(toks.get(j - 1), "local") {
			continue; // local name = function(...)
		}
		if !call_args(toks, j + 1) {
			return false; // handed on as a value: called from anywhere
		}
		calls.push(j);
	}
	!calls.is_empty() && calls.iter().all(|&j| covered(s, g, j, depth - 1))
}

/// Whether the name at `i` is used as a call: called (`f(`, `x:f(`, `x.f "a"`), or handed to pcall/xpcall
/// (`pcall(f, ...)`, `pcall(frame.f, frame, ...)`).
fn called(toks: &[(Tok, usize)], i: usize) -> bool {
	if call_args(toks, i + 1) {
		return true;
	}
	// Back over a.b.c to the start of the expression.
	let mut j = i;
	while j >= 2 && (is_op(toks.get(j - 1), ".") || is_op(toks.get(j - 1), ":")) && name_of(toks.get(j - 2)).is_some() {
		j -= 2;
	}
	j >= 2 && is_op(toks.get(j - 1), "(") && matches!(name_of(toks.get(j - 2)), Some("pcall" | "xpcall" | "securecall" | "securecallfunction"))
}

/// The problems of the files: "path:line: what".
fn problems(sources: &[Source], g: &Guards) -> Vec<String> {
	let mut out = Vec::new();
	for s in sources {
		let rel = s.file.strip_prefix(root()).unwrap_or(&s.file).to_string_lossy().replace('\\', "/");
		let toks = &s.lexed.toks;
		for (i, (t, line)) in toks.iter().enumerate() {
			match t {
				Tok::Str(v) if FORBIDDEN_EVENTS.contains(&v.as_str()) => {
					out.push(format!("{rel}:{line}: names {v}, an event Forever closes to addons: registering it shows the blocked-action warning and registers nothing"))
				}
				Tok::Name(n) if called(toks, i) => {
					let after_dot = i > 0 && (is_op(toks.get(i - 1), ".") || is_op(toks.get(i - 1), ":"));
					let global = !after_dot || (i >= 2 && is_name(toks.get(i - 2), "_G"));
					if global && REFUSED.contains(&n.as_str()) {
						out.push(format!("{rel}:{line}: calls {n}, which the game refuses addon code in a fight and out of one (a macro or a secure button does it)"));
					} else if COMBAT_RESTRICTED.contains(&n.as_str()) && !s.lexed.marked.contains(line) && !s.lexed.marked.contains(&(line - 1)) && !covered(s, g, i, 4) {
						out.push(format!(
							"{rel}:{line}: calls {n} with no combat check before it: the game refuses it in a fight; check InCombatLockdown() first and do it when the fight ends (PLAYER_REGEN_ENABLED)"
						));
					}
				}
				_ => {}
			}
		}
	}
	out
}

/// The check over named Lua sources (path, text), as over the addon's files: its problems.
fn check(files: &[(&str, &str)]) -> Vec<String> {
	let sources: Vec<Source> = files.iter().map(|(p, t)| source(&root().join(p), t)).collect();
	problems(&sources, &guards(&sources))
}

// Freedoom Arcade's build and test tools (its asset builder's mock of the game): never loaded by the client.
const NOT_ADDON_CODE: &[&str] = &["Polestar_Arcade/tools"];

fn lua_files(dir: &Path, out: &mut Vec<PathBuf>) {
	let mut entries: Vec<_> = fs::read_dir(dir).unwrap_or_else(|e| panic!("{}: {e}", dir.display())).map(|e| e.unwrap().path()).collect();
	entries.sort();
	for p in entries {
		if NOT_ADDON_CODE.iter().any(|d| p.starts_with(addons_dir().join(d))) {
			continue;
		}
		if p.is_dir() {
			lua_files(&p, out);
		} else if p.extension().is_some_and(|e| e.eq_ignore_ascii_case("lua")) {
			out.push(p);
		}
	}
}

#[test]
fn no_addon_registers_a_forbidden_event_or_calls_a_refused_function_or_a_combat_restricted_one_unchecked() {
	let mut files = vec![];
	lua_files(&addons_dir(), &mut files);
	assert!(files.len() > 300, "every addon folder's Lua: {}", files.len());
	let sources: Vec<Source> = files.iter().map(|f| source(f, &String::from_utf8_lossy(&fs::read(f).unwrap_or_else(|e| panic!("{}: {e}", f.display()))))).collect();
	let g = guards(&sources);
	for known in ["Compat.InCombat", "QoL.Secure"] {
		assert!(g.global.contains(known), "{known} is found as a combat check: {:?}", g.global.iter().collect::<BTreeSet<_>>());
	}
	let found = problems(&sources, &g);
	assert!(found.is_empty(), "{} problems:\n{}", found.len(), found.join("\n"));
}

#[test]
fn registering_the_combat_log_fails_the_check_also_through_a_variable_or_a_table() {
	let found = check(&[(
		"addon/Polestar/Dungeons/Run.lua",
		r#"local f = CreateFrame("Frame")
-- COMBAT_LOG_EVENT_UNFILTERED in a comment is no registration
f:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
local EV = 'ENCOUNTER_STATE_CHANGED'
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", [[MINIMAP_PING]] }) do f:RegisterEvent(e) end
f:RegisterEvent("PLAYER_REGEN_ENABLED")"#,
	)]);
	let lines: Vec<&str> = found.iter().map(|p| p.split(": ").next().unwrap()).collect();
	assert_eq!(lines, ["addon/Polestar/Dungeons/Run.lua:3", "addon/Polestar/Dungeons/Run.lua:4", "addon/Polestar/Dungeons/Run.lua:5"], "{found:#?}");
	assert!(found[0].contains("COMBAT_LOG_EVENT_UNFILTERED"), "{}", found[0]);
}

#[test]
fn set_raid_target_fails_the_check_with_a_combat_check_too() {
	let found = check(&[(
		"addon/Polestar/QoL/Buttons.lua",
		r#"local function undo(b)
	if InCombatLockdown() then return end
	SetRaidTarget("target", 0)
end
local function later() pcall(SetRaidTarget, "target", 8) end
local function fine() return GetRaidTargetIndex("target") end"#,
	)]);
	assert_eq!(found.len(), 2, "{found:#?}");
	assert!(found[0].starts_with("addon/Polestar/QoL/Buttons.lua:3: calls SetRaidTarget"), "{}", found[0]);
	assert!(found[1].starts_with("addon/Polestar/QoL/Buttons.lua:5: calls SetRaidTarget"), "{}", found[1]);
}

#[test]
fn set_pass_through_buttons_without_a_combat_check_fails_the_check_and_with_one_passes() {
	let found = check(&[(
		"addon/Polestar/Maps/MobMarkers.lua",
		r#"local pending = {}
-- unchecked: a marker made in a fight
local function newDot(parent)
	local f = CreateFrame("Frame", nil, parent)
	if f.SetPassThroughButtons then f:SetPassThroughButtons("RightButton") end
	return f
end
-- checked after the call is too late
local function late(f)
	pcall(f.SetPassThroughButtons, f, "RightButton")
	if InCombatLockdown() then return end
end
-- checked first, in the function itself
local function pass(f)
	if InCombatLockdown and InCombatLockdown() then pending[#pending + 1] = f return end
	pcall(f.SetPassThroughButtons, f, "RightButton")
end
-- a check before a handler does not cover it: it runs when it is called
local function hook(f)
	if InCombatLockdown() then return end
	f:SetScript("OnShow", function(self) self:SetPropagateMouseClicks(true) end)
	f.OnHide = function(self) self:SetPropagateMouseMotion(true) end
end"#,
	)]);
	let lines: Vec<&str> = found.iter().map(|p| p.split(": ").next().unwrap()).collect();
	assert_eq!(
		lines,
		["addon/Polestar/Maps/MobMarkers.lua:5", "addon/Polestar/Maps/MobMarkers.lua:10", "addon/Polestar/Maps/MobMarkers.lua:21", "addon/Polestar/Maps/MobMarkers.lua:22"],
		"{found:#?}"
	);
	assert!(found[0].contains("SetPassThroughButtons with no combat check"), "{}", found[0]);
}

#[test]
fn a_combat_check_through_another_file_s_function_or_a_wrapper_counts() {
	let found = check(&[
		(
			"addon/Polestar/Core/Compat.lua",
			"function Compat.InCombat()\n\treturn InCombatLockdown and InCombatLockdown() or false\nend\nlocal function inLockdown() return Compat.InCombat() end\nQoL.InLockdown = inLockdown\nfunction QoL.Secure(key, fn)\n\tif inLockdown() then return false end\n\tfn()\nend",
		),
		(
			"addon/Polestar/QoL/Keys.lua",
			r#"local Compat = ns.Compat
local function bind(owner, key)
	if ns.Compat.InCombat() then return end
	SetOverrideBindingClick(owner, true, key, "PolestarStep")
end
local function rebind(owner)
	QoL.Secure("keys", function() ClearOverrideBindings(owner) end)
end
local function regen(frame)
	-- out of combat: PLAYER_REGEN_ENABLED's handler
	frame:SetPropagateKeyboardInput(true)
end
local function unchecked(owner) ClearOverrideBindings(owner) end
local function aliased(owner)
	if QoL.InLockdown() then return end
	ClearOverrideBindings(owner)
end"#,
		),
	]);
	assert_eq!(found.len(), 1, "{found:#?}");
	assert!(found[0].starts_with("addon/Polestar/QoL/Keys.lua:13: calls ClearOverrideBindings"), "{}", found[0]);
}

#[test]
fn a_local_helper_is_checked_when_every_call_of_it_is() {
	let found = check(&[(
		"addon/Polestar/QoL/QuickBind.lua",
		r#"local function lockdown() return InCombatLockdown() end
local function setBinding(key, command) return SetBinding(key, command) ~= false end
local function takeKey(key, command)
	if lockdown() then return end
	setBinding(key, command)
end
local function clearKey(key)
	if lockdown() then return end
	return setBinding(key, nil)
end
local function setOverride(owner, key) SetOverrideBindingClick(owner, true, key, "PolestarStep") end
local function bindStep(owner, key)
	if lockdown() then return end
	setOverride(owner, key)
end
local function rebind(owner, key) setOverride(owner, key) end
local function clearAll(owner) ClearOverrideBindings(owner) end
C_Timer.After(1, clearAll)"#,
	)]);
	let lines: Vec<&str> = found.iter().map(|p| p.split(": ").next().unwrap()).collect();
	// setBinding: both callers check. setOverride: rebind does not. clearAll: handed to a timer.
	assert_eq!(lines, ["addon/Polestar/QoL/QuickBind.lua:11", "addon/Polestar/QoL/QuickBind.lua:17"], "{found:#?}");
}

// The client stub fakes the same events as closed (tests/lua/wow_stub.lua), so a test that registers one at run
// time fails as the check does.
#[test]
fn the_client_stub_closes_the_same_events() {
	let stub = fs::read_to_string(root().join("tests/lua/wow_stub.lua")).unwrap();
	let start = stub.find("local CALLBACK_EVENTS").expect("CALLBACK_EVENTS in wow_stub.lua");
	let list = &stub[start..start + stub[start..].find("}) do").expect("its list")];
	let stubbed: BTreeSet<&str> = list.split('"').skip(1).step_by(2).collect();
	assert_eq!(stubbed, FORBIDDEN_EVENTS.iter().copied().collect::<BTreeSet<_>>());
}
