-- German (deDE): the guide forever/reputation/merchants-favor (forever/reputation/merchants-favor.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Supply Factions Reputation"] = "Ruf: Versorgungsfraktionen",
	-- {npc:10636} Pack Kodo
	["Forever's trade camps: their best recipes, the Minimule and the {npc:10636} need standing, not only Merchant's Favor."] = "Forevers Handelslager: Ihre besten Rezepte, das Minimule und das {npc:10636} brauchen Rufrang, nicht nur Merchant's Favor.",
	["Profession recipes at Friendly and Honored"] = "Berufsrezepte bei Freundlich und Wohlwollend",

	-- Step 1: Reach level 10
	["Reach level 10"] = "Erreiche Stufe 10",
	-- plural, as words: Waylaid Crates = {item:248549} Waylaid Crate
	["Waylaid Crates and writs open from level 10."] = "Abgefangene Kisten und Aufträge öffnen ab Stufe 10.",

	-- Step 2: Buy a Waylaid Crate: Apprentice Textiles
	-- {item:248684} Waylaid Crate: Apprentice Textiles
	["Buy a {item:248684}"] = "Kaufe {item:248684}",
	["Mobs drop crates from level 10 too; every crate fills the same way."] = "Ab Stufe 10 lassen auch Mobs Kisten fallen; jede Kiste füllt sich auf dieselbe Weise.",

	-- Step 3: Get 40 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 40 {item:2589}"] = "Besorge 40 {item:2589}",
	-- {item:2318} Light Leather
	["Humanoids drop it, or the Auction House. 20 {item:2318} fills this crate too."] = "Humanoiden lassen es fallen, oder das Auktionshaus verkauft es. 20 {item:2318} füllen diese Kiste ebenfalls.",

	-- Step 4: Fill the Waylaid Crate
	-- {item:248549} Waylaid Crate
	["Fill the {item:248549}"] = "Fülle {item:248549}",
	-- {item:248765} Sealed Apprentice Crate
	["Right-clicking the crate turns it into a {item:248765}."] = "Ein Rechtsklick auf die Kiste verwandelt sie in {item:248765}.",

	-- Step 5: Start the Shipping Label quest · the label in your bags
	-- {quest:98247} Shipping Label
	["Start the {quest:98247} quest · the label in your bags"] = "Starte die Quest {quest:98247} · das Etikett in deinen Taschen",
	-- {quest:98247} Shipping Label
	["The first crate or writ comes with a {quest:98247}."] = "Die erste Kiste oder der erste Auftrag kommt mit {quest:98247}.",

	-- Step 6: Hand in the Shipping Label · Marcy Baker, Three Corners, Redridge
	-- {quest:98247} Shipping Label · {npc:256390} Marcy Baker · {area:1002} Three Corners
	["Hand in the {quest:98247} · {npc:256390}, {area:1002}, Redridge"] = "Gib {quest:98247} ab · {npc:256390}, {area:1002}, Redridge",
	["It pays 2,000 reputation, two thirds of the way to Friendly."] = "Sie bringt 2.000 Ruf, zwei Drittel des Weges bis Freundlich.",

	-- Step 7: Hand in the Shipping Label · Dokimi, outside the Crossroads, The Barrens
	-- {quest:98248} Shipping Label · {npc:256386} Dokimi · {zone:1413} The Barrens
	["Hand in the {quest:98248} · {npc:256386}, outside the Crossroads, {zone:1413}"] = "Gib {quest:98248} ab · {npc:256386}, vor dem Crossroads, {zone:1413}",

	-- Step 8: Hand in the Sealed Apprentice Crate · Marcy Baker, Three Corners, Redridge
	-- {item:248765} Sealed Apprentice Crate · {npc:256390} Marcy Baker · {area:1002} Three Corners
	["Hand in the {item:248765} · {npc:256390}, {area:1002}, Redridge"] = "Gib {item:248765} ab · {npc:256390}, {area:1002}, Redridge",
	["Merchant's Favor and silver; crates give no reputation."] = "Merchant's Favor und Silber; Kisten geben keinen Ruf.",

	-- Step 9: Hand in the Sealed Apprentice Crate · Dokimi, outside the Crossroads, The Barrens
	-- {item:248765} Sealed Apprentice Crate · {npc:256386} Dokimi · {zone:1413} The Barrens
	["Hand in the {item:248765} · {npc:256386}, outside the Crossroads, {zone:1413}"] = "Gib {item:248765} ab · {npc:256386}, vor dem Crossroads, {zone:1413}",

	-- Step 10: Get a Sealed Journeyman's Writ
	-- {item:262888} Sealed Journeyman's Writ
	["Get a {item:262888}"] = "Besorge {item:262888}",
	["Mobs of about level 11 to 31 drop them; the Auction House sells writs too."] = "Mobs etwa der Stufen 11 bis 31 lassen sie fallen; das Auktionshaus verkauft Aufträge ebenfalls.",

	-- Step 11: Open the Sealed Journeyman's Writ
	-- {item:262888} Sealed Journeyman's Writ
	["Open the {item:262888}"] = "Öffne {item:262888}",
	["Inside is one Craftsman's Writ for a crafted item."] = "Darin ist ein Craftsman's Writ für einen gefertigten Gegenstand.",

	-- Step 12: Start the quest on your Craftsman's Writ
	["Start the quest on your Craftsman's Writ"] = "Starte die Quest deines Craftsman's Writ",
	["Each writ once a day; as many different writs a day as you like."] = "Jeder Auftrag einmal am Tag; beliebig viele verschiedene Aufträge am Tag.",
	["Right-click the Craftsman's Writ in your bags"] = "Rechtsklick auf den Craftsman's Writ in deinen Taschen",

	-- Step 13: Bring your writ to Kzixx · north of Darkshire, Duskwood
	-- {npc:3134} Kzixx · {area:42} Darkshire · {zone:1431} Duskwood
	["Bring your writ to {npc:3134} · north of {area:42}, {zone:1431}"] = "Bring deinen Auftrag zu {npc:3134} · nördlich von {area:42}, {zone:1431}",
	["No quest mark: right-click them."] = "Kein Questzeichen: Klick sie mit rechts an.",
	-- {item:6048} Shadow Protection Potion
	["{item:6048}, 75 reputation"] = "{item:6048}, 75 Ruf",
	-- {item:4381} Minor Recombobulator
	["{item:4381}, 75 reputation"] = "{item:4381}, 75 Ruf",
	-- {item:2317} Dark Leather Tunic
	["{item:2317}, 75 reputation"] = "{item:2317}, 75 Ruf",
	-- {item:4245} Small Silk Pack
	["{item:4245}, 75 reputation"] = "{item:4245}, 75 Ruf",

	-- Step 14: Bring your writ to "Sea Wolf" MacKinley · Booty Bay inn, top floor
	-- {area:35} Booty Bay
	["Bring your writ to \"Sea Wolf\" MacKinley · {area:35} inn, top floor"] = "Bring deinen Auftrag zu „Sea Wolf“ MacKinley · Gasthaus in {area:35}, oberster Stock",
	["No quest mark: right-click them. MacKinley is on the top floor of the inn."] = "Kein Questzeichen: Klick sie mit rechts an. MacKinley ist im obersten Stock des Gasthauses.",
	-- {item:3485} Green Iron Gauntlets
	["{item:3485}, 75 reputation"] = "{item:3485}, 75 Ruf",

	-- Step 15: Bring your writ to Scooty · Booty Bay's goblin transporter
	-- {npc:7853} Scooty · {area:35} Booty Bay
	["Bring your writ to {npc:7853} · {area:35}'s goblin transporter"] = "Bring deinen Auftrag zu {npc:7853} · Goblin-Transporter in {area:35}",
	-- {item:7506} Gnomish Universal Remote
	["{item:7506}, 75 reputation"] = "{item:7506}, 75 Ruf",

	-- Step 16: Bring your writ to Narkk · Booty Bay
	-- {npc:2663} Narkk · {area:35} Booty Bay
	["Bring your writ to {npc:2663} · {area:35}"] = "Bring deinen Auftrag zu {npc:2663} · {area:35}",
	-- {item:4252} Dark Leather Shoulders
	["{item:4252}, 75 reputation"] = "{item:4252}, 75 Ruf",

	-- Step 17: Bring your writ to Short John Mithril · Gurubashi Arena, Stranglethorn Vale
	-- {npc:14508} Short John Mithril · {area:1741} Gurubashi Arena · {zone:1434} Stranglethorn Vale
	["Bring your writ to {npc:14508} · {area:1741}, {zone:1434}"] = "Bring deinen Auftrag zu {npc:14508} · {area:1741}, {zone:1434}",
	-- {item:3388} Lesser Troll's Blood Elixir
	["{item:3388}, 75 reputation"] = "{item:3388}, 75 Ruf",

	-- Step 18: Bring your writ to Hekshi · northern Stranglethorn Vale
	-- {npc:261961} Hekshi · {zone:1434} Stranglethorn Vale
	["Bring your writ to {npc:261961} · northern {zone:1434}"] = "Bring deinen Auftrag zu {npc:261961} · nördliches {zone:1434}",
	-- {item:10048} Colorful Kilt
	["{item:10048}, 75 reputation"] = "{item:10048}, 75 Ruf",

	-- Step 19: Bring your writ to Kixxle · south of Dun Modr, Wetlands
	-- {npc:8305} Kixxle · {area:205} Dun Modr · {zone:1437} Wetlands
	["Bring your writ to {npc:8305} · south of {area:205}, {zone:1437}"] = "Bring deinen Auftrag zu {npc:8305} · südlich von {area:205}, {zone:1437}",
	-- {item:5996} Draught of Water Breathing
	["{item:5996}, 75 reputation"] = "{item:5996}, 75 Ruf",
	-- {item:3484} Green Iron Boots
	["{item:3484}, 75 reputation"] = "{item:3484}, 75 Ruf",
	-- {item:8069} Crafted Solid Shot
	["{item:8069}, 75 reputation"] = "{item:8069}, 75 Ruf",
	-- {item:7284} Red Whelp Gloves
	["{item:7284}, 75 reputation"] = "{item:7284}, 75 Ruf",
	-- {item:4321} Spider Silk Slippers
	["{item:4321}, 75 reputation"] = "{item:4321}, 75 Ruf",

	-- Step 20: Bring your writ to Muggol Breezebeard · south of Refuge Pointe, Arathi Highlands
	-- {npc:257296} Muggol Breezebeard · {area:320} Refuge Pointe · {zone:1417} Arathi Highlands
	["Bring your writ to {npc:257296} · south of {area:320}, {zone:1417}"] = "Bring deinen Auftrag zu {npc:257296} · südlich von {area:320}, {zone:1417}",
	-- {item:3383} Elixir of Wisdom
	["{item:3383}, 75 reputation"] = "{item:3383}, 75 Ruf",
	-- {item:11128} Golden Rod
	["{item:11128}, 75 reputation"] = "{item:11128}, 75 Ruf",

	-- Step 21: Get the Explosive Sheep for your writ
	-- {item:4384} Explosive Sheep
	["Get the {item:4384} for your writ"] = "Besorge {item:4384} für deinen Auftrag",
	["Any player's craft counts, so the Auction House works; you need not know the profession."] = "Das Produkt jedes Spielers zählt, also reicht das Auktionshaus; du musst den Beruf nicht beherrschen.",

	-- Step 22: Bring your writ to Alyce · north-west of Refuge Pointe, Arathi Highlands
	-- {npc:257304} Alyce · {area:320} Refuge Pointe · {zone:1417} Arathi Highlands
	["Bring your writ to {npc:257304} · north-west of {area:320}, {zone:1417}"] = "Bring deinen Auftrag zu {npc:257304} · nordwestlich von {area:320}, {zone:1417}",
	-- {item:4384} Explosive Sheep
	["{item:4384}, 75 reputation"] = "{item:4384}, 75 Ruf",
	-- {item:5958} Fine Leather Pants
	["{item:5958}, 75 reputation"] = "{item:5958}, 75 Ruf",
	-- {item:6263} Blue Overalls
	["{item:6263}, 75 reputation"] = "{item:6263}, 75 Ruf",

	-- Step 23: Get the Practice Lock for your writ
	-- {item:6712} Practice Lock
	["Get the {item:6712} for your writ"] = "Besorge {item:6712} für deinen Auftrag",

	-- Step 24: Bring your writ to Gorgrash · eastern Hillsbrad Foothills
	-- {npc:261932} Gorgrash · {zone:1424} Hillsbrad Foothills
	["Bring your writ to {npc:261932} · eastern {zone:1424}"] = "Bring deinen Auftrag zu {npc:261932} · östliches {zone:1424}",
	-- {item:3491} Heavy Bronze Mace
	["{item:3491}, 75 reputation"] = "{item:3491}, 75 Ruf",
	-- {item:6712} Practice Lock
	["{item:6712}, 75 reputation"] = "{item:6712}, 75 Ruf",

	-- Step 25: Bring your writ to Kris Legace · eastern Hillsbrad Foothills
	-- {npc:3536} Kris Legace · {zone:1424} Hillsbrad Foothills
	["Bring your writ to {npc:3536} · eastern {zone:1424}"] = "Bring deinen Auftrag zu {npc:3536} · östliches {zone:1424}",
	-- {item:7358} Pilferer's Gloves
	["{item:7358}, 75 reputation"] = "{item:7358}, 75 Ruf",

	-- Step 26: Bring your writ to Webbed Mudsnout Gnoll · a spider cocoon south-east of Southshore
	-- {npc:261928} Webbed Mudsnout Gnoll · {area:271} Southshore
	["Bring your writ to {npc:261928} · a spider cocoon south-east of {area:271}"] = "Bring deinen Auftrag zu {npc:261928} · ein Spinnenkokon südöstlich von {area:271}",
	-- {item:5634} Free Action Potion
	["{item:5634}, 75 reputation"] = "{item:5634}, 75 Ruf",

	-- Step 27: Get the Heavy Leather Ball for your writ
	-- {item:18662} Heavy Leather Ball
	["Get the {item:18662} for your writ"] = "Besorge {item:18662} für deinen Auftrag",

	-- Step 28: Bring your writ to Sos'mol · south-west Alterac Mountains
	-- {npc:257281} Sos'mol · {zone:1416} Alterac Mountains
	["Bring your writ to {npc:257281} · south-west {zone:1416}"] = "Bring deinen Auftrag zu {npc:257281} · Südwesten von {zone:1416}",
	-- {item:3391} Elixir of Ogre Strength
	["{item:3391}, 75 reputation"] = "{item:3391}, 75 Ruf",
	-- {item:18662} Heavy Leather Ball
	["{item:18662}, 75 reputation"] = "{item:18662}, 75 Ruf",

	-- Step 29: Bring your writ to Alan Sneeks · south-west Alterac Mountains
	-- {npc:257282} Alan Sneeks · {zone:1416} Alterac Mountains
	["Bring your writ to {npc:257282} · south-west {zone:1416}"] = "Bring deinen Auftrag zu {npc:257282} · Südwesten von {zone:1416}",
	["No quest mark: right-click them. Syndicate thugs roam around him."] = "Kein Questzeichen: Klick sie mit rechts an. Schläger der Syndicate streifen um ihn herum.",
	-- {item:5540} Pearl-handled Dagger
	["{item:5540}, 75 reputation"] = "{item:5540}, 75 Ruf",
	-- {item:5507} Ornate Spyglass
	["{item:5507}, 75 reputation"] = "{item:5507}, 75 Ruf",
	-- {item:5766} Lesser Wizard's Robe
	["{item:5766}, 75 reputation"] = "{item:5766}, 75 Ruf",

	-- Step 30: Bring your writ to Bath'rah the Windwatcher · above Tarren Mill, Alterac Mountains
	-- {npc:6176} Bath'rah the Windwatcher · {area:272} Tarren Mill · {zone:1416} Alterac Mountains
	["Bring your writ to {npc:6176} · above {area:272}, {zone:1416}"] = "Bring deinen Auftrag zu {npc:6176} · oberhalb von {area:272}, {zone:1416}",
	-- {item:4317} Phoenix Pants
	["{item:4317}, 75 reputation"] = "{item:4317}, 75 Ruf",

	-- Step 31: Get the Lesser Mana Potion for your writ
	-- {item:3385} Lesser Mana Potion
	["Get the {item:3385} for your writ"] = "Besorge {item:3385} für deinen Auftrag",

	-- Step 32: Bring your writ to Ash'alari · south-west of Splintertree Post, Ashenvale
	-- {npc:257315} Ash'alari · {area:431} Splintertree Post · {zone:1440} Ashenvale
	["Bring your writ to {npc:257315} · south-west of {area:431}, {zone:1440}"] = "Bring deinen Auftrag zu {npc:257315} · südwestlich von {area:431}, {zone:1440}",
	-- {item:3385} Lesser Mana Potion
	["{item:3385}, 75 reputation"] = "{item:3385}, 75 Ruf",

	-- Step 33: Bring your writ to Murache · south of Splintertree Post, Ashenvale
	-- {npc:257322} Murache · {area:431} Splintertree Post · {zone:1440} Ashenvale
	["Bring your writ to {npc:257322} · south of {area:431}, {zone:1440}"] = "Bring deinen Auftrag zu {npc:257322} · südlich von {area:431}, {zone:1440}",
	-- {item:7349} Herbalist's Gloves
	["{item:7349}, 75 reputation"] = "{item:7349}, 75 Ruf",

	-- Step 34: Bring your writ to Cowardly Peon · south-east of Splintertree Post, Ashenvale
	-- {npc:257316} Cowardly Peon · {area:431} Splintertree Post · {zone:1440} Ashenvale
	["Bring your writ to {npc:257316} · south-east of {area:431}, {zone:1440}"] = "Bring deinen Auftrag zu {npc:257316} · südöstlich von {area:431}, {zone:1440}",
	-- {item:5541} Iridescent Hammer
	["{item:5541}, 75 reputation"] = "{item:5541}, 75 Ruf",
	-- {item:7048} Azure Silk Hood
	["{item:7048}, 75 reputation"] = "{item:7048}, 75 Ruf",

	-- Step 35: Bring your writ to Grembly · north-east of Splintertree Post, Ashenvale
	-- {npc:257317} Grembly · {area:431} Splintertree Post · {zone:1440} Ashenvale
	["Bring your writ to {npc:257317} · north-east of {area:431}, {zone:1440}"] = "Bring deinen Auftrag zu {npc:257317} · nordöstlich von {area:431}, {zone:1440}",
	-- {item:4383} Moonsight Rifle
	["{item:4383}, 75 reputation"] = "{item:4383}, 75 Ruf",

	-- Step 36: Buy the Heavy Quiver for your writ
	-- {item:7371} Heavy Quiver
	["Buy the {item:7371} for your writ"] = "Kaufe {item:7371} für deinen Auftrag",
	-- {zone:1453} Stormwind · {zone:1455} Ironforge · {zone:1458} Undercity
	["Vendors in {zone:1453}, {zone:1455} and the {zone:1458} sell it; leatherworkers make it; the Auction House has it."] = "Händler in {zone:1453}, {zone:1455} und der {zone:1458} verkaufen es; Lederer stellen es her; das Auktionshaus hat es.",

	-- Step 37: Get the Heavy Quiver for your writ
	-- {item:7371} Heavy Quiver
	["Get the {item:7371} for your writ"] = "Besorge {item:7371} für deinen Auftrag",

	-- Step 38: Bring your writ to Ziz Fizziks · east of Sun Rock Retreat, Stonetalon Mountains
	-- {npc:4201} Ziz Fizziks · {area:460} Sun Rock Retreat · {zone:1442} Stonetalon Mountains
	["Bring your writ to {npc:4201} · east of {area:460}, {zone:1442}"] = "Bring deinen Auftrag zu {npc:4201} · östlich von {area:460}, {zone:1442}",
	-- {item:3390} Elixir of Lesser Agility
	["{item:3390}, 75 reputation"] = "{item:3390}, 75 Ruf",
	-- {item:2865} Rough Bronze Leggings
	["{item:2865}, 75 reputation"] = "{item:2865}, 75 Ruf",
	-- {item:4373} Shadow Goggles
	["{item:4373}, 75 reputation"] = "{item:4373}, 75 Ruf",
	-- {item:7371} Heavy Quiver
	["{item:7371}, 75 reputation"] = "{item:7371}, 75 Ruf",

	-- Step 39: Get the Elixir of Defense for your writ
	-- {item:8951} Elixir of Defense
	["Get the {item:8951} for your writ"] = "Besorge {item:8951} für deinen Auftrag",

	-- Step 40: Bring your writ to Rizzle Brassbolts · Mirage Raceway, Thousand Needles
	-- {npc:4720} Rizzle Brassbolts · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to {npc:4720} · {area:2240}, {zone:1441}"] = "Bring deinen Auftrag zu {npc:4720} · {area:2240}, {zone:1441}",
	-- {item:8951} Elixir of Defense
	["{item:8951}, 75 reputation"] = "{item:8951}, 75 Ruf",

	-- Step 41: Bring your writ to "Plucky" Johnson · Mirage Raceway, Thousand Needles
	-- {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to \"Plucky\" Johnson · {area:2240}, {zone:1441}"] = "Bring deinen Auftrag zu „Plucky“ Johnson · {area:2240}, {zone:1441}",
	-- {item:3848} Big Bronze Knife
	["{item:3848}, 75 reputation"] = "{item:3848}, 75 Ruf",

	-- Step 42: Bring your writ to Razzeric · Mirage Raceway, Thousand Needles
	-- {npc:4706} Razzeric · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to {npc:4706} · {area:2240}, {zone:1441}"] = "Bring deinen Auftrag zu {npc:4706} · {area:2240}, {zone:1441}",
	-- {item:4380} Big Bronze Bomb
	["{item:4380}, 75 reputation"] = "{item:4380}, 75 Ruf",

	-- Step 43: Bring your writ to Goblin Pit Boss · Mirage Raceway, Thousand Needles
	-- {npc:4496} Goblin Pit Boss · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to {npc:4496} · {area:2240}, {zone:1441}"] = "Bring deinen Auftrag zu {npc:4496} · {area:2240}, {zone:1441}",
	-- {item:4254} Barbaric Gloves
	["{item:4254}, 75 reputation"] = "{item:4254}, 75 Ruf",

	-- Step 44: Bring your writ to Magus Tirth · Mirage Raceway, Thousand Needles
	-- {npc:6548} Magus Tirth · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to {npc:6548} · {area:2240}, {zone:1441}"] = "Bring deinen Auftrag zu {npc:6548} · {area:2240}, {zone:1441}",
	-- {item:6264} Greater Adept's Robe
	["{item:6264}, 75 reputation"] = "{item:6264}, 75 Ruf",

	-- Step 45: Bring your writ to Lotwil Veriatus · east of Kargath, Badlands
	-- {npc:2921} Lotwil Veriatus · {area:340} Kargath · {zone:1418} Badlands
	["Bring your writ to {npc:2921} · east of {area:340}, {zone:1418}"] = "Bring deinen Auftrag zu {npc:2921} · östlich von {area:340}, {zone:1418}",
	-- {item:6050} Frost Protection Potion
	["{item:6050}, 125 reputation"] = "{item:6050}, 125 Ruf",

	-- Step 46: Reach Friendly
	["Reach Friendly"] = "Erreiche Freundlich",
	-- {quest:98247} Shipping Label
	["After the {quest:98247}, about 14 Journeyman writs, 8 Expert or 5 Artisan."] = "Nach {quest:98247} etwa 14 Journeyman-Aufträge, 8 Expert oder 5 Artisan.",

	-- Step 47: Buy a Forged Delivery Receipt · Dianne Softstep, Three Corners, Redridge
	-- {item:262902} Forged Delivery Receipt · {npc:256742} Dianne Softstep · {area:1002} Three Corners
	["Buy a {item:262902} · {npc:256742}, {area:1002}, Redridge"] = "Kaufe {item:262902} · {npc:256742}, {area:1002}, Redridge",
	-- {item:248549} Waylaid Crate
	["15 Merchant's Favor. It turns an empty {item:248549} into 50 reputation."] = "15 Merchant's Favor. Er verwandelt eine leere {item:248549} in 50 Ruf.",

	-- Step 48: Buy a Forged Delivery Receipt · Kurvelk Shadowhoof, outside the Crossroads, The Barrens
	-- {item:262902} Forged Delivery Receipt · {npc:256672} Kurvelk Shadowhoof · {zone:1413} The Barrens
	["Buy a {item:262902} · {npc:256672}, outside the Crossroads, {zone:1413}"] = "Kaufe {item:262902} · {npc:256672}, vor dem Crossroads, {zone:1413}",

	-- Step 49: Buy a Waylaid Crate: Apprentice Textiles
	-- {item:248549} Waylaid Crate
	["The receipt works on any {item:248549}, so the cheapest will do."] = "Die Quittung wirkt auf jede {item:248549}, also genügt die billigste.",

	-- Step 50: Use the receipt on the crate
	["Use the receipt on the crate"] = "Benutze die Quittung auf die Kiste",
	-- {item:262917} Notarized Shipping Container
	["It makes a {item:262917}."] = "Es entsteht {item:262917}.",

	-- Step 51: Hand in the Notarized Shipping Container · Marcy Baker, Three Corners, Redridge
	-- {item:262917} Notarized Shipping Container · {npc:256390} Marcy Baker · {area:1002} Three Corners
	["Hand in the {item:262917} · {npc:256390}, {area:1002}, Redridge"] = "Gib {item:262917} ab · {npc:256390}, {area:1002}, Redridge",
	-- was: ["{quest:93862}: 50 reputation"] = "{quest:93862}: 50 Ruf"
	["50 reputation."] = "50 Ruf.",

	-- Step 52: Hand in the Notarized Shipping Container · Dokimi, outside the Crossroads, The Barrens
	-- {item:262917} Notarized Shipping Container · {npc:256386} Dokimi · {zone:1413} The Barrens
	["Hand in the {item:262917} · {npc:256386}, outside the Crossroads, {zone:1413}"] = "Gib {item:262917} ab · {npc:256386}, vor dem Crossroads, {zone:1413}",

	-- Step 89: Bring your writ to Lotwil Veriatus · east of Kargath, Badlands
	["No quest mark: right-click them. The one Expert customer in the data."] = "Kein Questzeichen: Klick sie mit rechts an. Der einzige Expert-Kunde in den Daten.",

	-- Step 90: Reach Honored
	["Reach Honored"] = "Erreiche Wohlwollend",
	-- {item:262896} Forger's Quill
	["Writs and crate returns, as before; Honored opens the {item:262896} and the last recipes."] = "Aufträge und Kistenrückgaben wie zuvor; Wohlwollend schaltet {item:262896} und die letzten Rezepte frei.",

	-- Step 91: Reach Revered
	["Reach Revered"] = "Erreiche Respektvoll",
	["Writs and crate returns, as before."] = "Aufträge und Kistenrückgaben wie zuvor.",

	-- Step 92: Buy the Packmule Treat · Tamelyn Aldridge, Three Corners, Redridge
	-- {item:284664} Packmule Treat · {npc:256389} Tamelyn Aldridge · {area:1002} Three Corners
	["Buy the {item:284664} · {npc:256389}, {area:1002}, Redridge"] = "Kaufe {item:284664} · {npc:256389}, {area:1002}, Redridge",
	["1,500 Merchant's Favor: the Minimule pet."] = "1.500 Merchant's Favor: das Minimule-Haustier.",

	-- Step 93: Buy the Packmule Treat · Gishah, outside the Crossroads, The Barrens
	-- {item:284664} Packmule Treat · {npc:256384} Gishah · {zone:1413} The Barrens
	["Buy the {item:284664} · {npc:256384}, outside the Crossroads, {zone:1413}"] = "Kaufe {item:284664} · {npc:256384}, vor dem Crossroads, {zone:1413}",

	-- Step 94: Reach Exalted
	["Reach Exalted"] = "Erreiche Ehrfürchtig",
	["21,000 more: about 280 Journeyman writs or 420 crate returns."] = "21.000 mehr: etwa 280 Journeyman-Aufträge oder 420 Kistenrückgaben.",

	-- Step 95: Buy your camp's tabard · Tamelyn Aldridge, Three Corners, Redridge
	-- {npc:256389} Tamelyn Aldridge · {area:1002} Three Corners
	["Buy your camp's tabard · {npc:256389}, {area:1002}, Redridge"] = "Kauf den Wappenrock deines Lagers · {npc:256389}, {area:1002}, Redridge",
	-- {npc:10636} Pack Kodo
	["200 Merchant's Favor. The {npc:10636} (6,000) has its own guide under Collectibles."] = "200 Merchant's Favor. Der {npc:10636} (6.000) hat einen eigenen Guide unter Sammlungen.",

	-- Step 96: Buy your camp's tabard · Gishah, outside the Crossroads, The Barrens
	-- {npc:256384} Gishah · {zone:1413} The Barrens
	["Buy your camp's tabard · {npc:256384}, outside the Crossroads, {zone:1413}"] = "Kauf den Wappenrock deines Lagers · {npc:256384}, vor dem Crossroads, {zone:1413}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {item:7371} for the writ"] = "Ein {item:7371} für den Auftrag",
	-- ["A {item:7371} for the writ again"] = "Ein {item:7371} für den Auftrag erneut",
	-- ["After the {quest:98247}, Friendly is 1000 more: 14 Journeyman writs, 8 Expert or 5 Artisan. Expert and Artisan customers are mostly not in Polestar's data yet: follow the mark the quest puts on your map. Journeyman envelopes drop from mobs of about level 11 to 31; Expert and Artisan ones from higher mobs."] = "Nach dem {quest:98247} sind es bis Freundlich noch 1000: 14 Journeyman-Aufträge, 8 Expert oder 5 Artisan. Die Expert- und Artisan-Kunden fehlen meist noch in Polestars Daten: Folge der Markierung, die die Quest auf deiner Karte setzt. Journeyman-Umschläge fallen von Mobs etwa der Stufen 11 bis 31; Expert- und Artisan-Umschläge von höheren Mobs.",
	-- ["All five stand at the {area:2240} on the {area:439}, south-east of {area:484}: {npc:4720}, the chicken \"Plucky\" Johnson, {npc:4706}, the {npc:4496} and {npc:6548}. Customers show no quest mark: right-click them anyway."] = "Alle fünf stehen an der {area:2240} auf den {area:439}, südöstlich von {area:484}: {npc:4720}, das Huhn „Plucky“ Johnson, {npc:4706}, der {npc:4496} und {npc:6548}. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["All four stand around {area:431}: {npc:257315} about 850 yards south-west of it, {npc:257322} to the south, the {npc:257316} about 350 yards south-east and {npc:257317} about 650 yards north-east. Customers show no quest mark: right-click them anyway."] = "Alle vier stehen rund um {area:431}: {npc:257315} etwa 850 Meter südwestlich davon, {npc:257322} im Süden, der {npc:257316} etwa 350 Meter südöstlich und {npc:257317} etwa 650 Meter nordöstlich. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["Craftsman's Writs are the camp's reputation: 75 for a Journeyman writ, 125 for an Expert, 200 for an Artisan. Each asks for one crafted item, the one its title names. Make it or buy it on the Auction House; you need not know the profession. Each writ can be done once a day, and any number of different ones. Take the quest only of writs whose item you have or will buy on the way (right-click the writ), keep the writ in your bags, then tick this: the next steps lead to each customer you hold a writ for."] = "Craftsman's Writs sind der Ruf des Lagers: 75 für einen Journeyman-Auftrag, 125 für einen Expert, 200 für einen Artisan. Jeder verlangt einen gefertigten Gegenstand, den sein Titel nennt. Stell ihn selbst her oder kauf ihn im Auktionshaus; du musst den Beruf nicht beherrschen. Jeder Auftrag kann einmal am Tag erledigt werden, und beliebig viele verschiedene. Nimm nur die Quests der Aufträge an, deren Gegenstand du hast oder unterwegs kaufst (Rechtsklick auf den Auftrag), behalte den Auftrag in deinen Taschen und hake dann dies ab: Die nächsten Schritte führen dich zu jedem Kunden, für den du einen Auftrag hast.",
	-- ["Dokimi"] = "Dokimi",
	-- ["Draught of Water Breathing, 75 reputation"] = "Draught of Water Breathing, 75 Ruf",
	-- ["Elixir of Ogre Strength, 75 reputation"] = "Elixir of Ogre Strength, 75 Ruf",
	-- ["Exalted"] = "Ehrfürchtig",
	-- ["Exalted opens the camp's tabard (200 Favor) at {npc:256389} or {npc:256384}, and the {item:262766} (6,000 Favor; the mount needs level 60 and Journeyman mount training) at {npc:256736} in {area:1002} or Okamache at the Crossroads camp. The {npc:10636} guide under Collectibles leads you there."] = "Ehrfürchtig schaltet bei {npc:256389} oder {npc:256384} den Wappenrock des Lagers (200 Favor) frei und das {item:262766} (6.000 Favor; das Reittier braucht Stufe 60 und die Reitausbildung Geselle) bei {npc:256736} in {area:1002} oder Okamache im Lager am Crossroads. Der Guide zum {npc:10636} unter Sammlungen führt dich dorthin.",
	-- ["Friendly opens the first gated recipes at the camp's profession vendors ({skill:197} 25, {skill:165} 17, {skill:333} 13, {skill:164} 10, {skill:202} 10, {skill:171} 5, {skill:185} 2) and the Uncertified Scribe: {npc:256742} at {area:1002}, {npc:256672} at the south end of the Crossroads camp. The scribe's {item:262902} (15 Merchant's Favor) turns an empty {item:248549} into a {item:262917}; hand it to {npc:256390} or {npc:256386} for 50 reputation ({quest:93862}). Any crate works, so buy the cheapest one the Auction House has. Honored is 6000 more: 80 Journeyman writs, 48 Expert, 30 Artisan, or 120 crate returns (1,800 Favor and 120 crates). Mix both: every writ you can fill, returns with spare Favor. The Legacy perk Diplomat adds up to 10% to every gain."] = "Freundlich schaltet bei den Berufshändlern des Lagers die ersten gesperrten Rezepte frei ({skill:197} 25, {skill:165} 17, {skill:333} 13, {skill:164} 10, {skill:202} 10, {skill:171} 5, {skill:185} 2) sowie die Uncertified Scribe: {npc:256742} bei {area:1002}, {npc:256672} am Südende des Lagers am Crossroads. Die {item:262902} der Schreiberin (15 Merchant's Favor) macht aus einer leeren {item:248549} einen {item:262917}; gib ihn bei {npc:256390} oder {npc:256386} für 50 Ruf ab ({quest:93862}). Jede Kiste geht, kauf also die billigste, die das Auktionshaus hat. Wohlwollend ist weitere 6000 entfernt: 80 Journeyman-Aufträge, 48 Expert, 30 Artisan oder 120 Kistenrückgaben (1.800 Favor und 120 Kisten). Mische beides: jeden Auftrag, den du erfüllen kannst, Rückgaben mit überschüssigem Favor. Der Vermächtnis-Vorteil „Diplomat“ gibt bis zu 10 % auf jeden Zugewinn.",
	-- ["Friendly to Honored"] = "Freundlich bis Wohlwollend",
	-- ["From level 10, mobs anywhere drop Waylaid Crates and sealed writs (Journeyman's, Expert's and Artisan's). Fill a crate with one of the bundles it lists (right-click it), or open a sealed writ: by beta reports, the first time you do either you also get a {quest:98247}. Right-click the label to start its quest. Crates and writs can be traded, so the Auction House sells them too."] = "Ab Stufe 10 lassen Mobs überall Waylaid Crates und versiegelte Aufträge (Journeyman's, Expert's und Artisan's) fallen. Fülle eine Kiste mit einem der aufgelisteten Bündel (Rechtsklick) oder öffne einen versiegelten Auftrag: Laut Beta-Berichten erhältst du beim ersten Mal, wenn du eines von beidem tust, auch ein {quest:98247}. Rechtsklick auf das Etikett startet seine Quest. Kisten und Aufträge sind handelbar, das Auktionshaus verkauft sie also auch.",
	-- ["Gather your writs"] = "Sammle deine Aufträge",
	-- ["Gather your writs again"] = "Sammle deine Aufträge erneut",
	-- ["Honored opens the rest of the gated recipes ({skill:165} 28, {skill:164} 21, {skill:333} 16, {skill:171} 15, {skill:202} 9, {skill:197} 6, {skill:185} 1), the {item:270887} (1,200 Favor from {npc:256389} or {npc:256384}: it starts the quest for a Tradeskill Sign toy) and the scribe's {item:262896} (15 Favor), which swaps a writ you cannot fill for a random one of the same rank. Revered is 12000 more: 160 Journeyman writs, 96 Expert, 60 Artisan, or 240 crate returns (3,600 Favor). Forever's quest data sets no standing limit on Journeyman writs: their customers are the ones in the zone steps above."] = "Wohlwollend schaltet den Rest der gesperrten Rezepte frei ({skill:165} 28, {skill:164} 21, {skill:333} 16, {skill:171} 15, {skill:202} 9, {skill:197} 6, {skill:185} 1), die {item:270887} (1.200 Favor bei {npc:256389} oder {npc:256384}: Sie startet die Quest für ein Tradeskill-Sign-Spielzeug) und die {item:262896} der Schreiberin (15 Favor), die einen Auftrag, den du nicht erfüllen kannst, gegen einen zufälligen desselben Rangs tauscht. Respektvoll ist weitere 12000 entfernt: 160 Journeyman-Aufträge, 96 Expert, 60 Artisan oder 240 Kistenrückgaben (3.600 Favor). Forevers Questdaten setzen keine Rufgrenze für Journeyman-Aufträge: Ihre Kunden sind die in den Gebietsschritten oben.",
	-- ["Honored to Revered"] = "Von Wohlwollend bis Respektvoll",
	-- ["Keep filling Waylaid Crates for Dokimi until Exalted."] = "Füll weiter Abgefangene Kisten für Dokimi, bis du Ehrfürchtig bist.",
	-- ["Keep filling Waylaid Crates for Dokimi."] = "Füll weiter Abgefangene Kisten für Dokimi.",
	-- ["Keep filling Waylaid Crates for {npc:214101} until Exalted."] = "Füll weiter Abgefangene Kisten für {npc:214101}, bis du Ehrfürchtig bist.",
	-- ["Keep filling Waylaid Crates for {npc:214101}."] = "Füll weiter Abgefangene Kisten für {npc:214101}.",
	-- ["Leatherworkers make the {item:7371}; the bow and gun vendors of {zone:1453}, {zone:1455} and the {zone:1458} sell it. Otherwise buy one at the Auction House."] = "Lederer stellen den {item:7371} her; die Bogen- und Schusswaffenhändler in {zone:1453}, {zone:1455} und der {zone:1458} verkaufen ihn. Sonst kauf einen im Auktionshaus.",
	-- ["Lesser Troll's Blood Elixir, 75 reputation"] = "Lesser Troll's Blood Elixir, 75 Ruf",
	-- ["Merchant's Favor Reputation"] = "Ruf: Händlergunst",
	-- ["Neutral to Friendly"] = "Neutral bis Freundlich",
	-- ["Revered opens the {item:284664}, the Minimule pet (1,500 Favor from {npc:256389} or {npc:256384}). Exalted is 21000 more: 280 Journeyman writs, 168 Expert, 105 Artisan, or 420 crate returns (6,300 Favor). Keep 6,000 Favor for the {npc:10636} if you want it."] = "Respektvoll schaltet das {item:284664} frei, das Minimule-Haustier (1.500 Favor bei {npc:256389} oder {npc:256384}). Ehrfürchtig ist weitere 21000 entfernt: 280 Journeyman-Aufträge, 168 Expert, 105 Artisan oder 420 Kistenrückgaben (6.300 Favor). Behalte 6.000 Favor für das {npc:10636}, wenn du es willst.",
	-- ["Revered to Exalted"] = "Von Respektvoll bis Ehrfürchtig",
	-- ["Take the quests of the writs you can fill"] = "Nimm die Quests der Aufträge an, die du erfüllen kannst",
	-- ["The {faction:2586} camp is at {area:1002}, where the roads from {zone:1429}, {zone:1431} and {area:69} meet in western Redridge. The label pays 2000 reputation once (and, by beta reports, 50 Merchant's Favor): two thirds of the way to Friendly. Filled crates go to {npc:256390} too, but they pay only Merchant's Favor and silver, never reputation."] = "Das Lager der {faction:2586} ist bei {area:1002}, wo sich die Straßen aus {zone:1429}, {zone:1431} und {area:69} im westlichen Redridge treffen. Das Etikett bringt einmalig 2000 Ruf (und laut Beta-Berichten 50 Merchant's Favor): zwei Drittel des Weges bis Freundlich. Gefüllte Kisten gehen ebenfalls an {npc:256390}, bringen aber nur Merchant's Favor und Silber, nie Ruf.",
	-- ["The {faction:2586} is the Alliance's tradeskill faction in Forever. Its camp is at {area:1002} in western {zone:1433}. From level 10 mobs drop Waylaid Crates: fill each with the goods its label asks for and hand the {object:1561} to {npc:214101} at the camp for reputation and Merchant's Favor. Forever's Legacy Diplomat perk increases reputation gains."] = "Die {faction:2586} ist in Forever die Berufsfraktion der Allianz. Ihr Lager ist bei {area:1002} im westlichen {zone:1433}. Ab Stufe 10 lassen Gegner Abgefangene Kisten fallen: Füll jede mit den Waren, die ihr Etikett verlangt, und gib die {object:1561} bei {npc:214101} im Lager ab für Ruf und Merchant's Favor. Forevers Vermächtnis-Vorteil „Diplomat“ erhöht den Rufgewinn.",
	-- ["The {faction:2587} camp stands just outside the west gate of the Crossroads. The label pays 2000 reputation once (and, by beta reports, 50 Merchant's Favor): two thirds of the way to Friendly. Filled crates go to {npc:256386} too, but they pay only Merchant's Favor and silver, never reputation."] = "Das Lager der {faction:2587} steht gleich vor dem Westtor des Crossroads. Das Etikett bringt einmalig 2000 Ruf (und laut Beta-Berichten 50 Merchant's Favor): zwei Drittel des Weges bis Freundlich. Gefüllte Kisten gehen ebenfalls an {npc:256386}, bringen aber nur Merchant's Favor und Silber, nie Ruf.",
	-- ["Your first {item:248549} or writ"] = "Deine erste {item:248549} oder Schriftrolle",
	-- ["bring it: craft it or buy it at the Auction House"] = "bring ihn mit: stell ihn her oder kauf ihn im Auktionshaus",
	-- ["bring it: engineers make it; {npc:789} in {area:69} lists it (not yet seen in her window up to level 30), or the Auction House"] = "bring ihn mit: Ingenieure stellen ihn her; {npc:789} in {area:69} führt ihn (in ihrem Fenster bis Stufe 30 noch nicht gesehen), oder das Auktionshaus",
	-- ["bring it: leatherworkers make it, or buy it at the Auction House"] = "bring ihn mit: Lederer stellen ihn her, oder kauf ihn im Auktionshaus",
	-- ["{area:1002}: the {quest:98247}"] = "{area:1002}: das {quest:98247}",
	-- ["{area:35} holds three customers: \"Sea Wolf\" MacKinley (on the inn's top floor), {npc:7853} at the zeppelin-style transporter pad and {npc:2663}. {npc:14508} stands about 800 yards south of {object:3202}, by the {area:1741}; {npc:261961} is in northern Stranglethorn. Customers show no quest mark: right-click them anyway."] = "In {area:35} gibt es drei Kunden: „Sea Wolf“ MacKinley (im obersten Stock des Gasthauses), {npc:7853} an der zeppelinartigen Transporterplattform und {npc:2663}. {npc:14508} steht etwa 800 Meter südlich von {object:3202}, bei der {area:1741}; {npc:261961} ist im nördlichen Stranglethorn. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{area:35} holds three customers: \"Sea Wolf\" MacKinley (on the inn's top floor), {npc:7853}, the goblin transporter's engineer, and {npc:2663}. {npc:14508} stands at the {area:1741}, about 800 yards south of {object:3202}; {npc:261961} is in northern Stranglethorn. Customers show no quest mark: right-click them anyway."] = "In {area:35} gibt es drei Kunden: „Sea Wolf“ MacKinley (im obersten Stock des Gasthauses), {npc:7853}, der Ingenieur des Goblin-Transporters, und {npc:2663}. {npc:14508} steht an der {area:1741}, etwa 800 Meter südlich von {object:3202}; {npc:261961} ist im nördlichen Stranglethorn. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{area:380} camp: the {quest:98248}"] = "Lager {area:380}: das {quest:98248}",
	-- ["{faction:2586} to Exalted"] = "{faction:2586} auf Ehrfürchtig",
	-- ["{faction:2586} to Friendly"] = "{faction:2586} auf Freundlich",
	-- ["{faction:2586} to Honored"] = "{faction:2586} auf Wohlwollend",
	-- ["{faction:2586} to Revered"] = "{faction:2586} auf Respektvoll",
	-- ["{faction:2587} is the Horde's tradeskill faction in Forever. Its camp is just outside the {area:380} in the {zone:1413}. From level 10 mobs drop Waylaid Crates: fill each with the goods its label asks for and hand the {object:1561} to Dokimi at the camp for reputation and Merchant's Favor. Forever's Legacy Diplomat perk increases reputation gains."] = "{faction:2587} ist in Forever die Berufsfraktion der Horde. Ihr Lager liegt gleich außerhalb von {area:380} im {zone:1413}. Ab Stufe 10 lassen Gegner Abgefangene Kisten fallen: Füll jede mit den Waren, die ihr Etikett verlangt, und gib die {object:1561} bei Dokimi im Lager ab für Ruf und Merchant's Favor. Forevers Vermächtnis-Vorteil „Diplomat“ erhöht den Rufgewinn.",
	-- ["{faction:2587} to Exalted"] = "{faction:2587} auf Ehrfürchtig",
	-- ["{faction:2587} to Friendly"] = "{faction:2587} auf Freundlich",
	-- ["{faction:2587} to Honored"] = "{faction:2587} auf Wohlwollend",
	-- ["{faction:2587} to Revered"] = "{faction:2587} auf Respektvoll",
	-- ["{item:262764}, 200 Merchant's Favor"] = "{item:262764} für 200 Merchant's Favor",
	-- ["{item:262765}, 200 Merchant's Favor"] = "{item:262765} für 200 Merchant's Favor",
	-- ["{item:262902}, 15 Merchant's Favor"] = "{item:262902} für 15 Merchant's Favor",
	-- ["{item:270887}, 1,200 Merchant's Favor"] = "{item:270887}, 1.200 Merchant's Favor",
	-- ["{item:284664}, 1,500 Merchant's Favor"] = "{item:284664}, 1.500 Merchant's Favor",
	-- ["{item:3389}, 75 reputation"] = "{item:3389}, 75 Ruf",
	-- ["{npc:257281} and {npc:257282} are close together in the south-west of the mountains; Syndicate thugs roam around {npc:257282}. {npc:6176} stands on the eastern edge, above {area:272}. Customers show no quest mark: right-click them anyway."] = "{npc:257281} und {npc:257282} stehen dicht beieinander im Südwesten des Gebirges; Schläger der Syndicate streifen um {npc:257282} herum. {npc:6176} steht am Ostrand, oberhalb von {area:272}. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{npc:257296} is about 250 yards south of {area:320}, {npc:257304} about 700 yards north-west of it. Customers show no quest mark: right-click them anyway."] = "{npc:257296} ist etwa 250 Meter südlich von {area:320}, {npc:257304} etwa 700 Meter nordwestlich davon. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{npc:261932} and {npc:3536} are in the east of the foothills; the {npc:261928} hangs in a spider cocoon about 500 yards south-east of {area:271}. Customers show no quest mark: right-click them anyway."] = "{npc:261932} und {npc:3536} sind im Osten des Vorgebirges; der {npc:261928} hängt in einem Spinnenkokon etwa 500 Meter südöstlich von {area:271}. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{npc:2921} works about 550 yards east of {area:340}. He is the only Expert customer Polestar's data knows."] = "{npc:2921} arbeitet etwa 550 Meter östlich von {area:340}. Er ist der einzige Expert-Kunde, den Polestars Daten kennen.",
	-- ["{npc:3134} stands about 450 yards north of {area:42}, by the road. Customers show no quest mark: right-click them anyway."] = "{npc:3134} steht etwa 450 Meter nördlich von {area:42}, an der Straße. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{npc:3134} stands about 450 yards north of {area:42}. Customers show no quest mark: right-click them anyway."] = "{npc:3134} steht etwa 450 Meter nördlich von {area:42}. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{npc:4201} has a small hut about 550 yards east of {area:460}. Four Journeyman writs go to him. Customers show no quest mark: right-click them anyway."] = "{npc:4201} hat eine kleine Hütte etwa 550 Meter östlich von {area:460}. Vier Journeyman-Aufträge gehen an ihn. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{npc:8305} stands about 600 yards south of {area:205}. Five Journeyman writs go to him: the most of any customer. Customers show no quest mark: right-click them anyway."] = "{npc:8305} steht etwa 600 Meter südlich von {area:205}. Fünf Journeyman-Aufträge gehen an ihn: die meisten aller Kunden. Kunden zeigen kein Questzeichen: Klick sie trotzdem mit rechts an.",
	-- ["{quest:93862}: 50 reputation"] = "{quest:93862}: 50 Ruf",
	-- ["{zone:1416} writ customers"] = "Auftragskunden in {zone:1416}",
	-- ["{zone:1416} writ customers again"] = "Auftragskunden in {zone:1416} erneut",
	-- ["{zone:1417} writ customers"] = "Auftragskunden in {zone:1417}",
	-- ["{zone:1417} writ customers again"] = "Auftragskunden in {zone:1417} erneut",
	-- ["{zone:1418} writ customer"] = "Auftragskunde in {zone:1418}",
	-- ["{zone:1424} writ customers"] = "Auftragskunden in {zone:1424}",
	-- ["{zone:1424} writ customers again"] = "Auftragskunden in {zone:1424} erneut",
	-- ["{zone:1431} writ customers"] = "Auftragskunden in {zone:1431}",
	-- ["{zone:1431} writ customers again"] = "Auftragskunden in {zone:1431} erneut",
	-- ["{zone:1434} writ customers"] = "Auftragskunden in {zone:1434}",
	-- ["{zone:1434} writ customers again"] = "Auftragskunden in {zone:1434} erneut",
	-- ["{zone:1437} writ customers"] = "Auftragskunden in {zone:1437}",
	-- ["{zone:1437} writ customers again"] = "Auftragskunden in {zone:1437} erneut",
	-- ["{zone:1440} writ customers"] = "Auftragskunden in {zone:1440}",
	-- ["{zone:1440} writ customers again"] = "Auftragskunden in {zone:1440} erneut",
	-- ["{zone:1441} writ customers"] = "Auftragskunden in {zone:1441}",
	-- ["{zone:1441} writ customers again"] = "Auftragskunden in {zone:1441} erneut",
	-- ["{zone:1442} writ customers"] = "Auftragskunden in {zone:1442}",
	-- ["{zone:1442} writ customers again"] = "Auftragskunden in {zone:1442} erneut",
}
