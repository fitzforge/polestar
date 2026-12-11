'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { loadPublicCorrections } = require('../tools/lib/data/corrections');
const { mergeCodex } = require('../tools/lib/codex/build');
const { luaValue } = require('../tools/lib/playtest');
const { writeCodexPack } = require('./helpers/codex');
const { runAddon } = require('./helpers/lua');

const RAGEROAR = 86752;
const FEARDRED = 86777;
const TIMBERMAW = 576;

test('#5737: Lookup waits for Timbermaw Neutral before the Report to Rageroar pickup', () => {
	const { set } = loadPublicCorrections().quests[RAGEROAR];
	assert.deepEqual(set.minRep, { faction: TIMBERMAW, value: 0 });

	const codex = structuredClone(require('./fixtures/codex/lookup.json'));
	codex.npcs[235903] = { ...codex.npcs[5008], id: 235903, name: 'Ekkal' };
	codex.npcs[236573] = { ...codex.npcs[5009], id: 236573, name: 'Rageroar' };
	codex.factions[TIMBERMAW] = { id: TIMBERMAW, name: 'Timbermaw Hold' };
	const rawQuest = (id, title, pre, extra = {}) => ({
		id, title, pre, level: 56, minLevel: 50, zone: 9001,
		start: { npc: [235903] }, end: { npc: [236573] }, ...extra,
	});
	const quests = {
		[RAGEROAR]: rawQuest(RAGEROAR, 'Report to Rageroar', [86746], set),
		[FEARDRED]: rawQuest(FEARDRED, 'Master Feardred', [RAGEROAR], { reputation: { faction: TIMBERMAW, value: 9000 } }),
		99901: rawQuest(99901, 'A partial standing requirement', [], { minRep: { faction: TIMBERMAW, value: 100 } }),
	};
	const merged = mergeCodex({ forever: { zones: {}, factions: {}, mapFrames: {}, items: {}, objects: {}, npcs: {}, quests } });
	Object.assign(codex.quests, merged.quests);
	assert.deepEqual(merged.quests[RAGEROAR].acceptRep, { faction: TIMBERMAW, standing: 4 });
	assert.equal(merged.quests[FEARDRED].repStanding, 6);
	assert.equal(merged.quests[FEARDRED].acceptRep, undefined);
	const pack = writeCodexPack(codex);
	try {
		runAddon({
			stubs: ['stub_world.lua'],
			before: `${pack.stubLua}
local w = stub.world
w.addMap(9001, ${luaValue({ name: codex.zones[9001].name, ...codex.frames[9001] })})
w.level = 56
w.moveTo(9001, 50, 50)
w.complete({ 86746 })
w.setRep(576, "Timbermaw Hold", 3, -1, -3000, 0)
`,
			addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml'] }],
			login: true,
			script: `
local P, w = Polestar, stub.world
assert(P.Codex.Load())
local function guideFor(id)
	local guide, reason = P.Lookup.BuildGuide("quest", id)
	assert(guide, reason)
	return guide
end
local chain = guideFor(86777)
local rep = chain.steps[1].goals[1]
assert(rep.t == "rep" and rep.faction == 576 and rep.factionName == "Timbermaw Hold" and rep.standing == 4)
local accept = chain.steps[2].goals[1]
assert(accept.t == "accept" and accept.quest == 86752 and accept.npc == 235903)
assert(chain.steps[3].goals[1].quest == 86777, "turn-in reputation must not become a pickup step")
local id, reason = P.Lookup.Guide("quest", 86777)
assert(id, reason)
stub.advance(0.6)
local E = P.Engine
assert(E.GetLiveStep() == 1, "wait below Neutral")
w.setRep(576, "Timbermaw Hold", 4, 0, 0, 3000)
stub.advance(0.6)
assert(E.GetLiveStep() == 2, "advance to the pickup at Neutral")
assert(guideFor(86752).steps[1].goals[1].t == "accept", "a fresh guide starts at the pickup")
assert(guideFor(99901).steps[1].goals[1].points == 100, "preserve a threshold within a standing")
w.setRep(576, "Timbermaw Hold", 4, 100, 0, 3000)
assert(guideFor(99901).steps[1].goals[1].t == "accept", "advance at the exact required points")
w.setRep(576, "Timbermaw Hold", 3, -1, -3000, 0)
w.onQuest(86752, {}, "Report to Rageroar")
assert(guideFor(86777).steps[1].goals[1].t == "accept", "an accepted quest does not repeat the requirement")
w.complete({ 86752 })
assert(guideFor(86777).steps[1].goals[1].quest == 86777, "a completed prerequisite needs no detour")
`,
		});
	} finally {
		pack.cleanup();
	}
});
