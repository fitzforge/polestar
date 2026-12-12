'use strict';
// The public-text rule (CONTRIBUTING.md, "Commits and pull requests"): the
// repository, its commit messages, branch names and pull request text name no
// other guide product and never say a route was compared with, follows or
// matches another guide. The words live in tools/lib/public-text.json (its
// `_about` says how); tests/wording.test.js holds every tracked file to the
// `tree` rules, the guides and the fix records' own words to the `tree` and
// `prose` rules, and tools/public-text.js holds messages to all of them. A hit
// carries the rule's id and where it is, never the text it matched, so a
// check's log never repeats the words.
//
//   const set = loadRules();
//   hits('some text', set) // -> [{ rule: 'route-compared', index: 12 }]
//
// Names (other guide products', private material's) are kept as hashes of
// their tokens, matched as whole consecutive tokens; phrases are regular
// expressions.

const crypto = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');

const RULES_FILE = path.join(__dirname, 'public-text.json');
// Narrowest last: tree rules hold everywhere, prose rules in the guides, the
// fix records' words and messages, message rules in messages only, comment
// rules in the maintainers' issue and pull request comments only
// (tools/issue-comment.js). A check holds text to MESSAGE_SCOPES unless it says
// otherwise.
const SCOPES = ['tree', 'prose', 'message', 'comment'];
const MESSAGE_SCOPES = ['tree', 'prose', 'message'];

const sha256 = (s) => crypto.createHash('sha256').update(s).digest('hex');

// { hashed: [{ id, scope, phrases: [[token hash, ...], ...] }], rules: [{ id, scope, re, match, pass }], allow: [{ id, rules, phrase, files }] } from file.
function loadRules(file = RULES_FILE) {
	const raw = JSON.parse(fs.readFileSync(file, 'utf8'));
	return { hashed: raw.hashed || [], rules: raw.rules || [], allow: raw.allow || [] };
}

// Tokens repeat endlessly across a tree: hash each distinct one once. The cache
// is found by a cheap number computed while the characters are read, so a
// repeated token costs no substring; an entry holds its token and the answer
// is used only when the token is the very one asked about (a clash falls back
// to hashing it again).
const tokenCache = new Map();
function hashToken(lower, s, e, key) {
	const hit = tokenCache.get(key);
	if (hit !== undefined && hit.token.length === e - s && lower.startsWith(hit.token, s)) return hit.hash;
	const token = lower.slice(s, e);
	const hash = sha256(token);
	if (hit === undefined) tokenCache.set(key, { token, hash });
	return hash;
}

// The [start, end) of each run of over 40 base64 characters ([A-Za-z0-9+/=]:
// an embedded image, packed data) in text, flat: start, end, start, end...
// A plain loop over the character codes: the regular expression for it tried
// every position inside a run.
function packedRuns(text) {
	const out = [];
	const n = text.length;
	let runStart = -1;
	for (let i = 0; i <= n; i++) {
		const c = i < n ? text.charCodeAt(i) : 0;
		if ((c >= 97 && c <= 122) || (c >= 65 && c <= 90) || (c >= 48 && c <= 57) || c === 43 || c === 47 || c === 61) {
			if (runStart < 0) runStart = i;
		} else if (runStart >= 0) {
			if (i - runStart >= 41) out.push(runStart, i);
			runStart = -1;
		}
	}
	return out;
}

// The lower-case alphanumeric tokens of text, as parallel arrays: where each
// starts and ends (in the lower-cased text) and its hash. A token over 40
// characters, or inside a packed run, is never a name: no hash (null).
let starts = new Int32Array(0);
let ends = new Int32Array(0);
let hashes = [];
function scanTokens(text) {
	const packed = packedRuns(text);
	const lower = text.toLowerCase();
	const n = lower.length;
	// Reused between calls (a token takes two characters at least with its
	// separator, so n / 2 + 1 places are enough); the result is read before the
	// next call.
	const room = (n >> 1) + 1;
	if (starts.length < room) {
		starts = new Int32Array(room);
		ends = new Int32Array(room);
		hashes = new Array(room).fill(null);
	}
	let count = 0;
	let p = 0;
	let i = 0;
	while (i < n) {
		let c = lower.charCodeAt(i);
		if (!((c >= 97 && c <= 122) || (c >= 48 && c <= 57))) { i++; continue; }
		const s = i;
		let key = c;
		for (i++; i < n; i++) {
			c = lower.charCodeAt(i);
			if (!((c >= 97 && c <= 122) || (c >= 48 && c <= 57))) break;
			key = (Math.imul(key, 31) + c) & 0x3fffffff;
		}
		while (p < packed.length && packed[p + 1] <= s) p += 2;
		const inPacked = p < packed.length && packed[p] <= s;
		starts[count] = s;
		ends[count] = i;
		hashes[count++] = i - s <= 40 && !inPacked ? hashToken(lower, s, i, key) : null;
	}
	return { starts, ends, hashes, count };
}

// The lower-case alphanumeric tokens of text, each { token, index, hash, sep }
// (sep: the characters between it and the next token).
function tokens(text) {
	const { starts, ends, hashes, count } = scanTokens(text);
	const lower = text.toLowerCase();
	const out = [];
	for (let k = 0; k < count; k++) out.push({ token: lower.slice(starts[k], ends[k]), index: starts[k], hash: hashes[k], sep: k + 1 < count ? text.slice(ends[k], starts[k + 1]) : '' });
	return out;
}

// Tokens of one name: joined by one space, hyphen, underscore, dot or slash,
// or by a line break ("decoded. Guides" is two sentences, not a name).
const JOIN = /^(?:[ \-_./]|\s*\n\s*)$/;

// Where text holds a phrase of a hashed group -> [{ rule, index }]: its
// tokens, one after another, hash to the phrase's.
function hashedHits(text, groups) {
	if (!groups.length) return [];
	// Every phrase of every group by its first token's hash: one look-up per
	// token, however many groups there are.
	const byFirst = new Map();
	groups.forEach((g, gi) => {
		for (const p of g.phrases) {
			if (!byFirst.has(p[0])) byFirst.set(p[0], []);
			byFirst.get(p[0]).push({ gi, p });
		}
	});
	const { starts, ends, hashes, count } = scanTokens(text);
	const perGroup = groups.map(() => []);
	for (let i = 0; i < count; i++) {
		const h = hashes[i];
		if (h === null) continue;
		const cands = byFirst.get(h);
		if (!cands) continue;
		for (const { gi, p } of cands) {
			let ok = true;
			for (let k = 0; k < p.length; k++) {
				if (i + k >= count || hashes[i + k] !== p[k] || (k > 0 && !JOIN.test(text.slice(ends[i + k - 1], starts[i + k])))) { ok = false; break; }
			}
			if (ok) perGroup[gi].push({ rule: groups[gi].id, index: starts[i] });
		}
	}
	return perGroup.flat();
}

// A rule's regular expression, compiled once (matchAll works on a copy, and
// the flag-less ones are only tested, so sharing them is safe).
const regexes = new Map();
function compiled(source, flags) {
	const key = `${flags}/${source}`;
	let re = regexes.get(key);
	if (!re) regexes.set(key, (re = new RegExp(source, flags)));
	return re;
}

// Where text breaks the rules of `scopes` -> [{ rule, index }] in text order.
// `find` (default hashedHits) lets a caller that holds one text to several
// checks share the token scan between them. `file` (a repository-relative path with forward slashes) lets the rules'
// `allow` entries pass their phrase in the files they name; without a file
// (a message, a branch name, a pull request) nothing is allowed.
function hits(text, { hashed, rules, allow = [], hashedHits: find = hashedHits }, scopes = MESSAGE_SCOPES, file = null) {
	let out = find(text, hashed.filter((g) => scopes.includes(g.scope)));
	for (const r of rules) {
		if (!scopes.includes(r.scope)) continue;
		for (const m of text.matchAll(compiled(r.re, 'gi'))) out.push({ rule: r.id, index: m.index });
	}
	for (const a of allow) {
		if (file == null || !a.files.some((f) => compiled(f, '').test(file))) continue;
		const spans = [...text.matchAll(new RegExp(a.phrase.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'), 'g'))].map((m) => [m.index, m.index + m[0].length]);
		out = out.filter((h) => !a.rules.includes(h.rule) || !spans.some(([s, e]) => h.index >= s && h.index < e));
	}
	return out.sort((a, b) => a.index - b.index);
}

// A phrase's entry for a hashed group: the hash of each of its tokens.
const phraseHashes = (phrase) => (phrase.toLowerCase().match(/[a-z0-9]+/g) || []).map(sha256);

// The 1-based line and column of index in text.
function lineCol(text, index) {
	const before = text.slice(0, index);
	const nl = before.lastIndexOf('\n');
	return { line: before.split('\n').length, col: index - nl };
}

// A commit message as git keeps it: no comment lines, nothing from the
// scissors line down (the diff `git commit -v` shows).
function commitMessage(text, comment = '#') {
	const out = [];
	for (const line of text.split('\n')) {
		if (line.startsWith(`${comment} ------------------------ >8 ------------------------`)) break;
		if (!line.startsWith(comment)) out.push(line);
	}
	return out.join('\n');
}

module.exports = { RULES_FILE, SCOPES, MESSAGE_SCOPES, loadRules, tokens, hashedHits, hits, phraseHashes, lineCol, commitMessage, sha256 };
