-- Turkish (trTR): the guide forever/reputation/merchants-favor (forever/reputation/merchants-favor.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Supply Factions Reputation"] = "Tedarik fraksiyonları itibarı",
	-- {npc:10636} Pack Kodo
	["Forever's trade camps: their best recipes, the Minimule and the {npc:10636} need standing, not only Merchant's Favor."] = "Forever'ın ticaret kampları: en iyi tarifleri, Minimule ve {npc:10636} yalnızca Merchant's Favor değil, itibar seviyesi de ister.",
	["Profession recipes at Friendly and Honored"] = "Friendly ve Honored'da meslek tarifleri",

	-- Step 1: Reach level 10
	["Reach level 10"] = "10. seviyeye ulaş",
	-- plural, as words: Waylaid Crates = {item:248549} Waylaid Crate
	["Waylaid Crates and writs open from level 10."] = "Waylaid Crate'ler ve sipariş belgeleri 10. seviyeden itibaren açılır.",

	-- Step 2: Buy a Waylaid Crate: Apprentice Textiles
	-- {item:248684} Waylaid Crate: Apprentice Textiles
	["Buy a {item:248684}"] = "Bir {item:248684} satın al",
	["Mobs drop crates from level 10 too; every crate fills the same way."] = "Yaratıklar da 10. seviyeden itibaren sandık düşürür; her sandık aynı şekilde doldurulur.",

	-- Step 3: Get 40 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 40 {item:2589}"] = "40 {item:2589} edin",
	-- {item:2318} Light Leather
	["Humanoids drop it, or the Auction House. 20 {item:2318} fills this crate too."] = "İnsansı yaratıklar düşürür; Auction House'ta da bulunur. 20 {item:2318} da bu sandığı doldurur.",

	-- Step 4: Fill the Waylaid Crate
	-- {item:248549} Waylaid Crate
	["Fill the {item:248549}"] = "{item:248549} sandığını doldur",
	-- {item:248765} Sealed Apprentice Crate
	["Right-clicking the crate turns it into a {item:248765}."] = "Sandığa sağ tıklayınca {item:248765} olur.",

	-- Step 5: Start the Shipping Label quest · the label in your bags
	-- {quest:98247} Shipping Label
	["Start the {quest:98247} quest · the label in your bags"] = "{quest:98247} görevini başlat · çantandaki etiket",
	-- {quest:98247} Shipping Label
	["The first crate or writ comes with a {quest:98247}."] = "İlk sandık ya da sipariş belgesiyle birlikte bir {quest:98247} gelir.",

	-- Step 6: Hand in the Shipping Label · Marcy Baker, Three Corners, Redridge
	-- {quest:98247} Shipping Label · {npc:256390} Marcy Baker · {area:1002} Three Corners
	["Hand in the {quest:98247} · {npc:256390}, {area:1002}, Redridge"] = "{quest:98247} görevini teslim et · {npc:256390}, {area:1002}, Redridge",
	["It pays 2,000 reputation, two thirds of the way to Friendly."] = "2.000 itibar verir; Friendly'ye giden yolun üçte ikisi.",

	-- Step 7: Hand in the Shipping Label · Dokimi, outside the Crossroads, The Barrens
	-- {quest:98248} Shipping Label · {npc:256386} Dokimi · {zone:1413} The Barrens
	["Hand in the {quest:98248} · {npc:256386}, outside the Crossroads, {zone:1413}"] = "{quest:98248} görevini teslim et · {npc:256386}, Crossroads'un dışı, {zone:1413}",

	-- Step 8: Hand in the Sealed Apprentice Crate · Marcy Baker, Three Corners, Redridge
	-- {item:248765} Sealed Apprentice Crate · {npc:256390} Marcy Baker · {area:1002} Three Corners
	["Hand in the {item:248765} · {npc:256390}, {area:1002}, Redridge"] = "{item:248765} sandığını teslim et · {npc:256390}, {area:1002}, Redridge",
	["Merchant's Favor and silver; crates give no reputation."] = "Merchant's Favor ve gümüş verir; sandıklar itibar vermez.",

	-- Step 9: Hand in the Sealed Apprentice Crate · Dokimi, outside the Crossroads, The Barrens
	-- {item:248765} Sealed Apprentice Crate · {npc:256386} Dokimi · {zone:1413} The Barrens
	["Hand in the {item:248765} · {npc:256386}, outside the Crossroads, {zone:1413}"] = "{item:248765} sandığını teslim et · {npc:256386}, Crossroads'un dışı, {zone:1413}",

	-- Step 10: Get a Sealed Journeyman's Writ
	-- {item:262888} Sealed Journeyman's Writ
	["Get a {item:262888}"] = "Bir {item:262888} edin",
	["Mobs of about level 11 to 31 drop them; the Auction House sells writs too."] = "Yaklaşık 11 ile 31. seviye arası yaratıklar düşürür; Auction House'ta da sipariş belgesi satılır.",

	-- Step 11: Open the Sealed Journeyman's Writ
	-- {item:262888} Sealed Journeyman's Writ
	["Open the {item:262888}"] = "{item:262888}'ı aç",
	["Inside is one Craftsman's Writ for a crafted item."] = "İçinden üretilecek bir eşya için bir Craftsman's Writ çıkar.",

	-- Step 12: Start the quest on your Craftsman's Writ
	["Start the quest on your Craftsman's Writ"] = "Craftsman's Writ'indeki görevi başlat",
	["Each writ once a day; as many different writs a day as you like."] = "Her belge günde bir kez; günde istediğin kadar farklı belge yapabilirsin.",
	["Right-click the Craftsman's Writ in your bags"] = "Çantandaki Craftsman's Writ'e sağ tıkla",

	-- Step 13: Bring your writ to Kzixx · north of Darkshire, Duskwood
	-- {npc:3134} Kzixx · {area:42} Darkshire · {zone:1431} Duskwood
	["Bring your writ to {npc:3134} · north of {area:42}, {zone:1431}"] = "Sipariş belgeni götür: {npc:3134} · {area:42} kasabasının kuzeyi, {zone:1431}",
	["No quest mark: right-click them."] = "Görev işareti yok: onlara sağ tıkla.",
	-- {item:6048} Shadow Protection Potion
	["{item:6048}, 75 reputation"] = "{item:6048}, 75 itibar",
	-- {item:4381} Minor Recombobulator
	["{item:4381}, 75 reputation"] = "{item:4381}, 75 itibar",
	-- {item:2317} Dark Leather Tunic
	["{item:2317}, 75 reputation"] = "{item:2317}, 75 itibar",
	-- {item:4245} Small Silk Pack
	["{item:4245}, 75 reputation"] = "{item:4245}, 75 itibar",

	-- Step 14: Bring your writ to "Sea Wolf" MacKinley · Booty Bay inn, top floor
	-- {area:35} Booty Bay
	["Bring your writ to \"Sea Wolf\" MacKinley · {area:35} inn, top floor"] = "Sipariş belgeni götür: \"Sea Wolf\" MacKinley · {area:35} hanı, en üst kat",
	["No quest mark: right-click them. MacKinley is on the top floor of the inn."] = "Görev işareti yok: onlara sağ tıkla. MacKinley hanın en üst katında.",
	-- {item:3485} Green Iron Gauntlets
	["{item:3485}, 75 reputation"] = "{item:3485}, 75 itibar",

	-- Step 15: Bring your writ to Scooty · Booty Bay's goblin transporter
	-- {npc:7853} Scooty · {area:35} Booty Bay
	["Bring your writ to {npc:7853} · {area:35}'s goblin transporter"] = "Sipariş belgeni götür: {npc:7853} · {area:35} limanındaki goblin ışınlayıcısı",
	-- {item:7506} Gnomish Universal Remote
	["{item:7506}, 75 reputation"] = "{item:7506}, 75 itibar",

	-- Step 16: Bring your writ to Narkk · Booty Bay
	-- {npc:2663} Narkk · {area:35} Booty Bay
	["Bring your writ to {npc:2663} · {area:35}"] = "Sipariş belgeni götür: {npc:2663} · {area:35}",
	-- {item:4252} Dark Leather Shoulders
	["{item:4252}, 75 reputation"] = "{item:4252}, 75 itibar",

	-- Step 17: Bring your writ to Short John Mithril · Gurubashi Arena, Stranglethorn Vale
	-- {npc:14508} Short John Mithril · {area:1741} Gurubashi Arena · {zone:1434} Stranglethorn Vale
	["Bring your writ to {npc:14508} · {area:1741}, {zone:1434}"] = "Sipariş belgeni götür: {npc:14508} · {area:1741}, {zone:1434}",
	-- {item:3388} Lesser Troll's Blood Elixir
	["{item:3388}, 75 reputation"] = "{item:3388}, 75 itibar",

	-- Step 18: Bring your writ to Hekshi · northern Stranglethorn Vale
	-- {npc:261961} Hekshi · {zone:1434} Stranglethorn Vale
	["Bring your writ to {npc:261961} · northern {zone:1434}"] = "Sipariş belgeni götür: {npc:261961} · {zone:1434} bölgesinin kuzeyi",
	-- {item:10048} Colorful Kilt
	["{item:10048}, 75 reputation"] = "{item:10048}, 75 itibar",

	-- Step 19: Bring your writ to Kixxle · south of Dun Modr, Wetlands
	-- {npc:8305} Kixxle · {area:205} Dun Modr · {zone:1437} Wetlands
	["Bring your writ to {npc:8305} · south of {area:205}, {zone:1437}"] = "Sipariş belgeni götür: {npc:8305} · {area:205} harabelerinin güneyi, {zone:1437}",
	-- {item:5996} Draught of Water Breathing
	["{item:5996}, 75 reputation"] = "{item:5996}, 75 itibar",
	-- {item:3484} Green Iron Boots
	["{item:3484}, 75 reputation"] = "{item:3484}, 75 itibar",
	-- {item:8069} Crafted Solid Shot
	["{item:8069}, 75 reputation"] = "{item:8069}, 75 itibar",
	-- {item:7284} Red Whelp Gloves
	["{item:7284}, 75 reputation"] = "{item:7284}, 75 itibar",
	-- {item:4321} Spider Silk Slippers
	["{item:4321}, 75 reputation"] = "{item:4321}, 75 itibar",

	-- Step 20: Bring your writ to Muggol Breezebeard · south of Refuge Pointe, Arathi Highlands
	-- {npc:257296} Muggol Breezebeard · {area:320} Refuge Pointe · {zone:1417} Arathi Highlands
	["Bring your writ to {npc:257296} · south of {area:320}, {zone:1417}"] = "Sipariş belgeni götür: {npc:257296} · {area:320} karakolunun güneyi, {zone:1417}",
	-- {item:3383} Elixir of Wisdom
	["{item:3383}, 75 reputation"] = "{item:3383}, 75 itibar",
	-- {item:11128} Golden Rod
	["{item:11128}, 75 reputation"] = "{item:11128}, 75 itibar",

	-- Step 21: Get the Explosive Sheep for your writ
	-- {item:4384} Explosive Sheep
	["Get the {item:4384} for your writ"] = "Sipariş belgen için {item:4384} edin",
	["Any player's craft counts, so the Auction House works; you need not know the profession."] = "Herhangi bir oyuncunun ürettiği de sayılır, yani Auction House işini görür; mesleği bilmen gerekmez.",

	-- Step 22: Bring your writ to Alyce · north-west of Refuge Pointe, Arathi Highlands
	-- {npc:257304} Alyce · {area:320} Refuge Pointe · {zone:1417} Arathi Highlands
	["Bring your writ to {npc:257304} · north-west of {area:320}, {zone:1417}"] = "Sipariş belgeni götür: {npc:257304} · {area:320} karakolunun kuzeybatısı, {zone:1417}",
	-- {item:4384} Explosive Sheep
	["{item:4384}, 75 reputation"] = "{item:4384}, 75 itibar",
	-- {item:5958} Fine Leather Pants
	["{item:5958}, 75 reputation"] = "{item:5958}, 75 itibar",
	-- {item:6263} Blue Overalls
	["{item:6263}, 75 reputation"] = "{item:6263}, 75 itibar",

	-- Step 23: Get the Practice Lock for your writ
	-- {item:6712} Practice Lock
	["Get the {item:6712} for your writ"] = "Sipariş belgen için {item:6712} edin",

	-- Step 24: Bring your writ to Gorgrash · eastern Hillsbrad Foothills
	-- {npc:261932} Gorgrash · {zone:1424} Hillsbrad Foothills
	["Bring your writ to {npc:261932} · eastern {zone:1424}"] = "Sipariş belgeni götür: {npc:261932} · {zone:1424} bölgesinin doğusu",
	-- {item:3491} Heavy Bronze Mace
	["{item:3491}, 75 reputation"] = "{item:3491}, 75 itibar",
	-- {item:6712} Practice Lock
	["{item:6712}, 75 reputation"] = "{item:6712}, 75 itibar",

	-- Step 25: Bring your writ to Kris Legace · eastern Hillsbrad Foothills
	-- {npc:3536} Kris Legace · {zone:1424} Hillsbrad Foothills
	["Bring your writ to {npc:3536} · eastern {zone:1424}"] = "Sipariş belgeni götür: {npc:3536} · {zone:1424} bölgesinin doğusu",
	-- {item:7358} Pilferer's Gloves
	["{item:7358}, 75 reputation"] = "{item:7358}, 75 itibar",

	-- Step 26: Bring your writ to Webbed Mudsnout Gnoll · a spider cocoon south-east of Southshore
	-- {npc:261928} Webbed Mudsnout Gnoll · {area:271} Southshore
	["Bring your writ to {npc:261928} · a spider cocoon south-east of {area:271}"] = "Sipariş belgeni götür: {npc:261928} · {area:271} kasabasının güneydoğusundaki bir örümcek kozası",
	-- {item:5634} Free Action Potion
	["{item:5634}, 75 reputation"] = "{item:5634}, 75 itibar",

	-- Step 27: Get the Heavy Leather Ball for your writ
	-- {item:18662} Heavy Leather Ball
	["Get the {item:18662} for your writ"] = "Sipariş belgen için {item:18662} edin",

	-- Step 28: Bring your writ to Sos'mol · south-west Alterac Mountains
	-- {npc:257281} Sos'mol · {zone:1416} Alterac Mountains
	["Bring your writ to {npc:257281} · south-west {zone:1416}"] = "Sipariş belgeni götür: {npc:257281} · {zone:1416} bölgesinin güneybatısı",
	-- {item:3391} Elixir of Ogre Strength
	["{item:3391}, 75 reputation"] = "{item:3391}, 75 itibar",
	-- {item:18662} Heavy Leather Ball
	["{item:18662}, 75 reputation"] = "{item:18662}, 75 itibar",

	-- Step 29: Bring your writ to Alan Sneeks · south-west Alterac Mountains
	-- {npc:257282} Alan Sneeks · {zone:1416} Alterac Mountains
	["Bring your writ to {npc:257282} · south-west {zone:1416}"] = "Sipariş belgeni götür: {npc:257282} · {zone:1416} bölgesinin güneybatısı",
	["No quest mark: right-click them. Syndicate thugs roam around him."] = "Görev işareti yok: onlara sağ tıkla. Etrafında Syndicate haydutları dolaşır.",
	-- {item:5540} Pearl-handled Dagger
	["{item:5540}, 75 reputation"] = "{item:5540}, 75 itibar",
	-- {item:5507} Ornate Spyglass
	["{item:5507}, 75 reputation"] = "{item:5507}, 75 itibar",
	-- {item:5766} Lesser Wizard's Robe
	["{item:5766}, 75 reputation"] = "{item:5766}, 75 itibar",

	-- Step 30: Bring your writ to Bath'rah the Windwatcher · above Tarren Mill, Alterac Mountains
	-- {npc:6176} Bath'rah the Windwatcher · {area:272} Tarren Mill · {zone:1416} Alterac Mountains
	["Bring your writ to {npc:6176} · above {area:272}, {zone:1416}"] = "Sipariş belgeni götür: {npc:6176} · {area:272} kasabasının yukarısı, {zone:1416}",
	-- {item:4317} Phoenix Pants
	["{item:4317}, 75 reputation"] = "{item:4317}, 75 itibar",

	-- Step 31: Get the Lesser Mana Potion for your writ
	-- {item:3385} Lesser Mana Potion
	["Get the {item:3385} for your writ"] = "Sipariş belgen için {item:3385} edin",

	-- Step 32: Bring your writ to Ash'alari · south-west of Splintertree Post, Ashenvale
	-- {npc:257315} Ash'alari · {area:431} Splintertree Post · {zone:1440} Ashenvale
	["Bring your writ to {npc:257315} · south-west of {area:431}, {zone:1440}"] = "Sipariş belgeni götür: {npc:257315} · {area:431} karakolunun güneybatısı, {zone:1440}",
	-- {item:3385} Lesser Mana Potion
	["{item:3385}, 75 reputation"] = "{item:3385}, 75 itibar",

	-- Step 33: Bring your writ to Murache · south of Splintertree Post, Ashenvale
	-- {npc:257322} Murache · {area:431} Splintertree Post · {zone:1440} Ashenvale
	["Bring your writ to {npc:257322} · south of {area:431}, {zone:1440}"] = "Sipariş belgeni götür: {npc:257322} · {area:431} karakolunun güneyi, {zone:1440}",
	-- {item:7349} Herbalist's Gloves
	["{item:7349}, 75 reputation"] = "{item:7349}, 75 itibar",

	-- Step 34: Bring your writ to Cowardly Peon · south-east of Splintertree Post, Ashenvale
	-- {npc:257316} Cowardly Peon · {area:431} Splintertree Post · {zone:1440} Ashenvale
	["Bring your writ to {npc:257316} · south-east of {area:431}, {zone:1440}"] = "Sipariş belgeni götür: {npc:257316} · {area:431} karakolunun güneydoğusu, {zone:1440}",
	-- {item:5541} Iridescent Hammer
	["{item:5541}, 75 reputation"] = "{item:5541}, 75 itibar",
	-- {item:7048} Azure Silk Hood
	["{item:7048}, 75 reputation"] = "{item:7048}, 75 itibar",

	-- Step 35: Bring your writ to Grembly · north-east of Splintertree Post, Ashenvale
	-- {npc:257317} Grembly · {area:431} Splintertree Post · {zone:1440} Ashenvale
	["Bring your writ to {npc:257317} · north-east of {area:431}, {zone:1440}"] = "Sipariş belgeni götür: {npc:257317} · {area:431} karakolunun kuzeydoğusu, {zone:1440}",
	-- {item:4383} Moonsight Rifle
	["{item:4383}, 75 reputation"] = "{item:4383}, 75 itibar",

	-- Step 36: Buy the Heavy Quiver for your writ
	-- {item:7371} Heavy Quiver
	["Buy the {item:7371} for your writ"] = "Sipariş belgen için {item:7371} satın al",
	-- {zone:1453} Stormwind · {zone:1455} Ironforge · {zone:1458} Undercity
	["Vendors in {zone:1453}, {zone:1455} and the {zone:1458} sell it; leatherworkers make it; the Auction House has it."] = "{zone:1453}, {zone:1455} ve {zone:1458} şehirlerindeki satıcılar satar; Leatherworking yapanlar üretir; Auction House'ta da bulunur.",

	-- Step 37: Get the Heavy Quiver for your writ
	-- {item:7371} Heavy Quiver
	["Get the {item:7371} for your writ"] = "Sipariş belgen için {item:7371} edin",

	-- Step 38: Bring your writ to Ziz Fizziks · east of Sun Rock Retreat, Stonetalon Mountains
	-- {npc:4201} Ziz Fizziks · {area:460} Sun Rock Retreat · {zone:1442} Stonetalon Mountains
	["Bring your writ to {npc:4201} · east of {area:460}, {zone:1442}"] = "Sipariş belgeni götür: {npc:4201} · {area:460} kampının doğusu, {zone:1442}",
	-- {item:3390} Elixir of Lesser Agility
	["{item:3390}, 75 reputation"] = "{item:3390}, 75 itibar",
	-- {item:2865} Rough Bronze Leggings
	["{item:2865}, 75 reputation"] = "{item:2865}, 75 itibar",
	-- {item:4373} Shadow Goggles
	["{item:4373}, 75 reputation"] = "{item:4373}, 75 itibar",
	-- {item:7371} Heavy Quiver
	["{item:7371}, 75 reputation"] = "{item:7371}, 75 itibar",

	-- Step 39: Get the Elixir of Defense for your writ
	-- {item:8951} Elixir of Defense
	["Get the {item:8951} for your writ"] = "Sipariş belgen için {item:8951} edin",

	-- Step 40: Bring your writ to Rizzle Brassbolts · Mirage Raceway, Thousand Needles
	-- {npc:4720} Rizzle Brassbolts · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to {npc:4720} · {area:2240}, {zone:1441}"] = "Sipariş belgeni götür: {npc:4720} · {area:2240}, {zone:1441}",
	-- {item:8951} Elixir of Defense
	["{item:8951}, 75 reputation"] = "{item:8951}, 75 itibar",

	-- Step 41: Bring your writ to "Plucky" Johnson · Mirage Raceway, Thousand Needles
	-- {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to \"Plucky\" Johnson · {area:2240}, {zone:1441}"] = "Sipariş belgeni götür: \"Plucky\" Johnson · {area:2240}, {zone:1441}",
	-- {item:3848} Big Bronze Knife
	["{item:3848}, 75 reputation"] = "{item:3848}, 75 itibar",

	-- Step 42: Bring your writ to Razzeric · Mirage Raceway, Thousand Needles
	-- {npc:4706} Razzeric · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to {npc:4706} · {area:2240}, {zone:1441}"] = "Sipariş belgeni götür: {npc:4706} · {area:2240}, {zone:1441}",
	-- {item:4380} Big Bronze Bomb
	["{item:4380}, 75 reputation"] = "{item:4380}, 75 itibar",

	-- Step 43: Bring your writ to Goblin Pit Boss · Mirage Raceway, Thousand Needles
	-- {npc:4496} Goblin Pit Boss · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to {npc:4496} · {area:2240}, {zone:1441}"] = "Sipariş belgeni götür: {npc:4496} · {area:2240}, {zone:1441}",
	-- {item:4254} Barbaric Gloves
	["{item:4254}, 75 reputation"] = "{item:4254}, 75 itibar",

	-- Step 44: Bring your writ to Magus Tirth · Mirage Raceway, Thousand Needles
	-- {npc:6548} Magus Tirth · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles
	["Bring your writ to {npc:6548} · {area:2240}, {zone:1441}"] = "Sipariş belgeni götür: {npc:6548} · {area:2240}, {zone:1441}",
	-- {item:6264} Greater Adept's Robe
	["{item:6264}, 75 reputation"] = "{item:6264}, 75 itibar",

	-- Step 45: Bring your writ to Lotwil Veriatus · east of Kargath, Badlands
	-- {npc:2921} Lotwil Veriatus · {area:340} Kargath · {zone:1418} Badlands
	["Bring your writ to {npc:2921} · east of {area:340}, {zone:1418}"] = "Sipariş belgeni götür: {npc:2921} · {area:340} karakolunun doğusu, {zone:1418}",
	-- {item:6050} Frost Protection Potion
	["{item:6050}, 125 reputation"] = "{item:6050}, 125 itibar",

	-- Step 46: Reach Friendly
	["Reach Friendly"] = "Friendly'ye ulaş",
	-- {quest:98247} Shipping Label
	["After the {quest:98247}, about 14 Journeyman writs, 8 Expert or 5 Artisan."] = "{quest:98247} görevinden sonra yaklaşık 14 Journeyman, 8 Expert ya da 5 Artisan sipariş belgesi.",

	-- Step 47: Buy a Forged Delivery Receipt · Dianne Softstep, Three Corners, Redridge
	-- {item:262902} Forged Delivery Receipt · {npc:256742} Dianne Softstep · {area:1002} Three Corners
	["Buy a {item:262902} · {npc:256742}, {area:1002}, Redridge"] = "Bir {item:262902} satın al · {npc:256742}, {area:1002}, Redridge",
	-- {item:248549} Waylaid Crate
	["15 Merchant's Favor. It turns an empty {item:248549} into 50 reputation."] = "15 Merchant's Favor. Boş bir {item:248549} sandığını 50 itibara çevirir.",

	-- Step 48: Buy a Forged Delivery Receipt · Kurvelk Shadowhoof, outside the Crossroads, The Barrens
	-- {item:262902} Forged Delivery Receipt · {npc:256672} Kurvelk Shadowhoof · {zone:1413} The Barrens
	["Buy a {item:262902} · {npc:256672}, outside the Crossroads, {zone:1413}"] = "Bir {item:262902} satın al · {npc:256672}, Crossroads'un dışı, {zone:1413}",

	-- Step 49: Buy a Waylaid Crate: Apprentice Textiles
	-- {item:248549} Waylaid Crate
	["The receipt works on any {item:248549}, so the cheapest will do."] = "Makbuz her {item:248549} sandığında işe yarar, en ucuzu yeter.",

	-- Step 50: Use the receipt on the crate
	["Use the receipt on the crate"] = "Makbuzu sandığın üzerinde kullan",
	-- {item:262917} Notarized Shipping Container
	["It makes a {item:262917}."] = "Ortaya bir {item:262917} çıkar.",

	-- Step 51: Hand in the Notarized Shipping Container · Marcy Baker, Three Corners, Redridge
	-- {item:262917} Notarized Shipping Container · {npc:256390} Marcy Baker · {area:1002} Three Corners
	["Hand in the {item:262917} · {npc:256390}, {area:1002}, Redridge"] = "{item:262917}'ı teslim et · {npc:256390}, {area:1002}, Redridge",
	["50 reputation."] = "50 itibar.",

	-- Step 52: Hand in the Notarized Shipping Container · Dokimi, outside the Crossroads, The Barrens
	-- {item:262917} Notarized Shipping Container · {npc:256386} Dokimi · {zone:1413} The Barrens
	["Hand in the {item:262917} · {npc:256386}, outside the Crossroads, {zone:1413}"] = "{item:262917}'ı teslim et · {npc:256386}, Crossroads'un dışı, {zone:1413}",

	-- Step 89: Bring your writ to Lotwil Veriatus · east of Kargath, Badlands
	["No quest mark: right-click them. The one Expert customer in the data."] = "Görev işareti yok: onlara sağ tıkla. Verilerdeki tek Expert müşteri bu.",

	-- Step 90: Reach Honored
	["Reach Honored"] = "Honored'a ulaş",
	-- {item:262896} Forger's Quill
	["Writs and crate returns, as before; Honored opens the {item:262896} and the last recipes."] = "Daha önceki gibi sipariş belgeleri ve sandık teslimleri; Honored, {item:262896} ve son tarifleri açar.",

	-- Step 91: Reach Revered
	["Reach Revered"] = "Revered'a ulaş",
	["Writs and crate returns, as before."] = "Daha önceki gibi sipariş belgeleri ve sandık teslimleri.",

	-- Step 92: Buy the Packmule Treat · Tamelyn Aldridge, Three Corners, Redridge
	-- {item:284664} Packmule Treat · {npc:256389} Tamelyn Aldridge · {area:1002} Three Corners
	["Buy the {item:284664} · {npc:256389}, {area:1002}, Redridge"] = "{item:284664} satın al · {npc:256389}, {area:1002}, Redridge",
	["1,500 Merchant's Favor: the Minimule pet."] = "1.500 Merchant's Favor: Minimule evcil hayvanı.",

	-- Step 93: Buy the Packmule Treat · Gishah, outside the Crossroads, The Barrens
	-- {item:284664} Packmule Treat · {npc:256384} Gishah · {zone:1413} The Barrens
	["Buy the {item:284664} · {npc:256384}, outside the Crossroads, {zone:1413}"] = "{item:284664} satın al · {npc:256384}, Crossroads'un dışı, {zone:1413}",

	-- Step 94: Reach Exalted
	["Reach Exalted"] = "Exalted'a ulaş",
	["21,000 more: about 280 Journeyman writs or 420 crate returns."] = "21.000 itibar daha: yaklaşık 280 Journeyman sipariş belgesi ya da 420 sandık teslimi.",

	-- Step 95: Buy your camp's tabard · Tamelyn Aldridge, Three Corners, Redridge
	-- {npc:256389} Tamelyn Aldridge · {area:1002} Three Corners
	["Buy your camp's tabard · {npc:256389}, {area:1002}, Redridge"] = "Kampının tabard'ını satın al · {npc:256389}, {area:1002}, Redridge",
	-- {npc:10636} Pack Kodo
	["200 Merchant's Favor. The {npc:10636} (6,000) has its own guide under Collectibles."] = "200 Merchant's Favor. {npc:10636} (6.000) için Collectibles altında ayrı bir rehber var.",

	-- Step 96: Buy your camp's tabard · Gishah, outside the Crossroads, The Barrens
	-- {npc:256384} Gishah · {zone:1413} The Barrens
	["Buy your camp's tabard · {npc:256384}, outside the Crossroads, {zone:1413}"] = "Kampının tabard'ını satın al · {npc:256384}, Crossroads'un dışı, {zone:1413}",
}
