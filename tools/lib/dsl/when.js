'use strict';
// `when` on a step (docs/GUIDE_FORMAT.md, "Conditions checked during play"):
// the step applies only while each of its predicates holds when the route
// reaches it. The addon checks them (addon/Polestar/Core/Engine.lua,
// Own.whenFails) and keeps the outcome once the route has moved past the step.
//
// parseWhen(rest) -> { value } | { error }
//   rest: the line after `when`, as written. One predicate per `when` line:
//   level<N  level<=N  level>N  level>=N     the character's level; N may be a
//                                             point inside a level: 12.5, 12+2500
//   [!]onquest <quest>[,<quest>...]           any of the quests is in the log (! none is)
//   [!]complete <quest>                       the quest is in the log, ready to turn in
//   [!]turnedin <quest>                       the quest is handed in
//   [!]available <quest>                      the quest can be taken now
//   [!]has <item> [xN]                        the bags hold N (default 1) or more
//   [!]upgrade <item>                         Polestar's gear advice rates the item an upgrade
//   [!]zone "<Name>"  [!]subzone "<Name>"     the zone or subzone text reads so
//   [!]bound "<Location>"                     the hearthstone is bound there
//   [!]dungeon "<Name>"                       the player chose to run that dungeon
//   money<A  money<=A  money>A  money>=A     the character's money; A as copper or 1g50s / 7s / 25c
//   [!]done <label>                           the step so labelled was completed, not skipped
//   [!]skill <Profession> <N>                 the profession's skill rank is N or more
//   [!]cooldown item <item>                   the item (or spell) is on cooldown, the global
//   [!]cooldown spell <spell>                 cooldown aside
//   [!]group <quest>                          the player chose to do that group quest (! to skip it);
//                                             the route waits at the step until they answer
//   [!]knows <spell>                          the character knows the spell (spellbook or recipe)
//   [!]taxi "<Flight point>"                  the character knows that flight path
//   [!]rep <Faction> <Standing>[+<points>]    the standing with the faction is that or higher; with
//                                             points, that many points into the standing or higher
//   [!]buff <spell>                           the character has that aura (a buff or a debuff)
//   [!]equipped <item>                        the character wears the item
//   [!]indoors                                the character is indoors (a cave, a mine, a building)
//   [!]party [N]                              the character is in a party (up to five players, never a raid) of N or more
//                                             players, the character among them (N 2-5; alone: none)
//   [!]spec <spell>                           the character knows that profession specialisation, or knows
//                                             none of its choice and picked it in the guide window (SPECS)
//   [!]way <key>                              the player picked that way of the guide's choice (a `way` goal's
//                                             row): kept per character and guide
// value = { k, neg?, op?, n?, frac?, q?, item?, spell?, name?, label?, faction?, standing?, points?, way? }; `q` is a list for onquest.

const { levelPoint } = require('../game/xp');
const { readMoney } = require('./money');

const INT_RE = /^\d+$/;
const KINDS = ['level', 'money', 'onquest', 'complete', 'turnedin', 'available', 'has', 'upgrade', 'zone', 'subzone', 'bound', 'dungeon', 'done', 'skill', 'cooldown', 'group', 'knows', 'taxi', 'rep', 'buff', 'equipped', 'indoors', 'spec', 'way', 'party'];
// Profession specialisations, each a list of the spells a character learns one of, with the client's names
// (SpellName, build 1.60.1.70532): the `spec` goal and predicate (docs/GUIDE_FORMAT.md, "Specialisations").
const SPECS = [
	[[9788, 'Armorsmith'], [9787, 'Weaponsmith']],
	[[17041, 'Master Axesmith'], [17040, 'Master Hammersmith'], [17039, 'Master Swordsmith']],
	[[20219, 'Gnomish Engineer'], [20222, 'Goblin Engineer']],
	[[10656, 'Dragonscale Leatherworking'], [10658, 'Elemental Leatherworking'], [10660, 'Tribal Leatherworking']],
];
// The list of specialisation spells `spell` is one of, or undefined.
const specList = (spell) => SPECS.find((l) => l.some(([s]) => s === Number(spell)));
// The standings, as the `rep` goal and predicate name them (1 Hated .. 8 Exalted).
const STANDINGS = { hated: 1, hostile: 2, unfriendly: 3, neutral: 4, friendly: 5, honored: 6, revered: 7, exalted: 8 };
// "Revered", "7", "Revered+12000" -> { value, points? } | { error } | null (not a standing at all).
// Points count from the start of the standing (the reputation bar's own number).
function readStandingText(text) {
	const m = /^([A-Za-z]+|\d+)(?:\+(\d+))?$/.exec(String(text || ''));
	if (!m) return null;
	const word = m[1].toLowerCase();
	let value;
	if (Object.hasOwn(STANDINGS, word)) value = STANDINGS[word];
	else if (INT_RE.test(m[1])) {
		value = Number(m[1]);
		if (value < 1 || value > 8) return { error: `standing ${m[1]} is out of range (1-8, or Hated..Exalted)` };
	} else return null;
	if (m[2] === undefined) return { value };
	const points = Number(m[2]);
	if (points < 1) return { error: 'points inside a standing start at 1: write the standing alone for its start' };
	if (value === 8 && points > 999) return { error: 'Exalted has 999 points at most' };
	return { value, points };
}
// A step label, as parse.js reads `label <name>`.
const LABEL_RE = /^[A-Za-z0-9_-]+$/;
// The least and the most players a `party` predicate may name: two make a party, five fill one.
const PARTY_MIN = 2;
const PARTY_MAX = 5;
// A way of a guide's choice, as the `way` goal and predicate name it ("meat", "fish-auction").
const WAY_RE = /^[a-z][a-z0-9-]*$/;
const QUEST_ONE = new Set(['complete', 'turnedin', 'available', 'group']);
const PLACE = new Set(['zone', 'subzone', 'bound']);
const USAGE = `predicates: level<N, level>=N, money>=1s, [!]onquest <quest>, [!]complete <quest>, [!]turnedin <quest>, [!]available <quest>, [!]has <item> [xN], [!]upgrade <item>, [!]zone "<Name>", [!]subzone "<Name>", [!]bound "<Location>", [!]dungeon "<Name>", [!]done <label>, [!]skill <Profession> <N>, [!]cooldown item <item>, [!]cooldown spell <spell>, [!]group <quest>, [!]knows <spell>, [!]taxi "<Flight point>", [!]rep <Faction> <Standing>[+<points>], [!]buff <spell>, [!]equipped <item>, [!]indoors, [!]spec <spell>, [!]way <key>, [!]party [N]`;

// A name written quoted or bare: `"Razor Hill"` or `Razor Hill`.
function nameOf(text) {
	const t = text.trim();
	const q = /^"((?:[^"\\]|\\.)*)"$/.exec(t);
	if (q) return q[1].replace(/\\(["\\])/g, '$1').trim();
	return t.includes('"') ? null : t;
}

function parseWhen(rest) {
	const text = String(rest || '').trim();
	if (!text) return { error: '`when` needs a predicate', hint: USAGE };
	const lv = /^(!?)level\s*(<=|>=|<|>)\s*(\d+(?:\.\d+|\+\d+)?)$/i.exec(text);
	if (lv) {
		if (lv[1]) return { error: '`level` takes no `!`: turn the comparison around (`level>=10` for "not below 10")' };
		const p = levelPoint(lv[3]);
		if (p.error) return { error: p.error };
		if (p.level < 1 || p.level > 60) return { error: `level ${p.level} is out of range (1-60)` };
		const value = { k: 'level', op: lv[2], n: p.level };
		if (p.frac) value.frac = p.frac;
		return { value };
	}
	const mo = /^(!?)money\s*(<=|>=|<|>)\s*(\S+)$/i.exec(text);
	if (mo) {
		if (mo[1]) return { error: '`money` takes no `!`: turn the comparison around (`money<1s` for "not 1s or more")' };
		const n = readMoney(mo[3]);
		if (n === null) return { error: `malformed amount "${mo[3]}" (expected copper or 1g50s / 7s / 25c)` };
		return { value: { k: 'money', op: mo[2], n } };
	}
	const m = /^(!?)([A-Za-z]+)\b\s*(.*)$/.exec(text);
	const kind = m ? m[2].toLowerCase() : null;
	if (!kind || !KINDS.includes(kind)) return { error: `unknown \`when\` predicate "${text.split(/\s+/)[0]}"`, hint: USAGE };
	const neg = m[1] === '!';
	const args = m[3].trim();
	const value = { k: kind };
	if (neg) value.neg = true;
	if (kind === 'level') return { error: 'malformed `level` predicate (expected level<N, level<=N, level>N or level>=N)' };
	if (kind === 'money') return { error: 'malformed `money` predicate (expected money<A, money<=A, money>A or money>=A, A as copper or 1g50s / 7s / 25c)' };
	if (kind === 'onquest') {
		const ids = args.split(/\s*,\s*|\s+/).filter(Boolean);
		if (!ids.length || !ids.every((id) => INT_RE.test(id) && Number(id) > 0)) return { error: '`onquest` needs quest ids: onquest <quest>[,<quest>...]' };
		value.q = [...new Set(ids.map(Number))];
		return { value };
	}
	if (QUEST_ONE.has(kind)) {
		if (!INT_RE.test(args) || Number(args) <= 0) return { error: `\`${kind}\` needs one quest id: ${kind} <quest>` };
		value.q = Number(args);
		return { value };
	}
	if (kind === 'has') {
		const h = /^(\d+)(?:\s+x(\d+))?$/i.exec(args);
		if (!h || Number(h[1]) <= 0) return { error: '`has` needs an item id: has <item> [xN]' };
		value.item = Number(h[1]);
		const n = h[2] !== undefined ? Number(h[2]) : 1;
		if (n < 1) return { error: '`has` needs a count of 1 or more' };
		value.n = n;
		return { value };
	}
	if (kind === 'upgrade') {
		if (!INT_RE.test(args) || Number(args) <= 0) return { error: '`upgrade` needs one item id: upgrade <item>' };
		value.item = Number(args);
		return { value };
	}
	if (kind === 'done') {
		if (!LABEL_RE.test(args)) return { error: '`done` needs a step label: done <label>' };
		value.label = args;
		return { value };
	}
	if (kind === 'skill') {
		const s = /^(?:"((?:[^"\\]|\\.)*)"|([^"]+?))\s+(\d+)$/.exec(args);
		const name = s && (s[1] !== undefined ? s[1].replace(/\\(["\\])/g, '$1') : s[2]).trim();
		if (!name || Number(s[3]) < 1) return { error: '`skill` needs a profession and a rank of 1 or more: skill <Profession> <N>' };
		value.name = name;
		value.n = Number(s[3]);
		return { value };
	}
	if (kind === 'cooldown') {
		const c = /^(item|spell)\s+(\d+)$/i.exec(args);
		if (!c || Number(c[2]) <= 0) return { error: '`cooldown` needs an item or spell id: cooldown item <item> or cooldown spell <spell>' };
		value[c[1].toLowerCase()] = Number(c[2]);
		return { value };
	}
	if (kind === 'knows') {
		if (!INT_RE.test(args) || Number(args) <= 0) return { error: '`knows` needs a spell id: knows <spell>' };
		value.spell = Number(args);
		return { value };
	}
	if (kind === 'spec') {
		if (!INT_RE.test(args) || Number(args) <= 0) return { error: "`spec` needs a specialisation's spell id: spec <spell>" };
		value.spell = Number(args);
		return { value };
	}
	if (kind === 'way') {
		if (!WAY_RE.test(args)) return { error: '`way` needs the key of one of the guide\'s ways: way <key>' };
		value.way = args;
		return { value };
	}
	if (kind === 'indoors') {
		if (args) return { error: '`indoors` takes nothing after it' };
		return { value };
	}
	if (kind === 'party') {
		// Nothing after it: any party. A size: a party of that many players or more.
		const s = /^(\d+)?$/.exec(args);
		if (!s) return { error: '`party` takes nothing or the least size of the party: party [N]' };
		if (s[1] !== undefined) {
			const n = Number(s[1]);
			if (n < PARTY_MIN || n > PARTY_MAX) return { error: `malformed party size "${s[1]}" (${PARTY_MIN} to ${PARTY_MAX} players)` };
			value.n = n;
		}
		return { value };
	}
	if (kind === 'equipped') {
		if (!INT_RE.test(args) || Number(args) <= 0) return { error: '`equipped` needs one item id: equipped <item>' };
		value.item = Number(args);
		return { value };
	}
	if (kind === 'buff') {
		if (!INT_RE.test(args) || Number(args) <= 0) return { error: '`buff` needs a spell id: buff <spell>' };
		value.spell = Number(args);
		return { value };
	}
	if (kind === 'rep') {
		const usage = '`rep` needs a faction and a standing: rep <Faction> <Standing>[+<points>] or rep <factionId> <Standing>';
		const r = /^(?:"((?:[^"\\]|\\.)*)"|([^"]+?))\s+(\S+)$/.exec(args);
		const faction = r && (r[1] !== undefined ? r[1].replace(/\\(["\\])/g, '$1') : r[2]).trim();
		const s = r && readStandingText(r[3]);
		if (!faction || !s) return { error: usage, hint: 'standings: Hated, Hostile, Unfriendly, Neutral, Friendly, Honored, Revered, Exalted, or 1-8' };
		if (s.error) return { error: s.error };
		// Hated and up always holds: nothing stands below it.
		if (s.value === 1 && !s.points) return { error: '`rep <Faction> Hated` always holds: Hated is the lowest standing' };
		if (r[1] === undefined && INT_RE.test(faction)) value.faction = Number(faction);
		else value.name = faction;
		value.standing = s.value;
		if (s.points) value.points = s.points;
		return { value };
	}
	// zone, subzone, bound, dungeon, taxi
	const name = nameOf(args);
	if (!name) return { error: `\`${kind}\` needs a name: ${kind} "<${kind === 'bound' ? 'Location' : kind === 'taxi' ? 'Flight point' : 'Name'}>"` };
	value.name = name;
	return { value };
}

// The levels a `level` predicate admits, as [min, max]. With `frac` the
// predicate splits level n, so both sides admit it.
function levelRange(p) {
	if (p.frac) return p.op === '<' || p.op === '<=' ? [1, p.n] : [p.n, 60];
	if (p.op === '<') return [1, p.n - 1];
	if (p.op === '<=') return [1, p.n];
	if (p.op === '>') return [p.n + 1, 60];
	return [p.n, 60];
}

module.exports = { STANDINGS, readStandingText, parseWhen, levelRange, PLACE, KINDS, SPECS, specList, WAY_RE };
