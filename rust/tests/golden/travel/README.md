# travel build golden

JS: a checkout of next at eb7b47840 (next pipeline).
Command: `sh regen.sh $POLESTAR_V1` (`travel build --offline --grid none`, data ../data/expected, everything else from input/).
Inputs (`node slice.js <data/sources> input` plus hand-written files):
- sources/wago: Blizzard client table rows: Era TaxiNodes/AreaTrigger whole, TaxiPath/TaxiPathNode for 7 flight masters; Forever TaxiNodes, TaxiPath (Forever-only), TaxiPathNode (those paths + Forever-only), TransportAnimation, SpellCastTimes, teleport spells' rows, AreaTable cut.
- sources/cmangos/22b51464f162/transit.json: CMaNGOS classic-db (GPL facts) cached extract, whole.
- crossings.json: data/crossings.json (ours); local/crossings.json and recordings/: synthetic (ours).
- package.json: version 0.2.6 = the JS checkout's (Polestar_Travel TOC).

When the shipped crossings file moved out of tools/ to data/crossings.json, expected/travel.json's Carbonite source `use` (which names that path) was updated by hand to the new path, in the Rust and the JS builders alike; nothing else changed.

When the Rust builder's inn list gained Zephras Isle's two inns (Shen'dar Village, Valanaar; 2026-10-27), expected/travel.json's warnings gained their two "not in npcs.json" lines by hand (the slice has neither innkeeper); nothing else changed.

When the Rust builder gained the walk-in portals that are game objects (Zephras Isle's Portal To Rohashi Spires and Portal to Valanaar; #1674, placed on the map's live frame), expected/TravelData.lua and travel.json gained their two portals from the Rust builder (FORGE_GOLDEN_BLESS); the JavaScript builder has no such portals. Nothing else changed.

When the Rust builder gained the flight points the Forever client adds (Rog'mar and Farholde Keep on the Riverglades, the Summit of Eternity and the Tainted Foothills on Mount Hyjal, with their 20 flights), input/sources/wago/1.60.1.70450 gained Forever's TaxiPath, its Forever-only rows (slice.js; the build's TaxiPath equals 1.60.1.70532's), and expected/TravelData.lua, FlightPaths.lua and travel.json gained the four nodes, their flights and tracks, the "no flight master" warnings for them (the data golden has no such NPC) and the Forever tables' `use` from the Rust builder (FORGE_GOLDEN_BLESS); the JavaScript builder has no such nodes. Every Era node and flight is as before.

When the Rust builder's inn list gained the Riverglades' three inns (Powderfuse Port, Rog'mar, Farholde Keep), expected/travel.json's warnings gained their three "not in npcs.json" lines from the Rust builder (FORGE_GOLDEN_BLESS; the slice has none of the innkeepers); nothing else changed.

When the Rust builder's transports gained Zephras Isle's two airships (TaxiPaths 11398 and 11457, both in the slice's Forever TaxiPathNode; 2026-11-09, plan 0.3.7), expected/travel.json and TravelData.lua gained the two transports, their timetables (path-11398, path-11457) and two "npc ... not found" warnings (the slice has neither dockmaster), written by the Rust builder (FORGE_GOLDEN_BLESS); nothing else changed. The JS builder does not know them.

When the Rust builder gained the Wizard's Sanctum's two walk-in portals (area triggers 704 down to the mage trainers' chamber and 702 back up; #1970), input/sources/cmangos/22b51464f162/transit.json gained the two triggers' classic-db teleports (extracted again from the same dump; nothing else in it changed), and expected/TravelData.lua and travel.json gained the two portals from the Rust builder (FORGE_GOLDEN_BLESS); nothing else changed. The JS builder does not know them.

When the Wizard's Sanctum's portal ends lost their AreaTable area (1519, Stormwind City: no area names the Sanctum, so the arrow said "Take the portal to Stormwind City"; #1970), expected/TravelData.lua and travel.json lost it from the two portals' ends (area 0 on the portals) from the Rust builder (FORGE_GOLDEN_BLESS); nothing else changed.

Test: rust/crates/forge-data/tests/travel.rs (byte compare of every file in expected/). Regenerate only when the JS is the reference; CI never runs the generator.

When the Zephras Isle airships' ends away from the isle were placed at the NPC on each dock (Arcanist Laurain at the Kirin Tor camp, Brix Xizzix in Mulgore; #2830: the Mulgore stop hangs off the cliff beside its dock), expected/travel.json's warnings gained their two "npc ... not found" lines from the Rust builder (FORGE_GOLDEN_BLESS; the slice has neither NPC, so both ends stay at their stops); nothing else changed.

When the Rust builder gained the teleport an NPC casts (Sanath Lim-yo up Archmage Xylem's tower in Azshara, spell 12510; #3691: TravelData's portals gain `npc`), expected/TravelData.lua and travel.json gained that portal and the portals comment's `npc` from the Rust builder (FORGE_GOLDEN_BLESS; the slice's transit.json already held spell 12510's target); nothing else changed. The JS builder does not know it.

When the Rust builder gained Nyrill's teleport down Archmage Xylem's tower (his repeatable quest Return Trip, spell 12520 via 12521, from the tower's top to beside Sanath Lim-yo; #4457), expected/TravelData.lua and travel.json gained that portal from the Rust builder (FORGE_GOLDEN_BLESS; the slice's transit.json already held spell 12520's target); nothing else changed. The JS builder does not know it.

When the class teleports' landings gained their height (classic-db spell_target_position z, rounded to 0.1: Teleport: Stormwind lands in the Wizard's Sanctum's chamber, which no walking map has; #4992), expected/TravelData.lua and travel.json gained each landing's z and the teleports comment's height from the Rust builder (FORGE_GOLDEN_BLESS; the slice's transit.json already held the heights); nothing else changed. The JS builder does not know it.

The Thandol Span Rowboat adds its crossings to the Arathi coast and back in `expected/TravelData.lua` and `expected/travel.json`. Both portal landings come from the No Honor Among Thieves recording.
