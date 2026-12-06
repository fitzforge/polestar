'use strict';
// A filled locale guide text must carry the English key's {kind:id} tokens
// and its line breaks: a dropped token loses a name, item or place in game,
// and a doubled escape shows as "\n" on screen. Empty texts (not yet
// translated) are skipped. Two deviations the files themselves mark are
// allowed: a token the comment above the entry calls "(no name in this
// language: may be words)" may be dropped and written as words, and a token
// from a "-- plural, as words:" line may be added for an English plural.
// This reads guides/locales/ only — no data pack, no Lua — so it runs where
// `forge i18n guides check` cannot (that check needs the compiled packs).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const BASE = path.join(__dirname, '..', 'guides', 'locales');
const ENTRY = /^\t\["((?:[^"\\]|\\.)*)"\] = "((?:[^"\\]|\\.)*)",?\s*$/;
const TOKEN = /\{[a-z]+:\d+\}/g;

function luaFiles(dir) {
	const out = [];
	for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
		const p = path.join(dir, e.name);
		if (e.isDirectory()) out.push(...luaFiles(p));
		else if (e.name.endsWith('.lua')) out.push(p);
	}
	return out;
}

function tokenCounts(s) {
	const counts = new Map();
	for (const t of s.match(TOKEN) || []) counts.set(t, (counts.get(t) || 0) + 1);
	return counts;
}

function tokensIn(s) {
	return new Set(s.match(TOKEN) || []);
}

// Tokens the comments above an entry mark "(no name in this language: may be
// words)": written as words in the translation instead of kept as a token.
function wordsAllowed(commentText) {
	const allowed = new Set();
	for (const segment of commentText.split('·')) {
		if (segment.includes('no name in this language')) {
			for (const t of tokensIn(segment)) allowed.add(t);
		}
	}
	return allowed;
}

// Tokens from "-- plural, as words:" lines: the English writes the plural in
// words and the translation may use the singular's token for it.
function pluralAllowed(commentText) {
	const allowed = new Set();
	for (const line of commentText.split('\n')) {
		if (line.includes('plural, as words')) {
			for (const t of tokensIn(line)) allowed.add(t);
		}
	}
	return allowed;
}

test('filled locale guide texts keep the English tokens and line breaks', () => {
	const violations = [];
	let scanned = 0;
	let filled = 0;
	for (const locale of fs.readdirSync(BASE)) {
		const dir = path.join(BASE, locale);
		if (!fs.statSync(dir).isDirectory()) continue;
		for (const file of luaFiles(dir)) {
			if (path.basename(file) === '_pack.lua') continue;
			const shown = `${locale}/${path.relative(dir, file)}`;
			let comments = '';
			for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
				if (line.startsWith('\t--')) {
					comments += `${line}\n`;
					continue;
				}
				const m = ENTRY.exec(line);
				if (!m) {
					if (line.trim()) comments = '';
					continue;
				}
				const [, key, text] = m;
				const above = comments;
				comments = '';
				scanned += 1;
				if (!text) continue;
				filled += 1;
				if (text.includes('\\\\n')) {
					violations.push(`${shown}: doubled escape in "${key.slice(0, 60)}"`);
				}
				if (key.split('\\n').length !== text.split('\\n').length) {
					violations.push(`${shown}: line breaks differ in "${key.slice(0, 60)}"`);
				}
				const want = tokenCounts(key);
				const got = tokenCounts(text);
				const asWords = wordsAllowed(above);
				const asPlural = pluralAllowed(above);
				for (const [t, n] of want) {
					if ((got.get(t) || 0) < n && !asWords.has(t)) {
						violations.push(`${shown}: drops ${t} in "${key.slice(0, 60)}"`);
					}
				}
				for (const [t, n] of got) {
					if (n > (want.get(t) || 0) && !asPlural.has(t)) {
						violations.push(`${shown}: adds ${t} in "${key.slice(0, 60)}"`);
					}
				}
			}
		}
	}
	assert.ok(scanned > 0, 'no locale guide entries found under guides/locales');
	assert.ok(filled > 0, 'no filled locale entries found');
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});

// `forge i18n guides sync` writes the same keys into every locale's files,
// so at any synced tree each locale carries the same guide files with the
// same keys in the same order. A locale missing a file or a key shows the
// English text for that step even where its own translation of the same
// English stands in another guide — the drift this catches. Values are not
// compared here (they legitimately differ, empty included); the first
// locale (alphabetically) is the reference the others must match.
test('every locale carries the same guide files and keys', () => {
	const locales = fs.readdirSync(BASE)
		.filter((d) => fs.statSync(path.join(BASE, d)).isDirectory())
		.sort();
	assert.ok(locales.length > 1, 'need at least two locales to compare');
	const keysOf = (locale) => {
		const dir = path.join(BASE, locale);
		const map = new Map();
		for (const file of luaFiles(dir)) {
			const keys = [];
			for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
				const m = ENTRY.exec(line);
				if (m) keys.push(m[1]);
			}
			map.set(path.relative(dir, file), keys);
		}
		return map;
	};
	const [reference, ...others] = locales;
	const want = keysOf(reference);
	const violations = [];
	for (const locale of others) {
		const got = keysOf(locale);
		for (const rel of want.keys()) {
			if (!got.has(rel)) violations.push(`${locale}/${rel}: file missing (in ${reference})`);
		}
		for (const rel of got.keys()) {
			if (!want.has(rel)) violations.push(`${locale}/${rel}: extra file (not in ${reference})`);
		}
		for (const [rel, keys] of want) {
			const other = got.get(rel);
			if (!other || JSON.stringify(other) === JSON.stringify(keys)) continue;
			const at = keys.findIndex((k, i) => other[i] !== k);
			const shown = at >= 0 ? keys[at] ?? other[at] : keys[0];
			violations.push(`${locale}/${rel}: keys differ from ${reference} at "${String(shown).slice(0, 60)}"`);
		}
	}
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});

// An interface string is formatted with the English key's arguments: if the
// translation's format specs disagree — a %d where the key has %s, a dropped
// spec, a bare % that ends the format — the text crashes or prints the wrong
// value. Specs are compared under positional normalization: sequential specs
// take indices in order, %n$s/%n$d name their argument (translations reorder
// for grammar), and %% is a literal percent, never a spec. Only s/d/i/f
// conversions are checked; keys whose own % is a stray (a literal percent in
// a display string, never formatted) are skipped, as are their values.
const SPEC = /%(?:(\d+)\$)?[#0\- +]*\d*(?:\.\d+)?([sdif])/y;

function formatSpecs(s) {
	const specs = [];
	let stray = false;
	let sequential = 0;
	for (let i = 0; i < s.length; i++) {
		if (s[i] !== '%') continue;
		if (s[i + 1] === '%') {
			i += 1;
			continue;
		}
		SPEC.lastIndex = i;
		const m = SPEC.exec(s);
		if (!m) {
			stray = true;
			continue;
		}
		const index = m[1] ? Number(m[1]) : ++sequential;
		specs.push([index, m[2]]);
		i = SPEC.lastIndex - 1;
	}
	specs.sort((a, b) => a[0] - b[0]);
	return { specs, stray };
}

test('interface strings keep the format specs of their English key', () => {
	const addon = path.join(__dirname, '..', 'addon');
	const violations = [];
	let checked = 0;
	for (const name of fs.readdirSync(addon).sort()) {
		if (!name.startsWith('Polestar_')) continue;
		const file = path.join(addon, name, 'Interface.lua');
		if (!fs.existsSync(file)) continue;
		for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
			const m = /^L\["((?:[^"\\]|\\.)*)"\] = "((?:[^"\\]|\\.)*)",?\s*$/.exec(line);
			if (!m) continue;
			const [, key, text] = m;
			const want = formatSpecs(key);
			if (want.stray || want.specs.length === 0) continue;
			checked += 1;
			const got = formatSpecs(text);
			if (got.stray || JSON.stringify(got.specs) !== JSON.stringify(want.specs)) {
				violations.push(`${name}: format specs differ in "${key.slice(0, 60)}"`);
			}
		}
	}
	assert.ok(checked > 0, 'no formatted interface strings found under addon/');
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});
