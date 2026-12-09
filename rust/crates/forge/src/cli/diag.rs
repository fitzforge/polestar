//! `forge diag report`: the report of a session Polestar Diagnostics recorded (forge-diag,
//! addon/README.md).

use std::path::{Path, PathBuf};

use forge_diag::{Options, FILE_NAME};
use polestar_recording::install;

use super::{check_args, usage, Fail};

pub const USAGE: &str = "usage: forge diag report [<file or folder>] [--session N] [--worst N] [--all]

report: the report of a play session Polestar Diagnostics recorded (addon/Polestar_Diagnostics, a
maintainer's addon, not in the release zip; addon/README.md): the frame times, every frame of 50 ms or
more put down to its cause (Polestar, another addon by name, the game: a loading screen, a zone change, a
flight, a fight), how much of those frames each had, the worst of them with the events that ran in them, and
each addon's slow frames and memory.
<file or folder>: its saved variables file (Polestar_Diagnostics.lua), or a WTF, game or _forever_ folder;
default ($POLESTAR_WTF names a folder too) the newest such file of every account of every WoW: Forever
install found.
--session N  the session, 1 the oldest of the five kept (default the last)
--worst N    how many of the worst frames are listed (default 20)
--all        every frame of 50 ms or more, in order";

pub fn main() {
	super::exit("diag", run());
}

fn opt(args: &[String], k: &str) -> Option<String> {
	let mut it = args.iter();
	while let Some(a) = it.next() {
		if a == k {
			return it.next().cloned();
		}
		if let Some(v) = a.strip_prefix(k).and_then(|r| r.strip_prefix('=')) {
			return Some(v.to_string());
		}
	}
	None
}

fn count(args: &[String], k: &str) -> Result<Option<usize>, Fail> {
	opt(args, k).map(|v| v.parse::<usize>().map_err(|_| usage(format!("{k} takes a number, not {v}")))).transpose()
}

/// The saved variables files under a folder: a WTF folder's accounts, or a game or `_forever_` folder's.
fn files_in(dir: &Path) -> Result<Vec<PathBuf>, Fail> {
	let accounts = if dir.join("Account").is_dir() { install::accounts_in_wtf(dir) } else { install::check_folder(dir).map_err(|e| Fail::Run(e.to_string()))?.accounts };
	Ok(accounts.iter().map(|a| a.sv_path.with_file_name(FILE_NAME)).collect())
}

/// The file to read: the one named, the newest under the folder named, or the newest of this PC's installs.
fn file(args: &[String]) -> Result<PathBuf, Fail> {
	let named = args.iter().skip(1).find(|a| !a.starts_with("--") && !is_value(args, a)).cloned().or_else(|| std::env::var("POLESTAR_WTF").ok().filter(|s| !s.is_empty()));
	let candidates = match &named {
		Some(p) if Path::new(p).is_file() => return Ok(PathBuf::from(p)),
		Some(p) if Path::new(p).join(FILE_NAME).is_file() => return Ok(Path::new(p).join(FILE_NAME)),
		Some(p) if Path::new(p).is_dir() => files_in(Path::new(p))?,
		Some(p) => return Err(Fail::Run(format!("{p}: no such file or folder"))),
		None => install::find_installs().iter().flat_map(|i| i.accounts.iter().map(|a| a.sv_path.with_file_name(FILE_NAME))).collect(),
	};
	candidates
		.into_iter()
		.filter_map(|f| std::fs::metadata(&f).and_then(|m| m.modified()).ok().map(|t| (t, f)))
		.max()
		.map(|(_, f)| f)
		.ok_or_else(|| Fail::Run(format!("no {FILE_NAME} found{}: turn the addon on, play, then /reload or log out", named.map(|p| format!(" under {p}")).unwrap_or_default())))
}

/// Whether `a` is the value of an option before it.
fn is_value(args: &[String], a: &String) -> bool {
	args.windows(2).any(|w| matches!(w[0].as_str(), "--session" | "--worst") && std::ptr::eq(&w[1], a))
}

fn run() -> Result<(), Fail> {
	let args: Vec<String> = super::args().collect();
	let rest = &args[1..];
	match rest.first().map(String::as_str) {
		Some("report") => {}
		Some(other) => return Err(usage(format!("unknown command {other}"))),
		None => return Err(usage("a command: report")),
	}
	check_args(&rest[1..], &["--session", "--worst"], &["--all"], 1).map_err(usage)?;
	let opts = Options { session: count(rest, "--session")?, worst: count(rest, "--worst")?.unwrap_or(20), all: rest.iter().any(|a| a == "--all") };
	let path = file(rest)?;
	let text = std::fs::read_to_string(&path).map_err(|e| format!("{}: {e}", path.display()))?;
	let report = forge_diag::report(&text, &opts).map_err(|e| format!("{}: {e}", path.display()))?;
	println!("{}\n(from {})", report.trim_end(), path.display());
	Ok(())
}
