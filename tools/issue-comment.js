#!/usr/bin/env node
'use strict';
// The one way the maintainers post on an issue or pull request (#4144): the comment is held to every public-text
// rule (tools/lib/public-text.json, the comment rules included: no local paths, private sources or anything
// personal), a person's comment newer than the last one read stops it, the same comment is never posted twice, and
// then the comment, the labels, the milestone and the close go out through `gh`.
//
//   node tools/issue-comment.js N BODY.md --seen ISO [--label L]... [--rm-label L]... [--milestone M]
//                               [--close completed|not-planned|dup:M] [--repo OWNER/NAME] [--force] [--dry]
//
//   BODY.md       the comment; "-" posts none (labels, milestone or close only)
//   --seen ISO    when the newest comment you read was posted (the issue's own time when it had none); a person's
//                 comment after it stops the post: read it, then run again with its time
//   --force       post even so
//   --dry         check, then print what it would do and do nothing
// Exit 0: posted (or nothing new to post); 1: refused (public text, a newer comment, gh failed); 2: usage.
// GH names the gh executable (default gh).

const fs = require('node:fs');
const { spawnSync } = require('node:child_process');
const { SCOPES, loadRules, hits, lineCol } = require('./lib/public-text');

const USAGE = 'usage: node tools/issue-comment.js N BODY.md --seen ISO [--label L]... [--rm-label L]... [--milestone M] [--close completed|not-planned|dup:M] [--repo OWNER/NAME] [--force] [--dry]';
const CLOSE = /^(completed|not-planned|dup:\d+)$/;
// The Discord bridge posts a player's reply as the maintainers' account, marked so it reads as the player's.
const RELAYED = 'polestar-bot:followup';

function parse(argv) {
	const o = { labels: [], rmLabels: [], repo: 'fitzforge/polestar', force: false, dry: false, args: [] };
	for (let i = 0; i < argv.length; i++) {
		const a = argv[i];
		const value = () => {
			if (i + 1 >= argv.length) throw new Error(`${a} needs a value`);
			return argv[++i];
		};
		if (a === '--seen') o.seen = value();
		else if (a === '--label') o.labels.push(value());
		else if (a === '--rm-label') o.rmLabels.push(value());
		else if (a === '--milestone') o.milestone = value();
		else if (a === '--close') o.close = value();
		else if (a === '--repo') o.repo = value();
		else if (a === '--force') o.force = true;
		else if (a === '--dry') o.dry = true;
		else if (a.startsWith('--')) throw new Error(`unknown option ${a}`);
		else o.args.push(a);
	}
	if (o.args.length !== 2 || !/^\d+$/.test(o.args[0])) throw new Error('an issue number and a body file');
	if (!o.seen || Number.isNaN(Date.parse(o.seen))) throw new Error('--seen needs the time of the newest comment read');
	if (o.close && !CLOSE.test(o.close)) throw new Error(`--close ${o.close}: completed, not-planned or dup:N`);
	[o.n, o.bodyFile] = o.args;
	return o;
}

function gh(args) {
	const r = spawnSync(process.env.GH || 'gh', args, { encoding: 'utf8', maxBuffer: 1 << 26 });
	if (r.error || r.status !== 0) throw new Error(`gh ${args.slice(0, 2).join(' ')}: ${(r.stderr || String(r.error)).trim()}`);
	return r.stdout;
}

// The comment's public-text findings, as lines naming the rule and the place, never the words.
function findings(body) {
	return hits(body, loadRules(), SCOPES).map((h) => {
		const { line, col } = lineCol(body, h.index);
		return `line ${line} column ${col}: public-text rule ${h.rule}`;
	});
}

// The comments a person posted after `seen`: not a bot's, not the posting account's own unless the bridge relayed it.
function newer(comments, seen, me) {
	const t = Date.parse(seen);
	return comments.filter((c) => {
		const who = (c.author && c.author.login) || '';
		if (Date.parse(c.createdAt) <= t || who.endsWith('[bot]') || who === 'github-actions') return false;
		return who !== me || (c.body || '').includes(RELAYED);
	});
}

// The gh calls that post `body` and apply the options.
function actions(o, body) {
	const at = [o.n, '-R', o.repo];
	const out = [];
	if (body) out.push(['issue', 'comment', ...at, '--body', body]);
	const edit = [...o.labels.flatMap((l) => ['--add-label', l]), ...o.rmLabels.flatMap((l) => ['--remove-label', l]), ...(o.milestone ? ['--milestone', o.milestone] : [])];
	if (edit.length) out.push(['issue', 'edit', ...at, ...edit]);
	if (o.close) out.push(o.close.startsWith('dup:') ? ['issue', 'close', ...at, '--duplicate-of', o.close.slice(4)] : ['issue', 'close', ...at, '--reason', o.close.replace('-', ' ')]);
	return out;
}

function main(argv) {
	let o;
	try {
		o = parse(argv);
	} catch (e) {
		console.error(`${e.message}\n${USAGE}`);
		return 2;
	}
	let body = o.bodyFile === '-' ? null : fs.readFileSync(o.bodyFile, 'utf8').trim();
	if (body !== null && !body) {
		console.error(`${o.bodyFile} is empty; "-" posts no comment`);
		return 2;
	}
	if (body) {
		const found = findings(body);
		if (found.length) {
			for (const f of found) console.error(`#${o.n} comment, ${f}`);
			console.error(`Nothing was posted. Reword the lines named (CONTRIBUTING.md, "Commits and pull requests"; tools/lib/public-text.json).`);
			return 1;
		}
	}
	try {
		const me = gh(['api', 'user', '--jq', '.login']).trim();
		const { comments = [] } = JSON.parse(gh(['issue', 'view', o.n, '-R', o.repo, '--json', 'comments']));
		const late = newer(comments, o.seen, me);
		if (late.length && !o.force) {
			console.error(`#${o.n}: ${late.length} comment(s) since ${o.seen}; read them first: ${late.map((c) => `${c.author.login} ${c.createdAt}`).join('; ')}`);
			return 1;
		}
		if (body && comments.some((c) => (c.body || '').trim() === body)) {
			console.log(`#${o.n}: the same comment is already there`);
			body = null;
		}
		for (const a of actions(o, body)) {
			if (o.dry) console.log(`would run: gh ${a.map((x) => (x.length > 60 ? `${x.slice(0, 57)}...` : x)).join(' ')}`);
			else gh(a);
		}
	} catch (e) {
		console.error(e.message);
		return 1;
	}
	if (!o.dry) console.log(`#${o.n}: done`);
	return 0;
}

if (require.main === module) process.exitCode = main(process.argv.slice(2));

module.exports = { main, parse, newer, actions };
