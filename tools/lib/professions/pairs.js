'use strict';
// Paired profession guides: one route that levels a gathering profession and the crafting profession it
// feeds together (Herbalism + Alchemy, Mining + Blacksmithing, Mining + Engineering, Skinning +
// Leatherworking, Fishing + Cooking), built by `profession gathering build` beside the single guides. The crafting side is
// the crafting guide's own plan and steps (guide.js draftGuide: recipes, trainers, vendor goods, forks,
// counts for 9 players in 10); the gathering side is the gathering guide's bands and loops (gathering/
// build.js plan). They are blended stretch by stretch, the flow players follow: before each crafting
// stretch, a gathering step whose loop gives that stretch's materials, sized to what it still needs
// after what earlier gathering left in the bags, and which raises the gathering skill as it goes; then
// the craft. Rules (docs/forge/professions.md, "Profession guide rules"):
//   - a gather step's loops are those of the gathering band the skill is in (never a band above it), its
//     `collect` the loop target (the arrow walks the loop until the bags hold the stretch's materials),
//     other materials of the stretch bag counts, each with its Auction House way;
//   - when the next stretch needs a material the skill cannot gather yet, catch-up steps (skill goals on
//     the gathering guide's loops) bring it there first, and a skill floor step guards a band change;
//   - gathering ranks are trained at the crafting trainer visit when the skill allows (one trip), else on
//     their own step where the gathering guide trains them; the smelts a bar needs are learned before it;
//   - the gathering skill reaches 300 before the last crafting stretch (a section the crafting skill
//     has passed is done, so nothing may come after it);
//   - counts are cumulative within a crafting section, as the engine's section counts expect
//     (docs/GUIDE_FORMAT.md, "Sections").
// The simulation of the gathering skill uses the gathering guide's own numbers: a loop's skill-ups per
// node (farm.js `gain` over the nodes up on a lap) and what a node gives (players' recorded gathers,
// build.js bandYield), averaged over the band's loops.
// Fishing + Cooking brings its own sides (pair-fishing.js `side`: the Fishing bands' waters as the track, a
// catch as its node, and the cooking plan as the draft) and variants: a draft step with a `variant <only>`
// line is one group's (a starting area's fish); each group's run of such steps starts from the same state,
// carries that `only`, and the route goes on from what all of them leave (the least of each material, the
// lowest skill). Track bands may be one group's (`who`) or every group's (`shadowed` while a variant runs).

const { draftGuide, draftData, itemAreas } = require('./guide');
const B = require('./gathering/build');
const { HERB_NODES, MINING_NODES } = require('./gathering/tables');
const { GUIDE_HEADER, money, fmt, rankInfo } = require('./gathering/common');
const D = require('./describe');
const { TIP_MAX } = require('./tips');
const { fishingSide } = require('./pair-fishing');

// The pairs: gathering first (the `skills` header order).
const PAIRS = [
	{ file: 'herbalism-alchemy', gather: 'Herbalism', craft: 'Alchemy', verb: 'Gather', doing: 'herbalism', zone: 'Orgrimmar' },
	{ file: 'mining-blacksmithing', gather: 'Mining', craft: 'Blacksmithing', verb: 'Mine', doing: 'mining', zone: 'Ironforge' },
	{ file: 'mining-engineering', gather: 'Mining', craft: 'Engineering', verb: 'Mine', doing: 'mining', zone: 'Ironforge' },
	{ file: 'skinning-leatherworking', gather: 'Skinning', craft: 'Leatherworking', verb: 'Skin', doing: 'skinning', zone: 'Orgrimmar' },
	{ file: 'fishing-cooking', gather: 'Fishing', craft: 'Cooking', verb: 'Fish', doing: 'fishing', zone: 'Ironforge', side: fishingSide, guards: false, single: true },
	// The Cooking guide's meat way (its route file's `ways`): the beasts Skinning sends you to drop the meat it cooks.
	{ file: 'skinning-cooking', gather: 'Skinning', craft: 'Cooking', verb: 'Skin', doing: 'skinning', zone: 'Orgrimmar', way: 'meat', drops: true, keywords: ['cooking meat', 'cook what I kill', 'cook what you kill', 'skinning cooking'] },
];

// A share of a stretch's material below this many is not worth a step of its own: the next step's loop
// gives it (rounding noise of the simulation).
const MIN_SHORT = 3;

let dataCache = null;
function dataFor(ctx) {
	if (!dataCache || dataCache.dir !== ctx.data.dir) dataCache = { dir: ctx.data.dir, data: draftData(ctx.data.dir) };
	return dataCache.data;
}

// The draft's lines as blocks: { step: title, lines: [step line, its indented lines] } or { raw: line }.
function blocks(text) {
	const out = [];
	for (const l of text.replace(/\n+$/, '').split('\n')) {
		if (/^step /.test(l)) out.push({ step: l.slice(5), lines: [l] });
		else if (/^ {2}\S/.test(l) && out.length && out[out.length - 1].step !== undefined) out[out.length - 1].lines.push(l);
		else out.push({ raw: l });
	}
	return out;
}

// A draft step's own lines, its step line left out: a crafting draft's `when` lines mark its forks and are
// dropped (the blend writes the fork's own, renderPair's push); a side draft's (`gates`: Fishing + Cooking's
// lure and recipe-not-known-yet) are the step's own conditions and stay (#4885).
function ownLines(b, gates) {
	return b.lines.slice(1).filter((l) => gates || !/^ {2}when /.test(l));
}

// The `when` lines of the steps the blend adds on its own account (a gathering rank or recipe trained, the
// gathering profession learned, its tool bought): a routed step's fork way's (`onWay`), never the step's own
// gate. A recipe step's `!knows` is the recipe's: on the rank's step after it, a player who knew the recipe
// already never saw the rank trained, and Skinning stayed at 150 (#5848). The gathering steps the blend writes
// in place of a route's Get stand under the Get's own lines, as before (a kept part's materials: `!has`, "if
// yours are gone"). A draft's blocks have no `onWay`: their `when` lines are their forks.
function wayOf(b) {
	const lines = b.onWay || b.when || [];
	return lines.length ? lines : null;
}

const roundDown = (v) => Math.max(1, Math.floor(v / 5) * 5);

// A crafting guide's draft down one way of its route's choice (`ways`): each fork of the choice gives its way's bands,
// no choice is asked, and the way's `intro` (else the route's) heads it.
function wayDraft(name, data, way) {
	const { loadRoute, routeGuide } = require('./route');
	const route = loadRoute(name);
	const option = ((route.ways || {}).options || []).find((o) => o.way === way);
	if (!option) throw new Error(`${name}: the route has no way "${way}"`);
	const sections = route.sections.map((s) => ({ ...s, route: s.route.flatMap((x) => (x.fork && x.ways.some((w) => w.way === way) ? x.ways.find((w) => w.way === way).route : [x])) }));
	return routeGuide(name, data, { route: { ...route, ways: undefined, keywords: undefined, intro: option.intro || route.intro, sections }, command: 'profession gathering build' });
}

// What the beasts of each gathering area drop besides what skinning gives (a meat way's meat: the data's drop
// chances, per beast killed): added to the area's yield and the band's rate, so a crafting stretch's drops are
// gathered in the areas whose beasts drop them. The band's rate of a drop is what a beast gives in the areas that
// drop it (the step leads to those alone). `items`: the drop materials to count.
function addDrops(ctx, track, items) {
	for (const e of track) {
		if (e.kind !== 'band' || !e.loops) continue;
		const sum = new Map();
		const giving = new Map();
		e.loops.forEach((l, i) => {
			const a = l.area;
			for (const item of items) {
				const chances = (((ctx.data.item(item) || {}).drops || {}).npc) || {};
				let n = 0;
				for (const p of a.on || []) if (p.id !== undefined && chances[p.id] > 0) n += ((p.up === undefined ? 1 : p.up) * chances[p.id]) / 100;
				if (n <= 0) continue;
				e.perLoop[i].set(item, n);
				sum.set(item, (sum.get(item) || 0) + n / a.up);
				giving.set(item, (giving.get(item) || 0) + 1);
			}
		});
		for (const [item, n] of sum) e.rate.items.set(item, n / giving.get(item));
	}
}

// The gathering side: the gathering guide's plan, each band with its rates (per node gathered: skill
// points, items) and its areas, each with its `area` line (build.js areaLine) as `line`.
function gatherTrack(ctx, gprof) {
	return B.plan(ctx, gprof).map((e) => {
		if (e.kind !== 'band') return { ...e };
		let gain = 0;
		let lap = 0;
		let up = 0;
		const items = new Map();
		const perLoop = [];
		const all = e.areas.map((l) => ({ ...l, rec: B.areaRecord(ctx, gprof, l) }));
		const kept = new Set(B.distinctRecords(all.map((l) => l.rec)));
		const loops = all.filter((l) => kept.has(l.rec)).map((l) => ({ ...l, line: B.areaLine(ctx, l.rec) }));
		for (const l of loops) {
			const a = l.area;
			gain += a.gain / a.up;
			lap += l.rec.lap;
			up += a.up;
			const y = new Map(B.bandYield(ctx, gprof, a.on, a.up).map((x) => [x.item, x.count]));
			perLoop.push(y);
			for (const [item, n] of y) items.set(item, (items.get(item) || 0) + n / a.up);
		}
		const n = loops.length;
		for (const [k, v] of items) items.set(k, v / n);
		return { ...e, loops, rate: { gain: gain / n, items, lap: lap / n, up: up / n }, perLoop };
	});
}

// The smelts of Mining (bar -> recipe) and the ore a bar comes from, per bar: [{ raw, per }] (bars per ore).
function smeltsOf(ctx) {
	const mining = ctx.data.professionNamed('Mining') || {};
	return new Map((mining.recipes || []).filter((r) => r.source === 'trainer' && /^Smelt /.test(r.name) && r.item).map((r) => [r.item, r]));
}

function rawsOf(item, smelts, gathered, depth = 0) {
	if (gathered.has(item)) return [{ raw: item, per: 1 }];
	const r = smelts.get(item);
	if (!r || depth > 2) return null;
	const out = [];
	for (const g of r.reagents) {
		const sub = rawsOf(g.item, smelts, gathered, depth + 1);
		if (!sub) continue; // a vendor reagent (Coal for Steel)
		for (const s of sub) out.push({ raw: s.raw, per: (s.per * (r.itemCount || 1)) / g.count });
	}
	return out.length ? out : null;
}

// A crafting step the pair writes as it stands (a specialisation's, or a kept part's catch-up): a get of what the
// pair's gathering profession gathers keeps its gathering way and drops the Auction House's, as the route's own gets do.
function asWritten(b, partner) {
	const own = (b.kind === 'get' || b.kind === 'catchup') && b.lines.some((l) => {
		const m = /^ {2}collect (\d+) .* gather /.exec(l);
		return m && partner(Number(m[1]));
	});
	return own ? b.lines.filter((l) => !/^ {2}auction /.test(l)) : b.lines;
}

function renderPair(ctx, pair) {
	const data = dataFor(ctx);
	const { SPECS } = require('./gathering/specs');
	const side = pair.side ? pair.side(ctx) : null;
	const gprof = side ? side.prof : SPECS.find((p) => p.skill === pair.gather);
	const G = pair.gather;
	// The gathering side's places: a fishing pair's are waters (pair-fishing.js), the others' areas.
	const W = G === 'Fishing' ? { one: 'water', many: 'waters' } : { one: 'area', many: 'areas' };
	const P = pair.craft;
	const draft = side ? side.draft : pair.way ? wayDraft(P, data, pair.way) : draftGuide(P, data);
	// A crafting guide built from its route file (route.js) comes as one-action steps (`blocks`): the pair keeps
	// them, one action and one short line of why each (docs/forge/professions.md, "Route files").
	const routed = !!draft.blocks;
	// One action a step with one short line of why: a routed draft's pair, and Fishing + Cooking (`single`).
	const single = routed || !!pair.single;
	const itemName = (id) => (ctx.data.item(id) || {}).name || `item ${id}`;
	const track = side ? side.track : gatherTrack(ctx, gprof);
	// What the gathering gives of itself (skins), before the beasts' drops are added.
	const gathered0 = new Set(track.flatMap((e) => (e.perLoop || []).flatMap((y) => [...y.keys()])));
	// A meat way's meat drops from the beasts skinned (`drops`): the route's materials got by `drop`.
	if (pair.drops) addDrops(ctx, track, Object.entries(draft.route.materials || {}).filter(([, ways]) => ways.includes('drop')).map(([k]) => Number(k)));
	const smelts = smeltsOf(ctx);
	// What the gathering side gives: every item a band's loops give at a twentieth of their yield or more.
	const gathered = new Set();
	for (const e of track) {
		for (const y of e.perLoop || []) {
			const all = [...y.values()].reduce((a, n) => a + n, 0);
			for (const [item, n] of y) if (n >= all / 20) gathered.add(item);
		}
	}
	const partner = (item) => rawsOf(item, smelts, gathered);
	const segs = [...draft.plan.segments.map((s) => ({ seg: s, path: 'A' })), ...(draft.alt ? draft.alt.segments.map((s) => ({ seg: s, path: 'B' })) : [])];
	const lastOf = { A: draft.plan.segments[draft.plan.segments.length - 1], B: draft.alt ? draft.alt.segments[draft.alt.segments.length - 1] : null };

	// ------------------------------------------------------------ simulation state
	// g: the gathering skill expected; ptr: the next gathering track entry; cap: the gathering rank's cap;
	// pending: gathering ranks and recipes due but not trained yet (they wait for a crafting trainer visit,
	// or until the skill needs them); stock: what gathering left in the bags (item -> count); floor: the
	// highest gathering skill a step has asked so far; cum: counts asked in the current section.
	let st = { g: 1, ptr: 0, cap: 75, pending: [], stock: new Map(), learned: new Set(), floor: 1, cum: new Map(), sinceTrainer: false };
	const clone = (s) => ({ ...s, pending: s.pending.slice(), stock: new Map(s.stock), learned: new Set(s.learned), cum: new Map(s.cum) });
	const report = { gathered: new Map(), stretches: 0, seconds: 0, catchUp: 0, farmed: 0 };
	const out = [];
	let when = null; // the current fork path's `when` line (a routed guide's: its lines)
	let wayLines; // a routed guide's: the fork way's own lines of the block being written (wayOf), for the steps the blend adds itself
	let variant = null; // the current variant's `only` (side drafts' `variant` lines)
	// A step written inside a variant carries its `only`; a step with an `only` of its own (a faction's Nat
	// Pagle quest) is kept in a faction's variant when it is that faction's and left out when it is the
	// other's, and so is a goal of the other faction (`turnin 6608 only Horde`).
	const FACTION_ONLY = /^ {2}only (Alliance|Horde)$/;
	// `on`: the `when` lines of a step the blend adds itself (`wayLines`); without it, the block's own.
	const push = (lines, on) => {
		const [head, ...given] = lines;
		// A routed draft's step for the variant's characters (a band's `only`) says so already: the variant's line stands.
		const all = variant ? given.filter((l) => l !== `  only ${variant}`) : given;
		const own = all.find((l) => /^ {2}only /.test(l));
		const faction = /^(Alliance|Horde)$/.test(variant || '') ? variant : null;
		if (variant && own) {
			const f = FACTION_ONLY.exec(own);
			if (!f || !faction) throw new Error(`${pair.file}: ${head} has its own \`only\` inside the variant ${variant}`);
			if (f[1] !== faction) return;
		}
		const rest = faction ? all.filter((l) => !new RegExp(` only ${faction === 'Alliance' ? 'Horde' : 'Alliance'}$`).test(l)) : all;
		out.push('', head);
		const w = on === undefined ? when : on;
		if (Array.isArray(w)) out.push(...w.map((x) => `  when ${x}`));
		else if (w) out.push(w);
		if (variant && !own) out.push(`  only ${variant}`);
		out.push(...rest);
	};
	// A gathering track entry (a rank or its recipes) as goals and a sentence.
	const trainLines = (e) => {
		const lines = [];
		if (e.kind === 'train') {
			lines.push(`  train ${G} ${e.rank.name}`);
			st.cap = Math.max(st.cap, e.rank.max);
		}
		for (const r of e.recipes || []) {
			lines.push(`  learn ${r.spell}`);
			st.learned.add(r.spell);
		}
		return lines;
	};
	const trainText = (e) => {
		const recipes = (e.recipes || []).map((r) => `${r.name} (${money(r.cost)})`);
		if (e.kind === 'train') {
			const info = rankInfo(ctx, G, e.rank.name) || {};
			return `Train ${e.rank.name} ${G} on this visit too: it raises ${G}'s cap to ${e.rank.max}, needs ${G} ${e.rank.learnAt}${info.cost ? ` and costs ${money(info.cost)}` : ''} (the arrow picks the nearest ${G} trainer of your faction)${recipes.length ? `; learn ${D.list(recipes)} there too` : ''}.`;
		}
		return `A ${G} trainer also teaches ${D.list(recipes)}: ${gprof.recipesWhy}`;
	};
	// Train what is pending (before the skill passes the cap, or when nothing else takes it). A track entry
	// with its own steps (a rank the gathering guide trains elsewhere: a book, a quest) writes them.
	const trainPending = () => {
		for (const e of st.pending) {
			if (e.steps) {
				// The rank's skill first, as a step (Nat Pagle's quest asks Fishing 225): the gathering before it reached it
				// on the way, so most players find it done; the steps after it (his fish) are offered from that skill.
				const prev = e.rank && st.floor < e.rank.learnAt - 1e-9 && [...track.slice(0, st.ptr)].reverse().find((x) => x.kind === 'band' && visible(x));
				if (prev) skillStep(prev, Math.floor(st.floor), e.rank.learnAt, `${e.rank.name} ${G} needs ${G} ${e.rank.learnAt}.`);
				for (const [title, lines] of e.steps) push([`step ${title}`, ...lines.map((l) => `  ${l}`)], wayLines);
				if (e.rank) st.cap = Math.max(st.cap, e.rank.max);
				continue;
			}
			if (routed) {
				if (e.kind === 'train') push([`step Train ${e.rank.name} ${G}`, `  train ${G} ${e.rank.name}`], wayLines);
				for (const r of e.recipes || []) {
					push([`step Learn ${r.name}`, `  learn ${r.spell}`], wayLines);
					st.learned.add(r.spell);
				}
				if (e.kind === 'train') st.cap = Math.max(st.cap, e.rank.max);
				continue;
			}
			const title = e.kind === 'train' ? `${e.rank.name} ${G}` : (e.recipes || []).map((r) => r.name).join(' & ');
			push([`step ${title}`, `  tip ${trainText(e).replace(/^Train (.*?) on this visit too: it/, '$1')}`, ...trainLines(e)], wayLines);
			st.sinceTrainer = false;
		}
		st.pending = [];
	};
	// A band entry the current variant fishes: one group's while its variant runs, else every group's. Band
	// entries of one band (a side's `key`) stand together in the track, the variant ones first: the track
	// position is the band's first entry, and the band is the one of them the current variant fishes.
	const visible = (e) => (variant ? (e.who ? e.who === variant : !e.shadowed) : !e.who);
	const groupEnd = (i) => {
		let j = i + 1;
		if (track[i].key !== undefined) while (track[j] && track[j].kind === 'band' && track[j].key === track[i].key) j++;
		return j;
	};
	const band = () => {
		const e = track[st.ptr];
		if (!e || e.kind !== 'band') return null;
		for (let i = st.ptr; i < groupEnd(st.ptr); i++) if (visible(track[i])) return track[i];
		return null;
	};
	// Move past the band entries the skill has finished; ranks and recipes that fall due wait in `pending`.
	const settle = () => {
		for (;;) {
			const e = track[st.ptr];
			if (!e) return;
			if (e.kind === 'learn') st.ptr++;
			else if (e.kind === 'band') {
				const b = band();
				if (b && st.g < b.to - 1e-9) return;
				st.ptr = groupEnd(st.ptr);
			} else if ((e.kind === 'train' && st.g + 1e-9 >= e.rank.learnAt) || (e.kind === 'recipes' && st.g + 1e-9 >= e.at)) {
				st.pending.push(e);
				st.ptr++;
			} else return;
		}
	};
	// Before gathering in band e: the rank its top needs, and the skill its loops need.
	const ready = (e) => {
		if (e.to > st.cap && st.pending.some((x) => x.kind === 'train')) trainPending();
		floorFor(e);
	};
	const lineOf = (l) => l.line;
	const loopsGain = (e) => e.loops.map(lineOf);
	// The band's places as `yield` lines for a collect item (its raws: [{ raw, per }]): what one lap gives of it.
	const loopsYield = (e, raws) =>
		e.loops
			.map((l, i) => {
				const y = Math.min(...raws.map((r) => (e.perLoop[i].get(r.raw) || 0) * r.per));
				return y >= 0.5 ? lineOf(l).replace(/ gain [\d.]+ /, ` yield ${fmt(y)} `) : null;
			})
			.filter(Boolean);
	// Gather `n` nodes in band e (`skill` false: a band the skill is past, no points): skill, stock and the
	// report move on.
	// A beast's drops (`drops`) come only where the step leads, the areas that drop what it is for (`targets`): the band's
	// rate of a drop is its areas', not every area's.
	const gatherNodes = (e, n, skill = true, targets = null) => {
		const from = st.g;
		if (skill) st.g = Math.min(e.to, st.g + n * e.rate.gain);
		for (const [item, all] of e.rate.items) {
			if (isDrop(item) && !(targets && targets.has(item))) continue;
			const per = isDrop(item) ? dropRate(e, item) : all;
			st.stock.set(item, (st.stock.get(item) || 0) + n * per);
			report.gathered.set(item, (report.gathered.get(item) || 0) + n * per);
		}
		report.seconds += (n / e.rate.up) * e.rate.lap;
		return { from, to: st.g };
	};
	// What a band's loops gather, as a routed row names it: every herb or ore kind that still gives points there
	// (rare ones aside), or for Skinning the levels of the beasts the loops hold ("beasts of level 1-4").
	const shortNode = (n) => n.replace(/ (Mineral Vein|Vein|Deposit)$/, '').replace(/^(Wilted|Stunted|Poor|Large) /, '');
	const whatOf = (e) => {
		if (e.title || !e.loops) return e.title || null;
		const nodes = B.nodeSummary(gprof, e.loops.flatMap((l) => l.area.on), e.from, e.to);
		const live = nodes.filter((n) => n.color && n.color !== 'grey' && n.gain > 0);
		const use = live.length ? live : nodes;
		if (gprof.skins) {
			const lv = use.map((n) => n.level).filter((x) => x != null);
			return lv.length ? `beasts of level ${Math.min(...lv)}-${Math.max(...lv)}` : 'beasts';
		}
		return D.list([...new Set((use.some((n) => !n.rare) ? use.filter((n) => !n.rare) : use).map((n) => shortNode(n.name)))]);
	};
	// The smelts that turn ore into `n` of a bar, in order (Copper and Tin before Bronze): [{ r, n }].
	const smeltChain = (item, n) => {
		const r = smelts.get(item);
		if (!r) return [];
		const crafts = Math.ceil(n / (r.itemCount || 1));
		const before = (r.reagents || []).filter((g) => smelts.has(g.item)).flatMap((g) => smeltChain(g.item, crafts * g.count));
		return [...before, { r, n: crafts }];
	};
	// The forges a smelting step goes to (route.js stationPlaces over Mining's trainers), one goal over them.
	let forges = null;
	const forgeLines = () => {
		if (!forges) {
			const { stationPlaces } = require('./route');
			const mining = Object.values(data.professions).find((p) => p && p.name === 'Mining');
			forges = stationPlaces('Forge', mining, { tools: [] }, data).map((s) => `  goto ${s.x},${s.y} "Forge" map ${s.map} ${s.f === 'l' ? 'live ' : ''}nearest${s.side ? ` only ${s.side}` : ''}`);
		}
		return forges;
	};
	// A routed gathering row says what to gather; its tip only why: it names no herb or ore the row leaves out and
	// gives no beast levels (the build stops otherwise).
	const KINDS = [...new Set(Object.keys(G === 'Mining' ? MINING_NODES : G === 'Herbalism' ? HERB_NODES : {}).map(shortNode))];
	const checkRow = (title, tip) => {
		for (const k of KINDS) if (new RegExp(`\\b${k}\\b`).test(tip) && !title.includes(k)) throw new Error(`${pair.file}: "${title}": the tip names ${k}, which the row does not: "${tip}"`);
		if (gprof.skins && /\blevels? \d/.test(tip)) throw new Error(`${pair.file}: "${title}": beast levels belong in the row, not the tip: "${tip}"`);
	};
	// A side's band lead (Fishing + Cooking's lures): bought once per group of characters right before the band's first
	// gathering step; each of its gathering steps carries the lure as a row (`row`: `use <lure> optional lure`, shown
	// only at the step's waters while the pole wears none; a lure lasts ten minutes; the band's waters count it in the
	// skill they are offered from).
	const led = new Set();
	const leadFor = (e) => {
		for (const l of (e && e.lead) || []) {
			const fresh = l.groups.filter((g) => !led.has(`${e.key}|${g}`));
			for (const g of fresh) led.add(`${e.key}|${g}`);
			if (fresh.length) for (const [title, lines] of l.steps) push([`step ${title}`, ...lines.map((x) => `  ${x}`)]);
		}
	};
	const lureRows = (e) => ((e && e.lead) || []).filter((l) => l.row).map((l) => `  ${l.row}`);
	// A skill-only step on band e's loops from skill `from` to `to` (catch-up, the end, or a floor).
	const skillStep = (e, from, to, tip) => {
		leadFor(e);
		const title = e.title || gprof.bandTitle(B.nodeSummary(gprof, e.loops.flatMap((l) => l.area.on), e.from, e.to), e);
		const short = single ? (tip.length <= TIP_MAX ? tip : `${G} ${to} first: the next ${W.many} need it.`) : tip;
		const what = single && !side ? whatOf(e) : null;
		const row = single ? `${pair.verb}${what ? ` ${what}` : ''} until ${G} ${to}` : null;
		if (row && !side) checkRow(row, short);
		push([single ? `step ${row}` : `step ${G} ${from}-${to}: ${title}`, `  tip ${short}`, ...loopsGain(e), ...lureRows(e), `  skill ${G} ${to}`]);
		st.floor = Math.max(st.floor, to);
		st.sinceTrainer = true;
	};
	// Keep the skill at or above band e's start: the loops of e need it (a step most players find done). Fishing
	// + Cooking has none (`guards: false`): its fishing steps already end at each band's start, and a step that
	// completes as it appears only adds a row.
	const floorFor = (e) => {
		if (st.floor >= e.from) return;
		if (pair.guards === false) {
			st.floor = e.from;
			return;
		}
		const prev = [...track.slice(0, st.ptr)].reverse().find((x) => x.kind === 'band' && visible(x));
		if (prev) skillStep(prev, Math.floor(st.floor), e.from, single ? `The next ${W.many} need ${G} ${e.from}.` : `${G} ${e.from} first: the next ${W.many} need it. Most players are past it already from the steps above, and then this step is done.`);
		st.floor = Math.max(st.floor, e.from);
	};
	// The skill to `to`, band by band on the gathering guide's loops: catch-up or the finish.
	const raiseTo = (to, why) => {
		settle();
		for (let e = band(); e && st.g < to - 1e-9; e = band()) {
			ready(e);
			const target = Math.min(e.to, to);
			const n = (target - st.g) / e.rate.gain;
			const { from } = gatherNodes(e, n);
			report.catchUp += n;
			const got = [...e.rate.items].map(([item, per]) => ({ item, n: Math.round((n * per) / 5) * 5 })).filter((x) => x.n >= 5);
			const yields = got.length ? ` The ${W.one} also gives about ${D.list(got.slice(0, 4).map((x) => `${x.n} ${itemName(x.item)}`))}: keep them, the next stretches use them.` : '';
			skillStep(e, Math.floor(from), target, single ? why(Math.floor(from), target) : `${why(Math.floor(from), target)}${yields} ${pickOf(e)}`);
			settle();
		}
	};
	const PICK =
		G === 'Fishing'
			? `The window lists the waters your skill and level reach, nearest first and the one you stand in first: the arrow leads to the one you pick and rests once you are in it; each keeps to creatures no more than a level above you and away from the other faction's towns.`
			: `The window lists the areas for your level, best first: the arrow leads to the one you pick and rests once you are in it; each keeps to creatures no more than a level above you and away from the other faction's towns.`;
	const pickOf = () => PICK;
	// Where to gather an item: the band the skill is in while its loops give at least half of what the best
	// band reachable so far gives per node (a trickle of it is no place to farm 240 of it); past that, the
	// richest band below when one gives half of the best of all (no more skill-ups there), else the first
	// band above that does (the skill catches up to it first).
	const RICH = 0.5;
	const bands = () => track.filter((x) => x.kind === 'band' && visible(x));
	const rate = (e, raw) => (e && (isDrop(raw) ? dropRate(e, raw) : e.rate.items.get(raw))) || 0;
	const bestOf = (list, raw) => list.reduce((m, x) => Math.max(m, rate(x, raw)), 0);
	const below = (e) => bands().filter((x) => x.from <= (e ? e.from : 300));
	// A drop the beasts give (`drops`: a meat way's meat) is got where the skill is whenever the band's areas give some:
	// it comes with the skinning, never a reason to skin elsewhere.
	const isDrop = (raw) => !!pair.drops && !gathered0.has(raw);
	const { onlySides, onlyRaces } = require('./route');
	// The characters an `only` admits, as [race, side] (a Skyborne of either side).
	const charsOf = (only) => onlyRaces(only || 'Alliance,Horde').flatMap((r) => onlySides(r).filter((f) => onlySides(only).includes(f)).map((f) => [r, f]));
	// Whether an area line admits a character: its `only`'s races and factions AND together (Skyborne,Horde: a Horde
	// Skyborne).
	const admits = (line, [race, side]) => {
		const m = / only (\S+)/.exec(line);
		if (!m) return true;
		const parts = m[1].split(',');
		const races = parts.filter((x) => x !== 'Alliance' && x !== 'Horde');
		const sides = parts.filter((x) => x === 'Alliance' || x === 'Horde');
		return (!races.length || races.includes(race)) && (!sides.length || sides.includes(side));
	};
	// Whether an area line serves some of the current variant's characters.
	const forVariant = (line) => charsOf(variant).some((c) => admits(line, c));
	// A drop's rate in band e for the current variant's characters: per beast, in their areas that drop it, and none
	// unless every one of them has such an area in the band (Ashenvale's bears are a Horde area: no Big Bear Meat
	// there for the Alliance; Zephras Isle's striders serve a Skyborne alone).
	const dropRate = (e, raw) => {
		let sum = 0;
		const giving = [];
		e.loops.forEach((l, i) => {
			const y = e.perLoop[i].get(raw) || 0;
			if (y <= 0 || !forVariant(l.line)) return;
			sum += y / l.area.up;
			giving.push(l.line);
		});
		return giving.length && charsOf(variant).every((c) => giving.some((l) => admits(l, c))) ? sum / giving.length : 0;
	};
	const here = (e, raw) => !!e && rate(e, raw) > 0 && (isDrop(raw) || rate(e, raw) >= RICH * bestOf(below(e), raw));
	const lowerBest = (e, raw) => (bestOf(below(e), raw) >= RICH * bestOf(bands(), raw) ? below(e).slice().sort((a, b) => rate(b, raw) - rate(a, raw) || b.from - a.from)[0] : null);
	const above = (e, raw) => bands().find((x) => e && x.from >= e.to && rate(x, raw) >= RICH * bestOf(bands(), raw)) || null;

	// The gathering for one crafting stretch: materials `collects` ([{ item, count, raws }]).
	const gatherFor = (seg, collects, routedTip) => {
		const need = new Map();
		for (const c of collects) for (const r of c.raws) need.set(r.raw, (need.get(r.raw) || 0) + c.count / r.per);
		const short = () => {
			const s = new Map();
			for (const [raw, n] of need) if (n - (st.stock.get(raw) || 0) >= MIN_SHORT) s.set(raw, n - (st.stock.get(raw) || 0));
			return s;
		};
		const fromStock = new Map([...need].map(([raw, n]) => [raw, Math.min(st.stock.get(raw) || 0, n)]));
		const src = new Map(); // raw -> { e, skill } where it was gathered
		let range = null; // the skill range of the final gathering
		for (let guard = 0; guard < 40; guard++) {
			settle();
			const s = short();
			if (!s.size) break;
			const e = band();
			const now = [...s.keys()].filter((raw) => here(e, raw));
			if (!now.length) {
				const lower = [...s.keys()].map((raw) => [raw, lowerBest(e, raw)]).filter(([, x]) => x);
				const up = [...s.keys()].filter((raw) => !lower.some(([r]) => r === raw)).map((raw) => [raw, above(e, raw)]).filter(([, x]) => x);
				if (up.length) {
					// A band above gives it: catch up there first.
					const next = up.map(([, x]) => x).sort((a, b) => a.from - b.from)[0];
					const names = D.list(up.filter(([, x]) => x === next).map(([raw]) => itemName(raw)));
					raiseTo(next.from, (a, b) => (routed ? `The next crafts need ${G} ${next.from}.` : `${G} ${a} to ${b} before ${seg.recipe.name}: its ${names} come from ${G} ${next.from}.`));
					continue;
				}
				// The skill is past the bands that give it best: farm it there, no skill-ups.
				for (const [raw, at] of lower) {
					const n = s.get(raw) / rate(at, raw);
					gatherNodes(at, n, false, new Set([raw]));
					report.farmed += n;
					src.set(raw, { e: at, skill: false });
				}
				range = range || [st.g, st.g];
				break;
			}
			const here_ = now;
			ready(e);
			const n = Math.max(...here_.map((raw) => s.get(raw) / rate(e, raw)));
			const toEnd = (e.to - st.g) / e.rate.gain;
			for (const raw of here_) src.set(raw, { e, skill: true });
			if (n <= toEnd + 1e-9) {
				const { from, to } = gatherNodes(e, n, true, new Set(here_));
				range = [from, to];
				continue;
			}
			// The band ends at the skill's cap and the rank past it is one the gathering guide trains away from
			// any trainer (a book, a quest chain: a track entry with steps of its own): no detour for a stretch's
			// materials, the rest comes from this band's loops with no more points.
			// A beast's drop is skinned for in this band's areas whole (the skill's points end with the band): the rest of
			// the skill comes on the next stretches, never a step that leaves the beasts that drop it.
			const gated = (e.to >= st.cap - 1e-9 && track.some((x) => x.kind === 'train' && x.steps && x.rank.learnAt <= e.to && x.rank.max > st.cap)) || here_.every(isDrop);
			if (gated) {
				const { from } = gatherNodes(e, toEnd, true, new Set(here_));
				gatherNodes(e, n - toEnd, false, new Set(here_));
				report.farmed += n - toEnd;
				range = [from, e.to];
				continue;
			}
			// The band ends first: gather it to its end (skill goal), then on in the next band.
			const a = Math.floor(st.g);
			gatherNodes(e, toEnd, true, new Set(here_));
			const partTip = G === 'Fishing' ? `Part of what ${seg.recipe.name} needs; the rest comes from ${G} ${e.to}.` : 'Part of what the next crafts need; the rest after.';
			skillStep(e, a, e.to, single ? partTip : `${pair.verb} from ${G} ${a} to ${e.to} for ${seg.recipe.name}: this ${W.one} gives ${D.list(here_.map(itemName))}, and the next one the rest from ${G} ${e.to}. ${pickOf(e)}`);
			settle();
		}
		range = range || [st.g, st.g];
		// The step that collects the stretch's materials: the main one (most to gather) is the loop target.
		// `held`: what the route's kept crafts left in the bags of it (the 35 Light Leather, #5401): the collect
		// counts the bags, so they count too; the row says what is gathered.
		const counts = collects.map((c) => {
			const prev = st.cum.get(c.item) || 0;
			st.cum.set(c.item, prev + c.count);
			return { ...c, total: prev + c.count + (c.held || 0) };
		});
		for (const [raw, n] of need) st.stock.set(raw, Math.max(0, (st.stock.get(raw) || 0) - n));
		const weight = (c) => Math.max(...c.raws.map((r) => c.count / r.per - (fromStock.get(r.raw) || 0)));
		const main = counts.slice().sort((a, b) => weight(b) - weight(a) || a.item - b.item)[0];
		const where = main.raws.map((r) => src.get(r.raw)).find(Boolean) || null;
		let loops = where ? loopsYield(where.e, main.raws) : [];
		if (main.raws.every((r) => isDrop(r.raw))) loops = loops.filter(forVariant);
		// The band's own waters carry its lure row (their skill counts the lure); the gathering guides' areas do not.
		const lures = loops.length ? lureRows(where.e) : [];
		let skillAsk = where ? where.e.from : 1;
		// A drop's areas are the beasts' that drop it, for the characters the stretch is for (dropsHere): never the
		// gathering guides' areas of a skinned item.
		const drop = main.raws.every((r) => isDrop(r.raw));
		if (!loops.length && !drop) {
			// Nothing gathered for it here (the bags hold it): the gathering guides' best areas for it.
			const raw = main.raws.slice().sort((a, b) => a.per - b.per)[0];
			const l = itemAreas(data, raw.raw, raw.per);
			loops = l ? l.lines : [];
			skillAsk = l ? l.skill : 1;
		}
		// A band whose loops for it serve one faction only (Blindweed at Herbalism 260: a Horde zone): the other
		// faction takes the gathering guides' best loops for it, so every character has somewhere to go.
		const sidesOf = (l) => {
			const m = / only (Alliance|Horde)\b/.exec(l);
			return m ? [m[1]] : ['Alliance', 'Horde'];
		};
		if (loops.length && !drop) {
			const have = new Set(loops.flatMap(sidesOf));
			if (have.size < 2) {
				const raw = main.raws.slice().sort((a, b) => a.per - b.per)[0];
				const l = itemAreas(data, raw.raw, raw.per);
				if (l) loops = [...loops, ...l.lines.filter((x) => sidesOf(x).some((s) => !have.has(s)))];
			}
		}
		// Still one faction's loops only (no Blindweed loop of the Alliance's): the other faction buys it.
		const sides = new Set(loops.flatMap(sidesOf));
		const onlySide = loops.length && sides.size === 1 ? ` only ${[...sides][0]}` : '';
		const made = (c) => c.raws.length > 1 || c.raws[0].raw !== c.item;
		const ask = (c) => Math.max(skillAsk, ...(made(c) ? [(smelts.get(c.item) || {}).learnedAt || 1] : []));
		const kept = [...need].map(([raw, n]) => ({ raw, n: Math.round(fromStock.get(raw) || 0), of: Math.round(n) })).filter((x) => x.n >= MIN_SHORT);
		const toGet = [...need].map(([raw, n]) => ({ raw, n: Math.max(0, Math.ceil(n - (fromStock.get(raw) || 0))) })).filter((x) => x.n >= MIN_SHORT);
		const smeltNames = counts.filter(made).map((c) => `${c.count} ${itemName(c.item)}`);
		const [g0, g1] = range.map(Math.floor);
		const rise = g1 > g0 ? ` (${G} ${g0} to ${g1})` : (where && !where.skill) || !toGet.length ? '' : ` (${G} ${g0})`;
		const lower = where && !where.skill ? ` at the ${W.many} of ${G} ${where.e.from}-${where.e.to}, the richest in it (they give no more points)` : '';
		const flow = `${toGet.length ? `${pair.verb} ${D.list(toGet.map((x) => `${x.n} ${itemName(x.raw)}`))}${rise}${lower}` : 'Your bags hold it already'}${smeltNames.length ? `, smelt ${D.list(smeltNames)} at a forge` : ''}, then craft ${D.crafts(seg.count, seg.recipe.name)} (${P} ${seg.from} to ${seg.to}).`;
		const why = `${D.list(counts.map((c) => `${c.count} ${itemName(c.item)}`))} for ${P} ${seg.from}-${seg.to}: ${D.crafts(seg.count90 || seg.count, seg.recipe.name)}${kept.length ? `; from your ${pair.doing} on the way: ${D.list(kept.map((x) => `${x.n} of ${x.of} ${itemName(x.raw)}`))}` : ''}.`;
		const raws = [...need.keys()].map(itemName);
		const bars = counts.filter(made).map((c) => itemName(c.item));
		// What the pair's gathering profession gathers is gathered, never bought: no Auction House row, so the
		// Materials setting leaves it gathered and the Shopping list (what a player buys) never lists it.
		// Everything already gathered on the way (nothing left to get or smelt) and no water or loop of its own to
		// lead to: no step, so a player never meets a step with no place (the Horde's Mithril Head Trout, all 53
		// from the fishing before it); the craft step takes them from the bags.
		if (!toGet.length && !loops.length && !counts.some(made)) {
			report.stretches++;
			return;
		}
		if (single) {
			// One material and its loops: the crafting guide's Get step, gathered on the way.
			const rise = g1 > g0 ? ` ${G} ${g0} to ${g1} on the way.` : '';
			const own = `For ${D.crafts(seg.count90 || seg.count, seg.recipe.name)}.`;
			const forTip = routedTip || (own.length <= TIP_MAX ? own : `For ${P} ${seg.from}-${seg.to}.`);
			const tip = `${forTip}${rise}`.length <= TIP_MAX ? `${forTip}${rise}` : forTip;
			if (!made(main)) {
				// Skinning names the beasts ("Skin beasts for 105 Ruined Leather Scraps"); herbs, ore and fish are the
				// row's own.
				const count = D.items(main.total - (main.held || 0), itemName(main.item), true);
				const row = gprof.skins ? `${pair.verb} beasts for ${count}` : `${pair.verb} ${count}`;
				if (!side) checkRow(row, tip);
				leadFor(where && where.e);
				push([`step ${row}`, `  tip ${tip}`, `  collect ${main.item} x${main.total} gather ${G} ${ask(main)}${onlySide}`, ...loops, ...lures]);
			} else {
				// A bar is two actions: the ore mined (its loops), then smelted at a forge, a smelt each.
				const ores = main.raws.map((r) => ({ raw: r.raw, n: Math.ceil(main.total / r.per) })).sort((a, b) => b.n - a.n || a.raw - b.raw);
				const lead = ores[0];
				let oreLoops = loops;
				if (where) oreLoops = loopsYield(where.e, [{ raw: lead.raw, per: 1 }]);
				if (!oreLoops.length) {
					const l = itemAreas(data, lead.raw, 1);
					oreLoops = l ? l.lines : loops;
				}
				const row = `${pair.verb} ${D.list(ores.map((o) => D.items(o.n, itemName(o.raw), true)))}`;
				if (!side) checkRow(row, tip);
				push([
					`step ${row}`,
					`  tip ${tip}`,
					`  collect ${lead.raw} x${lead.n} gather ${G} ${ask(main)}${onlySide}`,
					...oreLoops,
					...ores.slice(1).map((o) => `  collect ${o.raw} x${o.n} anywhere gather ${G} ${ask(main)}`),
				]);
				// Each smelt learned again first, for a player who loads the guide past the visit that taught it (shown
				// only while unknown; #3401), then the forge and the smelts.
				const chain = smeltChain(main.item, main.count);
				for (const { r } of chain) if (Number(r.learnedAt) > 1) push([`step Learn ${r.name}`, `  when !knows ${r.spell}`, `  tip Taught at Mining ${r.learnedAt}, earlier in the guide.`, `  learn ${r.spell}`]);
				push([`step Go to a forge`, `  tip Smelting needs a forge.`, ...forgeLines()]);
				for (const { r, n } of chain) push([`step Smelt ${D.crafts(n, itemName(r.item))}`, `  craft ${r.spell} x${n}`]);
			}
		} else {
			const title = `${pair.verb} ${D.list(raws)}${bars.length ? `, smelt ${D.list(bars)}` : ''}${g1 > g0 ? ` (${G} ${g0}-${g1})` : ''}`;
			const lines = [`step ${title}`];
			const arrow = `${G === 'Fishing' ? 'The window lists the waters your skill and level reach that give them, nearest first: the arrow leads to the one you pick and rests there until your bags hold them.' : `The window lists the ${G} areas for your level, best first: the arrow leads to the one you pick and rests there until your bags hold them.`}${side && side.gatherNote ? ` ${side.gatherNote}` : ''}`;
			lines.push(`  tip ${why} ${flow} ${arrow}`);
			lines.push(`  collect ${main.item} x${main.total} gather ${G} ${ask(main)}`);
			lines.push(...loops);
			for (const c of counts) if (c !== main) lines.push(`  collect ${c.item} x${c.total} anywhere gather ${G} ${ask(c)}`);
			push(lines);
		}
		st.sinceTrainer = true;
		report.stretches++;
	};
	// The smelts the stretch's bars need, learned before the gathering (a trainer step of their own when
	// the gathering track has not taught them).
	const smeltsFor = (collects) => {
		const want = [];
		const add = (item) => {
			const r = smelts.get(item);
			if (!r || gathered.has(item)) return;
			if (!st.learned.has(r.spell) && r.learnedAt > 1 && !want.includes(r)) want.push(r);
			for (const g of r.reagents) add(g.item);
		};
		for (const c of collects) add(c.item);
		if (!want.length) return;
		if (routed) for (const r of want) push([`step Learn ${r.name}`, `  tip The bars next are smelted from what you mine.`, `  learn ${r.spell}`]);
		else push([`step ${want.map((r) => r.name).join(' & ')}`, `  tip A Mining trainer teaches ${D.list(want.map((r) => `${r.name} (Mining ${r.learnedAt}, ${money(r.cost)})`))}: the bars of the next stretch are smelted from what you mine.`, ...want.map((r) => `  learn ${r.spell}`)]);
		for (const r of want) st.learned.add(r.spell);
	};

	// ------------------------------------------------------------ the blend
	const bl = blocks(draft.text);
	const headerEnd = bl.findIndex((b) => b.step !== undefined || /^section |^# -{10,}/.test(b.raw || ''));
	const comments = bl.slice(0, headerEnd).filter((b) => /^#/.test(b.raw || '') && !/^# Generated by /.test(b.raw)).map((b) => b.raw);
	let held = []; // recipe visits and quest plans waiting for their craft step
	let forkSnap = null; // { st, report } at the fork
	let reportA = null; // path A's report, when the route forks
	const snapReport = () => ({ ...report, gathered: new Map(report.gathered) });
	const isTrainer = (b) => new RegExp(`^(Learn ${P}|(Journeyman|Expert|Artisan) ${P}|${P} recipes (at|for) )`).test(b.step);
	// Merge what the gathering track has pending into a crafting trainer visit: one trip for both (a rank with
	// steps of its own stays pending for them).
	const mergeDue = (b) => {
		settle();
		const due = st.pending.filter((e) => !e.steps);
		if (!due.length) return b.lines;
		const add = due.flatMap(trainLines);
		const texts = due.map(trainText);
		st.pending = st.pending.filter((e) => e.steps);
		const lines = b.lines.slice();
		const tip = lines.findIndex((l) => /^ {2}tip /.test(l));
		if (tip >= 0) lines[tip] = `${lines[tip]} ${texts.join(' ')}`;
		return [...lines, ...add];
	};
	const emitBlock = (b) => {
		if (b.raw !== undefined) {
			out.push(b.raw);
			if (/^section /.test(b.raw)) st.cum = new Map();
			return;
		}
		let lines = ownLines(b, !!side);
		if (isTrainer(b)) {
			lines = mergeDue({ lines: [b.lines[0], ...lines] }).slice(1);
			if (st.sinceTrainer) lines = lines.map((l) => l.replace(/^( {2}tip )Still at the (\S+) trainer: /, '$1Back to the $2 trainer: '));
			lines = lines.map((l) => (/^ {2}tip /.test(l) ? l.replace(/ Come with all of it in your bags[^]*?One trip instead of \d+\./, ' The gathering steps below come between the visits: learn each recipe when you are back for it.') : l));
			st.sinceTrainer = false;
		}
		push([b.lines[0], ...lines]);
	};
	// Variants: each starts from the state before the first, and what follows goes on from what all of them
	// leave (the lowest skill and its track position, the least of each material in the bags). A rank that
	// fell due in a variant is trained at its end, under its `only`.
	let vSnap = null;
	let vEnds = [];
	const setReport = (r) => Object.assign(report, { ...r, gathered: new Map(r.gathered) });
	const toVariant = (next) => {
		if (next === variant) return;
		if (variant === null) {
			vSnap = { st: clone(st), report: snapReport() };
			vEnds = [];
		} else {
			settle();
			if (st.pending.length) trainPending();
			vEnds.push({ st: clone(st), report: snapReport() });
		}
		variant = next;
		if (next !== null) {
			st = clone(vSnap.st);
			setReport(vSnap.report);
			return;
		}
		const ends = vEnds.map((x) => x.st);
		const lo = ends.slice().sort((a, b) => a.g - b.g)[0];
		st = clone(lo);
		st.floor = Math.min(...ends.map((s) => s.floor));
		st.sinceTrainer = ends.some((s) => s.sinceTrainer);
		st.stock = new Map();
		for (const item of new Set(ends.flatMap((s) => [...s.stock.keys()]))) st.stock.set(item, Math.min(...ends.map((s) => s.stock.get(item) || 0)));
		st.learned = new Set([...lo.learned].filter((x) => ends.every((s) => s.learned.has(x))));
		st.cum = new Map();
		for (const s of ends) for (const [k, n] of s.cum) st.cum.set(k, Math.max(st.cum.get(k) || 0, n));
		setReport(vEnds[0].report);
	};
	// Whether a gathering area of some band gives `item` (a lap's yield of half a one or more, as loopsYield writes
	// them) to each character the variant is for (race and side).
	const dropsHere = (item) => {
		const lines = [];
		for (const e of track) {
			if (e.kind !== 'band' || !e.loops || !visible(e)) continue;
			e.loops.forEach((l, i) => {
				if ((e.perLoop[i].get(item) || 0) >= 0.5) lines.push(l.line);
			});
		}
		return charsOf(variant).every((c) => lines.some((l) => admits(l, c)));
	};
	let craftAt = 0; // a side draft's segments come in the order of its craft steps
	if (routed) blendRoute();
	for (let i = routed ? bl.length : headerEnd; i < bl.length; i++) {
		let b = bl[i];
		if (b.raw !== undefined) {
			if (/^section /.test(b.raw)) toVariant(null);
			emitBlock(b);
			continue;
		}
		if (side) {
			const v = b.lines.find((l) => /^ {2}variant /.test(l));
			toVariant(v ? v.replace(/^ {2}variant /, '') : null);
			if (v) b = { ...b, lines: b.lines.filter((l) => l !== v) };
			// `@raise N`: the gathering skill to N on the current band (a variant's band ends inside it).
			const raise = /^@raise (\d+)$/.exec(b.step);
			if (raise) {
				raiseTo(Number(raise[1]), (a, c) => `${G} ${a} to ${c} where you are: the next ${P} stretches' fish come from waters that ask ${G} ${c}.`);
				continue;
			}
		}
		// A side draft (Fishing + Cooking) has no forks: its `when` lines are gates (a lure, a recipe unknown).
		const w = side ? null : b.lines.find((l) => /^ {2}when /.test(l)) || null;
		// A fork: path A goes on from the state at the fork, path B starts again from it (its gathering is
		// reported apart: a player takes one way).
		if (w && w !== when) {
			if (/!knows/.test(w)) {
				if (forkSnap) {
					reportA = snapReport();
					Object.assign(report, { ...forkSnap.report, gathered: new Map(forkSnap.report.gathered) });
					st = clone(forkSnap.st);
				}
			} else if (!forkSnap) forkSnap = { st: clone(st), report: snapReport() };
		}
		when = w;
		if (b.step === `Learn ${P}`) {
			if (track[0] && track[0].kind === 'learn') st.ptr = 1;
			if (pair.single) {
				// One action a step: both professions learned, the tool bought, then held in hand.
				emitBlock(b);
				push([`step Learn ${G}`, '  tip No character level needed.', `  train ${G} Apprentice`]);
				if (gprof.tool) {
					push([`step Buy ${/^[aeiou]/i.test(itemName(gprof.tool.item)) ? 'an' : 'a'} ${itemName(gprof.tool.item)}`, '  tip A tool: you fish with it in your hands.', `  buy ${gprof.tool.item} x1 nearest`]);
					push([`step Equip the ${itemName(gprof.tool.item)}`, '  tip Fishing needs the pole in your hands.', `  equip ${gprof.tool.item}`]);
				}
				continue;
			}
			// The first visit: both professions.
			const lines = b.lines.slice(1);
			const tip = lines.findIndex((l) => /^ {2}tip /.test(l));
			lines[tip] = `${lines[tip]} Learn Apprentice ${G} on the same trip: any ${G} trainer of your faction teaches it at any level, and the arrow picks the nearest.${gprof.tool ? ` ${gprof.tool.text || `Buy a ${gprof.tool.name} from a trade goods or general vendor: ${gprof.tool.why}`}` : ''}`;
			lines.splice(lines.findIndex((l) => /^ {2}train /.test(l)) + 1, 0, `  train ${G} Apprentice`, ...(gprof.tool ? [`  buy ${gprof.tool.item} x1 nearest`] : []));
			push([`step Learn ${G} and ${P}`, ...lines]);
			continue;
		}
		// A Get it step for what the blend gathers (the gathering side's loops give it, or it is smelted from
		// what they give) is replaced by the stretches' gather steps; a placed one (a hide at its beasts) stays.
		const collect = b.lines.map((l) => /^ {2}collect (\d+) x\d+ (?!@).*gather (\S+) /.exec(l)).find(Boolean);
		if (/^Get /.test(b.step) && collect && collect[2] === G && partner(Number(collect[1]))) {
			continue; // the blend gathers it stretch by stretch
		}
		const craft = b.lines.map((l) => /^ {2}craft (\d+) until (\d+)/.exec(l)).find(Boolean);
		if (!craft) {
			// Held to just before the craft (after its gathering): the recipe, its goods and its station, and quest
			// accepts and hand-ins, in order (a hand-in never ahead of its accept). Fishing + Cooking marks its own
			// with `@hold`.
			const hold = b.lines.includes('  @hold');
			if (hold) b = { ...b, lines: b.lines.filter((l) => l !== '  @hold') };
			if (hold || / recipes at \d+$/.test(b.step) || b.lines.some((l) => /^ {2}(accept|turnin) /.test(l))) held.push(b);
			else emitBlock(b);
			continue;
		}
		const path = w && /!knows/.test(w) ? 'B' : 'A';
		const found = side ? { seg: draft.plan.segments[craftAt++], path: 'A' } : segs.find((x) => x.path === (draft.alt ? path : 'A') && x.seg.recipe.spell === Number(craft[1]) && x.seg.to === Number(craft[2]));
		if (!found || !found.seg || found.seg.recipe.spell !== Number(craft[1]) || found.seg.to !== Number(craft[2])) throw new Error(`${pair.file}: no plan segment for ${b.step}`);
		const seg = found.seg;
		const collects = seg.need.map((n) => ({ item: n.item, count: n.count, raws: partner(n.item) })).filter((c) => c.raws);
		if (collects.length) {
			smeltsFor(collects);
			gatherFor(seg, collects);
		}
		if (seg === lastOf[found.path]) raiseTo(300, (a, c) => `${G} ${c} first: the guide ends with ${P}.`);
		for (const h of held) emitBlock(h);
		held = [];
		emitBlock(b);
	}
	for (const h of held) emitBlock(h);
	toVariant(null);

	// A routed crafting guide's steps, in order: its sections and steps as they are, the gathering side's
	// steps in place of each Get step whose material the gathering profession gives (sized to it, raising the
	// gathering skill on the way), the gathering profession learned with the crafting one, its ranks and smelts
	// trained when due as steps of their own, and the gathering skill finished before the last stretch. Each
	// fork way starts again from the state at the fork (its report apart); after the fork the first way's goes on.
	function blendRoute() {
		let ran = []; // the variants of the current run (blocks' `group`)
		let snap = null;
		let way = null;
		let learnedG = false;
		let ends = []; // the state at the end of each way of the current fork
		const last = (x) => x && x.kind === 'craft' && x.band && x.band.to === 300;
		draft.blocks.forEach((b, i) => {
			const next = draft.blocks[i + 1];
			const prev = draft.blocks[i - 1];
			// A run of steps for some characters (a band's `only`: a starting area's races, a faction) is a variant: each
			// starts from the same state, and what follows goes on from what all of them leave.
			// A variant for characters a variant of this run already served (the Alliance's after a starting area's) starts
			// a new run: the run before ends first, so it goes on from what that one left.
			// Every character's step in a variant's run (a rank's trainer, a vendor good) is taken in passing: the run goes on;
			// every character's band (its get, station and craft) ends the run.
			const passing = !b.group && variant !== null && !['get', 'station', 'craft', 'make'].includes(b.kind);
			if (b.kind !== 'section' && (b.group || null) !== variant && !passing) {
				const next = b.group || null;
				// Characters both sets admit: a side and a race in common (a Skyborne plays either side, never both).
				const overlaps = (x) => onlySides(x).some((f) => onlySides(next).includes(f)) && onlyRaces(x).some((r) => onlyRaces(next).includes(r));
				if (next && ran.some(overlaps)) {
					toVariant(null);
					ran = [];
				}
				toVariant(next);
				ran = next ? [...ran, next] : [];
			}

			if (b.kind === 'section') {
				out.push('', b.lines[0]);
				st.cum = new Map();
				return;
			}
			if ((b.way || null) !== way) {
				// A fork: each way starts from the state at the fork; after it, what follows goes on from what every
				// way leaves (the lowest skill and skill floor, the least of each material in the bags, the recipes
				// all of them learned), as a player may come from any of them.
				const fork = (x) => (x ? x.split(':')[0] : null);
				// What every way of a fork leaves, for what follows it.
				const merged = () => {
					const lo = ends.slice().sort((x, y) => x.g - y.g)[0];
					const out = clone(lo);
					out.floor = Math.min(...ends.map((s) => s.floor));
					out.stock = new Map([...new Set(ends.flatMap((s) => [...s.stock.keys()]))].map((k) => [k, Math.min(...ends.map((s) => s.stock.get(k) || 0))]));
					out.learned = new Set([...lo.learned].filter((x) => ends.every((s) => s.learned.has(x))));
					return out;
				};
				// A specialisation's steps (route.js, `spec<N>:<option>`) are one option's errands: after them the route goes
				// on from the state before them (a player who took another option, or none, did none of it), and their
				// gathering is not the route's own.
				if (way && /^spec/.test(way) && fork(b.way) !== fork(way)) {
					st = clone(snap.st);
					Object.assign(report, { ...snap.report, gathered: new Map(snap.report.gathered) });
					ends = [];
					way = null;
				}
				// A fork's last way followed by a specialisation's steps: the fork ends there, as before any other step,
				// so the steps (and what comes after them) go on from what every way leaves, never from the last way's.
				if (way && /^spec/.test(b.way || '') && fork(b.way) !== fork(way)) {
					ends.push(clone(st));
					st = merged();
					ends = [];
					way = null;
				}
				if (way) ends.push(clone(st));
				if (b.way && fork(b.way) === fork(way) && snap) {
					if (!reportA && !/^spec/.test(b.way)) reportA = snapReport();
					st = clone(snap.st);
					Object.assign(report, { ...snap.report, gathered: new Map(snap.report.gathered) });
				} else if (b.way) {
					snap = { st: clone(st), report: snapReport() };
					ends = [];
				} else if (ends.length) {
					st = merged();
					ends = [];
				}
				way = b.way || null;
			}
			when = b.when.length ? b.when : null;
			wayLines = wayOf(b);
			// A specialisation's steps stand as the crafting guide writes them (its gets with their gathering ways): the
			// blend's stretches, gathering ranks and catch-ups follow the route's own crafts, which every player does.
			// Their gets of what the pair gathers (ore, stone, the bars smelted from them) are `asWritten`'s.
			if (/^spec/.test(b.way || '')) {
				out.push('', ...asWritten(b, partner));
				return;
			}
			if (b.kind === 'get') {
				const it = b.items[0];
				const raws = partner(it.item);
				// A drop the variant's characters skin no beast for (Westfall's coyotes): the crafting guide's get stands.
				if (raws && (!pair.drops || dropsHere(it.item))) {
					const real = b.bands.filter((x) => !x.make);
					const first = real[0] || b.bands[0];
					const seg = { recipe: { name: (first.recipe || first.make) && draft.plan.profession.recipes.find((r) => r.spell === (first.recipe || first.make)).name }, from: first.from, to: (real[real.length - 1] || first).to, count: first.count };
					const collects = [{ item: it.item, count: it.count, held: it.held || 0, raws }];
					smeltsFor(collects);
					gatherFor(seg, collects, (b.lines.find((l) => /^ {2}tip /.test(l)) || '  tip ').slice(6).replace(/ The bars, not the ore\.$/, ''));
					return;
				}
			}
			// The gathering skill to 300 before the last stretch's craft (and before its station step).
			if ((b.kind === 'station' && last(next)) || (last(b) && !(prev && prev.kind === 'station'))) raiseTo(300, (a, c) => `${G} ${c} first: the guide ends with ${P}.`);
			// A kept part's catch-up gathers what the pair gathers (`asWritten`); any other step, a get that fell through
			// above (a drop no beast of the variant gives) included, stands as the crafting guide wrote it.
			out.push('', ...(b.kind === 'catchup' ? asWritten(b, partner) : b.lines));
			if (!learnedG && (b.kind === 'tool' || (b.kind === 'train' && !(next && next.kind === 'tool')))) {
				// The gathering profession on the first trip: learned, and its tool bought (after the crafting
				// profession's tool, or straight after learning it when it has none: Alchemy, Tailoring).
				learnedG = true;
				if (track[0] && track[0].kind === 'learn') st.ptr = Math.max(st.ptr, 1);
				push([`step Learn ${G}`, '  tip No character level needed.', `  train ${G} Apprentice`], wayLines);
				if (gprof.tool) push([`step Buy ${/^[aeiou]/i.test(gprof.tool.name) ? 'an' : 'a'} ${gprof.tool.name}`, `  tip A tool: it stays in your bags, and ${G.toLowerCase()} needs it.`, `  buy ${gprof.tool.item} x1 nearest`], wayLines);
			}
			if (b.kind === 'train' || b.kind === 'learn') {
				// At a trainer: the gathering ranks and recipes due, as steps of their own on the same trip.
				settle();
				if (st.pending.length) trainPending();
			}
		});
		when = null;
		wayLines = undefined;
	}

	// ------------------------------------------------------------ header
	// The way the header counts: path A when there is a fork (the plans the guide hopes for), else the one way.
	const main = reportA || report;
	const gatheredTotal = [...main.gathered].filter(([, n]) => n >= 5).sort((a, b) => b[1] - a[1]);
	const about = side
		? side.header.flatMap((p, i) => [...(i ? ['#'] : []), ...wrap(p)])
		: [
				...wrap(`${G} and ${P} 1-300 together, for both factions: each ${P} stretch starts with a ${G} step in the areas that give what that stretch needs, which also raises ${G}, and the craft follows with the materials in your bags. Spares carry to the next stretch, and when a stretch needs what ${G} cannot gather yet, ${G} catches up first. ${G} ranks are trained at the ${P} trainer visit when the skill allows. ${G} reaches 300 before the last ${P} stretch.`),
				'#',
				...wrap(`The ${G} areas are the ${G} guide's (the most nodes up at a safe level, listed for your level); the ${P} route, its recipes, trainers, vendor goods and counts the ${P} guide's (enough for 9 players in 10). Anything ${G} does not give is bought or farmed as there (Gather, Buy or Mix).`),
				'#',
				...wrap(`ASSUMED: how far ${G} rises on a stretch's materials is the ${G} guide's expected skill-ups per node in the band's areas and what players' recorded gathers gave per node, averaged over the band's areas.`),
			];
	const head = [
		GUIDE_HEADER,
		`guide forever/professions/${pair.file}`,
		`title ${G} + ${P} 1-300`,
		'category Professions',
		'kind profession',
		`skills ${G}, ${P}`,
		...(side && side.coords ? [`coords ${side.coords}`] : []),
		'levels 5-60',
		'zone Azeroth',
		...(pair.keywords ? [`keywords ${pair.keywords.join(', ')}`] : []),
		'',
		...about,
		...wrap(`About ${Math.round(main.seconds / 3600)} hours of ${pair.doing} in ${main.stretches} gathering stretches${reportA ? ` (the other way through the fork: about ${Math.round(report.seconds / 3600)} hours)` : ''}; it gathers about ${D.list(gatheredTotal.slice(0, 6).map(([item, n]) => `${Math.round(n / 10) * 10} ${itemName(item)}`))}.`),
		'#',
		...comments,
		'',
	];
	const text = `${[...head, ...out].join('\n').replace(/\n{3,}/g, '\n\n').replace(/\n+$/, '')}\n`;
	return { text, report: main, other: reportA ? report : null };
}

function wrap(text, width = 100) {
	const out = [];
	let cur = '#';
	for (const w of text.split(' ')) {
		if (`${cur} ${w}`.length > width && cur !== '#') {
			out.push(cur);
			cur = `# ${w}`;
		} else cur = `${cur} ${w}`;
	}
	if (cur !== '#') out.push(cur);
	return out;
}

// ------------------------------------------------------------ Tailoring + Enchanting
// Neither gathers: the cloth comes from the mobs a player kills (or the Auction House), and Enchanting's dust
// and essences from disenchanting green gear. The blend flows that way: each rank bracket runs Tailoring's
// steps first, then Enchanting's, and the green armour Tailoring made in the bracket is disenchanted for it.
// Both drafts come from their route files (route.js) as one-action steps, kept as they are; the pair only
// orders them: Learn Enchanting on the first trip with Learn Tailoring, an Enchanting rank trained right after
// the Tailoring rank of the same bracket (one trip to the capitals), and Tailoring's last fork after
// Enchanting 225-300 (a way may stop short of 300). Enchanting's disenchanting step stays where its guide has
// it, after the rod (a craft "until 2" past 2 would be done without the tool): the bracket's greens are in the
// bags by then. Each Enchanting Get of a dust or essence says how much the bracket's own Tailoring
// greens give (data/disenchant.json: the client's disenchant bands with the server's loot, green armour;
// tailoring-item-levels.json: the client's item level of each green Tailoring makes). Disenchanting asks
// Enchanting skill by item level (Classic's rule, ASSUMED): a bracket's greens count where Enchanting's bracket
// reaches that skill.
const DE = {
	bands: require('../../../data/disenchant.json').bands.filter((b) => b.class === 4 && b.quality === 2),
	tailoring: require('./tailoring-item-levels.json').items,
};
// The Enchanting skill disenchanting an item of this level asks (Classic's).
const deSkill = (ilvl) => (ilvl <= 20 ? 1 : ilvl <= 25 ? 25 : ilvl <= 30 ? 50 : ilvl <= 35 ? 75 : ilvl <= 40 ? 100 : ilvl <= 45 ? 125 : ilvl <= 50 ? 150 : ilvl <= 55 ? 175 : ilvl <= 60 ? 200 : 225);
const CAPS = [75, 150, 225, 300];

// What disenchanting `n` of a green armour piece of item level `ilvl` gives: Map(item -> expected count).
function disenchant(ilvl, n) {
	const band = DE.bands.find((b) => ilvl >= b.ilvl[0] && ilvl <= b.ilvl[1]);
	const out = new Map();
	for (const l of (band && band.loot) || []) out.set(l.item, (out.get(l.item) || 0) + (n * l.chance * (l.min + l.max)) / 200);
	return out;
}

// A routed draft's blocks grouped by rank bracket (the cap of each section's range): Map(cap -> blocks).
function byBracket(draft) {
	const groups = new Map(CAPS.map((c) => [c, []]));
	let cap = 75;
	for (const b of draft.blocks) {
		if (b.kind === 'section') cap = CAPS.find((c) => c >= b.to) || 300;
		groups.get(cap).push(b);
	}
	return groups;
}

function renderCloth(ctx) {
	const data = dataFor(ctx);
	const T = draftGuide('Tailoring', data);
	const E = draftGuide('Enchanting', data);
	if (!T.blocks || !E.blocks) throw new Error('Tailoring + Enchanting: both guides are built from their route files (tools/lib/professions/routes)');
	const t = byBracket(T);
	const e = byBracket(E);
	const report = { de: new Map(), asked: new Map() };
	const out = [];
	const emit = (b) => out.push('', ...b.lines);
	const plainRank = (b, P) => b.kind === 'train' && new RegExp(`^Train (Journeyman|Expert|Artisan) ${P}$`).test(b.title);
	const learnE = E.blocks.find((b) => b.kind === 'train' && b.title === 'Learn Enchanting');
	const moved = new Set([learnE].filter(Boolean));
	const range = (cap) => `${cap === 75 ? 1 : CAPS[CAPS.indexOf(cap) - 1]}-${cap}`;
	for (const cap of CAPS) {
		const tb = t.get(cap);
		const eb = e.get(cap);
		// Tailoring's last fork comes after Enchanting's bracket: from its first step on a fork way.
		let cut = tb.findIndex((b) => b.way);
		if (cut < 0) cut = tb.length;
		else while (cut > 0 && tb[cut - 1].kind === 'section') cut--;
		// An Enchanting rank of this bracket any trainer teaches rides on the Tailoring rank's trip of the
		// same bracket (a dungeon trainer keeps its own).
		const eRank = eb.find((b) => plainRank(b, 'Enchanting'));
		const tRank = tb.slice(0, cut).find((b) => plainRank(b, 'Tailoring'));
		if (eRank && tRank) moved.add(eRank);
		for (const b of tb.slice(0, cut)) {
			emit(b);
			if (b.kind === 'train' && b.title === 'Learn Tailoring' && learnE) emit(learnE);
			if (b === tRank && moved.has(eRank)) emit(eRank);
		}
		// What disenchanting this bracket's Tailoring greens gives, at the Enchanting skill its bracket reaches.
		const got = new Map();
		for (const s of T.plan.segments) {
			const ilvl = DE.tailoring[s.recipe.item];
			if (!ilvl || (s.when || []).length || (CAPS.find((c) => c >= s.to) || 300) !== cap || deSkill(ilvl) > cap) continue;
			for (const [item, n] of disenchant(ilvl, s.count * (s.recipe.itemCount || 1))) got.set(item, (got.get(item) || 0) + n);
		}
		for (const [item, n] of got) report.de.set(item, (report.de.get(item) || 0) + n);
		for (const b of eb) {
			if (moved.has(b)) continue;
			const lines = b.lines.slice();
			const item = b.kind === 'get' && b.items && b.items[0] && b.items[0].item;
			if (item) {
				const ask = b.items[0].count;
				report.asked.set(item, (report.asked.get(item) || 0) + ask);
				const n = Math.min(ask, Math.round(got.get(item) || 0));
				const tip = lines.findIndex((l) => /^ {2}tip /.test(l));
				const add = ` Your greens give about ${n}.`;
				if (n >= 1 && tip >= 0 && lines[tip].length - 6 + add.length <= TIP_MAX) lines[tip] += add;
			}
			out.push('', ...lines);
		}
		for (const b of tb.slice(cut)) emit(b);
	}
	const comment = (text) => text.split('\n').filter((l) => /^#/.test(l) && !/^# Generated by /.test(l));
	const sum = (m) => [...m.values()].reduce((x, n) => x + n, 0);
	const head = [
		GUIDE_HEADER,
		'guide forever/professions/tailoring-enchanting',
		'title Tailoring + Enchanting 1-300',
		'category Professions',
		'kind profession',
		'skills Tailoring, Enchanting',
		'levels 5-60',
		'zone Azeroth',
		'',
		...wrap('Tailoring and Enchanting 1-300 together, for both factions: neither needs a gathering profession. Each rank bracket levels Tailoring first, then Enchanting, and the green armour Tailoring made in the bracket is disenchanted for Enchanting\'s dust and essences. The Enchanting steps say how much of what they ask your own crafts give; the rest comes from greens you loot or the Auction House (Gather, Buy or Mix).'),
		'#',
		...wrap(`What disenchanting gives is Forever's server data for green armour of each item level, and the item levels the client's; the item level bands and the Enchanting skill disenchanting asks are Classic's (ASSUMED). Over the route your own crafts give about ${Math.round(sum(report.de))} enchanting materials against the ${Math.round(sum(report.asked))} the Enchanting steps ask for.`),
		'#',
		'# Tailoring:',
		...comment(T.text.split(/\nsection /)[0]),
		'#',
		'# Enchanting:',
		...comment(E.text.split(/\nsection /)[0]),
	];
	const text = `${[...head, ...out].join('\n').replace(/\n{3,}/g, '\n\n').replace(/\n+$/, '')}\n`;
	return { text, report };
}

// The gathering build's spec entries (gathering/specs.js SPECS): one file each.
const PAIR_SPECS = [...PAIRS.map((p) => ({ file: p.file, pair: p, render: (ctx) => renderPair(ctx, p).text })), { file: 'tailoring-enchanting', render: (ctx) => renderCloth(ctx).text }];

module.exports = { PAIRS, PAIR_SPECS, renderPair, renderCloth, disenchant, gatherTrack, blocks, ownLines, asWritten, wayOf };
