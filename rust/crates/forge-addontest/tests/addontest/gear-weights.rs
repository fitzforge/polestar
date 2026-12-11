//! Polestar's own stat weights (addon/Polestar/Gear/Weights.lua, Gear.lua's Gear.WeightsFor, docs/gear-weights.md): the
//! level bands (Dungeon default, Questing, Healing) and the authored table, with the formula weights worked out for
//! the band at the player's level (health, mana); known upgrades scoring the right way; an off hand weighed at a
//! scale's own off-hand weight.
//! Run with `cargo test -p forge-addontest --test addontest gear_weights::` from rust/ (uses the bundled Lua 5.1 stub).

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

// The rules of docs/gear-weights.md ("Polestar's formula weights"), written out again here, for every spec at every
// level: a band's (or the authored table's) own numbers, the formula weights in their place.
#[test]
fn every_spec_s_weights_are_its_band_with_the_formula_weights_at_the_level() {
	let out = run(r#"
		local bad, n = {}, 0
		local function no(s) bad[#bad + 1] = s end
		for class, meta in pairs(G.CLASSES) do
			for _, s in ipairs(meta.specs) do
				local authored = G.WEIGHTS[class][s.key]
				for _, level in ipairs({ 1, 9, 10, 24, 25, 33, 40, 49, 50, 59, 60, 70 }) do
					n = n + 1
					local where = class .. "." .. s.key .. "@" .. level
					local got, info = G.WeightsFor(class, s.key, level)
					local bands = G.WEIGHT_BANDS[class] and G.WEIGHT_BANDS[class][s.key]
					local base = authored
					if bands then
						base = bands[#bands]
						for _, b in ipairs(bands) do if level <= b.upTo then base = b break end end
						if info ~= base then no(where .. " band") end
						base = base.weights
					end
					local want = {}
					for k, v in pairs(base) do want[k] = v end
					if class == "HUNTER" and info.source:match("^polesim:") and want.rap then want.ap = (want.ap or 0) + want.rap end
					-- The formula weights (health and mana only; haste/expertise/armorPen are not injected).
					local lv = math.min(level, 60)
					if (want.sta or 0) > 0 then want.health = want.sta / 15 end
					local perCrit = G.IntPerSpellCrit(class, lv)
					if perCrit and (want.int or 0) > 0 then want.mana = math.max(0, want.int - (want.spellCrit or 0) / perCrit) / 15 end
					-- Weapon DPS: Feral's 14 attack power per DPS, a caster's tiebreak.
					if want.dps == nil then want.dps = (class == "DRUID" and (s.key == "feral" or s.key == "feral_tank") and want.ap) and 14 * want.ap or 0.01 end
					for k, v in pairs(want) do
						if not got[k] or math.abs(got[k] - v) > 1e-9 then no(where .. " " .. k .. " " .. tostring(got[k]) .. " want " .. v) end
					end
					for k in pairs(got) do if want[k] == nil then no(where .. " extra " .. k) end end
				end
			end
		end
		emit({ n = n, bad = #bad, first = { bad[1] or false, bad[2] or false, bad[3] or false } })
	"#);
	assert_eq!(out[0]["bad"], 0, "first differences: {}", out[0]["first"]);
	assert_eq!(out[0]["n"], 28 * 12);
}

// The game's numbers behind the formula weights, as docs/gear-weights.md gives them, and a few weights they make.
#[test]
fn the_formula_weights_come_from_the_documented_game_numbers() {
	let out = run(r#"
		local holy60, holy30 = G.WeightsFor("PALADIN", "holy", 60), G.WeightsFor("PALADIN", "holy", 30)
		local arms60, arms12 = G.WeightsFor("WARRIOR", "arms", 60), G.WeightsFor("WARRIOR", "arms", 12)
		emit({ int = { G.IntPerSpellCrit("MAGE", 1), G.IntPerSpellCrit("MAGE", 60), G.IntPerSpellCrit("PALADIN", 30), G.IntPerSpellCrit("WARRIOR", 60) or false },
			armor = { G.ArmorShare(60), G.ArmorShare(12), G.ArmorShare(80) },
			holy = { mana60 = holy60.mana, int60 = holy60.int, crit60 = holy60.spellCrit, mana30 = holy30.mana, int30 = holy30.int, crit30 = holy30.spellCrit },
			arms = { health = arms60.health, sta = arms60.sta, pen60 = arms60.armorPen or false, pen12 = arms12.armorPen or false,
				haste = arms12.haste or false, expertise = arms12.expertise or false, mana = arms60.mana or false },
			frost = G.WeightsFor("MAGE", "frost", 60).armorPen or false })
	"#);
	let o = &out[0];
	let f = |v: &Value| v.as_f64().unwrap();
	let close = |a: f64, b: f64| (a - b).abs() < 1e-9;
	assert!(close(f(&o["int"][0]), 59.5 * 0.2) && close(f(&o["int"][1]), 59.5), "Intellect per 1% spell crit, Mage: {}", o["int"]);
	assert!(close(f(&o["int"][2]), 54.0 * (0.2 + 0.8 * 29.0 / 59.0)), "Paladin at 30: {}", o["int"]);
	assert_eq!(o["int"][3], false, "a Warrior has no mana");
	assert!(close(f(&o["armor"][0]), 3466.0 / (3466.0 + 400.0 + 85.0 * 60.0)), "a level 60 mob's armor: {}", o["armor"]);
	assert!(close(f(&o["armor"][1]), 552.0 / (552.0 + 400.0 + 85.0 * 12.0)), "a level 12 mob's armor: {}", o["armor"]);
	assert!(close(f(&o["armor"][2]), f(&o["armor"][0])), "past 60, a level 60 mob's: {}", o["armor"]);
	let h = &o["holy"];
	assert!(close(f(&h["mana60"]), (f(&h["int60"]) - f(&h["crit60"]) / 54.0) / 15.0), "Holy's mana at 60: {h}");
	assert!(close(f(&h["mana30"]), (f(&h["int30"]) - f(&h["crit30"]) / (54.0 * (0.2 + 0.8 * 29.0 / 59.0))) / 15.0), "at 30: {h}");
	assert!(f(&h["mana30"]) < f(&h["mana60"]), "a point of spell crit costs less Intellect at 30, so more of it is crit: {h}");
	let a = &o["arms"];
	assert!(close(f(&a["health"]), f(&a["sta"]) / 15.0), "health: {a}");
	assert_eq!(a["pen60"], false, "armorPen is not injected");
	assert_eq!(a["pen12"], false, "armorPen is not injected");
	assert_eq!(a["haste"], false, "haste is not injected");
	assert_eq!(a["expertise"], false, "expertise is not injected");
	assert_eq!(a["mana"], false);
	assert_eq!(o["frost"], false, "spells ignore armor: no armor penetration for a caster");
}

#[test]
fn known_upgrades_score_the_right_way() {
	let out = run(r#"
		local function score(class, key, level, inv, stats, off)
			return G.ScoreWith({ inv = inv, class = 4, subclass = 0, stats = stats }, G.WeightsFor(class, key, level), off)
		end
		emit({
			-- A two-hander 5 DPS better beats one with 5 more Strength (weapon DPS about 7 Strength).
			arms = score("WARRIOR", "arms", 30, 17, { dps = 30 }) > score("WARRIOR", "arms", 30, 17, { dps = 25, str = 5 }),
			-- Spell damage beats Intellect for a Frost Mage; Frost damage counts more than three times Fire damage.
			mage = { score("MAGE", "frost", 60, 5, { sp = 20 }) > score("MAGE", "frost", 60, 5, { int = 20 }),
				score("MAGE", "frost", 30, 5, { spFrost = 20 }) > score("MAGE", "frost", 30, 5, { spFire = 20 }) * 3 },
			-- Healing beats "+spell power" of fewer points for a Holy Priest.
			priest = score("PRIEST", "holy", 60, 5, { heal = 22 }) > score("PRIEST", "holy", 60, 5, { sp = 12, heal = 12 }),
			-- A tank's Stamina beats Strength; a Rogue's Agility beats Strength.
			prot = score("WARRIOR", "protection", 60, 5, { sta = 10 }) > score("WARRIOR", "protection", 60, 5, { str = 10 }),
			rogue = score("ROGUE", "combat", 40, 5, { agi = 10 }) > score("ROGUE", "combat", 40, 5, { str = 10 }),
			-- A Hunter's bow DPS outweighs melee weapon DPS many times over.
			hunter = score("HUNTER", "beastmastery", 30, 15, { dps = 5 }) > 10 * score("HUNTER", "beastmastery", 30, 17, { dps = 5 }),
			-- Feral weighs the weapon's DPS (Forever's forms hit with it): 5 DPS beat 20 Strength.
			feral = score("DRUID", "feral", 30, 17, { dps = 5 }) > score("DRUID", "feral", 30, 5, { str = 20 }),
			-- Stamina is health: 10 Stamina weigh as much as 150 health (Forever's 1 Dec 2026 hotfix).
			health = math.abs(score("WARRIOR", "arms", 30, 5, { sta = 10 }) - score("WARRIOR", "arms", 30, 5, { health = 150 })) < 1e-9,
		})
	"#);
	let o = &out[0];
	for k in ["arms", "priest", "prot", "rogue", "hunter", "feral", "health"] {
		assert_eq!(o[k], true, "{k}: {o}");
	}
	assert_eq!(o["mage"], json!([true, true]));
}

#[test]
fn hunter_attack_power_counts_for_ranged_attacks() {
	let out = run(r#"
		-- #5951: compare the Centaur Bounty reward to the belt worn at level 34.
		w.class, w.className, w.classID, w.level = "HUNTER", "Hunter", 3, 34
		G.RefreshPlayer()
		Polestar.Set("gear.spec.HUNTER", "beastmastery")
		g.defineItem("item:16659", { equipLoc = "INVTYPE_WAIST", classID = 4, subclassID = 2,
			stats = { ITEM_MOD_AGILITY_SHORT = 4, ITEM_MOD_STAMINA_SHORT = 3, ITEM_MOD_ATTACK_POWER_SHORT = 12 } })
		g.defineItem("item:6780", { equipLoc = "INVTYPE_WAIST", classID = 4, subclassID = 1,
			stats = { ITEM_MOD_INTELLECT_SHORT = 9, ITEM_MOD_SPIRIT_SHORT = 3 } })
		g.equip(6, "item:16659")
		Polestar.Set("gear.mode.HUNTER", "questing")
		emit({ belt = G.ScoreItem("item:16659"), sash = G.ScoreItem("item:6780"), delta = G.CompareToEquipped("item:6780").delta })

		-- Generic AP benefits ranged attacks in every shipped Hunter band, including level 60.
		local missing = {}
		for _, mode in ipairs({ "dungeon", "questing" }) do
			for _, spec in ipairs(G.CLASSES.HUNTER.specs) do
				for _, level in ipairs({ 19, 29, 39, 49, 59, 60 }) do
					local weights, band = G.WeightsFor("HUNTER", spec.key, level, mode)
					local melee, ranged = band.weights.ap or 0, band.weights.rap
					if not ranged or ranged <= 0 or weights.rap ~= ranged or math.abs((weights.ap or 0) - (melee + ranged)) > 1e-9 then
						missing[#missing + 1] = mode .. ":" .. spec.key .. "@" .. level
					end
				end
			end
		end
		emit(table.concat(missing, ", "))

		-- A player's scale already specifies item AP and ranged-only AP separately.
		local _, r = G.Scales.Import('( Pawn: v1: "Hunter AP": Ap=1, Rap=3 )', "HUNTER")
		Polestar.Set("gear.spec.HUNTER", "custom:" .. r.scale.id)
		emit(G.ScoreItem("item:16659"))
	"#);
	assert!(out[0]["delta"].as_f64().unwrap() < 0.0, "Lilac Sash must be a downgrade from Acrobat's Belt: {}", out[0]);
	assert_eq!(out[1], "", "bands that undervalue generic AP");
	assert_eq!(out[2], 12.0, "a custom scale's explicit AP weight is final");
}

#[test]
fn an_off_hand_weapon_counts_at_a_scale_s_own_off_hand_weight_else_half_of_the_main_hand_s() {
	let out = run(r#"
		local dagger = { inv = 13, class = 2, subclass = 15, stats = { dps = 10 } }
		local pawn = G.Pawn.Weights(assert(G.Pawn.Parse('( Pawn: v1: "O": OffHandDps=2, MeleeDps=3 )')))
		local arms = G.WeightsFor("WARRIOR", "fury", 30)
		emit({ pawn = pawn, own = { G.ScoreWith(dagger, pawn, true), G.ScoreWith(dagger, pawn) },
			half = { G.ScoreWith(dagger, arms, true), arms.dps, arms.ohDps or false } })
	"#);
	let o = &out[0];
	assert_eq!(o["pawn"], json!({ "ohDps": 2, "dps": 3 }), "Pawn's OffHandDps is the off hand's weapon DPS weight");
	assert_eq!(o["own"], json!([20, 30]), "in the off hand at its own weight, in the main hand at the melee one");
	assert_eq!(o["half"][2], false, "Polestar's own weights have no off-hand weight");
	let (off, dps) = (o["half"][0].as_f64().unwrap(), o["half"][1].as_f64().unwrap());
	assert!((off - 5.0 * dps).abs() < 1e-9, "half of the main hand's: {}", o["half"]);
}

#[test]
fn weight_mode_defaults_to_dungeon_and_switches_to_questing_and_healing() {
	let out = run(r#"
		-- Default mode is dungeon for every class.
		local defaults = {}
		for class in pairs(G.CLASSES) do defaults[class] = G.GetMode(class) end

		-- Prot Paladin at 55 defaults to dungeon tank (Stamina=1, Armor/Defense/Block > 0), Questing gives leveling band.
		local protDung, protDungInfo = G.WeightsFor("PALADIN", "protection", 55)
		local protQuest, protQuestInfo = G.WeightsFor("PALADIN", "protection", 55, "questing")

		-- Arms Warrior at 35 defaults to dungeon DPS, Questing gives leveling band.
		local armsDung, armsDungInfo = G.WeightsFor("WARRIOR", "arms", 35)
		local armsQuest, armsQuestInfo = G.WeightsFor("WARRIOR", "arms", 35, "questing")

		-- Holy Priest at 35 defaults to dungeon heal; healing mode aliases the same dungeon heal band.
		local holyDung, holyDungInfo = G.WeightsFor("PRIEST", "holy", 35)
		local holyHeal, holyHealInfo = G.WeightsFor("PRIEST", "holy", 35, "healing")
		local holyQuest, holyQuestInfo = G.WeightsFor("PRIEST", "holy", 35, "questing")

		-- Off-spec healing mode for healing-capable classes: Shadow Priest, Ret Paladin, Balance Druid, Ele Shaman.
		local offHeal = {}
		for _, pair in ipairs({
			{ "PRIEST", "shadow" }, { "PALADIN", "retribution" },
			{ "DRUID", "balance" }, { "SHAMAN", "elemental" },
		}) do
			local w, info = G.WeightsFor(pair[1], pair[2], 35, "healing")
			offHeal[pair[1] .. "." .. pair[2]] = { heal = w.heal or 0, sp = w.sp or 0, source = info and info.source or false }
		end

		-- Non-healing class forced to "healing" falls back safely to dungeon.
		Polestar.Set("gear.mode.WARRIOR", "healing")
		local forcedMode = G.GetMode("WARRIOR")
		local forcedW, forcedInfo = G.WeightsFor("WARRIOR", "arms", 35, "healing")
		Polestar.Set("gear.mode.WARRIOR", "dungeon")

		-- Switching gear.mode.WARRIOR invalidates cache and updates ScoredFor + tooltip.
		g.defineItem("item:9201", { equipLoc = "INVTYPE_CHEST", classID = 4, subclassID = 3, minLevel = 20,
			stats = { ITEM_MOD_STRENGTH_SHORT = 10, ITEM_MOD_STAMINA_SHORT = 10 } })
		local dungScore = G.ScoreItem("item:9201")
		local dungScored = G.ScoredFor()
		local dungShort = G.ScoredFor(true)
		Polestar.Set("gear.mode.WARRIOR", "questing")
		local questScore = G.ScoreItem("item:9201")
		local questScored = G.ScoredFor()
		local questShort = G.ScoredFor(true)
		local tipLines = g.showTooltip(GameTooltip, "item:9201")

		-- SETTING_CHANGED with "" and "gear" refreshes weights.
		PolestarDB.settings.gear.mode.WARRIOR = "dungeon"
		Polestar.Fire("SETTING_CHANGED", "gear")
		local afterGearPrefix = G.ScoredFor(true)
		PolestarDB.settings.gear.mode.WARRIOR = "questing"
		Polestar.Fire("SETTING_CHANGED", "")
		local afterEmptyPrefix = G.ScoredFor(true)

		emit({
			defaults = defaults,
			prot = { dungSource = protDungInfo.source, questSource = protQuestInfo.source, dungSta = protDung.sta, dungDef = protDung.defense or 0, questSta = protQuest.sta },
			arms = { dungSource = armsDungInfo.source, questSource = armsQuestInfo.source },
			holy = { dungSource = holyDungInfo.source, healSame = holyDungInfo == holyHealInfo, questSource = holyQuestInfo.source, dungHeal = holyDung.heal or 0 },
			offHeal = offHeal,
			forced = { mode = forcedMode, source = forcedInfo.source },
			switch = {
				dungScore = dungScore, questScore = questScore, changed = math.abs(dungScore - questScore) > 1e-6,
				dungScored = dungScored, dungShort = dungShort, questScored = questScored, questShort = questShort,
				tipLast = tipLines[#tipLines] or false,
				afterGearPrefix = afterGearPrefix, afterEmptyPrefix = afterEmptyPrefix,
			},
		})
	"#);
	let o = &out[0];
	for class in ["WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID"] {
		assert_eq!(o["defaults"][class], "dungeon", "{class} defaults to dungeon");
	}
	assert_eq!(o["prot"]["dungSource"], "polesim:forever/paladin_protection_dungeon_tank");
	assert_eq!(o["prot"]["questSource"], "polesim:forever/paladin_protection");
	assert!(o["prot"]["dungSta"].as_f64().unwrap() > 0.5 && o["prot"]["dungDef"].as_f64().unwrap() > 0.0);
	assert_eq!(o["arms"]["dungSource"], "polesim:forever/warrior_arms_dungeon_dps");
	assert_eq!(o["arms"]["questSource"], "polesim:forever/warrior_arms");
	assert_eq!(o["holy"]["dungSource"], "polesim:forever/priest_holy_dungeon_heal");
	assert_eq!(o["holy"]["healSame"], true, "primary healer healing mode aliases dungeon heal band");
	assert_eq!(o["holy"]["questSource"], "polesim:forever/priest_holy");
	assert_eq!(o["holy"]["dungHeal"], 1.0);
	for spec in ["PRIEST.shadow", "PALADIN.retribution", "DRUID.balance", "SHAMAN.elemental"] {
		let h = &o["offHeal"][spec];
		assert_eq!(h["heal"], 1.0, "{spec} healing mode weighs heal=1: {h}");
		assert_eq!(h["sp"], 0, "{spec} healing mode omits generic sp to avoid double-counting: {h}");
		assert!(h["source"].as_str().unwrap().ends_with("_dungeon_heal"), "{spec}: {h}");
	}
	assert_eq!(o["forced"]["mode"], "dungeon", "non-healing class cannot use healing mode");
	assert_eq!(o["forced"]["source"], "polesim:forever/warrior_arms_dungeon_dps");
	assert_eq!(o["switch"]["changed"], true, "switching dungeon -> questing changes item score");
	assert!(o["switch"]["dungScored"].as_str().unwrap().contains("Dungeon"), "{}", o["switch"]);
	assert!(o["switch"]["dungShort"].as_str().unwrap().contains("Dungeon"), "{}", o["switch"]);
	assert!(o["switch"]["questScored"].as_str().unwrap().contains("Questing"), "{}", o["switch"]);
	assert!(o["switch"]["questShort"].as_str().unwrap().contains("Questing"), "{}", o["switch"]);
	assert!(o["switch"]["tipLast"].as_str().unwrap().contains("Questing"), "{}", o["switch"]);
	assert!(o["switch"]["afterGearPrefix"].as_str().unwrap().contains("Dungeon"), "{}", o["switch"]);
	assert!(o["switch"]["afterEmptyPrefix"].as_str().unwrap().contains("Questing"), "{}", o["switch"]);
}

#[test]
fn druid_feral_bear_works_in_dungeon_and_questing_without_breaking_talent_detection() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: r#"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = "DRUID", "Druid", 11, 45
w.race, w.raceName, w.raceID, w.faction = "Tauren", "Tauren", 6, "Horde""#
			.into(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Gear/Gear.xml"])],
		login: true,
		script: r#"
			local G = Polestar.Gear
			-- Talent detection still maps the 3 talent columns (Balance, Feral, Restoration) cleanly.
			g.setColumns({ { "Balance", 20 }, { "Feral Combat", 0 }, { "Restoration", 0 } })
			local balKey, balSrc = G.DetectSpec("DRUID", 11)
			g.setColumns({ { "Balance", 0 }, { "Feral Combat", 20 }, { "Restoration", 0 } })
			local ferKey, ferSrc = G.DetectSpec("DRUID", 11)
			g.setColumns({ { "Balance", 0 }, { "Feral Combat", 0 }, { "Restoration", 20 } })
			local resKey, resSrc = G.DetectSpec("DRUID", 11)

			-- Explicit Feral (Bear) selection works in Dungeon (tank), Questing, and Healing modes.
			Polestar.Set("gear.spec.DRUID", "feral_tank")
			local key, label, src = G.GetSpec()
			local dungW, dungInfo = G.GetWeights(), G.GetWeightsInfo()
			Polestar.Set("gear.mode.DRUID", "questing")
			local questW, questInfo = G.GetWeights(), G.GetWeightsInfo()
			Polestar.Set("gear.mode.DRUID", "healing")
			local healW, healInfo = G.GetWeights(), G.GetWeightsInfo()

			emit({
				detect = { { balKey, balSrc }, { ferKey, ferSrc }, { resKey, resSrc } },
				spec = { key, label, src },
				dung = { source = dungInfo.source, sta = dungW.sta, armor = dungW.armor or 0, dodge = dungW.dodge or 0 },
				quest = { source = questInfo.source, sta = questW.sta, str = questW.str or 0 },
				heal = { source = healInfo.source, heal = healW.heal or 0 },
			})
		"#
		.into(),
		..Default::default()
	});
	let o = &out[0];
	assert_eq!(o["detect"], json!([["balance", "talents"], ["feral", "talents"], ["restoration", "talents"]]));
	assert_eq!(o["spec"], json!(["feral_tank", "Feral (Bear)", "setting"]));
	assert_eq!(o["dung"]["source"], "polesim:forever/druid_bear_dungeon_tank");
	assert_eq!(o["dung"]["sta"], 1.0);
	assert!(o["dung"]["armor"].as_f64().unwrap() > 0.0 && o["dung"]["dodge"].as_f64().unwrap() > 0.0);
	assert_eq!(o["quest"]["source"], "polesim:forever/druid_bear");
	assert_eq!(o["heal"]["source"], "polesim:forever/druid_bear_dungeon_heal");
	assert_eq!(o["heal"]["heal"], 1.0);
}

#[test]
fn built_in_weights_never_inject_haste_expertise_or_armor_pen_while_pawn_scales_still_score_them() {
	let out = run(r#"
		local bad = {}
		for class, meta in pairs(G.CLASSES) do
			for _, s in ipairs(meta.specs) do
				for _, mode in ipairs({ "dungeon", "questing", "healing" }) do
					for _, level in ipairs({ 15, 35, 60 }) do
						local w = G.WeightsFor(class, s.key, level, mode)
						for _, stat in ipairs({ "haste", "expertise", "armorPen" }) do
							if w[stat] ~= nil then bad[#bad + 1] = class .. "." .. s.key .. "@" .. level .. ":" .. mode .. ":" .. stat end
						end
					end
				end
			end
		end
		-- A Pawn custom scale with haste/expertise/armorPen still scores items carrying those ratings.
		g.defineItem("item:9301", { equipLoc = "INVTYPE_CHEST", classID = 4, subclassID = 3, minLevel = 20, stats = {
			ITEM_MOD_HASTE_RATING_SHORT = 10, ITEM_MOD_EXPERTISE_RATING_SHORT = 10, ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = 10 } })
		local _, r = G.Scales.Import('( Pawn: v1: "Ratings": HasteRating=2, ExpertiseRating=3, ArmorPenetration=4 )', "WARRIOR")
		Polestar.Set("gear.spec.WARRIOR", "custom:" .. r.scale.id)
		emit({ bad = #bad, first = bad[1] or false, score = G.ScoreItem("item:9301") })
	"#);
	assert_eq!(out[0]["bad"], 0, "unexpected injected rating: {}", out[0]["first"]);
	assert_eq!(out[0]["score"], 90.0, "10*2 + 10*3 + 10*4 = 90 from Pawn scale");
}

#[test]
fn options_weight_mode_dropdown_lists_the_right_choices_per_class_and_updates_the_setting() {
	let check_class = |cls: &str, class_name: &str, class_id: i32| {
		emitted(&RunAddon {
			stubs: vec!["stub_ui.lua", "stub_world.lua", "stub_gear.lua"],
			before: format!(
				"w = stub.world; g = stub.gear\nw.class, w.className, w.classID, w.level = \"{cls}\", \"{class_name}\", {class_id}, 30\nw.race, w.raceName, w.raceID, w.faction = \"Troll\", \"Troll\", 8, \"Horde\""
			),
			addons: vec![
				Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "Gear/Gear.xml", "UI/UI.xml"]),
				Addon::files("Polestar_Options", &["Gear/Options.lua"]),
			],
			login: true,
			script: format!(
				r#"
				local modeCtrl
				for _, def in ipairs(Polestar.Widgets.OptionsRegistry) do
					for _, c in ipairs(def.controls or {{}}) do
						if c.key == "gear.mode.{cls}" then modeCtrl = c end
					end
				end
				local vals = {{}}
				for _, ch in ipairs(modeCtrl and modeCtrl.choices() or {{}}) do vals[#vals + 1] = ch.value end
				local enabledAtDefault = modeCtrl and not modeCtrl.disabled() or false
				Polestar.Set("gear.enabled", false)
				local disabledWhenOff = modeCtrl and modeCtrl.disabled() or false
				Polestar.Set("gear.enabled", true)
				local _, sc = Polestar.Gear.Scales.Import('( Pawn: v1: "Mine": Strength=1 )', "{cls}")
				Polestar.Set("gear.spec.{cls}", "custom:" .. sc.scale.id)
				local disabledForCustom = modeCtrl and modeCtrl.disabled() or false
				Polestar.Set("gear.spec.{cls}", "auto")
				Polestar.Set("gear.mode.{cls}", "questing")
				emit({{ found = modeCtrl ~= nil, vals = vals, enabledAtDefault = enabledAtDefault,
					disabledWhenOff = disabledWhenOff, disabledForCustom = disabledForCustom,
					mode = Polestar.Gear.GetMode() }})
			"#
			),
			..Default::default()
		})
		.remove(0)
	};
	let warrior = check_class("WARRIOR", "Warrior", 1);
	assert_eq!(warrior["found"], true);
	assert_eq!(warrior["vals"], json!(["dungeon", "questing"]));
	assert_eq!(warrior["enabledAtDefault"], true);
	assert_eq!(warrior["disabledWhenOff"], true);
	assert_eq!(warrior["disabledForCustom"], true);
	assert_eq!(warrior["mode"], "questing");

	let priest = check_class("PRIEST", "Priest", 5);
	assert_eq!(priest["found"], true);
	assert_eq!(priest["vals"], json!(["dungeon", "questing", "healing"]));
	assert_eq!(priest["enabledAtDefault"], true);
}

#[test]
fn options_weight_mode_dropdown_is_disabled_while_flb_v2_overrides_weights() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_ui.lua", "stub_world.lua", "stub_gear.lua"],
		before: r#"
			w = stub.world; g = stub.gear
			w.class, w.className, w.classID, w.level = "WARRIOR", "Warrior", 1, 30
			w.race, w.raceName, w.raceID, w.faction = "Troll", "Troll", 8, "Horde"
		"#
		.to_string(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "Gear/Gear.xml", "UI/UI.xml"]), Addon::files("Polestar_Options", &["Gear/Options.lua"])],
		login: true,
		script: r#"
			local G = Polestar.Gear
			local modeCtrl
			for _, def in ipairs(Polestar.Widgets.OptionsRegistry) do
				for _, c in ipairs(def.controls or {}) do
					if c.key == "gear.mode.WARRIOR" then modeCtrl = c end
				end
			end
			ForeverLevelingBiS_API = {
				version = 2,
				GetSpec = function() return "arms", "2h", "Arms" end,
				GetSpecs = function() return { "arms", "fury", "protection" } end,
				GetWeights = function() return { str = 1 }, { source = "flbis" } end,
			}
			G.Invalidate("spec")
			local disabledWithFlb = modeCtrl and modeCtrl.disabled() or false
			Polestar.Set("gear.spec.WARRIOR", "arms")
			local enabledWithExplicitSpec = modeCtrl and not modeCtrl.disabled() or false
			Polestar.Set("gear.spec.WARRIOR", "auto")
			Polestar.Set("gear.useFlbis", false)
			local enabledWithFlbOff = modeCtrl and not modeCtrl.disabled() or false
			emit({
				disabledWithFlb = disabledWithFlb,
				enabledWithExplicitSpec = enabledWithExplicitSpec,
				enabledWithFlbOff = enabledWithFlbOff,
			})
		"#
		.to_string(),
		..Default::default()
	});
	assert_eq!(out[0]["disabledWithFlb"], true);
	assert_eq!(out[0]["enabledWithExplicitSpec"], true);
	assert_eq!(out[0]["enabledWithFlbOff"], true);
}

#[test]
fn adjust_weights_multipliers_and_reset_rescore_across_dungeon_and_questing_modes() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: r#"
			w = stub.world; g = stub.gear
			w.class, w.className, w.classID, w.level = "PALADIN", "Paladin", 2, 55
			w.race, w.raceName, w.raceID, w.faction = "Human", "Human", 1, "Alliance"
		"#
		.to_string(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Gear/Gear.xml"])],
		login: true,
		script: r#"
			local G = Polestar.Gear
			Polestar.Set("gear.spec.PALADIN", "protection")
			Polestar.Set("gear.mode.PALADIN", "dungeon")
			g.defineItem("item:9401", { equipLoc = "INVTYPE_CHEST", classID = 4, subclassID = 4, minLevel = 50, stats = { ITEM_MOD_STAMINA_SHORT = 10 } })
			local dBase = G.GetWeights().sta
			local dScoreBefore = G.ScoreItem("item:9401")
			-- Double Stamina in Dungeon mode: Adjust stores a 2x multiplier against the active mode's default.
			G.Adjust.Set("PALADIN", "protection", "sta", dBase * 2)
			local dStaAdj = G.GetWeights().sta
			local dScoreAdj = G.ScoreItem("item:9401")
			-- Switch to Questing mode: the 2x multiplier applies to Questing's Stamina default and rescores the item.
			Polestar.Set("gear.mode.PALADIN", "questing")
			local qBase = G.WeightsFor("PALADIN", "protection", 55, "questing").sta
			local qStaAdj = G.GetWeights().sta
			local qScoreAdj = G.ScoreItem("item:9401")
			-- Revert restores Questing's exact default weight and score.
			G.Adjust.Revert("PALADIN", "protection")
			local qStaReset = G.GetWeights().sta
			local qScoreReset = G.ScoreItem("item:9401")
			emit({
				dBase = dBase, dScoreBefore = dScoreBefore, dStaAdj = dStaAdj, dScoreAdj = dScoreAdj,
				qBase = qBase, qStaAdj = qStaAdj, qScoreAdj = qScoreAdj, qStaReset = qStaReset, qScoreReset = qScoreReset,
			})
		"#
		.to_string(),
		..Default::default()
	});
	let r = &out[0];
	let d_base = r["dBase"].as_f64().unwrap();
	let q_base = r["qBase"].as_f64().unwrap();
	assert!(d_base > q_base, "Dungeon Prot Paladin sta ({d_base}) should exceed Questing sta ({q_base})");
	assert!((r["dStaAdj"].as_f64().unwrap() - d_base * 2.0).abs() < 1e-6);
	assert!((r["dScoreAdj"].as_f64().unwrap() - r["dScoreBefore"].as_f64().unwrap() * 2.0).abs() < 1e-4);
	assert!((r["qStaAdj"].as_f64().unwrap() - q_base * 2.0).abs() < 1e-6);
	assert!((r["qScoreAdj"].as_f64().unwrap() - q_base * 20.0).abs() < 1e-4);
	assert!((r["qStaReset"].as_f64().unwrap() - q_base).abs() < 1e-6);
	assert!((r["qScoreReset"].as_f64().unwrap() - q_base * 10.0).abs() < 1e-4);
}

#[test]
fn dungeon_tank_warrior_never_suggests_offhand_weapons() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: r#"
			w = stub.world; g = stub.gear
			w.class, w.className, w.classID, w.level = "WARRIOR", "Warrior", 1, 45
			w.race, w.raceName, w.raceID, w.faction = "Troll", "Troll", 8, "Horde"
		"#
		.to_string(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Gear/Gear.xml"])],
		login: true,
		script: r#"
			local G = Polestar.Gear
			Polestar.Set("gear.spec.WARRIOR", "protection")
			Polestar.Set("gear.mode.WARRIOR", "dungeon")
			g.defineItem("item:9501", { equipLoc = "INVTYPE_WEAPON", classID = 2, subclassID = 7, minLevel = 40, stats = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 35, ITEM_MOD_STAMINA_SHORT = 8 } })
			g.defineItem("item:9502", { equipLoc = "INVTYPE_WEAPON", classID = 2, subclassID = 7, minLevel = 40, stats = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 30, ITEM_MOD_STRENGTH_SHORT = 5 } })
			g.defineItem("item:9503", { equipLoc = "INVTYPE_WEAPONOFFHAND", classID = 2, subclassID = 7, minLevel = 40, stats = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 32, ITEM_MOD_STAMINA_SHORT = 6 } })
			g.defineItem("item:9504", { equipLoc = "INVTYPE_SHIELD", classID = 4, subclassID = 6, minLevel = 40, stats = { RESISTANCE0_NAME = 1600, ITEM_MOD_BLOCK_VALUE_SHORT = 30, ITEM_MOD_STAMINA_SHORT = 8 } })
			-- Even with an empty off-hand slot, a 1H sword compares only against main hand and an off-hand-only weapon has no delta.
			g.equip(16, "item:9501")
			G.Invalidate()
			local oneHand = G.CompareToEquipped("item:9502")
			local offHandOnly = G.CompareToEquipped("item:9503")
			local shield = G.CompareToEquipped("item:9504")
			-- Switching to Questing mode restores off-hand weapon comparisons for the same Protection Warrior.
			Polestar.Set("gear.mode.WARRIOR", "questing")
			local oneHandQuest = G.CompareToEquipped("item:9502")
			local offHandQuest = G.CompareToEquipped("item:9503")
			emit({
				oneHandSlot = oneHand and oneHand.slot or 0,
				oneHandDelta = oneHand and oneHand.delta or 0,
				offHandDelta = offHandOnly and offHandOnly.delta ~= nil or false,
				shieldSlot = shield and shield.slot or 0,
				shieldEmpty = shield and shield.empty or false,
				oneHandQuestSlot = oneHandQuest and oneHandQuest.slot or 0,
				offHandQuestSlot = offHandQuest and offHandQuest.slot or 0,
			})
		"#
		.to_string(),
		..Default::default()
	});
	let r = &out[0];
	assert_eq!(r["oneHandSlot"], 16, "1H sword must compare against main hand only, not empty off-hand");
	assert!(r["oneHandDelta"].as_f64().unwrap() < 0.0, "weaker 1H sword should be a downgrade against main hand");
	assert_eq!(r["offHandDelta"], false, "dedicated off-hand weapon must not be suggested for Dungeon tank Warrior");
	assert_eq!(r["shieldSlot"], 17, "shield must still compare against off-hand");
	assert_eq!(r["shieldEmpty"], true);
	assert_eq!(r["oneHandQuestSlot"], 17, "Questing mode restores off-hand comparison");
	assert_eq!(r["offHandQuestSlot"], 17, "Questing mode restores dedicated off-hand weapon comparison");
}
