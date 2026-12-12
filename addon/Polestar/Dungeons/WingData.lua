local _, ns = ...

local function set(...)
	local ids = {}
	for _, id in ipairs({ ... }) do ids[id] = true end
	return ids
end

local function ranked(...)
	local ranks = {}
	for i, id in ipairs({ ... }) do ranks[id] = i end
	return ranks
end

local function includeObjectives(wing, objectives)
	for quest, ordinals in pairs(objectives) do
		wing.quests[quest] = true
		wing.objectives[quest] = ordinals
	end
end

local northEntrance = { map = 1444, x = 62.70, y = 24.90, z = 161.1, attunement = "crescent-key",
	access = "A party member with the Crescent Key can open the North wing doors." }
local westAccess = "A party member with the Crescent Key can open the West wing doors."
ns.Dungeons.SharedPortals = {
	["blackrock-spire"] = { map = 1427, x = 41.1, y = 95.3, z = 286 },
	["blackrock-depths"] = { map = 1427, x = 26.8, y = 72.6, z = 167 },
}

-- Portal triggers projected onto Forever maps, with recorded Forever entries
-- where available. Room names use the Forever WMO data.
local wings = {
	stratholme = {
		{
			id = "living", codexWing = "live", name = "Living", activity = 816, minLevel = 58, maxLevel = 60, players = 5,
			entrance = { name = "Main Gate", map = 1423, x = 26.65, y = 10.57, z = 143.1, doors = {
				{ name = "Other Main Gate Portal", map = 1423, x = 25.70, y = 10.43, z = 142.8 },
			} },
			subZones = set("King's Square", "Festival Lane", "Market Row", "Crusaders' Square", "The Scarlet Bastion", "The Crimson Throne", "The Hall of Lights", "The Hoard"),
			final = 10813, aliases = set("strat live", "strat living", "stratlive", "main gate"),
			npcs = ranked(10393, 10558, 11058, 10516, 10808, 11032, 11143, 11120, 10997, 10811, 10813, 16101, 16102, 11082, 14684),
			objects = ranked(181083),
			quests = set(5063, 5122, 5212, 5214, 5243, 5251, 5262, 5282, 5305, 5848, 7642, 8869, 8968, 8991, 96087, 97179),
			objectives = { [7642] = set(1), [96087] = set(3), [97179] = set(1) },
			attunements = {},
		},
		{
			id = "undead", name = "Undead", activity = 1603, minLevel = 58, maxLevel = 60, players = 5,
			entrance = { name = "Service Gate", map = 1423, x = 41.57, y = 16.04, z = 112.0, attunement = "key-to-the-city",
				access = "A party member with the Key to the City can open the Service Gate." },
			subZones = set("Elders' Square", "The Gauntlet", "Slaughter Square", "The Slaughter House"),
			final = 10440, aliases = set("strat ud", "strat undead", "stratud", "service gate"),
			npcs = ranked(10809, 10437, 10436, 11121, 10438, 10435, 10439, 10440),
			quests = set(5063, 5067, 5068, 5122, 5125, 5166, 5212, 5213, 5243, 5263, 5282, 5307, 5463, 5464, 6163, 7480, 7642, 8829, 8945, 84330, 97179),
			objectives = { [5063] = set(2), [5067] = set(2), [5068] = set(2), [5166] = set(4), [7480] = set(1), [7642] = set(1), [8829] = set(2), [97179] = set(1) },
			attunements = set("key-to-the-city"),
		},
	},
	["dire-maul"] = {
		{
			id = "east", name = "East", activity = 813, minLevel = 54, maxLevel = 60, players = 5,
			entrance = { map = 1444, x = 64.84, y = 30.04, z = 161.0, doors = {
				{ name = "Eldreth Row", map = 1444, x = 67.20, y = 34.85, z = 161.0 },
				{ name = "Lariss Pavilion", map = 1444, x = 76.51, y = 35.86, z = 26.8, attunement = "crescent-key",
					access = "A party member with the Crescent Key can open the back door." },
			} },
			final = 11492, aliases = set("dme", "dm east", "dmeast"),
			subZones = set("Warpwood Quarter", "The Hidden Reach", "The Conservatory", "The Shrine of Eldretharr"),
			npcs = ranked(14354, 11490, 13280, 14327, 11492, 16097, 14349),
			quests = set(5526, 7441, 7463, 7488, 7489, 7581, 8967, 8990, 96076),
			objectives = { [96076] = set(1) },
			attunements = set("crescent-key"),
		},
		{
			id = "west", name = "West", activity = 814, minLevel = 56, maxLevel = 60, players = 5,
			entrance = { map = 1444, x = 60.32, y = 30.06, z = 160, attunement = "crescent-key", access = westAccess },
			final = 11486, aliases = set("dmw", "dm west", "dmwest"),
			subZones = set("Capital Gardens", "Court of the Highborne", "Prison of Immol'thar", "The Athenaeum"),
			npcs = ranked(11489, 11467, 11487, 11488, 11496, 14506, 11486),
			quests = set(1318, 7461, 7462, 7463, 7478, 7479, 7480, 7481, 7482, 7483, 7484, 7485,
				7498, 7499, 7500, 7501, 7502, 7503, 7504, 7505, 7506, 7507, 7508, 7631, 7643, 7703, 7877, 84555, 96076),
			objectives = { [96076] = set(3) },
			attunements = set("crescent-key"),
		},
		{
			id = "north", name = "North", activity = 815, minLevel = 56, maxLevel = 60, players = 5,
			entrance = northEntrance,
			final = 11501, aliases = set("dmn", "dm north", "dmnorth", "tribute"),
			subZones = set("Gordok Commons", "The Gordok Commons", "Halls of Destruction"),
			npcs = ranked(14326, 14322, 14321, 14323, 14325, 14324, 11501),
			objects = ranked(179564, 179501),
			quests = set(1193, 1318, 5518, 5519, 5525, 5528, 7429, 7463, 7478, 7479, 7480, 7481, 7482, 7483, 7484, 7485,
				7498, 7499, 7500, 7501, 7502, 7503, 7504, 7505, 7506, 7507, 7508, 7703, 84555, 8948, 8949, 8950, 96076),
			objectives = { [96076] = set(2) },
			attunements = set("crescent-key"),
		},
		{
			id = "tribute", name = "North Tribute", minLevel = 56, maxLevel = 60, players = 5,
			manualOnly = true, base = "north", entrance = northEntrance,
			access = "Spare the Gordok guards and Captain Kromcrush, then defeat King Gordok to claim the tribute.",
			final = 11501, npcs = ranked(11501), objects = ranked(179564, 179501),
			quests = set(1193, 5518, 5519, 5525, 5528, 7429, 7703, 96076),
			objectives = { [96076] = set(2) },
			attunements = set("crescent-key"),
		},
	},
	["scarlet-monastery"] = {
		{
			id = "graveyard", uiMap = 302, name = "Graveyard", activity = 805, minLevel = 30, maxLevel = 38, players = 5,
			entrance = { map = 1420, x = 84.80, y = 30.31, z = 161.6 },
			subZones = set("Chamber of Atonement", "Forlorn Cloister", "Honor's Tomb"),
			final = 4543, aliases = set("smgy", "sm gy", "sm graveyard", "gy"),
			npcs = ranked(3983, 6490, 6488, 6489, 4543, 14693),
			quests = set(1051, 1113, 78676),
		},
		{
			id = "library", uiMap = 303, name = "Library", activity = 829, minLevel = 33, maxLevel = 41, players = 5,
			entrance = { map = 1420, x = 85.38, y = 32.46, z = 162.1 },
			subZones = set("Huntsman's Cloister", "Gallery of Treasures", "Athenaeum"),
			final = 6487, aliases = set("smlib", "sm lib", "sm library", "lib"),
			npcs = ranked(3974, 6487),
			objects = ranked(424373),
			quests = set(1048, 1049, 1050, 1053, 1113, 1160, 1951, 78676, 96800),
			objectives = { [1048] = set(4), [1053] = set(4) },
			attunements = set("scarlet-key"),
		},
		{
			id = "armory", uiMap = 304, name = "Armory", activity = 827, minLevel = 36, maxLevel = 44, players = 5,
			entrance = { map = 1420, x = 85.70, y = 31.85, z = 163.0, attunement = "scarlet-key",
				access = "A party member can open the Armory door with the Scarlet Key from the Library." },
			final = 3975, aliases = set("smarm", "sm arm", "sm armory", "arm"),
			subZones = set("Training Grounds", "Footman's Armory", "Crusader's Armory", "Hall of Champions"),
			npcs = ranked(3975),
			quests = set(1048, 1053, 1113),
			objectives = { [1048] = set(3), [1053] = set(3) },
			attunements = set("scarlet-key"),
		},
		{
			id = "cathedral", uiMap = 305, name = "Cathedral", activity = 828, minLevel = 38, maxLevel = 46, players = 5,
			entrance = { map = 1420, x = 85.29, y = 30.28, z = 161.6, attunement = "scarlet-key",
				access = "A party member can open the Cathedral door with the Scarlet Key from the Library." },
			final = 3977, aliases = set("smcath", "sm cath", "sm cathedral", "cath"),
			subZones = set("Chapel Gardens", "Crusader's Chapel"),
			npcs = ranked(4542, 3976, 3977, 242499, 242867),
			quests = set(1048, 1053, 1113, 79946, 79963, 79970),
			objectives = { [1048] = set(1, 2), [1053] = set(1, 2) },
			attunements = set("scarlet-key"),
		},
	},
	["blackrock-spire"] = {
		{
			id = "lower", name = "Lower", activity = 812, minLevel = 55, maxLevel = 60, players = 5,
			subZones = set("Hordemar City", "Tazz'Alaor", "Tazz'Alor", "Skitterweb Tunnels", "Mok'Doom", "The Storehouse", "Halycon's Lair", "Chamber of Battle", "The Burning Shrine"),
			final = 9568, aliases = set("lbrs", "lower spire", "lower blackrock"),
			npcs = ranked(9219, 9218, 9217, 9196, 9236, 9237, 16080, 10596, 10376, 10584, 9596, 10263, 9736,
				10220, 10268, 9718, 9568, 9198, 9260, 9264),
			quests = set(4701, 4724, 4729, 4742, 4743, 4788, 4862, 4866, 4867, 4903, 4981, 4982, 4983,
				5001, 5002, 5081, 5089, 5306, 8966, 8989, 96075),
			objectives = { [96075] = set(2) },
		},
		{
			id = "upper", name = "Upper", activity = 837, minLevel = 59, maxLevel = 60, players = 10,
			access = "Use the Blackrock Spire portal, then head through the Upper Spire doorway inside the instance.",
			subZones = set("Hall of Binding", "The Rookery", "Hall of Blackhand", "Blackrock Stadium", "Dragonspire Hall", "Spire Throne", "The Furnace", "The Beast's Lair"),
			final = 10363, aliases = set("ubrs", "upper spire", "upper blackrock"),
			npcs = ranked(9816, 10264, 10509, 10899, 10339, 10429, 10430, 16042, 10363, 10318),
			quests = set(4734, 4735, 4764, 4768, 4974, 5047, 5102, 5127, 5160, 5166, 5167, 6502, 6569, 6602,
				7761, 8961, 8995, 84377, 96075),
			objectives = { [5166] = set(1, 2), [5167] = set(1, 2), [8961] = set(2), [96075] = set(1) },
		},
	},
	-- Purple and Orange meet at Celebras. His shortcut enters below that branch.
	maraudon = {
		{
			id = "purple", name = "Purple", entrance = { map = 1443, x = 30.50, y = 54.51, z = 85.3 },
			subZones = set("The Wicked Grotto", "Vyletongue Seat"),
			npcs = set(12236, 12225, 13739, 12237),
			quests = set(7028, 7044, 7046, 7067, 7068, 7070),
			objectives = { [7044] = set(1) },
		},
		{
			id = "orange", name = "Orange", entrance = { map = 1443, x = 35.94, y = 64.58, z = 75.7 },
			subZones = set("Foulspore Cavern", "The Noxious Hollow"),
			npcs = set(13282, 12258, 12225, 13738),
			quests = set(7028, 7029, 7041, 7044, 7046, 7067),
			objectives = { [7044] = set(2) },
		},
		{
			-- The exterior CentaurTeleporter is the casting spot for the shortcut.
			id = "inner", name = "Inner", entrance = { map = 1443, x = 29.24, y = 61.18, z = 73.1, shortcut = true,
				attunement = "scepter-of-celebras", access = "Have a party member use the Scepter of Celebras at the altar behind the Spirit of Kolk." },
			npcs = set(13601, 12203, 13596, 12201),
			quests = set(7028, 7064, 7065, 7066, 93404, 96776),
			objectives = { [93404] = set(1) },
			attunements = set("scepter-of-celebras"),
		},
	},
	-- These are runs through one instance and use the parent's portal.
	["blackrock-depths"] = {
		{
			id = "prison", name = "Prison",
			npcs = set(9018, 9025, 9319),
			quests = set(3981, 3982, 4001, 4081, 4241, 4242, 4264, 4282, 4286, 4322, 4341, 4342, 4361),
			attunements = set("prison-cell-key"),
		},
		{
			id = "arena", name = "Arena",
			objects = set(181074),
			npcs = set(9025, 9319, 9024, 9027, 9028, 9029, 9030, 9031, 9032, 16059),
			encounters = set(230), -- Ring of Law
			quests = set(3802, 4081, 4082, 4286, 4463, 4481, 4482, 4483, 4484, 9015, 82062),
			objectives = { [4463] = set(1), [4481] = set(1), [4482] = set(1), [4483] = set(1), [4484] = set(1) },
			attunements = set("shadowforge-key"),
		},
		{
			id = "emperor", name = "Emperor",
			npcs = set(9017, 9041, 9056, 9016, 9033, 8983, 9537, 9502, 9543, 9499, 9156, 9938, 8929, 9019,
				9034, 9042, 9437, 9438, 9439, 9441, 9442, 9443, 9476, 8923),
			objects = set(169243, 161495),
			encounters = set(2791), -- The Vault
			quests = set(3802, 3907, 3911, 4003, 4004, 4024, 4063, 4081, 4082, 4083, 4123, 4126, 4132, 4134,
				4136, 4201, 4263, 4282, 4286, 4295, 4362, 4363, 4463, 4481, 4482, 4483, 4484, 7201, 7604,
				7737, 8961, 82062, 96075, 97197),
			objectives = { [8961] = set(1), [96075] = set(3) },
			attunements = set("shadowforge-key"),
		},
	},
	uldaman = {
		{ id = "main", name = "Dig One Entrance", entranceOnly = true, entrance = { map = 1418, x = 35.20, y = 10.94, z = 209 } },
		{ id = "north", name = "Maker's Terrace Entrance", entranceOnly = true, entrance = { map = 1418, x = 44.49, y = 12.22 } },
		{ id = "back", name = "Back Entrance", entranceOnly = true, entrance = { map = 1418, x = 67.76, y = 44.35, z = 266 } },
	},
	gnomeregan = {
		-- The main lift floor comes from Forever entrance recordings.
		{ id = "main", name = "Main Entrance", entranceOnly = true, attunements = {}, entrance = { map = 1426, x = 22.0, y = 38.7, z = 248.0 } },
		{
			id = "workshop", name = "Workshop Entrance", entranceOnly = true,
			entrance = { map = 1426, x = 20.65, y = 29.88, z = 241.1, attunement = "workshop-key",
				access = "A party member can open the Workshop door with the Workshop Key or Lockpicking." },
			attunements = set("workshop-key"),
		},
	},
}

-- Dungeon Set 2 objectives with a source identifiable in the installed Codex.
includeObjectives(wings.stratholme[1], {
	[5063] = set(4), [84147] = set(2), [84148] = set(2), [84151] = set(2), [84155] = set(2), [84156] = set(2),
	[84158] = set(2), [84160] = set(2), [84166] = set(2), [84167] = set(2), [84169] = set(1), [84174] = set(2),
	[84177] = set(1), [97412] = set(2), [97447] = set(2),
	[84181] = set(1), [84182] = set(1), [84184] = set(3), [84189] = set(1), [84191] = set(3), [97413] = set(1),
})
includeObjectives(wings.stratholme[2], {
	[84147] = set(2), [84148] = set(2), [84150] = set(2), [84151] = set(2), [84155] = set(2), [84156] = set(2),
	[84158] = set(2), [84160] = set(2), [84169] = set(1), [84170] = set(2), [84177] = set(1), [84178] = set(2),
	[97411] = set(2), [97447] = set(2),
	[84179] = set(2), [84180] = set(1, 2), [84181] = set(2), [84182] = set(2), [84183] = set(1, 2),
	[84184] = set(2), [84185] = set(1, 2), [84187] = set(2), [84188] = set(1, 2), [84189] = set(2),
	[84190] = set(1, 2), [84191] = set(2), [84192] = set(2), [84193] = set(1, 2), [97413] = set(2), [97449] = set(2),
})
includeObjectives(wings["blackrock-spire"][1], {
	[84149] = set(2), [84154] = set(2), [84157] = set(2), [84162] = set(2),
	[84164] = set(1, 2), [84167] = set(1), [84168] = set(1, 2), [84170] = set(1), [84172] = set(1, 2),
	[84174] = set(1), [84175] = set(1, 2), [84176] = set(1), [84178] = set(1), [97448] = set(1),
	[84179] = set(1, 3), [84180] = set(3), [84187] = set(1, 3), [84188] = set(3), [84192] = set(1), [97449] = set(1),
})
includeObjectives(wings["blackrock-spire"][2], {
	[84148] = set(2), [84156] = set(2), [84168] = set(1), [84175] = set(1), [84176] = set(2), [97448] = set(2),
	[84182] = set(3), [84183] = set(3), [84190] = set(3), [84192] = set(3), [97413] = set(3), [97449] = set(3),
	[84195] = set(2), [84196] = set(2), [84197] = set(2), [84198] = set(2), [84199] = set(2), [84200] = set(2),
	[84201] = set(2), [84202] = set(2), [84203] = set(2), [84204] = set(2), [84205] = set(2), [84206] = set(2),
	[84207] = set(2), [84208] = set(2), [84209] = set(2), [84210] = set(2), [97414] = set(2), [97450] = set(2),
})
includeObjectives(wings["blackrock-depths"][3], { [84166] = set(2), [97412] = set(2) })

ns.Dungeons.WingData = wings
ns.Dungeons.WingRoles = {
	stratholme = {
		[10393] = "rare", [10558] = "rare", [10809] = "rare", [11058] = "optional",
		[11032] = "optional", [11143] = "optional", [11120] = "optional", [11121] = "optional",
	},
	["dire-maul"] = { [11467] = "rare", [14506] = "event" },
	["blackrock-spire"] = { [16042] = "event" },
}
ns.Dungeons.ExtraWingBosses = {
	stratholme = {
		{ name = "Jarien and Sothos", object = 181083, role = "event", loot = { 22301, 22327, 22328, 22329, 22334 },
			quests = { { id = 8968, how = "kill" }, { id = 8991, how = "kill" } } },
	},
	["blackrock-depths"] = {
		{ name = "Arena Spoils", object = 181074, role = "event", loot = { 22305, 22317, 22318, 22330 } },
		{ name = "Secret Safe", object = 161495, role = "optional", loot = { 22205, 22254, 22255, 22256 } },
	},
}
