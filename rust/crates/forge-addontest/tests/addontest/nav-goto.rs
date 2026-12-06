//! Go to (addon/Polestar/Nav/GoTo.lua): search places, services, towns,
//! landmarks and NPCs by name or service, ranked by real travel time, in any
//! interface language, and set the arrow on pick (#5073).

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const WORLD: &str = r#"
local nav = stub.nav
nav.maps[1429] = { c = 0, top = -7939.583, bottom = -10254.166, left = 1535.417, right = -1935.417, name = "Elwynn Forest" }
nav.maps[1453] = { c = 0, top = -7995.83, bottom = -9154.17, left = 1722.92, right = -14.584, name = "Stormwind City" }
nav.maps[1455] = { c = 0, top = -4569.241, bottom = -5096.846, left = -713.591, right = -1504.216, name = "Ironforge" }
nav.maps[1436] = { c = 0, top = -9400, bottom = -11733.333, left = 3016.667, right = -483.333, name = "Westfall" }
nav.maps[1454] = { c = 1, top = 2273.877, bottom = 1338.461, left = -3680.601, right = -5083.206, name = "Orgrimmar" }
nav.Compat.SKILL_LINES = { mining = 186, alchemy = 171, riding = 762 }
function C_Map.GetMapInfo(id)
	local m = nav.maps[id]
	if m then return { mapID = id, name = m.name, mapType = 3, parentMapID = 0 } end
end
"#;

const CODEX_STUB: &str = r#"
local npcs = {
	[295] = { id = 295, name = "Innkeeper Farley", subName = "Innkeeper", faction = "A", roles = { "innkeeper" },
		spawns = { { map = 1429, x = 43.8, y = 65.8 } } },
	[5111] = { id = 5111, name = "Innkeeper Firebrew", subName = "Innkeeper", faction = "A", roles = { "innkeeper" },
		spawns = { { map = 1455, x = 18.2, y = 51.5 } } },
	[6929] = { id = 6929, name = "Innkeeper Gryshka", subName = "Innkeeper", faction = "H", roles = { "innkeeper" },
		spawns = { { map = 1454, x = 54.1, y = 68.4 } } },
	[8670] = { id = 8670, name = "Auctioneer Chilton", subName = "Auctioneer", faction = "A", roles = { "auctioneer" },
		spawns = { { map = 1453, x = 61.2, y = 71.6 } } },
	[8671] = { id = 8671, name = "Auctioneer Buckler", subName = "Auctioneer", faction = "A", roles = { "auctioneer" },
		spawns = { { map = 1455, x = 23.8, y = 71.8 } } },
	[8723] = { id = 8723, name = "Auctioneer Wabang", subName = "Auctioneer", faction = "H", roles = { "auctioneer" },
		spawns = { { map = 1454, x = 55.8, y = 62.6 } } },
	[11867] = { id = 11867, name = "Woo Ping", subName = "Weapon Master", faction = "A", roles = { "weapon" },
		spawns = { { map = 1453, x = 57.1, y = 57.7 } } },
	[11865] = { id = 11865, name = "Buliwyf Stonehand", subName = "Weapon Master", faction = "A", roles = { "weapon" },
		spawns = { { map = 1455, x = 61.2, y = 89.5 } } },
	[11868] = { id = 11868, name = "Sayoc", subName = "Weapon Master", faction = "H", roles = { "weapon" },
		spawns = { { map = 1454, x = 81.7, y = 19.5 } } },
	[1285] = { id = 1285, name = "Brother Paxton", subName = "Priest", faction = "A", roles = { "vendor" },
		spawns = { { map = 1429, x = 49.6, y = 40.4 } } },
}
local objects = {
	[142094] = { id = 142094, name = "Mailbox", mailbox = true, faction = "A", spawns = {
		{ map = 1429, x = 43.2, y = 65.5 },
		{ map = 1453, x = 62.0, y = 72.0 },
		{ map = 1455, x = 25.0, y = 72.0 },
	} },
	[142095] = { id = 142095, name = "Mailbox", mailbox = true, faction = "H", spawns = {
		{ map = 1454, x = 51.0, y = 70.0 },
	} },
}
local instances = {
	deadmines = { key = "deadmines", name = "The Deadmines", kind = "dungeon",
		entrance = { map = 1436, x = 42.6, y = 71.7 } },
}
local byRole = {}
for id, n in pairs(npcs) do
	for _, r in ipairs(n.roles or {}) do
		byRole[r] = byRole[r] or {}
		byRole[r][#byRole[r] + 1] = id
	end
end
Polestar.Codex = {
	IsLoaded = function() return true end,
	WithRole = function(r) return byRole[r] or {} end,
	Npc = function(id) return npcs[id] end,
	Object = function(id) return objects[id] end,
	Instance = function(k) return instances[k] end,
	Name = function(kind, id)
		if kind == "npc" then return npcs[id] and npcs[id].name end
		if kind == "instance" then return instances[id] and instances[id].name end
	end,
	EnglishName = function(kind, id)
		if kind == "zone" then return stub.nav.maps[id] and stub.nav.maps[id].name end
		if kind == "instance" then return instances[id] and instances[id].name end
	end,
	Each = function(kind, fn)
		if kind == "npc" then for id, n in pairs(npcs) do if fn(id, n.name) == false then break end end
		elseif kind == "object" then for id, o in pairs(objects) do if fn(id, o.name) == false then break end end
		elseif kind == "instance" then for k, inst in pairs(instances) do if fn(k, inst.name) == false then break end end end
	end,
}
"#;

fn run(script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![Addon::files(
			"Polestar",
			&[
				"Core/Init.lua",
				"Core/ProfessionTrainers.lua",
				"Nav/Nav.xml",
			],
		)],
		before: WORLD.to_string(),
		saved: Default::default(),
		login: true,
		script: format!(
			"{CODEX_STUB}\nlocal GoTo = Polestar.GoTo\nlocal N = Polestar.Nav\nlocal nav = stub.nav\nnav.setPlayer(1429, 43.8, 65.8)\n{script}"
		),
	})
}

#[test]
fn goto_inn_mailbox_ironforge_ah_weapon_trainer_and_npc_ranked_by_travel_time() {
	let out = run(r#"
		-- Standing in Goldshire (Elwynn Forest): Goldshire inn & mailbox are closest, Ironforge farther.
		local inns = GoTo.Search("inn")
		local innNames = {}
		for _, r in ipairs(inns) do innNames[#innNames + 1] = { r.id, r.seconds ~= nil } end

		local boxes = GoTo.Search("mailbox")
		local boxMaps = {}
		for _, r in ipairs(boxes) do boxMaps[#boxMaps + 1] = { r.map, r.seconds ~= nil } end

		local ifAh = GoTo.Search("Ironforge auction house")
		local ahIds = {}
		for _, r in ipairs(ifAh) do ahIds[#ahIds + 1] = { r.id, r.map, r.seconds ~= nil } end

		local weapons = GoTo.Search("weapon trainer")
		local wIds = {}
		for _, r in ipairs(weapons) do wIds[#wIds + 1] = { r.id, r.seconds ~= nil } end

		local npcRes = GoTo.Search("Brother Paxton")
		local npcIds = {}
		for _, r in ipairs(npcRes) do npcIds[#npcIds + 1] = { r.id, r.name, r.seconds ~= nil } end

		local ok = GoTo.Go(ifAh[1])
		local t = N.GetTarget()
		local trip = N.Trip()

		emit({
			inns = innNames,
			boxes = boxMaps,
			ifAh = ahIds,
			weapons = wIds,
			npc = npcIds,
			picked = { ok = ok, map = t and t.map, label = t and t.label, trip = trip ~= nil },
		})
	"#);
	let v = &out[0];
	assert_eq!(v["inns"], json!([[295, true], [5111, true]]), "inn lists friendly inns nearest first");
	assert_eq!(
		v["boxes"],
		json!([[1429, true], [1453, true], [1455, true]]),
		"mailbox lists all friendly mailboxes spatially, nearest first"
	);
	assert_eq!(
		v["ifAh"],
		json!([[8671, 1455, true]]),
		"Ironforge auction house narrows to Ironforge's auctioneer"
	);
	assert_eq!(
		v["weapons"],
		json!([[11867, true], [11865, true]]),
		"weapon trainer lists friendly weapon masters nearest first"
	);
	assert_eq!(
		v["npc"],
		json!([[1285, "Brother Paxton", true]]),
		"NPC name finds Brother Paxton with travel time"
	);
	assert_eq!(
		v["picked"],
		json!({ "ok": true, "map": 1455, "label": "Auctioneer Buckler", "trip": true }),
		"picking a result sets the arrow and starts a trip"
	);
}

#[test]
fn goto_search_works_in_other_interface_languages() {
	let out = run(r#"
		-- Simulate a German interface: L["Auction house"] = "Auktionshaus", Ironforge = "Eisenschmiede".
		Polestar.L["Auction house"] = "Auktionshaus"
		stub.nav.maps[1455].name = "Eisenschmiede"
		GoTo.ClearCache()

		local de = GoTo.Search("Eisenschmiede Auktionshaus")
		local deIds = {}
		for _, r in ipairs(de) do deIds[#deIds + 1] = r.id end

		-- Dungeon landmark search still works too.
		local dm = GoTo.Search("Deadmines")
		local dmIds = {}
		for _, r in ipairs(dm) do dmIds[#dmIds + 1] = { r.kind, r.id, r.seconds ~= nil } end

		emit({ de = deIds, dm = dmIds })
	"#);
	assert_eq!(out[0]["de"], json!([8671]), "localized compound query finds Ironforge auctioneer");
	assert_eq!(
		out[0]["dm"],
		json!([["instance", "deadmines", true]]),
		"landmark search finds The Deadmines entrance"
	);
}
