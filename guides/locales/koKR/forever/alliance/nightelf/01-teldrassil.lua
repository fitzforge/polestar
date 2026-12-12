-- Korean (koKR): the guide forever/alliance/nightelf/01-teldrassil (forever/alliance/nightelf/01-teldrassil.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Aldrassil
	-- {area:256} Aldrassil · {area:188} Shadowglen
	["You start at the foot of {area:256}, the great tree of {area:188}."] = "{area:188}의 거대한 나무 {area:256} 아래에서 시작합니다.",
	-- {npc:2077} Melithar Staghelm
	["{npc:2077}, by the path"] = "길가의 {npc:2077}",
	-- {npc:1992} Tarindrella
	["{npc:1992}, south of the tree"] = "나무 남쪽의 {npc:1992}",

	-- Step 2: Shadowglen: kill these as you meet them
	-- {area:188} Shadowglen
	["{area:188}: kill these as you meet them"] = "{area:188}: 만나는 대로 처치하세요",
	-- {area:256} Aldrassil
	-- plural, as words: Young Nightsabers = {npc:2031} Young Nightsaber · Young Thistle Boars = {npc:1984} Young Thistle Boar · Grells = {npc:1988} Grell
	["Young Nightsabers and Young Thistle Boars (level 1-2) roam around {area:256}: kill them first before heading west into the Grells."] = "",

	-- Step 3: The grells west of the tree
	["The grells west of the tree"] = "나무 서쪽의 그렐",
	-- {item:3297} Fel Moss · {npc:1989} Grellkin
	-- plural, as words: Grells = {npc:1988} Grell · Gnarlpine Totems = {item:279082} Gnarlpine Totem
	-- was: ["Grells (level 2-3) carry {item:3297} in the woods west of the tree, by the totems. The {npc:1989} further north are level 3-4: the Grells by the totems are enough."] = "나무 서쪽 숲, 토템 옆의 그렐(2-3레벨)이 {item:3297}을(를) 지니고 있습니다. 더 북쪽의 {npc:1989}은(는) 3-4레벨이니, 토템 옆의 그렐만으로 충분합니다."
	["Grells (level 2-3) carry {item:3297} in the woods west of the tree, by the Gnarlpine Totems. The {npc:1989} further north are level 3-4: the Grells by the totems are enough."] = "",

	-- Step 4: Back at Aldrassil
	-- {area:256} Aldrassil
	["Back at {area:256}"] = "{area:256}(으)로 돌아가기",
	-- {npc:3595} Shanda · {quest:97979} The Goddess Provides · {spell:1259799} Elune's Light · {spell:20580} Shadowmeld
	["{npc:3595}'s quest, {quest:97979}, asks for the two night elf racial spells, {spell:1259799} and {spell:20580}, once each; both are in the spellbook (P)."] = "",
	-- {npc:2079} Conservator Ilthalaine · {npc:3596} Ayanna Everstride
	["{npc:2079}: a sigil for {npc:3596}"] = "{npc:2079}: {npc:3596}에게 줄 문장",
	-- {npc:2082} Gilshalan Windwalker
	["{npc:2082}, on the tree's ramp"] = "나무 경사로의 {npc:2082}",
	-- {npc:3595} Shanda
	["{npc:3595}: in at the tree's front entrance and up the ramp; upstairs"] = "",
	-- {quest:97979} The Goddess Provides · {spell:1259799} Elune's Light · {spell:20580} Shadowmeld · {npc:3595} Shanda
	["{quest:97979}: cast {spell:1259799} and {spell:20580}, then hand it back to {npc:3595}"] = "{quest:97979}: {spell:1259799}와(과) {spell:20580}을(를) 시전한 뒤 {npc:3595}에게 완료하세요",
	-- {npc:8583} Dirania Silvershine
	["{npc:8583}, east of the tree"] = "나무 동쪽의 {npc:8583}",

	-- Step 5: North to Shadowthread Cave
	-- {area:257} Shadowthread Cave
	["North to {area:257}"] = "북쪽 {area:257}(으)로",
	-- {area:256} Aldrassil · {npc:1994} Githyiss the Vile · {npc:8584} Iverron
	-- plural, as words: Mangy Nightsabers = {npc:2032} Mangy Nightsaber · Thistle Boars = {npc:1985} Thistle Boar
	["Mangy Nightsabers and Thistle Boars roam north of {area:256}, on the way to the cave. {npc:1994} sits deep inside. {npc:8584} waits in the trees west of the cave mouth."] = "병든 흑호와 엉겅퀴멧돼지가 동굴로 가는 길인 {area:256} 북쪽에 돌아다닙니다. {npc:1994}은(는) 동굴 깊숙이 있습니다. {npc:8584}은(는) 동굴 입구 서쪽 나무 사이에서 기다립니다.",
	-- plural, as words: Webwood Spiders = {npc:1986} Webwood Spider
	["Webwood Spiders; below ground"] = "",

	-- Step 6: Aldrassil
	-- {area:256} Aldrassil · {npc:3593} Alyissia · {npc:3594} Frahun Shadewhisper · {npc:3595} Shanda · {npc:3596} Ayanna Everstride · {npc:3597} Mardant Strongoak
	["The trainers stand upstairs inside {area:256}, along the ramp that winds up the tree: {npc:3593} and {npc:3594} on the first level, {npc:3595} above them, {npc:3596} and {npc:3597} at the top. The arrow cannot tell the levels apart."] = "",
	-- {npc:3593} Alyissia
	["{npc:3593}, the warrior trainer; inside"] = "전사 상급자 {npc:3593}, 안",
	-- {npc:3596} Ayanna Everstride
	["{npc:3596}, the hunter trainer"] = "사냥꾼 상급자 {npc:3596}",
	-- {npc:3594} Frahun Shadewhisper
	["{npc:3594}, the rogue trainer"] = "도적 상급자 {npc:3594}",
	-- {npc:3595} Shanda
	["{npc:3595}, the priest trainer: in at the tree's front entrance and up the ramp"] = "사제 상급자 {npc:3595}: 나무 정문으로 들어가 경사로를 올라가세요",
	-- {npc:3597} Mardant Strongoak · {area:256} Aldrassil
	["{npc:3597}, the druid trainer at {area:256}"] = "{area:256}의 드루이드 상급자 {npc:3597}",

	-- Step 7: Webwood Egg and the antidote
	-- {quest:917} Webwood Egg
	["{quest:917} and the antidote"] = "{quest:917}와(과) 해독제",
	-- {object:4406} Webwood Eggs · {area:257} Shadowthread Cave · {area:256} Aldrassil
	-- plural, as words: Hyacinth Mushrooms = {item:10639} Hyacinth Mushroom · Grells = {npc:1988} Grell
	["The {object:4406} lie at the back of {area:257}: take the central path, then left where it splits, up to the high ledge. Hyacinth Mushrooms drop from Grells, Moonpetal Lilies grow by the ponds north of {area:256}."] = "{object:4406}은(는) {area:257} 안쪽에 있습니다. 가운데 길로 가다가 갈림길에서 왼쪽으로 높은 바위턱까지 오르세요. {item:10639}은(는) 그렐이 떨어뜨리고, 달봉우리 백합은 {area:256} 북쪽 연못가에 자랍니다.",
	-- plural, as words: Grells = {npc:1988} Grell
	["Grells"] = "",

	-- Step 9: Shadowglen
	["Below ground"] = "지하",
	-- {quest:97236} Fang of Githyiss
	["{quest:97236}; below ground"] = "",

	-- Step 10: Aldrassil
	-- {npc:3514} Tenaron Stormgrip
	["{npc:3514}, at the top of the tree"] = "나무 꼭대기의 {npc:3514}",

	-- Step 11: The moonwell
	["The moonwell"] = "달샘",
	-- {area:256} Aldrassil
	["The moonwell sits north of {area:256}."] = "",
	-- {item:5185} Crystal Phial
	["Use the {item:5185} at the moonwell"] = "달샘에서 {item:5185}을(를) 사용하세요",

	-- Step 12: Tenaron Stormgrip
	-- {area:256} Aldrassil · {object:654846} Lost Journal
	["Back to the top of {area:256}. The {object:654846} lies beside him."] = "{area:256} 꼭대기로 돌아가세요. {object:654846}은(는) 그 옆에 있습니다.",
	["Upstairs"] = "위층",
	-- {object:654846} Lost Journal
	["{object:654846}, upstairs"] = "",
	-- {npc:3595} Shanda · {area:256} Aldrassil · {npc:3600} Laurna Morninglight · {area:186} Dolanaar
	["{npc:3595}, the priest trainer, on the second level of {area:256} on the way down: {npc:3600} in {area:186} takes it"] = "내려가는 길에 {area:256} 2층의 사제 상급자 {npc:3595}: {area:186}의 {npc:3600}에게 가져가세요",

	-- Step 13: Iverron's Antidote
	-- {npc:8583} Dirania Silvershine · {area:256} Aldrassil · {npc:8584} Iverron
	["Take the antidote from {npc:8583} at the foot of {area:256} only now, on the way down: it lasts five minutes. {npc:8584} waits north-west, by the cave: go straight on to him."] = "",

	-- Step 14: Porthannius
	-- {area:188} Shadowglen · {area:256} Aldrassil · {npc:6780} Porthannius · {area:186} Dolanaar
	["Leave {area:188} by the path south-east of {area:256}: {npc:6780} stands beside it, where it goes down towards the road to {area:186}."] = "{area:256} 남동쪽 길로 {area:188}을(를) 떠나세요. {area:186}(으)로 가는 길로 내려가는 곳에 {npc:6780}이(가) 서 있습니다.",

	-- Step 15: Zenn Foulhoof
	-- {area:188} Shadowglen · {npc:2150} Zenn Foulhoof · {area:186} Dolanaar
	["Follow the road south-west out of {area:188}. {npc:2150} sits beside it just east of {area:186}."] = "{area:188}에서 남서쪽 길을 따라가세요. {npc:2150}은(는) {area:186} 바로 동쪽 길가에 앉아 있습니다.",

	-- Step 16: Dolanaar
	-- {npc:265811} Lyreena Duskblade
	["{npc:265811}, by the campfire"] = "모닥불 옆의 {npc:265811}",

	-- Step 17: The Great Outdoors
	-- {npc:265811} Lyreena Duskblade · {npc:6286} Zarrin · {skill:129} First Aid · {npc:6094} Byancie · {zone:1457} Darnassus · {area:442} Auberdine
	["With a profession learned, {npc:265811} also offers its Camping 101, which its trainer takes: alchemy and herbalism beside {npc:6286}, {skill:129} with {npc:6094} in the inn, skinning and leatherworking at the Maneweavers' camp on the road west, fishing and tailoring in {zone:1457}, enchanting north of the city, blacksmithing, mining and engineering in {area:442}."] = "전문 기술을 배웠다면 {npc:265811}도 해당 야영 101을 주며, 그 상급자가 받습니다: 연금술과 약초채집은 {npc:6286} 옆, {skill:129}은(는) 여관의 {npc:6094}, 무두질과 가죽세공은 서쪽 길의 갈기잣기 야영지, 낚시와 재봉술은 {zone:1457}, 마법부여는 도시 북쪽, 대장기술, 채광, 기계공학은 {area:442}.",
	-- {npc:265811} Lyreena Duskblade · {spell:1229451} Boosted Rest
	["/sit by {npc:265811}'s campfire until you get {spell:1229451}"] = "{spell:1229451}을(를) 얻을 때까지 {npc:265811}의 모닥불 옆에서 /앉기 하세요",

	-- Step 18: Camping 101: Alchemy
	-- {npc:3603} Cyndra Kindwhisper · {skill:171} Alchemy
	["{npc:3603} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:171} 숙련도가 20이 되면 {npc:3603}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:3603} Cyndra Kindwhisper · {npc:6286} Zarrin
	["{npc:265811}: for {npc:3603}, beside {npc:6286}"] = "{npc:265811}: {npc:6286} 옆의 {npc:3603}에게",

	-- Step 19: Camping 101: Herbalism
	-- {npc:3604} Malorne Bladeleaf · {skill:182} Herbalism
	["{npc:3604} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} 숙련도가 20이 되면 {npc:3604}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:3604} Malorne Bladeleaf · {npc:6286} Zarrin
	["{npc:265811}: for {npc:3604}, beside {npc:6286}"] = "{npc:265811}: {npc:6286} 옆의 {npc:3604}에게",

	-- Step 20: Camping 101: First Aid
	-- {npc:6094} Byancie · {skill:129} First Aid
	["{npc:6094} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} 숙련도가 20이 되면 {npc:6094}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:6094} Byancie
	["{npc:265811}: for {npc:6094} in the inn"] = "{npc:265811}: 여관의 {npc:6094}에게",

	-- Step 21: Camping 101: Skinning
	-- {npc:6287} Radnaal Maneweaver · {skill:393} Skinning
	["{npc:6287} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} 숙련도가 20이 되면 {npc:6287}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:6287} Radnaal Maneweaver
	["{npc:265811}: for {npc:6287}, by the road west"] = "{npc:265811}: 서쪽 길가의 {npc:6287}에게",

	-- Step 22: Camping 101: Leatherworking
	-- {npc:3605} Nadyia Maneweaver · {skill:165} Leatherworking
	["{npc:3605} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} 숙련도가 20이 되면 {npc:3605}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:3605} Nadyia Maneweaver
	["{npc:265811}: for {npc:3605}, by the road west"] = "{npc:265811}: 서쪽 길가의 {npc:3605}에게",

	-- Step 23: Camping 101: Fishing
	-- {npc:4156} Astaia · {skill:356} Fishing
	["{npc:4156} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} 숙련도가 20이 되면 {npc:4156}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:4156} Astaia · {zone:1457} Darnassus
	["{npc:265811}: for {npc:4156} in {zone:1457}"] = "{npc:265811}: {zone:1457}의 {npc:4156}에게",

	-- Step 24: Camping 101: Tailoring
	-- {npc:11050} Trianna · {skill:197} Tailoring
	["{npc:11050} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} 숙련도가 20이 되면 {npc:11050}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:11050} Trianna · {zone:1457} Darnassus
	["{npc:265811}: for {npc:11050} in {zone:1457}"] = "{npc:265811}: {zone:1457}의 {npc:11050}에게",

	-- Step 25: Camping 101: Enchanting
	-- {npc:3606} Alanna Raveneye · {skill:333} Enchanting
	["{npc:3606} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:333} 숙련도가 20이 되면 {npc:3606}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:3606} Alanna Raveneye · {zone:1457} Darnassus
	["{npc:265811}: for {npc:3606} north of {zone:1457}"] = "{npc:265811}: {zone:1457} 북쪽의 {npc:3606}에게",

	-- Step 26: Camping 101: Blacksmithing
	-- {npc:6300} Elisa Steelhand · {skill:164} Blacksmithing
	["{npc:6300} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} 숙련도가 20이 되면 {npc:6300}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:6300} Elisa Steelhand · {area:442} Auberdine
	["{npc:265811}: for {npc:6300} in {area:442}"] = "{npc:265811}: {area:442}의 {npc:6300}에게",

	-- Step 27: Camping 101: Mining
	-- {npc:6297} Kurdram Stonehammer · {skill:186} Mining
	["{npc:6297} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} 숙련도가 20이 되면 {npc:6297}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:6297} Kurdram Stonehammer · {area:442} Auberdine
	["{npc:265811}: for {npc:6297} in {area:442}"] = "{npc:265811}: {area:442}의 {npc:6297}에게",

	-- Step 28: Camping 101: Engineering
	-- {npc:11037} Jenna Lemkenilli · {skill:202} Engineering
	["{npc:11037} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:202} 숙련도가 20이 되면 {npc:11037}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:265811} Lyreena Duskblade · {npc:11037} Jenna Lemkenilli · {area:442} Auberdine
	["{npc:265811}: for {npc:11037} in {area:442}"] = "{npc:265811}: {area:442}의 {npc:11037}에게",

	-- Step 29: Zarrin
	-- {npc:6286} Zarrin
	["{npc:6286}, south of the inn: Camping 101 asks you to learn it"] = "",

	-- Step 30: Cyndra Kindwhisper
	["talk to the trainer"] = "상급자와 대화하세요",
	-- {npc:3603} Cyndra Kindwhisper · {npc:6286} Zarrin
	["{npc:3603}, beside {npc:6286}"] = "{npc:6286} 옆의 {npc:3603}",

	-- Step 31: Malorne Bladeleaf
	-- {npc:3604} Malorne Bladeleaf · {npc:6286} Zarrin
	["{npc:3604}, beside {npc:6286}"] = "{npc:6286} 옆의 {npc:3604}",

	-- Step 32: Byancie
	-- {npc:6094} Byancie
	["{npc:6094}, in the inn"] = "여관 안의 {npc:6094}",

	-- Step 33: Dolanaar
	-- {quest:5621} Garments of the Moon · {spell:613} Lesser Heal · {npc:3600} Laurna Morninglight
	["Priests: {quest:5621} counts only {spell:613} (Rank 2). {npc:3600} trains priests too: learn it from her now if you have not yet."] = "",
	-- {npc:3515} Corithras Moonrage
	["{npc:3515}, south of the inn"] = "여관 남쪽의 {npc:3515}",
	-- {npc:3608} Aldia
	["{npc:3608}, upstairs"] = "{npc:3608}, 위층",
	-- {npc:3567} Tallonkai Swiftroot
	["{npc:3567}, upstairs"] = "{npc:3567}, 위층",
	-- {npc:3600} Laurna Morninglight
	["{npc:3600}, inside"] = "{npc:3600}, 내부",
	-- {npc:3600} Laurna Morninglight · {npc:12429} Sentinel Shaya · {area:259} Lake Al'Ameth
	["{npc:3600}: heal {npc:12429} by {area:259}"] = "{npc:3600}: {area:259} 옆의 {npc:12429} 치유하기",

	-- Step 34: Dolanaar
	-- {npc:2151} Moon Priestess Amara
	["{npc:2151} patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her."] = "{npc:2151}은(는) 마을 서쪽 길을 순찰합니다. 화살표 위치에 없으면 만날 때까지 길을 따라가세요.",
	-- {npc:2151} Moon Priestess Amara
	["{npc:2151}, on the road west of the village"] = "마을 서쪽 길의 {npc:2151}",

	-- Step 35: Teldrassil: kill these as you meet them
	-- {quest:940} Teldrassil
	["{quest:940}: kill these as you meet them"] = "",
	-- {area:186} Dolanaar · {area:260} Starbreeze Village · {npc:3567} Tallonkai Swiftroot
	-- plural, as words: Strigid Owls = {npc:1995} Strigid Owl · Webwood Lurkers = {npc:1998} Webwood Lurker · Befouled Webwoods = {npc:272096} Befouled Webwood
	["Nightsabers, Strigid Owls and Webwood Lurkers roam all around {area:186} and along the road east; the lurkers also drop the recipe's spider legs. The moonwell is at the west edge of {area:260}.\nCareful: the Befouled Webwoods (10-11) in the woods north-west of {area:186}, around 47-52,34-56, are over you now: take the silk from the Webwood Lurkers and leave the webwoods for {npc:3567}'s quest later. Duskstalker (9, a rare nightsaber) and Oakenscowl (9, elite) roam the woods south of {area:186}, around 54-62,73-77: leave them be."] = "",
	["Nightsabers"] = "흑호",
	-- plural, as words: Webwood Lurkers = {npc:1998} Webwood Lurker
	["Webwood Lurkers"] = "나무그물 늑대거미",

	-- Step 36: Zenn Foulhoof
	-- {npc:2150} Zenn Foulhoof · {area:186} Dolanaar · {area:260} Starbreeze Village
	["{npc:2150} sits by the road just east of {area:186}, between {area:186} and {area:260}."] = "{npc:2150}은(는) {area:186}와(과) {area:260} 사이, {area:186} 바로 동쪽 길가에 앉아 있습니다.",

	-- Step 37: Starbreeze Village
	-- {npc:2107} Gaerolas Talvethren · {object:126158} Tallonkai's Dresser
	["{npc:2107} stands upstairs in a house in the village, east of the moonwell: go up inside, the arrow cannot tell the floors apart. {object:126158} is in the house on the hill at the east end of the village."] = "",
	-- {item:5619} Jade Phial
	["Use the {item:5619} at the moonwell"] = "달샘에서 {item:5619}을(를) 사용하세요",
	-- {object:126158} Tallonkai's Dresser
	["{object:126158}; inside"] = "",

	-- Step 38: Lake Al'Ameth
	-- {npc:2150} Zenn Foulhoof · {npc:2080} Denalan · {quest:919} Timberling Sprouts
	-- plural, as words: Lasher Sproutlings = {npc:275703} Lasher Sproutling
	["South-west of Starbreeze, south of {npc:2150}. {npc:2080} tends his saplings on the shore; Lasher Sproutlings and Timberlings wander around him, and the {quest:919} grow among them."] = "별바람 마을 남서쪽, {npc:2150} 남쪽입니다. {npc:2080}은(는) 물가에서 묘목을 돌보고 있습니다. 덩굴손 묘목과 나무괴물이 그 주변을 돌아다니고, 그 사이에 {quest:919}이(가) 자랍니다.",
	-- {npc:2080} Denalan · {quest:922} Rellian Greenspyre · {zone:1457} Darnassus
	["{npc:2080}: {quest:922} in {zone:1457} takes it"] = "{npc:2080}: {zone:1457}의 {quest:922}에게 가져가세요",

	-- Step 39: Sentinel Shaya
	-- {npc:12429} Sentinel Shaya · {area:259} Lake Al'Ameth · {area:186} Dolanaar · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12429} kneels wounded on the rocks at the north edge of {area:259}, on the walk back to {area:186}, with no quest mark over her. Cast {spell:613} (Rank 2) on her, then {spell:1243}: Rank 1 of {spell:613} does not count. She runs off once both land and is back in about 5 minutes."] = "{npc:12429}은(는) {area:186}(으)로 돌아가는 길, {area:259} 북쪽 가장자리 바위 위에 다친 채 무릎을 꿇고 있으며 머리 위에 퀘스트 표시가 없습니다. 그녀에게 {spell:613}(2레벨)을 시전한 뒤 {spell:1243}을(를) 시전하세요. 1레벨 {spell:613}은(는) 인정되지 않습니다. 두 주문이 모두 적용되면 그녀는 달려가 버리며, 약 5분 후에 돌아옵니다.",
	-- {npc:12429} Sentinel Shaya
	["Heal and fortify {npc:12429}"] = "{npc:12429}을(를) 치유하고 인내력 강화하기",

	-- Step 41: Seek Redemption!
	-- {area:186} Dolanaar · {npc:2150} Zenn Foulhoof · {npc:7234} Ferocitas the Dream Eater
	-- plural, as words: Fel Cones = {object:1673} Fel Cone
	["Fel Cones lie under the trees all around {area:186} and {npc:2150}: pick them up on the road east and hand them to {npc:2150} on the way to {npc:7234}."] = "악의 열매는 {area:186}와(과) {npc:2150} 주변 나무 아래 곳곳에 있습니다. 동쪽 길에서 주워 {npc:7234}에게 가는 길에 {npc:2150}에게 건네세요.",

	-- Step 42: Ferocitas the Dream Eater
	-- {npc:7234} Ferocitas the Dream Eater · {area:260} Starbreeze Village · {item:8049} Gnarlpine Necklace
	-- plural, as words: Gnarlpine Mystics = {npc:7235} Gnarlpine Mystic
	["Gnarlpine Mystics and {npc:7234} camp north-east of {area:260}. {npc:7234} drops the {item:8049}: open it for the jewel.\nCareful: {npc:7234} waits near the camp fire with mystics around him, so pulling him without adds is hard."] = "나무옹이일족 비술사와 {npc:7234}이(가) {area:260} 북동쪽에서 야영합니다. {npc:7234}이(가) {item:8049}을(를) 떨어뜨리니 열어서 보석을 꺼내세요.\n주의: {npc:7234}은(는) 비술사들에 둘러싸여 모닥불 근처에서 기다리므로, 다른 몹 없이 그만 끌어오기 어렵습니다.",
	-- {item:8049} Gnarlpine Necklace · {npc:7234} Ferocitas the Dream Eater
	["{item:8049}, from {npc:7234}"] = "{item:8049}, {npc:7234}에게서",

	-- Step 43: Dolanaar
	-- {area:186} Dolanaar · {area:262} Ban'ethil Barrow Den · {npc:3567} Tallonkai Swiftroot
	["Back west to {area:186} before heading into {area:262}: hand {npc:3567} the jewel on the way."] = "",

	-- Step 44: Fel Rock's mouth
	-- {area:258} Fel Rock
	["{area:258}'s mouth"] = "{area:258} 입구",

	-- Step 45: Fel Rock
	-- {npc:2038} Lord Melenas
	["{npc:2038} waits inside the cave, at the bottom or up on the ledge; keep to the right."] = "{npc:2038}은(는) 동굴 안 바닥이나 바위턱 위에서 기다립니다. 오른쪽으로 계속 가세요.",
	-- {npc:2038} Lord Melenas
	["{npc:2038}; below ground"] = "",

	-- Step 46: The road to Darnassus
	-- {zone:1457} Darnassus
	["The road to {zone:1457}"] = "{zone:1457}(으)로 가는 길",
	-- {area:258} Fel Rock
	-- plural, as words: Gnarlpine Ambushers = {npc:2152} Gnarlpine Ambusher
	["Gnarlpine Ambushers hide along the road west of {area:258}."] = "나무옹이일족 복병이 {area:258} 서쪽 길을 따라 숨어 있습니다.",

	-- Step 47: Radnaal Maneweaver
	-- {npc:6287} Radnaal Maneweaver
	["{npc:6287}, camped beside the road before Shayla"] = "샤일라 앞 길가에서 야영 중인 {npc:6287}",

	-- Step 48: Nadyia Maneweaver
	-- {npc:3605} Nadyia Maneweaver · {npc:6287} Radnaal Maneweaver
	["{npc:3605}, beside {npc:6287}"] = "{npc:6287} 옆의 {npc:3605}",

	-- Step 49: Sentinel Shayla Nightbreeze
	-- {area:261} Gnarlpine Hold
	["West along the road toward the city. Shayla walks this stretch of road, from the arrow south-west to the bend at about 38,54 and back: if she isn't at the arrow, follow the road south-west. Every Gnarlpine furbolg drops fangs: the ambushers on this road, the barrow's and {area:261}'s all count."] = "길을 따라 도시 쪽 서쪽으로 가세요. 샤일라는 화살표 위치에서 남서쪽으로 약 38,54의 굽은 길까지 이 구간을 오갑니다. 화살표 위치에 없으면 길을 따라 남서쪽으로 가세요. 모든 나무옹이일족 펄볼그가 송곳니를 떨어뜨립니다. 이 길의 복병, 지하굴과 {area:261}의 펄볼그 모두 해당됩니다.",

	-- Step 50: Darnassus
	-- {quest:922} Rellian Greenspyre · {area:1658} Cenarion Enclave · {npc:7316} Sister Aquinne · {npc:7313} Priestess A'moora · {npc:8396} Sentinel Dalia Sunblade · {item:279378} Lunar Pendant
	["Into the city through the gate. {quest:922} is just south of the {area:1658} at the north end, {npc:7316} in the west, {npc:7313} and {npc:8396} in the Temple of the Moon at the south end. On the way back out, use Dalia's {item:279378} at the bank and at the city gate; the other two owls wait for your last visit."] = "",
	-- {npc:7313} Priestess A'moora
	["{npc:7313}, in the Temple of the Moon"] = "{npc:7313}, 달의 신전 안",
	-- {npc:8396} Sentinel Dalia Sunblade
	["{npc:8396}, beside her"] = "",
	-- {item:279378} Lunar Pendant
	["{item:279378}: the bank, on the way out"] = "",
	["the city gate"] = "",

	-- Step 51: Ban'ethil Barrow Den's entrance
	-- {area:262} Ban'ethil Barrow Den
	["{area:262}'s entrance"] = "",

	-- Step 52: Ban'ethil Barrow Den
	-- {npc:275744} Sentinel Lynessa Duskblossom · {npc:7317} Oben Rageclaw
	-- plural, as words: Gnarlpine Defenders = {npc:2010} Gnarlpine Defender
	["The barrow is south of the road. {npc:275744} is held inside, {npc:7317} sleeps in its depths, and the four relic chests sit in the lower rooms. Its furbolgs drop Shayla's fangs.\nCareful: the barrow's Gnarlpine Defenders, Augurs and Shamans (7-9) stand in threes in the narrow tunnels: pull each group back toward the entrance before you go deeper."] = "지하굴은 길 남쪽에 있습니다. 그곳의 펄볼그가 샤일라의 송곳니를 떨어뜨립니다.\n주의: 지하굴의 나무옹이일족 수비병, 점술가, 주술사(7-9)가 좁은 터널에 셋씩 서 있습니다. 더 깊이 들어가기 전에 무리마다 입구 쪽으로 끌어내십시오. {npc:275744}이(가) 안에 갇혀 있고, {npc:7317}은(는) 가장 깊은 곳에서 잠들어 있으며, 유물 상자 4개는 아래층 방에 있습니다.",
	-- {item:5220} Gnarlpine Fang
	["{item:5220}: any Gnarlpine furbolg"] = "",
	-- {npc:7317} Oben Rageclaw
	["{npc:7317}, below ground"] = "{npc:7317}, 지하",
	-- plural, as words: Gnarlpine Shamans = {npc:2009} Gnarlpine Shaman
	["Gnarlpine Shamans"] = "나무옹이일족 주술사",

	-- Step 53: Rageclaw
	-- {npc:7318} Rageclaw · {npc:7317} Oben Rageclaw · {area:736} Ban'ethil Hollow · {item:8149} Voodoo Charm
	["{npc:7318} (level 10), {npc:7317}'s soulless body, walks around {area:736} in the den: kill him, then use {npc:7317}'s {item:8149}."] = "{npc:7317}의 영혼 없는 몸인 {npc:7318}(10레벨)이(가) 굴 안 {area:736} 주변을 돌아다닙니다. 그를 처치한 뒤 {npc:7317}의 {item:8149}을(를) 사용하세요.",
	-- {npc:7318} Rageclaw · {area:736} Ban'ethil Hollow
	["{npc:7318}, in the den; walks around {area:736}: look inside the circle on the map"] = "",

	-- Step 54: Escaping Ban'ethil
	-- {npc:275744} Sentinel Lynessa Duskblossom · {npc:2081} Sentinel Kyra Starsong · {area:186} Dolanaar
	["Escort {npc:275744} out of the barrow; {npc:2081} in {area:186} takes the report."] = "{npc:275744}을(를) 지하굴 밖으로 호위하세요. 보고는 {area:186}의 {npc:2081}에게 하세요.",
	["Walk Lynessa out and keep her alive"] = "리네사를 데리고 나오며 살려 두세요",
	-- {area:736} Ban'ethil Hollow
	["{area:736}, outside the barrow"] = "지하굴 밖의 {area:736}",

	-- Step 55: The Pools of Arlithrien
	-- {area:478} Pools of Arlithrien
	["The {area:478}"] = "{area:478}",
	["South-west of the barrow. The moonwell sits by the pools."] = "지하굴 남서쪽입니다. 달샘은 웅덩이 옆에 있습니다.",
	-- {item:5621} Tourmaline Phial
	["Use the {item:5621} at the moonwell"] = "달샘에서 {item:5621}을(를) 사용하세요",

	-- Step 56: Gnarlpine Hold
	-- {object:6751} Strange Fruited Plant
	-- plural, as words: Gnarlpine Avengers = {npc:2013} Gnarlpine Avenger
	["South of the pools. The {object:6751} grows by the Hold; the furbolgs around it drop the rest of the fangs.\nCareful: the Gnarlpine Avengers (9-10) and Augurs here stand close together and many players died at the Hold: pull them one at a time."] = "웅덩이 남쪽입니다. {object:6751}은(는) 나무옹이 요새 옆에 자랍니다. 그 주변의 펄볼그가 나머지 송곳니를 떨어뜨립니다.\n주의: 이곳의 나무옹이일족 복수자(9-10)와 점술사들이 서로 가까이 붙어 있어 많은 플레이어가 요새에서 죽었습니다. 한 마리씩 끌어오세요.",

	-- Step 57: Dolanaar
	-- {npc:2151} Moon Priestess Amara · {area:264} Oracle Glade
	["{npc:2151} patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her. Train your level 10 spells before heading north-west to the {area:264}."] = "",

	-- Step 58: Tallonkai Swiftroot
	-- {npc:3567} Tallonkai Swiftroot · {quest:932} Twisted Hatred · {npc:272116} Xethorr the Wicked · {area:264} Oracle Glade
	-- plural, as words: Befouled Webwoods = {npc:272096} Befouled Webwood
	["{npc:3567}: {quest:932}'s Befouled Webwoods and the elite {npc:272116}'s moss, on the walk to the {area:264}"] = "{npc:3567}: {area:264}(으)로 가는 길에 {quest:932}의 오염된 나무그물거미와 정예 {npc:272116}의 이끼",

	-- Step 59: Befouled Webwoods
	-- plural, as words: Befouled Webwoods = {npc:272096} Befouled Webwood
	["Befouled Webwoods"] = "오염된 나무그물거미",
	-- {area:264} Oracle Glade · {npc:272116} Xethorr the Wicked · {item:281023} Mature Fel Moss
	-- plural, as words: Befouled Webwoods = {npc:272096} Befouled Webwood
	["North-west of Dolanaar, on the way to the {area:264}, Befouled Webwoods creep through the woods; {npc:272116} prowls at their east edge and carries the {item:281023}.\n{npc:272116} is elite (level 12): grouping up is advised. Clear the webwoods around him first and pull him on his own."] = "돌라나르 북서쪽, {area:264}(으)로 가는 길의 숲에 오염된 나무그물거미가 기어 다닙니다. {npc:272116}은(는) 그 동쪽 끝을 배회하며 {item:281023}을(를) 지니고 있습니다.\n{npc:272116}은(는) 정예(12레벨)이므로 파티를 맺는 것이 좋습니다. 먼저 주변의 거미를 처치한 뒤 그를 따로 끌어내세요.",

	-- Step 60: The Wellspring River
	-- {area:265} Wellspring River
	["The {area:265}"] = "{area:265}",
	-- {area:265} Wellspring River · {npc:272116} Xethorr the Wicked · {area:186} Dolanaar
	-- plural, as words: Mossy Tumors = {item:5170} Mossy Tumor · Befouled Webwoods = {npc:272096} Befouled Webwood
	["West from the webwoods to the {area:265}, then north along it to the glade: the timberlings along its banks drop the Mossy Tumors.\nCareful: {npc:272116}, a level 12 elite, prowls the east edge of the Befouled Webwoods north-west of {area:186}: if you are alone, keep clear of the webwoods and go round him."] = "나무그물거미 지대에서 서쪽으로 {area:265}까지 간 뒤, 강을 따라 북쪽 숲으로 가세요. 강기슭의 나무정령이 이끼 낀 종양을 떨어뜨립니다.\n주의: 12레벨 정예인 {npc:272116}이(가) {area:186} 북서쪽 더럽혀진 나무그물 거미 무리의 동쪽 끝을 배회합니다. 혼자라면 거미 지대를 피해 그를 돌아가세요.",
	-- {item:5170} Mossy Tumor
	["{item:5170}: timberlings"] = "",

	-- Step 61: Oracle Glade
	-- {object:6752} Strange Fronded Plant
	["The moonwell is in the middle of the glade. The {object:6752} grows at its north end."] = "달샘은 숲 한가운데에 있습니다. {object:6752}은(는) 북쪽 끝에 자랍니다.",
	-- {npc:3519} Sentinel Arynia Cloudsbreak
	["{npc:3519}, by the moonwell"] = "달샘 옆의 {npc:3519}",
	-- {item:18152} Amethyst Phial
	["Use the {item:18152} at the moonwell"] = "달샘에서 {item:18152}을(를) 사용하세요",

	-- Step 62: Bloodfeather harpies
	["Bloodfeather harpies"] = "붉은깃털일족 하피",
	-- {quest:938} Mist
	["The Bloodfeather harpies nest on the slopes west and north of the glade. {quest:938}, an injured sabercat, lies by the glade's west wall among them: lead her back to Sentinel Arynia at the moonwell before her time runs out.\nCareful: The harpies stand packed together, so extra ones often join a fight. Casters are mixed in among them."] = "",
	-- {quest:938} Mist
	["{quest:938}, by the west wall"] = "",
	-- {quest:938} Mist
	["Lead {quest:938} to the moonwell"] = "",

	-- Step 63: Sentinel Arynia Cloudsbreak
	["Back to the moonwell."] = "달샘으로 돌아가세요.",

	-- Step 64: Hatescreech and Windmistress Gaedress
	-- {npc:272034} Hatescreech · {npc:272044} Windmistress Gaedress
	["{npc:272034} and {npc:272044}"] = "{npc:272034}와(과) {npc:272044}",
	-- {npc:272034} Hatescreech · {npc:272044} Windmistress Gaedress · {object:6752} Strange Fronded Plant · {npc:7319} Lady Sathrah · {npc:272046} Witchmother Arysa · {area:186} Dolanaar
	["{npc:272034} and {npc:272044} (level 10) fly just west of the moonwell, and the {object:6752} grows at the glade's north end. {npc:7319} and {npc:272046} (level 12) wait until you are level 11, after {area:186} and Ursal."] = "",

	-- Step 65: Sentinel Shayla Nightbreeze
	-- {area:186} Dolanaar
	["South from the glade to the road: Shayla walks the road west of {area:186}, from where the path down from the glade meets it south-west to the bend at about 38,54 and back."] = "숲에서 남쪽으로 길까지 가세요. 샤일라는 {area:186} 서쪽 길을 오갑니다. 숲에서 내려오는 길이 만나는 곳에서 남서쪽으로 약 38,54의 굽은 길까지 오갑니다.",

	-- Step 66: Dolanaar
	-- {area:186} Dolanaar
	["South from the glade to the road, then east to {area:186}."] = "",
	-- {npc:6094} Byancie
	["{npc:6094}, inside"] = "{npc:6094}, 내부",
	-- {item:3371} Empty Vial · {npc:3614} Narret Shadowgrove · {npc:6094} Byancie
	["{item:3371} from {npc:3614}, beside {npc:6094}"] = "{npc:6094} 옆의 {npc:3614}에게서 {item:3371}",
	-- {npc:3600} Laurna Morninglight · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["{npc:3600}: {npc:11401} in {zone:1457} takes it"] = "{npc:3600}: {zone:1457}의 {npc:11401}에게 가져가세요",
	-- {item:159} Refreshing Spring Water · {npc:6736} Innkeeper Keldamyr · {npc:6094} Byancie
	["{item:159} from {npc:6736}, for {npc:6094}"] = "{npc:6094}에게 줄 {item:159}, {npc:6736}에게서 구입",
	-- {zone:1457} Darnassus
	["Fandral in {zone:1457} takes it"] = "{zone:1457}의 판드랄 스테그헬름에게 가져가세요",
	-- {npc:3602} Kal · {npc:4217} Mathrengyl Bearwalker · {zone:1457} Darnassus
	["{npc:3602}: {npc:4217} in {zone:1457} takes it"] = "{npc:3602}: {zone:1457}의 {npc:4217}에게 가져가세요",
	-- {npc:3598} Kyra Windblade · {quest:1684} Elanaria · {zone:1457} Darnassus
	["{npc:3598}, the warrior trainer: {quest:1684} in {zone:1457} takes it"] = "",

	-- Step 67: Tallonkai Swiftroot
	-- {npc:3567} Tallonkai Swiftroot · {npc:272116} Xethorr the Wicked
	["Back upstairs to {npc:3567} with the webwoods done and {npc:272116}'s moss."] = "거미를 처치하고 {npc:272116}의 이끼를 챙겨 위층의 {npc:3567}에게 돌아가세요.",

	-- Step 68: Lake Al'Ameth
	-- {npc:2080} Denalan
	-- plural, as words: Sprouted Fronds = {object:7510} Sprouted Frond · Lasher Sproutlings = {npc:275703} Lasher Sproutling
	["South-east of Dolanaar, to {npc:2080}: hand in both plants and take the Sprouted Fronds beside him. Lasher Sproutlings wander around him on the shore."] = "",

	-- Step 69: Dolanaar again
	-- {area:186} Dolanaar
	["{area:186} again"] = "다시 {area:186}",
	-- {area:259} Lake Al'Ameth · {area:186} Dolanaar · {npc:6094} Byancie · {item:159} Refreshing Spring Water · {npc:6736} Innkeeper Keldamyr
	-- was: ["North-east from Ursal's den, back to {area:186}. {npc:6094} takes a {item:159} with the fronds and the vial: if you drank yours, buy another from {npc:6736} in this inn before you hand in."] = "우르살의 굴에서 북동쪽으로 {area:186}에 돌아가세요. {npc:6094}은(는) 잎과 약병과 함께 {item:159}을(를) 받습니다. 마셔 버렸다면 제출하기 전에 이 여관의 {npc:6736}에게서 하나 더 사세요."
	["North-west from {area:259}, back to {area:186}. {npc:6094} takes a {item:159} with the fronds and the vial: if you drank yours, buy another from {npc:6736} in this inn before you hand in."] = "",

	-- Step 70: Taming the Beast
	-- {item:15921} Taming Rod · {area:186} Dolanaar
	-- plural, as words: Webwood Lurkers = {npc:1998} Webwood Lurker · Nightsaber Stalkers = {npc:2043} Nightsaber Stalker · Strigid Screechers = {npc:1996} Strigid Screecher
	["Each of Dazalar's quests comes with a {item:15921} for the beast he names, and the rod goes back to him in {area:186}. Webwood Lurkers creep around the village, Nightsaber Stalkers and Strigid Screechers roam the woods south of it."] = "",
	-- {npc:1998} Webwood Lurker · {item:15921} Taming Rod
	-- was: ["{npc:1998}: tame it with the {item:15908}"] = "{npc:1998}: {item:15908}(으)로 길들이세요"
	["{npc:1998}: tame it with the {item:15921}"] = "",
	-- {npc:2043} Nightsaber Stalker · {item:15921} Taming Rod
	-- was: ["{npc:2043}: tame it with the {item:15908}"] = "{npc:2043}: {item:15908}(으)로 길들이세요"
	["{npc:2043}: tame it with the {item:15921}"] = "",
	-- {npc:1996} Strigid Screecher · {item:15921} Taming Rod
	-- was: ["{npc:1996}: tame it with the {item:15908}"] = "{npc:1996}: {item:15908}(으)로 길들이세요"
	["{npc:1996}: tame it with the {item:15921}"] = "",
	-- {npc:4146} Jocaste · {zone:1457} Darnassus
	["{npc:4146} in {zone:1457} takes it"] = "{zone:1457}의 {npc:4146}에게 가져가세요",

	-- Step 71: Ursal the Mauler
	-- {area:186} Dolanaar · {area:478} Pools of Arlithrien
	-- was: ["South-west from {area:259}, past the {area:478}: Ursal prowls the far south of the island.\nCareful: Gnarlpine of roughly level 9-11 crowd the camp and sit close together, so it is easy to pull several at once. Take them on singly before you engage Ursal."] = "{area:259}에서 남서쪽으로 {area:478}을(를) 지나세요. 우르살은 섬 최남단을 배회합니다.\n주의: 9-11레벨가량의 나무옹이일족이 야영지에 몰려 가까이 붙어 있어 여러 마리가 한꺼번에 끌려오기 쉽습니다. 우르살과 싸우기 전에 하나씩 처치하세요."
	["South-west from {area:186}, past the {area:478}: Ursal prowls the far south of the island.\nCareful: Gnarlpine of roughly level 9-11 crowd the camp and sit close together, so it is easy to pull several at once. Take them on singly before you engage Ursal."] = "",

	-- Step 72: Dolanaar
	-- {area:186} Dolanaar · {zone:1457} Darnassus
	["North-east from Ursal's den back to {area:186}: hand in Ursal before heading west toward {zone:1457}."] = "",

	-- Step 73: Sentinel Eralya Leafshadow
	-- {area:186} Dolanaar · {area:264} Oracle Glade
	["Take the road north-west from {area:186}; she still lies beside it, where the path turns north to the {area:264}."] = "",

	-- Step 74: Lady Sathrah
	-- {area:264} Oracle Glade · {area:266} Wellspring Lake · {npc:7319} Lady Sathrah
	["North from Eralya back past the {area:264} along the island's northern edge by {area:266}, where {npc:7319}, a level 12 spider, lurks."] = "",

	-- Step 75: Witchmother Arysa
	-- {npc:272046} Witchmother Arysa
	-- plural, as words: Bloodfeather Matriarchs = {npc:2021} Bloodfeather Matriarch
	["On the way back south to the glade: {npc:272046} (level 12) flies on the slopes north-west of the moonwell, among Bloodfeather Matriarchs (11). Pull the harpies around her first."] = "남쪽 숲으로 돌아가는 길에: {npc:272046}(12레벨)이(가) 달샘 북서쪽 비탈에서 붉은깃털일족 우두머리(11) 사이를 날아다닙니다. 주변 하피부터 먼저 끌어오세요.",

	-- Step 76: Sentinel Arynia again
	["Sentinel Arynia again"] = "다시 파수꾼 아리니아 클라우드브레이크",
	-- {object:673378} Oracle Tree Bark
	["{object:673378}, just west of the moonwell"] = "달샘 바로 서쪽의 {object:673378}",
	-- {object:673378} Oracle Tree Bark · {zone:1457} Darnassus
	["the same {object:673378}: Fandral in {zone:1457} takes it"] = "",

	-- Step 77: Into Darnassus
	-- {area:1657} Darnassus
	["Into {area:1657}"] = "",
	-- {npc:4241} Mydrannul · {area:1659} Craftsmen's Terrace
	["{npc:4241}, on the {area:1659} just inside the city"] = "",

	-- Step 79: Elanaria
	-- {quest:1684} Elanaria · {area:1660} Warrior's Terrace
	["{quest:1684} stands on the {area:1660}, just inside the city."] = "",

	-- Step 80: Vorlus Vilehoof
	-- {quest:1683} Vorlus Vilehoof · {area:736} Ban'ethil Hollow · {quest:1684} Elanaria
	["Back out of the city gate and east along the road: {quest:1683} stands south of it, by {area:736}. Bring his horn back to {quest:1684}."] = "",
	-- {area:736} Ban'ethil Hollow
	["East from the city gate to {area:736}"] = "",

	-- Step 82: Darnassus
	-- {area:1657} Darnassus · {item:279378} Lunar Pendant · {area:1659} Craftsmen's Terrace · {area:3425} Cenarion Hold · {npc:4241} Mydrannul · {npc:3516} Arch Druid Fandral Staghelm · {area:1658} Cenarion Enclave · {quest:922} Rellian Greenspyre · {npc:4092} Lariia · {npc:7999} Tyrande Whisperwind · {npc:7313} Priestess A'moora · {npc:8396} Sentinel Dalia Sunblade
	-- was: ["Follow the road west into {zone:1457} and use the {item:279378} at the inn on the {area:1659} and at the tunnel mouth below {area:3425} for the last two owls. {npc:4241} stands on the {area:1659} just inside the city. {npc:3516} is in the {area:1658} at the north end of the city, {quest:922} just south of it; {npc:4092}, {npc:7999}, {npc:7313} and {npc:8396} are in the Temple of the Moon at the south end."] = "길을 따라 서쪽 {zone:1457}(으)로 가서, 마지막 올빼미 둘을 위해 {area:1659}의 여관과 {area:3425} 아래 굴 입구에서 {item:279378}을(를) 사용하세요. {npc:4241}은(는) 도시 입구 바로 안쪽 {area:1659}에 있습니다. {npc:3516}은(는) 도시 북쪽 끝 {area:1658}에, {quest:922}은(는) 그 바로 남쪽에 있으며, {npc:4092}, {npc:7999}, {npc:7313}, {npc:8396}은(는) 남쪽 끝 달의 신전에 있습니다."
	["Follow the road west into {area:1657} and use the {item:279378} at the inn on the {area:1659} and at the tunnel mouth below {area:3425} for the last two owls. {npc:4241} stands on the {area:1659} just inside the city. {npc:3516} is in the {area:1658} at the north end of the city, {quest:922} just south of it; {npc:4092}, {npc:7999}, {npc:7313} and {npc:8396} are in the Temple of the Moon at the south end."] = "",
	-- {npc:4088} Elanaria · {area:1660} Warrior's Terrace · {spell:71} Defensive Stance
	["{npc:4088}, on the {area:1660}: {spell:71}"] = "",
	-- {item:279378} Lunar Pendant · {area:1659} Craftsmen's Terrace
	["{item:279378}: the inn on the {area:1659}"] = "",

	-- Step 83: Warrior trainer
	["Warrior trainer"] = "전사 상급자",
	-- {area:1660} Warrior's Terrace · {quest:1684} Elanaria
	["Level 12 spells while you're on the {area:1660}: the warrior trainers stand beside {quest:1684}."] = "{area:1660}에 있는 동안 12레벨 주문: 전사 상급자는 {quest:1684} 옆에 서 있습니다.",

	-- Step 85: Darnassus
	-- {npc:3516} Arch Druid Fandral Staghelm · {area:1658} Cenarion Enclave
	["{npc:3516}, in the {area:1658}"] = "{area:1658}의 {npc:3516}",

	-- Step 86: Cenarion Enclave
	-- {npc:4146} Jocaste · {area:1658} Cenarion Enclave · {spell:5149} Beast Training
	["{npc:4146}, in the {area:1658}: {spell:5149}"] = "{area:1658}의 {npc:4146}: {spell:5149}",

	-- Step 87: Cenarion Enclave trainers
	-- {area:1658} Cenarion Enclave
	["{area:1658} trainers"] = "{area:1658} 상급자",
	-- {area:1658} Cenarion Enclave
	["Level 12 spells while you're in the {area:1658}: the hunter, rogue and druid trainers all stand in it."] = "{area:1658}에 있는 동안 12레벨 주문: 사냥꾼, 도적, 드루이드 상급자가 모두 그 안에 서 있습니다.",

	-- Step 89: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave
	["{npc:4217}, in the {area:1658}"] = "{area:1658}의 {npc:4217}",
	-- {area:3425} Cenarion Hold
	["the tunnel mouth below {area:3425}, on the way south"] = "",
	-- {npc:4092} Lariia
	["{npc:4092}, in the Temple of the Moon"] = "달의 신전의 {npc:4092}",
	-- {npc:7999} Tyrande Whisperwind · {npc:4092} Lariia
	["{npc:7999}, above {npc:4092}"] = "{npc:4092} 위층의 {npc:7999}",
	-- {quest:2520} Sathrah's Sacrifice
	["{quest:2520}, standing in the temple's central fountain"] = "",
	-- {npc:11401} Priestess Alathea
	["{npc:11401}, in the Temple of the Moon: Starshards"] = "달의 신전의 {npc:11401}: 별조각",

	-- Step 90: Priest trainer
	["Priest trainer"] = "사제 상급자",
	-- {npc:11401} Priestess Alathea
	["Level 12 spells while you're in the Temple of the Moon: the priest trainers stand beside {npc:11401}."] = "달의 신전에 있는 동안 12레벨 주문: 사제 상급자는 {npc:11401} 옆에 서 있습니다.",

	-- Step 91: Ilyenia Moonfire
	-- {npc:11866} Ilyenia Moonfire · {area:1660} Warrior's Terrace
	["While you're here: learn Staves from {npc:11866} ({area:1660}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "",

	-- Step 92: Ilyenia Moonfire
	-- {npc:11866} Ilyenia Moonfire · {area:1660} Warrior's Terrace
	["While you're here: learn Staves from {npc:11866} ({area:1660}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "",

	-- Step 95: Alanna Raveneye
	-- {npc:3606} Alanna Raveneye · {quest:97940} Camping 101: Enchanting
	["{npc:3606}, north of the city: {quest:97940}"] = "{npc:3606}, 도시 북쪽: {quest:97940}",

	-- Step 96: Portal to Teldrassil
	-- {quest:940} Teldrassil
	["Portal to {quest:940}"] = "",

	-- Step 97: Rut'theran Village
	-- {area:702} Rut'theran Village · {npc:10118} Nessa Shadowsong · {npc:3838} Vesprystus · {quest:6342} Flight to Auberdine · {area:442} Auberdine · {npc:4200} Laird
	["Take the portal down to {area:702}. {npc:10118} stands on the dock, {npc:3838} by the hippogryphs. Once you have {quest:6342}, talk to {npc:3838} again and choose the flight to {area:442}: it is free and lands beside {npc:4200}. If the flight map opens instead, close it and talk to him again holding Shift."] = "",
	-- {npc:3838} Vesprystus · {quest:6342} Flight to Auberdine
	["talk to {npc:3838} again: free with {quest:6342}"] = "",

	-- Step 98: Auberdine
	-- {npc:3841} Caylais Moonfeather · {npc:4200} Laird
	["Learn the flight path from {npc:3841} where you land. {npc:4200}'s fish stall is just north of her, by the docks.\nThe boat docks west of the village. The flight master stands on the hill south of the inn; the quest givers are spread along the main street."] = "",
	["The WANTED poster outside the inn"] = "여관 밖의 현상수배 포스터",
	-- {npc:3666} Wizbang Cranktoggle
	["{npc:3666}, upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart"] = "",

	-- Step 99: Return to Nessa
	-- {area:702} Rut'theran Village · {npc:3841} Caylais Moonfeather · {item:16263} Laird's Response · {npc:10118} Nessa Shadowsong · {area:442} Auberdine
	["Fly back to {area:702} from {npc:3841}, hand {item:16263} to {npc:10118} on the dock, then fly back to {area:442}."] = "",

	-- Step 100: The Long Wash
	-- {quest:983} Buzzbox 827 · {object:175207} Beached Sea Creature
	-- plural, as words: Tide Crawlers = {npc:2232} Tide Crawler · Darkshore Threshers = {npc:2185} Darkshore Thresher
	["Tide Crawlers scuttle along the shore below the village; {quest:983} stands on the beach just south of the docks. Darkshore Threshers swim in the shallows. The {object:175207} lies on the shore just south of the village."] = "왕바닷게는 마을 아래 해안을 따라 기어다니고, {quest:983}은(는) 부두 바로 남쪽 해변에 서 있습니다. 어둠의해안 트레샤돈은 얕은 물에서 헤엄칩니다. {object:175207}은(는) 마을 바로 남쪽 해안에 놓여 있습니다.",
	-- plural, as words: Crawler Legs = {item:5385} Crawler Leg · Tide Crawlers = {npc:2232} Tide Crawler
	["Crawler Legs: the Tide Crawlers"] = "게 다리: 왕바닷게",
	-- {quest:983} Buzzbox 827 · {zone:1439} Darkshore
	-- plural, as words: Thresher Eyes = {item:5412} Thresher Eye
	["{quest:983}: Thresher Eyes, on the {zone:1439} guide's first beach stop"] = "",

	-- Step 101: Auberdine
	-- {npc:3649} Thundris Windweaver
	["{npc:3649}, north end of the village"] = "{npc:3649}, 마을 북쪽 끝",

	-- Step 102: Gubber Blump
	-- {npc:10216} Gubber Blump · {item:12238} Darkshore Grouper
	["Fishers only: {npc:10216} stands on the pier. His {item:12238} is fished from the pier itself."] = "",
	-- {npc:10216} Gubber Blump
	["{npc:10216}, on the pier"] = "{npc:10216}, 부두 위",

	-- Step 103: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {quest:5929} Great Bear Spirit · {area:493} Moonglade · {npc:10897} Sindrayl · {npc:11800} Silva Fil'naveth · {area:702} Rut'theran Village
	["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5929} sits in the woods to the north-west. Learn {area:493}'s flight path from {npc:10897}, south of the lake, for later trips. Then {npc:11800} in {area:2361} flies Druids straight to {area:702} from her gossip: hers is no flight path to learn. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{spell:18960}을(를) 시전하세요. {npc:11802}은(는) {area:2361}에 있고, {quest:5929}은(는) 북서쪽 숲에 있습니다. 나중을 위해 호수 남쪽의 {npc:10897}에게서 {area:493} 비행 경로를 배우세요. 그다음 {area:2361}의 {npc:11800}이(가) 대화로 드루이드를 {area:702}까지 곧장 태워 줍니다. 배울 비행 경로는 아닙니다. {npc:11802}은(는) 건물 위층에 있습니다. 안에서 올라가세요. 화살표는 층을 구분하지 못합니다.",
	-- {spell:18960} Teleport: Moonglade
	["Cast {spell:18960}"] = "{spell:18960}을(를) 시전하세요",
	-- {quest:5929} Great Bear Spirit
	["Speak with the {quest:5929}"] = "{quest:5929}와(과) 대화하세요",

	-- Step 104: Back to Darnassus
	-- {npc:10118} Nessa Shadowsong · {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave
	["{npc:10118} stands on the Rut'theran dock where you land. Then take the portal up to {npc:4217} in the {area:1658}."] = "",

	-- Step 107: Rut'theran Village flight master
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "{area:702} 비행 조련사",
	-- {zone:1457} Darnassus
	["Take the portal down from {zone:1457} to the hippogryphs."] = "",

	-- Step 108: The Moonkin Stone
	-- {object:177525} Moonkin Stone
	["The {object:177525}"] = "{object:177525}",
	-- {object:177525} Moonkin Stone · {area:442} Auberdine · {item:15208} Cenarion Moondust
	["The {object:177525} stands in the hills just east of {area:442}. The {item:15208} calls Lunaclaw there, and her spirit appears once she is defeated."] = "",

	-- Step 109: Auberdine flight master
	-- {area:442} Auberdine
	["{area:442} flight master"] = "{area:442} 비행 조련사",

	-- Step 110: Body and Heart
	-- {area:702} Rut'theran Village · {npc:4217} Mathrengyl Bearwalker · {area:442} Auberdine
	["Fly to {area:702} once more and take the portal up to {npc:4217}, then fly back to {area:442}."] = "한 번 더 {area:702}(으)로 날아가 차원문을 타고 {npc:4217}에게 간 뒤, {area:442}(으)로 날아가세요.",

	-- Step 111: Back to Auberdine
	-- {area:442} Auberdine
	["Back to {area:442}"] = "",
	-- {area:702} Rut'theran Village
	["Take the portal down to the hippogryphs at {area:702}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Boat to {zone:1453}"] = "배를 타고 {zone:1453}(으)로 가십시오",
	-- ["Each of Dazalar's quests hands you a {item:15908}: use it on the beast he names, then bring the rod back to him in {area:186}. Webwood Lurkers creep around the village, Nightsaber Stalkers and Strigid Screechers roam the woods south of it."] = "다잘라의 퀘스트마다 {item:15908}을(를) 줍니다. 그가 말한 야수에게 사용한 뒤 {area:186}의 그에게 막대를 가져가세요. 나무그물 늑대거미는 마을 주변을 기어 다니고, 긴발톱 흑호와 비명소리 스트리기드 올빼미는 마을 남쪽 숲을 돌아다닙니다.",
	-- ["Each of {npc:3601}'s quests hands you a {item:15908}: use it on the beast he names, then bring the rod back to him in {area:186}. Webwood Lurkers creep around the village, Nightsaber Stalkers and Strigid Screechers roam the woods south of it."] = "{npc:3601}의 퀘스트마다 {item:15908}을(를) 줍니다. 그가 말한 야수에게 사용한 뒤 {area:186}의 그에게 막대를 가져가세요. 나무그물 늑대거미는 마을 주변을 기어 다니고, 긴발톱 흑호와 {npc:1996}은(는) 마을 남쪽 숲을 돌아다닙니다.",
	-- ["East along the road to {area:186}."] = "길을 따라 동쪽 {area:186}(으)로 가세요.",
	-- ["East to {area:260}"] = "동쪽 {area:260}(으)로",
	-- ["Follow the road south-west out of {area:188} to {area:186}."] = "{area:188}에서 남서쪽 길을 따라 {area:186}(으)로 가세요.",
	-- ["Follow the road west into {zone:1457} and use the {item:279378} at the inn on the {area:1659} and at the tunnel mouth below {area:3425} for the last two owls. {npc:4241} stands on the {area:1659} just inside the city. {npc:3516} is in the {area:1658} at the north end of the city, {quest:922} just south of it; {npc:4092}, {npc:7999}, {npc:7313} and {npc:8396} are in the Temple of the Moon at the south end."] = "길을 따라 서쪽 {zone:1457}(으)로 가서, 마지막 올빼미 둘을 위해 {area:1659}의 여관과 {area:3425} 아래 굴 입구에서 {item:279378}을(를) 사용하세요. {npc:4241}은(는) 도시 입구 바로 안쪽 {area:1659}에 있습니다. {npc:3516}은(는) 도시 북쪽 끝 {area:1658}에, {quest:922}은(는) 그 바로 남쪽에 있으며, {npc:4092}, {npc:7999}, {npc:7313}, {npc:8396}은(는) 남쪽 끝 달의 신전에 있습니다.",
	-- ["From the harbour walk into {object:2100}. {npc:5480} trains warriors there; {npc:6089} and {npc:6090} stand together by the {object:2152}. {npc:6090} fights you for his mug."] = "항구에서 {object:2100}(으)로 걸어가세요. {npc:5480}이(가) 그곳에서 전사를 가르칩니다. {npc:6089}와(과) {npc:6090}은(는) {object:2152} 옆에 함께 서 있습니다. {npc:6090}은(는) 자기 머그잔을 걸고 당신과 싸웁니다.",
	-- ["From {area:17203}, ride through the city gates into {zone:1429} and follow the road west to {zone:1436}."] = "{area:17203}에서 도시 성문을 지나 {zone:1429}(으)로 간 뒤 서쪽 길을 따라 {zone:1436}(으)로 가세요.",
	-- ["Go back down to {area:702} and fly to {area:442}. The {object:177525} stands in the hills just east of the village: use the {item:15208} there, defeat Lunaclaw and speak to the {npc:12144}."] = "{area:702}(으)로 다시 내려가 {area:442}(으)로 날아가세요. {object:177525}은(는) 마을 바로 동쪽 언덕에 있습니다. 그곳에서 {item:15208}을(를) 사용하고, 초승달발톱을 물리친 뒤 {npc:12144}와(과) 대화하세요.",
	-- ["Grells (level 2-3) carry {item:3297} in the woods west of the tree, by the totems. The {npc:1989} further north are level 3-4: the Grells by the totems are enough."] = "나무 서쪽 숲, 토템 옆의 그렐(2-3레벨)이 {item:3297}을(를) 지니고 있습니다. 더 북쪽의 {npc:1989}은(는) 3-4레벨이니, 토템 옆의 그렐만으로 충분합니다.",
	-- ["Hearth to {area:186}"] = "귀환석으로 {area:186}에 가기",
	-- ["Learn the {area:442} flight path on the hill south of the inn, then cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5929} sits in the woods to the north-west. Learn the {area:493} flight path in {area:2361} and fly to {area:702} (by way of {area:442})."] = "여관 남쪽 언덕에서 {area:442} 비행 경로를 배운 뒤 {spell:18960}을(를) 시전하세요. {npc:11802}은(는) {area:2361}에 있고, {quest:5929}은(는) 북서쪽 숲에 있습니다. {area:2361}에서 {area:493} 비행 경로를 배우고 ({area:442}을(를) 거쳐) {area:702}(으)로 날아가세요.",
	-- ["Nightsabers, Strigid Owls and Webwood Lurkers live along the road east. The moonwell is at the west edge of {area:260}."] = "흑호, 스트리기드 올빼미, 나무그물 늑대거미가 동쪽 길을 따라 삽니다. 달샘은 {area:260} 서쪽 끝에 있습니다.",
	-- ["Nightsabers, Strigid Owls and Webwood Lurkers roam all around {area:186} and along the road east; the lurkers also drop the recipe's spider legs. The moonwell is at the west edge of {area:260}."] = "흑호, 스트리기드 올빼미, 나무그물 늑대거미가 {area:186} 주변과 동쪽 길을 따라 돌아다니며, 늑대거미는 제조법에 쓸 거미 다리도 떨어뜨립니다. 달샘은 {area:260} 서쪽 끝에 있습니다.",
	-- ["North-east from Ursal's den, back to {area:186}."] = "우르살의 굴에서 북동쪽으로 {area:186}에 돌아가세요.",
	-- ["North-east from Ursal's den, back to {area:186}. {npc:6094} takes a {item:159} with the fronds and the vial: if you drank yours, buy another from {npc:6736} in this inn before you hand in."] = "우르살의 굴에서 북동쪽으로 {area:186}에 돌아가세요. {npc:6094}은(는) 잎과 약병과 함께 {item:159}을(를) 받습니다. 마셔 버렸다면 제출하기 전에 이 여관의 {npc:6736}에게서 하나 더 사세요.",
	-- ["South from the glade toward Ursal: Shayla walks the road west of {area:186}, from where the path down from the glade meets it south-west to the bend at about 38,54 and back."] = "숲에서 남쪽으로 우르살 쪽으로 가세요. 샤일라는 {area:186} 서쪽 길을 오갑니다. 숲에서 내려오는 길이 만나는 곳에서 남서쪽으로 약 38,54의 굽은 길까지 오갑니다.",
	-- ["South of the pools. The {object:6751} grows by the Hold; the furbolgs around it drop the rest of the fangs."] = "웅덩이 남쪽입니다. {object:6751}은(는) 나무옹이 요새 옆에 자랍니다. 그 주변의 펄볼그가 나머지 송곳니를 떨어뜨립니다.",
	-- ["South-east of Dolanaar, to {npc:2080}. Lasher Sproutlings wander around him on the shore."] = "돌라나르 남동쪽의 {npc:2080}에게 가세요. 덩굴손 묘목이 물가에서 그 주변을 돌아다닙니다.",
	-- ["South-west from {area:259}, past the {area:478}: Ursal prowls the far south of the island.\nCareful: Gnarlpine of roughly level 9-11 crowd the camp and sit close together, so it is easy to pull several at once. Take them on singly before you engage Ursal."] = "{area:259}에서 남서쪽으로 {area:478}을(를) 지나세요. 우르살은 섬 최남단을 배회합니다.\n주의: 9-11레벨가량의 나무옹이일족이 야영지에 몰려 가까이 붙어 있어 여러 마리가 한꺼번에 끌려오기 쉽습니다. 우르살과 싸우기 전에 하나씩 처치하세요.",
	-- ["Speak with {npc:6286}, south of the inn"] = "여관 남쪽의 {npc:6286}와(과) 대화하세요",
	-- ["Take the portal down to {area:702}. {npc:10118} stands on the dock, {npc:3838} by the hippogryphs."] = "차원문을 타고 {area:702}(으)로 내려가세요. {npc:10118}은(는) 부두에, {npc:3838}은(는) 히포그리프 옆에 있습니다.",
	-- ["Take the portal up from {area:702} to {npc:4217} in the {area:1658}."] = "{area:702}에서 차원문을 타고 올라가 {area:1658}의 {npc:4217}에게 가세요.",
	-- ["Take the road north-west from {area:186} again; she still lies beside it, on the way to {zone:1457}."] = "다시 {area:186}에서 북서쪽 길로 가세요. 그녀는 아직 {zone:1457}(으)로 가는 길가에 누워 있습니다.",
	-- ["Take the road north-west from {area:186} towards the {area:264}; she lies hurt beside it."] = "{area:186}에서 북서쪽 길을 따라 {area:264}(으)로 가세요. 그녀가 다친 채 길가에 누워 있습니다.",
	-- ["The Bloodfeather harpies nest on the slopes west and north of the glade."] = "붉은깃털일족 하피는 숲 서쪽과 북쪽 비탈에 둥지를 틀고 있습니다.",
	-- ["The moonwell and {npc:8584}"] = "달샘과 {npc:8584}",
	-- ["The moonwell sits north of {area:256}; {npc:8584} is a little further north-west. {quest:3522} lasts five minutes: fill the phial and go straight on to him."] = "달샘은 {area:256} 북쪽에 있고, {npc:8584}은(는) 조금 더 북서쪽에 있습니다. {quest:3522}은(는) 5분 동안만 유지되니 약병을 채우고 곧장 그에게 가세요.",
	-- ["The named harpies"] = "이름 있는 하피",
	-- ["The {area:264}"] = "{area:264}",
	-- ["The {object:6752} grows at the glade's north end, on the way: then north along the island's northern edge by {area:266}, {npc:7319}, a level 12 spider, lurks."] = "{object:6752}은(는) 가는 길인 숲 북쪽 끝에 자랍니다. 그다음 섬 북쪽 가장자리를 따라 북쪽으로 가면 {area:266} 옆에 12레벨 거미 {npc:7319}이(가) 숨어 있습니다.",
	-- ["Walk south along the west side of the island. Ursal prowls the far south, below the {area:478}."] = "섬 서쪽을 따라 남쪽으로 가세요. 투사 우르살은 {area:478} 아래, 남쪽 끝을 배회합니다.",
	-- ["Webwood Spiders"] = "나무그물거미",
	-- ["West along the road from {area:186}, before the turn north to the glade: Shayla walks the road from the arrow south-west to the bend at about 38,54 and back."] = "{area:186}에서 길을 따라 서쪽으로, 숲으로 가는 북쪽 갈림길 전입니다. 샤일라는 화살표 위치에서 남서쪽으로 약 38,54의 굽은 길까지 길을 오갑니다.",
	-- ["West from the webwoods to the {area:265}, then north along it to the glade: the timberlings along its banks drop the Mossy Tumors."] = "거미 지역에서 서쪽으로 {area:265}까지 간 뒤, 강을 따라 북쪽으로 숲까지 가세요. 강가의 나무괴물이 이끼 덮인 종양을 떨어뜨립니다.",
	-- ["With a profession learned, {npc:265811} also offers its Camping 101, which its trainer takes: alchemy and herbalism beside {npc:6286}, {skill:129} with {npc:6094} in the inn, skinning and leatherworking at the Maneweavers' camp on the road west."] = "전문 기술을 배웠다면 {npc:265811}에게서 야영 기초 퀘스트도 받을 수 있으며, 해당 기술의 상급자에게 가져가면 됩니다: 연금술과 약초채집은 {npc:6286} 옆, {skill:129}은(는) 여관의 {npc:6094}, 무두질과 가죽세공은 서쪽 길가의 메인위버 야영지입니다.",
	-- ["Young Nightsabers and Young Thistle Boars (level 1-2) roam around {area:256}: start with them. The Gnarlpine Totems stand in the woods west of the tree, where the Grells (2-3) roam: take them once the beasts are done."] = "새끼 흑호와 새끼 엉겅퀴멧돼지(1-2레벨)가 {area:256} 주변을 돌아다닙니다. 이들부터 잡으세요. 나무옹이일족 토템은 나무 서쪽 숲에 서 있으며, 그곳에 그렐(2-3)이 돌아다닙니다. 야수를 다 잡은 뒤 처리하세요.",
	-- ["Young Nightsabers and Young Thistle Boars roam around {area:256}. Grells carry {item:3297} in the woods west of the tree, where the Gnarlpine Totems stand."] = "새끼 흑호와 새끼 엉겅퀴멧돼지가 {area:256} 주변을 돌아다닙니다. 나무 서쪽 숲의 그렐이 {item:3297}을(를) 지니고 있으며, 그곳에 나무옹이일족 토템이 서 있습니다.",
	-- ["{area:186} quests"] = "{area:186} 퀘스트",
	-- ["{npc:11401}, in the Temple of the Moon: {spell:10797}"] = "달의 신전의 {npc:11401}: {spell:10797}",
	-- ["{npc:1996}: tame it with the {item:15908}"] = "{npc:1996}: {item:15908}(으)로 길들이세요",
	-- ["{npc:1998}: tame it with the {item:15908}"] = "{npc:1998}: {item:15908}(으)로 길들이세요",
	-- ["{npc:2043}: tame it with the {item:15908}"] = "{npc:2043}: {item:15908}(으)로 길들이세요",
	-- ["{npc:2150}, on the way back"] = "돌아오는 길의 {npc:2150}",
	-- ["{npc:265811}, alchemists: for {npc:3603}"] = "{npc:265811}, 연금술사: {npc:3603}에게",
	-- ["{npc:265811}, herbalists: for {npc:3604}"] = "{npc:265811}, 약초채집가: {npc:3604}에게",
	-- ["{npc:265811}, leatherworkers: for {npc:3605}"] = "{npc:265811}, 가죽세공사: {npc:3605}에게",
	-- ["{npc:265811}, skinners: for {npc:6287}"] = "{npc:265811}, 무두장이: {npc:6287}에게",
	-- ["{npc:265811}, {skill:129}: for {npc:6094}"] = "{npc:265811}, {skill:129}: {npc:6094}에게",
	-- ["{npc:272034} and {npc:272044} (level 10) fly just west of the moonwell. {npc:272046} (12) waits further north for the walk back from {npc:7319}."] = "{npc:272034}와(과) {npc:272044}(10레벨)은(는) 달샘 바로 서쪽에 날아다닙니다. {npc:272046}(12)은(는) 더 북쪽에 있으니 {npc:7319}에게서 돌아오는 길에 잡으세요.",
	-- ["{npc:272034} and {npc:272044} fly just west of the moonwell, {npc:272046} further north."] = "{npc:272034}와(과) {npc:272044}은(는) 달샘 바로 서쪽에, {npc:272046}은(는) 더 북쪽에 날아다닙니다.",
	-- ["{npc:3567}, back in {area:186}"] = "{area:186}(으)로 돌아가 {npc:3567}",
	-- ["{npc:3595}'s quest, {quest:97979}, asks for your two night elf racial spells: open your spellbook (P), cast {spell:1259799} and Shadowmeld once each, then hand it back to her."] = "{npc:3595}의 퀘스트 {quest:97979}은(는) 나이트 엘프 종족 주문 두 개를 요구합니다: 주문책(P)을 열고 {spell:1259799}과(와) 그림자 숨기를 한 번씩 시전한 뒤 그녀에게 제출하십시오.",
	-- ["{npc:3595}, inside the tree"] = "나무 안의 {npc:3595}",
	-- ["{npc:3595}, the priest trainer, on the ramp on the way down: {npc:3600} in {area:186} takes it"] = "내려가는 길에 경사로의 사제 상급자 {npc:3595}: {area:186}의 {npc:3600}에게 가져가세요",
	-- ["{npc:3603}, beside {npc:6286}: Camping 101, alchemists"] = "{npc:6286} 옆의 {npc:3603}: 야영 기초, 연금술사",
	-- ["{npc:3604}, beside {npc:6286}: Camping 101, herbalists"] = "{npc:6286} 옆의 {npc:3604}: 야영 기초, 약초채집가",
	-- ["{npc:3605}, beside him: Camping 101, leatherworkers"] = "그 옆의 {npc:3605}: 야영 기초, 가죽세공사",
	-- ["{npc:4200}'s fish stall is by the docks. Then take the boat to {zone:1453}."] = "{npc:4200}의 생선 가판대는 부두 옆에 있습니다. 그다음 배를 타고 {zone:1453}(으)로 가세요.",
	-- ["{npc:6094}, in the inn: Camping 101, {skill:129}"] = "여관 안의 {npc:6094}: 야영 기초, {skill:129}",
	-- ["{npc:6287}, camped beside the road before Shayla: Camping 101, skinners"] = "샤일라 앞 길가에서 야영 중인 {npc:6287}: 야영 기초, 무두장이",
	-- ["{npc:7318}, in the den"] = "굴 안의 {npc:7318}",
	-- ["{object:7510}, beside him"] = "그 옆의 {object:7510}",
	-- ["{quest:488} and the Starbreeze moonwell"] = "{quest:488}와(과) 별바람 마을 달샘",
	-- ["{quest:97979}: cast {spell:1259799} and Shadowmeld, then hand it back to {npc:3595}"] = "{quest:97979}: {spell:1259799}와(과) 그림자 숨기를 시전한 뒤 {npc:3595}에게 완료하세요",
	-- ["{quest:97979}: cast {spell:1259799} and {spell:20580}, then hand it back to {npc:3595}"] = "{quest:97979}: {spell:1259799}와(과) {spell:20580}을(를) 시전한 뒤 {npc:3595}에게 완료하세요",
}
