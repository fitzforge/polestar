-- Korean (koKR): the guide forever/alliance/human/01-elwynn-forest (forever/alliance/human/01-elwynn-forest.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Northshire Abbey
	-- {npc:823} Deputy Willem · {npc:197} Marshal McBride · {npc:951} Brother Paxton · {npc:247229} Daniel · {npc:196} Eagan Peltskinner
	["You start in front of the Abbey. {npc:823} stands at the foot of the steps, {npc:197} inside the hall, {npc:951} and {npc:247229} in the library to the right, {npc:196} outside the north-west corner."] = "대성당 앞에서 시작합니다. {npc:823}은(는) 계단 아래에, {npc:197}은(는) 홀 안에, {npc:951}와(과) {npc:247229}은(는) 오른쪽 도서관에, {npc:196}은(는) 북서쪽 모퉁이 밖에 있습니다.",
	-- {npc:197} Marshal McBride
	["{npc:197}, inside"] = "{npc:197}, 내부",
	-- {npc:459} Drusilla La Salle
	["{npc:459}, outside the Abbey"] = "{npc:459}, 대성당 밖",

	-- Step 2: Wolves
	["Wolves"] = "늑대",
	["Young Wolves and Timber Wolves roam the fields right around the Abbey."] = "새끼 늑대와 회색 늑대가 대성당 바로 주변 들판을 돌아다닙니다.",

	-- Step 3: Deputy Willem
	-- {npc:198} Khelden Bremen
	["Mages: {npc:198}, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart."] = "마법사: 마법사 상급자 {npc:198}은(는) 대성당 위층에 있습니다. 안쪽 계단을 이용하십시오. 화살표는 층을 구분하지 못합니다.",
	-- {npc:823} Deputy Willem
	["{npc:823}, back at the Abbey steps"] = "{npc:823}, 대성당 계단으로 돌아가기",

	-- Step 4: The kobold camp
	["The kobold camp"] = "코볼트 야영지",
	-- {npc:6} Kobold Vermin · {quest:91741} Nibbled-On Book
	["{npc:6} dig in the vineyards north-east of the Abbey. Now and then one drops a {quest:91741}: right-click it."] = "{npc:6}이(가) 대성당 북동쪽 포도밭을 파헤치고 있습니다. 가끔 {quest:91741}을(를) 떨어뜨리니 오른쪽 클릭하십시오.",

	-- Step 5: Northshire Abbey
	["Inside"] = "내부",
	-- {npc:247229} Daniel
	["{npc:247229}, in the library; inside"] = "{npc:247229}, 도서관, 안",

	-- Step 6: Echo Ridge Mine: kill these as you meet them
	-- {area:34} Echo Ridge Mine
	["{area:34}: kill these as you meet them"] = "{area:34}: 만나는 대로 처치하세요",
	-- {object:83763} Stolen Books · {quest:91741} Nibbled-On Book · {npc:951} Brother Paxton
	-- plural, as words: Kobold Workers = {npc:257} Kobold Worker
	["Follow the path north to the mine. Kobold Workers swarm outside it; every kobold in the valley can drop the {object:83763}.\nNow and then a kobold here drops a {quest:91741}: right-click it and hand it to {npc:951} on your next Abbey stop."] = "길을 따라 북쪽 광산으로 가십시오. 코볼트 일꾼({npc:257})이 광산 밖에 우글거리고, 골짜기의 모든 코볼트가 {object:83763}을(를) 떨어뜨릴 수 있습니다.\n가끔 이곳 코볼트가 {quest:91741}을(를) 떨어뜨립니다: 오른쪽 클릭하여 다음에 수도원에 들를 때 {npc:951}에게 주십시오.",

	-- Step 7: Northshire Abbey
	-- {npc:248415} Tordrin Sternblade · {npc:198} Khelden Bremen
	["{npc:248415} stands behind the Abbey, by the stables. {npc:198}, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:248415}은(는) 대성당 뒤편 마구간 옆에 있습니다. 마법사 상급자 {npc:198}은(는) 대성당 위층에 있습니다. 안쪽 계단을 이용하십시오. 화살표는 층을 구분하지 못합니다.",
	-- {npc:911} Llane Beshere
	["{npc:911}, the warrior trainer; inside"] = "{npc:911}, 전사 상급자, 안",
	-- {npc:925} Brother Sammuel
	["{npc:925}, the paladin trainer"] = "{npc:925}, 성기사 상급자",
	-- {npc:248415} Tordrin Sternblade
	["{npc:248415}, by the Abbey"] = "{npc:248415}, 대성당 옆",
	-- {npc:915} Jorik Kerridan
	["{npc:915}, the rogue trainer"] = "{npc:915}, 도적 상급자",
	-- {npc:375} Priestess Anetta
	["{npc:375}, the priest trainer"] = "{npc:375}, 사제 상급자",
	-- {npc:198} Khelden Bremen
	["{npc:198}, the mage trainer, inside the Abbey"] = "{npc:198}, 마법사 상급자, 대성당 안",

	-- Step 8: The Defias camp
	["The Defias camp"] = "데피아즈단 야영지",
	-- plural, as words: Defias Thugs = {npc:38} Defias Thug
	["Defias Thugs camp in the clearing east of the Abbey and along the valley's east side."] = "데피아즈단원이 대성당 동쪽 빈터와 골짜기 동쪽을 따라 야영하고 있습니다.",
	-- plural, as words: Red Burlap Bandanas = {item:752} Red Burlap Bandana
	["Red Burlap Bandanas"] = "붉은 삼베 복면",
	-- {item:6785} Powers of the Void · {object:83763} Stolen Books
	["{item:6785}: the {object:83763} in the Defias camp"] = "{item:6785}: 데피아즈단 야영지의 {object:83763}",

	-- Step 9: Deputy Willem
	["She stands by her cart at the vineyard east of the Abbey."] = "그녀는 대성당 동쪽 포도밭의 수레 옆에 있습니다.",

	-- Step 10: The vineyards and Garrick Padfoot
	-- {npc:103} Garrick Padfoot
	["The vineyards and {npc:103}"] = "포도밭과 {npc:103}",
	-- {npc:103} Garrick Padfoot
	["The crates of grapes lie in the vineyards behind the Defias. {npc:103} waits by the cabin at the east end of the valley."] = "포도 상자는 데피아즈단 뒤쪽 포도밭에 있습니다. {npc:103}은(는) 골짜기 동쪽 끝 오두막 옆에서 기다립니다.",

	-- Step 12: Kelsey Fargo
	-- {quest:91752} The Big Picture · {npc:248362} Shinyfinder Narf
	["She stands outside the mine entrance. Her next errand, {quest:91752}, sends you after {npc:248362} inside, a level 3 elite: the guide gives it from level 5, when he is two levels under you."] = "그녀는 광산 입구 밖에 서 있습니다. 그녀의 다음 심부름 {quest:91752}은(는) 안에 있는 3레벨 정예 {npc:248362}을(를) 잡으러 보냅니다: 가이드는 그가 두 레벨 낮아지는 5레벨부터 이 퀘스트를 줍니다.",

	-- Step 13: The Big Picture
	-- {quest:91752} The Big Picture · {npc:248362} Shinyfinder Narf
	["From level 5: Kelsey's {quest:91752}. {npc:248362} (3, elite) is two levels under you then."] = "5레벨부터: 켈시의 {quest:91752}. 그때 {npc:248362}(3, 정예)은(는) 당신보다 두 레벨 낮습니다.",
	-- {npc:247226} Kelsey Fargo
	["{npc:247226}, outside the mine"] = "{npc:247226}, 광산 밖",

	-- Step 14: Inside Echo Ridge Mine
	-- {area:34} Echo Ridge Mine
	["Inside {area:34}"] = "{area:34} 안",
	-- {npc:248362} Shinyfinder Narf · {quest:91741} Nibbled-On Book · {npc:951} Brother Paxton
	-- plural, as words: Kobold Laborers = {npc:80} Kobold Laborer
	["Kobold Laborers work the tunnels inside the mine. {npc:248362} waits down the second turn on the right.\nNow and then a Laborer drops a {quest:91741}: right-click it and hand it to {npc:951} at the Abbey after the mine.\nCareful: {npc:248362} (3) is elite: below level 5, leave him be."] = "코볼트 노동자({npc:80})가 광산 안 터널에서 일합니다. {npc:248362}은(는) 오른쪽 두 번째 모퉁이에서 기다립니다.\n가끔 노동자가 {quest:91741}을(를) 떨어뜨립니다: 오른쪽 클릭하여 광산을 나온 뒤 수도원의 {npc:951}에게 주십시오.\n주의: {npc:248362}(3)은(는) 정예입니다: 5레벨 전에는 건드리지 마십시오.",
	-- {npc:80} Kobold Laborer · {area:34} Echo Ridge Mine
	["{npc:80} walks around {area:34}: look inside the circle on the map"] = "{npc:80}은(는) {area:34} 주변을 돌아다닙니다: 지도의 원 안을 살펴보세요",

	-- Step 15: Shinyfinder Narf
	-- {npc:248362} Shinyfinder Narf
	["From level 5 {npc:248362}, a level 3 elite, is two levels under you: he waits down the second turn on the right inside the mine.\nCareful: clear the Laborers around him first and fight him at full health."] = "5레벨부터 3레벨 정예 {npc:248362}은(는) 당신보다 두 레벨 낮습니다: 광산 안 오른쪽 두 번째 모퉁이에서 기다립니다.\n주의: 먼저 주변의 노동자를 정리하고 생명력이 가득할 때 싸우십시오.",

	-- Step 16: Northshire Abbey
	-- {npc:823} Deputy Willem
	["{npc:823}, at the Abbey steps"] = "{npc:823}, 대성당 계단",
	-- {npc:375} Priestess Anetta · {npc:377} Priestess Josetta · {area:87} Goldshire
	["{npc:375}, the priest trainer: {npc:377} in {area:87} takes it"] = "{npc:375}, 사제 상급자: {area:87}의 {npc:377}이(가) 받습니다",
	-- {npc:952} Brother Neals
	["{npc:952}, upstairs"] = "{npc:952}, 위층",

	-- Step 17: Northshire Abbey
	-- {area:87} Goldshire
	["his kobold tracker shows the kobolds to click on the road to {area:87}"] = "그의 코볼트 추적기가 {area:87}(으)로 가는 길에 클릭할 코볼트를 보여 줍니다",
	-- {npc:6774} Falkhaan Isenstrider
	["{npc:6774}, by the stables south of the Abbey"] = "{npc:6774}, 대성당 남쪽 마구간 옆",

	-- Step 19: Goldshire
	-- {area:87} Goldshire · {npc:240} Marshal Dughan · {npc:241} Remy "Two Times" · {npc:295} Innkeeper Farley · {npc:253} William Pestle · {quest:5624} Garments of the Light · {spell:613} Lesser Heal · {npc:377} Priestess Josetta
	["Follow the road south out of the valley to {area:87}. {npc:240} stands outside the smithy on the west side of the road, {npc:241} by the road south of it, and {npc:295} and {npc:253} in the Lion's Pride Inn across the road.\nPriests: {quest:5624} counts only {spell:613} (Rank 2). {npc:377} trains priests too: learn it from her now if you have not yet."] = "길을 따라 남쪽으로 골짜기를 빠져나가 {area:87}(으)로 가십시오. {npc:240}은(는) 길 서쪽 대장간 밖에, {npc:241}은(는) 그 남쪽 길가에, {npc:295}와(과) {npc:253}은(는) 길 건너편 사자무리 여관에 있습니다.\n사제: {quest:5624}은(는) {spell:613}(2레벨)만 인정됩니다. {npc:377}도 사제를 훈련시키니, 아직 배우지 않았다면 지금 배우십시오.",
	-- {npc:295} Innkeeper Farley
	["{npc:295}, inside"] = "{npc:295}, 내부",
	-- {npc:253} William Pestle
	["{npc:253}, inside"] = "{npc:253}, 내부",
	-- {npc:377} Priestess Josetta
	["{npc:377}, upstairs"] = "{npc:377}, 위층",
	-- {npc:377} Priestess Josetta · {npc:12423} Guard Roberts · {area:18} Crystal Lake
	["{npc:377}: heal {npc:12423} at {area:18}"] = "{npc:377}: {area:18}에서 {npc:12423} 치유하기",

	-- Step 22: Sam Sarsaparilla
	-- {npc:263399} Sam Sarsaparilla · {skill:129} First Aid · {area:87} Goldshire · {area:24} Northshire Abbey · {area:88} Eastvale Logging Camp · {zone:1453} Stormwind
	["{npc:263399} camps north-east of the inn. With a profession learned, he also offers its Camping 101, which its trainer takes: skinning, leatherworking and fishing on the lake shore, {skill:129} and blacksmithing in {area:87}, herbalism and alchemy back in {area:24}, tailoring at the {area:88}, mining, engineering and enchanting in {zone:1453}."] = "{npc:263399}은(는) 여관 북동쪽에서 야영합니다. 전문 기술을 배웠다면 해당 야영 101도 주며, 그 상급자가 받습니다: 무두질, 가죽세공, 낚시는 호숫가, {skill:129}와(과) 대장기술은 {area:87}, 약초채집과 연금술은 다시 {area:24}, 재봉술은 {area:88}, 채광, 기계공학, 마법부여는 {zone:1453}.",
	-- {spell:1229451} Boosted Rest
	["Sit (/sit) by his campfire until you have {spell:1229451}"] = "{spell:1229451} 효과를 얻을 때까지 그의 모닥불 옆에 앉으세요(/앉기)",

	-- Step 23: Camping 101: Skinning
	-- {npc:6306} Helene Peltskinner · {skill:393} Skinning
	["{npc:6306} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} 숙련도가 20이 되면 {npc:6306}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:6306} Helene Peltskinner
	["{npc:263399}: for {npc:6306} on the lake shore"] = "{npc:263399}: 호숫가의 {npc:6306}에게",

	-- Step 24: Camping 101: Leatherworking
	-- {npc:1632} Adele Fielder · {skill:165} Leatherworking
	["{npc:1632} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} 숙련도가 20이 되면 {npc:1632}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1632} Adele Fielder
	["{npc:263399}: for {npc:1632} on the lake shore"] = "{npc:263399}: 호숫가의 {npc:1632}에게",

	-- Step 25: Camping 101: Fishing
	-- {npc:1651} Lee Brown · {skill:356} Fishing
	["{npc:1651} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} 숙련도가 20이 되면 {npc:1651}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1651} Lee Brown
	["{npc:263399}: for {npc:1651} on the lake shore"] = "{npc:263399}: 호숫가의 {npc:1651}에게",

	-- Step 26: Camping 101: First Aid
	-- {npc:2329} Michelle Belle · {skill:129} First Aid
	["{npc:2329} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} 숙련도가 20이 되면 {npc:2329}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:2329} Michelle Belle
	["{npc:263399}: for {npc:2329} in the Lion's Pride Inn"] = "{npc:263399}: 사자무리 여관의 {npc:2329}에게",

	-- Step 27: Camping 101: Blacksmithing
	-- {npc:514} Smith Argus · {skill:164} Blacksmithing
	["{npc:514} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} 숙련도가 20이 되면 {npc:514}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:514} Smith Argus · {area:87} Goldshire
	["{npc:263399}: for {npc:514} at the {area:87} smithy"] = "{npc:263399}: {area:87} 대장간의 {npc:514}에게",

	-- Step 28: Camping 101: Herbalism
	-- {npc:1218} Herbalist Pomeroy · {skill:182} Herbalism
	["{npc:1218} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} 숙련도가 20이 되면 {npc:1218}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1218} Herbalist Pomeroy · {area:24} Northshire Abbey
	["{npc:263399}: for {npc:1218} in {area:24}"] = "{npc:263399}: {area:24}의 {npc:1218}에게",

	-- Step 29: Camping 101: Alchemy
	-- {npc:1215} Alchemist Mallory · {skill:171} Alchemy
	["{npc:1215} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:171} 숙련도가 20이 되면 {npc:1215}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1215} Alchemist Mallory · {area:24} Northshire Abbey
	["{npc:263399}: for {npc:1215} in {area:24}"] = "{npc:263399}: {area:24}의 {npc:1215}에게",

	-- Step 30: Camping 101: Tailoring
	-- {npc:1103} Eldrin · {skill:197} Tailoring
	["{npc:1103} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} 숙련도가 20이 되면 {npc:1103}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:1103} Eldrin · {area:88} Eastvale Logging Camp
	["{npc:263399}: for {npc:1103} at the {area:88}"] = "{npc:263399}: {area:88}의 {npc:1103}에게",

	-- Step 31: Camping 101: Mining
	-- {npc:5513} Gelman Stonehand · {skill:186} Mining
	["{npc:5513} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} 숙련도가 20이 되면 {npc:5513}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:5513} Gelman Stonehand · {zone:1453} Stormwind · {object:28027} Dwarven District
	["{npc:263399}: for {npc:5513} in {zone:1453}'s {object:28027}"] = "{npc:263399}: {zone:1453} {object:28027}의 {npc:5513}에게",

	-- Step 32: Camping 101: Engineering
	-- {npc:11026} Sprite Jumpsprocket · {skill:202} Engineering
	["{npc:11026} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:202} 숙련도가 20이 되면 {npc:11026}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:11026} Sprite Jumpsprocket · {zone:1453} Stormwind · {object:28027} Dwarven District
	["{npc:263399}: for {npc:11026} in {zone:1453}'s {object:28027}"] = "{npc:263399}: {zone:1453} {object:28027}의 {npc:11026}에게",

	-- Step 33: Camping 101: Enchanting
	-- {npc:11068} Betty Quin · {skill:333} Enchanting
	["{npc:11068} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:333} 숙련도가 20이 되면 {npc:11068}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:263399} Sam Sarsaparilla · {npc:11068} Betty Quin · {zone:1453} Stormwind
	["{npc:263399}: for {npc:11068} in {zone:1453}"] = "{npc:263399}: {zone:1453}의 {npc:11068}에게",

	-- Step 34: Helene Peltskinner
	["talk to the trainer"] = "상급자와 대화하기",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}, on the lake shore east of town; inside"] = "{npc:6306}, 마을 동쪽 호숫가; 실내",

	-- Step 35: Adele Fielder
	-- {npc:1632} Adele Fielder · {npc:6306} Helene Peltskinner
	["{npc:1632}, beside {npc:6306}"] = "{npc:1632}, {npc:6306} 옆",

	-- Step 36: The lake shore
	["The lake shore"] = "호숫가",
	-- {npc:6306} Helene Peltskinner · {npc:383} Jason Mathers · {npc:1651} Lee Brown · {area:18} Crystal Lake
	["{npc:6306}, {npc:383} and {npc:1651} stand on the shore of {area:18} east of town."] = "{npc:6306}, {npc:383}, {npc:1651}은(는) 마을 동쪽 {area:18} 호숫가에 있습니다.",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}: skinners only, the pelts are skinned; inside"] = "{npc:6306}: 무두질 전용, 가죽은 무두질로 얻습니다. 안",

	-- Step 38: Crystal Lake
	-- plural, as words: Fishing Traps = {object:694772} Fishing Trap
	["The Fishing Traps sit along the west shore of the lake."] = "{object:694772}은(는) 호수 서쪽 기슭을 따라 놓여 있습니다.",

	-- Step 39: Guard Roberts
	-- {npc:12423} Guard Roberts · {area:18} Crystal Lake · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	-- plural, as words: Fishing Traps = {object:694772} Fishing Trap
	["{npc:12423} kneels wounded by a tree on the west shore of {area:18}, among the Fishing Traps. Cast {spell:613} (Rank 2) on him, then {spell:1243}: Rank 1 of {spell:613} does not count. He walks off once both land and is back in about 3 minutes."] = "{npc:12423}은(는) {area:18} 서쪽 기슭의 낚시 덫 사이, 나무 옆에 부상을 입고 무릎 꿇고 있습니다. 그에게 {spell:613}(2레벨)을 시전한 뒤 {spell:1243}을(를) 시전하십시오. {spell:613} 1레벨은 인정되지 않습니다. 두 주문이 모두 적용되면 떠나며, 약 3분 뒤에 돌아옵니다.",
	-- {npc:12423} Guard Roberts
	["Heal and fortify {npc:12423}"] = "{npc:12423} 치유 및 강화하기",

	-- Step 41: Crystal Lake: kill these as you meet them
	-- {area:18} Crystal Lake
	["{area:18}: kill these as you meet them"] = "{area:18}: 만나는 대로 처치하세요",
	-- plural, as words: Murloc Streamrunners = {npc:735} Murloc Streamrunner · Junk Piles = {object:694785} Junk Pile
	["Murlocs and Murloc Streamrunners hold the east shore; the Junk Piles lie in their camp. Careful: the murlocs stand close together, so a fight easily pulls two or three at once: pull them one at a time from the edge of the camp, and don't chase one into the next group."] = "멀록과 멀록 길잡이가 동쪽 기슭을 차지하고 있으며, 잡동사니 더미는 그들의 야영지에 있습니다. 주의: 멀록들이 서로 가까이 붙어 있어 전투 중에 두세 마리가 한꺼번에 끌려오기 쉽습니다. 야영지 가장자리에서 한 마리씩 끌어내고, 쫓아가다 다음 무리로 들어가지 마십시오.",

	-- Step 43: Goldshire
	-- {npc:1430} Tomas · {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["{npc:1430} cooks in the inn's kitchen. {npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:1430}은(는) 여관 부엌에서 요리하고 있습니다. {npc:377}(사제), {npc:328}(마법사), {npc:917}(도적)은(는) 여관 위층에 있습니다. 안쪽 계단을 이용하십시오. 화살표는 층을 구분하지 못합니다.",
	-- {npc:1430} Tomas
	["{npc:1430}: Camping 101 asks you to learn it; below ground"] = "",
	-- {npc:377} Priestess Josetta · {item:16605} Friar's Robes of the Light
	["{npc:377}, upstairs: {item:16605}"] = "{npc:377}, 위층: {item:16605}",

	-- Step 44: Michelle Belle
	-- {npc:2329} Michelle Belle
	["{npc:2329}, in the Lion's Pride Inn"] = "{npc:2329}, 사자무리 여관 안",

	-- Step 45: Smith Argus
	-- {npc:514} Smith Argus
	["{npc:514}, at the smithy across the road"] = "{npc:514}, 길 건너 대장간",

	-- Step 46: Herbalist Pomeroy
	-- {npc:1218} Herbalist Pomeroy · {area:87} Goldshire
	["{npc:1218}, north of {area:87}"] = "{npc:1218}, {area:87} 북쪽",

	-- Step 47: Alchemist Mallory
	-- {npc:1215} Alchemist Mallory · {npc:1218} Herbalist Pomeroy
	["{npc:1215}, beside {npc:1218}"] = "{npc:1215}, {npc:1218} 옆",

	-- Step 48: Maybell Maclure
	-- {area:87} Goldshire · {area:64} Maclure Vineyards · {npc:251} Maybell Maclure
	["Follow the road south out of {area:87} to the {area:64}. {npc:251} waits by the house."] = "길을 따라 남쪽으로 {area:87}을(를) 빠져나가 {area:64}(으)로 가십시오. {npc:251}이(가) 집 옆에서 기다립니다.",

	-- Step 49: Tommy Joe Stonefield
	["He stands by the river west of the farm."] = "그는 농장 서쪽 강가에 있습니다.",

	-- Step 50: The Stonefield Farm
	["The Stonefield farm is west of the mine. Ma and \"Auntie\" Bernice stand by the house.\nShe sits inside the farmhouse."] = "스톤필드 농장은 광산 서쪽에 있습니다.\n그녀는 농가 안에 앉아 있습니다. 스톤필드 부인과 버니스 \"아줌마\"가 집 옆에 있습니다.",

	-- Step 51: Billy Maclure
	-- {area:64} Maclure Vineyards
	["Billy plays in the {area:64}, east of the mine."] = "빌리는 광산 동쪽 {area:64}에서 놀고 있습니다.",

	-- Step 52: Elwynn Forest: kill these as you meet them
	-- {zone:1429} Elwynn Forest
	["{zone:1429}: kill these as you meet them"] = "{zone:1429}: 만나는 대로 처치하세요",
	-- {object:694855} Overgrown Duskweed
	-- plural, as words: Stonetusk Boars = {npc:113} Stonetusk Boar
	["{object:694855} grows in the fields around the vineyards and the Stonefield farm; Stonetusk Boars around them give the blood.\nStonetusk Boars graze between the vineyards and the farm."] = "{object:694855}은(는) 포도밭과 스톤필드 농장 주변 밭에서 자라며, 주변의 돌엄니멧돼지가 피를 줍니다.\n돌엄니멧돼지는 포도밭과 농장 사이에서 풀을 뜯습니다.",
	-- {item:286215} Vial of Animal Blood
	-- plural, as words: Stonetusk Boars = {npc:113} Stonetusk Boar
	["{item:286215}: Stonetusk Boars"] = "{item:286215}: 돌엄니멧돼지",
	["Chunks of Boar Meat"] = "멧돼지 고기",

	-- Step 53: "Auntie" Bernice Stonefield
	["\"Auntie\" Bernice Stonefield"] = "버니스 \"아줌마\" 스톤필드",

	-- Step 55: Maclure Vineyards: kill these as you meet them
	-- {area:64} Maclure Vineyards
	["{area:64}: kill these as you meet them"] = "{area:64}: 만나는 대로 처치하세요",
	-- {npc:248464} Nimsy
	-- plural, as words: Kobold Miners = {npc:40} Kobold Miner
	["The mine is west of the vineyards. Kobold Miners and Tunnelers fill both levels; {npc:248464}, a named kobold, holds the picture book in the lower tunnels. {npc:248464} is elite: grouping up is advised."] = "광산은 포도밭 서쪽에 있습니다. 코볼트 광부와 코볼트 굴착꾼이 두 층 모두에 가득합니다. 이름 있는 코볼트 {npc:248464}이(가) 아래쪽 터널에서 그림책을 가지고 있습니다. {npc:248464}은(는) 정예이므로 파티를 권장합니다.",
	["Walk through the mine"] = "광산 안을 걸어가기",
	-- plural, as words: Large Candles = {item:772} Large Candle
	["Large Candles"] = "큰 양초",

	-- Step 56: Maclure Vineyards: kill these as you meet them
	-- {npc:248464} Nimsy
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:248464} (level 6 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "정예 몹입니다: 파티를 권장하니 함께할 사람을 찾아보세요. {npc:248464}(6레벨 정예)은(는) 2인 파티가 필요합니다. 혼자라면 건너뛰십시오. 경로에서 사냥으로 경험치를 보충하게 됩니다.",
	-- plural, as words: Lost Books = {item:248001} Lost Book · Kobold Miners = {npc:40} Kobold Miner
	["Lost Books: Kobold Miners and Tunnelers"] = "잃어버린 책: 코볼트 광부와 코볼트 채굴꾼",
	-- {npc:248464} Nimsy
	["Fun with Elementals: {npc:248464}"] = "그림책: 정령과 놀기: {npc:248464}",

	-- Step 57: Goldtooth
	-- {quest:87} Goldtooth · {area:57} Fargodeep Mine · {item:1972} Westfall Deed · {npc:248464} Nimsy · {npc:79} Narg the Taskmaster
	-- plural, as words: Defias Bandits = {npc:116} Defias Bandit
	["{quest:87} is inside the {area:57}, not on the hill above it: go in at the mouth and keep left to the back of the mine floor; don't take the stairs up. Defias Bandits around the vineyards drop a {item:1972} now and then: right-click it.\nCareful: {npc:248464} (6), a kobold deep in the mine, is elite, and {npc:79} (10, rare) walks the tunnels: pull the kobolds one at a time."] = "{quest:87}은(는) 언덕 위가 아니라 {area:57} 안에 있습니다. 입구로 들어가 왼쪽을 따라 광산 바닥 안쪽까지 가세요. 위층 계단은 오르지 마세요. 포도밭 주변의 데피아즈단 좀도둑이 가끔 {item:1972}을(를) 떨어뜨리니 오른쪽 클릭하세요.\n주의: 광산 깊은 곳의 코볼트 {npc:248464}(6)은(는) 정예이고, {npc:79}(10, 희귀)이(가) 터널을 돌아다닙니다. 코볼트를 하나씩 끌어오세요.",
	-- {item:981} Bernice's Necklace
	["{item:981}; below ground"] = "{item:981}, 지하",

	-- Step 58: Goldshire
	-- {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["{npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:377}(사제), {npc:328}(마법사), {npc:917}(도적)은(는) 여관 위층에 있습니다. 안쪽 계단을 이용하십시오. 화살표는 층을 구분하지 못합니다.",
	-- {npc:279} Morgan Pestle · {zone:1453} Stormwind · {zone:1436} Westfall
	["{npc:279} in {zone:1453} takes it (the {zone:1436} guide)"] = "{zone:1453}의 {npc:279}이(가) 받습니다({zone:1436} 가이드)",

	-- Step 60: Level 8.39
	["Level 8.39"] = "레벨 8.39",
	-- {quest:91775} Book Return
	["If you skipped {quest:91775}, grind here to level 8.39 to stay on the route's plan."] = "{quest:91775}을(를) 건너뛰었다면 경로 계획을 따르기 위해 이곳에서 레벨 8.39까지 사냥하십시오.",
	-- {npc:40} Kobold Miner
	["grind on {npc:40}"] = "{npc:40} 사냥",

	-- Step 61: Class trainer
	["Class trainer"] = "직업 전문가",

	-- Step 62: Shaman trainer
	["Shaman trainer"] = "주술사 교관",
	-- {npc:257446} Teo Hammerstorm · {zone:1426} Dun Morogh · {area:87} Goldshire
	["{npc:257446} in {zone:1426}; {area:87} has no shaman trainer"] = "{zone:1426}의 {npc:257446}, {area:87}에는 주술사 상급자가 없습니다",

	-- Step 63: Druid trainer
	["Druid trainer"] = "드루이드 상급자",
	-- {npc:5504} Sheldras Moontree · {zone:1453} Stormwind · {area:87} Goldshire
	["{npc:5504} in {zone:1453}; {area:87} has no druid trainer"] = "{zone:1453}의 {npc:5504}, {area:87}에는 드루이드 상급자가 없습니다",

	-- Step 64: Jason Mathers
	-- {area:87} Goldshire · {npc:383} Jason Mathers
	["Head east out of {area:87} along the lake shore. {npc:383} stands on the shore north-east of town."] = "호숫가를 따라 {area:87}에서 동쪽으로 가십시오. {npc:383}은(는) 마을 북동쪽 호숫가에 있습니다.",

	-- Step 65: Crystal Lake: kill these as you meet them
	-- {area:91} Tower of Azora · {npc:276180} Elder Finseer · {npc:261} Guard Thomas
	-- plural, as words: Prowlers = {npc:118} Prowler
	["The murlocs on the east shore drop the kelp. Skinners: Gray Forest Wolves roam the woods between the lake and the {area:91}; Prowlers further east give pelts too.\nCareful: {npc:276180}, a level 11 rare murloc, walks the river by {npc:261}' bridge, east of the Prowlers' woods: leave him be."] = "동쪽 기슭의 멀록이 해초를 떨어뜨립니다. 무두질: 회색 숲늑대가 호수와 {area:91} 사이 숲을 돌아다니며, 더 동쪽의 굶주린 늑대도 가죽을 줍니다.\n주의: 11레벨 희귀 멀록인 {npc:276180}이(가) 굶주린 늑대 숲 동쪽, {npc:261}의 다리 옆 강을 따라 돌아다닙니다. 건드리지 마세요.",
	-- plural, as words: Crystal Kelp Fronds = {item:1256} Crystal Kelp Frond
	["Crystal Kelp Fronds"] = "투명한 해초 잎",

	-- Step 66: The Tower of Azora
	-- {area:91} Tower of Azora
	["The {area:91}"] = "{area:91}",
	-- {npc:248242} Hamish Bergwort · {npc:248248} Blixie Fitzwink
	["{npc:248242} and {npc:248248} stand at the foot of the tower."] = "{npc:248242}와(과) {npc:248248}은(는) 탑 아래에 있습니다.",

	-- Step 67: The bridge
	["The bridge"] = "다리",
	-- {npc:261} Guard Thomas · {npc:248265} Ormin Pelford
	["{npc:261} guards the bridge on the road east; {npc:248265} stands just across it."] = "{npc:261}이(가) 동쪽 길의 다리를 지키며, {npc:248265}은(는) 바로 건너편에 있습니다.",

	-- Step 68: Downstream and Princess
	-- {quest:91733} Downstream · {npc:330} Princess
	["{quest:91733} and {npc:330}"] = "{quest:91733}와(과) {npc:330}",
	-- {item:247813} Waterlogged Saw · {npc:330} Princess · {area:62} Brackwell Pumpkin Patch · {npc:390} Porcine Entourage · {npc:261} Guard Thomas · {npc:248278} Croaky
	-- plural, as words: Young Forest Bears = {npc:822} Young Forest Bear · Prowlers = {npc:118} Prowler
	["The {item:247813}, Axe and Toolbox lie in the river south of the bridge. {npc:330}, a big boar, roots in the {area:62} west of the river with her {npc:390}: pull the piglets away first. Kill Young Forest Bears on the way; the Prowlers (level 9-10) wait for the walk back to {npc:261}, after the logging camp and the mine. Careful: {npc:248278} is a level 11 elite on the murloc shore. Only go for his head with a group; otherwise leave him: it's optional."] = "{item:247813}, 도끼, 연장통은 다리 남쪽 강에 있습니다. 큰 멧돼지인 {npc:330}은(는) 강 서쪽 {area:62}에서 {npc:390}와(과) 함께 땅을 파헤칩니다. 새끼 돼지부터 떼어 내세요. 가는 길에 새끼곰을 처치하세요. 굶주린 늑대(9-10레벨)는 벌목장과 광산을 마친 뒤 {npc:261}에게 돌아가는 길에 잡으세요. 주의: {npc:248278}은(는) 멀록 해안의 11레벨 정예입니다. 파티가 있을 때만 그의 머리를 노리세요. 아니면 건드리지 마세요. 선택 사항입니다.",

	-- Step 69: Croaky
	-- {npc:248278} Croaky · {quest:91740} Croaky's Head
	["{npc:248278} is a level 11 elite on the murloc shore south of the bridge: grouping up is encouraged, look for people to do it with. {quest:91740} needs a group of 2. Skip it if you are alone: the route has you grind the XP back. Right-click the head for its quest."] = "{npc:248278}은(는) 다리 남쪽 멀록 해안에 있는 11레벨 정예입니다: 파티를 권장하니 함께할 사람을 찾아보세요. {quest:91740}은(는) 2인 파티가 필요합니다. 혼자라면 건너뛰십시오. 경로에서 사냥으로 경험치를 보충하게 됩니다. 머리를 오른쪽 클릭하여 퀘스트를 받으십시오.",

	-- Step 71: Level 8.85
	["Level 8.85"] = "레벨 8.85",
	-- {quest:91740} Croaky's Head
	["If you skipped {quest:91740}, grind here to level 8.85 to stay on the route's plan."] = "{quest:91740}을(를) 건너뛰었다면 경로 계획을 따르기 위해 이곳에서 레벨 8.85까지 사냥하십시오.",
	-- {npc:1922} Gray Forest Wolf
	["grind on {npc:1922}"] = "{npc:1922} 사냥",

	-- Step 73: The Eastvale Logging Camp
	-- {area:88} Eastvale Logging Camp
	["The {area:88}"] = "{area:88}",
	-- {area:86} Stone Cairn Lake
	["The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it.\nCareful: Elmpaw, a level 12 elite gnoll, walks the woods and hills from the logging camp north to {area:86} and the gnoll camps: keep clear of him when you see him coming."] = "야영지는 다리 북동쪽에 있습니다. 나무 묶음은 야영지 주변과 그 북쪽 숲에 놓여 있습니다.\n주의: 12레벨 정예 놀인 엘름포가 벌목장에서 북쪽 {area:86}와(과) 놀 야영지까지 숲과 언덕을 돌아다닙니다. 다가오는 것이 보이면 피하세요.",
	-- {npc:278} Sara Timberlain
	["{npc:278}, inside"] = "{npc:278}, 내부",

	-- Step 74: A half-eaten body
	["It lies by the river north-west of the logging camp."] = "벌목장 북서쪽 강가에 있습니다.",

	-- Step 75: Stone Cairn Lake
	-- {area:86} Stone Cairn Lake · {object:56} Rolf's corpse · {npc:6866} Defias Bodyguard
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard · Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Defias Rogue Wizards camp on the shores of {area:86}; they drop the Red Linen Bandanas too. {object:56} lies in the murloc village on the north-east shore.\nCareful: the Rogue Wizards cast from range and a {npc:6866} (10) walks the shore with them: pull them one at a time."] = "데피아즈단 견습마술사가 {area:86} 기슭에 야영하며, 붉은 리넨 복면도 떨어뜨립니다. {object:56}은(는) 북동쪽 기슭의 멀록 마을에 있습니다.\n주의: 견습마술사는 원거리에서 주문을 쓰고, {npc:6866}(10)이(가) 함께 기슭을 돌아다닙니다. 한 마리씩 끌어오세요.",
	-- plural, as words: Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Red Linen Bandanas"] = "붉은 리넨 복면",

	-- Step 76: The gnoll camps
	["The gnoll camps"] = "놀 야영지",
	-- {area:86} Stone Cairn Lake · {quest:91725} Stolen Enchanting Supplies
	["Riverpaw gnolls camp in the hills west of {area:86}; the {quest:91725} lie in their camps."] = "갈퀴발일족 놀이 {area:86} 서쪽 언덕에 야영하며, {quest:91725}은(는) 그들의 야영지에 있습니다.",

	-- Step 77: The Jasperlode Mine's entrance
	-- {quest:76} The Jasperlode Mine
	["{quest:76}'s entrance"] = "{quest:76} 입구",

	-- Step 78: Jasperlode Mine: kill these as you meet them
	-- {area:54} Jasperlode Mine
	["{area:54}: kill these as you meet them"] = "{area:54}: 만나는 대로 처치하세요",
	-- {item:247816} Mining Tools · {npc:471} Mother Fang · {npc:248474} Geosculptor Yip
	-- plural, as words: Kobold Geomancers = {npc:476} Kobold Geomancer · Mine Spiders = {npc:43} Mine Spider
	["The mine is south-west of the gnoll camps. {item:247816} lie near the entrance; Kobold Geomancers hold the tunnels.\nCareful: {npc:471} (7-10), the Mine Spiders (7-9) and {npc:248474} (7) are elites deep in the mine: pull the kobolds one at a time near the entrance and back out if an elite comes; they're easier with a friend."] = "광산은 놀 야영지 남서쪽에 있습니다. {item:247816}은(는) 입구 근처에 있고, 터널은 코볼트 흙점쟁이가 지키고 있습니다.\n주의: {npc:471}(7-10), 굴거미(7-9), {npc:248474}(7)은(는) 광산 깊숙한 곳의 정예입니다. 입구 근처에서 코볼트를 하나씩 끌어오고, 정예가 다가오면 물러나세요. 친구와 함께하면 더 쉽습니다.",
	["Walk into the mine"] = "광산 안으로 걸어가기",
	-- {npc:476} Kobold Geomancer · {area:54} Jasperlode Mine
	["{npc:476} walks around {area:54}: look inside the circle on the map"] = "{npc:476}은(는) {area:54} 주변을 돌아다닙니다: 지도의 원 안을 살펴보세요",

	-- Step 79: The Tower of Azora
	["Follow the hills south to the tower."] = "언덕을 따라 남쪽 탑으로 가십시오.",

	-- Step 80: Guard Thomas
	-- {area:91} Tower of Azora
	-- plural, as words: Prowlers = {npc:118} Prowler · Young Forest Bears = {npc:822} Young Forest Bear
	["Follow the road east past the {area:91} to the bridge. Finish the Prowlers and Young Forest Bears around the river south of it."] = "길을 따라 동쪽으로 {area:91}을(를) 지나 다리로 가십시오. 다리 남쪽 강 주변의 굶주린 늑대와 새끼곰을 마저 처치하십시오.",

	-- Step 82: Eldrin
	-- {npc:1103} Eldrin
	["{npc:1103}, at the logging camp"] = "{npc:1103}, 벌목장",

	-- Step 83: Stone Cairn Lake
	-- {npc:6866} Defias Bodyguard
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["North-east of the logging camp. Defias Rogue Wizards camp on the shores of the lake.\nCareful: the Rogue Wizards cast from range and a {npc:6866} (10) walks the shore with them: pull them one at a time."] = "벌목장 북동쪽입니다. 데피아즈단 견습마술사가 호숫가에 야영합니다.\n주의: 견습마술사는 원거리에서 주문을 쓰고, {npc:6866}(10)이(가) 함께 기슭을 돌아다닙니다. 한 마리씩 끌어오세요.",

	-- Step 84: The Tower of Azora
	["Follow the hills south to the tower, on the road west."] = "언덕을 따라 남쪽, 서쪽 길가의 탑으로 가십시오.",

	-- Step 85: Goldshire
	-- {area:87} Goldshire · {npc:6306} Helene Peltskinner · {npc:377} Priestess Josetta · {npc:328} Zaldimar Wefhellt · {npc:917} Keryn Sylvius
	["Follow the road west back to {area:87}; {npc:6306} stands on the lake shore before town. {npc:377} (priests), {npc:328} (mages) and {npc:917} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "길을 따라 서쪽 {area:87}(으)로 돌아가십시오. {npc:6306}은(는) 마을 앞 호숫가에 있습니다. {npc:377}(사제), {npc:328}(마법사), {npc:917}(도적)은(는) 여관 위층에 있습니다. 안쪽 계단을 이용하십시오. 화살표는 층을 구분하지 못합니다.",
	-- {npc:6306} Helene Peltskinner
	["{npc:6306}, inside"] = "{npc:6306}, 내부",
	-- {npc:240} Marshal Dughan
	["{npc:240}, while William brews"] = "{npc:240}, 윌리엄이 양조하는 동안",
	-- {npc:514} Smith Argus · {npc:1416} Grimand Elmore · {zone:1453} Stormwind · {zone:1436} Westfall
	["{npc:514}, at the smithy beside Dughan: {npc:1416} in {zone:1453} takes it (the {zone:1436} guide)"] = "{npc:514}, 더간 옆 대장간: {zone:1453}의 {npc:1416}이(가) 받습니다({zone:1436} 가이드)",
	-- {npc:253} William Pestle
	["{npc:253}, back in the inn"] = "{npc:253}, 다시 여관 안",
	-- {npc:377} Priestess Josetta · {npc:376} High Priestess Laurena · {zone:1453} Stormwind
	["{npc:377}: {npc:376} in {zone:1453} takes it"] = "{npc:377}: {zone:1453}의 {npc:376}이(가) 받습니다",
	-- {npc:328} Zaldimar Wefhellt · {npc:5497} Jennea Cannon · {zone:1453} Stormwind
	["{npc:328}: {npc:5497} in {zone:1453} takes it"] = "{npc:328}: {zone:1453}의 {npc:5497}이(가) 받습니다",
	-- {npc:6121} Remen Marcot · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind
	["{npc:6121}: {npc:6122} in {zone:1453} takes it"] = "{npc:6121}: {zone:1453}의 {npc:6122}이(가) 받습니다",

	-- Step 87: Jennea Cannon
	-- {area:87} Goldshire · {zone:1453} Stormwind · {npc:5497} Jennea Cannon · {object:2101} Mage Quarter · {quest:1861} Mirror Lake
	["Follow the road north from {area:87} into {zone:1453}. {npc:5497} stands in the Wizard's Sanctum, the tower of the {object:2101}; she gives you a flask for the {quest:1861} waterfall."] = "길을 따라 북쪽으로 {area:87}에서 {zone:1453}(으)로 가십시오. {npc:5497}은(는) {object:2101}의 탑인 마법사의 성소에 있으며, {quest:1861} 폭포용 플라스크를 줍니다.",

	-- Step 89: Gakin the Darkbinder
	-- {area:87} Goldshire · {zone:1453} Stormwind · {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter
	["Follow the road north from {area:87} into {zone:1453}. {npc:6122} waits in the cellar of the {object:2164}, in the {object:2101}."] = "길을 따라 북쪽으로 {area:87}에서 {zone:1453}(으)로 가십시오. {npc:6122}은(는) {object:2101} {object:2164}의 지하실에서 기다립니다.",

	-- Step 90: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "여기 있을 때: {npc:11867}에게 지팡이를 배우세요({object:2096}, 은화 10개); 성장 중에는 지팡이가 한손 무기보다 주문 능력치가 더 높습니다.",

	-- Step 91: Mirror Lake
	-- {quest:1861} Mirror Lake · {zone:1453} Stormwind · {zone:1436} Westfall
	["The {quest:1861} waterfall is south-west of {zone:1453}'s main gate, on the way west to {zone:1436}."] = "{quest:1861} 폭포는 {zone:1453} 정문 남서쪽, {zone:1436}(으)로 가는 서쪽 길에 있습니다.",

	-- Step 92: Surena Caledon
	-- {area:87} Goldshire · {area:62} Brackwell Pumpkin Patch · {npc:881} Surena Caledon
	["Head back out through {area:87} and east along the road to the {area:62}. {npc:881} (level 9) stands by its farmhouse."] = "{area:87}을 통해 돌아 나와 도로를 따라 동쪽 {area:62}으로 가세요. {npc:881} (9레벨)이 농가 옆에 있습니다.",

	-- Step 93: The Binding
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {area:1519} Stormwind · {object:2101} Mage Quarter
	["{npc:6122} and the summoning circle are in the cellar of the {object:2164}, in {area:1519}'s {object:2101}."] = "{npc:6122}와(과) 소환진은 {area:1519} {object:2101}에 있는 {object:2164}의 지하실에 있습니다.",
	["Subdue the voidwalker"] = "공허방랑자 제압",

	-- Step 94: Back to Elwynn Forest
	-- {zone:1429} Elwynn Forest
	["Back to {zone:1429}"] = "{zone:1429}(으)로 돌아가기",

	-- Step 95: Taming the Beast
	-- {npc:251507} Josephine Carson · {area:87} Goldshire · {item:266158} Taming Rod · {area:64} Maclure Vineyards · {area:18} Crystal Lake
	-- plural, as words: Rockhide Boars = {npc:524} Rockhide Boar · Young Forest Bears = {npc:822} Young Forest Bear
	["{npc:251507} stands with the {area:87} trainers. Each of her quests comes with a {item:266158} for the beast she names, and the rod goes back to her. Rockhide Boars and Young Forest Bears roam the hills south of the {area:64}, Gray Forest Wolves the woods east of {area:18}."] = "{npc:251507}은(는) {area:87} 상급자들과 함께 있습니다. 그녀의 퀘스트마다 지정한 야수용 {item:266158}이(가) 주어지며, 막대는 그녀에게 돌려줍니다. 바위가죽 멧돼지와 어린 숲 곰은 {area:64} 남쪽 언덕을, 회색 숲 늑대는 {area:18} 동쪽 숲을 돌아다닙니다.",
	-- {npc:524} Rockhide Boar · {item:266158} Taming Rod
	-- was: ["{npc:524}: tame it with the {item:15908}"] = "{npc:524}: {item:15908}(으)로 길들이기"
	["{npc:524}: tame it with the {item:266158}"] = "{npc:524}: {item:266158}(으)로 길들이기",
	-- {npc:524} Rockhide Boar
	["Tame {npc:524}"] = "{npc:524} 길들이기",
	-- {npc:1922} Gray Forest Wolf · {item:266158} Taming Rod
	-- was: ["{npc:1922}: tame it with the {item:15908}"] = "{npc:1922}: {item:15908}(으)로 길들이기"
	["{npc:1922}: tame it with the {item:266158}"] = "{npc:1922}: {item:266158}(으)로 길들이기",
	-- {npc:1922} Gray Forest Wolf
	["Tame {npc:1922}"] = "{npc:1922} 길들이기",
	-- {npc:822} Young Forest Bear · {item:266158} Taming Rod
	-- was: ["{npc:822}: tame it with the {item:15908}"] = "{npc:822}: {item:15908}(으)로 길들이기"
	["{npc:822}: tame it with the {item:266158}"] = "{npc:822}: {item:266158}(으)로 길들이기",
	-- {npc:822} Young Forest Bear
	["Tame {npc:822}"] = "{npc:822} 길들이기",
	-- {npc:258930} Isaac Chan · {spell:5149} Beast Training
	["{npc:258930}, beside her: {spell:5149}"] = "{npc:258930}, 그녀 옆: {spell:5149}",

	-- Step 96: Maybell Maclure
	-- {area:64} Maclure Vineyards
	["South down the road to the {area:64}."] = "길을 따라 남쪽 {area:64}(으)로 가십시오.",

	-- Step 97: The Stonefield Farm
	-- {npc:894} Homer Stonefield · {quest:91736} Applejack Still
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["{npc:894} sells the Shiny Red Apples for the {quest:91736}. Apples looted from kobolds and crates count too: the purchase ticks itself once you have four."] = "{npc:894}은(는) {quest:91736}에 필요한 반짝이는 빨간 사과를 판매합니다. 코볼트와 상자에서 얻은 사과도 인정되며, 네 개를 모으면 구매가 자동으로 완료됩니다.",
	-- {npc:894} Homer Stonefield · {quest:91736} Applejack Still
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["Shiny Red Apples, from {npc:894}, for the {quest:91736}"] = "윤기나는 빨간 사과, {npc:894}에게서, {quest:91736}용",

	-- Step 98: The Applejack Still
	-- {quest:91736} Applejack Still
	["The {quest:91736}"] = "{quest:91736}",
	-- {quest:91736} Applejack Still · {area:120} Westbrook Garrison · {item:247824} Thunder Applejack · {npc:955} Sergeant De Vries
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["The {quest:91736} stands north of the {area:120}. Click it with four Shiny Red Apples in your bags: it takes them and gives you a {item:247824} on the spot (the quest never shows in your quest log). Keep the Applejack for {npc:955}: don't drink it."] = "{quest:91736}은(는) {area:120} 북쪽에 있습니다. 가방에 반짝이는 빨간 사과 네 개를 가지고 클릭하면 사과를 가져가고 즉시 {item:247824}을(를) 줍니다(퀘스트 목록에는 표시되지 않습니다). 사과주는 {npc:955}에게 줄 것이니 마시지 마십시오.",
	-- {item:247824} Thunder Applejack
	["{item:247824}, from the still"] = "{item:247824}, 증류기에서",

	-- Step 99: Westbrook Garrison
	-- {area:120} Westbrook Garrison · {zone:1436} Westfall · {npc:963} Deputy Rainer · {npc:955} Sergeant De Vries · {quest:91738} An Apple Treat · {item:247824} Thunder Applejack
	["Follow the road south to the {area:120}, on the way into {zone:1436}. {npc:963} stands outside the barracks; {npc:955} stands inside. He has {quest:91738} only while you carry the {item:247824}: talk to him and it goes straight to the hand-in."] = "길을 따라 남쪽 {area:120}(으)로 가십시오. {zone:1436}(으)로 들어가는 길에 있습니다. {npc:963}은(는) 병영 밖에, {npc:955}은(는) 안에 있습니다. {item:247824}을(를) 가지고 있을 때만 {quest:91738}을(를) 주며, 말을 걸면 바로 완료 단계로 넘어갑니다.",
	-- {npc:963} Deputy Rainer · {npc:234} Gryan Stoutmantle · {area:108} Sentinel Hill
	["{npc:963}: for {npc:234} at {area:108}"] = "{npc:963}: {area:108}의 {npc:234}를 위해",

	-- Step 100: Sergeant De Vries
	-- {npc:955} Sergeant De Vries · {item:247824} Thunder Applejack
	["{npc:955}: he wants your {item:247824}; inside"] = "{npc:955}: {item:247824}을(를) 원합니다. 안",

	-- Step 101: Forest's Edge
	-- {zone:1436} Westfall
	-- plural, as words: Riverpaw Runts = {npc:97} Riverpaw Runt
	["Riverpaw Runts and Outrunners hold the hills south of the garrison, along the {zone:1436} border."] = "갈퀴발일족 심부름꾼과 갈퀴발일족 길잡이가 주둔지 남쪽, {zone:1436} 경계를 따라 언덕을 차지하고 있습니다.",
	-- plural, as words: Painted Gnoll Armbands = {item:782} Painted Gnoll Armband
	["Painted Gnoll Armbands"] = "놀의 화려한 완장",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back south to the {area:120}, by the road to {zone:1436}. {npc:963} stands outside the barracks, {npc:955} beside him."] = "{zone:1436}(으)로 가는 길가의 {area:120}(으)로 남쪽으로 돌아가십시오. {npc:963}은(는) 병영 밖에, {npc:955}은(는) 그 옆에 있습니다.",
	-- ["Back to Gakin. Use the {item:6928} at the summoning circle in the {object:2164}'s cellar and defeat the voidwalker it calls."] = "가킨에게 돌아가십시오. {object:2164} 지하실의 소환진에서 {item:6928}을(를) 사용하고 소환된 공허방랑자를 쓰러뜨리십시오.",
	-- ["Back to the Cathedral of Light."] = "빛의 대성당으로 돌아가십시오.",
	-- ["Back to {npc:6122}. Use the {item:6928} at the summoning circle in the {object:2164}'s cellar and defeat the voidwalker it calls."] = "{npc:6122}에게 돌아가십시오. {object:2164} 지하실의 소환진에서 {item:6928}을(를) 사용하고 소환된 공허방랑자를 쓰러뜨리십시오.",
	-- ["Bait ingredients"] = "미끼 재료",
	-- ["Boar meat"] = "멧돼지 고기",
	-- ["Defias Rogue Wizards camp on the shores of {area:86}; they drop the Red Linen Bandanas too. {object:56} lies in the murloc village on the north-east shore."] = "데피아즈단 견습마술사가 {area:86} 기슭에 야영하며, 붉은 리넨 복면도 떨어뜨립니다. {object:56}은(는) 북동쪽 기슭의 멀록 마을에 있습니다.",
	-- ["Follow the path north to the mine. Kobold Workers swarm outside it; every kobold in the valley can drop the {object:83763}."] = "길을 따라 북쪽 광산으로 가십시오. 코볼트 잡역부가 광산 밖에 몰려 있으며, 골짜기의 모든 코볼트가 {object:83763}을(를) 떨어뜨릴 수 있습니다.",
	-- ["Follow the road north from {area:87} into {zone:1453}. {npc:6171} and {npc:6173} are in the Cathedral of Light; {npc:6174} stands in {object:2100} and asks for ten {item:2589} (humanoids drop it; the Auction House sells it)."] = "길을 따라 북쪽으로 {area:87}에서 {zone:1453}(으)로 가십시오. {npc:6171}와(과) {npc:6173}은(는) 빛의 대성당에 있으며, {npc:6174}은(는) {object:2100}에서 {item:2589} 10개를 요구합니다(인간형 몹이 떨어뜨리고, 경매장에서도 판매합니다).",
	-- ["Follow the road south out of the valley to {area:87}. {npc:295} is in the Lion's Pride Inn; {npc:240} stands outside the smithy across the road, {npc:253} at the inn's front and {npc:241} by the road south of it."] = "길을 따라 남쪽으로 골짜기를 빠져나가 {area:87}(으)로 가십시오. {npc:295}은(는) 사자무리 여관에, {npc:240}은(는) 길 건너 대장간 밖에, {npc:253}은(는) 여관 앞에, {npc:241}은(는) 그 남쪽 길가에 있습니다.",
	-- ["Follow the road west back to {area:87}."] = "길을 따라 서쪽 {area:87}(으)로 돌아가십시오.",
	-- ["Follow the road west back to {area:87}; {npc:6306} and Jason stand on the lake shore before town."] = "길을 따라 서쪽 {area:87}(으)로 돌아가십시오. {npc:6306}와(과) 제이슨은 마을 앞 호숫가에 있습니다.",
	-- ["Follow the road west past Westbrook into {zone:1436}, then south along it to {area:108}. {npc:523}, the gryphon master, stands on the hill."] = "길을 따라 서쪽으로 서부 주둔지를 지나 {zone:1436}(으)로 간 뒤, 남쪽으로 따라가 {area:108}(으)로 가십시오. 그리폰 조련사 {npc:523}가 언덕 위에 있습니다.",
	-- ["Follow the road west to the {area:120}, on the way into {zone:1436}. {npc:963} stands outside the barracks."] = "서쪽으로 도로를 따라 {zone:1436}으로 가는 길의 {area:120}으로 가세요. {npc:963}이 막사 밖에 서 있습니다.",
	-- ["From the {quest:2998} he gives you"] = "그가 주는 {quest:2998}에서",
	-- ["Head back out through {area:87} and east to {area:86}. {npc:6172} lies south of the lake: use the {item:6866} on him. The Defias Rogue Wizards around him carry the {item:6846}."] = "{area:87}을 통해 돌아 나와 동쪽 {area:86}으로 가세요. {npc:6172}이 호수 남쪽에 있습니다: {item:6866}을 그에게 사용하세요. 주변의 디파이어스 불량 마법사들이 {item:6846}을 가지고 있습니다.",
	-- ["Head north-west across the fields to the {quest:91736}, north of the {area:120}. Hand it four Shiny Red Apples for a {item:247824}."] = "들판을 가로질러 북서쪽, {area:120} 북쪽의 {quest:91736}(으)로 가십시오. 윤기나는 빨간 사과 네 개를 넣으면 {item:247824}이(가) 나옵니다.",
	-- ["Kobold Laborers work the tunnels inside the mine. {npc:248362} waits down the second turn on the right."] = "코볼트 일꾼이 광산 안 터널에서 일합니다. {npc:248362}은(는) 두 번째 오른쪽 굽이 아래에서 기다립니다.",
	-- ["Kobold Laborers work the tunnels inside the mine. {npc:248362} waits down the second turn on the right.\nCareful: {npc:248362} (3) is elite: leave him unless you have a friend."] = "코볼트 일꾼이 광산 안 터널에서 일합니다. {npc:248362}은(는) 두 번째 오른쪽 굽이 아래에서 기다립니다.\n주의: {npc:248362}(3)은(는) 정예입니다. 친구가 없으면 그냥 두세요.",
	-- ["Leave {zone:1453} by the main gate. The {quest:1861} waterfall is south-west of the gates, on the way west to {zone:1436}: fill {item:7207} at its base."] = "정문으로 {zone:1453}을(를) 나가십시오. {quest:1861} 폭포는 성문 남서쪽, 서쪽 {zone:1436}(으)로 가는 길에 있습니다. 폭포 아래에서 {item:7207}을(를) 채우십시오.",
	-- ["Murloc Foragers and Lurkers line the river south of the bridge. {npc:473}, a Defias, walks the {area:62} west of it. Finish the Prowlers and Young Forest Bears on the way."] = "멀록 채집꾼과 멀록 잠복꾼이 다리 남쪽 강을 따라 있습니다. 데피아즈단인 {npc:473}이(가) 그 서쪽 {area:62}을(를) 돌아다닙니다. 가는 길에 굶주린 늑대와 새끼곰을 마저 처치하십시오.",
	-- ["Murloc Foragers and Lurkers line the river south of the bridge. {npc:473}, a Defias, walks the {area:62} west of it. Finish the Prowlers and Young Forest Bears on the way. {npc:248278} roams the murloc shore too: right-click the head it drops. {npc:248278} is elite: grouping up is advised."] = "멀록 채집꾼과 멀록 잠복꾼이 다리 남쪽 강을 따라 있습니다. 데피아즈단인 {npc:473}이(가) 그 서쪽 {area:62}을(를) 돌아다닙니다. 가는 길에 굶주린 늑대와 새끼곰을 마저 처치하십시오. {npc:248278}도 멀록 해안을 돌아다닙니다: 떨어뜨리는 머리를 오른쪽 클릭하십시오. {npc:248278}은(는) 정예입니다: 파티를 권장합니다.",
	-- ["Murlocs and Murloc Streamrunners hold the east shore; the Junk Piles lie in their camp."] = "멀록과 멀록 길잡이가 동쪽 기슭을 차지하고 있으며, 잡동사니 더미는 그들의 야영지에 있습니다.",
	-- ["Murlocs and the Collector"] = "멀록과 수집가",
	-- ["North-east of the logging camp. Defias Rogue Wizards camp on the shores of the lake."] = "벌목장 북동쪽입니다. 데피아즈단 견습마술사가 호숫가에 야영하고 있습니다.",
	-- ["Ride back out through {area:87} and east along the road to the {area:62}. {npc:881} (level 9) stands by its farmhouse."] = "{area:87}을(를) 지나 다시 나가 동쪽 길을 따라 {area:62}(으)로 가십시오. {npc:881}(9레벨)은(는) 농가 옆에 있습니다.",
	-- ["Ride back out through {area:87} and east along the road to the {area:62}. {quest:1688} (level 9) stands by its farmhouse."] = "{area:87}을(를) 지나 다시 나가 동쪽 길을 따라 {area:62}(으)로 가십시오. {quest:1688}(9레벨)은(는) 농가 옆에 있습니다.",
	-- ["Ride back out through {area:87} and east to {area:86}. {npc:6172} lies south of the lake: use the {item:6866} on him. The Defias Rogue Wizards around him carry the {item:6846}."] = "{area:87}을(를) 지나 다시 나가 동쪽 {area:86}(으)로 가십시오. {npc:6172}은(는) 호수 남쪽에 쓰러져 있으니 {item:6866}을(를) 사용하십시오. 주변의 데피아즈단 견습마술사가 {item:6846}을(를) 가지고 있습니다.",
	-- ["She sits inside the farmhouse."] = "그녀는 농가 안에 앉아 있습니다.",
	-- ["She stands outside the mine entrance. {npc:248362}, inside, is elite: grouping up is advised."] = "그녀는 광산 입구 밖에 있습니다. 안에 있는 {npc:248362}은(는) 정예이므로 파티를 권장합니다.",
	-- ["Speak with {npc:1430}"] = "{npc:1430}와(과) 대화",
	-- ["Stonetusk Boars graze between the vineyards and the farm."] = "돌엄니멧돼지가 포도밭과 농장 사이에서 풀을 뜯습니다.",
	-- ["The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it."] = "야영지는 다리 북동쪽에 있습니다. 장작 더미는 야영지 주변과 북쪽 숲에 있습니다.",
	-- ["The mine is south-west of the gnoll camps. {item:247816} lie near the entrance; Kobold Geomancers hold the tunnels."] = "광산은 놀 야영지 남서쪽에 있습니다. {item:247816}은(는) 입구 근처에 있으며, 코볼트 흙점쟁이가 터널을 차지하고 있습니다.",
	-- ["The murloc camp"] = "멀록 야영지",
	-- ["The {item:247813}, Axe and Toolbox lie in the river south of the bridge. {npc:330}, a big boar, roots in the {area:62} west of the river with her {npc:390}: pull the piglets away first. Kill Prowlers and Young Forest Bears on the way. Careful: {npc:248278} is a level 11 elite on the murloc shore. Only go for his head with a group or once you're level 10; otherwise leave him: it's optional."] = "{item:247813}, 도끼, 연장통은 다리 남쪽 강에 있습니다. 큰 멧돼지인 {npc:330}은(는) 강 서쪽 {area:62}에서 {npc:390}와(과) 함께 땅을 파헤칩니다. 새끼 돼지부터 떼어 내십시오. 가는 길에 굶주린 늑대와 새끼 숲곰을 처치하십시오. 주의: {npc:248278}은(는) 멀록 해안의 11레벨 정예입니다. 파티가 있거나 10레벨이 된 뒤에만 그의 머리를 노리십시오. 아니면 건드리지 마십시오. 선택 사항입니다.",
	-- ["Torn Murloc Fins"] = "찢어진 멀록 지느러미",
	-- ["Use the {item:6866} on {npc:6172}"] = "{npc:6172}에게 {item:6866} 사용",
	-- ["grind on {npc:113}"] = "{npc:113} 사냥",
	-- ["grind on {npc:80}"] = "{npc:80} 사냥",
	-- ["{area:18} and the wolves"] = "{area:18}와(과) 늑대",
	-- ["{area:57}'s mouth"] = "{area:57} 입구",
	-- ["{item:1006}: Princess"] = "{item:1006}: 공주",
	-- ["{item:6846}: Defias Rogue Wizards"] = "{item:6846}: 데피아즈단 견습마술사",
	-- ["{npc:1430} cooks in the inn's kitchen."] = "{npc:1430}은(는) 여관 부엌에서 요리합니다.",
	-- ["{npc:1632}: Camping 101, leatherworkers"] = "{npc:1632}: 야영 기초, 가죽세공",
	-- ["{npc:1651}: Camping 101, fishers"] = "{npc:1651}: 야영 기초, 낚시",
	-- ["{npc:1922}: tame it with the {item:15908}"] = "{npc:1922}: {item:15908}(으)로 길들이기",
	-- ["{npc:2329}, in the inn: Camping 101, {skill:129}"] = "{npc:2329}, 여관 안: 야영 기초, {skill:129}",
	-- ["{npc:248277} keeps watch at {area:798}, east of the murloc shore. Then head north-west back to the bridge."] = "{npc:248277}은(는) 멀록 해안 동쪽 {area:798}에서 경계를 서고 있습니다. 그다음 북서쪽으로 다리까지 돌아가십시오.",
	-- ["{npc:248415} stands behind the Abbey, by the stables."] = "{npc:248415}은(는) 대성당 뒤 마구간 옆에 있습니다.",
	-- ["{npc:251507} stands with the {area:87} trainers. Each of her quests hands you a {item:15908}: use it on the beast she names, then bring the rod back to her. Rockhide Boars and Young Forest Bears roam the hills south of the {area:64}, Gray Forest Wolves the woods east of {area:18}."] = "{npc:251507}은(는) {area:87} 상급자들과 함께 있습니다. 퀘스트마다 {item:15908}을(를) 주니, 지정한 야수에게 사용한 뒤 막대를 그녀에게 가져가십시오. 돌가죽멧돼지와 새끼곰은 {area:64} 남쪽 언덕에, 회색 숲늑대는 {area:18} 동쪽 숲에 있습니다.",
	-- ["{npc:263399} camps north-east of the inn. With a profession learned, he also offers its Camping 101, which its trainer takes: skinning, leatherworking and fishing on the lake shore, {skill:129} and blacksmithing in {area:87}."] = "{npc:263399}은(는) 여관 북동쪽에 야영하고 있습니다. 전문 기술을 배웠다면 해당 기술의 야영 기초 퀘스트도 주며, 이는 해당 기술 상급자가 받습니다. 무두질, 가죽세공, 낚시는 호숫가에서, {skill:129}와(과) 대장기술은 {area:87}에서 받습니다.",
	-- ["{npc:263399} camps north-east of the inn; {npc:6306}, {npc:1632}, {npc:383} and {npc:1651} stand on the shore of {area:18} east of town. With a profession learned, Sam also offers its Camping 101, which its trainer takes: skinning, leatherworking and fishing here on the shore, {skill:129} and blacksmithing in {area:87}."] = "{npc:263399}은(는) 여관 북동쪽에 야영하고 있으며, {npc:6306}, {npc:1632}, {npc:383}, {npc:1651}은(는) 마을 동쪽 {area:18} 호숫가에 있습니다. 전문 기술을 배웠다면 샘이 해당 기술의 야영 기초 퀘스트도 주며, 이는 해당 기술 상급자가 받습니다. 무두질, 가죽세공, 낚시는 이곳 호숫가에서, {skill:129}와(과) 대장기술은 {area:87}에서 받습니다.",
	-- ["{npc:263399} camps north-east of the inn; {npc:6306}, {npc:383} and {npc:1651} stand on the shore of {area:18} east of town."] = "{npc:263399}은(는) 여관 북동쪽에 야영하고 있으며, {npc:6306}, {npc:383}, {npc:1651}은(는) 마을 동쪽 {area:18} 호숫가에 있습니다.",
	-- ["{npc:263399}, blacksmiths: for {npc:514} at the smithy"] = "{npc:263399}, 대장기술: 대장간의 {npc:514}에게",
	-- ["{npc:263399}, fishers: for {npc:1651}"] = "{npc:263399}, 낚시: {npc:1651}에게",
	-- ["{npc:263399}, leatherworkers: for {npc:1632}"] = "{npc:263399}, 가죽세공: {npc:1632}에게",
	-- ["{npc:263399}, skinners: for {npc:6306}"] = "{npc:263399}, 무두질: {npc:6306}에게",
	-- ["{npc:263399}, {skill:129}: for {npc:2329} in the inn"] = "{npc:263399}, {skill:129}: 여관의 {npc:2329}에게",
	-- ["{npc:279} in {zone:1453} takes it (02-westfall)"] = "{zone:1453}의 {npc:279}이(가) 받습니다 (02-westfall)",
	-- ["{npc:514}, at the smithy across the road: Camping 101, blacksmiths"] = "{npc:514}, 길 건너 대장간: 야영 기초, 대장기술",
	-- ["{npc:514}, at the smithy beside Dughan: {npc:1416} in {zone:1453} takes it (02-westfall)"] = "{npc:514}, 듀간 옆 대장간: {zone:1453}의 {npc:1416}이(가) 받습니다 (02-westfall)",
	-- ["{npc:524}: tame it with the {item:15908}"] = "{npc:524}: {item:15908}(으)로 길들이기",
	-- ["{npc:6171}: Redemption"] = "{npc:6171}: 구원",
	-- ["{npc:6306}: Camping 101, skinners; inside"] = "{npc:6306}: 야영 기초, 무두질; 실내",
	-- ["{npc:822}: tame it with the {item:15908}"] = "{npc:822}: {item:15908}(으)로 길들이기",
	-- ["{npc:927}: {npc:6171} in {zone:1453} takes it"] = "{npc:927}: {zone:1453}의 {npc:6171}이(가) 받습니다",
	-- ["{quest:87} is inside the {area:57}, not on the hill above it: go in at the mouth and keep left to the back of the mine floor; don't take the stairs up. Defias Bandits around the vineyards drop a {item:1972} now and then: right-click it."] = "{quest:87}은(는) 언덕 위가 아니라 {area:57} 안에 있습니다. 입구로 들어가 왼쪽을 따라 광산 바닥 안쪽까지 가십시오. 위층 계단은 오르지 마십시오. 포도밭 주변의 데피아즈단 좀도둑이 가끔 {item:1972}을(를) 떨어뜨리니 오른쪽 클릭하십시오.",
}
