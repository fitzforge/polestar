//! Release notes from CHANGELOG.md: a version's section in the three forms a release is announced in
//! (docs/RELEASING.md, steps 8 to 10). GitHub's notes carry the players' and guide authors' entries and
//! end with the Contributors section (every login the release's work is tagged to, so GitHub lists them
//! on the release), CurseForge's the players' only, and Discord's are split into posts under a message
//! limit ([`DISCORD_LIMIT`] without Nitro, up to [`DISCORD_MAX`] with it), each filled as far as it goes.
//! Each form's "Thank you" line names the people the entries thank and the release's contributors
//! ([`thank_you`]).
//! The intro is the maintainer's to write: each form carries a placeholder for it ([`PLACEHOLDER`]),
//! which must be replaced before publishing.

use crate::credits::Source;
use std::sync::LazyLock;

const REPO: &str = "https://github.com/fitzforge/polestar";
const CURSEFORGE: &str = "https://www.curseforge.com/wow/addons/polestar";
const DISCORD: &str = "https://discord.gg/polestar";
/// Discord's message limit for accounts without Nitro: the Discord posts' default.
pub const DISCORD_LIMIT: usize = 2000;
/// Discord's message limit with Nitro, the most `--discord-limit` takes.
pub const DISCORD_MAX: usize = 4000;
/// The least `--discord-limit` takes: the first post's intro and how to update stay whole.
pub const DISCORD_MIN: usize = 1000;
pub const PLACEHOLDER: &str = "[[REPLACE";

const MONTHS: [&str; 12] = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];

fn re(p: &str) -> regex::Regex {
	regex::Regex::new(p).unwrap()
}

static ITEM: LazyLock<regex::Regex> = LazyLock::new(|| re(r"^\s*(?:[-*+]|\d+\.)\s"));
static FENCE: LazyLock<regex::Regex> = LazyLock::new(|| re(r"^\s*```"));

fn lines(text: &str) -> Vec<&str> {
	text.split('\n').map(|l| l.strip_suffix('\r').unwrap_or(l)).collect()
}

/// Wrapped text with each paragraph and list item on one line; fenced code and blank lines kept, runs
/// of blank lines made one.
pub fn join_lines(text: &str) -> String {
	let mut out: Vec<String> = Vec::new();
	let mut cur: Option<String> = None;
	let mut fence = false;
	for line in lines(text) {
		if FENCE.is_match(line) {
			out.extend(cur.take());
			fence = !fence;
			out.push(line.to_string());
		} else if fence {
			out.push(line.to_string());
		} else if line.trim().is_empty() {
			out.extend(cur.take());
			if out.last().is_some_and(|l| !l.is_empty()) {
				out.push(String::new());
			}
		} else if ITEM.is_match(line) || line.starts_with('#') || cur.is_none() {
			out.extend(cur.take());
			cur = Some(line.trim_end().to_string());
		} else if let Some(c) = cur.as_mut() {
			c.push(' ');
			c.push_str(line.trim());
		}
	}
	out.extend(cur);
	let start = out.iter().position(|l| !l.is_empty()).unwrap_or(out.len());
	let end = out.iter().rposition(|l| !l.is_empty()).map_or(start, |i| i + 1);
	out[start..end.max(start)].join("\n")
}

/// A version's section of the changelog, each part its text joined ([`join_lines`]), "" when absent.
#[derive(Clone, Debug, Default)]
pub struct Release {
	pub version: String,
	pub date: String,
	pub players: String,
	pub authors: String,
	pub contributors: String,
	pub forge: String,
}

/// The `## <version> (<date>)` section; None when the changelog has none.
pub fn release_section(changelog: &str, version: &str) -> Option<Release> {
	let all = lines(changelog);
	let head = re(&format!(r"^## {} \((\d{{4}}-\d{{2}}-\d{{2}})\)\s*$", regex::escape(version)));
	let start = all.iter().position(|l| head.is_match(l))?;
	let end = all.iter().enumerate().skip(start + 1).find(|(_, l)| l.starts_with("## ")).map_or(all.len(), |(i, _)| i);
	static SUB: LazyLock<regex::Regex> = LazyLock::new(|| re(r"^### (.+?)\s*$"));
	let mut parts: [Vec<&str>; 4] = Default::default();
	let mut part: Option<usize> = None;
	for line in &all[start + 1..end] {
		if let Some(m) = SUB.captures(line) {
			part = ["For players", "For guide authors", "For contributors", "Forge"].iter().position(|h| *h == &m[1]);
		} else if let Some(p) = part {
			parts[p].push(line);
		}
	}
	let date = head.captures(all[start]).map(|c| c[1].to_string()).unwrap_or_default();
	let [players, authors, contributors, forge] = parts.map(|p| join_lines(&p.join("\n")));
	Some(Release { version: version.to_string(), date, players, authors, contributors, forge })
}

/// A name's sort key: accents and case ignored (`localeCompare` with base sensitivity, for names).
fn base_key(s: &str) -> String {
	use unicode_normalization::UnicodeNormalization;
	s.nfkd().filter(|c| !('\u{300}'..='\u{36f}').contains(c)).flat_map(char::to_lowercase).collect()
}

/// The names thanked in the entries, sorted, once each: what follows "thanks" in a parenthesis
/// ("(thanks A, B and C, #12)", "(#3, thanks A; tests by B)"), cut at commas, semicolons and "and".
/// Issue numbers and the words around a name ("for the report", "on Discord", "built by") are left
/// out, and so is a phrase that names no one ("to the player who reported it").
pub fn thanked(text: &str) -> Vec<String> {
	static THANKS: LazyLock<regex::Regex> = LazyLock::new(|| re(r"\((?:[^()]*?[\s,;])?[Tt]hanks ([^()]+)\)"));
	static AND: LazyLock<regex::Regex> = LazyLock::new(|| re(r"^and\s+|\s+and\s+"));
	static TAIL: LazyLock<regex::Regex> = LazyLock::new(|| re(r"(?:['’]s|\s+(?:for|on|from|who|in|at|with))\b.*$"));
	const NOT_NAMES: [&str; 9] = ["a", "an", "the", "to", "for", "from", "found", "reported", "who"];
	let mut names: Vec<String> = Vec::new();
	for m in THANKS.captures_iter(text) {
		for clause in m[1].split([',', ';']) {
			let clause = clause.rsplit_once(" by ").map_or(clause, |(_, n)| n).trim();
			for piece in AND.split(clause) {
				let piece = piece.trim();
				let name = TAIL.replace(piece.strip_prefix("to ").unwrap_or(piece), "");
				let name = name.trim();
				let first = name.split_whitespace().next().unwrap_or_default().to_lowercase();
				if !name.is_empty() && !name.starts_with('#') && !NOT_NAMES.contains(&first.as_str()) && !names.iter().any(|x| x == name) {
					names.push(name.to_string());
				}
			}
		}
	}
	names.sort_by(|a, b| base_key(a).cmp(&base_key(b)).then_with(|| a.cmp(b)));
	names
}

/// Who the "Thank you" line names: the people the entries thank ([`thanked`]) and `contributors` (the
/// logins tagged for work of their own, [`crate::contributors::Credit::contributed`]), as
/// data/credits.json shows them (`names`), never anyone in its `exclude` (the maintainer) nor a bot,
/// once each ignoring case and accents, sorted.
pub fn thank_you(rel: &Release, src: &Source, contributors: &[String]) -> Vec<String> {
	let text = [rel.players.as_str(), &rel.authors, &rel.contributors, &rel.forge].join("\n");
	let mut names: Vec<String> =
		thanked(&text).into_iter().chain(contributors.iter().cloned()).filter(|n| !n.starts_with("app/") && !n.ends_with("[bot]")).filter_map(|n| crate::credits::shown(src, &n)).collect();
	names.sort_by(|a, b| base_key(a).cmp(&base_key(b)).then_with(|| a.cmp(b)));
	names.dedup_by(|a, b| base_key(a) == base_key(b));
	names
}

fn long_date(iso: &str) -> String {
	let p: Vec<usize> = iso.split('-').map(|x| x.parse().unwrap_or(0)).collect();
	format!("{} {}, {}", MONTHS.get(p[1].wrapping_sub(1)).copied().unwrap_or("?"), p[2], p[0])
}

fn intro(version: &str) -> String {
	format!("{PLACEHOLDER}: the intro, what {version} brings players, in a bold first sentence and a short paragraph or two.]]")
}

fn thanks(names: &[String]) -> String {
	let named = if names.is_empty() { String::new() } else { format!("{} and ", names.join(", ")) };
	format!("Thank you to {named}everyone posting in #bugs.")
}

fn changelog_link(version: &str) -> String {
	format!("{REPO}/blob/v{version}/CHANGELOG.md")
}

fn beta() -> String {
	format!("Polestar is still a beta. If something's off, tell us on [Discord]({DISCORD}) or [GitHub Issues]({REPO}/issues).")
}

/// The `## Contributors` section that ends the GitHub release's notes: every login tagged, so GitHub
/// shows them as the release's contributors; "" without any. `logins` come sorted
/// ([`crate::contributors::collect`]).
pub fn contributors_section(version: &str, logins: &[String]) -> String {
	if logins.is_empty() {
		return String::new();
	}
	let tags: Vec<String> = logins.iter().map(|l| format!("@{l}")).collect();
	format!("## Contributors\n\nThanks to everyone who made {version}: {}.\n", tags.join(", "))
}

/// The GitHub release's notes: the players' and guide authors' entries, the thanks ([`thank_you`]),
/// ending with the contributors ([`contributors_section`]).
pub fn github(rel: &Release, thanked: &[String], contributors: &[String]) -> String {
	let v = &rel.version;
	let mut out = vec![
		intro(v),
		String::new(),
		beta(),
		String::new(),
		"## Install or update".into(),
		String::new(),
		format!("- **With the CurseForge app:** update [Polestar Guides]({CURSEFORGE})."),
		format!("- **By hand:** download `Polestar-{v}.zip` below (not \"Source code\"). Delete every old `Polestar*` folder from `World of Warcraft/_forever_/Interface/AddOns/` (the community `PolestarPack_` ones can stay), then unzip this one there."),
		"- **Then quit the game completely and start it again** if the release adds an addon folder: a `/reload` doesn't load new addon folders.".into(),
		String::new(),
		format!("`Polestar_Recorder-{v}.zip` is optional. `SHA256SUMS` holds the checksums."),
	];
	for (text, heading) in [(&rel.players, "## For players"), (&rel.authors, "## For guide authors")] {
		if !text.is_empty() {
			out.extend([String::new(), heading.into(), String::new(), text.clone()]);
		}
	}
	out.extend([String::new(), "## Thank you".into(), String::new(), thanks(thanked), String::new(), format!("Every change is in the [full changelog]({}).", changelog_link(v)), String::new()]);
	let section = contributors_section(v, contributors);
	if !section.is_empty() {
		out.push(section);
	}
	out.join("\n")
}

/// The CurseForge file's notes: the players' entries and the thanks ([`thank_you`]).
pub fn curseforge(rel: &Release, thanked: &[String]) -> String {
	let v = &rel.version;
	let mut out = vec![
		format!("# Polestar {v}"),
		String::new(),
		intro(v),
		String::new(),
		beta(),
		String::new(),
		"## Updating".into(),
		String::new(),
		"Quit the game completely and start it again after updating if the release adds an addon folder: a `/reload` doesn't load new addon folders.".into(),
	];
	if !rel.players.is_empty() {
		out.extend([String::new(), "## For players".into(), String::new(), rel.players.clone()]);
	}
	out.extend([String::new(), "## Thank you".into(), String::new(), thanks(thanked), String::new(), format!("Every change is in the [full changelog]({}).", changelog_link(v)), String::new()]);
	out.join("\n")
}

/// Links Discord would unfurl into embeds, wrapped in <> so it doesn't.
fn discord_links(text: &str) -> String {
	static LINK: LazyLock<regex::Regex> = LazyLock::new(|| re(r"\]\((https?://[^)\s]+)\)"));
	LINK.replace_all(text, "](<$1>)").into_owned()
}

fn chars(s: &str) -> usize {
	s.chars().count()
}

/// Pieces of an item no longer than `limit` characters, cut after a sentence where one fits, else at a
/// space.
fn split_long(text: &str, limit: usize) -> Vec<String> {
	static LISTED: LazyLock<regex::Regex> = LazyLock::new(|| re(r"^\s*[-*]"));
	let mut out = Vec::new();
	let mut rest = text.to_string();
	while chars(&rest) > limit {
		let head_len = rest.char_indices().nth(limit).map_or(rest.len(), |(i, _)| i);
		let head = &rest[..head_len];
		let sentence = [". ", ": ", "; "].iter().filter_map(|s| head.rfind(s)).max();
		let cut = match sentence {
			Some(i) => i + 1,
			None => head.rfind(' ').filter(|&i| i > 0).unwrap_or(head_len),
		};
		out.push(rest[..cut].trim_end().to_string());
		let next = rest[cut..].trim_start().to_string();
		rest = if LISTED.is_match(&next) { next } else { format!("  {next}") };
	}
	out.push(rest);
	out
}

/// Posts from sections (heading, blocks), each post at most `limit` characters and filled as far as the
/// next block allows; a section that runs on into a new post repeats its heading. A section without a
/// heading ("") is its blocks alone.
fn pack(sections: &[(&str, Vec<String>)], limit: usize) -> Vec<String> {
	let mut posts = Vec::new();
	let mut cur = String::new();
	for (heading, blocks) in sections {
		let head = |more: &str| if heading.is_empty() { String::new() } else { format!("{heading}{more}\n") };
		let mut open = false;
		for piece in blocks.iter().flat_map(|b| split_long(b, limit - chars(heading) - 20)) {
			let add = match (open, cur.is_empty()) {
				(true, _) => format!("\n{piece}"),
				(false, true) => format!("{}{piece}", head("")),
				(false, false) => format!("\n\n{}{piece}", head("")),
			};
			if !cur.is_empty() && chars(&cur) + chars(&add) > limit {
				posts.push(std::mem::replace(&mut cur, format!("{}{piece}", head(if open { " (continued)" } else { "" }))));
			} else {
				cur.push_str(&add);
			}
			open = true;
		}
	}
	if !cur.is_empty() {
		posts.push(cur);
	}
	posts
}

/// A changelog part's top-level items with their sub-items, as blocks.
fn items(text: &str) -> Vec<String> {
	let mut blocks: Vec<String> = Vec::new();
	for line in text.split('\n') {
		if line.trim().is_empty() {
			continue;
		}
		match blocks.last_mut() {
			Some(b) if line.starts_with(char::is_whitespace) => {
				b.push('\n');
				b.push_str(line);
			}
			_ => blocks.push(line.to_string()),
		}
	}
	blocks
}

/// The Discord announcement's posts, at most `limit` characters each: the intro and how to update, the
/// players' entries, the thanks ([`thank_you`]), each post filled before the next starts.
pub fn discord_posts(rel: &Release, thanked: &[String], limit: usize) -> Vec<String> {
	let v = &rel.version;
	let tag = format!("{REPO}/releases/tag/v{v}");
	let first = [
		format!("# Polestar {v} Patch Notes"),
		format!("-# {}", long_date(&rel.date)),
		String::new(),
		intro(v),
		String::new(),
		"## How to update".into(),
		format!("- **CurseForge app:** update [Polestar Guides](<{CURSEFORGE}>)."),
		format!("- **By hand:** download `Polestar-{v}.zip` from the [GitHub release](<{tag}>) (not \"Source code\"). Delete every old `Polestar*` folder from your AddOns folder (the community `PolestarPack_` ones can stay), then unzip the new one there."),
		"- **Restart the game fully** if the release adds an addon folder: a `/reload` won't load it.".into(),
		String::new(),
		"Full patch notes below.".into(),
	]
	.join("\n");
	let links = format!("\n**Download:** <{tag}> or the CurseForge app\n**Full changelog:** <{}>", changelog_link(v));
	let mut sections = vec![("", vec![first])];
	if !rel.players.is_empty() {
		sections.push(("## For players", items(&discord_links(&rel.players))));
	}
	sections.push(("## Thank you", vec![thanks(thanked), links]));
	pack(&sections, limit)
}

/// A count with en-US digit grouping (2,000).
fn grouped(n: usize) -> String {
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

/// The Discord announcement file: the posts ([`discord_posts`]), each between START and END lines with
/// its length.
pub fn discord(rel: &Release, thanked: &[String], limit: usize) -> String {
	let posts = discord_posts(rel, thanked, limit);
	let n = posts.len();
	let bar = "====================";
	let mut out = vec![
		format!("Polestar {} - Discord announcement, {n} post{}", rel.version, if n == 1 { "" } else { "s" }),
		"Post them in order, one message each. Copy only the text between the START and END lines.".into(),
		format!("Every post is at most {} characters: Discord's limit is {} without Nitro, {} with it.", grouped(limit), grouped(DISCORD_LIMIT), grouped(DISCORD_MAX)),
	];
	for (i, p) in posts.iter().enumerate() {
		out.extend([String::new(), format!("{bar} POST {} of {n} - START ({} characters) {bar}", i + 1, grouped(chars(p))), p.clone(), format!("{bar} POST {} of {n} - END {bar}", i + 1)]);
	}
	out.join("\n") + "\n"
}

#[cfg(test)]
mod tests {
	use super::*;

	#[test]
	fn join_lines_puts_each_item_and_paragraph_on_one_line() {
		assert_eq!(join_lines("- a\n  b\n  - c\n    d\n\n\npara\ngraph\n"), "- a b\n  - c d\n\npara graph");
		assert_eq!(join_lines("```\nx\n  y\n```"), "```\nx\n  y\n```");
	}

	#[test]
	fn discord_posts_stay_under_the_limit_and_each_is_filled_before_the_next() {
		let mut long: Vec<String> = (0..60).map(|i| format!("- Entry {i} {}", "word ".repeat(60))).collect();
		long.push(format!("- One huge entry. {}", "Sentence here. ".repeat(300)));
		let rel = release_section(&format!("## 2.0.0 (2026-01-02)\n\n### For players\n\n{}\n", long.join("\n")), "2.0.0").unwrap();
		let names: Vec<String> = (0..300).map(|i| format!("Name{i}")).collect();
		let mut counts = Vec::new();
		for limit in [DISCORD_LIMIT, 3900] {
			let posts = discord_posts(&rel, &names, limit);
			for p in &posts {
				assert!(chars(p) <= limit, "{limit}: {}", chars(p));
			}
			// A post ends only where the next post's first block would not have fit in it (the download
			// links are one block, after a blank line).
			for w in posts.windows(2) {
				let (head, rest) = w[1].split_once('\n').unwrap();
				let first = |s: &str| if s.starts_with("\n**Download:**") { chars(s) } else { chars(s.split('\n').next().unwrap()) };
				let needed = if !head.starts_with("## ") {
					1 + first(&w[1])
				} else if head.ends_with("(continued)") {
					1 + first(rest)
				} else {
					3 + chars(head) + first(rest)
				};
				assert!(chars(&w[0]) + needed > limit, "{limit}: a post of {} left room for {needed}", chars(&w[0]));
			}
			let all = posts.join("\n");
			assert!(all.contains("Full patch notes below.\n\n## For players\n- Entry 0 "), "the entries start in the first post");
			assert!(all.contains("Thank you to Name0, Name1") && all.contains("everyone posting in #bugs.") && all.ends_with("/blob/v2.0.0/CHANGELOG.md>"));
			counts.push(posts.len());
		}
		assert!(counts[0] > 10 && counts[1] * 3 <= counts[0] * 2, "{counts:?}");
		let file = discord(&rel, &names, 3900);
		assert!(file.contains(&format!("Discord announcement, {} posts", counts[1])) && file.contains("Every post is at most 3,900 characters"));
	}

	#[test]
	fn thanked_names_sort_once_each_ignoring_case() {
		assert_eq!(thanked("- A (thanks bo and Ann). - B (thanks Cy, Ann)."), ["Ann", "bo", "Cy"]);
	}

	#[test]
	fn thanked_names_leave_out_issue_numbers_and_the_words_around_a_name() {
		let text = "- A (thanks imp, #2993). - B (#2878, thanks JohnCBurden). - C (thanks Aireil and cjtylr, #4346, #4896). \
		            - D (thanks Pynte, #327; diagnosis and tests by XrayAlpha). - E (thanks soulrocha for the idea and the measurements, #1315). \
		            - F (thanks Kite, and willsarg for working out how it happened, #9). - G (thanks to the player who reported it on Discord). \
		            - H (thanks Fyurie on Discord; built by aalejandrofer). - I (thanks imp and Fitz's testing). - J (thanks Tazul | Robin, found in #12).";
		assert_eq!(thanked(text), ["aalejandrofer", "Aireil", "cjtylr", "Fitz", "Fyurie", "imp", "JohnCBurden", "Kite", "Pynte", "soulrocha", "Tazul | Robin", "willsarg", "XrayAlpha"]);
	}

	#[test]
	fn the_thank_you_names_reporters_and_contributors_once_never_the_maintainer_or_a_bot() {
		let rel = release_section("## 2.0.0 (2026-01-02)\n\n### For players\n\n- A fix (thanks Ann, #7).\n- Another (#8, thanks Dee and Fitz, #9).\n", "2.0.0").unwrap();
		let src = Source { supporters: vec![], exclude: vec!["fitzforge".into(), "Fitz".into()], names: vec![("ivo-tr".into(), "Ivo".into())], ideas: vec![] };
		let contributors: Vec<String> = ["dee", "ivo-tr", "app/dependabot", "renovate[bot]", "fitzforge"].map(String::from).to_vec();
		let names = thank_you(&rel, &src, &contributors);
		assert_eq!(names, ["Ann", "Dee", "Ivo"]);
		let line = "Thank you to Ann, Dee, Ivo and everyone posting in #bugs.";
		for form in [github(&rel, &names, &[]), curseforge(&rel, &names), discord(&rel, &names, DISCORD_LIMIT)] {
			assert!(form.contains(line), "{form}");
		}
	}

	#[test]
	fn the_github_notes_end_with_the_contributors_section_the_other_forms_have_none() {
		let rel = release_section("## 2.0.0 (2026-01-02)\n\n### For players\n\n- A fix (thanks Ann).\n", "2.0.0").unwrap();
		let logins = ["ann".to_string(), "Bo".to_string(), "cy_1".to_string()];
		assert_eq!(contributors_section("2.0.0", &logins), "## Contributors\n\nThanks to everyone who made 2.0.0: @ann, @Bo, @cy_1.\n");
		let gh = github(&rel, &[], &logins);
		assert!(gh.ends_with("(https://github.com/fitzforge/polestar/blob/v2.0.0/CHANGELOG.md).\n\n## Contributors\n\nThanks to everyone who made 2.0.0: @ann, @Bo, @cy_1.\n"), "{gh}");
		assert_eq!(gh.matches("## Contributors").count(), 1);
		for other in [curseforge(&rel, &[]), discord(&rel, &[], DISCORD_LIMIT)] {
			assert!(!other.contains("Contributors") && !other.contains("@ann"));
		}
		// Nobody to thank: no section, and the notes end as they always did.
		assert_eq!(contributors_section("2.0.0", &[]), "");
		assert!(github(&rel, &[], &[]).ends_with("CHANGELOG.md).\n"));
	}

	#[test]
	fn counts_group_like_en_us() {
		assert_eq!(grouped(2000), "2,000");
		assert_eq!(grouped(999), "999");
		assert_eq!(grouped(1_234_567), "1,234,567");
		assert_eq!(long_date("2026-10-02"), "October 2, 2026");
	}
}
