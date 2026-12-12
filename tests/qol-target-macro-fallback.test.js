'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const BASE_FILES = [
	'Core/Init.lua',
	'Core/Compat.lua',
	'Core/LuaChunks.lua',
	'Core/Names.lua',
	'Lookup/Codex.lua',
	'Theme/Theme.xml',
	'QoL/QoL.xml',
];

function run(script, before = '') {
	return runAddon({
		stubs: ['stub_qol.lua'],
		addons: [{ name: 'Polestar', files: BASE_FILES }],
		before,
		login: true,
		script: `
			local B, Codex, Names, q = Polestar.QoL.Buttons, Polestar.Codex, Polestar.Names, stub.qol
			local function set(k, v) Polestar.Set("qol." .. k, v); stub.runTimers() end
			${script}
		`,
	}).emitted;
}

test('short steps keep plain /targetexact untouched (#6047)', () => {
	const [macro, count, retry] = run(`
		local m = B.TargetMacro({ "Kobold Vermin", "Kobold Worker" }, 1, "/tm [@target,harm,nodead] !8", "/ping [@target]", nil, "kill")
		local n, r = B.MacroNameCount(m)
		emit(m); emit(n); emit(r)
	`);
	assert.ok(Buffer.byteLength(macro) <= 255);
	assert.doesNotMatch(macro, /(^|\n)\/tar /, 'short step must not switch to /tar');
	assert.match(macro, /\/targetexact Kobold Vermin/);
	assert.match(macro, /\/targetexact \[noharm\] Kobold Vermin/);
	assert.match(macro, /\/targetexact \[dead\]\[noharm\] Kobold Worker/);
	assert.match(macro, /\n\/ping \[@target\]\n\/tm \[@target,harm,nodead\] !8$/);
	assert.equal(count, 2);
	assert.equal(retry, true);
});

test('Codex.ZoneNpcNames returns localized NPC and rare names on the map without matching loot field ids (#6047)', () => {
	const [zoneNames, otherNames, learnedNames] = run(`
		Codex.Register("meta", { version = 1 })
		-- Format: id\tlevel;levelMax;faction;flags;instance;roles;loot;spawn1;spawn2...
		-- NPC 5001 spawns on map 1443; NPC 5002 spawns on map 1412 but drops item 1443 (must NOT match map 1443);
		-- Rare 5003 spawns on map 1443 (must match).
		Codex.Register("npc",
			"\\n5001\\t\\tSlitherblade Sea Witch\\n5002\\t\\tPlainstrider\\n5004\\t\\tSlitherblade Sorceress",
			"\\n5001\\t34;35;;;;;100,200;1443,,350,420\\n5002\\t10;11;;;;;1443,999;1412,,400,500\\n5004\\t33;34;;;;;;1443,,320,410",
			5001, 5004)
		Codex.Register("rare",
			"\\n5003\\t\\tCursed Centaur",
			"\\n5003\\t38;38;;r;;;;1443,,600,700",
			5003, 5003)
		Names.AddChunk("frFR", "npc", 5001, 5004,
			"\\n5001\\tSorcière des mers Ondulame\\n5003\\tCentaure maudit\\n5004\\tSorcière Ondulame\\n")
		emit(Codex.ZoneNpcNames(1443))
		emit(Codex.ZoneNpcNames(1412))
		-- Learning a new NPC name invalidates the cached zone list.
		Polestar.Fire("NAME_LEARNED", "npc", 5003)
		Names.AddChunk("frFR", "npc", 5003, 5003, "\\n5003\\tCentaure maudit (mod)\\n")
		Codex.Register("rare",
			"\\n5003\\t\\tCursed Centaur",
			"\\n5003\\t38;38;;r;;;;1443,,600,700",
			5003, 5003)
		emit(Codex.ZoneNpcNames(1443))
	`, 'function GetLocale() return "frFR" end');
	assert.deepEqual([...zoneNames].sort(), [
		'Centaure maudit',
		'Sorcière Ondulame',
		'Sorcière des mers Ondulame',
	]);
	assert.deepEqual(otherNames, ['Plainstrider']);
	assert.ok(learnedNames.includes('Sorcière des mers Ondulame'));
});

test('crowded frFR Desolace Nagas step fits more mobs under 255 bytes with zone-aware UTF-8 /tar prefixes (#6047)', () => {
	const [macro, count, retry] = run(`
		Codex.Register("meta", { version = 1 })
		Codex.Register("npc",
			"\\n6001\\t\\tSea Witch\\n6002\\t\\tWind Witch\\n6003\\t\\tWindchaser\\n6004\\t\\tHunter",
			"\\n6001\\t34;35;;;;;;1443,,350,420\\n6002\\t34;35;;;;;;1443,,360,420\\n6003\\t34;35;;;;;;1443,,370,420\\n6004\\t34;35;;;;;;1443,,380,420",
			6001, 6004)
		Names.AddChunk("frFR", "npc", 6001, 6004,
			"\\n6001\\tSorcière des mers Ondulame\\n6002\\tSorcière du vent Furie-des-vents\\n6003\\tChasse-vent Furie-des-vents\\n6004\\tChasseur Furie-des-vents\\n")
		C_Map = C_Map or {}
		C_Map.GetBestMapForUnit = function() return 1443 end
		C_Map.GetMapInfo = function() return { mapType = 3 } end

		local nagas = {
			"Ondulame maudit",
			"Oracle Ondulame",
			"Sorcière Ondulame",
			"Guerrier Ondulame",
			"Naga Ondulame",
			"Queue-rasoir Ondulame",
			"Chasse-marée Ondulame",
			"Myrmidon Ondulame",
		}
		local m = B.TargetMacro(nagas, 1, "/tm [@target,harm,nodead] !8", nil, nil, "kill")
		local n, r = B.MacroNameCount(m)
		emit(m); emit(n); emit(r)
	`, 'function GetLocale() return "frFR" end');
	assert.ok(Buffer.byteLength(macro) <= 255, `macro exceeded 255 bytes (${Buffer.byteLength(macro)}):\n${macro}`);
	assert.ok(count >= 6, `expected >= 6 targets (plain /targetexact only holds 3), got ${count}:\n${macro}`);
	assert.equal(retry, true, 'leading kill retry must stay');
	assert.ok(macro.includes('Sorcière O'), `Sorcière Ondulame must extend to "Sorcière O" to avoid zone collisions:\n${macro}`);
	assert.ok(macro.endsWith('\n/cleartarget [dead][noharm]\n/tm [@target,harm,nodead] !8'), `mark line must stay last:\n${macro}`);
	// Check valid UTF-8 (no split multibyte sequences -> no U+FFFD replacement chars).
	assert.equal(macro.includes('\uFFFD'), false, 'UTF-8 must remain intact');
});

test('exact prefix of another known NPC keeps /targetexact and prefixes never end on trailing whitespace (#6047)', () => {
	const [macro, count] = run(`
		local list = {
			"Naga",
			"Naga Ondulame",
			"The Beast of Desolace",
			"Oracle Ondulame",
			"Guerrier Ondulame",
			"Myrmidon Ondulame",
			"Queue-rasoir Ondulame",
		}
		-- Without mark, 6 names fit so "Naga Ondulame" stays on /tar and proves trailing-space extension ("Naga O").
		local m = B.TargetMacro(list, 1, nil, nil, nil, "kill")
		emit(m); emit((B.MacroNameCount(m)))
	`);
	assert.ok(Buffer.byteLength(macro) <= 255, macro);
	assert.ok(count >= 6, `expected >= 6 targets, got ${count}:\n${macro}`);
	// "Naga" is an exact prefix of "Naga Ondulame" -> MUST use /targetexact!
	assert.match(macro, /\/targetexact Naga\n\/targetexact \[noharm\] Naga\n/, macro);
	// "Naga Ondulame" must extend past the space ("Naga O", never "/tar ... Naga ").
	assert.ok(macro.includes('/tar [dead][noharm] Naga O'), macro);
	// "The Beast of Desolace" must extend past the 4th-char space ("The B", never "The ").
	assert.ok(macro.includes('/tar [dead][noharm] The B'), macro);
	for (const line of macro.split('\n')) {
		assert.equal(/\s$/.test(line), false, `macro line must not end in whitespace: ${JSON.stringify(line)}`);
	}
});

test('visible nameplates disambiguate /tar prefixes even without Codex loaded, including UTF-8 case folding (#6047)', () => {
	const [macro, count] = run(`
		q.units.nameplate1 = { name = "éclaireur des mers" }
		q.units.nameplate2 = { name = "Chasse-vent Furie-des-vents" }
		local list = {
			"Éclaireur Ondulame",
			"Chasse-marée Ondulame",
			"Oracle Ondulame",
			"Guerrier Ondulame",
			"Queue-rasoir Ondulame",
			"Myrmidon Ondulame",
		}
		local m = B.TargetMacro(list, 1, "/tm [@target,harm,nodead] !8", nil, nil, "kill")
		emit(m); emit((B.MacroNameCount(m)))
	`);
	assert.ok(Buffer.byteLength(macro) <= 255, macro);
	assert.ok(count >= 5, `expected >= 5 targets, got ${count}:\n${macro}`);
	assert.ok(macro.includes('Éclaireur O'), `case-insensitive UTF-8 nameplate must extend Éclaireur to "Éclaireur O":\n${macro}`);
	assert.ok(macro.includes('Chasse-m'), `nameplate must extend Chasse-marée to "Chasse-m":\n${macro}`);
});

test('hybrid promotion promotes leading entries back to /targetexact while byte budget allows (#6047)', () => {
	const [macro, count] = run(`
		local list = {
			"Ondulame maudit",
			"Oracle Ondulame",
			"Guerrier Ondulame",
			"Queue-rasoir Ondulame",
		}
		-- With kill retry + ping + mark, plain /targetexact holds 3 of 4; adaptive /tar holds all 4 with room to spare.
		local m = B.TargetMacro(list, 1, "/tm [@target,harm,nodead] !8", "/ping [@target]", nil, "kill")
		emit(m); emit((B.MacroNameCount(m)))
	`);
	assert.ok(Buffer.byteLength(macro) <= 255, macro);
	assert.equal(count, 4, `all 4 targets should fit:\n${macro}`);
	assert.match(macro, /\/targetexact Ondulame maudit\n\/targetexact \[noharm\] Ondulame maudit\n/, `leading entry should be promoted back to /targetexact:\n${macro}`);
	assert.match(macro, /\n\/ping \[@target\]\n\/tm \[@target,harm,nodead\] !8$/, macro);
});

test('strict improvement guard keeps plain /targetexact when /tar cannot hold more names (#6047)', () => {
	const [macro, count] = run(`
		local long = {}
		for i = 1, 5 do long[i] = string.rep("N", 50) .. i end
		local m = B.TargetMacro(long, 1, "/tm [@target,harm,nodead] !8")
		emit(m); emit((B.MacroNameCount(m)))
	`);
	assert.ok(Buffer.byteLength(macro) <= 255, macro);
	assert.equal(count, 2);
	assert.doesNotMatch(macro, /(^|\n)\/tar /, 'must stay /targetexact when /tar does not fit strictly more names');
	assert.ok(macro.startsWith(`/cleartarget [nocombat][dead]\n/targetexact ${'N'.repeat(50)}1\n`), macro);
});

test('Cyrillic and CJK crowded steps slice cleanly on UTF-8 codepoint boundaries (#6047)', () => {
	const [ruMacro, ruCount, ruNoMarkMacro, ruNoMarkCount, zhMacro, zhCount] = run(`
		local ru = {
			"Карманник из Братства Справедливости",
			"Карманник из Штормграда",
			"Разбойник из Братства Справедливости",
			"Грабитель из Братства Справедливости",
		}
		local rm = B.TargetMacro(ru, 1, "/tm [@target,harm,nodead] !8", nil, nil, "kill")
		local rmNoMark = B.TargetMacro(ru, 1, nil, nil, nil, "kill")
		local zh = {
			"迪菲亚盗贼头目巡逻兵",
			"迪菲亚盗贼斥候巡逻兵",
			"狗头人地卜师巡逻兵",
			"狗头人挖掘工巡逻兵",
			"鱼人海岸巡逻兵",
			"狼人暗影巡逻兵",
		}
		local zm = B.TargetMacro(zh, 1, "/tm [@target,harm,nodead] !8", nil, nil, "kill")
		emit(rm); emit((B.MacroNameCount(rm)))
		emit(rmNoMark); emit((B.MacroNameCount(rmNoMark)))
		emit(zm); emit((B.MacroNameCount(zm)))
	`);
	assert.ok(Buffer.byteLength(ruMacro) <= 255, ruMacro);
	assert.equal(ruCount, 3, `3 Russian mobs with kill retry + mark should fit (vs 2 plain):\n${ruMacro}`);
	assert.ok(ruMacro.includes('Карманник из Б'), ruMacro);
	assert.ok(ruMacro.includes('Карманник из Ш'), ruMacro);
	assert.equal(ruMacro.includes('\uFFFD'), false);

	assert.ok(Buffer.byteLength(ruNoMarkMacro) <= 255, ruNoMarkMacro);
	assert.equal(ruNoMarkCount, 4, `all 4 Russian mobs without mark should fit:\n${ruNoMarkMacro}`);

	assert.ok(Buffer.byteLength(zhMacro) <= 255, zhMacro);
	assert.equal(zhCount, 4, `4 CJK mobs with kill retry + mark should fit (vs 2 plain):\n${zhMacro}`);
	assert.ok(zhMacro.includes('迪菲亚盗贼头'), zhMacro);
	assert.ok(zhMacro.includes('迪菲亚盗贼斥'), zhMacro);
	assert.equal(zhMacro.includes('\uFFFD'), false);
});

test('rare button and rare card preserve /ping and stay within 255 bytes (#6047)', () => {
	const [card, crowded, crowdedCount] = run(`
		local card = B.RareCardMacro("Thuros Lightfingers")
		local rares = {
			"Ondulame maudit",
			"Oracle Ondulame",
			"Sorcière Ondulame",
			"Guerrier Ondulame",
			"Queue-rasoir Ondulame",
			"Chasse-marée Ondulame",
		}
		local crowded = B.TargetMacro(rares, 1, nil, B.PingLine())
		emit(card); emit(crowded); emit((B.MacroNameCount(crowded)))
	`, 'SLASH_PING1 = "/ping"');
	assert.ok(Buffer.byteLength(card) <= 255);
	assert.doesNotMatch(card, /(^|\n)\/tar /, 'single rare card keeps /targetexact');
	assert.match(card, /\n\/ping \[@target\]\n\/tm \[@target,harm,nodead\] !8$/);
	assert.ok(Buffer.byteLength(crowded) <= 255, crowded);
	assert.ok(crowdedCount >= 5, `expected >= 5 rares with /ping, got ${crowdedCount}:\n${crowded}`);
	assert.match(crowded, /\n\/ping \[@target\]$/, 'ping line must stay last on rare macro');
});
