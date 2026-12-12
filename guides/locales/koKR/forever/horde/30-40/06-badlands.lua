-- Korean (koKR): the guide forever/horde/30-40/06-badlands (forever/horde/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Into the Badlands
	-- {zone:1418} Badlands
	["Into the {zone:1418}"] = "{zone:1418}(으)로",
	-- {object:2673} Thandol Span · {zone:1437} Wetlands · {object:1668} Dun Algaz · {zone:1432} Loch Modan · {area:144} Thelsamar · {zone:1418} Badlands · {area:1877} Valley of Fangs
	["Head for the {object:2673}, the great bridge at Arathi's southern edge, cross it and follow the road south through the {zone:1437} to the {object:1668} tunnel into {zone:1432}. {area:144}, the dwarf town on the road in the middle of {zone:1432}, has guards who attack the Horde: leave the road before it and pass the town on the hills to its west. The road leaves {zone:1432} to the south into the {zone:1418}; follow it to the goblin camp in the {area:1877}."] = "",

	-- Step 2: Valley of Fangs
	-- {quest:1106} Martek the Exiled · {area:439} Shimmering Flats
	["{quest:1106}: Fizzle's letter from the {area:439}"] = "{quest:1106}: {area:439}에서 받은 피즐의 편지",

	-- Step 3: Rigglefuzz: Pearl Diving
	-- {npc:2817} Rigglefuzz
	-- plural, as words: Blue Pearls = {item:4611} Blue Pearl · Giant Clams = {object:2744} Giant Clam
	["{npc:2817} buys nine Blue Pearls (Giant Clams on the sea floor, or the Auction House): this step shows only when you carry them."] = "",
	-- {item:4611} Blue Pearl
	["{item:4611}, in your bags"] = "",

	-- Step 4: The Dustbowl
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {area:1878} The Dustbowl
	["Head west along the road towards {area:340}; {npc:2921}'s camp sits in the {area:1878} halfway there."] = "",

	-- Step 5: Lotwil Veriatus: Coolant Heads Prevail
	-- {npc:2921} Lotwil Veriatus · {item:3829} Frost Oil · {skill:171} Alchemy
	["{npc:2921} wants a {item:3829} ({skill:171} or the Auction House): this step shows only when you carry one."] = "",
	-- {item:3829} Frost Oil
	["{item:3829}, in your bags"] = "",

	-- Step 6: Lotwil Veriatus: Gyro... What?
	-- {item:4389} Gyrochronatom · {skill:202} Engineering
	["Then a {item:4389} ({skill:202}, or the engineering supply vendors): this step shows only when you carry one."] = "",
	-- {item:4389} Gyrochronatom
	["{item:4389}, in your bags"] = "",

	-- Step 7: Lucien Tosselwrench: Liquid Stone
	-- {npc:2921} Lotwil Veriatus · {item:929} Healing Potion · {item:3823} Lesser Invisibility Potion · {skill:171} Alchemy
	["Lucien, beside {npc:2921}, wants a {item:929} and a {item:3823} ({skill:171} or the Auction House): this step shows only when you carry both."] = "",
	-- {item:929} Healing Potion
	["{item:929}, in your bags"] = "",
	-- {item:3823} Lesser Invisibility Potion
	["{item:3823}, in your bags"] = "",

	-- Step 8: Kargath
	-- {area:340} Kargath · {quest:1418} Neeka Bloodscar
	["{area:340} is the Horde fortress built into the cliffs at the zone's western edge. {quest:1418} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "",
	-- {quest:1418} Neeka Bloodscar · {area:75} Stonard
	["{quest:1418}: from Helgrum in {area:75}"] = "",
	-- {area:75} Stonard
	["for Helgrum in {area:75}, around level 42"] = "42레벨쯤 {area:75}의 헬그럼에게",
	-- {npc:6868} Jarkal Mossmeld
	["{npc:6868}, inside"] = "{npc:6868}, 내부",
	-- {npc:269647} Mus'hale · {area:345} Agmond's End
	["{npc:269647}: Dustbelcher ogres east of {area:345}"] = "",

	-- Step 9: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "하급 바위 정령",
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {npc:6868} Jarkal Mossmeld
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard
	["The small elementals (37-38) drift across the western flats between {area:340} and {npc:2921}'s camp (15.1,37.6 to 17.5,38.8), clear of the bigger Rock Elementals further east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "",

	-- Step 11: Badlands: kill these as you meet them
	-- {zone:1418} Badlands
	["{zone:1418}: kill these as you meet them"] = "",
	-- {area:1878} The Dustbowl · {area:1877} Valley of Fangs · {zone:1418} Badlands
	-- plural, as words: Crag Coyotes = {npc:2727} Crag Coyote · Starving Buzzards = {npc:2829} Starving Buzzard · Malevolent Mirages = {npc:269756} Malevolent Mirage
	["Crag Coyotes (35-36) and Starving Buzzards (35-39) roam the central plains south-east of the {area:1878} and the eastern hills north-east of the {area:1877}. Coyotes drop both jawbones and fangs; Buzzards drop gizzards and wings. Careful: Malevolent Mirages (42, elite) and Zaricotl (55, rare buzzard) roam further across the {zone:1418}: keep away if you see them."] = "",

	-- Step 12: Supplies and Studies
	-- {area:1877} Valley of Fangs · {item:278515} Mus'hale's Stolen Supplies
	-- plural, as words: Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["South-east of the {area:1877}, Dustbelcher Ogres (38-39) camp in the canyon: kill them for {item:278515} and take rubbings from the stone etchings nearby."] = "",

	-- Step 13: Valley of Fangs: Barbecued Buzzard Wings
	-- {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {area:340} Kargath
	-- plural, as words: Buzzard Wings = {item:3404} Buzzard Wing
	["Stop at {npc:2817} in the {area:1877} to hand in his Buzzard Wings before turning in at {area:340}."] = "",

	-- Step 14: Kargath: coyotes and ogres
	-- {area:340} Kargath
	["{area:340}: coyotes and ogres"] = "",
	-- {area:340} Kargath · {npc:5394} Neeka Bloodscar · {npc:6868} Jarkal Mossmeld · {npc:269647} Mus'hale
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Head west back to {area:340} for {npc:5394} (upstairs on {area:340}'s upper level), {npc:6868} and {npc:269647} so you reach level 38+ before tackling the Rock Elementals and Stonevault troggs."] = "",
	-- {npc:5394} Neeka Bloodscar
	["{npc:5394}, upstairs"] = "",

	-- Step 15: Rock Elementals
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Rock Elementals"] = "바위 정령",
	-- {area:345} Agmond's End
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Malevolent Mirages = {npc:269756} Malevolent Mirage
	["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "",

	-- Step 16: Agmond's End
	-- {area:345} Agmond's End · {area:1517} Uldaman
	["Theldurin sits among the dwarven ruins at {area:345}, just east of the elementals. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "",

	-- Step 17: Stonevault troggs
	["Stonevault troggs"] = "바위동굴일족 트로그",
	-- {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["The Stonevault Bonesnappers (39-40) dig along the southern canyon north of {area:345}, clear of Anathemus (45, rare)."] = "",

	-- Step 18: Valley of Fangs
	-- {area:1877} Valley of Fangs · {npc:4618} Martek the Exiled
	["Back north to the {area:1877} for {npc:4618}."] = "",
	-- {area:2240} Mirage Raceway · {area:484} Freewind Post · {zone:1446} Tanaris
	["for Fizzle at the {area:2240}, on the way from {area:484} to {zone:1446} around level 43"] = "",

	-- Step 19: Ancient Chest
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Keep north on the road to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "길을 따라 계속 북쪽으로 {zone:1418} 북부의 {area:1517} 입구까지 가십시오. 상자는 동굴 입구 바로 안쪽에 있습니다. {npc:2932}와(과) 흑요석 골렘(38)이 그 옆에 서 있고 어둠괴철로단 굴착꾼(35-36)이 터널에서 일하며, 모두 정예입니다. 파티와 함께 움직이십시오.",
	["Below ground"] = "지하",

	-- Step 20: Agmond's End
	-- {area:1877} Valley of Fangs
	["Head back south down the road, past the {area:1877}."] = "",

	-- Step 21: The Dustbowl
	-- {npc:2921} Lotwil Veriatus · {quest:711} Study of the Elements: Rock · {area:340} Kargath · {object:3202} Grom'gol
	["North-west across the basin to {npc:2921}'s camp for {quest:711}, then head west back to {area:340}: the next guide flies from {area:340} to {object:3202}."] = "",
	-- {npc:2921} Lotwil Veriatus · {area:340} Kargath · {object:3202} Grom'gol
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it. The next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Keep north on the road; the chest lies in the {area:1517} dig site, at the foot of the ruins north-west of the road."] = "길을 따라 계속 북쪽으로 가세요. 상자는 길 북서쪽 폐허 기슭의 {area:1517} 발굴지에 있습니다.",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth.\nCareful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time. The Buzzards (37) you kill later for {npc:2817}'s wings drop gizzards too, more rarely."] = "덩치큰 바위산코요테와 거대한 대머리수리는 {area:1878} 남쪽 분지를 돌아다닙니다. 코요테는 턱뼈와 송곳니를 모두 떨어뜨리고, 거대한 대머리수리는 모래주머니를 떨어뜨립니다. 주의: 사악한 신기루(42, 정예)가 {zone:1418}을(를) 떠돌아다니니 멀리 피하세요.\n주의: 거대한 대머리수리는 39-41레벨이라 41레벨은 39레벨인 당신보다 2레벨 높습니다. 39와 40레벨을 골라 한 마리씩 끌어오세요. 나중에 {npc:2817}의 날개를 위해 잡는 대머리수리(37)도 드물게 모래주머니를 떨어뜨립니다.",
	-- ["Theldurin sits among the dwarven ruins at {area:345}, south of the {area:1877}."] = "텔두린은 {area:1877} 남쪽, {area:345}의 드워프 폐허 사이에 앉아 있습니다.",
	-- ["{npc:2920}: only if you carry {item:2868} ({skill:164} or the Auction House)"] = "{npc:2920}: {item:2868}을(를) 가지고 있을 때만({skill:164} 또는 경매장)",
}
