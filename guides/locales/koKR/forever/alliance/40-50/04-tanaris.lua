-- Korean (koKR): the guide forever/alliance/40-50/04-tanaris (forever/alliance/40-50/04-tanaris.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1446} Tanaris
	["{zone:1446} & South-west Azshara"] = "",

	-- Step 2: Mirage Raceway
	-- {area:2240} Mirage Raceway · {area:439} Shimmering Flats · {zone:1441} Thousand Needles · {npc:4454} Fizzle Brassbolts · {npc:4630} Pozzik · {npc:4709} Zamek · {quest:1137} News for Fizzle
	["The {area:2240} lies on the {area:439} in south-east {zone:1441}: {npc:4454} is in the gnomes' camp beside the track, {npc:4630} and {npc:4709} by the goblins' camp. With {quest:1137} handed in, {npc:4630} has work: {npc:4630} first, then {npc:4709}, who runs off to keep Rizzle busy; then take Rizzle's plans from the gnomes' camp and bring them back to {npc:4630}."] = "",
	-- {npc:4454} Fizzle Brassbolts · {quest:1137} News for Fizzle · {zone:1418} Badlands
	["{npc:4454}: {quest:1137}, from Martek in the {zone:1418}"] = "{npc:4454}: {quest:1137}, {zone:1418}의 마르텍에게서",
	-- {npc:4630} Pozzik · {quest:1183} Goblin Sponsorship · {npc:2496} Baron Revilgaz · {area:35} Booty Bay
	["{npc:4630}: {quest:1183}, from {npc:2496} in {area:35}"] = "",
	-- {npc:4706} Razzeric · {npc:4630} Pozzik
	["{npc:4706}, beside {npc:4630}"] = "{npc:4630} 옆의 {npc:4706}",
	-- {npc:4706} Razzeric
	["{npc:4706}: the shipping crate sits beside Goodsteel's crate outside Theramore, on the Un'Goro guide"] = "",

	-- Step 4: Gadgetzan
	-- {area:439} Shimmering Flats · {zone:1446} Tanaris · {area:976} Gadgetzan
	["Ride south-east off the {area:439} into {zone:1446}. {area:976} is just inside the border."] = "{area:439}에서 남동쪽 {zone:1446}(으)로 가십시오. {area:976}은(는) 경계 바로 안쪽에 있습니다.",
	-- {quest:2864} Tran'rek
	["{quest:2864}, north side of town"] = "{quest:2864}, 마을 북쪽",
	-- {quest:2864} Tran'rek · {quest:3362} Thistleshrub Valley · {area:976} Gadgetzan
	["{quest:2864}: keep it, the {quest:3362} waits for the Un'Goro guide's {area:976} landing"] = "{quest:2864}: 보관하십시오. {quest:3362}은(는) 운고로 가이드에서 {area:976}에 도착할 때 합니다",
	-- {npc:7564} Marin Noggenfogger · {quest:3362} Thistleshrub Valley · {npc:5955} Tooga
	["{npc:7564}: Dew Collectors (47-48) on the northern rim of {quest:3362} right beside {npc:5955}"] = "",
	-- {npc:7407} Chief Engineer Bilgewhizzle
	["{npc:7407}, by the water tower"] = "{npc:7407}, 급수탑 옆",
	-- {npc:7408} Spigot Operator Luglunket
	["{npc:7408}, next to him"] = "{npc:7408}, 그의 옆",
	-- {npc:11758} Andi Lynn · {area:983} Dunemaul Compound
	["{npc:11758}: keep it, the {area:983} waits for the same landing"] = "{npc:11758}: 보관하십시오. {area:983}은(는) 같은 도착 때 합니다",
	-- {npc:14743} Jhordy Lapforge · {quest:97536} Gnomish Garbage
	["{npc:14743}: {quest:97536}, dump the crate five times across the desert"] = "",
	-- {npc:7763} Curgle Cranklehop · {quest:2944} The Super Snapper FX · {zone:1425} Hinterlands
	["{npc:7763}: {quest:2944}, take Gammerita's photo on the {zone:1425} coast"] = "",
	-- {npc:7763} Curgle Cranklehop · {area:702} Rut'theran Village
	["{npc:7763}: his crate goes to {area:702}, later"] = "{npc:7763}: 그의 상자는 나중에 {area:702}(으)로 갑니다",

	-- Step 5: The Super Egg-O-Matic
	-- {item:8564} Hippogryph Egg · {zone:1444} Feralas · {object:142071} Egg-O-Matic · {area:976} Gadgetzan
	["Drop the {item:8564} from {zone:1444} into the {object:142071} in the middle of {area:976}."] = "",
	-- {object:142071} Egg-O-Matic
	["{object:142071}, in the middle of town"] = "",

	-- Step 6: Gadgetzan
	-- {area:978} Zul'Farrak · {quest:2864} Tran'rek · {npc:7407} Chief Engineer Bilgewhizzle · {quest:2768} Divino-matic Rod
	["For your {area:978} run, later in this guide: {quest:2864} wants scarab shells, {npc:7407}, by the water tower, his {quest:2768} back, and Trenton Lighthammer Troll Temper from the Sandfury trolls."] = "{area:978} 공략용(이 가이드 후반): {quest:2864}은(는) 풍뎅이 껍질을, 급수탑 옆의 {npc:7407}은(는) 자신의 {quest:2768}을(를), 트렌턴 라이트해머는 성난모래부족 트롤의 Troll Temper를 원합니다.",

	-- Step 7: Steamwheedle Port
	["Ride east across the dunes to the goblin harbour on the north-east coast."] = "모래언덕을 건너 동쪽, 북동쪽 해안의 고블린 항구(스팀휘들 항구)로 가십시오.",
	-- {npc:260405} Wharfmaster Steamfizzle
	["{npc:260405}, on the pier"] = "",
	-- {npc:260857} Tazzik · {npc:220984} Fizbuz Mithril · {area:976} Gadgetzan
	["{npc:260857}: for {npc:220984} in {area:976}"] = "",
	["The Wanted poster beside him"] = "그 옆의 현상수배 포스터",
	-- {npc:7847} Caliph Scorpidsting · {area:976} Gadgetzan
	["The same poster: {npc:7847} comes much later, after {area:976}"] = "같은 현상수배 전단: {npc:7847}은(는) 훨씬 나중, {area:976} 이후에 나옵니다",
	-- {npc:7882} Security Chief Bilgewhizzle
	["{npc:7882}, inside"] = "{npc:7882}, 내부",
	-- {npc:7882} Security Chief Bilgewhizzle · {quest:97530} Dunemaul Dues
	["{npc:7882}: {quest:97530}, the bangles come from the ogres on your way south"] = "{npc:7882}: {quest:97530}, 팔찌는 남쪽으로 가는 길의 오우거에게서 얻습니다",
	-- {npc:7881} Stoley
	["{npc:7881}, in the port's tavern; inside"] = "{npc:7881}, 항구의 선술집, 안",
	-- {npc:8579} Yeh'kinya · {zone:1444} Feralas · {zone:1448} Felwood
	["{npc:8579}: the screechers live in {zone:1444}, on the {zone:1448} guide's {zone:1444} pass"] = "",

	-- Step 8: Gnomish Garbage
	-- {area:976} Gadgetzan
	["On the ride west back toward {area:976}, stop five times out in the open desert, away from town and away from earlier dump sites."] = "",

	-- Step 9: Noonshade Ruins: kill these as you meet them
	-- {area:1937} Noonshade Ruins
	["{area:1937}: kill these as you meet them"] = "{area:1937}: 만나는 대로 처치하세요",
	-- {area:976} Gadgetzan
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["Ride back west toward {area:976}. The Wastewander bandits and thieves hold the dunes on the way; any of them can carry a water pouch.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "서쪽 {area:976} 쪽으로 돌아가십시오. 가는 길의 모래언덕에는 사막유랑단 약탈자와 사막유랑단 좀도둑이 있고, 누구든 사막유랑단 물주머니를 지니고 있을 수 있습니다.\n주의: 사막유랑단 도적(43-44레벨)은 은신한 채 움직이므로 보이지 않게 다가올 수 있습니다.",

	-- Step 10: Gadgetzan
	-- {npc:220984} Fizbuz Mithril · {npc:260857} Tazzik · {area:977} Steamwheedle Port
	["{npc:220984}: confront {npc:260857} back at {area:977}"] = "",

	-- Step 11: Waterspring Field
	-- {area:976} Gadgetzan · {npc:7847} Caliph Scorpidsting
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["The tougher Wastewander rogues, shadow mages and assassins camp south-east of {area:976}, south of the bandits. Leave {npc:7847} in the middle of the southern camp for later.\nCareful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp."] = "더 강한 사막유랑단 도적, 사막유랑단 어둠마법사, 사막유랑단 암살자는 {area:976} 남동쪽, 약탈자들 남쪽에 진을 치고 있습니다. 남쪽 야영지 한가운데의 {npc:7847}은(는) 나중으로 미루십시오.\n주의: 사막유랑단 도적은 전투 밖에서 은신을 유지하므로, 야영지에서 시작한 싸움에 숨어 있던 도적이 합류할 수 있습니다.",

	-- Step 12: Lost Rigger Cove: kill these as you meet them
	-- {area:1336} Lost Rigger Cove
	["{area:1336}: kill these as you meet them"] = "{area:1336}: 만나는 대로 처치하세요",
	-- {npc:7883} Andre Firebeard · {npc:7881} Stoley
	["Follow the coast south to the pirate cove. Southsea pirates crowd the beach and the boats: work along the edge and pull one at a time. {npc:7883} stands on the far side; {npc:7881}'s stolen cargo lies in the camp.\nCareful: Two or three pirates stand with {npc:7883}, and many more pirates from the town join the fight once it starts."] = "해안을 따라 남쪽 해적단 소굴로 가십시오. 남쪽바다해적단이 해변과 배에 우글거립니다: 가장자리부터 하나씩 끌어내십시오. {npc:7883}은(는) 반대편에 서 있고, {npc:7881}의 도둑맞은 화물은 야영지에 있습니다.\n주의: {npc:7883} 곁에는 해적 두세 명이 서 있고, 싸움이 시작되면 마을의 해적이 훨씬 더 많이 합류합니다.",
	-- {quest:2873} Stoley's Shipment
	["{quest:2873}; upstairs"] = "{quest:2873}; 위층",

	-- Step 13: Steamwheedle Port
	-- {npc:7881} Stoley
	["{npc:7881}, inside"] = "{npc:7881}, 내부",
	-- {area:35} Booty Bay · {zone:1425} Hinterlands
	["\"Sea Wolf\" MacKinley in {area:35}: the route takes you there at the end of the {zone:1425} guide, keep it"] = "\"바다늑대\" 매킨리, {area:35}: {zone:1425} 가이드 끝에서 그곳으로 안내하니 보관하세요",
	-- {npc:260857} Tazzik · {zone:2548} Riverglades
	["{npc:260857}'s follow-up goes back to the {zone:2548}: skip it."] = "",

	-- Step 14: Ship Schedules
	-- {item:9250} Ship Schedule · {npc:7882} Security Chief Bilgewhizzle
	["Only if a Southsea pirate gave you a {item:9250}: it starts a quest for {npc:7882}, inside, where you stand."] = "",

	-- Step 16: Noonshade Ruins
	["Careful: Thieves cast Disarm. Rogues stay hidden with Sneak. Assassins use Execute when your health is at 20% or lower."] = "주의: 도둑은 무장해제를 시전합니다. 도적은 은신으로 숨습니다. 암살자는 체력이 20% 이하일 때 사형선고를 사용합니다.",

	-- Step 19: The pool by Sandsorrow Watch
	-- {area:979} Sandsorrow Watch
	["The pool by {area:979}"] = "{area:979} 옆 웅덩이",
	-- {area:979} Sandsorrow Watch · {area:976} Gadgetzan
	-- was: ["Ride north-west to the Sandfury troll camp at {area:979}. Use the {item:8584} at the edge of its pool to tap it; the trolls stand close, so pull the nearest first.\nCareful: tapping the pool brings Scarabs (level 44-47) out of the sand to attack you: tap it, then step away from the trolls and fight the Scarabs one by one."] = "북서쪽 {area:979}의 성난모래부족 트롤 야영지로 가십시오. 웅덩이 가장자리에서 {item:8584}을(를) 사용해 추출하십시오. 트롤들이 가까이 있으니 가장 가까운 것부터 끌어내십시오.\n주의: 웅덩이를 추출하면 모래에서 풍뎅이(44-47레벨)가 나와 공격합니다. 추출한 뒤 트롤에게서 떨어져 풍뎅이를 하나씩 처치하십시오."
	["The pool is in the Sandfury troll camp at {area:979}, north-west of {area:976}; the trolls stand close, so pull the nearest first.\nCareful: tapping the pool brings Scarabs (level 44-47) out of the sand to attack you: tap it, then step away from the trolls and fight the Scarabs one by one."] = "",
	-- {item:8585} Tapped Dowsing Widget
	["Gives the {item:8585}"] = "{item:8585}을(를) 줍니다",
	-- {area:979} Sandsorrow Watch
	["Pool by {area:979}"] = "{area:979} 옆 웅덩이",

	-- Step 20: Zul'Farrak
	-- {area:978} Zul'Farrak · {quest:3042} Troll Temper · {npc:7604} Sergeant Bly · {quest:2768} Divino-matic Rod
	["{area:978} is a dungeon for a group of five; its quests here are level 45 to 47. Its gate lies about 400 yards north of the pool.\nInside: the Scarabs drop the shells, every Sandfury troll can drop {quest:3042}, and {npc:7604} carries the {quest:2768}."] = "{area:978}은(는) 5인 파티용 던전이며, 이곳의 퀘스트는 45~47레벨입니다. 입구는 웅덩이에서 북쪽으로 약 400야드 떨어져 있습니다.\n내부: 풍뎅이가 껍질을 떨어뜨리고, 모든 성난모래부족 트롤이 {quest:3042}을(를) 떨어뜨릴 수 있으며, {npc:7604}이(가) {quest:2768}을(를) 가지고 있습니다.",
	-- {quest:2865} Scarab Shells
	["{quest:2865}: the Scarabs, inside"] = "{quest:2865}: 풍뎅이, 내부",
	-- {quest:3042} Troll Temper
	["{quest:3042}: the Sandfury trolls, inside"] = "{quest:3042}: 성난모래부족 트롤, 내부",
	-- {quest:2768} Divino-matic Rod · {npc:7604} Sergeant Bly
	["{quest:2768}: {npc:7604}, inside"] = "{quest:2768}: {npc:7604}, 내부",

	-- Step 21: Gadgetzan
	-- {area:982} Noxious Lair · {area:976} Gadgetzan
	["keep it: the {area:982}'s Centipaar (48-50) wait for the Un'Goro guide's {area:976} landing at about 49.5"] = "보관하십시오: {area:982}의 센티파르(48-50레벨)는 운고로 가이드에서 약 49.5레벨에 {area:976}에 도착할 때 처치합니다",

	-- Step 22: Tran'rek
	-- {area:978} Zul'Farrak · {npc:7876} Tran'rek
	["Your {area:978} scarab shells: {npc:7876}, on the north side of town."] = "{area:978}의 풍뎅이 껍질: 마을 북쪽의 {npc:7876}.",

	-- Step 23: Chief Engineer Bilgewhizzle
	-- {quest:2768} Divino-matic Rod · {npc:7407} Chief Engineer Bilgewhizzle
	["The {quest:2768}: {npc:7407}, by the water tower."] = "{quest:2768}: 급수탑 옆의 {npc:7407}.",

	-- Step 24: Trenton Lighthammer
	-- {quest:3042} Troll Temper · {npc:7804} Trenton Lighthammer
	["The {quest:3042}: {npc:7804}, in town."] = "{quest:3042}: 마을 안의 {npc:7804}.",

	-- Step 25: Challenge of the Desert Wolf
	-- {area:976} Gadgetzan · {npc:222856} Odd Totem
	["Ride south-west out of {area:976} to the {npc:222856} at 43.0,41.3, take its challenge and run north-east to the second totem at 45.7,37.7."] = "",
	["Reach Old Totem"] = "",

	-- Step 26: The Broken Pillar
	-- {area:1938} Broken Pillar
	["The {area:1938}"] = "{area:1938}",
	-- {area:1938} Broken Pillar · {npc:7771} Marvon Rivetseeker · {quest:3161} Gahz'ridian
	["The dig camp is at the {area:1938}, to the south. {npc:7771}'s detector helm shows the {quest:3161} mounds, which lie thick in the sand around the camp and south-west toward the ogres."] = "",
	-- {npc:7771} Marvon Rivetseeker · {quest:3380} The Sunken Temple
	["{npc:7771}: {quest:3380}, from Angelas in Feathermoon"] = "",
	-- {npc:7771} Marvon Rivetseeker · {item:10556} Stone Circle · {area:392} Ratchet · {zone:1452} Winterspring
	["{npc:7771}: the {item:10556} is in {area:392}, on the {zone:1452} guide's pass, which hands it in here: keep it"] = "",

	-- Step 27: Dunemaul Compound
	-- {npc:12046} Gor'marok the Ravager
	-- plural, as words: Dunemaul Ogres = {npc:5471} Dunemaul Ogre
	["Ride south-west to the ogre compound and keep to its south end (Dunemaul Ogres, 45-46); the Brutes, Enforcers and {npc:12046} inside wait for the Un'Goro guide."] = "",
	-- {item:278186} Brilliantly Polished Bangle
	["{item:278186}, from any Dunemaul ogre"] = "{item:278186}, 모래망치 오우거 아무에게서나",

	-- Step 28: Thistleshrub Dew Collectors
	-- plural, as words: Thistleshrub Dew Collectors = {npc:5481} Thistleshrub Dew Collector
	["Thistleshrub Dew Collectors"] = "",
	-- {quest:3362} Thistleshrub Valley · {item:8428} Laden Dew Gland
	-- plural, as words: Thistleshrub Dew Collectors = {npc:5481} Thistleshrub Dew Collector
	["Ride west to the northern rim of {quest:3362} around 28.2,62.9 and pull Thistleshrub Dew Collectors (47-48) singly from the outer edge until you get a {item:8428}; leave the Rootshapers (49-50) deeper in the valley for the Un'Goro guide."] = "",

	-- Step 29: Tooga
	-- {npc:5955} Tooga · {quest:3362} Thistleshrub Valley
	["The little turtle {npc:5955} wanders the west edge of the {quest:3362} between several spots: the arrow goes from one to the next until you find him. Take him from the edge and leave the Thistleshrubs (48-50) alone."] = "작은 거북 {npc:5955}은(는) {quest:3362} 서쪽 가장자리의 여러 지점을 돌아다닙니다: 찾을 때까지 화살표가 한 지점에서 다음 지점으로 안내합니다. 가장자리에서 데려가고 엉겅퀴덩굴(48-50)은 건드리지 마십시오.",

	-- Step 30: Tooga's escort
	-- {npc:5955} Tooga
	["{npc:5955}'s escort"] = "{npc:5955} 호위",
	-- {npc:5955} Tooga · {npc:6015} Torta · {area:977} Steamwheedle Port
	["Lead {npc:5955} home to his wife {npc:6015}, by the water just east of {area:977}: he walks slowly and the desert's beasts go for him, so keep him alive."] = "{npc:5955}을(를) {area:977} 바로 동쪽 물가에 있는 아내 {npc:6015}에게 데려다주십시오: 느리게 걷고 사막 짐승들이 그를 노리니 살려 두십시오.",
	-- {npc:5955} Tooga
	["{npc:5955}, beside her: Oasis"] = "{npc:5955}, 토르타 옆: 오아시스",

	-- Step 31: Steamwheedle Port
	-- {npc:6015} Torta · {area:977} Steamwheedle Port
	["From {npc:6015}, {area:977} is just west along the shore."] = "{npc:6015}에서 해안을 따라 바로 서쪽에 {area:977}이(가) 있습니다.",

	-- Step 32: Caliph Scorpidsting
	-- {area:985} Waterspring Field · {npc:7847} Caliph Scorpidsting
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["Ride south-east to {area:985}. {npc:7847} stands in the middle of the southern Wastewander camp: clear around him first.\nCareful: Two stealthed Wastewander Rogues travel with him wherever he goes. At his spawn camp, two shadowmages and their minions are close enough to join a fight with him. Out by the towers you can fight him without them."] = "남동쪽 {area:985}로 말을 타고 가세요. {npc:7847}은(는) 남부 방랑자 야영지 중앙에 서 있으니 먼저 주변을 정리하세요.\n주의: 은신한 방랑자 도적 두 명이 어디에 가든 함께 다닙니다. 처음 야영지에서는 그림자술사 두 명과 부하들이 가까이 있어 전투에 끼어들 수 있습니다. 탑 밖에서는 그 들 없이 싸울 수 있습니다.",

	-- Step 33: Gadgetzan
	-- {quest:2641} Sprinkle's Secret Ingredient · {item:8526} Violet Tragan · {zone:1425} Hinterlands
	["{quest:2641}: {item:8526} in the {zone:1425} lake, next guide"] = "",

	-- Step 34: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "{area:415}(으)로 날아가기",
	-- {area:415} Astranaar · {zone:1447} Azshara
	["Fly north to {area:415} to clear south-west {zone:1447}'s level 45-48 quests before crossing to the Eastern Kingdoms."] = "",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976} 비행 조련사",

	-- Step 35: Into Azshara
	-- {zone:1447} Azshara
	["Into {zone:1447}"] = "{zone:1447}(으)로",
	-- {area:415} Astranaar · {area:2358} Forest Song · {zone:1447} Azshara · {npc:11548} Loh'atu · {area:3137} Talrendis Point · {area:1235} Shadowsong Shrine
	["From {area:415}, ride east along the road past {area:2358} into {zone:1447}: {npc:11548} stands at the border, and {area:3137} and {area:1235} lie just inside {zone:1447}'s south-west corner."] = "",
	-- {area:1235} Shadowsong Shrine
	["East along the road to {area:1235}"] = "길을 따라 동쪽 {area:1235}(으)로",

	-- Step 36: Shadowsong Shrine
	-- {npc:11548} Loh'atu · {zone:1440} Ashenvale · {area:1235} Shadowsong Shrine · {area:3137} Talrendis Point
	["{npc:11548} stands on the {zone:1440} border; {area:1235} lies just east, south of {area:3137}."] = "",

	-- Step 38: Highborne ghosts
	["Highborne ghosts"] = "",
	-- {area:1235} Shadowsong Shrine · {area:3137} Talrendis Point
	-- plural, as words: Highborne Apparitions = {npc:6116} Highborne Apparition
	["The Highborne Apparitions (45-46) and Lichlings (46-47) haunt the ruins of {area:1235} just south-east of {area:3137}."] = "",

	-- Step 39: Mosshoof Runners
	-- plural, as words: Mosshoof Runners = {npc:8759} Mosshoof Runner
	["Mosshoof Runners"] = "작은 이끼발굽순록",
	-- {area:3137} Talrendis Point
	-- plural, as words: Mosshoof Runners = {npc:8759} Mosshoof Runner · Mosshoof Stags = {npc:8760} Mosshoof Stag
	["The Mosshoof Runners (45-47) graze the hills north-east of {area:3137}, on the way to the satyrs; stay south-west of the Mosshoof Stags (49-51) further north."] = "",

	-- Step 40: Azshara: kill these as you meet them
	-- {zone:1447} Azshara
	["{zone:1447}: kill these as you meet them"] = "",
	-- {npc:222478} Sentinel Keldara Sunblade
	["The Haldarr satyrs (45-47) hold the camp north-east of the shrine. {npc:222478} is held inside the satyrs' camp: free her and walk her out."] = "",
	-- {npc:222478} Sentinel Keldara Sunblade
	["{npc:222478}, in the camp"] = "{npc:222478}, 야영지 안",

	-- Step 41: The western shore
	["The western shore"] = "서쪽 해안",
	-- plural, as words: Spitelash Warriors = {npc:6190} Spitelash Warrior
	["The Spitelash Warriors (46-47) and Screamers (47-48) hold the south-western shore north-east of the satyrs, clear of the northern high-level camps."] = "",

	-- Step 42: Talrendis Point
	-- {area:3137} Talrendis Point
	["Ride back south-west to {area:3137}."] = "",
	-- {npc:239822} Commander Truesong · {quest:88809} Preserving Eldarath · {zone:1447} Azshara
	["{npc:239822}: {quest:88809}, worked on the later {zone:1447} pass"] = "",
	-- {npc:239822} Commander Truesong · {quest:88821} Making Contact · {npc:239831} Saria Fairmoon · {zone:1447} Azshara
	["{npc:239822}: {quest:88821}, for {npc:239831} on the later {zone:1447} pass"] = "",
	-- {npc:239822} Commander Truesong · {quest:92345} Beneath Nordrassil · {npc:4217} Mathrengyl Bearwalker · {zone:1457} Darnassus · {zone:1448} Felwood
	["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457} on the {zone:1448} guide: keep it"] = "",
	-- {npc:240482} Berdun Cliffbrew · {quest:89013} Gettin' Buzzed · {zone:1447} Azshara
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["{npc:240482}: {quest:89013}, Honey Wasps on the later {zone:1447} pass"] = "",

	-- Step 44: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "{area:442}(으)로 비행",
	-- {area:3137} Talrendis Point · {area:442} Auberdine · {area:150} Menethil Harbor · {area:271} Southshore · {area:348} Aerie Peak
	["Fly west from {area:3137} to {area:442} for the boat to {area:150}, then on to {area:271} and {area:348}."] = "",
	-- {area:3137} Talrendis Point
	["{area:3137} flight master"] = "{area:3137} 비행 조련사",

	-- Step 45: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "배를 타고 {area:150}(으)로",

	-- Step 46: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "{area:271}(으)로 비행",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "{area:150} 비행 조련사",

	-- Step 47: Southshore
	-- {npc:3980} Raleigh the Devout
	["{npc:3980} preaches by the inn."] = "",
	-- {npc:3980} Raleigh the Devout
	["{npc:3980}, upstairs"] = "{npc:3980}, 위층",
	-- {area:796} Scarlet Monastery
	["Raleigh's next errand is in the {area:796}: skip it."] = "랄레이의 다음 심부름은 {area:796}에 있으니 건너뛰십시오.",

	-- Step 48: Loremaster Dibbs
	-- {npc:2277} Loremaster Dibbs · {area:271} Southshore
	["{npc:2277} stands in {area:271}, by the inn."] = "{npc:2277}은(는) {area:271}의 여관 옆에 있습니다.",

	-- Step 49: Orphan Matron Aria
	-- {area:271} Southshore · {npc:34365} Orphan Matron Aria · {area:279} Dalaran · {area:1438} Nethergarde Keep · {zone:1427} Searing Gorge · {quest:96609} A Taste of Home · {npc:29049} Arille Azuregaze · {zone:1447} Azshara
	["Ride north-west from {area:271} past the border to {npc:34365} outside {area:279}: her message goes to {area:1438}, where the {zone:1427} guide lands. Grab {quest:96609} from {npc:29049} right beside the walls for the Blood Elves in {zone:1447}."] = "",
	-- {npc:34365} Orphan Matron Aria · {quest:96797} The Orphan · {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep
	["{npc:34365}: {quest:96797}, for {npc:266524} at {area:1438}"] = "",
	-- {npc:29049} Arille Azuregaze · {quest:96609} A Taste of Home · {item:274966} Silvermoon Shimmerwine · {zone:1447} Azshara
	["{npc:29049}: {quest:96609}, {item:274966} from {zone:1447}'s Blood Elves on 50-60/03-winterspring"] = "",

	-- Step 50: Hinterlands
	-- {area:271} Southshore · {zone:1425} Hinterlands · {area:348} Aerie Peak
	-- was: ["No flight path to {area:348} yet: ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border."] = "아직 {area:348} 비행 경로가 없다면: {area:271}에서 북동쪽 길을 따라 {zone:1425}(으)로 가십시오. {area:348}은(는) 경계 바로 너머에 있습니다."
	["Ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border."] = "",

	-- Step 51: Aerie Peak
	-- {npc:5635} Falstad Wildhammer · {quest:1450} Gryphon Master Talonaxe · {npc:7884} Fraggar Thundermantle · {npc:270054} Tove Redstone · {area:349} Wildhammer Keep
	["{npc:5635} holds court at the top, {quest:1450} tends the aviary, {npc:7884} stands inside, and {npc:270054} waits in {area:349}."] = "",
	-- {quest:1450} Gryphon Master Talonaxe
	["{quest:1450}, inside"] = "{quest:1450}, 내부",
	-- {quest:1450} Gryphon Master Talonaxe · {quest:2988} Witherbark Cages · {area:355} The Altar of Zul
	["{quest:1450}: {quest:2988}, opens {area:355}"] = "",
	-- {npc:7884} Fraggar Thundermantle
	["{npc:7884}, inside"] = "{npc:7884}, 내부",
	-- {quest:1450} Gryphon Master Talonaxe · {quest:86620} Fledgling Rescue · {area:348} Aerie Peak
	-- was: ["{npc:5636}: {quest:86620}, the eggs in the hills just east of {area:348}"] = "{npc:5636}: {quest:86620}, {area:348} 바로 동쪽 언덕의 알"
	["{quest:1450}: {quest:86620}, the eggs in the hills just east of {area:348}"] = "",
	-- {npc:270263} Farseer Maret Firetend · {quest:86616} Repurposed Totems · {area:355} The Altar of Zul
	["{npc:270263}, just east of the aviary: {quest:86616}, from the {area:355}'s Soothsayers"] = "그리핀 둥지 바로 동쪽의 {npc:270263}: {quest:86616}, {area:355}의 예언자들",
	-- {npc:270054} Tove Redstone · {area:349} Wildhammer Keep · {quest:86615} Treaty Obligations
	["{npc:270054}, inside {area:349}: {quest:86615}"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Class trainer"] = "직업 상급자",
	-- ["Fly from {area:976} to Theramore, take the boat to {area:150} and fly to {area:1537}. Train."] = "{area:976}에서 테라모어 섬으로 날아가, 배를 타고 {area:150}(으)로 간 다음 {area:1537}(으)로 날아가십시오. 기술을 배우십시오.",
	-- ["Fly to {area:348}"] = "{area:348}(으)로 날아가기",
	-- ["Fly to {area:348}. {zone:1425} guide starts here."] = "{area:348}(으)로 날아가십시오. {zone:1425} 가이드는 여기서 시작합니다.",
	-- ["From the {area:1108} dock, boat to Feathermoon and fly to {area:489}, then ride east through {zone:1441} to the {area:2240} on the {area:439}. {npc:4454} and {npc:4630} are in the camps beside the track; {npc:4709} stands by the goblin camp."] = "{area:1108} 부두에서 배를 타고 페더문 요새로 가서 {area:489}(으)로 날아간 다음, {zone:1441}을(를) 지나 동쪽 {area:439}의 {area:2240}까지 가십시오. {npc:4454}와(과) {npc:4630}은(는) 경주로 옆 야영지에 있고, {npc:4709}은(는) 고블린 야영지 옆에 서 있습니다.",
	-- ["He runs off to keep Rizzle busy"] = "그는 리즐 브라스볼츠의 주의를 끌러 달려갑니다",
	-- ["Hearth to {area:976}."] = "귀환석으로 {area:976}에 가십시오.",
	-- ["No flight path to {area:348} yet: ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border."] = "아직 {area:348} 비행 경로가 없다면: {area:271}에서 북동쪽 길을 따라 {zone:1425}(으)로 가십시오. {area:348}은(는) 경계 바로 너머에 있습니다.",
	-- ["Portal to {zone:1438}"] = "{zone:1438}행 차원문",
	-- ["Ride back west to {area:976}."] = "서쪽 {area:976}(으)로 돌아가십시오.",
	-- ["Ride north-west to the Centipaar hive in the dunes. Any Centipaar can drop insect parts."] = "북서쪽 모래언덕의 센티파르 둥지(맹독의 둥지)로 가십시오. 어느 센티파르든 센티파르 곤충 기관을 떨어뜨릴 수 있습니다.",
	-- ["Ride north-west to the Sandfury troll camp at {area:979}. Use the {item:8584} at the edge of its pool to tap it; the trolls stand close, so pull the nearest first.\nCareful: tapping the pool brings Scarabs (level 44-47) out of the sand to attack you: tap it, then step away from the trolls and fight the Scarabs one by one."] = "북서쪽 {area:979}의 성난모래부족 트롤 야영지로 가십시오. 웅덩이 가장자리에서 {item:8584}을(를) 사용해 추출하십시오. 트롤들이 가까이 있으니 가장 가까운 것부터 끌어내십시오.\n주의: 웅덩이를 추출하면 모래에서 풍뎅이(44-47레벨)가 나와 공격합니다. 추출한 뒤 트롤에게서 떨어져 풍뎅이를 하나씩 처치하십시오.",
	-- ["Ride north-west to the Sandfury troll camp at {area:979}. Use the {item:8584} at the edge of its pool; the trolls stand close, so pull the nearest first."] = "북서쪽 {area:979}의 성난모래부족 트롤 야영지로 가십시오. 웅덩이 가장자리에서 {item:8584}을(를) 사용하십시오. 트롤들이 가까이 있으니 가장 가까운 것부터 끌어내십시오.",
	-- ["Ride south into {quest:3362}. The Dew Collectors drop the glands; only some are full, so keep the Laden one. Gnarled Thistleshrubs and Rootshapers share the valley. The Thistleshrubs are 48-50, above you: pull one at a time.\nCareful: The other thistleshrub mobs in the area are level 49-50 and wander a lot, so you can easily pull extra mobs."] = "남쪽 {quest:3362}(으)로 가십시오. 이슬먹는 덤불나무괴물이 이슬샘을 떨어뜨리는데 일부만 가득 차 있으니 가득 찬 이슬샘을 챙기십시오. 옹이진 덤불나무괴물과 억센뿌리 덤불나무괴물도 골짜기에 있습니다. 덤불나무괴물은 48-50레벨로 당신보다 높으니 하나씩 끌어내십시오.\n주의: 이 지역의 다른 덤불나무괴물은 49-50레벨이며 많이 돌아다니므로 몹을 더 끌어오기 쉽습니다.",
	-- ["Ride south past the {area:1938} to the {area:981}, the Hazzali tunnels; Scrimshank's gear lies deep inside.\nCareful: One bug guards the gear. Many bugs patrol the tunnels, some of them level 50, so fights often pull extra adds."] = "남쪽으로 {area:1938}을(를) 지나 하잘리 굴인 {area:981}으로 가십시오. 슈섕크의 측량 장비는 깊숙한 곳에 있습니다.\n주의: 벌레 하나가 장비를 지킵니다. 많은 벌레가 굴을 순찰하며 일부는 50레벨이라, 싸우면 몹이 추가로 끌려오는 경우가 많습니다.",
	-- ["Ride south to the dig camp at the {area:1938}. {npc:7771} hands you a detector helm: wear it to see the {quest:3161} mounds, which lie thick in the sand around the camp and south-west toward the ogres."] = "남쪽 {area:1938}의 발굴 야영지로 가십시오. {npc:7771}이(가) 탐지 투구를 줍니다: 착용하면 {quest:3161} 흙더미가 보이며, 야영지 주변과 남서쪽 오우거 쪽 모래에 많이 있습니다.",
	-- ["Ride south-east off the {area:439} into {area:440}. {area:976} is just inside the border."] = "{area:439}에서 남동쪽 {area:440}(으)로 가십시오. {area:976}은(는) 경계 바로 안쪽에 있습니다.",
	-- ["Ride south-east to {area:985}. {npc:7847} stands in the middle of the southern Wastewander camp: clear around him first."] = "남동쪽 {area:985}(으)로 가십시오. {npc:7847}은(는) 남쪽 사막유랑단 야영지 한가운데에 서 있습니다: 주변부터 정리하십시오.",
	-- ["Ride south-west to the ogre compound and keep to its south end; the compound's quest waits for the Un'Goro guide.\nWhy the grind to 47: {npc:5955} waits at the edge of the {quest:3362} (mobs of 48-50). Grind it on the Dunemaul Ogres (45-46) at the compound's south end, the safer camp, not on the Brutes and Enforcers (46-48) inside."] = "남서쪽 오우거 주둔지로 가서 남쪽 끝에 머무르십시오. 주둔지 퀘스트는 운고로 가이드에서 합니다.\n47레벨까지 사냥하는 이유: {npc:5955}은(는) {quest:3362}(48-50레벨 몹) 가장자리에 있습니다. 안쪽의 투사와 집행자(46-48레벨) 말고, 더 안전한 주둔지 남쪽 끝의 모래망치 오우거(45-46레벨)를 사냥하십시오.",
	-- ["Ride south-west to the ogre compound. Brutes and Enforcers (46-48) fill it; {npc:12046} (49) stands in the middle with guards around him: clear them first.\nWhy the grind to 47: the {quest:3362} comes next, with mobs of 48-50 and quests of level 50. Grind it on the Dunemaul Ogres (45-46) at the compound's south end, the safer camp, not on the Brutes."] = "남서쪽 모래망치 주둔지로 가십시오. 모래망치일족 투사와 모래망치일족 집행자(46-48)가 가득하고, {npc:12046}(49)은(는) 경비병에 둘러싸여 한가운데에 서 있습니다: 경비병부터 처치하십시오.\n47레벨까지 사냥하는 이유: 다음은 48-50레벨 몹과 50레벨 퀘스트가 있는 {quest:3362}입니다. 투사가 아니라, 더 안전한 주둔지 남쪽 끝의 모래망치일족 오우거(45-46)를 사냥하십시오.",
	-- ["Rizzle's plans"] = "아무도 지키지 않는 리즐의 설계도",
	-- ["Step through the portal into {zone:1457}. The Temple of the Moon is in the south of the city."] = "차원문을 지나 {zone:1457}(으)로 가십시오. 달의 신전은 도시 남쪽에 있습니다.",
	-- ["Take the boat from {area:442}'s dock to {area:702}; {npc:3838}, the hippogryph master, stands on the rise just east of the landing: learn the flight path on the way up to the village."] = "{area:442} 부두에서 배를 타고 {area:702}(으)로 가십시오. 히포그리프 조련사 {npc:3838}은(는) 선착장 바로 동쪽 언덕에 서 있습니다. 마을로 올라가는 길에 비행 경로를 익히십시오.",
	-- ["Temple of the Moon"] = "달의 신전",
	-- ["The Wanted poster by {npc:7882}"] = "{npc:7882} 옆의 현상수배 포스터",
	-- ["The little turtle {npc:5955} hides at the north end of the valley. Lead him home to his wife {npc:6015}, by the water just east of {area:977}: he walks slowly and the desert's beasts go for him, so keep him alive."] = "작은 거북 {npc:5955}은(는) 골짜기 북쪽 끝에 숨어 있습니다. {area:977} 바로 동쪽 물가에 있는 아내 {npc:6015}에게 데려다주십시오: 느리게 걷고 사막의 야수들이 노리니 살려 두십시오.",
	-- ["The little turtle {npc:5955} hides at the north end of the {quest:3362}: take him from the edge and leave the Thistleshrubs (48-50) alone. Lead him home to his wife {npc:6015}, by the water just east of {area:977}: he walks slowly and the desert's beasts go for him, so keep him alive."] = "작은 거북 {npc:5955}은(는) {quest:3362} 북쪽 끝에 숨어 있습니다. 가장자리에서 데려가고 덤불나무(48-50레벨)는 건드리지 마십시오. {area:977} 바로 동쪽 물가에 있는 아내 {npc:6015}에게 데려다주십시오: 느리게 걷고 사막의 야수들이 노리니 살려 두십시오.",
	-- ["The little turtle {npc:5955} wanders the west edge of the {quest:3362}, most often where the arrow leads: take him from the edge and leave the Thistleshrubs (48-50) alone. Lead him home to his wife {npc:6015}, by the water just east of {area:977}: he walks slowly and the desert's beasts go for him, so keep him alive."] = "작은 거북 {npc:5955}은(는) {quest:3362} 서쪽 가장자리를 배회하며 대체로 화살표가 가리키는 곳에 있습니다. 가장자리에서 데려가고 가시덤불(48-50레벨)은 건드리지 마세요. {area:977} 바로 동쪽 물가의 아내 {npc:6015}에게 데려다주세요. 천천히 걷고 사막 짐승들이 노리니 살려 두세요.",
	-- ["The {area:2240} lies on the {area:439} in south-east {zone:1441}: {npc:4454} is in the gnomes' camp beside the track, Zamek by the goblin camp."] = "{area:2240}은(는) {zone:1441} 남동쪽의 {area:439}에 있습니다. {npc:4454}은(는) 경주로 옆 노움 야영지에, 자멕은 고블린 야영지 옆에 있습니다.",
	-- ["Underwater"] = "물속",
	-- ["Wastewander bandits"] = "사막유랑단 약탈자",
	-- ["While {npc:4709} keeps Rizzle talking, his plans lie unguarded in the gnome camp across the track."] = "{npc:4709}이(가) 리즐 브라스볼츠와 이야기하는 동안, 경주로 건너편 노움 야영지의 설계도는 무방비 상태입니다.",
	-- ["for {zone:1457}, next"] = "다음에 {zone:1457}(으)로",
	-- ["for {zone:1457}: the route takes you there at 47"] = "{zone:1457}용: 경로상 47레벨에 그곳에 갑니다",
	-- ["grind on {npc:5471}, at the compound's south end"] = "주둔지 남쪽 끝에서 {npc:5471} 사냥",
	-- ["the book on her table"] = "그녀의 탁자 위에 있는 책",
	-- ["the soil comes from {zone:1449}, later"] = "흙은 나중에 {zone:1449}에서 얻습니다",
	-- ["{area:702} flight master"] = "{area:702} 비행 조련사",
	-- ["{npc:11758}, on the east side of town"] = "{npc:11758}, 마을 동쪽",
	-- ["{npc:3516}, at the top of the tree"] = "{npc:3516}, 나무 꼭대기",
	-- ["{npc:5636}, beside the flight master"] = "{npc:5636}, 비행 조련사 옆",
	-- ["{npc:5636}: {quest:86620}, the eggs in the hills just east of {area:348}"] = "{npc:5636}: {quest:86620}, {area:348} 바로 동쪽 언덕의 알",
	-- ["{npc:7564}: keep it for the same landing"] = "{npc:7564}: 같은 도착 때까지 보관하십시오",
	-- ["{npc:7583}'s next ingredient grows in the {zone:1425}, and the route never brings it back: skip it."] = "{npc:7583}의 다음 재료는 {zone:1425}에서 자라고, 경로상 다시 가져오지 않습니다: 건너뛰십시오.",
	-- ["{npc:7740}, beside her"] = "{npc:7740}, 그녀의 옆",
	-- ["{npc:7881}'s next delivery goes back to {area:35}: skip it."] = "{npc:7881}의 다음 배달은 {area:35}(으)로 돌아갑니다: 건너뛰십시오.",
	-- ["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907}은(는) {npc:7916} 위층에 서 있습니다. 건물 안에서 올라가십시오. 화살표는 층을 구분하지 못합니다.",
	-- ["{npc:7907}'s next errand goes to {zone:1446}: skip it."] = "{npc:7907}의 다음 심부름은 {zone:1446}(으)로 이어집니다. 건너뛰십시오.",
	-- ["{npc:7916}: the feathers lie in the {zone:1425}, next"] = "{npc:7916}: 깃털은 다음 {zone:1425}에 있습니다",
	-- ["{zone:1457} first, while you are on this side of the sea: Troyas' answer, {npc:7763}'s crate, Tyrande and the soil errand, then the boat from {area:442} to {area:150} and the gryphon to {area:348}."] = "바다 이쪽에 있는 동안 {zone:1457}부터 들르십시오: 트로야스의 답신, {npc:7763}의 상자, 티란데와 흙 심부름. 그런 다음 {area:442}에서 배를 타고 {area:150}(으)로 가서 그리폰을 타고 {area:348}(으)로 가십시오.",
}
