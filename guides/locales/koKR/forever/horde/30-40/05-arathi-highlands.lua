-- Korean (koKR): the guide forever/horde/30-40/05-arathi-highlands (forever/horde/30-40/05-arathi-highlands.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows · {zone:1458} Undercity · {area:287} Hillsbrad · {zone:1416} Alterac Mountains · {zone:1417} Arathi Highlands
	["{zone:1434} and the {zone:1435} first, then the {zone:1458}, {area:287}, {zone:1416} and {zone:1417}."] = "",

	-- Step 1: Zeppelin to Grom'gol
	-- {object:3202} Grom'gol
	["Zeppelin to {object:3202}"] = "{object:3202}행 비행선",
	-- {object:3202} Grom'gol · {zone:1454} Orgrimmar · {zone:1435} Swamp of Sorrows · {zone:1458} Undercity
	["Take the {object:3202} zeppelin from outside {zone:1454} to finish the 35-37 Stranglethorn and {zone:1435} loops on-level before heading north to {zone:1458} and Arathi."] = "",

	-- Step 2: Grom'gol Base Camp
	-- {object:3202} Grom'gol · {npc:2464} Commander Aggro'gosh · {npc:2519} Kin'weelay · {quest:629} The Vile Reef
	["Bind your Hearthstone at {object:3202} for the loop ahead, take {npc:2464}'s Defense of Grom'gol, and pick up {npc:2519}'s Gurubashi Legends of Old (available now that {quest:629} is turned in)."] = "",
	-- {npc:5814} Innkeeper Thulbek
	["{npc:5814}, by the flight master"] = "",
	-- {npc:2464} Commander Aggro'gosh
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["{npc:2464}: Lashtail Raptors"] = "",
	-- {npc:2519} Kin'weelay · {quest:95748} The Gurubashi Legends of Old
	["{npc:2519}: {quest:95748}, in Zul'Kunda"] = "",

	-- Step 3: Lashtail Raptors
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["Lashtail Raptors"] = "",
	-- {object:3202} Grom'gol · {npc:715} Hemet Nesingwary · {npc:2464} Commander Aggro'gosh
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["Just north of {object:3202}: Lashtail Raptors (35-36) hunt the jungle clearings and count for both {npc:715} and {npc:2464}."] = "",

	-- Step 4: Fall of Gurubashi
	-- {object:52} Fall of Gurubashi
	["Head north-west from the raptors to the southern edge of Zul'Kunda (22.9,12.1) for the {object:52} tablet, clear of the deeper temple."] = "",
	-- {object:52} Fall of Gurubashi
	["{object:52} tablet"] = "",

	-- Step 5: Grom'gol
	-- {object:3202} Grom'gol · {quest:95773} Enemies in the Water
	["Back to {object:3202} for the Lashtail and Gurubashi tablet hand-ins, then grab {quest:95773} and Mosh'Ogg."] = "",
	-- {npc:2464} Commander Aggro'gosh · {object:3202} Grom'gol
	["{npc:2464}: Mosh'Ogg camp east of {object:3202}"] = "",
	-- {npc:2464} Commander Aggro'gosh · {quest:95773} Enemies in the Water
	["{npc:2464}: {quest:95773}, Brinescale naga just off the coast"] = "",

	-- Step 6: Enemies in the Water
	-- {object:3202} Grom'gol
	-- plural, as words: Brinescale Skirmishers = {npc:262397} Brinescale Skirmisher · Brinescale Tridents = {item:270305} Brinescale Trident
	["Swim just north-west off the {object:3202} shore: Brinescale Skirmishers (36-38) patrol the outer water around the reef and drop Brinescale Tridents. Stay on the outer northern/western edge, clear of the elite Saltscale murlocs further south-east."] = "",

	-- Step 8: Snapjaw Crocolisks
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["Snapjaw Crocolisks"] = "{npc:1152}",
	-- {npc:2495} Drizzlik
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["East of Grom'gol, Snapjaw Crocolisks (35-36) line the river below the Mosh'Ogg hills; keep their skins for {npc:2495}."] = "",

	-- Step 9: Mosh'Ogg camp
	["Mosh'Ogg camp"] = "모쉬오그일족 야영지",
	-- plural, as words: Carnivorous Weeds = {npc:269175} Carnivorous Weed
	["East of the river, the Mosh'Ogg ogres (35-37) hold the eastern camp: pull Brutes and Witch Doctors one at a time along the outer eastern and southern edges (38.2,30.1 to 36.7,31.9), well clear of the Carnivorous Weeds further west."] = "",

	-- Step 10: Grom'gol
	-- {object:3202} Grom'gol · {npc:218230} Wendel Mathers
	["Back to {object:3202} to hand in the Mosh'Ogg ogres before heading north-east past Nesingwary's camp to {npc:218230} in the Kurzen Compound."] = "",

	-- Step 11: Nesingwary's camp: Raptor Mastery
	-- {quest:195} Raptor Mastery
	["Nesingwary's camp: {quest:195}"] = "",
	-- {npc:715} Hemet Nesingwary
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["On the way east past Nesingwary's camp, hand in your Lashtail Raptors to {npc:715}."] = "",

	-- Step 12: Wendel Mathers
	-- {npc:218230} Wendel Mathers
	["Head east past Nesingwary's camp into the north-east Kurzen Compound: {npc:218230} sits in a cage at 44.2,8.0."] = "",
	-- {npc:218230} Wendel Mathers
	["{npc:218230}, caged in Kurzen Compound"] = "",

	-- Step 13: Kurzen Compound: Compound Cage Key
	-- {item:216616} Compound Cage Key
	["Kurzen Compound: {item:216616}"] = "",
	-- {npc:218230} Wendel Mathers · {item:216616} Compound Cage Key
	-- plural, as words: Kurzen Subchiefs = {npc:978} Kurzen Subchief
	["Work the Kurzen Subchiefs and Elites (35-38) along the outer eastern edge of the compound (48.5,4.0 to 48.5,6.5) for {npc:218230}'s {item:216616}, pulling one at a time."] = "",
	-- {item:216616} Compound Cage Key
	-- plural, as words: Kurzen Subchiefs = {npc:978} Kurzen Subchief
	["{item:216616}, from Kurzen Subchiefs and Elites"] = "",

	-- Step 14: Kurzen Compound: Fighter's Uniform
	["Kurzen Compound: Fighter's Uniform"] = "",
	-- {npc:218230} Wendel Mathers · {item:216617} Kurzen Fighter's Uniform · {item:4629} Supply Crate
	["Loot {npc:218230}'s {item:216617} from the {item:4629} at 49.5,7.8, then bring both back to his cage."] = "",
	-- {item:216617} Kurzen Fighter's Uniform · {object:424002} Kurzen Supply Crate (no name in this language: may be words)
	["{item:216617}, from {object:424002}"] = "",
	-- {npc:218230} Wendel Mathers · {quest:97048} Returning to Port · {npc:218229} Captain Aransas · {area:35} Booty Bay
	["{npc:218230}: {quest:97048}, for {npc:218229} in {area:35}"] = "",

	-- Step 15: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "{area:35}(으)로 날아가기",
	-- {area:117} Grom'gol Base Camp · {area:35} Booty Bay
	["Hearth back to {area:117} (bound earlier), or head south-west, and fly south to {area:35}."] = "",
	-- {object:3202} Grom'gol
	["{object:3202} flight master"] = "",

	-- Step 16: Booty Bay
	-- {quest:97048} Returning to Port · {npc:218229} Captain Aransas · {npc:2495} Drizzlik · {npc:773} Krazek · {quest:1116} Dream Dust in the Swamp · {object:3202} Grom'gol · {zone:1435} Swamp of Sorrows
	["Hand in {quest:97048} to {npc:218229} on the docks, your Snapjaw skins to {npc:2495} east of the inn, and Kravel's rumor to {npc:773} upstairs in the inn for {quest:1116}, then fly back to {object:3202} for the {zone:1435}."] = "",
	-- {npc:218229} Captain Aransas · {area:35} Booty Bay
	["{npc:218229}, {area:35} docks"] = "",
	-- {npc:2495} Drizzlik
	["{npc:2495}, inside his shop east of the inn"] = "",
	-- {npc:773} Krazek · {quest:1115} The Rumormonger
	["{npc:773}, upstairs in the inn: {quest:1115}"] = "",
	-- {npc:773} Krazek · {quest:1116} Dream Dust in the Swamp · {zone:1435} Swamp of Sorrows
	["{npc:773}: {quest:1116}, from whelps in western {zone:1435}"] = "",

	-- Step 17: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "{object:3202}(으)로 날아가기",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} 비행 조련사",

	-- Step 18: Western swamp: Dream Dust in the Swamp
	-- {quest:1116} Dream Dust in the Swamp
	["Western swamp: {quest:1116}"] = "",
	-- {zone:1431} Duskwood · {area:42} Darkshire · {zone:1430} Deadwind Pass · {zone:1435} Swamp of Sorrows
	-- plural, as words: Dreaming Whelps = {npc:741} Dreaming Whelp
	["Head north up the Stranglethorn road into {zone:1431}, follow the road east past {area:42} through {zone:1430} into the {zone:1435}, and dip south of the road (12.9,66.8 to 11.4,57.3) to kill Adolescent and Dreaming Whelps (34-36) for ten Specks of Dream Dust."] = "",
	-- {item:5803} Speck of Dream Dust
	-- plural, as words: Dreaming Whelps = {npc:741} Dreaming Whelp
	["{item:5803}, from Adolescent and Dreaming Whelps"] = "",

	-- Step 19: The Harborage
	-- {area:657} The Harborage · {npc:254775} Karana · {npc:254770} Pelluk · {npc:1776} Magtoor
	["Head north-east to the {area:657} north-west of the road (24.8,32.6) for {npc:254775}, {npc:254770} and {npc:1776}."] = "",
	-- {npc:254775} Karana · {quest:93429} Blood of My Blood
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["{npc:254775}: {quest:93429}, Lost Ones to the east"] = "",
	-- {npc:254770} Pelluk · {quest:93430} Taking the Bait Back
	["{npc:254770}: {quest:93430}, Lost One Fishermen to the east"] = "",
	-- {npc:1776} Magtoor · {quest:1389} Draenethyst Crystals
	["{npc:1776}: {quest:1389}, scattered around the same northern camp"] = "",

	-- Step 20: Northern swamp: Lost Ones and Draenethyst Crystals
	-- {quest:1389} Draenethyst Crystals
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["Northern swamp: Lost Ones and {quest:1389}"] = "",
	-- {npc:254797} Lost One · {npc:254770} Pelluk · {item:258530} Lucky Lure · {npc:254775} Karana · {quest:1389} Draenethyst Crystals
	-- plural, as words: Lost One Hunters = {npc:759} Lost One Hunter
	["Head east across the northern marsh to the {npc:254797} camp around 55.8,29.1: kill Lost One Fishermen (35-36) for {npc:254770}'s {item:258530}, Lost One Hunters and Muckdwellers (36-37) for {npc:254775}, and gather six {quest:1389} from the marsh floor around the camp."] = "",
	-- {item:258530} Lucky Lure
	["{item:258530}, from Lost One Fishermen"] = "",
	-- plural, as words: Lost One Hunters = {npc:759} Lost One Hunter
	["Lost One Hunters, Muckdwellers, Seers or Riftseekers"] = "",
	-- {quest:1389} Draenethyst Crystals
	["{quest:1389}, around the northern camp"] = "",

	-- Step 21: Galen's Escape
	-- {area:76} Fallow Sanctuary · {npc:5391} Galen Goodward
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["Just north-east in {area:76} (65.3,18.3), free {npc:5391} from his cage and escort him out past the Lost Ones."] = "",

	-- Step 22: Galen's Strongbox
	-- {quest:1393} Galen's Escape · {area:75} Stonard · {area:657} The Harborage
	["Hand in {quest:1393} at his strongbox north of {area:75} on the way back west to the {area:657}."] = "",

	-- Step 23: The Harborage
	-- {area:657} The Harborage · {area:75} Stonard
	["Head back west to the {area:657} for all three hand-ins, then head east along the road to {area:75}."] = "",

	-- Step 24: Stonard
	-- {area:75} Stonard · {npc:1442} Helgrum the Swift · {quest:1418} Neeka Bloodscar · {area:340} Kargath
	["Follow the road east to {area:75}: learn its flight path (which saves a walk later) and take {npc:1442}'s errand for {quest:1418} in {area:340} (30-40/06)."] = "",
	-- {npc:1442} Helgrum the Swift · {quest:1418} Neeka Bloodscar · {area:340} Kargath
	["{npc:1442}: {quest:1418}, handed in at {area:340} in 30-40/06"] = "",

	-- Step 25: Fly to Grom'gol for the Undercity zeppelin
	-- {zone:1458} Undercity
	["Fly to Grom'gol for the {zone:1458} zeppelin"] = "",
	-- {area:75} Stonard
	["{area:75} flight master"] = "{area:75} 비행 조련사",

	-- Step 26: Booty Bay: Dream Dust in the Swamp
	-- {area:75} Stonard · {area:35} Booty Bay · {quest:1116} Dream Dust in the Swamp · {npc:773} Krazek · {object:3202} Grom'gol · {zone:1458} Undercity
	["Fly from {area:75} to {area:35} to turn in {quest:1116} to {npc:773} upstairs in the inn, then fly north to {object:3202} for the {zone:1458} zeppelin."] = "",
	-- {npc:773} Krazek
	["{npc:773}, upstairs in the inn"] = "",
	-- {npc:773} Krazek · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["{npc:773}'s Rumors for Kravel (1117) returns to {area:2240} on the {zone:1446} trip later."] = "",

	-- Step 27: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "{zone:1458}행 비행선",
	-- {zone:1458} Undercity · {object:3202} Grom'gol
	["Take the {zone:1458} zeppelin from the tower north of {object:3202}."] = "",

	-- Step 28: Undercity trainers
	-- {zone:1458} Undercity
	["{zone:1458} trainers"] = "{zone:1458} 상급자",
	-- {zone:1458} Undercity · {object:36070} War Quarter · {object:36073} Rogues' Quarter · {object:36082} Magic Quarter · {npc:260093} Garen Largo
	["Train while you are in the {zone:1458}: the trainers stand in the {object:36070}, the {object:36073} and the {object:36082} (Paladins: {npc:260093})."] = "{zone:1458}에 있는 동안 기술을 배우세요. 상급자는 {object:36070}, {object:36073}, {object:36082}에 있습니다(성기사: {npc:260093}).",

	-- Step 29: Calder Gray
	-- {npc:270038} Calder Gray
	["{npc:270038} stands in the Apothecarium."] = "{npc:270038}은(는) 연금술 실험실에 서 있습니다.",
	-- {npc:270038} Calder Gray · {zone:1441} Thousand Needles
	["{npc:270038}: Stormheart's heart from {zone:1441}"] = "{npc:270038}: {zone:1441}에서 얻은 Stormheart의 심장",

	-- Step 30: Undercity errands
	-- {zone:1458} Undercity
	["{zone:1458} errands"] = "",
	-- {npc:2227} Sharlindra · {npc:5819} Mirelle Tremayne · {object:36070} War Quarter · {npc:4486} Genavie Callow · {area:272} Tarren Mill
	["{npc:2227} stands in the Apothecarium (outer ring); {npc:5819} stands in the {object:36070}; {npc:4486} stands right beside the bat handler on the way to fly to {area:272}."] = "",
	-- {npc:2227} Sharlindra · {quest:495} The Crown of Will · {npc:2278} Melisara · {area:272} Tarren Mill
	["{npc:2227}: {quest:495}, for {npc:2278} in {area:272}"] = "",
	-- {npc:4486} Genavie Callow · {quest:1164} To Steal From Thieves · {area:315} Dabyrie's Farmstead
	["{npc:4486}: {quest:1164}, worked at {area:315} in Arathi"] = "",

	-- Step 31: Mirelle Tremayne
	-- {object:36070} War Quarter · {npc:5819} Mirelle Tremayne · {area:16723} Sunnyglade · {zone:2548} Riverglades
	["In the {object:36070}: {npc:5819} sends you to {area:16723} in the {zone:2548} for her family's blacksmithing book (40-50/01b)."] = "",

	-- Step 32: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "{area:272}(으)로 날아가기",
	-- {zone:1458} Undercity
	["{zone:1458} flight master"] = "{zone:1458} 비행 조련사",

	-- Step 33: Tarren Mill
	-- {npc:2278} Melisara · {npc:2229} Krusk · {npc:2410} Magus Wordeen Voidglare · {npc:2770} Tallow
	["{npc:2278} stands outside in town; {npc:2229} and {npc:2410} are inside the inn, {npc:2770} just outside it."] = "",
	-- {npc:2229} Krusk
	["{npc:2229}, inside (catch-up if not done on 30-40/01)"] = "",
	-- {npc:2410} Magus Wordeen Voidglare
	["{npc:2410}, inside"] = "{npc:2410}, 내부",
	-- {npc:2410} Magus Wordeen Voidglare · {quest:93680} Key to the City · {item:279469} Grimy Key
	["{npc:2410}: {quest:93680}, the {item:279469} is by the traitors"] = "",
	-- {npc:2770} Tallow · {npc:2771} Drum Fel · {area:321} Hammerfall
	["{npc:2770}: for {npc:2771} in {area:321}, later in this guide"] = "{npc:2770}: 이 가이드 후반에 {area:321}의 {npc:2771}에게 줄 것",

	-- Step 34: Southshore Stout
	-- {item:3703} Southshore Stout · {npc:2333} Henchman Valik
	["{item:3703}, for {npc:2333} (only if Infiltration is still open)"] = "",

	-- Step 35: Henchman Valik
	-- {quest:535} Valik · {area:272} Tarren Mill · {item:3601} Syndicate Missive
	["Only if Infiltration is still open: {quest:535} waits north of {area:272} by the Syndicate camp and trades the stout for a {item:3601}; with a missive already in your bags the guide passes {quest:535}."] = "",

	-- Step 36: Syndicate missives
	["Syndicate missives"] = "비밀결사대 서신",
	-- {quest:535} Valik
	-- plural, as words: Syndicate Footpads = {npc:2240} Syndicate Footpad
	["Only if Infiltration is still open and {quest:535}'s missive didn't come your way: the Syndicate Footpads and Thieves (32-34) west of the road carry missives too."] = "",

	-- Step 37: Novice Thaivand
	-- {npc:2429} Novice Thaivand · {area:272} Tarren Mill · {quest:552} Helcular's Revenge · {item:3708} Helcular's Rod
	["{npc:2429} stands outside in {area:272} and offers the second half of {quest:552} once {item:3708} is handed in."] = "",
	-- {npc:2429} Novice Thaivand · {quest:552} Helcular's Revenge
	["{npc:2429}: {quest:552} (at 37+, the yetis are well below you)"] = "",

	-- Step 38: Foothill Caverns: Flames of Azel and Veraz
	-- {area:277} Foothill Caverns
	["{area:277}: Flames of Azel and Veraz"] = "",
	-- {area:279} Dalaran · {area:277} Foothill Caverns · {item:3708} Helcular's Rod · {object:1768} Flame of Azel · {object:1769} Flame of Veraz
	["On the way west towards the {area:279} crater, dip into {area:277} to charge {item:3708} at the {object:1768} and {object:1769} (the yetis here are 30-32, well under you now)."] = "",

	-- Step 39: Alterac Mountains
	-- {npc:246848} Kirin Tor Guard
	["West along the foot of the hills, south of the road: a {npc:246848} (55) walks that road from the north-east down into the traitors' camp."] = "길 남쪽, 언덕 기슭을 따라 서쪽으로 가세요. {npc:246848}(55)이(가) 북동쪽에서 그 길을 따라 배신자 야영지로 내려옵니다.",
	-- {area:279} Dalaran
	["South of the {area:279} crater's camp"] = "{area:279} 분화구 야영지 남쪽",

	-- Step 40: The Dalaran crater: Prison Break In
	-- {area:279} Dalaran · {quest:544} Prison Break In
	["The {area:279} crater: {quest:544}"] = "",
	-- {area:279} Dalaran · {npc:2411} Ricter · {npc:2412} Alina · {npc:2413} Dermot · {npc:2414} Kegan Darkmar
	-- plural, as words: Kirin Tor Guards = {npc:246848} Kirin Tor Guard · Kirin Tor Enforcers = {npc:276215} Kirin Tor Enforcer
	["From the south, walk up into the camp below the violet dome of {area:279}. {npc:2411}, {npc:2412} and {npc:2413} (33-34) stand together in the camp, {npc:2414} (35) a little west of them; each carries one Bloodstone piece.\nCareful: Kirin Tor Guards (55) attack the Horde on sight, and one of them patrols the road that comes down into the camp from the north-east and walks right up to the traitors. Watch for him, let him walk back up the road, then pull the traitors. Arcane Sentries (55, elite) and Kirin Tor Enforcers (55) stand around the violet dome itself: keep to the southern camp below the rim."] = "",
	-- {npc:2411} Ricter
	["{npc:2411}, pulled from the southern camp clear of the dome's Arcane Sentries"] = "",
	-- {item:279469} Grimy Key
	["{item:279469}: an object to loot, by the traitors"] = "",

	-- Step 42: Tarren Mill: Infiltration
	-- {area:272} Tarren Mill
	["{area:272}: Infiltration"] = "",
	-- {item:3601} Syndicate Missive · {npc:2229} Krusk
	["Only if Infiltration was still open: hand the {item:3601} to {npc:2229} inside the inn."] = "",
	-- {npc:2229} Krusk
	["{npc:2229}, inside"] = "{npc:2229}, 내부",

	-- Step 43: Tarren Mill
	-- {area:272} Tarren Mill · {quest:544} Prison Break In · {quest:93680} Key to the City · {quest:503} Gol'dir · {quest:545} Dalaran Patrols · {quest:557} Bracers of Binding
	["Back east along the foothills to {area:272}: hand in {quest:544} and {quest:93680} inside the inn, and take {quest:503}, {quest:545} and {quest:557}."] = "",
	-- {npc:2229} Krusk
	["{npc:2229}, inside (offered once Infiltration is handed in)"] = "",
	-- {npc:2437} Keeper Bel'varil · {quest:556} Stone Tokens
	["{npc:2437}, inside (offered once {quest:556} is handed in)"] = "",

	-- Step 45: Gol'dir
	-- {quest:535} Valik · {area:280} Strahnbrad · {npc:2431} Jailor Borhuin · {item:3704} Rusted Iron Key · {quest:503} Gol'dir
	["Head north up the road past {quest:535}'s camp to {area:280}, the Syndicate-held village (35-37). {npc:2431} carries the {item:3704}; {quest:503} sits in a cage in the house on the north side.\nCareful: Stealthed Syndicate spies roam {area:280}, and the buildings hold many Syndicate mobs, mages among them."] = "{quest:535}의 야영지를 지나 길을 따라 북쪽으로 비밀결사가 점령한 마을 {area:280}(35-37)(으)로 가세요. {npc:2431}이(가) {item:3704}을(를) 가지고 있고, {quest:503}은(는) 북쪽 집의 우리에 갇혀 있습니다.\n주의: {area:280}에는 은신한 비밀결사 첩자가 돌아다니며, 건물 안에는 마법사를 포함한 비밀결사 몹이 많습니다.",
	["Inside"] = "내부",
	-- {quest:503} Gol'dir
	["Find where {quest:503} is held, on the top floor"] = "",
	-- {quest:503} Gol'dir
	["{quest:503}, on the top floor"] = "",
	-- {npc:2229} Krusk · {npc:2423} Lord Aliden Perenolde · {area:1339} Lordamere Lake
	["{npc:2229} will offer {npc:2423} (41, in his manor far up {area:1339}) for this: leave it, he is over your level."] = "{npc:2229}이(가) 이 퀘스트 후 {npc:2423}(41, {area:1339} 위쪽 멀리 있는 저택)을(를) 줍니다. 레벨이 너무 높으니 받지 마세요.",

	-- Step 46: Old Dalaran Ruins: kill these as you meet them
	-- {area:17707} Old Dalaran Ruins
	["{area:17707}: kill these as you meet them"] = "{area:17707}: 만나는 대로 처치하세요",
	-- {area:280} Strahnbrad · {area:1357} Gallows' Corner · {area:279} Dalaran
	-- plural, as words: Dalaran Summoners = {npc:2358} Dalaran Summoner · Elemental Slaves = {npc:2359} Elemental Slave · Kirin Tor Guards = {npc:246848} Kirin Tor Guard
	["From {area:280} follow the road south-west to {area:1357} and on west to the ruins north of the {area:279} crater, along the lake shore. The Dalaran Summoners lead Elemental Slaves; the bracers drop from the slaves. Careful: Arcane Sentries (55, elite) and Kirin Tor Guards (55) guard the dome itself and attack the Horde: work the ruins' outer edge and don't go up to the dome."] = "{area:280}에서 길을 따라 남서쪽으로 {area:1357}까지 간 뒤, 호숫가를 따라 계속 서쪽으로 {area:279} 분화구 북쪽 폐허까지 가세요. 달라란 소환사가 노예 바위 정령을 이끌며, 팔보호구는 노예 바위 정령이 떨어뜨립니다. 주의: 비전 파수병(55, 정예)과 키린 토 경비병(55)이 돔을 지키며 호드를 공격합니다. 폐허 바깥쪽에서만 사냥하고 돔으로 올라가지 마세요.",

	-- Step 47: Flame of Uzel
	-- {area:279} Dalaran · {area:1683} Growless Cave · {item:3708} Helcular's Rod · {object:1770} Flame of Uzel
	-- plural, as words: Giant Yetis = {npc:2251} Giant Yeti
	["East from the {area:279} ruins into the {area:1683} (Mountain and Giant Yetis 32-34, well under you now) to charge {item:3708} at the {object:1770} inside."] = "",

	-- Step 48: Frostmaw
	-- {area:1683} Growless Cave · {quest:1136} Frostmaw · {npc:3441} Melor Stonehoof · {zone:1456} Thunder Bluff
	["Inside the same {area:1683}: kill {quest:1136} (37) for {npc:3441} in {zone:1456}."] = "",
	-- {item:5811} Frostmaw's Mane · {area:1683} Growless Cave
	["{item:5811}, inside {area:1683}"] = "",

	-- Step 49: Back to Tarren Mill
	-- {area:272} Tarren Mill
	["Back to {area:272}"] = "{area:272}(으)로 돌아가기",
	-- {area:272} Tarren Mill
	["Hearth back to {area:272} (your hearthstone is bound there), or walk back south-east along the road out of Alterac."] = "귀환석으로 {area:272}(으)로 돌아가거나(귀환석이 그곳에 귀속되어 있습니다), 알터랙에서 나가는 길을 따라 남동쪽으로 걸어서 돌아가세요.",

	-- Step 50: Tarren Mill
	-- {area:272} Tarren Mill
	["Hearth back to {area:272}: your hearthstone is bound there."] = "귀환석으로 {area:272}(으)로 돌아가세요. 귀환석이 그곳에 귀속되어 있습니다.",
	-- {npc:2437} Keeper Bel'varil
	["{npc:2437}, inside"] = "{npc:2437}, 내부",
	["The magus offers a dungeon errand next: leave it."] = "",

	-- Step 51: Helcular's Grave
	-- {area:272} Tarren Mill · {area:271} Southshore · {object:1767} Helcular's Grave · {area:1057} Thoradin's Wall
	["Head south-west from {area:272} towards the graveyard on the north-east edge of {area:271}. Approach the cemetery wall from the north-east well clear of {area:271}'s level 55 guards, click {object:1767}, and head straight back north-east towards {area:1057}."] = "",
	-- {object:1767} Helcular's Grave · {area:271} Southshore
	["{object:1767}, north-east edge of {area:271} cemetery"] = "",

	-- Step 52: Thoradin's Wall
	-- {area:1057} Thoradin's Wall
	["The road east through {area:1057}"] = "",

	-- Step 53: Boulderfist camp
	["Boulderfist camp"] = "돌주먹일족 야영지",
	-- {area:272} Tarren Mill · {area:1057} Thoradin's Wall · {area:313} Northfold Manor · {item:213422} Illegible Recipe · {npc:217300} Skonk
	-- plural, as words: Boulderfist Ogres = {npc:2562} Boulderfist Ogre
	["Head east out of {area:272} through {area:1057} and follow the road east. The Boulderfist Ogres and Enforcers (32-34) camp north of the road, south of {area:313}; the Enforcers stay in the cave there. Any Boulderfist ogre can drop an {item:213422} for {npc:217300}: take it if one drops, never farm for it."] = "",
	["Below ground"] = "지하",

	-- Step 54: The Shards of Myzrael
	-- {object:138492} Shards of Myzrael
	["The {object:138492}"] = "{object:138492}",
	-- {area:321} Hammerfall
	["Follow the road east. The violet shards glow just off the road a short way west of {area:321}."] = "",

	-- Step 55: Hammerfall
	-- {npc:2851} Urda · {npc:15126} Rutherford Twing · {quest:8263} Defiler's Basic Care Package · {zone:1461} Arathi Basin
	["The orc stronghold at the eastern end of the road. {npc:2851}, the wind rider master, stands by the gate.\n{npc:15126} offers the {quest:8263} only once you are Friendly with the Defilers ({zone:1461}): skip it if he doesn't offer it."] = "",
	-- {npc:2792} Gor'mul
	["{npc:2792}, by the gate (if not already done)"] = "",
	-- {npc:2706} Tor'gan · {area:287} Hillsbrad
	["{npc:2706} (if not already done in {area:287} 29-31)"] = "",
	-- {npc:2706} Tor'gan · {quest:672} Raising Spirits
	["{npc:2706} (if {quest:672} is already handed in)"] = "",
	-- {npc:12920} Doctor Gregory Victor · {skill:129} First Aid
	["{npc:12920}, at the south gate. If {npc:12920} offers nothing, another player may be running his {skill:129} quest Triage: he can be busy for a few minutes. Wait, then talk to him again."] = "{npc:12920}, 남쪽 관문. {npc:12920}이(가) 아무것도 주지 않으면 다른 플레이어가 {skill:129} 퀘스트 '환자 분류'를 진행 중일 수 있으며, 몇 분간 바쁠 수 있습니다. 기다렸다가 다시 말을 거세요.",

	-- Step 56: Stromgarde quests for a group
	["Stromgarde quests for a group"] = "",
	-- {npc:2703} Zengu · {quest:639} Sigil of Strom
	["{npc:2703}'s {quest:639} drops from the elite Syndicate (35-38) in Stromgarde's ruins, the west of the highlands. Great XP if you have a group for it: the route passes Stromgarde on its way to the inner circle."] = "",

	-- Step 57: Drywhisker Gorge
	["North-east of Hammerfall the Drywhisker kobolds mine the gorge; the Kobolds at the mouth and the Diggers and Surveyors deeper in all drop the Motes of Myzrael.\nCareful: Every kobold type runs off for help when low on health (Kobolds at 30%, Surveyors and Diggers at 15%), which can pull more of them."] = "",

	-- Step 58: Iridescent Shards
	-- {object:2701} Iridescent Shards
	["The {object:2701} lie at the far end of the gorge."] = "{object:2701}은(는) 골짜기 맨 끝에 있습니다.",

	-- Step 59: The Stone of East Binding
	-- {object:2691} Stone of East Binding
	["The {object:2691}"] = "{object:2691}",
	-- {object:180105} Circle of Binding · {area:321} Hammerfall
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile · Thundering Exiles = {npc:2762} Thundering Exile · Cresting Exiles = {npc:2761} Cresting Exile
	["Each {object:180105} is a ring of standing stones; the key sits on the stone at its heart. The eastern circle is on the hills north-west of {area:321}.\nCareful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East."] = "",

	-- Step 60: Witherbark Village
	["South of Hammerfall, the Witherbark trolls hold the village in the hills. Axe Throwers guard the outer huts; the Witch Doctors and Headhunters hold the heart of the village. Careful: All three troll types flee for help at 15% health, which can pull more trolls from the nearby camps."] = "",

	-- Step 61: Skonk
	-- {item:213422} Illegible Recipe · {npc:217300} Skonk · {area:317} Witherbark Village
	["Only if an {item:213422} dropped from the Boulderfist ogres: {npc:217300} stands on the hill south-west of {area:317} and opens an optional follow-up for the loop ahead."] = "",
	-- {npc:217300} Skonk · {item:213526} Hybrid Haunch · {item:213527} Smuggler's Spice Blend · {area:327} Faldir's Cove
	["{npc:217300}: {item:213526} north of West Binding and {item:213527} at {area:327}"] = "",

	-- Step 62: Skonk: A Quick Grocery Run
	-- {item:213422} Illegible Recipe · {npc:217300} Skonk
	["If you already handed the {item:213422} to {npc:217300}, pick up his optional shopping list for the loop ahead."] = "",

	-- Step 63: Highland raptors and Plains Creepers
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["Highland raptors and Plains Creepers"] = "",
	-- {area:321} Hammerfall
	-- plural, as words: Highland Striders = {npc:2559} Highland Strider · Plains Creepers = {npc:2563} Plains Creeper
	["On the way back north, Highland Striders roam the hills all around {area:321} and drop the eyes, and south of it the Plains Creepers (32-33) spin their webs in the grass; they carry the spidersilk."] = "",
	-- {item:278225} Surgical Spidersilk
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["{item:278225}, from Plains Creepers"] = "",

	-- Step 64: Hammerfall
	-- {area:321} Hammerfall
	["Back north to {area:321}: the doctor stands at the south gate."] = "북쪽 {area:321}(으)로 돌아가세요. 의사는 남쪽 관문에 서 있습니다.",
	-- {npc:12920} Doctor Gregory Victor
	["{npc:12920}, at the south gate"] = "",
	-- {npc:2706} Tor'gan · {area:313} Northfold Manor
	["{npc:2706}: {area:313} sits right beside the western circle on the loop ahead"] = "",

	-- Step 65: The Stone of Outer Binding
	-- {object:2690} Stone of Outer Binding
	["The {object:2690}"] = "{object:2690}",
	["Head west; the outer circle stands in the middle of the highlands."] = "",

	-- Step 66: Circle of West Binding
	-- {area:1057} Thoradin's Wall
	["The western circle is near {area:1057}, north-west of the outer one."] = "",

	-- Step 67: Wild Gryphon
	-- {area:1057} Thoradin's Wall · {npc:2347} Wild Gryphon · {npc:217300} Skonk · {item:213526} Hybrid Haunch
	["Optional: just north of the western circle on the ridge above {area:1057}, kill a {npc:2347} (40) for {npc:217300}'s {item:213526}."] = "",
	-- {item:213526} Hybrid Haunch · {npc:2347} Wild Gryphon
	["{item:213526}, from {npc:2347}"] = "",

	-- Step 68: Northfold Manor
	-- {area:313} Northfold Manor · {npc:2706} Tor'gan
	-- plural, as words: Bloodstone Amulets = {item:4495} Bloodstone Amulet
	["Just east of the western circle, Syndicate Highwaymen and Mercenaries (30-33) hold {area:313}: loot ten Bloodstone Amulets for {npc:2706} before heading south to the inner circle."] = "",
	-- {item:4495} Bloodstone Amulet
	["{item:4495}, from Northfold Manor Syndicate"] = "",

	-- Step 69: The Stone of Inner Binding
	-- {object:2702} Stone of Inner Binding
	["The {object:2702}"] = "{object:2702}",
	-- {area:313} Northfold Manor
	["The inner circle lies south of {area:313}, east of Stromgarde."] = "",
	-- {area:321} Hammerfall
	["The stone's next task needs Fozruk, a level 42 elite who roams west of {area:321}: leave it."] = "",

	-- Step 70: Boulderfist Hall
	-- {area:316} Boulderfist Hall
	["South-east to {area:316}: the Brutes camp outside and the Magus stand among them. Pull them one at a time."] = "",

	-- Step 71: Fleshstalker raptors
	["Fleshstalker raptors"] = "식인 고원랩터",
	-- {area:316} Boulderfist Hall
	-- plural, as words: Highland Fleshstalkers = {npc:2561} Highland Fleshstalker
	["Highland Fleshstalkers (36-37) hunt the southern highlands, a pack north of {area:316} and another on the plain to its west. Pull them one at a time."] = "식인 고원랩터(36-37)는 고원 남부에서 사냥합니다. 한 무리는 {area:316} 북쪽에, 다른 무리는 그 서쪽 평원에 있습니다. 한 번에 한 마리씩 끌어오세요.",

	-- Step 72: Go'shek Farm
	["Go'shek Farm"] = "",
	-- {npc:2733} Apothecary Jorell · {npc:217300} Skonk · {area:321} Hammerfall · {item:278462} Packaged Tonics
	["{npc:2733}'s lab shack stands at Go'shek Farm, north-east of {npc:217300} on the way back to {area:321}; the case of {item:278462} is inside."] = "",

	-- Step 73: Dabyrie's Farmstead
	-- {area:321} Hammerfall · {npc:4480} Kenata Dabyrie · {npc:4481} Marcel Dabyrie · {npc:4479} Fardel Dabyrie · {area:315} Dabyrie's Farmstead · {npc:4486} Genavie Callow · {zone:1458} Undercity
	["Just north of Go'shek Farm along the road back to {area:321}, kill {npc:4480} (35), {npc:4481} (34) and {npc:4479} (33) at {area:315} for {npc:4486} in the {zone:1458}."] = "",

	-- Step 74: Back to Hammerfall
	-- {area:321} Hammerfall
	["Back to {area:321}"] = "{area:321}(으)로 돌아가기",
	-- {area:321} Hammerfall
	["Back north-east to {area:321}."] = "북동쪽 {area:321}(으)로 돌아가세요.",
	-- {npc:2706} Tor'gan · {quest:671} Foul Magics · {area:313} Northfold Manor
	["{npc:2706}: {quest:671} from {area:313}"] = "",
	-- {npc:2792} Gor'mul
	["{npc:2792}, by the gate"] = "{npc:2792}, 성문 옆",

	-- Step 75: Undercity: To Steal From Thieves
	-- {area:1497} Undercity · {npc:4486} Genavie Callow · {area:321} Hammerfall
	["Quick flight to {area:1497} to turn in the Dabyrie heads to {npc:4486} right beside the bat handler while the quest still pays full XP, then fly straight back to {area:321}."] = "",
	-- {area:321} Hammerfall
	["{area:321} flight master"] = "",
	-- {npc:4486} Genavie Callow
	["{npc:4486}, right beside the bat handler"] = "",

	-- Step 76: No Honor Among Thieves
	-- {npc:215655} Illari Duskfeather · {object:423569} Dropped Pouch (no name in this language: may be words) · {item:212347} Illari's Key · {object:418855} Illari's Loot Cache (no name in this language: may be words)
	["South-east of Hammerfall on the eastern coast, speak with {npc:215655} (40) by the small farm to fight her for her {object:423569} and {item:212347}, then open {object:418855} right beside her."] = "",
	-- {item:212347} Illari's Key · {npc:215655} Illari Duskfeather · {object:423569} Dropped Pouch (no name in this language: may be words)
	["{item:212347}, from {npc:215655}'s {object:423569}"] = "",

	-- Step 77: Boulderfist quests for a group
	["Boulderfist quests for a group"] = "",
	-- {npc:2771} Drum Fel · {quest:678} Call to Arms · {npc:2772} Korin Fel · {quest:680} The Real Threat
	["{npc:2771}'s next {quest:678} and {npc:2772}'s {quest:680} are the elite ogres (38-40) in Stromgarde's ogre quarter, on the same group trip as the Sigil."] = "",
	-- {npc:2772} Korin Fel
	["{npc:2772}, beside him"] = "{npc:2772}, 그의 옆",

	-- Step 78: Stromgarde: Sigil of Strom
	-- {quest:639} Sigil of Strom
	["Stromgarde: {quest:639}"] = "",
	["West of the inner circle, Stromgarde's ruins: the Syndicate hold the east half (the Sigil drops from their Conjurors, Prowlers and Magi)."] = "",

	-- Step 79: Stromgarde: Boulderfist
	["Stromgarde: Boulderfist"] = "",
	-- {area:325} Tower of Arathor · {npc:2773} Or'Kalar
	-- plural, as words: Boulderfist Lords = {npc:2571} Boulderfist Lord
	["In Stromgarde's western ogre quarter by the {area:325}: kill Boulderfist Lords and Magi (38-40, elite) and {npc:2773} in one of the roofless houses beside the tower. Skip solo."] = "",

	-- Step 80: Faldir's Cove
	-- {npc:2766} Lolo the Lookout
	["Head south to the goblins' cove on the southern coast. {npc:2766} keeps watch on the cliff above it."] = "",
	-- {npc:2779} Prince Nazjak
	["Deep Sea Salvage and Drowned Sorrows (level 39-41 naga and {npc:2779} around the wrecks) are skipped here so the route stays on-level without grinding."] = "",

	-- Step 81: Professor Phizzlethorpe
	["Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming."] = "",

	-- Step 83: The Drowned Reef: Elven Gems
	-- {item:4493} Elven Gems · {npc:2779} Prince Nazjak
	["Swim west past the wrecks to the outer western sea floor (17.5,88.7 to 17.0,88.5) to gather ten {item:4493} clear of {npc:2779}'s patrol."] = "",
	-- {npc:2779} Prince Nazjak
	["Underwater, outer western sea floor clear of {npc:2779}"] = "",

	-- Step 84: Faldir's Cove
	-- {npc:2487} Fleet Master Seahorn · {area:35} Booty Bay
	["for {npc:2487} in {area:35}, around level 41"] = "",
	-- {area:880} Thandol Span · {zone:1437} Wetlands · {zone:1418} Badlands
	["The next guide crosses the {area:880} into the {zone:1437} and heads for the {zone:1418}."] = "",

	-- Step 85: The Drowned Reef: Smuggler's Spice Blend
	-- {npc:2779} Prince Nazjak · {npc:217300} Skonk · {item:213527} Smuggler's Spice Blend
	["Optional: approach from the western reef edge clear of {npc:2779}'s patrol, then swim down among the sunken wrecks for {npc:217300}'s {item:213527}. Careful: watch your breath while diving in the wrecks."] = "",

	-- Step 86: Skonk: Taste Testing
	-- {area:327} Faldir's Cove · {npc:217300} Skonk · {area:880} Thandol Span
	["Optional: head north-east out of {area:327} to {npc:217300}'s hill to hand in his ingredients and taste his stew before heading south-west to the {area:880}."] = "",

	-- Step 88: Back to Hammerfall: Sigil of Strom
	-- {area:321} Hammerfall · {quest:639} Sigil of Strom
	["Back to {area:321}: {quest:639}"] = "",
	-- {area:321} Hammerfall · {area:880} Thandol Span
	["Only if you ran Stromgarde with a group: back to {area:321} for its hand-ins, then on to the {area:880}."] = "",

	-- Step 89: Back to Hammerfall: Call to Arms
	-- {area:321} Hammerfall · {quest:679} Call to Arms
	["Back to {area:321}: {quest:679}"] = "",

	-- Step 90: Back to Hammerfall: The Real Threat
	-- {area:321} Hammerfall · {quest:680} The Real Threat
	["Back to {area:321}: {quest:680}"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east along the foothills to {area:272}: everything from the first loop is handed in inside the inn."] = "산기슭을 따라 다시 동쪽의 {area:272}(으)로 가세요. 첫 번째 경로의 퀘스트는 모두 여관 안에서 제출합니다.",
	-- ["Follow the road north out of {area:272} into the Alterac foothills: {quest:535} waits by the Syndicate camp. He offers his errand only while you carry {npc:2229}'s Infiltration: hand him the stout at once, and his reward is the Syndicate Missive Krusk wants. A missive from the Syndicate here does the same: with one in your bags the guide passes {quest:535}."] = "{area:272}에서 길을 따라 북쪽으로 알터랙 산기슭에 들어가세요. {quest:535}은(는) 비밀결사 야영지 옆에서 기다립니다. 그는 {npc:2229}의 잠입 퀘스트를 가지고 있을 때만 심부름을 줍니다. 곧바로 흑맥주를 건네면 그 보상이 크루스크가 원하는 비밀결사 명령서입니다. 이곳 비밀결사에게서 얻은 명령서도 마찬가지입니다. 가방에 하나 있으면 가이드가 {quest:535}을(를) 건너뜁니다.",
	-- ["From the south, walk up into the camp below the violet dome of {area:279}. {npc:2411}, {npc:2412} and {npc:2413} (33-34) stand together in the camp, {npc:2414} (35) a little west of them; each carries one Bloodstone piece. The Shield Guards and Theurgists (31-33) around them drop the Worn Stone Tokens: the ones on the camp's west side are furthest from the Guard's road.\nCareful: Kirin Tor Guards (55) attack the Horde on sight, and one of them patrols the road that comes down into the camp from the north-east and walks right up to the traitors: he has killed many players here. Watch for him, let him walk back up the road, then pull the traitors. Many of the camp's guards stand in linked pairs and others patrol alone. Arcane Sentries (55, elite) and Kirin Tor Enforcers (55) stand around the violet dome itself: keep to the camp below the rim."] = "남쪽에서 {area:279}의 보랏빛 돔 아래 야영지로 올라가세요. {npc:2411}, {npc:2412}, {npc:2413}(33-34)은(는) 야영지에 함께 서 있고, {npc:2414}(35)은(는) 그 조금 서쪽에 있습니다. 각자 혈석 조각을 하나씩 가지고 있습니다. 주변의 방패 경비병과 마법사(31-33)는 닳아해진 징표의 돌을 떨어뜨립니다. 야영지 서쪽의 것들이 경비병의 길에서 가장 멉니다.\n주의: 키린 토 경비병(55)은 호드를 보자마자 공격하며, 그중 하나는 북동쪽에서 야영지로 내려오는 길을 순찰하다가 배신자들 바로 앞까지 옵니다. 이곳에서 많은 플레이어를 죽였습니다. 그를 주시하다가 길을 따라 다시 올라가면 배신자들을 끌어오세요. 야영지 경비병 중 다수는 짝지어 서 있고 일부는 혼자 순찰합니다. 비전 파수병(55, 정예)과 키린 토 집행자(55)는 보랏빛 돔 주위에 서 있습니다. 가장자리 아래 야영지에 머무르세요.",
	-- ["Only if {quest:535}'s missive didn't come your way: the Syndicate Footpads and Thieves (32-34) around the camps west of the road carry missives too; about one in three drops one."] = "{quest:535}의 명령서를 얻지 못한 경우에만: 길 서쪽 야영지 주변의 비밀결사대 노상강도와 도둑(32-34)도 명령서를 가지고 있습니다. 약 3마리 중 1마리가 떨어뜨립니다.",
	-- ["The Boulderfist Brutes camp outside the ogres' hall, far south-west of {area:321}; the Magus stand among them. Pull them one at a time."] = "돌주먹일족 투사는 {area:321} 남서쪽 멀리 있는 오우거 전당 밖에 야영하고 있으며, 사제가 그들 사이에 있습니다. 한 번에 하나씩 끌어오세요.",
	-- ["The inner circle lies south of the western circle, east of Stromgarde."] = "안쪽 결속의 원은 서쪽 결속의 원 남쪽, 스트롬가드 동쪽에 있습니다.",
	-- ["The {object:1763} poster by the inn"] = "여관 옆의 {object:1763} 게시판",
	-- ["Underwater"] = "물속",
	-- ["West of the cove the Daggerspine Raiders and Sorceresses (38-40) hold the shore: pull them one at a time. The two wrecks lie in the shallows off it, the charts and logs inside them; the gems lie on the sea floor around the wrecks."] = "만 서쪽 해안은 비수가시일족 침략자와 여마법사(38-40)가 차지하고 있습니다. 한 번에 하나씩 끌어오세요. 난파선 두 척은 앞바다 얕은 물에 있으며, 해도와 항해일지는 그 안에, 보석은 난파선 주변 해저에 있습니다.",
	-- ["West of the inner circle, Stromgarde's ruins: the Syndicate hold the east half (the Sigil drops from their Conjurors, Prowlers and Magi), the Boulderfist the west half by the {area:325} ({npc:2773} waits in one of the roofless houses beside it)."] = "안쪽 성벽 서쪽은 스트롬가드 폐허입니다. 동쪽 절반은 신디케이트가 차지하고 있으며(인장은 신디케이트 요술사, 배회자, 마법사가 떨어뜨립니다), 서쪽 절반은 {area:325} 옆으로 돌주먹일족이 차지하고 있습니다({npc:2773}은(는) 그 옆 지붕 없는 집 중 하나에서 기다립니다).",
	-- ["Worn Stone Tokens, from the Shield Guards and Theurgists on the camp's west side"] = "야영지 서쪽의 방패 경비병과 마법사에게서 얻는 닳아해진 징표의 돌",
	-- ["{area:328}: kill these as you meet them"] = "{area:328}: 만나는 대로 처치하세요",
	-- ["{item:3703}, for {npc:2333}"] = "{npc:2333}에게 줄 {item:3703}",
	-- ["{npc:12920}, at the south gate. If he won't take the silk, another player may be running Triage: wait a few minutes and talk to him again."] = "{npc:12920}, 남쪽 관문. 비단을 받지 않으면 다른 플레이어가 '환자 분류'를 진행 중일 수 있습니다. 몇 분 기다렸다가 다시 말을 거세요.",
	-- ["{npc:2229}, {npc:2410} and {npc:2437} are inside the inn; {npc:2770} stands outside it."] = "{npc:2229}, {npc:2410}, {npc:2437}은(는) 여관 안에 있고, {npc:2770}은(는) 여관 밖에 서 있습니다.",
}
