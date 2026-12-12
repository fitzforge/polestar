-- Korean (koKR): the guide forever/horde/50-60/02-felwood (forever/horde/50-60/02-felwood.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1447} Azshara · {zone:1448} Felwood · {area:2255} Everlook
	["One full {zone:1447} sweep first, then {zone:1448} and {area:2255}'s yetis at 52.5+."] = "",

	-- Step 1: Orgrimmar
	-- {npc:6929} Innkeeper Gryshka · {object:172982} Valley of Strength · {zone:1456} Thunder Bluff · {zone:1452} Winterspring
	["Bind your hearthstone at {npc:6929} in the {object:172982} so you can hearth back here from {zone:1456} at the end of the {zone:1452} guide."] = "",

	-- Step 2: Jes'rimon
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659} takes the ravasaur claws from Un'Goro; he is in {object:172959}, upstairs in one of its tallest buildings."] = "",
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659}, upstairs in {object:172959}"] = "",

	-- Step 3: Jes'rimon: Remote Contact
	-- {object:172959} The Drag · {npc:8659} Jes'rimon · {npc:8587} Jediga · {area:1237} Valormok · {zone:1447} Azshara
	["Upstairs in {object:172959}: {npc:8659} has a quick message for {npc:8587} in {area:1237}, right on your way into {zone:1447}."] = "",
	-- {npc:8659} Jes'rimon · {object:172959} The Drag · {quest:91735} Remote Contact · {npc:8587} Jediga
	["{npc:8659}, upstairs in {object:172959}: {quest:91735}, for {npc:8587}"] = "",

	-- Step 4: Ride into Azshara
	-- {zone:1447} Azshara
	["Ride into {zone:1447}"] = "{zone:1447}(으)로 이동",
	-- {zone:1454} Orgrimmar · {zone:1440} Ashenvale · {zone:1447} Azshara · {npc:11548} Loh'atu · {area:1235} Shadowsong Shrine · {area:3137} Talrendis Point
	-- plural, as words: Azshara Sentinels = {npc:11276} Azshara Sentinel
	["Leave {zone:1454} north-west into {zone:1440} and follow the road east into {zone:1447}. {npc:11548} waits at the {area:1235} just off the road, a few steps west of the Alliance's {area:3137}: come in from the west and keep clear of the Azshara Sentinels and Jarrodenus (elite)."] = "",

	-- Step 5: Haldarr Encampment: kill these as you meet them
	-- {area:1236} Haldarr Encampment
	-- was: ["{area:2627}: kill these as you meet them"] = "{area:2627}: 만나는 대로 처치하세요"
	["{area:1236}: kill these as you meet them"] = "{area:1236}: 만나는 대로 처치하세요",
	["The Highborne ghosts haunt the ruins just north of the shrine; the Haldarr satyrs camp a little further north."] = "명가 유령은 제단 바로 북쪽의 폐허를 떠돌고, 할다르 사티로스는 조금 더 북쪽에 진을 치고 있습니다.",
	-- {npc:6117} Highborne Lichling · {area:1235} Shadowsong Shrine
	["{npc:6117} walks around {area:1235}: look inside the circle on the map"] = "{npc:6117}은(는) {area:1235}을(를) 배회합니다. 지도 원 안을 살펴보세요.",

	-- Step 6: Loh'atu
	-- {npc:11548} Loh'atu · {area:3137} Talrendis Point
	["Back to {npc:11548} at the shrine; stay west of the {area:3137} guards."] = "제단의 {npc:11548}에게 돌아가세요. {area:3137} 경비병의 서쪽으로 다니세요.",

	-- Step 7: Valormok
	-- {area:1237} Valormok
	["Follow the road north to {area:1237}, the Horde camp."] = "길을 따라 북쪽의 호드 야영지 {area:1237}(으)로 가세요.",
	-- {npc:3621} Kurll · {quest:91488} Home on the Range · {area:1237} Valormok
	["{npc:3621}: {quest:91488}, Mosshoof hides on the flats outside {area:1237}"] = "",
	-- {npc:247473} Izvi Gildfizz · {quest:91569} Blue Gold
	["{npc:247473}: {quest:91569}, a wand from the blood elves' arcanists"] = "{npc:247473}: {quest:91569}, 블러드 엘프 비전술사의 마법봉",

	-- Step 8: Mosshoof hides
	["Mosshoof hides"] = "",
	-- {area:1237} Valormok · {area:1221} Ruins of Eldarath
	-- plural, as words: Mosshoof Runners = {npc:8759} Mosshoof Runner
	["Mosshoof Runners, Stags and Coursers roam the plains south and east of {area:1237} on the way to the {area:1221}."] = "",

	-- Step 9: Ruins of Eldarath: kill these as you meet them
	-- {area:1221} Ruins of Eldarath
	["{area:1221}: kill these as you meet them"] = "{area:1221}: 만나는 대로 처치하세요",
	["Ride east to the ruins on the coast. The four tablets lie among the ruins, guarded by Spitelash naga (52-55): pull them one at a time."] = "동쪽 해안의 폐허로 가세요. 석판 네 개가 폐허 곳곳에 있으며, 원한의꼬리일족 나가(52-55)가 지키고 있습니다. 한 번에 한 마리씩 끌어오세요.",

	-- Step 10: Ruins of Eldarath
	-- {quest:3568} Seeping Corruption · {zone:1458} Undercity · {item:10695} Box of Empty Vials · {area:1231} Southridge Beach
	["Only if you carry {quest:3568} from the {zone:1458}: open Cuely's {item:10695} in your bags for the four labelled vials, then stand in each tide pool from {area:1231} north up the coast."] = "",
	-- {item:10691} Filled Vial Labeled #1 · {area:1231} Southridge Beach
	["{item:10691}: the tide pool on {area:1231}"] = "",
	["#2, north along the shore"] = "",

	-- Step 11: Makrinni Burrowers
	-- plural, as words: Makrinni Burrowers = {npc:247470} Makrinni Burrower
	["Makrinni Burrowers"] = "마크리니 굴파기",
	-- plural, as words: Makrinni Burrowers = {npc:247470} Makrinni Burrower
	["The Makrinni Burrowers (50-51) and the buried caches on these sands also give fragments."] = "",

	-- Step 12: Ekkal
	-- {zone:1447} Azshara · {npc:235903} Ekkal
	["On north-east across the middle of {zone:1447}: {npc:235903} camps by the road."] = "{zone:1447} 중앙을 가로질러 북동쪽으로 계속 가세요. {npc:235903}은(는) 길가에 야영하고 있습니다.",
	-- {npc:235903} Ekkal · {quest:86746} The Legashi Threat
	["{npc:235903}: {quest:86746}, the satyrs north of the blood elves' camp"] = "{npc:235903}: {quest:86746}, 블러드 엘프 야영지 북쪽의 사티로스",

	-- Step 13: The Legashi satyrs
	["The Legashi satyrs"] = "레가시 사티로스",
	-- {zone:1447} Azshara · {npc:235903} Ekkal · {npc:235892} Prince Halanox
	["The Legashi satyrs (51-52) hold the hills in north-east {zone:1447}: {npc:235903} wants five of each kind.\nCareful: {npc:235892} (55, elite) stands at the north-east end of the satyrs' hills around 67,19: take the satyrs nearer the western edge and leave him be."] = "",

	-- Step 14: Ekkal
	-- {npc:235903} Ekkal · {quest:86746} The Legashi Threat · {npc:236573} Gatekeeper Rageroar · {area:1225} Ursolan
	["Back south-west to {npc:235903} by the road: turning in {quest:86746} opens his note for {npc:236573} at {area:1225}, just north-west of the satyr hills."] = "",

	-- Step 15: Ursolan
	-- {area:1225} Ursolan · {quest:86799} Encroaching Corruption · {npc:235909} Furze · {npc:235906} Elder Bramblesnap · {npc:236573} Gatekeeper Rageroar
	["Ride north to the Timbermaw furbolg camp at {area:1225}: take {quest:86799} from {npc:235909} and speak with {npc:235906} and {npc:236573} just north-west of him."] = "",
	-- {npc:235906} Elder Bramblesnap · {object:506307} Legashi Cauldron (no name in this language: may be words)
	["{npc:235906}: {object:506307} to the east"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["{npc:236573}, beside {npc:235906}"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["{npc:236573}: {npc:236770} at {area:16234}"] = "",

	-- Step 16: Legashi Encampment
	-- {object:506307} Legashi Cauldron (no name in this language: may be words) · {item:235470} Satyrweed · {item:235471} Fel Mote · {npc:250023} Blackmaw Thrall
	["Ride east to the {object:506307} in the satyr camp: kill nearby Legashi satyrs (51-54) for the Firewater Recipe, then gather five {item:235470} around the cauldron and the {item:235471} just south-east of the camp.\nCareful: {npc:250023} (55-57, elite) patrols west of the camp: gather {item:235470} close around the cauldron clear of him."] = "",
	-- {item:235470} Satyrweed · {object:506307} Legashi Cauldron (no name in this language: may be words)
	["{item:235470}, around the {object:506307}"] = "",
	-- {quest:86927} Running Firewater · {npc:235906} Elder Bramblesnap · {area:1225} Ursolan
	["{quest:86927}: back to {npc:235906} at {area:1225}"] = "",

	-- Step 17: Elder Bramblesnap: Tincture and Panacea
	-- {npc:235906} Elder Bramblesnap
	["{npc:235906}: Tincture and Panacea"] = "",
	-- {area:1225} Ursolan · {npc:235906} Elder Bramblesnap · {npc:235909} Furze · {area:1220} Thalassian Base Camp · {area:16234} Legashi Stronghold
	["Ride west back to {area:1225}: test {npc:235906}'s tincture on three weakened beasts beside camp and deliver the panacea to {npc:235909} before heading to {area:1220} and {area:16234} at 52+."] = "",

	-- Step 18: Kim'jael
	-- {area:1227} Bay of Storms
	-- was: ["Ride north-east to the goblin's camp on the cliffs above the {area:1227}, just north of the blood elves."] = "블러드 엘프 바로 북쪽, {area:1227} 위 절벽에 있는 고블린 야영지로 북동쪽으로 가세요."
	["Ride south-east to the goblin's camp on the cliffs above the {area:1227}, just north of the blood elves."] = "",

	-- Step 19: Thalassian Base Camp
	-- {area:1227} Bay of Storms · {npc:8420} Kim'jael · {npc:247473} Izvi Gildfizz · {npc:250023} Blackmaw Thrall
	-- plural, as words: Blood Elf Arcanists = {npc:246920} Blood Elf Arcanist
	["The blood elves camp on the cliffs in the north-east, by the {area:1227}. {npc:8420}'s four pieces of equipment lie in the crates around the camp; the Blood Elf Arcanists carry {npc:247473}'s wand.\nCareful: a {npc:250023}, a level 55-57 elite, stands at the west edge of the camp: work the blood elves from its east side."] = "블러드 엘프는 북동쪽 {area:1227} 옆 절벽에 야영하고 있습니다. {npc:8420}의 장비 네 개는 야영지 주변 상자에 있고, 블러드 엘프 비전술사가 {npc:247473}의 마법봉을 지니고 있습니다.\n주의: 야영지 서쪽 끝에 55-57레벨 정예인 {npc:250023}이(가) 서 있습니다. 블러드 엘프는 야영지 동쪽부터 처치하세요.",
	-- {item:246680} Mana-Siphoning Wand
	-- plural, as words: Blood Elf Arcanists = {npc:246920} Blood Elf Arcanist
	["{item:246680}, from the Blood Elf Arcanists"] = "블러드 엘프 비전술사에게서 얻는 {item:246680}",

	-- Step 20: Magus Rimtori's camp
	-- {npc:8578} Magus Rimtori
	["{npc:8578}'s camp"] = "{npc:8578}의 야영지",
	-- {object:151286} Kaldorei Tome of Summoning
	-- was: ["Rimtori's camp is at the east end of the base camp. Read the {object:151286} there: on Forever the Sin'dorei Tome beside it then asks for the seals of the camp's three officers."] = "림토리의 야영지는 주둔지 동쪽 끝에 있습니다. 그곳의 {object:151286}을(를) 읽으세요. Forever에서는 그 옆의 신도레이 고서가 야영지 장교 세 명의 인장을 요구합니다."
	["Rimtori's camp is at the east end of the base camp. On Forever the Sin'dorei Tome beside the {object:151286} then asks for the seals of the camp's three officers."] = "",

	-- Step 21: Seals of the Sin'dorei
	-- {npc:247006} Lieutenant Suncrest · {npc:247013} Ranger Lydrea · {npc:246991} Magister Hawkhelm · {npc:250023} Blackmaw Thrall
	["Each of the camp's three officers (53) carries a seal: {npc:247006} in the middle of the camp, {npc:247013} at its eastern end, and {npc:246991}, who walks its western half: take him on the east side of his walk, where the arrow points.\nCareful: the {npc:250023}, a level 55-57 elite, stands at the camp's western edge, close to the far end of Hawkhelm's walk: wait for Hawkhelm to come back east."] = "야영지의 장교 세 명(53)이 각각 인장을 지니고 있습니다. {npc:247006}은(는) 야영지 중앙에, {npc:247013}은(는) 동쪽 끝에 있으며, {npc:246991}은(는) 서쪽 절반을 돌아다닙니다. 화살표가 가리키는 순찰 경로의 동쪽에서 처치하세요.\n주의: 55-57레벨 정예인 {npc:250023}이(가) 야영지 서쪽 가장자리, 호크헬름 순찰 경로의 반대쪽 끝 근처에 서 있습니다. 호크헬름이 다시 동쪽으로 올 때까지 기다리세요.",
	-- {item:246725} Seal of the Warden · {npc:247006} Lieutenant Suncrest
	["{item:246725}, from {npc:247006}"] = "{npc:247006}에게서 얻는 {item:246725}",
	-- {item:246721} Seal of the Warrior · {npc:246991} Magister Hawkhelm
	["{item:246721}, from {npc:246991}"] = "{npc:246991}에게서 얻는 {item:246721}",
	-- {item:246722} Seal of the Ranger · {npc:247013} Ranger Lydrea
	["{item:246722}, from {npc:247013}"] = "{npc:247013}에게서 얻는 {item:246722}",

	-- Step 22: Sin'dorei Tome of Summoning
	-- {quest:91497} Seals of the Sin'dorei · {npc:8578} Magus Rimtori · {area:1237} Valormok
	["Turn in {quest:91497} and take both follow-ups from the tome; save {npc:8578} (55) for your {area:1237} return in 50-60/04 at 54+."] = "",
	-- {quest:91500} An Explosive Gambit · {area:1237} Valormok
	["{quest:91500}: finished on 50-60/04's {area:1237} stop at 54+"] = "",
	-- {quest:91538} Sin'dorei Tome of Summoning · {npc:8587} Jediga · {area:1237} Valormok
	["{quest:91538}: for {npc:8587} in {area:1237}"] = "{quest:91538}: {area:1237}의 {npc:8587}에게",

	-- Step 23: Kim'jael
	-- {npc:8420} Kim'jael
	["Back north-west to {npc:8420}."] = "북서쪽의 {npc:8420}에게 돌아가세요.",

	-- Step 24: Ruins of Eldarath: Some Rune
	-- {area:1221} Ruins of Eldarath · {npc:8420} Kim'jael
	-- plural, as words: Spitelash Sirens = {npc:6195} Spitelash Siren
	["Ride south to the northern edge of the {area:1221}. The Spitelash Sirens and Myrmidons (50-52) there carry {npc:8420}'s rune; it doesn't drop often, so work your way along the edge until it does."] = "남쪽 {area:1221}의 북쪽 가장자리로 가세요. 그곳의 원한의꼬리일족 세이렌과 미르미돈(50-52)이 {npc:8420}의 룬을 지니고 있습니다. 잘 나오지 않으니 나올 때까지 가장자리를 따라 처치하세요.",

	-- Step 25: Kim'jael
	-- {npc:8420} Kim'jael · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["Back north to {npc:8420} with the rune before heading north to {npc:236770} outside {area:16234}."] = "",

	-- Step 26: Korsa: Legashi Stronghold
	-- {npc:236770} Korsa · {area:16234} Legashi Stronghold · {quest:86777} Master Feardred · {quest:86792} Thinning Their Forces · {npc:235892} Prince Halanox
	["Ride north to {npc:236770} outside {area:16234} for {quest:86777} (53) and {quest:86792} (53-54).\nCareful: {npc:235892} (55, elite) stands deep inside the eastern stronghold around 67,19: pull the Hellraisers and Soulstealers along the western edge away from him."] = "",

	-- Step 27: Legashi Blackguards
	-- plural, as words: Legashi Blackguards = {npc:236876} Legashi Blackguard
	["Legashi Blackguards"] = "",
	-- {npc:235892} Prince Halanox
	-- plural, as words: Legashi Blackguards = {npc:236876} Legashi Blackguard
	["Work the Legashi Blackguards along the western ridge of the stronghold, staying well clear of {npc:235892} (55, elite) to the east."] = "",

	-- Step 28: Graal: Later, Satyr
	-- {npc:237007} Graal · {area:16234} Legashi Stronghold · {npc:236770} Korsa
	["{npc:237007} is held captive at the north end of {area:16234}: free him and escort him out, then turn all three quests in to {npc:236770}."] = "",

	-- Step 30: Gatekeeper Rageroar
	-- {area:1225} Ursolan · {npc:236770} Korsa · {npc:236573} Gatekeeper Rageroar · {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["Ride west back to {area:1225} to hand {npc:236770}'s report to {npc:236573} and take his letter for {npc:11555} in {area:1769}."] = "",
	-- {npc:236573} Gatekeeper Rageroar · {quest:86798} Timbermaw Reinforcements · {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["{npc:236573}: {quest:86798}, for {npc:11555} in {area:1769} on 50-60/04"] = "",

	-- Step 31: Valormok turn-ins
	-- {area:1237} Valormok
	["{area:1237} turn-ins"] = "",
	-- {area:1237} Valormok · {zone:1447} Azshara · {zone:1448} Felwood
	["Ride back west to {area:1237} and turn in your {zone:1447} quests before heading west into {zone:1448}."] = "",
	-- {npc:3621} Kurll · {quest:91608} Gettin' Buzzed · {area:1237} Valormok
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["{npc:3621}: {quest:91608}, Honey Wasps just west of {area:1237}"] = "",
	-- {npc:8587} Jediga · {zone:1454} Orgrimmar
	-- was: ["{npc:8587}: the tome goes to {npc:3326} in {zone:1454}"] = "{npc:8587}: 고서는 {zone:1454}의 {npc:3326}에게 갑니다"
	["{npc:8587}: the tome goes to Zevrost in {zone:1454}"] = "",
	-- {npc:8587} Jediga · {quest:92346} Beneath Nordrassil · {npc:5770} Nara Wildmane · {zone:1456} Thunder Bluff
	["{npc:8587}: {quest:92346}, for {npc:5770} in {zone:1456}"] = "",
	-- {zone:1456} Thunder Bluff · {npc:8659} Jes'rimon · {zone:1454} Orgrimmar · {npc:6522} Andron Gant · {zone:1458} Undercity
	["Keep the deliveries: Magatha and Nara are in {zone:1456} at the end of the next guide, Zevrost and {npc:8659} in {zone:1454} right after, and {npc:6522} in the {zone:1458} in 50-60/04."] = "",

	-- Step 32: Gettin' Buzzed
	-- {area:1237} Valormok
	["Ride just west of {area:1237} for the Azshara Honey Wasps and their nests in the trees."] = "",

	-- Step 33: Kurll
	-- {npc:3621} Kurll · {area:1237} Valormok
	["{npc:3621}, back in {area:1237}"] = "",

	-- Step 34: Sanath Lim-yo
	-- {area:1237} Valormok · {npc:8379} Archmage Xylem
	["Ride east from {area:1237} to Sanath's camp at the foot of the cliff and get off your mount: he teleports you up to {npc:8379}'s tower."] = "",

	-- Step 35: Archmage Xylem
	["The apprentice at the top of the tower sends you back down."] = "",
	["Upstairs"] = "위층",

	-- Step 37: Felwood
	-- {zone:1447} Azshara · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride west out of {zone:1447} along the road through northern {zone:1440} and up into {zone:1448}: the {area:2479} sits just past the border."] = "",

	-- Step 38: Emerald Sanctuary
	["The druids' camp is just past the border."] = "드루이드 야영지는 경계를 막 지나서 있습니다.",
	-- {npc:10920} Kelek Skykeeper · {npc:10921} Taronn Redfeather · {quest:86577} A Sampling of Putrescence · {zone:1448} Felwood
	["{npc:10920}, beside {npc:10921}: {quest:86577}, the organs of {zone:1448}'s bears and wolves"] = "{npc:10921} 옆의 {npc:10920}: {quest:86577}, {zone:1448}의 곰과 늑대 장기",
	-- {npc:11554} Grazle
	["{npc:11554}, at the south edge of the camp"] = "야영지 남쪽 가장자리의 {npc:11554}",
	-- {npc:9529} Maybess Riverbreeze
	["{npc:9529}, on the west side of the camp"] = "야영지 서쪽의 {npc:9529}",

	-- Step 39: Deadwood Village
	-- {area:1769} Timbermaw Hold
	["The Deadwood furbolg village lies just south of the Sanctuary. Every Deadwood kill also raises your {area:1769} reputation; keep the headdress feathers."] = "죽은나무 퍼볼그 마을은 성지 바로 남쪽에 있습니다. 죽은나무를 처치할 때마다 {area:1769} 평판도 오르니 머리깃을 보관하세요.",

	-- Step 40: Southern Jaedenar
	-- {area:1763} Jaedenar
	["Southern {area:1763}"] = "{area:1763} 남부",
	-- {area:1763} Jaedenar · {npc:11141} Spirit of Trey Lightforge
	["Follow the road north-west. The south of {area:1763}, around its corrupted moonwell, is held by Shadow Council cultists, adepts, guardsmen and their hounds.\nCareful: the {npc:11141} (53, elite) haunts the west end of {area:1763}, around 35,60: pull the cultists and hounds away from him."] = "",

	-- Step 41: Cursed Oozes
	-- plural, as words: Cursed Oozes = {npc:7086} Cursed Ooze
	["Cursed Oozes"] = "",
	-- {area:1763} Jaedenar · {npc:10136} Chemist Fuely · {object:174848} Testing Equipment · {zone:1458} Undercity
	-- plural, as words: Cursed Oozes = {npc:7086} Cursed Ooze · Felwood Slime Samples = {item:12230} Felwood Slime Sample
	["Just south-east of {area:1763} around the ruins' pools: kill Cursed Oozes (49-50) for fifteen Felwood Slime Samples so {npc:10136}'s {object:174848} in {zone:1458} yields five corrupted samples cleanly."] = "",
	-- {item:12230} Felwood Slime Sample
	-- plural, as words: Cursed Oozes = {npc:7086} Cursed Ooze
	["{item:12230}, from Cursed Oozes"] = "",

	-- Step 43: The Jaedenar moonwell
	-- {area:1763} Jaedenar
	["The {area:1763} moonwell"] = "{area:1763} 달샘",
	-- {area:1763} Jaedenar
	["Back north to {area:1763}. Fill Greta's canteen at the corrupted moonwell in the middle of the southern camp."] = "북쪽의 {area:1763}(으)로 돌아가세요. 남쪽 야영지 한가운데의 오염된 달샘에서 그레타의 수통을 채우세요.",

	-- Step 44: Bloodvenom Post
	-- {area:1763} Jaedenar
	["The Horde camp just north of {area:1763}."] = "{area:1763} 바로 북쪽의 호드 야영지입니다.",
	-- {npc:9620} Dreka'Sur · {npc:9464} Overlord Ror · {zone:1448} Felwood
	["{npc:9620}: {npc:9464} waits for the ride south through {zone:1448} in the next guide"] = "",
	-- {npc:10306} Trull Failbane · {zone:1452} Winterspring
	["{npc:10306}: the owlbeasts are in {zone:1452}"] = "{npc:10306}: 올빼미야수는 {zone:1452}에 있습니다",

	-- Step 45: The Jadefire moonwell
	-- was: ["The Jadefire moonwell"] = "비취불꽃 달샘"
	["The Jadefire moonwell"] = "비취불꽃 달샘",
	-- {npc:9996} Winna Hazzard
	["Ride south-west to the corrupted moonwell of the Jadefire satyrs and fill {npc:9996}'s flasket there."] = "",

	-- Step 46: Winna Hazzard
	-- {area:1997} Bloodvenom Post
	["Back north to {area:1997}."] = "",

	-- Step 47: Winna Hazzard's kitten
	-- {npc:9996} Winna Hazzard
	-- was: ["{npc:9996}'s kitten"] = "{npc:9996}의 새끼 고양이"
	["{npc:9996}'s kitten"] = "{npc:9996}의 새끼 고양이",
	-- {item:12565} Winna's Kitten Carrier · {npc:10042} Corrupted Saber · {npc:9996} Winna Hazzard
	-- was: ["Take the kitten to the same moonwell and release it there with {item:12565}; once it has turned into a {npc:10042}, bring it back to {npc:9996} and click on it to hand it over."] = "새끼 고양이를 같은 달샘에 데려가 {item:12565}(으)로 풀어 주세요. {npc:10042}(으)로 변하면 {npc:9996}에게 데려가 클릭해서 건네세요."
	["Take the kitten back to the Jadefire moonwell and release it there with {item:12565}; once it has turned into a {npc:10042}, bring it back to {npc:9996} and click on it to hand it over."] = "",
	-- {item:12565} Winna's Kitten Carrier
	-- was: ["{item:12565}, at the Jadefire moonwell"] = "비취불꽃 달샘에서 {item:12565}"
	["{item:12565}, at the Jadefire moonwell"] = "비취불꽃 달샘에서 {item:12565}",
	-- {npc:10042} Corrupted Saber · {npc:9996} Winna Hazzard · {area:1997} Bloodvenom Post
	["Bring the {npc:10042} to {npc:9996} at {area:1997} and click on it to hand it over."] = "{npc:10042}을(를) {area:1997}의 {npc:9996}에게 데려가 클릭해서 넘기십시오.",

	-- Step 49: Shatter Scar Vale
	-- plural, as words: Entropic Beasts = {npc:9878} Entropic Beast
	["East of Bloodvenom Post, the cratered vale where the Entropic Beasts and Horrors roam. Kill two of each, then walk to each of the three fel-water craters."] = "피멍울 초소 동쪽, 혼돈의 불길과 혼돈의 소산물이 돌아다니는 구덩이투성이 골짜기입니다. 각각 두 마리씩 처치한 뒤, 지옥 물 구덩이 세 곳을 모두 걸어서 찾아가세요.",
	["Southern crater"] = "남쪽 구덩이",
	["Western crater"] = "서쪽 구덩이",
	["Northern crater"] = "북쪽 구덩이",

	-- Step 50: Statue of Malorne
	-- {object:661778} Statue of Malorne (no name in this language: may be words) · {npc:9996} Winna Hazzard · {area:1997} Bloodvenom Post
	["The {object:661778} stands just south of the vale, by the road north: its bauble starts a quest for {npc:9996} at {area:1997}."] = "{object:661778}은(는) 골짜기 바로 남쪽, 북쪽으로 가는 길가에 있습니다. 석상의 장신구로 {area:1997}의 {npc:9996}에게 가는 퀘스트가 시작됩니다.",

	-- Step 51: Winna Hazzard
	-- {area:1997} Bloodvenom Post · {npc:9996} Winna Hazzard · {area:1767} Irontree Woods
	["Quick stop back at {area:1997} to hand {npc:9996} the bauble before heading north to {area:1767}."] = "",
	-- {npc:9996} Winna Hazzard · {quest:86612} Stag Lord's Bauble
	-- was: ["{npc:9996}: the {quest:86612}"] = "{npc:9996}: {quest:86612}"
	["{npc:9996}: the {quest:86612}"] = "{npc:9996}: {quest:86612}",

	-- Step 52: Irontree Woods
	-- {area:1767} Irontree Woods · {npc:10920} Kelek Skykeeper · {npc:9529} Maybess Riverbreeze · {item:11503} Blood Amber · {area:1768} Irontree Cavern
	-- plural, as words: Felpaw Ravagers = {npc:8961} Felpaw Ravager
	["Follow the road north-east to {area:1767}: Angerclaw Grizzlies and Felpaw Ravagers roam the woods for Talo, and their organs are {npc:10920}'s. {npc:9529}'s {item:11503} comes from the Warpwood elementals inside {area:1768}, next."] = "",
	-- {item:277958} Putrescent Bear Organs
	["{item:277958}, from the Angerclaw bears"] = "성난발톱 곰에게서 {item:277958}",
	-- {item:277959} Putrescent Wolf Organs · {area:1767} Irontree Woods
	-- plural, as words: Felpaw Ravagers = {npc:8961} Felpaw Ravager
	["{item:277959}, from the Felpaw Ravagers in {area:1767}"] = "",

	-- Step 53: Irontree Woods
	-- {area:1768} Irontree Cavern
	["Below ground: from the Warpwood elementals inside {area:1768}"] = "",

	-- Step 54: Meilosh
	-- {npc:11557} Meilosh · {zone:1448} Felwood · {quest:6031} Runecloth
	["Only from Friendly with the Timbermaw: {npc:11557}, in the tunnel near its {zone:1448} mouth, gives {quest:6031} then; otherwise skip it."] = "",
	-- {npc:11557} Meilosh · {quest:6031} Runecloth
	["{npc:11557}: keep 30 {quest:6031} for him; below ground"] = "",

	-- Step 55: Nafien
	-- {npc:15395} Nafien · {area:1769} Timbermaw Hold
	["The road ends at {npc:15395}, outside the {area:1769} tunnel in the far north-east. Leave Deadwood of the North until the next guide."] = "",

	-- Step 56: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "{zone:1452}(으)로",

	-- Step 57: Donova Snowden
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:5082} Threat of the Winterfall
	["Ride south from the tunnel: {npc:9298} camps among the steaming pools of {area:2246}, in the west of the valley. Take {quest:5082} now and leave the Frostfire camps until 50-60/05 at 56+."] = "",
	-- {quest:3909} The Videre Elixir · {npc:7775} Gregan Brewspewer · {zone:1444} Feralas
	["{quest:3909}: {npc:7775} in {zone:1444} in the next guide"] = "",
	-- {quest:980} The New Springs
	["{quest:980}, from Krakle in Un'Goro"] = "",
	-- {npc:9298} Donova Snowden · {area:2256} Darkwhisper Gorge · {zone:1423} Eastern Plaguelands · {area:2255} Everlook
	["{npc:9298}'s next errand, Strange Sources, is at the mouth of {area:2256} among level 59-60 elites: it waits for the {zone:1423} guide's {area:2255} stop."] = "",

	-- Step 58: Ragged Owlbeasts
	-- plural, as words: Ragged Owlbeasts = {npc:7450} Ragged Owlbeast
	["Ragged Owlbeasts"] = "",
	-- {npc:9298} Donova Snowden · {area:2251} Lake Kel'Theril · {npc:10306} Trull Failbane · {quest:4521} Wild Guardians
	-- plural, as words: Ragged Owlbeasts = {npc:7450} Ragged Owlbeast · Raging Owlbeasts = {npc:7451} Raging Owlbeast
	["On the ride east from {npc:9298} toward {area:2251}, kill the Ragged Owlbeasts (52-54) for {npc:10306}'s {quest:4521}; leave the Raging Owlbeasts north of the lake for the next guide."] = "",

	-- Step 59: Everlook
	-- {area:2251} Lake Kel'Theril · {area:2255} Everlook
	["Ride east along the road past {area:2251} to {area:2255} for its flight path and yeti furs."] = "",
	["Gregor's quests lead to other zones: keep them."] = "그레고르의 퀘스트는 다른 지역으로 이어집니다. 보관하세요.",
	-- {npc:10431} Gregor Greystone
	["{npc:10431}, inside"] = "{npc:10431}, 내부",

	-- Step 60: Ice Thistle yetis
	["Ice Thistle yetis"] = "얼음엉겅퀴설인",
	-- {area:2251} Lake Kel'Theril
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["Ride west toward {area:2251}: the Rogue Ice Thistles (53-55) in the hills west of the lake drop fur cleanly, avoiding the level 56-58 Matriarchs and Patriarchs east of town."] = "",

	-- Step 61: Everlook
	-- {zone:1423} Eastern Plaguelands · {area:2255} Everlook
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Umi: keep it, the Pristine Yeti Horns come on the {zone:1423} guide's {area:2255} stop"] = "",
	["The Matriarchs and Patriarchs that carry Umi's horns are 56-58: leave them for that later stop."] = "우미의 뿔을 지닌 맹렬한 설인과 덩치큰 설인은 56-58레벨입니다. 나중 방문 때까지 남겨 두세요.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {item:13140} dropped: use it to start the quest, then free {npc:11018} from her cage in {area:1770}, the cave at the north end of {area:1763}."] = "{item:13140}을(를) 얻었다면: 사용해 퀘스트를 시작한 뒤, {area:1763} 북쪽 끝 동굴인 {area:1770}의 우리에서 {npc:11018}을(를) 풀어 주세요.",
	-- ["Back at {area:1762}, the Deadwood furbolgs (53-54) are close to the tunnel and every kill raises your Timbermaw reputation."] = "{area:1762}에 돌아오면 마른가지일족 털보숭이(53-54)가 터널 가까이 있고, 처치할 때마다 나무구렁 평판이 오릅니다.",
	-- ["Back north to {npc:8420} with the rune, then south-west along the road."] = "룬을 가지고 북쪽의 {npc:8420}에게 돌아간 뒤, 길을 따라 남서쪽으로 가세요.",
	-- ["Below ground"] = "지하",
	-- ["Careful: Den Watchers are level 53-54 and the Deadwood Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%.\nKeep killing them until one drops a {quest:8470}, about one kill in thirty, then right-click it: {npc:11558} in {area:1769} takes it once the Timbermaw are Neutral to you, now if they already are, or when the last guide passes the cave again at 59."] = "주의: 보초는 53-54레벨, 마른가지일족 복수자는 54-55레벨입니다. 생명력이 50% 미만이 되면 25미터 내의 동료를 부르고, 15% 미만이면 도움을 청하러 달아납니다.\n{quest:8470}이(가) 나올 때까지 계속 처치하세요(약 30마리에 하나). 나오면 우클릭하세요. {area:1769}의 {npc:11558}은(는) 나무구렁 일족이 중립이 되면 받아 줍니다. 이미 중립이라면 지금, 아니면 마지막 가이드에서 59레벨에 동굴을 다시 지날 때 제출하세요.",
	-- ["Class trainer"] = "직업 전문가",
	-- ["Cross the river east into {area:2627}, the ruined town in the north-west of the {zone:1423}. {npc:12384} sits in a hut at its edge."] = "강을 건너 동쪽의 {area:2627}(으)로 가세요. {zone:1423} 북서쪽의 폐허가 된 마을입니다. {npc:12384}은(는) 마을 가장자리의 오두막에 앉아 있습니다.",
	-- ["Derrington's watchtowers and Vandis' cauldron are done on a later visit: keep them."] = "데링턴의 감시탑과 반디스의 가마솥은 나중에 들를 때 처리합니다. 보관하세요.",
	-- ["Derrington's watchtowers, Vandis' cauldron and {npc:11615}'s barrel are done on a later visit: keep them."] = "데링턴의 감시탑, 반디스의 가마솥, {npc:11615}의 통은 나중에 들를 때 처리합니다. 보관하세요.",
	-- ["Diseased Grizzlies"] = "오염된 불곰",
	-- ["Diseased Wolves"] = "역병에 걸린 늑대",
	-- ["Druid trainer"] = "드루이드 상급자",
	-- ["Fly to the {area:1497}"] = "{area:1497}(으)로 날아가기",
	-- ["Fly to {area:1237}"] = "{area:1237}(으)로 날아가기",
	-- ["Fly to {area:1637}"] = "{area:1637}(으)로 날아가기",
	-- ["Fly to {area:272}"] = "{area:272}(으)로 날아가기",
	-- ["Fly to {area:431}"] = "{area:431}(으)로 날아가기",
	-- ["Follow the road north-east to {area:1767}. The Warpwood Moss Flayers and Shredders on the east side of the woods each carry a {item:11503}; Angerclaw Grizzlies and Felpaw Ravagers roam the same woods for Talo, and their organs are {npc:10920}'s.\n{area:1762}'s Deadwood Den Watchers (53-54) and Avengers (54-55) are next: below level 54, keep hunting the grizzlies and ravagers (51-52) here until 54. The hand-ins at {area:1769}, the {area:2479} and {area:1997} that follow take you most of the way to 55. Or, with a group, run the {area:1417} dungeon or the {area:1584} dungeon instead."] = "길을 따라 북동쪽의 {area:1767}(으)로 가세요. 숲 동쪽의 굽이나무 이끼늪괴물과 갈퀴늪괴물은 각각 {item:11503}을(를) 지니고 있습니다. 같은 숲에서 탈로를 위해 성난발톱불곰과 갈퀴발톱 악령발늑대를 처치하세요. 이들의 장기는 {npc:10920}에게 필요합니다.\n다음은 {area:1762}의 마른가지일족 보초(53-54)와 복수자(54-55)입니다. 54레벨 미만이라면 54레벨이 될 때까지 이곳에서 불곰과 악령발늑대(51-52)를 계속 사냥하세요. 이어지는 {area:1769}, {area:2479}, {area:1997}에서의 제출로 55레벨 가까이 오릅니다. 또는 파티가 있다면 대신 {area:1417} 던전이나 {area:1584} 던전을 도세요.",
	-- ["Follow the road north-east to {area:1767}. The Warpwood Moss Flayers and Shredders on the east side of the woods each carry a {item:11503}; Angerclaw Grizzlies and Felpaw Ravagers roam the same woods for Talo. Below level 54.21, keep hunting the grizzlies and ravagers: the hand-ins at {area:1997} and the {area:2479} take you to level 55. Or, with a group, run the {area:1584} dungeon or the {area:1417} dungeon instead."] = "길을 따라 북동쪽의 {area:1767}(으)로 가세요. 숲 동쪽의 굽이나무 이끼늪괴물과 갈퀴늪괴물은 각각 {item:11503}을(를) 지니고 있습니다. 같은 숲에서 탈로를 위해 성난발톱불곰과 갈퀴발톱 악령발늑대를 처치하세요. 54.21레벨 미만이라면 불곰과 악령발늑대를 계속 사냥하세요. {area:1997}와(과) {area:2479}에서 퀘스트를 제출하면 55레벨이 됩니다. 또는 파티가 있다면 대신 {area:1584} 던전이나 {area:1417} 던전을 도세요.",
	-- ["Follow the road north-west. The south of {area:1763}, around its corrupted moonwell, is held by Shadow Council cultists, adepts, guardsmen and their hounds."] = "길을 따라 북서쪽으로 가세요. {area:1763} 남부, 오염된 달샘 주변은 어둠의 의회 이교도, 숙련사제, 수호병과 사냥개가 차지하고 있습니다.",
	-- ["From the {area:152}, follow the road east into the {zone:1422}. The Scarlet Crusade's tents stand just past Felstone Farm, between {area:199} and {area:200}. Torch the command tent with the {item:12814} and plant the Scourge banner. Careful: the Scarlets around the tents reach 54 and the Invokers cast: come in from the side nearest the command tent and leave the others be."] = "{area:152}에서 길을 따라 동쪽 {zone:1422}(으)로 가십시오. 붉은십자군의 천막은 펠스톤 농장 바로 너머, {area:199}과(와) {area:200} 사이에 있습니다. {item:12814}(으)로 지휘 천막에 불을 붙이고 스컬지 깃발을 꽂으십시오. 주의: 천막 주변 붉은십자군은 54레벨까지이고 기원사가 주문을 겁니다: 지휘 천막에 가장 가까운 쪽으로 들어가고 나머지는 두십시오.",
	-- ["From the {area:152}, follow the road east into the {zone:1422}. The Scarlet Crusade's tents stand just past Felstone Farm, between {area:199} and {area:200}. Torch the command tent with the {object:176092} and plant the Scourge banner. Careful: the Scarlets around the tents reach 54 and the Invokers cast: come in from the side nearest the command tent and leave the others be."] = "{area:152}에서 길을 따라 동쪽으로 {zone:1422}(으)로 가세요. 붉은십자군의 천막은 펠스톤 농장을 막 지나 {area:199}와(과) {area:200} 사이에 있습니다. {object:176092}(으)로 지휘 천막을 불태우고 스컬지 깃발을 꽂으세요. 주의: 천막 주변 붉은십자군은 54레벨까지 있고 기원사는 주문을 시전합니다. 지휘 천막에 가장 가까운 쪽으로 접근하고 나머지는 건드리지 마세요.",
	-- ["From {area:2268}'s flight master, fly to the {area:1497}."] = "{area:2268}의 비행 조련사에게서 {area:1497}(으)로 날아가세요.",
	-- ["He camps by the {area:202}, south-east of {area:200}."] = "그는 {area:200} 남동쪽, {area:202} 옆에 야영하고 있습니다.",
	-- ["His next hunt, the Diseased Grizzlies (55-56), waits for the Plaguelands visit at about 58."] = "그의 다음 사냥감인 병든 회색곰(55-56)은 58레벨쯤 역병지대에 들를 때 처리합니다.",
	-- ["Inside"] = "내부",
	-- ["Jadefire moonwell"] = "비취불꽃 달샘",
	-- ["Keep Little Pamela: Pamela is in {area:2262}, visited again later."] = "꼬마 파멜라을(를) 보관하세요: 파멜라는 나중에 다시 들르는 {area:2262}에 있습니다.",
	-- ["Keep the branch: {npc:5770} is in {zone:1456}."] = "가지를 보관하세요: {npc:5770}은(는) {zone:1456}에 있습니다.",
	-- ["Keep the parcel: {npc:10781} is in the {area:1497}."] = "꾸러미를 보관하세요: {npc:10781}은(는) {area:1497}에 있습니다.",
	-- ["Keep {quest:5158}: {npc:5901} is in the {zone:1413}."] = "{quest:5158}을(를) 보관하세요: {npc:5901}은(는) {zone:1413}에 있습니다.",
	-- ["Keep {quest:6164}: {npc:12384} takes it back on the {zone:1423} guide's {area:2627} stop."] = "{quest:6164}을(를) 보관하세요: {zone:1423} 가이드의 {area:2627} 단계에서 {npc:12384}이(가) 돌려받습니다.",
	-- ["Keep {quest:8465} for {zone:1452}."] = "{zone:1452}을(를) 위해 {quest:8465}을(를) 보관하세요.",
	-- ["Knights and magi work the {area:192}; the medics and hunters camp south of it."] = "기사와 학자는 {area:192}에서 일하고, 의무병과 사냥꾼은 그 남쪽에 야영하고 있습니다.",
	-- ["Leave the {area:1497} and ride east along the road through {zone:1420}, past the {area:152}. Felstone Farm is the first farm along the road; {npc:10778} waits in the house."] = "{area:1497}을(를) 나와 길을 따라 동쪽으로 {zone:1420}을(를) 지나 {area:152}을(를) 지나가세요. 펠스톤 농장은 길을 따라 처음 나오는 농장이며, {npc:10778}은(는) 집 안에서 기다립니다.",
	-- ["Level 53"] = "53레벨",
	-- ["Level 55"] = "55레벨",
	-- ["Only with 5 Deadwood Headdress Feathers"] = "마른가지일족 깃털 머리장식 5개가 있을 때만",
	-- ["Paladin trainer"] = "성기사 상급자",
	-- ["Radley and Durgen"] = "래들리와 더건",
	-- ["Ride back south past {area:1763} to the corrupted moonwell of the Jadefire satyrs and fill {npc:9996}'s flasket there."] = "남쪽으로 {area:1763}을(를) 지나 비취불꽃의 사티로스가 있는 오염된 달샘으로 돌아가, 그곳에서 {npc:9996}의 작은 병을 채우세요.",
	-- ["Ride back south-east to the Sanctuary."] = "남동쪽의 성소로 돌아가세요.",
	-- ["Ride back to the {area:1497}, take the zeppelin to {zone:1454} and fly to {area:431}. Follow the road west out of Splintertree and take the fork north into {zone:1448}."] = "{area:1497}(으)로 돌아가 {zone:1454}행 비행선을 타고 {area:431}(으)로 날아가세요. 길을 따라 토막나무 주둔지에서 서쪽으로 나가, 갈림길에서 북쪽 {zone:1448}(으)로 가세요.",
	-- ["Ride back west over the river and on to the {area:192}; {npc:11610} hides on the hill north-east of it."] = "다시 서쪽으로 강을 건너 {area:192}(으)로 가세요. {npc:11610}은(는) 그 북동쪽 언덕에 숨어 있습니다.",
	-- ["Ride back west to {area:1237}."] = "서쪽의 {area:1237}(으)로 돌아가세요.",
	-- ["Ride east to the ruins on the coast. Fill Cuely's four vials at the tide pools along the shore; Spitelash naga patrol between them."] = "동쪽 해안의 폐허로 가세요. 해안을 따라 있는 조수 웅덩이에서 큘리의 약병 네 개를 채우세요. 원한의꼬리일족 나가가 그 사이를 순찰합니다.",
	-- ["Ride north along the eastern hills; {npc:1855} lives in a small house by the {area:2619}, at the border with the {zone:1423}."] = "동쪽 언덕을 따라 북쪽으로 가세요. {npc:1855}은(는) {zone:1423}와(과)의 경계, {area:2619} 옆의 작은 집에 삽니다.",
	-- ["Ride north up the road again."] = "다시 길을 따라 북쪽으로 가세요.",
	-- ["Ride north-east to the goblin's camp on the cliffs above the {area:1227}, just north of the blood elves."] = "블러드 엘프 바로 북쪽, {area:1227} 위 절벽에 있는 고블린 야영지로 북동쪽으로 가세요.",
	-- ["Ride north-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town; the skeletons inside are 54-57, so keep to the edges."] = "북서쪽의 안돌할로 가세요. {npc:10667}은(는) 마을 서쪽의 무너진 여관에서 기다립니다. 안쪽의 해골은 54-57레벨이니 가장자리로만 다니세요.",
	-- ["Ride south past the {area:202} to {area:197}; {npc:10927}'s house stands by the road, and {npc:10936}'s monument is in the graveyard behind it. Kill the Diseased Wolves you meet in the fields on the way."] = "남쪽으로 {area:202}을(를) 지나 {area:197}(으)로 가세요. {npc:10927}의 집은 길가에 있고, {npc:10936}의 기념비는 그 뒤 묘지에 있습니다. 가는 길에 들판에서 만나는 역병에 걸린 늑대를 처치하세요.",
	-- ["Ride south-west past Felstone Farm and follow the road west back to the {area:152}."] = "남서쪽으로 펠스톤 농장을 지나 길을 따라 서쪽의 {area:152}(으)로 돌아가세요.",
	-- ["Ride the road south through {area:361} to the Sanctuary."] = "길을 따라 남쪽으로 {area:361}을(를) 지나 성소로 가세요.",
	-- ["Ride the road south through {zone:1448} to the Sanctuary."] = "길을 따라 남쪽으로 {zone:1448}을(를) 지나 성소로 가세요.",
	-- ["Ride west to the {area:192}; {npc:11610} hides on the hill north-east of it."] = "서쪽의 {area:192}(으)로 가세요. {npc:11610}은(는) 그 북동쪽 언덕에 숨어 있습니다.",
	-- ["Rimtori's camp is at the east end of the base camp. Read the {object:151286} there: on Forever the Sin'dorei Tome beside it then asks for the seals of the camp's three officers."] = "림토리의 야영지는 주둔지 동쪽 끝에 있습니다. 그곳의 {object:151286}을(를) 읽으세요. Forever에서는 그 옆의 신도레이 고서가 야영지 장교 세 명의 인장을 요구합니다.",
	-- ["Ror stands at the far south end of {area:1761}."] = "로르는 {area:1761} 남쪽 끝에 서 있습니다.",
	-- ["Scarlet Crusade"] = "붉은십자군",
	-- ["Scarlet forward camp"] = "붉은십자군 전진 야영지",
	-- ["South-west along the road: {npc:235903} takes the satyrs."] = "길을 따라 남서쪽으로: {npc:235903}에게 사티로스를 제출하세요.",
	-- ["Step into the cave: {npc:11558} stands just inside."] = "동굴에 들어가세요. {npc:11558}이(가) 바로 안쪽에 서 있습니다.",
	-- ["Take the kitten to the same moonwell and release it there with {item:12565}; once it has turned into a {npc:10042}, bring it back to {npc:9996} and click on it to hand it over."] = "새끼 고양이를 같은 달샘에 데려가 {item:12565}(으)로 풀어 주세요. {npc:10042}(으)로 변하면 {npc:9996}에게 데려가 클릭해서 건네세요.",
	-- ["Take the kitten to the same moonwell and release it there; once it has turned into a {npc:10042}, bring it back to {npc:9996} and click on it to hand it over."] = "새끼 고양이를 같은 달샘에 데려가 풀어 주세요. {npc:10042}(으)로 변하면 {npc:9996}에게 데려가 클릭해서 건네세요.",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one."] = "연대기는 안돌할 시청의 곰팡이 슨 고서 사이에 있습니다. 맞는 것을 찾을 때까지 열어 보세요.",
	-- ["The Deadwood furbolg village just west of the tunnel. {npc:9462} (56) stands among them. {npc:11557}, a friendly furbolg, sits at the north end of the village."] = "터널 바로 서쪽의 마른가지일족 털보숭이 마을입니다. {npc:9462}(56)이(가) 그들 사이에 서 있습니다. 우호적인 털보숭이 {npc:11557}은(는) 마을 북쪽 끝에 앉아 있습니다.",
	-- ["The Deadwood furbolg village lies just south of the Sanctuary. Every Deadwood kill also raises your {area:1769} reputation; keep the headdress feathers. Keep killing them until level 53.92: the Sanctuary's next hand-ins and {area:1763} want it. Or, with a group, run the {area:1417} dungeon or the {area:1584} dungeon instead."] = "마른가지일족 털보숭이 마을은 성소 바로 남쪽에 있습니다. 마른가지일족을 처치할 때마다 {area:1769} 평판도 오릅니다. 깃털 머리장식은 보관하세요. 53.92레벨이 될 때까지 계속 처치하세요. 성소의 다음 제출 퀘스트와 {area:1763}에 그 레벨이 필요합니다. 또는 파티가 있다면 대신 {area:1417} 던전이나 {area:1584} 던전을 도세요.",
	-- ["The Jadefire moonwell"] = "비취불꽃 달샘",
	-- ["The Legashi satyrs (51-52) hold the hills north of the blood elves' camp: {npc:235903} wants five of each kind."] = "레가시 사티로스(51-52)가 블러드 엘프 야영지 북쪽 언덕을 차지하고 있습니다. {npc:235903}은(는) 종류별로 다섯 마리씩 원합니다.",
	-- ["The Makrinni Burrowers (50-51) dig in the sands just east of the ruins, on the way north-east; they and the buried caches there give up the Highborne Treasure Fragments."] = "마크리니 굴파기(50-51)는 폐허 바로 동쪽, 북동쪽으로 가는 길의 모래밭을 파고 있습니다. 이들과 그곳에 묻힌 은닉물에서 명가 보물 조각을 얻습니다.",
	-- ["The Scarlet Crusade's tents stand between {area:199} and {area:200}. Torch the command tent with the {object:176092} and plant the Scourge banner."] = "붉은십자군의 천막은 {area:199}와(과) {area:200} 사이에 있습니다. {object:176092}(으)로 지휘 천막을 불태우고 스컬지 깃발을 꽂으세요.",
	-- ["The bears roam the hills north and east of the {area:202}."] = "곰은 {area:202} 북쪽과 동쪽 언덕을 돌아다닙니다.",
	-- ["The book lies in the ruined inn of {area:2627}; the undead in the town are 54-56, so pull them one at a time.\nThe Large Termite Mounds stand all over the hills east of {area:2627}. Use the {item:15042} on each mound you pass."] = "책은 {area:2627}의 무너진 여관에 있습니다. 마을의 언데드는 54-56레벨이니 한 마리씩 끌어오세요.\n커다란 흰개미 둔덕은 {area:2627} 동쪽 언덕 곳곳에 있습니다. 지나가는 둔덕마다 {item:15042}을(를) 사용하세요.",
	-- ["The diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A {npc:10816} carries the outhouse key; {npc:10836} comes out when you open the outhouse and carries the cabinet key."] = "일기는 농가 안에, 장식장은 그 안에, 변소는 그 뒤에 있습니다. {npc:10816}이(가) 변소 열쇠를 지니고 있습니다. 변소를 열면 {npc:10836}이(가) 나오며, 그가 장식장 열쇠를 지니고 있습니다.",
	-- ["The middle of {zone:1454}"] = "{zone:1454} 중앙",
	-- ["The road ends at {npc:15395}, outside the {area:1769} tunnel in the far north-east."] = "길은 맨 북동쪽 {area:1769} 터널 밖의 {npc:15395}에서 끝납니다.",
	-- ["The succubus {npc:9518} waits in the middle of {area:1763}, beside the {npc:11020}."] = "서큐버스 {npc:9518}이(가) {area:1763} 한가운데, {npc:11020} 옆에서 기다립니다.",
	-- ["The wolves roam the fields between Andorhal, {area:200} and the {area:202}. Finish them on the ride back east."] = "늑대는 안돌할, {area:200}, {area:202} 사이의 들판을 돌아다닙니다. 동쪽으로 돌아가는 길에 마저 처치하세요.",
	-- ["The wolves roam the fields between Andorhal, {area:200} and the {area:202}. Finish them on the ride back east. Careful: the biggest are 54: pull them one at a time."] = "늑대는 안돌할, {area:200}, {area:202} 사이의 들판을 돌아다닙니다. 동쪽으로 돌아가는 길에 마저 처치하세요. 주의: 가장 큰 것은 54레벨이니 한 마리씩 끌어오세요.",
	-- ["The {area:152}"] = "{area:152}",
	-- ["Through {area:1769}"] = "{area:1769} 통과",
	-- ["To {zone:1448}"] = "{zone:1448}(으)로",
	-- ["Top up here to level 52.63 before the hand-ins at {area:200}: they take you to level 53. The Carrion Lurkers (52-53) west of the Scarlet camp are at your level; the Scarlet Mages and Knights (54-56) are higher. Or, with a group, run the {area:1417} dungeon or the {area:2100} dungeon instead."] = "{area:200}에서 퀘스트를 제출하기 전에 이곳에서 52.63레벨까지 올리십시오. 제출하면 53레벨이 됩니다. 붉은십자군 야영지 서쪽의 Carrion Lurkers(52-53)는 레벨이 맞고, 붉은십자군 마법사와 기사(54-56)는 레벨이 더 높습니다. 또는 파티와 함께 대신 {area:1417} 던전이나 {area:2100} 던전을 도십시오.",
	-- ["Top up here to level 53 before {npc:10739} sends you after the Diseased Grizzlies (55-56): the Carrion Lurkers (52-53) on the way from {area:200} to the {area:202} are at your level. Or, with a group, run the {area:1417} dungeon or the {area:1584} dungeon instead."] = "{npc:10739}이(가) 오염된 불곰(55-56)에게 보내기 전에 이곳에서 53레벨까지 올리십시오. {area:200}에서 {area:202}(으)로 가는 길의 Carrion Lurkers(52-53)가 레벨이 맞습니다. 또는 파티와 함께 대신 {area:1417} 던전이나 {area:1584} 던전을 도십시오.",
	-- ["Walk into the {area:1769} tunnel beside {npc:15395} and never attack the Timbermaw furbolgs inside. The tunnel opens into {zone:1452}; follow the road east to {area:2255}, the goblin town where the next guide starts."] = "{npc:15395} 옆의 {area:1769} 터널로 들어가세요. 안쪽의 나무구렁 털보숭이는 절대 공격하지 마세요. 터널은 {zone:1452}(으)로 이어집니다. 길을 따라 동쪽으로 다음 가이드가 시작되는 고블린 마을 {area:2255}(으)로 가세요.",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "경로의 이전 방문 때 이것을 놓쳤습니다. 지금 이것부터 합니다. 금방 끝나며 뒤에 이어지는 퀘스트를 열어 줍니다.",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\nTake a {object:176092} from the crate next to Derrington for {quest:5096}."] = "경로의 이전 방문 때 이것을 놓쳤습니다. 지금 이것부터 합니다. 금방 끝나며 뒤에 이어지는 퀘스트를 열어 줍니다.\n{quest:5096}을(를) 위해 델링턴 옆 상자에서 {object:176092}을(를) 챙기세요.",
	-- ["Zeppelin to {zone:1454}"] = "{zone:1454}행 비행선",
	-- ["grind on Deadwood Avengers at {area:1762}, {zone:1448}"] = "{zone:1448} {area:1762}에서 마른가지일족 복수자 사냥",
	-- ["grind on Scarlet Knights at {area:192}, {zone:1422}"] = "{zone:1422} {area:192}에서 붉은십자군 기사 사냥",
	-- ["grind on {npc:7157}"] = "{npc:7157} 사냥",
	-- ["grind on {npc:8957}"] = "{npc:8957} 사냥",
	-- ["{area:1237} flight master"] = "{area:1237} 비행 조련사",
	-- ["{area:190}'s Scarlets are level 58-60. Ride in to the high point marked on your map, look over the town, and get out."] = "{area:190}의 붉은십자군은 58-60레벨입니다. 지도에 표시된 높은 곳까지 들어가 마을을 살펴본 뒤 빠져나오세요.",
	-- ["{area:200} farmhouse"] = "{area:200} 농가",
	-- ["{area:2627}: kill these as you meet them"] = "{area:2627}: 만나는 대로 처치하세요",
	-- ["{item:12565}, at the Jadefire moonwell"] = "비취불꽃 달샘에서 {item:12565}",
	-- ["{item:12814}, from the {object:176092}"] = "{item:12814}, {object:176092}에서",
	-- ["{item:12814}, from the {object:176092} next to Derrington"] = "{item:12814}, 데링턴 옆의 {object:176092}에서",
	-- ["{item:277959}, from the Felpaw wolves"] = "악령발 늑대에게서 {item:277959}",
	-- ["{npc:10840}, at the graveyard's south end"] = "묘지 남쪽 끝의 {npc:10840}",
	-- ["{npc:11557}: keep 30 {quest:6031} for him; he trades only at Neutral with the Timbermaw; below ground"] = "{npc:11557}: {quest:6031} 30개를 보관하세요. 나무구렁 평판이 중립일 때만 거래합니다. 지하",
	-- ["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558}이(가) 이 주변을 배회합니다. 지도 원 안을 살펴보세요.",
	-- ["{npc:11558}, at the tunnel mouth"] = "터널 입구의 {npc:11558}",
	-- ["{npc:11558}: the Timbermaw speak to you only from Neutral; walks around here: look inside the circle on the map"] = "{npc:11558}: 나무구렁 요새는 중립부터 대화해 줍니다. 이 주변을 돌아다닙니다. 지도의 원 안을 살펴보세요",
	-- ["{npc:11610}'s last task needs level 53. The Scarlet Knights and Magi (54-55) working the lumber camp just south-west of her are the closest camp."] = "{npc:11610}의 마지막 임무는 53레벨이 필요합니다. 그녀 바로 남서쪽 벌목지에서 일하는 붉은십자군 기사와 학자(54-55)가 가장 가까운 사냥터입니다.",
	-- ["{npc:11613} stands east of the lumber camp; {npc:11611} guards the road north-east of {npc:11610}, toward {area:190}."] = "{npc:11613}은(는) 벌목지 동쪽에 서 있고, {npc:11611}은(는) {npc:11610} 북동쪽, {area:190}(으)로 가는 길을 지키고 있습니다.",
	-- ["{npc:1855}'s hunts are in the {zone:1423}: keep them for later."] = "{npc:1855}의 사냥은 {zone:1423}에서 합니다. 나중을 위해 보관하세요.",
	-- ["{npc:246152} in {zone:1420}; {zone:1454} has no paladin trainer"] = "{npc:246152}은(는) {zone:1420}에 있습니다. {zone:1454}에는 성전사 교관이 없습니다.",
	-- ["{npc:3034} in {zone:1412}; {zone:1454} has no druid trainer"] = "{npc:3034}은(는) {zone:1412}에 있습니다. {zone:1454}에는 드루이드 교관이 없습니다.",
	-- ["{npc:3326}, the {object:172960}"] = "{object:172960}의 {npc:3326}",
	-- ["{npc:8576}: {quest:91531}, for {npc:4485} in {zone:1454}"] = "{npc:8576}: {quest:91531}, {zone:1454}의 {npc:4485}에게",
	-- ["{npc:8587}: the tome goes to {npc:3326} in {zone:1454}"] = "{npc:8587}: 고서는 {zone:1454}의 {npc:3326}에게 갑니다",
	-- ["{npc:8659} takes the ravasaur claws from Un'Goro; he stands in the {object:172960}, a short walk from the middle of the city."] = "{npc:8659}이(가) 운고로의 랩터사우루스 발톱을 받습니다. 그는 도시 중앙에서 조금 걸어가면 나오는 {object:172960}에 있습니다.",
	-- ["{npc:8659}, the {object:172960}"] = "{object:172960}의 {npc:8659}",
	-- ["{npc:9529}, just west of the camp"] = "야영지 바로 서쪽의 {npc:9529}",
	-- ["{npc:9529}, on the west side of the Sanctuary"] = "성소 서쪽의 {npc:9529}",
	-- ["{npc:9996}'s kitten"] = "{npc:9996}의 새끼 고양이",
	-- ["{npc:9996}: the {quest:86612}"] = "{npc:9996}: {quest:86612}",
	-- ["{object:175894}, beside the house"] = "집 옆의 {object:175894}",
	-- ["{quest:5096} needs a {item:12814} to torch the command tent: take one from the {object:176092} next to {npc:10837}."] = "{quest:5096}에는 지휘 천막에 불을 붙일 {item:12814}이(가) 필요합니다: {npc:10837} 옆의 {object:176092}에서 하나 가져가십시오.",
	-- ["{quest:5210} goes to {area:2268}: keep it for later."] = "{quest:5210}은(는) {area:2268}(으)로 갑니다. 나중을 위해 보관하세요.",
	-- ["{quest:5408}: the {area:2627} undead drop them while you wear the {item:12846}"] = "{quest:5408}: {item:12846}을(를) 착용하고 있으면 {area:2627}의 언데드가 떨어뜨립니다",
	-- ["{quest:8470}, a rare drop"] = "드물게 떨어지는 {quest:8470}",
	-- ["{zone:1422} and the {area:152} first, then {zone:1447} and {zone:1448}."] = "먼저 {zone:1422}, {area:152}, 그다음 {zone:1447}, {zone:1448}.",
	-- ["{zone:1452}'s quests are 55-58. Below 55 after {npc:9996}'s hand-ins? {area:1762}'s Deadwood furbolgs (53-55) are at your level and on your way north to {area:1769}'s tunnel: kill them until level 55. Every kill also raises your Timbermaw reputation. Careful: the Den Watchers and Avengers call nearby allies once below half health and run off for help when nearly dead: pull one at a time from the village's edge. This is a long top-up for a player who follows only this route. Or, with a group, run the {area:1584} dungeon or the {area:1417} dungeon instead."] = "{zone:1452}의 퀘스트는 55-58레벨입니다. {npc:9996}에게 제출한 뒤에도 55레벨 미만인가요? {area:1762}의 마른가지일족 털보숭이(53-55)는 레벨이 맞고 북쪽 {area:1769} 터널로 가는 길에 있습니다. 55레벨이 될 때까지 처치하세요. 처치할 때마다 나무구렁일족 평판도 오릅니다. 주의: 보초와 복수자는 생명력이 절반 아래로 떨어지면 주변 동료를 부르고, 죽기 직전에는 도움을 청하러 도망칩니다. 마을 가장자리에서 한 마리씩 끌어오세요. 이 경로만 따르는 플레이어에게는 오래 걸리는 레벨업입니다. 아니면 파티로 {area:1584} 던전이나 {area:1417} 던전을 도세요.",
	-- ["{zone:1454} flight master"] = "{zone:1454} 비행 조련사",
}
