-- Korean (koKR): the guide forever/alliance/30-40/04-stranglethorn-vale (forever/alliance/30-40/04-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Sealed Crate
	-- {object:1561} Sealed Crate · {npc:294} Marshal Haggard · {area:88} Eastvale Logging Camp
	["The {object:1561} stands in the Canal District (where you finished the previous Legend of Stalvan clue): take the trail east to {npc:294} at {area:88}."] = "",

	-- Step 2: Eastvale Logging Camp
	-- {zone:1453} Stormwind · {area:88} Eastvale Logging Camp · {npc:294} Marshal Haggard
	["Follow the road east out of {zone:1453} to {area:88}: {npc:294} stands south of the camp, and his chest sits right beside him."] = "",
	-- {item:921} A Faded Journal Page · {object:1562} Marshal Haggard's Chest
	["{item:921}, from {object:1562}"] = "",
	-- {npc:273} Tavernkeep Smitts · {area:42} Darkshire
	["For {npc:273} in {area:42}"] = "",

	-- Step 3: Fly to Darkshire from Lakeshire
	-- {area:42} Darkshire · {area:69} Lakeshire
	["Fly to {area:42} from {area:69}"] = "",
	-- {zone:1433} Redridge Mountains · {area:69} Lakeshire · {area:42} Darkshire
	["Follow the road east into {zone:1433} to {area:69} and fly south-west to {area:42}."] = "",
	-- {area:69} Lakeshire
	["{area:69} flight master"] = "{area:69} 비행 조련사",

	-- Step 4: Fly to Darkshire
	-- {area:42} Darkshire
	-- was: ["Fly to {area:42}"] = "{area:42}(으)로 날아가세요"
	["Fly to {area:42}"] = "{area:42}(으)로 날아가세요",
	-- {zone:1453} Stormwind · {area:42} Darkshire · {zone:1434} Stranglethorn Vale
	["From {zone:1453}, fly to {area:42} and head south into {zone:1434}."] = "",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} 비행 조련사",

	-- Step 5: Darkshire: The Legend of Stalvan
	-- {npc:273} Tavernkeep Smitts · {npc:264} Commander Althea Ebonlocke · {npc:267} Clerk Daltry
	["{npc:273} waits in the Scarlet Raven Tavern, {npc:264} outside the town hall, and {npc:267} inside it."] = "",
	-- {npc:315} Stalvan Mistmantle · {area:1098} Manor Mistmantle · {area:42} Darkshire
	["{npc:315} waits in {area:1098}, just north of {area:42}"] = "",

	-- Step 6: Manor Mistmantle
	-- {area:42} Darkshire · {npc:315} Stalvan Mistmantle
	["Just north of {area:42}, {npc:315} (32) paces outside the manor on the hill. Approach from the south road and pull him out to you, away from the high-level prowlers north of the manor."] = "",
	-- {item:3629} Mistmantle Family Ring · {npc:315} Stalvan Mistmantle
	["{item:3629}, from {npc:315}"] = "",

	-- Step 7: Madame Eva
	-- {area:42} Darkshire · {npc:265} Madame Eva · {zone:1434} Stranglethorn Vale
	["Back south into {area:42} to hand the ring to {npc:265}, then follow the road south into {zone:1434}."] = "",

	-- Step 8: Stranglethorn Vale
	-- {zone:1434} Stranglethorn Vale
	["Into {zone:1434}"] = "{zone:1434}(으)로",

	-- Step 9: Rebel Camp
	-- {zone:1431} Duskwood · {area:99} Rebel Camp · {area:101} Kurzen's Compound · {npc:738} Private Thorsen · {quest:215} Jungle Secrets · {quest:200} Bookie Herod
	-- plural, as words: Kurzen's Agents = {npc:775} Kurzen's Agent
	-- was: ["Take the road north; the camp sits in the hills to the west.\n{npc:738} offers {quest:215} only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes {quest:200}, which follows from it, as well."] = "길을 따라 북쪽으로 가세요. 야영지는 서쪽 언덕에 있습니다.\n{npc:738}은(는) 야영지 밖에 나와 있을 때만 {quest:215}을(를) 줍니다. 그는 30분쯤마다 오솔길을 따라 큰길까지 내려오는데, 그곳에서 쿠르젠의 요원 두 명이 그를 기습합니다. 그를 도와 요원들을 처치하고, 그가 다시 올라가기 전에 바로 퀘스트를 받으세요. 그가 없나요? 그냥 두세요. 가이드는 그 퀘스트에서 이어지는 {quest:200}도 건너뜁니다."
	["Take the road south from {zone:1431}; the {area:99} sits in the hills just west of the road. Take the quests here first, then work Nesingwary's early hunts just south before clearing {area:101}.\n{npc:738} offers {quest:215} only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes {quest:200}, which follows from it, as well."] = "",
	-- {npc:738} Private Thorsen
	["{npc:738}, at the foot of the path"] = "오솔길 아래쪽 끝의 {npc:738}",
	-- {npc:469} Lieutenant Doren
	["{npc:469}, in the hut"] = "{npc:469}, 오두막 안",
	-- {npc:469} Lieutenant Doren · {quest:200} Bookie Herod · {area:101} Kurzen's Compound
	["{npc:469}: {quest:200}'s records lie at the edge of {area:101}"] = "",
	-- {npc:770} Corporal Kaleb · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:770}: for {npc:773} in {area:35}, on the way south"] = "",

	-- Step 10: Nesingwary's Expedition
	["South along the road; the hunters' tents stand just west of it."] = "",

	-- Step 11: Young tigers and panthers
	["Young tigers and panthers"] = "새끼 호랑이와 새끼 퓨마",
	["Both roam the grass around the camp and along the road north."] = "둘 다 야영지 주변 풀밭과 북쪽 길을 따라 돌아다닙니다.",

	-- Step 15: Stranglethorn Tigers
	-- plural, as words: Stranglethorn Tigers = {npc:682} Stranglethorn Tiger
	["Stranglethorn Tigers"] = "{npc:682}",
	["The adult tigers prowl the hills on both sides of the camp: west of it, and east of it toward the lake. The arrow takes the eastern group."] = "다 자란 호랑이들이 야영지 양쪽 언덕을 돌아다닙니다: 서쪽, 그리고 호수 쪽 동쪽. 화살표는 동쪽 무리로 안내합니다.",

	-- Step 16: Ajeck Rouack
	-- {area:35} Booty Bay
	["The elder tigers come on the loop north from {area:35}"] = "",

	-- Step 17: Panthers and looted crate
	["Panthers and looted crate"] = "",
	["Panthers run in the clearings west of the camp toward the coast; the looted crate lies at the edge of the trees there."] = "",
	-- {item:4614} Pendant of Myzrael
	-- was: ["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: four levels over you, leave him unless you are grouped"] = "야영지 서쪽 해안의 글루글(37, 희귀)이 {item:4614}을(를) 떨어뜨립니다. 당신보다 4레벨 높으니 파티가 아니면 건너뛰세요"
	["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: leave him unless you are grouped"] = "",
	-- {object:661516} Thoroughly Scavenged Supplies (no name in this language: may be words)
	["{object:661516}, a looted crate west of Nesingwary's camp: for the second Stranglethorn loop"] = "",

	-- Step 18: Sir S. J. Erlgadin
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["keep it: the Shadowmaw Panthers (37-38) wait for the 40-50 Stranglethorn guide"] = "보관하세요: 그림자퓨마(37-38)는 40-50 가시덤불 골짜기 가이드에서 잡습니다",

	-- Step 19: Booty Bay
	-- {area:35} Booty Bay · {zone:1443} Desolace
	["Follow the main road south the length of the jungle to {area:35}. Bind your hearthstone at the inn: it is your way back here from the north of the jungle at the end of this loop, and again at the end of the second loop, after {zone:1443}."] = "",
	-- {npc:2495} Drizzlik
	["{npc:2495}, by the bank; inside"] = "{npc:2495}, 은행, 안",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, 내부",
	-- {npc:6807} Innkeeper Skindle · {object:56910} The Salty Sailor Tavern
	["{npc:6807}, {object:56910}; upstairs"] = "",
	-- {npc:2832} Nixxrax Fillamug · {object:56910} The Salty Sailor Tavern
	["{npc:2832}, in the {object:56910}; upstairs"] = "{npc:2832}, {object:56910}, 위층",
	-- {npc:773} Krazek · {npc:770} Corporal Kaleb
	["{npc:773}, upstairs: from {npc:770}"] = "",
	-- {npc:773} Krazek · {npc:738} Private Thorsen · {area:99} Rebel Camp
	["{npc:773}: for {npc:738} at the {area:99}, at the end of this loop"] = "",
	-- {npc:773} Krazek
	["{npc:773}: Nesingwary's camp, on the way back north"] = "",
	-- {npc:737} Kebok
	["{npc:737}, in the tavern: for the second Stranglethorn loop"] = "",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, upstairs in the tavern"] = "{npc:2496}, 선술집 위층",
	-- {npc:250660} The Baron · {area:37} Lake Nazferiti
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["{npc:250660}'s next errand sends you into the Venture Co. house at {area:37}, among Venture Co. Agents (39): leave it."] = "",

	-- Step 20: Stranglethorn Vale: kill these as you meet them
	-- {zone:1434} Stranglethorn Vale
	["{zone:1434}: kill these as you meet them"] = "",
	-- {area:35} Booty Bay
	["Head north out of {area:35} into the hills south-west of Nesingwary's camp for the elder tigers and raptors.\nCareful: Troll camps are close to the tiger area, and trolls can join a fight if you pull carelessly.\nCareful: The raptor nest has young raptors that join the fight when you attack the adults."] = "",

	-- Step 21: River crocolisks
	["River crocolisks"] = "민물악어",
	-- plural, as words: River Crocolisks = {npc:1150} River Crocolisk
	["River Crocolisks (30-31) swim the river right beside Nesingwary's camp."] = "",

	-- Step 22: Nesingwary's Expedition
	-- {npc:773} Krazek · {quest:201} Investigate the Camp · {npc:716} Barnil Stonepot · {item:2755} Green Hills of Stranglethorn
	["{npc:773}'s {quest:201} only asks you to look around the hunters' tents. {npc:716} collects the {item:2755}: turn pages into chapters as you go."] = "",
	-- {quest:201} Investigate the Camp
	["{quest:201}: just look around the hunters' camp"] = "{quest:201}: 사냥꾼 야영지를 둘러보기만 하세요",
	-- {npc:729} Sin'Dall
	["Keep it for another visit: {npc:729} (37) prowls the Lashtail hill."] = "",
	-- {npc:729} Sin'Dall
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["keep it: the Lashtail Raptors come on the second loop (04b), around {npc:729}'s hill"] = "보관하세요: 채찍꼬리랩터는 두 번째 순회(04b)에서 {npc:729}의 언덕 주변에서 잡습니다",

	-- Step 23: Kurzen's Compound: kill these as you meet them
	-- {area:101} Kurzen's Compound
	["{area:101}: kill these as you meet them"] = "{area:101}: 만나는 대로 처치하세요",
	-- {area:101} Kurzen's Compound · {quest:200} Bookie Herod
	-- plural, as words: Kurzen Elites = {npc:939} Kurzen Elite
	-- was: ["The Kurzen rebels hold the camp east of the {area:99}; work its outer edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "쿠르젠 반란군이 {area:99} 동쪽 야영지를 차지하고 있습니다. 쿠르젠 밀림전사와 쿠르젠 약사가 서 있는 바깥쪽부터 처리하고, 천막 옆 보급품 상자를 뒤지세요. {quest:200}의 장부는 주둔지 서쪽 오두막에 있습니다. 주의: 쿠르젠 정예병과 쿠르젠 주술사(36)가 동굴 옆 주둔지 동쪽 절반을 차지하고 있으니 서쪽에 머무르세요."
	["North-east to {area:101}: work its outer west edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "",
	-- {object:287} Bookie Herod's Records
	["{object:287}, in the hut"] = "",
	["The strongbox is deeper in, by the cave: on the second loop (04b)"] = "",
	-- {item:2633} Jungle Remedy
	["{item:2633}, from Kurzen Medicine Men on the west edge"] = "",
	-- {item:2634} Venom Fern Extract · {object:263} Kurzen Supplies
	["{item:2634}, from a {object:263} crate"] = "{item:2634}, {object:263} 상자에서",

	-- Step 24: Rebel Camp
	-- {npc:738} Private Thorsen · {area:99} Rebel Camp
	["{npc:738} spends most of his time at the top of the {area:99}'s path, by the huts, and now and then walks down it to the road and back (about eight minutes). If he isn't at the arrow, look along that path."] = "",
	-- {npc:738} Private Thorsen
	["{npc:738}: at the top of the path by the huts, or on his walk down it"] = "",

	-- Step 25: The Savage Coast
	-- {area:99} Rebel Camp · {area:301} The Savage Coast · {area:310} Crystalvein Mine
	-- plural, as words: Crystal Spine Basilisks = {npc:689} Crystal Spine Basilisk · Lesser Water Elementals = {npc:691} Lesser Water Elemental
	["Follow the northern jungle south-west from {area:99} to the {area:301}: the Crystal Spine Basilisks around the {area:310} drop the shards, and the haunted island lies just off the coast south-west of the mine (just reach its edge). Careful: its Lesser Water Elementals are 36-37: don't stay."] = "",
	["The haunted island"] = "유령의 섬",

	-- Step 26: Booty Bay
	-- {area:35} Booty Bay
	["Hearth back to {area:35}."] = "",
	-- {npc:2495} Drizzlik
	["{npc:2495}, inside"] = "{npc:2495}, 내부",
	-- {npc:2495} Drizzlik
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["{npc:2495}: the Snapjaw Crocolisks, on the second loop"] = "",
	-- {npc:773} Krazek
	["{npc:773}, upstairs"] = "{npc:773}, 위층",
	-- {npc:737} Kebok
	["{npc:737}'s Bloodscalp ears wait for the second Stranglethorn loop: keep the quest."] = "{npc:737}의 붉은머리부족 귀는 두 번째 가시덤불 골짜기 순회 때 모읍니다. 퀘스트는 보관하세요.",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}: the water elementals rise around the haunted island, on the second loop"] = "",

	-- Step 27: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "{zone:1453}로 비행",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} 비행 조련사",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back south past Nesingwary: Panthers and Stranglethorn Raptors run in the clearings west of the camp toward the coast; the elder tigers hold the hills south-west."] = "네싱워리를 지나 남쪽으로 돌아가세요. 퓨마와 {npc:685}은(는) 야영지 서쪽에서 해안 쪽 빈터를 뛰어다니고, 덩치큰 가시덤불 호랑이는 남서쪽 언덕을 차지하고 있습니다.",
	-- ["Bloodscalp trolls"] = "붉은머리부족 트롤",
	-- ["Boat to {area:35}"] = "배를 타고 {area:35}(으)로",
	-- ["Class training"] = "직업 수련",
	-- ["Down to {area:35}"] = "{area:35}(으)로 내려가기",
	-- ["East of Zul'Kunda"] = "줄쿤다 동쪽",
	-- ["Fly from {area:150} to {area:1537} and train."] = "{area:150}에서 {area:1537}(으)로 날아가 기술을 배우세요.",
	-- ["Fly to {area:415}"] = "{area:415}(으)로 날아가기",
	-- ["Fly to {area:42}"] = "{area:42}(으)로 날아가세요",
	-- ["Fly to {area:42}: {npc:1573} in {area:1537}'s {object:32372}, or {npc:352} in {zone:1453}'s {object:2096}."] = "{area:42}(으)로 날아가세요: {area:1537} {object:32372}의 {npc:1573}, 또는 {zone:1453} {object:2096}의 {npc:352}.",
	-- ["Fly to {area:467}"] = "{area:467}(으)로 날아가기",
	-- ["Follow the main road south the length of the jungle, past the {object:3202} turn-off, to {area:35} on the southern cape."] = "큰길을 따라 밀림을 끝까지 남쪽으로 가서 {object:3202} 갈림길을 지나 남쪽 곶의 {area:35}에 도착하세요.",
	-- ["Follow the main road south the length of the jungle, past the {object:3202} turn-off, to {area:35} on the southern cape. Bind your hearthstone at the inn: it is your way back here from Nesingwary's camp at the end of the jungle loop."] = "큰길을 따라 밀림을 끝까지 남쪽으로 가서 {object:3202} 갈림길을 지나 남쪽 곶의 {area:35}에 도착하세요. 여관에서 귀환석을 귀속하세요. 밀림 순회를 마친 뒤 네싱워리 야영지에서 이곳으로 돌아오는 수단입니다.",
	-- ["Follow the west coast north; the haunted island lies off the shore west of Nesingwary's camp. Just reach it."] = "서쪽 해안을 따라 북쪽으로 가세요. 유령의 섬은 네싱워리 야영지 서쪽 앞바다에 있습니다. 도착만 하면 됩니다.",
	-- ["For Archmage Ansirem in {zone:1416}"] = "{zone:1416}의 대마법사 앤자이럼 룬위버에게",
	-- ["From {area:108} the way leads south out of {zone:1436} into Stranglethorn's north-west, to the {area:310} near the coast; the Crystal Spine Basilisks around it drop the shards.\nThe haunted island lies just off the coast south-west of the mine: just reach its edge. Careful: its Lesser Water Elementals are 36-37: don't stay. The Bloodscalp ruins of Zul'Kunda to the north wait for the second Stranglethorn loop."] = "{area:108}에서 길을 따라 남쪽으로 {zone:1436}을(를) 벗어나 가시덤불 골짜기 북서쪽, 해안 근처의 {area:310}(으)로 가세요. 주변의 수정가시 바실리스크가 파편을 떨어뜨립니다.\n유령 섬은 광산 남서쪽 해안 바로 앞에 있습니다. 섬 가장자리에만 닿으면 됩니다. 주의: 섬의 하급 물의 정령은 36-37레벨이니 머무르지 마세요. 북쪽의 붉은머리부족 폐허 줄쿤다는 두 번째 가시덤불 골짜기 순회 때 갑니다.",
	-- ["From {area:415} head north-west into the hills: the {quest:1738} is a glowing tree north of the road to {area:413}. If you took {quest:65602}, the {item:190309} lies in a house among the trees north of {area:413} (26.6,22.0): light the {item:190307} from the table outside at a campfire and throw it onto the archaeologist's cart outside the house, which draws the figure in the house away so you can take the figurine upstairs. Then take the road west to Stonetalon."] = "{area:415}에서 북서쪽 언덕으로 가십시오: {quest:1738}은(는) {area:413}(으)로 가는 길 북쪽의 빛나는 나무입니다. {quest:65602}을(를) 받았다면 {item:190309}은(는) {area:413} 북쪽 숲속 집에 있습니다(26.6,22.0): 바깥 탁자의 {item:190307}을(를) 모닥불에 붙여 집 밖 고고학자의 수레에 던지면 집 안의 형체가 끌려 나가 위층의 조각상을 가져갈 수 있습니다. 그런 다음 서쪽 길로 돌발톱 산맥으로 가십시오.",
	-- ["From {zone:1431} take the road south into Stranglethorn; the hunters' tents stand just west of the road past the {area:99} turn-off."] = "{zone:1431}에서 길을 따라 남쪽으로 가시덤불 골짜기에 들어가세요. 사냥꾼들의 천막은 {area:99} 갈림길을 지나 길 바로 서쪽에 있습니다.",
	-- ["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: four levels over you, leave him unless you are grouped"] = "야영지 서쪽 해안의 글루글(37, 희귀)이 {item:4614}을(를) 떨어뜨립니다. 당신보다 4레벨 높으니 파티가 아니면 건너뛰세요",
	-- ["Gluggle, a rare murloc on the coast west of camp, drops the {item:4614}: take it if you meet him"] = "야영지 서쪽 해안의 희귀 멀록 글루글이 {item:4614}을(를) 떨어뜨립니다. 만나면 챙기세요",
	-- ["Headshrinkers stand deeper in the compound; the Commandos lurk stealthed around it and in the cave. Pick up Green Hills pages as they drop."] = "쿠르젠 심리학자는 주둔지 더 안쪽에 서 있고, 쿠르젠 특전사는 은신한 채 주변과 동굴 안에 숨어 있습니다. 푸른 언덕 책장이 떨어지면 챙기세요.",
	-- ["Herod's records lie in a hut on the compound's west side; his strongbox sits farther east, by the cave mouth."] = "헤로드의 장부는 주둔지 서쪽 오두막에 있고, 그의 금고는 더 동쪽 동굴 입구 옆에 있습니다.",
	-- ["Loop through the troll ruins of the north and centre: each holds one stone tablet of the troll legends. Shadowmaw Panthers prowl stealthed in the jungle around them; the Venture Co. camp on {area:37} carries the Tumbled Crystals."] = "북쪽과 중앙의 트롤 폐허를 한 바퀴 도세요. 폐허마다 트롤 전설이 새겨진 석판이 하나씩 있습니다. {npc:684}은(는) 그 주변 밀림에서 은신한 채 어슬렁거리고, {area:37}의 투자개발회사 야영지가 {item:4106}을(를) 가지고 있습니다.",
	-- ["North to {area:100}"] = "북쪽 {area:100}(으)로",
	-- ["Panthers, raptors and elder tigers"] = "퓨마, 랩터, 덩치큰 호랑이",
	-- ["River Crocolisks swim the river by the {area:99}."] = "{npc:1150}은(는) {area:99} 옆 강에서 헤엄칩니다.",
	-- ["Skullsplitter trolls"] = "백골가루부족 트롤",
	-- ["Snapjaw Crocolisks"] = "{npc:1152}",
	-- ["Snapjaw Crocolisks bask on the shore and islands along the coast north of {area:35}."] = "{npc:1152}은(는) {area:35} 북쪽 해안을 따라 물가와 섬에서 햇볕을 쬡니다.",
	-- ["Take the road north; the camp sits in the hills to the west.\n{npc:738} offers {quest:215} only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes {quest:200}, which follows from it, as well."] = "길을 따라 북쪽으로 가세요. 야영지는 서쪽 언덕에 있습니다.\n{npc:738}은(는) 야영지 밖에 나와 있을 때만 {quest:215}을(를) 줍니다. 그는 30분쯤마다 오솔길을 따라 큰길까지 내려오는데, 그곳에서 쿠르젠의 요원 두 명이 그를 기습합니다. 그를 도와 요원들을 처치하고, 그가 다시 올라가기 전에 바로 퀘스트를 받으세요. 그가 없나요? 그냥 두세요. 가이드는 그 퀘스트에서 이어지는 {quest:200}도 건너뜁니다.",
	-- ["Take the road north; {npc:738} patrols it, the camp sits in the hills to the west."] = "길을 따라 북쪽으로 가세요. {npc:738}은(는) 길을 순찰하고, 야영지는 서쪽 언덕에 있습니다.",
	-- ["Take the road north; {npc:738} stands on it, the camp sits in the hills to the west."] = "길을 따라 북쪽으로 가세요. {npc:738}은(는) 길 위에 서 있고, 야영지는 서쪽 언덕에 있습니다.",
	-- ["The Bloodscalp trolls hold the ruins on the coast west of Nesingwary's camp."] = "붉은머리부족 트롤은 네싱워리 야영지 서쪽 해안의 폐허를 차지하고 있습니다.",
	-- ["The Kurzen rebels hold the camp east of the {area:99}; work its outer edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "쿠르젠 반란군이 {area:99} 동쪽 야영지를 차지하고 있습니다. 쿠르젠 밀림전사와 쿠르젠 약사가 서 있는 바깥쪽부터 처리하고, 천막 옆 보급품 상자를 뒤지세요. {quest:200}의 장부는 주둔지 서쪽 오두막에 있습니다. 주의: 쿠르젠 정예병과 쿠르젠 주술사(36)가 동굴 옆 주둔지 동쪽 절반을 차지하고 있으니 서쪽에 머무르세요.",
	-- ["The Skullsplitter trolls hold the ruins east of the road between Nesingwary and {object:3202}."] = "백골가루부족 트롤은 네싱워리와 {object:3202} 사이 길 동쪽의 폐허를 차지하고 있습니다.",
	-- ["The adult tigers prowl the hills just south and west of the camp."] = "다 자란 호랑이는 야영지 바로 남쪽과 서쪽 언덕을 어슬렁거립니다.",
	-- ["The elder tigers come later, on the way back from the {area:99}"] = "덩치큰 가시덤불 호랑이는 나중에 {area:99}에서 돌아오는 길에 잡습니다",
	-- ["The elder tigers next are 34-35: short of 33.2? Keep on the Kurzen Jungle Fighters and Medicine Men around the compound's outer edge until level 33.2. Or, with a group, run the {area:796} dungeon (Library) instead."] = "다음 덩치큰 가시덤불 호랑이는 34-35레벨입니다. 33.2레벨이 안 되나요? 33.2레벨이 될 때까지 주둔지 바깥쪽의 쿠르젠 밀림전사와 쿠르젠 약사를 계속 잡으세요. 아니면 파티와 함께 {area:796} 던전(도서관)을 도세요.",
	-- ["The jungle ruins"] = "밀림의 폐허",
	-- ["The ore drops from Drywhisker kobolds in {zone:1417}"] = "광석은 {zone:1417}의 마른수염 코볼트가 떨어뜨립니다",
	-- ["The road to {area:608}"] = "{area:608}(으)로 가는 길",
	-- ["Thorsen patrols the road north of camp, toward the {area:99}."] = "토르센은 야영지 북쪽, {area:99} 방향 길을 순찰합니다.",
	-- ["Walk back north; the {area:310} lies west of the road in the middle of the jungle. The Crystal Spine Basilisks there drop the shards."] = "북쪽으로 걸어 돌아가세요. {area:310}은(는) 밀림 한가운데, 길 서쪽에 있습니다. 그곳의 {npc:689}이(가) 파편을 떨어뜨립니다.",
	-- ["Warlocks fly to {area:415} for the {quest:1738}, on the way west."] = "흑마법사는 서쪽으로 가는 길에 {quest:1738}을(를) 위해 {area:415}(으)로 날아가세요.",
	-- ["You know the {area:467} flight: it lands closer to {zone:1443} than {area:415} does. From the peak, follow the road south through the mountains to the {area:465}."] = "{area:467} 비행 경로를 알고 있습니다. {area:415}보다 {zone:1443}에 더 가깝게 내립니다. 봉우리에서 길을 따라 산맥을 지나 남쪽의 {area:465}(으)로 가세요.",
	-- ["grind on {npc:937}"] = "{npc:937} 사냥",
	-- ["keep it: {npc:729} (37) comes in the 40-50 Stranglethorn guide, at about 41"] = "보관하세요: {npc:729}(37)은(는) 40-50 가시덤불 골짜기 가이드에서 41레벨쯤 잡습니다",
	-- ["{area:1537} has no druid trainer: take the {area:2257} from {object:171524} to {zone:1453} and train with {npc:5504}."] = "{area:1537}에는 드루이드 상급자가 없습니다. {object:171524}에서 {area:2257}을(를) 타고 {zone:1453}(으)로 가서 {npc:5504}에게 배우세요.",
	-- ["{area:442} flight master"] = "{area:442} 비행 조련사",
	-- ["{item:190309}, north of {area:413}"] = "{item:190309}, {area:413} 북쪽",
	-- ["{npc:2859}, on the top floor by the docks"] = "{npc:2859}, 부두 옆 꼭대기 층",
	-- ["{npc:715}, from {zone:1441}"] = "{zone:1441}에서 온 {npc:715}",
	-- ["{npc:716} collects the {item:2755}: the pages drop from almost every humanoid in the jungle. Turn the pages into chapters as you go."] = "{npc:716}이(가) {item:2755}을(를) 모읍니다. 책장은 밀림의 거의 모든 인간형 몹이 떨어뜨립니다. 모이는 대로 책장을 장(章)으로 묶으세요.",
	-- ["{npc:729} and the Lashtail raptors"] = "{npc:729}와(과) 채찍꼬리랩터",
	-- ["{npc:729}, the great tiger, lairs on the hilltop south-west of the camp; Lashtail Raptors run south of it, along the way to {area:35}."] = "거대한 호랑이 {npc:729}은(는) 야영지 남서쪽 언덕 꼭대기에 살고, {npc:686}은(는) 그 남쪽, {area:35}(으)로 가는 길을 따라 뛰어다닙니다.",
	-- ["{npc:737}, in the tavern"] = "{npc:737}, 선술집 안",
	-- ["{npc:770}: for {npc:773} in {area:35}, later in this guide"] = "{npc:770}: {area:35}의 {npc:773}에게, 이 가이드 후반",
	-- ["{npc:773}, in the tavern; upstairs"] = "{npc:773}, 선술집, 위층",
	-- ["{object:661516}, a looted crate west of Nesingwary's camp: the Stolen Shipments lie in the Bloodscalp ruins on the coast, for the second Stranglethorn loop"] = "{object:661516}, 네싱워리 야영지 서쪽의 털린 상자: 도난당한 화물은 해안의 붉은머리부족 폐허에 있으며, 두 번째 가시덤불 골짜기 순회 때 처리합니다",
	-- ["{quest:207}: four troll legends"] = "{quest:207}: 트롤 전설 4개",
}
