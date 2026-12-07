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
// Small English words that also stand in names and labels ("City of Dalaran",
// "{npc} in {area}"): a value equal to its key is only an untranslated
// leftover when the key reads as a sentence beyond these.
const FUNCTION_WORDS = new Set([
	'a', 'an', 'and', 'at', 'au', 'aux', 'da', 'das', 'de', 'der', 'des', 'die', 'do', 'du', 'e', 'el', 'en', 'for', 'in', 'la', 'le', 'les', 'mit', 'nach', 'o', 'of', 'on', 'the', 'to', 'um', 'uma', 'und', 'von', 'y',
]);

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
				if (!text.trim()) {
					violations.push(`${shown}: whitespace-only value in "${key.slice(0, 60)}"`);
				} else if (text !== text.trim()) {
					violations.push(`${shown}: leading or trailing whitespace in "${key.slice(0, 60)}"`);
				}
				if (text.includes('	')) {
					violations.push(`${shown}: tab character in value in "${key.slice(0, 60)}"`);
				}
				// A value under a third of a long key's length is a truncation or
				// a value pasted from another entry, not a translation. Chinese
				// locales legitimately compress far beyond that, so they are out.
				if (locale !== 'zhCN' && locale !== 'zhTW' && key.length >= 80 && text.length < key.length / 3) {
					violations.push(`${shown}: value is under a third of the key's length in "${key.slice(0, 60)}"`);
				}
				if (text === key) {
					const words = key.replace(/\{[a-z]+:\d+\}/g, '').match(/[A-Za-z]+/g) || [];
					const content = words.filter((w) => /^[a-z]/.test(w) && !FUNCTION_WORDS.has(w.toLowerCase()));
					if (words.length >= 4 && content.length >= 2) {
						violations.push(`${shown}: value is the English key in "${key.slice(0, 60)}"`);
					}
				}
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

// Two kinds of entry must never be empty, because an empty value does not
// fall back to English there: a pack's own texts (an empty title or note
// shows blank in the addons list) and interface strings (an empty value
// blanks the UI text, where a missing or commented-out key would show the
// English). Guide texts themselves may stay empty until translated — the
// token test above skips those — but _pack.lua entries are filled by the
// sync that writes the pack file.
test('pack texts and interface strings are filled', () => {
	const violations = [];
	let packChecked = 0;
	for (const locale of fs.readdirSync(BASE)) {
		const dir = path.join(BASE, locale);
		if (!fs.statSync(dir).isDirectory()) continue;
		const file = path.join(dir, '_pack.lua');
		if (!fs.existsSync(file)) continue;
		for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
			const m = ENTRY.exec(line);
			if (!m) continue;
			packChecked += 1;
			if (!m[2].trim()) violations.push(`${locale}/_pack.lua: empty value for "${m[1].slice(0, 60)}"`);
		}
	}
	const addon = path.join(__dirname, '..', 'addon');
	let interfaceChecked = 0;
	for (const name of fs.readdirSync(addon).sort()) {
		if (!name.startsWith('Polestar_')) continue;
		const file = path.join(addon, name, 'Interface.lua');
		if (!fs.existsSync(file)) continue;
		for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
			const m = /^L\["((?:[^"\\]|\\.)*)"\] = "((?:[^"\\]|\\.)*)",?\s*$/.exec(line);
			if (!m) continue;
			interfaceChecked += 1;
			if (!m[2].trim()) violations.push(`${name}: empty interface value for "${m[1].slice(0, 60)}"`);
		}
	}
	assert.ok(packChecked > 0, 'no _pack.lua entries found under guides/locales');
	assert.ok(interfaceChecked > 0, 'no interface strings found under addon/');
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});

// The observed-name records (data/i18n/names-observed/<locale>.json) are
// appended by hand in translation patches: the name fallbacks guides show
// before the client has cached a quest, NPC or object. A record without a
// token or a name, or two records giving one token different names, would
// leave the names build to pick one silently. Duplicates that agree on the
// name are harmless and allowed.
test('observed name records are complete and never conflict', () => {
	const dir = path.join(__dirname, '..', 'data', 'i18n', 'names-observed');
	const files = fs.readdirSync(dir).filter((f) => f.endsWith('.json')).sort();
	assert.ok(files.length > 0, 'no observed-name files found');
	const violations = [];
	let checked = 0;
	const walk = (value, records) => {
		if (Array.isArray(value)) {
			for (const v of value) walk(v, records);
		} else if (value && typeof value === 'object') {
			if ('token' in value) records.push(value);
			else for (const v of Object.values(value)) walk(v, records);
		}
	};
	for (const file of files) {
		let data;
		try {
			data = JSON.parse(fs.readFileSync(path.join(dir, file), 'utf8'));
		} catch (e) {
			violations.push(`${file}: invalid JSON (${e.message})`);
			continue;
		}
		const records = [];
		walk(data, records);
		checked += records.length;
		const byToken = new Map();
		for (const record of records) {
			const { token, name, source, build, sha256, ref } = record;
			if (!Number.isInteger(ref)) {
				violations.push(`${file}: record ${token} has no integer ref`);
			}
			if (source === 'client-wdb' && (typeof build !== 'string' || !build || typeof sha256 !== 'string' || !/^[0-9a-f]{64}$/.test(sha256))) {
				violations.push(`${file}: client-wdb record ${token} without a build and sha256`);
			} else if (sha256 !== undefined && (typeof sha256 !== 'string' || !/^[0-9a-f]{64}$/.test(sha256))) {
				violations.push(`${file}: record ${token} has a malformed sha256`);
			}
			if (typeof token !== 'string' || !/^[a-z]+:\d+$/.test(token) || typeof name !== 'string' || !name) {
				violations.push(`${file}: incomplete record ${JSON.stringify(record).slice(0, 80)}`);
			} else if (byToken.has(token) && byToken.get(token) !== name) {
				violations.push(`${file}: ${token} named both "${byToken.get(token)}" and "${name}"`);
			} else {
				byToken.set(token, name);
			}
		}
	}
	assert.ok(checked > 0, 'no observed name records found');
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});

// `forge i18n guides sync` writes a locale file for every English guide, so
// at any synced tree each locale's files (besides _pack.lua) are exactly
// guides/forever/**/*.guide with a .lua suffix. The drift test above
// compares the locales with each other; this one compares them with the
// English guides, so a guide added without a sync fails here even though
// every locale agrees in missing it.
test('every English guide has a file in every locale', () => {
	const guides = path.join(__dirname, '..', 'guides');
	const expected = new Set();
	const walkGuides = (dir) => {
		for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
			const p = path.join(dir, e.name);
			if (e.isDirectory()) walkGuides(p);
			else if (e.name.endsWith('.guide')) expected.add(path.relative(guides, p).replace(/\.guide$/, '.lua'));
		}
	};
	walkGuides(path.join(guides, 'forever'));
	assert.ok(expected.size > 0, 'no English guides found under guides/forever');
	const violations = [];
	for (const locale of fs.readdirSync(BASE).sort()) {
		const dir = path.join(BASE, locale);
		if (!fs.statSync(dir).isDirectory()) continue;
		const have = new Set(luaFiles(dir).map((f) => path.relative(dir, f)));
		have.delete('_pack.lua');
		for (const rel of expected) {
			if (!have.has(rel)) violations.push(`${locale}/${rel}: no locale file for its English guide`);
		}
		for (const rel of have) {
			if (!expected.has(rel)) violations.push(`${locale}/${rel}: locale file without an English guide`);
		}
	}
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});

// The locale files are UTF-8 text a Lua string holds byte for byte: invalid
// bytes render as mojibake in game, and a byte order mark is bytes no other
// file has. A live key written twice in one file is silently overridden by
// its second value — the drift test catches that only when the other locales
// disagree, so a duplicate the sync itself produced would pass everywhere.
test('locale files are valid UTF-8 without duplicate keys', () => {
	const decoder = new TextDecoder('utf-8', { fatal: true });
	const violations = [];
	let checked = 0;
	const decode = (file, shown) => {
		const bytes = fs.readFileSync(file);
		if (bytes[0] === 0xef && bytes[1] === 0xbb && bytes[2] === 0xbf) {
			violations.push(`${shown}: starts with a byte order mark`);
		}
		try {
			const text = decoder.decode(bytes);
			if (/[\uFFFD\u0000-\u0008\u000B\u000C\u000E-\u001F\u007F]/.test(text)) {
				violations.push(`${shown}: replacement or control characters`);
			}
			return text;
		} catch {
			violations.push(`${shown}: not valid UTF-8`);
			return null;
		}
	};
	const duplicates = (shown, files, keyOf) => {
		for (const file of files) {
			const text = decode(file, shown(file));
			if (text === null) continue;
			checked += 1;
			const seen = new Set();
			for (const line of text.split('\n')) {
				const key = keyOf(line);
				if (!key) continue;
				if (seen.has(key)) violations.push(`${shown(file)}: duplicate key "${key.slice(0, 60)}"`);
				seen.add(key);
			}
		}
	};
	for (const locale of fs.readdirSync(BASE).sort()) {
		const dir = path.join(BASE, locale);
		if (!fs.statSync(dir).isDirectory()) continue;
		duplicates(
			(f) => `${locale}/${path.relative(dir, f)}`,
			luaFiles(dir),
			(line) => (ENTRY.exec(line) || [])[1],
		);
	}
	const addon = path.join(__dirname, '..', 'addon');
	const interfaceFiles = [];
	for (const name of fs.readdirSync(addon).sort()) {
		if (!name.startsWith('Polestar_')) continue;
		const file = path.join(addon, name, 'Interface.lua');
		if (fs.existsSync(file)) interfaceFiles.push(file);
	}
	const interfaceKey = (line) => (/^L\["((?:[^"\\]|\\.)*)"\] = /.exec(line) || [])[1];
	duplicates((f) => path.basename(path.dirname(f)), interfaceFiles, interfaceKey);
	const namesDir = path.join(__dirname, '..', 'data', 'i18n', 'names-observed');
	for (const file of fs.readdirSync(namesDir).filter((f) => f.endsWith('.json'))) {
		if (decode(path.join(namesDir, file), file) !== null) checked += 1;
	}
	assert.ok(checked > 0, 'no locale files found to decode');
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});

// A long text shared word-for-word between two unrelated locales is a copy
// from the wrong language's file, not a translation: short labels and proper
// names can legitimately coincide, and the two same-language pairs
// (esES/esMX, zhCN/zhTW) share their wording by design, so both are out of
// scope. Threshold is on the text outside {kind:id} tokens.
test('no long guide text is shared word-for-word across unrelated locales', () => {
	const locales = fs.readdirSync(BASE)
		.filter((d) => fs.statSync(path.join(BASE, d)).isDirectory())
		.sort();
	assert.ok(locales.length > 1, 'need at least two locales to compare');
	const sameLanguage = new Set(['esES|esMX', 'zhCN|zhTW']);
	const byLocale = new Map();
	for (const locale of locales) {
		const dir = path.join(BASE, locale);
		const filled = new Map();
		for (const file of luaFiles(dir)) {
			const rel = path.relative(dir, file);
			for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
				const m = ENTRY.exec(line);
				if (m && m[2]) filled.set(`${rel}\0${m[1]}`, m[2]);
			}
		}
		byLocale.set(locale, filled);
	}
	const violations = [];
	for (let i = 0; i < locales.length; i++) {
		for (let j = i + 1; j < locales.length; j++) {
			const [a, b] = [locales[i], locales[j]];
			if (sameLanguage.has(`${a}|${b}`)) continue;
			const [mapA, mapB] = [byLocale.get(a), byLocale.get(b)];
			const [smaller, larger, first, second] = mapA.size <= mapB.size ? [mapA, mapB, a, b] : [mapB, mapA, b, a];
			for (const [id, text] of smaller) {
				if (larger.get(id) !== text) continue;
				if (text.replace(TOKEN, '').trim().length < 40) continue;
				const rel = id.slice(0, id.indexOf('\0'));
				const key = id.slice(id.indexOf('\0') + 1);
				violations.push(`${first}/${second}: identical long text in ${rel} for "${key.slice(0, 60)}"`);
			}
		}
	}
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});

// Every locale file starts with a sync-written header naming its locale
// ("-- German (deDE): ...", and for guide files the `forge i18n guides sync
// <locale>` line that wrote it). A file copied whole from another locale's
// folder keeps that locale's header unless it is rewritten, so a header
// naming a different locale marks the copy even where its entries are too
// short for the shared-text check above to see.
test('every locale file header names its own locale', () => {
	const violations = [];
	let checked = 0;
	const check = (file, locale, shown, syncLine) => {
		checked += 1;
		const head = fs.readFileSync(file, 'utf8').split('\n').slice(0, 6).join('\n');
		if (!head.includes(`(${locale})`)) violations.push(`${shown}: header does not name ${locale}`);
		if (syncLine && !head.includes(`guides sync ${locale}`)) {
			violations.push(`${shown}: header lacks the guides sync line for ${locale}`);
		}
	};
	for (const locale of fs.readdirSync(BASE).sort()) {
		const dir = path.join(BASE, locale);
		if (!fs.statSync(dir).isDirectory()) continue;
		for (const file of luaFiles(dir)) check(file, locale, `${locale}/${path.relative(dir, file)}`, true);
	}
	const addon = path.join(__dirname, '..', 'addon');
	for (const name of fs.readdirSync(addon).sort()) {
		if (!name.startsWith('Polestar_')) continue;
		const file = path.join(addon, name, 'Interface.lua');
		if (fs.existsSync(file)) check(file, name.slice('Polestar_'.length), name);
	}
	assert.ok(checked > 0, 'no locale files found to check');
	assert.equal(violations.length, 0, violations.slice(0, 20).join('\n'));
});
