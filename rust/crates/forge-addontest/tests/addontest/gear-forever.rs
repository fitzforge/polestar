//! Forever's ratings and Polestar's own weights (addon/Polestar/Gear/Gear.lua, Weights.lua, PawnStats.lua, #1529): an
//! item's ratings read at the client's points per 1%, haste, expertise and armor penetration weighed, and a level
//! band's weights with Forever's own ratings worked out from its crit and hit (no simulation has them).

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

fn run(script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: r#"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = "WARRIOR", "Warrior", 1, 30
w.race, w.raceName, w.raceID, w.faction = "Troll", "Troll", 8, "Horde""#
			.into(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Gear/Gear.xml"])],
		login: true,
		script: ["G = Polestar.Gear\n", script].concat(),
		..Default::default()
	})
}

#[test]
fn an_item_s_ratings_count_at_the_client_s_points_per_1_percent_and_plain_hit_and_crit_count_for_spells_too() {
	let out = run(r#"
		g.defineItem("item:9101", { equipLoc = "INVTYPE_CHEST", classID = 4, subclassID = 4, minLevel = 20, stats = {
			ITEM_MOD_STRENGTH_SHORT = 10, ITEM_MOD_CRIT_RATING_SHORT = 14, ITEM_MOD_HIT_RATING_SHORT = 10, ITEM_MOD_CRIT_SPELL_RATING_SHORT = 7,
			ITEM_MOD_HASTE_RATING_SHORT = 20, ITEM_MOD_EXPERTISE_RATING_SHORT = 5, ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 10,
			ITEM_MOD_DODGE_RATING_SHORT = 12, ITEM_MOD_PARRY_RATING_SHORT = 15, ITEM_MOD_BLOCK_RATING_SHORT = 5,
			ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = 3, ITEM_MOD_HIT_MELEE_RATING_SHORT = 20 } })
		emit(G.GetItemInfo("item:9101").stats)
	"#);
	assert_eq!(
		out[0],
		json!({ "str": 10, "crit": 1, "spellCrit": 1.5, "hit": 3, "spellHit": 1, "haste": 2, "expertise": 0.5, "armorPen": 1,
			"dodge": 1, "parry": 1, "block": 1, "defense": 3 }),
		"14 crit rating is 1% (melee and spell), 10 hit 1%, 20 haste 2%; defense rating is defense skill"
	);
}

#[test]
fn stat_keys_keep_haste_expertise_and_armor_penetration_while_built_in_weights_leave_them_out() {
	let out = run(r#"
		local out = {}
		for class, specs in pairs(G.WEIGHTS) do
			for key, w in pairs(specs) do
				out[class .. "." .. key] = { haste = w.haste or 0, expertise = w.expertise or 0, armorPen = w.armorPen or 0 }
			end
		end
		local stat = {}
		for _, k in ipairs(G.STAT_KEYS) do stat[k] = true end
		emit({ specs = out, keys = { stat.haste or false, stat.expertise or false, stat.armorPen or false } })
	"#);
	let specs = out[0]["specs"].as_object().unwrap();
	assert_eq!(specs.len(), 28);
	assert_eq!(out[0]["keys"], json!([true, true, true]));
	for (name, w) in specs {
		assert_eq!(w["haste"], 0, "{name} should not inject haste");
		assert_eq!(w["expertise"], 0, "{name} should not inject expertise");
		assert_eq!(w["armorPen"], 0, "{name} should not inject armorPen");
	}
}

#[test]
fn a_level_band_keeps_its_own_numbers_without_injecting_haste_expertise_or_armor_penetration() {
	// The formula weights' every rule, for every spec and level: gear_weights::every_spec_s_weights_are_its_band_*.
	let out = run(r#"
		local FORMULA = { health = true, mana = true }
		local diff, banded = {}, 0
		for class, specs in pairs(G.WEIGHTS) do
			for key, w in pairs(specs) do
				local bands = G.WEIGHT_BANDS[class] and G.WEIGHT_BANDS[class][key]
				if bands then banded = banded + 1 end
				for _, level in ipairs({ 1, 24, 25, 40, 59, 60 }) do
					local got, info = G.WeightsFor(class, key, level)
					local function bad(k) diff[#diff + 1] = class .. "." .. key .. "@" .. level .. ":" .. k end
					local own = w
					if bands then
						local pick = bands[#bands]
						for _, b in ipairs(bands) do if level <= b.upTo then pick = b break end end
						if info ~= pick then bad("band") end
						own = pick.weights
					end
					for k, v in pairs(own) do if not FORMULA[k] and got[k] ~= v then bad(k) end end
					for _, k in ipairs({ "haste", "expertise", "armorPen" }) do
						if got[k] ~= nil then bad("injected:" .. k) end
					end
				end
			end
		end
		local arms = G.WeightsFor("WARRIOR", "arms", 60)
		emit({ n = #diff, first = diff[1] or false, banded = banded,
			arms = { haste = arms.haste or false, expertise = arms.expertise or false, armorPen = arms.armorPen or false } })
	"#);
	assert_eq!(out[0]["n"], 0, "first difference: {}", out[0]["first"]);
	assert_eq!(out[0]["banded"], 28, "every spec has bands");
	assert_eq!(out[0]["arms"], json!({ "haste": false, "expertise": false, "armorPen": false }));
}

#[test]
fn pawn_s_haste_expertise_and_armor_penetration_map_to_the_new_keys() {
	let out = run(r#"
		local p = assert(G.Pawn.Parse('( Pawn: v1: "R": HasteRating=3, ExpertiseRating=2, ArmorPenetration=1, CritRating=4 )'))
		local w, mapped, ignored = G.Pawn.Weights(p)
		emit({ w = w, mapped = mapped, ignored = ignored })
	"#);
	assert_eq!(out[0], json!({ "w": { "haste": 30, "expertise": 20, "armorPen": 10, "crit": 56 }, "mapped": 4, "ignored": {} }), "per rating point in Pawn, per 1% in Polestar");
}

#[test]
fn spell_penetration_is_read_one_for_one_weighed_by_no_spec_and_counts_once_the_player_weighs_it() {
	let out = run(r#"
		g.defineItem("item:9102", { equipLoc = "INVTYPE_WRIST", classID = 4, subclassID = 1, minLevel = 20, stats = {
			ITEM_MOD_INTELLECT_SHORT = 5, ITEM_MOD_SPELL_PENETRATION_SHORT = 10 } })
		emit(G.GetItemInfo("item:9102").stats)
		local known, weighed = false, {}
		for _, k in ipairs(G.STAT_KEYS) do known = known or k == "spellPen" end
		for class, specs in pairs(G.WEIGHTS) do
			for key in pairs(specs) do
				if (G.WeightsFor(class, key, 60) or {}).spellPen then weighed[#weighed + 1] = class .. "." .. key end
			end
		end
		emit({ known = known, weighed = weighed })
		Polestar.Set("gear.spec.WARRIOR", "arms")
		local before = G.ScoreItem("item:9102")
		emit({ G.Adjust.Set("WARRIOR", "arms", "spellPen", 0.5) })
		emit({ before = before, after = G.ScoreItem("item:9102"), w = G.GetWeights().spellPen })
	"#);
	assert_eq!(out[0], json!({ "int": 5, "spellPen": 10 }), "points of resistance, not a rating");
	assert_eq!(out[1], json!({ "known": true, "weighed": {} }), "a stat key, with no built-in weight");
	assert_eq!(out[2], json!([true]), "Adjust weights takes it");
	assert_eq!(out[3]["w"], 0.5);
	let (before, after) = (out[3]["before"].as_f64().unwrap(), out[3]["after"].as_f64().unwrap());
	assert!((after - before - 5.0).abs() < 1e-9, "10 spell penetration at 0.5 each: {before} -> {after}");
}

#[test]
fn pawn_s_spell_penetration_maps_to_spell_pen_one_for_one_and_exports_back() {
	let out = run(r#"
		local p = assert(G.Pawn.Parse('( Pawn: v1: "R": SpellPenetration=0.4, SpellDamage=1 )'))
		local w, mapped, ignored = G.Pawn.Weights(p)
		emit({ w = w, mapped = mapped, ignored = ignored })
		emit({ G.Pawn.Build("R", "MAGE", w):find("SpellPenetration=0.4", 1, true) ~= nil, G.Pawn.NameOf("spellPen") })
	"#);
	assert_eq!(out[0], json!({ "w": { "spellPen": 0.4, "sp": 1 }, "mapped": 2, "ignored": {} }), "no rating rate: Pawn's points are Polestar's");
	assert_eq!(out[1], json!([true, "SpellPenetration"]));
}
