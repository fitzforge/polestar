'use strict';
// tools/issue-comment.js (#4144), the maintainers' one way to post on an issue, with a stand-in gh that records its
// calls and answers with a canned issue. The refused words come from the rules' own examples
// (tools/lib/public-text.json), so this file spells none.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { spawnSync } = require('node:child_process');
const { loadRules } = require('../tools/lib/public-text');

const ROOT = path.join(__dirname, '..');
const SCRIPT = path.join(ROOT, 'tools', 'issue-comment.js');
const COMMENT_RULE = loadRules().rules.find((r) => r.scope === 'comment');
const SEEN = '2026-12-01T10:00:00Z';

// A folder with a stand-in gh: `api user` answers "maint", `issue view` the comments given, every call is logged.
function stage(comments = []) {
	const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'issue-comment-'));
	const gh = path.join(dir, 'gh');
	fs.writeFileSync(gh, `#!${process.execPath}
const fs = require('fs');
const args = process.argv.slice(2);
fs.appendFileSync(${JSON.stringify(path.join(dir, 'calls.jsonl'))}, JSON.stringify(args) + '\\n');
if (args[0] === 'api') console.log('maint');
else if (args[0] === 'issue' && args[1] === 'view') console.log(${JSON.stringify(JSON.stringify({ comments }))});
`);
	fs.chmodSync(gh, 0o755);
	const run = (body, ...args) => {
		const file = path.join(dir, 'body.md');
		if (body !== null) fs.writeFileSync(file, body);
		const r = spawnSync(process.execPath, [SCRIPT, '42', body === null ? '-' : file, '--seen', SEEN, ...args], { encoding: 'utf8', env: { ...process.env, GH: gh } });
		return { status: r.status, out: r.stdout + r.stderr };
	};
	const calls = () => (fs.existsSync(path.join(dir, 'calls.jsonl')) ? fs.readFileSync(path.join(dir, 'calls.jsonl'), 'utf8').trim().split('\n').map((l) => JSON.parse(l)) : []);
	const posts = () => calls().filter((c) => c[0] === 'issue' && c[1] !== 'view').map((c) => c.slice(0, 2).join(' '));
	return { run, calls, posts };
}
const at = (login, createdAt, body = 'a reply') => ({ author: { login }, createdAt, body });

test('a comment that breaks a comment rule is refused before gh is asked anything, and only the rule and place are named', () => {
	const s = stage();
	const word = COMMENT_RULE.match[0];
	const r = s.run(`Thanks for the report.\n${word}\n`);
	assert.equal(r.status, 1);
	const col = word.search(new RegExp(COMMENT_RULE.re, 'i')) + 1;
	assert.match(r.out, new RegExp(`#42 comment, line 2 column ${col}: public-text rule ${COMMENT_RULE.id}`));
	assert.ok(!r.out.includes(word), 'the output never repeats the words');
	assert.deepEqual(s.calls(), []);
	// The same words are fine in a pull request's text, which the comment rules do not hold.
	const file = path.join(os.tmpdir(), `issue-comment-pr-${process.pid}.md`);
	fs.writeFileSync(file, word);
	assert.equal(spawnSync(process.execPath, [path.join(ROOT, 'tools', 'public-text.js'), file]).status, 0);
	fs.rmSync(file);
});

test('a person\'s comment after the one read stops the post; the account\'s own and a bot\'s do not, a relayed player reply does', () => {
	const old = [at('player', '2026-12-01T09:00:00Z')];
	const quiet = stage([...old, at('maint', '2026-12-01T11:00:00Z'), at('github-actions', '2026-12-01T11:00:00Z'), at('renovate[bot]', '2026-12-01T12:00:00Z')]);
	assert.equal(quiet.run('Fixed on next.').status, 0);
	assert.deepEqual(quiet.posts(), ['issue comment']);
	for (const late of [at('player', '2026-12-01T10:30:00Z'), at('maint', '2026-12-01T10:30:00Z', '<!-- polestar-bot:followup --> from Discord')]) {
		const s = stage([...old, late]);
		const r = s.run('Fixed on next.');
		assert.equal(r.status, 1);
		assert.match(r.out, /1 comment\(s\) since .*read them first/);
		assert.deepEqual(s.posts(), []);
		assert.equal(s.run('Fixed on next.', '--force').status, 0);
		assert.deepEqual(s.posts(), ['issue comment']);
	}
});

test('the comment, labels, milestone and close go out in that order; a comment already there is not posted again', () => {
	const s = stage();
	assert.equal(s.run('Same cause as #7.', '--label', 'duplicate', '--rm-label', 'confirmed', '--milestone', '0.4.6', '--close', 'dup:7').status, 0);
	assert.deepEqual(s.calls().filter((c) => c[1] !== 'view' && c[0] !== 'api'), [
		['issue', 'comment', '42', '-R', 'fitzforge/polestar', '--body', 'Same cause as #7.'],
		['issue', 'edit', '42', '-R', 'fitzforge/polestar', '--add-label', 'duplicate', '--remove-label', 'confirmed', '--milestone', '0.4.6'],
		['issue', 'close', '42', '-R', 'fitzforge/polestar', '--duplicate-of', '7'],
	]);
	const again = stage([at('maint', '2026-12-01T09:00:00Z', 'Same cause as #7.')]);
	const r = again.run('Same cause as #7.\n', '--close', 'not-planned');
	assert.equal(r.status, 0);
	assert.match(r.out, /already there/);
	assert.deepEqual(again.calls().filter((c) => c[1] === 'close' || c[1] === 'comment'), [['issue', 'close', '42', '-R', 'fitzforge/polestar', '--reason', 'not planned']]);
	const dry = stage();
	assert.equal(dry.run(null, '--label', 'confirmed', '--dry').status, 0);
	assert.deepEqual(dry.posts(), [], 'a dry run posts nothing');
});

test('a close it does not know, a missing --seen or a stray option is a usage error', () => {
	const s = stage();
	assert.equal(s.run('ok', '--close', 'wontfix').status, 2);
	assert.equal(spawnSync(process.execPath, [SCRIPT, '42', '-']).status, 2);
	assert.equal(s.run('ok', '--lots').status, 2);
	assert.deepEqual(s.calls(), []);
});
