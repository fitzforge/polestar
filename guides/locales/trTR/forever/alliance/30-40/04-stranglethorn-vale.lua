-- Turkish (trTR): the guide forever/alliance/30-40/04-stranglethorn-vale (forever/alliance/30-40/04-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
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
	["{area:69} flight master"] = "{area:69} uçuş ustası",

	-- Step 4: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "{area:42}'a uç",
	-- {zone:1453} Stormwind · {area:42} Darkshire · {zone:1434} Stranglethorn Vale
	["From {zone:1453}, fly to {area:42} and head south into {zone:1434}."] = "",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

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
	["Into {zone:1434}"] = "{zone:1434} bölgesine gir",

	-- Step 9: Rebel Camp
	-- {zone:1431} Duskwood · {area:99} Rebel Camp · {area:101} Kurzen's Compound · {npc:738} Private Thorsen · {quest:215} Jungle Secrets · {quest:200} Bookie Herod
	-- plural, as words: Kurzen's Agents = {npc:775} Kurzen's Agent
	["Take the road south from {zone:1431}; the {area:99} sits in the hills just west of the road. Take the quests here first, then work Nesingwary's early hunts just south before clearing {area:101}.\n{npc:738} offers {quest:215} only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes {quest:200}, which follows from it, as well."] = "",
	-- {npc:738} Private Thorsen
	["{npc:738}, at the foot of the path"] = "{npc:738}, patikanın dibinde",
	-- {npc:469} Lieutenant Doren
	["{npc:469}, in the hut"] = "{npc:469}, kulübede",
	-- {npc:469} Lieutenant Doren · {quest:200} Bookie Herod · {area:101} Kurzen's Compound
	-- was: ["{npc:469}: {quest:200}'s records lie at the edge of {area:101}, next"] = "{npc:469}: {quest:200} kayıtları sırada, {area:101}'un kenarında"
	["{npc:469}: {quest:200}'s records lie at the edge of {area:101}"] = "",
	-- {npc:770} Corporal Kaleb · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:770}: for {npc:773} in {area:35}, on the way south"] = "",

	-- Step 10: Nesingwary's Expedition
	["South along the road; the hunters' tents stand just west of it."] = "",

	-- Step 11: Young tigers and panthers
	["Young tigers and panthers"] = "Genç kaplanlar ve panterler",
	["Both roam the grass around the camp and along the road north."] = "İkisi de kampın çevresindeki çimenlikte ve kuzeye giden yol boyunca dolaşır.",

	-- Step 15: Stranglethorn Tigers
	-- plural, as words: Stranglethorn Tigers = {npc:682} Stranglethorn Tiger
	["Stranglethorn Tigers"] = "Stranglethorn Tigers",
	["The adult tigers prowl the hills on both sides of the camp: west of it, and east of it toward the lake. The arrow takes the eastern group."] = "Yetişkin kaplanlar kampın iki yanındaki tepelerde dolaşır: batısında ve doğusunda, göle doğru. Ok doğudaki grubu gösteriyor.",

	-- Step 16: Ajeck Rouack
	-- {area:35} Booty Bay
	["The elder tigers come on the loop north from {area:35}"] = "",

	-- Step 17: Panthers and looted crate
	["Panthers and looted crate"] = "",
	["Panthers run in the clearings west of the camp toward the coast; the looted crate lies at the edge of the trees there."] = "",
	-- {item:4614} Pendant of Myzrael
	-- was: ["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: four levels over you, leave him unless you are grouped"] = "Kampın batısındaki kıyıda bulunan Gluggle (37, nadir) {item:4614} düşürür: senden dört seviye yüksek, grupta değilsen ona bulaşma"
	["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: leave him unless you are grouped"] = "",
	-- {object:661516} Thoroughly Scavenged Supplies
	["{object:661516}, a looted crate west of Nesingwary's camp: for the second Stranglethorn loop"] = "",

	-- Step 18: Sir S. J. Erlgadin
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["keep it: the Shadowmaw Panthers (37-38) wait for the 40-50 Stranglethorn guide"] = "elinde tut: Shadowmaw Panthers (37-38) 40-50 Stranglethorn rehberini bekliyor",

	-- Step 19: Booty Bay
	-- {area:35} Booty Bay · {zone:1443} Desolace
	["Follow the main road south the length of the jungle to {area:35}. Bind your hearthstone at the inn: it is your way back here from the north of the jungle at the end of this loop, and again at the end of the second loop, after {zone:1443}."] = "",
	-- {npc:2495} Drizzlik
	["{npc:2495}, by the bank; inside"] = "{npc:2495}, bankanın yanında; içeride",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, içeride",
	-- {npc:6807} Innkeeper Skindle · {object:56910} The Salty Sailor Tavern
	["{npc:6807}, {object:56910}; upstairs"] = "{npc:6807}, {object:56910}; üst katta",
	-- {npc:2832} Nixxrax Fillamug · {object:56910} The Salty Sailor Tavern
	["{npc:2832}, in the {object:56910}; upstairs"] = "{npc:2832}, {object:56910}'da; üst katta",
	-- {npc:773} Krazek · {npc:770} Corporal Kaleb
	["{npc:773}, upstairs: from {npc:770}"] = "",
	-- {npc:773} Krazek · {npc:738} Private Thorsen · {area:99} Rebel Camp
	["{npc:773}: for {npc:738} at the {area:99}, at the end of this loop"] = "",
	-- {npc:773} Krazek
	-- was: ["{npc:773}: Nesingwary's camp, on the way"] = "{npc:773}: Nesingwary'nin kampı, yol üstünde"
	["{npc:773}: Nesingwary's camp, on the way back north"] = "",
	-- {npc:737} Kebok
	["{npc:737}, in the tavern: for the second Stranglethorn loop"] = "",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, upstairs in the tavern"] = "{npc:2496}, hanın üst katında",
	-- {npc:250660} The Baron · {area:37} Lake Nazferiti
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["{npc:250660}'s next errand sends you into the Venture Co. house at {area:37}, among Venture Co. Agents (39): leave it."] = "{npc:250660}'ın bir sonraki işi seni {area:37}'deki Venture Co. evine, Venture Co. Agents'ın (39) arasına gönderiyor: bu görevi alma.",

	-- Step 20: Stranglethorn Vale: kill these as you meet them
	-- {zone:1434} Stranglethorn Vale
	["{zone:1434}: kill these as you meet them"] = "{zone:1434}: karşına çıktıkça bunları öldür",
	-- {area:35} Booty Bay
	["Head north out of {area:35} into the hills south-west of Nesingwary's camp for the elder tigers and raptors.\nCareful: Troll camps are close to the tiger area, and trolls can join a fight if you pull carelessly.\nCareful: The raptor nest has young raptors that join the fight when you attack the adults."] = "",

	-- Step 21: River crocolisks
	["River crocolisks"] = "Nehir crocolisk'leri",
	-- plural, as words: River Crocolisks = {npc:1150} River Crocolisk
	["River Crocolisks (30-31) swim the river right beside Nesingwary's camp."] = "",

	-- Step 22: Nesingwary's Expedition
	-- {npc:773} Krazek · {quest:201} Investigate the Camp · {npc:716} Barnil Stonepot · {item:2755} Green Hills of Stranglethorn
	["{npc:773}'s {quest:201} only asks you to look around the hunters' tents. {npc:716} collects the {item:2755}: turn pages into chapters as you go."] = "",
	-- {quest:201} Investigate the Camp
	["{quest:201}: just look around the hunters' camp"] = "{quest:201}: avcı kampının çevresine bakman yeterli",
	-- {npc:729} Sin'Dall
	["Keep it for another visit: {npc:729} (37) prowls the Lashtail hill."] = "Başka bir ziyaret için elinde tut: {npc:729} (37) Lashtail tepesinde dolaşıyor.",
	-- {npc:729} Sin'Dall
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["keep it: the Lashtail Raptors come on the second loop (04b), around {npc:729}'s hill"] = "elinde tut: Lashtail Raptors ikinci turda (04b), {npc:729}'ın tepesinin çevresinde",

	-- Step 23: Kurzen's Compound: kill these as you meet them
	-- {area:101} Kurzen's Compound
	["{area:101}: kill these as you meet them"] = "{area:101}: karşına çıktıkça bunları öldür",
	-- {area:101} Kurzen's Compound · {quest:200} Bookie Herod
	-- plural, as words: Kurzen Elites = {npc:939} Kurzen Elite
	-- was: ["The Kurzen rebels hold the camp east of the {area:99}; work its outer edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "Kurzen isyancıları {area:99}'in doğusundaki kampı tutuyor; dış kenarda duran Jungle Fighters ve Medicine Men'i kes ve çadırların yanındaki erzak sandıklarını yağmala. {quest:200} kayıtları yerleşkenin batı tarafındaki bir kulübede. Dikkat: Kurzen Elites ve Witch Doctors (36) yerleşkenin doğu yarısını, mağaranın yanını tutuyor: batı tarafında kal."
	["North-east to {area:101}: work its outer west edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "",
	-- {object:287} Bookie Herod's Records
	["{object:287}, in the hut"] = "{object:287}, kulübede",
	-- was: ["The strongbox is deeper in, by the cave: on the northern loop (04b)"] = "Kasa daha içeride, mağaranın yanında: kuzey turunda (04b)"
	["The strongbox is deeper in, by the cave: on the second loop (04b)"] = "",
	-- {item:2633} Jungle Remedy
	["{item:2633}, from Kurzen Medicine Men on the west edge"] = "",
	-- {item:2634} Venom Fern Extract · {object:263} Kurzen Supplies
	["{item:2634}, from a {object:263} crate"] = "{item:2634}, bir {object:263} sandığından",

	-- Step 24: Rebel Camp
	-- {npc:738} Private Thorsen · {area:99} Rebel Camp
	["{npc:738} spends most of his time at the top of the {area:99}'s path, by the huts, and now and then walks down it to the road and back (about eight minutes). If he isn't at the arrow, look along that path."] = "",
	-- {npc:738} Private Thorsen
	["{npc:738}: at the top of the path by the huts, or on his walk down it"] = "{npc:738}: patikanın tepesinde, kulübelerin yanında ya da patikadan aşağı yürürken",

	-- Step 25: The Savage Coast
	-- {area:99} Rebel Camp · {area:301} The Savage Coast · {area:310} Crystalvein Mine
	-- plural, as words: Crystal Spine Basilisks = {npc:689} Crystal Spine Basilisk · Lesser Water Elementals = {npc:691} Lesser Water Elemental
	["Follow the northern jungle south-west from {area:99} to the {area:301}: the Crystal Spine Basilisks around the {area:310} drop the shards, and the haunted island lies just off the coast south-west of the mine (just reach its edge). Careful: its Lesser Water Elementals are 36-37: don't stay."] = "",
	["The haunted island"] = "Perili ada",

	-- Step 26: Booty Bay
	-- {area:35} Booty Bay
	["Hearth back to {area:35}."] = "Hearthstone ile {area:35}'e dön.",
	-- {npc:2495} Drizzlik
	["{npc:2495}, inside"] = "{npc:2495}, içeride",
	-- {npc:2495} Drizzlik
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["{npc:2495}: the Snapjaw Crocolisks, on the second loop"] = "",
	-- {npc:773} Krazek
	["{npc:773}, upstairs"] = "{npc:773}, üst katta",
	-- {npc:737} Kebok
	["{npc:737}'s Bloodscalp ears wait for the second Stranglethorn loop: keep the quest."] = "{npc:737}'un Bloodscalp kulakları ikinci Stranglethorn turunu bekliyor: görevi elinde tut.",
	-- {npc:2496} Baron Revilgaz
	-- was: ["{npc:2496}: the water elementals rise around the haunted island, on the northern loop"] = "{npc:2496}: su elementalleri perili adanın çevresinde, kuzey turunda ortaya çıkar"
	["{npc:2496}: the water elementals rise around the haunted island, on the second loop"] = "",

	-- Step 27: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "{zone:1453}'e uç",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} uçuş ustası",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east to Nesingwary's camp on the way north to the {area:99}."] = "Kuzeye, {area:99}'e giderken doğuya, Nesingwary'nin kampına geri dön.",
	-- ["Back south past Nesingwary: Panthers and Stranglethorn Raptors run in the clearings west of the camp toward the coast; the elder tigers hold the hills south-west."] = "Nesingwary'yi geçerek güneye geri dön: Panthers ve Stranglethorn Raptors kampın batısında, kıyıya doğru uzanan açıklıklarda koşturur; yaşlı kaplanlar güneybatıdaki tepeleri tutuyor.",
	-- ["Boat to {area:35}"] = "{area:35}'e giden gemi",
	-- ["Careful: Troll camps are close to the tiger area, and trolls can join a fight if you pull carelessly.\nCareful: The raptor nest has young raptors that join the fight when you attack the adults."] = "Dikkat: Troll kampları kaplan bölgesine yakın; dikkatsizce çekersen troll'ler savaşa katılabilir.\nDikkat: Raptor yuvasında, yetişkinlere saldırdığında savaşa katılan genç raptor'lar var.",
	-- ["Class training"] = "Sınıf eğitimi",
	-- ["Fly to {area:415}"] = "{area:415}'a uç",
	-- ["Fly to {area:467}"] = "{area:467}'e uç",
	-- ["Follow the main road north the length of the jungle, past the {object:3202} turn-off, to the hunters' camp just west of the road."] = "Ana yolu izleyerek ormanı boydan boya kuzeye kat et; {object:3202} sapağını geçip yolun hemen batısındaki avcı kampına git.",
	-- ["From Nesingwary's camp head west to the {area:310} near the coast; the Crystal Spine Basilisks around it drop the shards.\nThe haunted island lies just off the coast south-west of the mine: just reach its edge. Careful: its Lesser Water Elementals are 36-37: don't stay. The Bloodscalp ruins of Zul'Kunda to the north wait for the second Stranglethorn loop."] = "Nesingwary'nin kampından batıya, kıyının yakınındaki {area:310}'a git; çevresindeki Crystal Spine Basilisks parçaları düşürür.\nPerili ada, madenin güneybatısında, kıyının hemen açığında: kenarına varman yeterli. Dikkat: Oradaki Lesser Water Elementals 36-37. seviyede: oyalanma. Kuzeydeki Zul'Kunda Bloodscalp harabeleri ikinci Stranglethorn turunu bekliyor.",
	-- ["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: four levels over you, leave him unless you are grouped"] = "Kampın batısındaki kıyıda bulunan Gluggle (37, nadir) {item:4614} düşürür: senden dört seviye yüksek, grupta değilsen ona bulaşma",
	-- ["Level 33.2"] = "Seviye 33.2",
	-- ["North to {area:100}"] = "Kuzeye, {area:100}'a",
	-- ["Panthers, raptors and elder tigers"] = "Panterler, raptor'lar ve yaşlı kaplanlar",
	-- ["River Crocolisks (30-31) swim the river right beside Nesingwary's camp and up toward the {area:99}."] = "River Crocolisks (30-31), Nesingwary'nin kampının hemen yanındaki nehirde ve yukarıya, {area:99}'e doğru yüzer.",
	-- ["Take the road north; the camp sits in the hills to the west.\n{npc:738} offers {quest:215} only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes {quest:200}, which follows from it, as well.\n{npc:738} spends most of his time at the top of the {area:99}'s path, by the huts, and now and then walks down it to the road and back (about eight minutes). If he isn't at the arrow, look along that path."] = "Yol boyunca kuzeye git; kamp batıdaki tepelerde.\n{npc:738} {quest:215} görevini yalnızca kampın dışındayken verir: yaklaşık yarım saatte bir patikadan yola iner, orada iki Kurzen's Agent ona pusu kurar. Onları öldürmesine yardım et ve o geri çıkmadan görevi hemen al. Orada değil mi? Bırak: rehber bu görevden sonra gelen {quest:200} görevini de atlar.\n{npc:738} zamanının çoğunu {area:99} patikasının tepesinde, kulübelerin yanında geçirir ve ara sıra patikadan yola inip geri döner (yaklaşık sekiz dakika). Okun gösterdiği yerde değilse o patika boyunca bak.",
	-- ["The Kurzen rebels hold the camp east of the {area:99}; work its outer edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "Kurzen isyancıları {area:99}'in doğusundaki kampı tutuyor; dış kenarda duran Jungle Fighters ve Medicine Men'i kes ve çadırların yanındaki erzak sandıklarını yağmala. {quest:200} kayıtları yerleşkenin batı tarafındaki bir kulübede. Dikkat: Kurzen Elites ve Witch Doctors (36) yerleşkenin doğu yarısını, mağaranın yanını tutuyor: batı tarafında kal.",
	-- ["The boat from {area:392}'s dock crosses to {area:35}, on Stranglethorn's southern cape."] = "{area:392} iskelesinden kalkan gemi, Stranglethorn'un güney burnundaki {area:35}'e geçer.",
	-- ["The elder tigers come later, on the way back from the {area:99}"] = "Yaşlı kaplanlar daha sonra, {area:99}'ten dönüş yolunda",
	-- ["The elder tigers next are 34-35: short of 33.2? Keep on the Kurzen Jungle Fighters and Medicine Men around the compound's outer edge until level 33.2. Or, with a group, run the {area:796} dungeon (Library) instead."] = "Sıradaki yaşlı kaplanlar 34-35. seviyede: 33.2'ye ulaşamadın mı? Seviye 33.2 olana kadar yerleşkenin dış kenarındaki Kurzen Jungle Fighters ve Medicine Men'i kesmeye devam et. Ya da grupla bunun yerine {area:796} zindanını (Library) yap.",
	-- ["The hunters' tents stand just west of the road. {npc:773}'s {quest:201} only asks you to look around it."] = "Avcıların çadırları yolun hemen batısında. {npc:773}'in {quest:201} görevi yalnızca kampın çevresine bakmanı istiyor.",
	-- ["The road to {area:608}"] = "{area:608} yolu",
	-- ["The strongbox is deeper in, by the cave: on the northern loop (04b)"] = "Kasa daha içeride, mağaranın yanında: kuzey turunda (04b)",
	-- ["The {quest:1738} is a glowing tree north of the road to {area:413}, in the hills north-west of {area:415}. For {quest:65602}, the {item:190309} lies in a house among the trees north of {area:413} (26.6,22.0): the {item:190307} on the table outside lights at a campfire, and on the archaeologist's cart it draws the figure in the house away from the figurine upstairs. The road west leads on to Stonetalon."] = "{quest:1738}, {area:415}'ın kuzeybatısındaki tepelerde, {area:413}'a giden yolun kuzeyinde parlayan bir ağaçtır. {quest:65602} görevi için {item:190309}, {area:413}'un kuzeyinde ağaçların arasındaki bir evdedir (26.6,22.0): dışarıdaki masada duran {item:190307} bir kamp ateşinde yanar ve arkeoloğun arabasının üzerinde, evdeki figürü üst kattaki heykelcikten uzaklaştırır. Batıya giden yol Stonetalon'a çıkar.",
	-- ["Warlocks fly to {area:415} for the {quest:1738}, on the way west."] = "Warlock'lar batıya giderken {quest:1738} için {area:415}'a uçar.",
	-- ["You know the {area:467} flight: it lands closer to {zone:1443} than {area:415} does. From the peak, follow the road south through the mountains to the {area:465}."] = "{area:467} uçuşu sende var: {area:415}'a göre {zone:1443}'e daha yakın bir yere iner. Tepeden dağların arasından güneye giden yolu izleyerek {area:465}'e git.",
	-- ["Your level 34 ranks: the class trainers stand around the {object:2096}, {object:2100}, the Cathedral and the {object:2101}; {npc:5504}, the druid trainer, stands north-west of the {object:2101}. Shamans train in {zone:1455}, later in 30-40."] = "34. seviye rank'ların: sınıf eğitmenleri {object:2096}, {object:2100}, Cathedral ve {object:2101} çevresinde duruyor; Druid eğitmeni {npc:5504}, {object:2101}'ın kuzeybatısında. Shaman'lar daha sonra, 30-40 içinde {zone:1455}'da eğitim alır.",
	-- ["grind on {npc:937}"] = "{npc:937} keserek XP topla",
	-- ["{area:442} flight master"] = "{area:442} uçuş ustası",
	-- ["{item:190309}, north of {area:413}"] = "{item:190309}, {area:413}'un kuzeyinde",
	-- ["{npc:2495}: the Snapjaw Crocolisks, on the northern loop"] = "{npc:2495}: Snapjaw Crocolisks, kuzey turunda",
	-- ["{npc:2496}: the water elementals rise around the haunted island, on the northern loop"] = "{npc:2496}: su elementalleri perili adanın çevresinde, kuzey turunda ortaya çıkar",
	-- ["{npc:3945}, on the dock"] = "{npc:3945}, iskelede",
	-- ["{npc:3945}: for {npc:267} in {area:42}, where the second Stranglethorn loop starts"] = "{npc:3945}: ikinci Stranglethorn turunun başladığı {area:42}'daki {npc:267} için",
	-- ["{npc:4078} is in the {object:2164}, in the {object:2101}."] = "{npc:4078}, {object:2101}'daki {object:2164}'de.",
	-- ["{npc:4631} stands on the dock where the boat lands. Bind your hearthstone at the inn: it is your way back here from the north of the jungle at the end of this loop, and again at the end of the second loop, after {zone:1443}."] = "{npc:4631}, geminin yanaştığı iskelede durur. Hearthstone'unu handa bağla: bu turun sonunda ormanın kuzeyinden, ikinci turun sonunda da {zone:1443}'tan sonra buraya dönüş yolun o olacak.",
	-- ["{npc:4631}, on the dock"] = "{npc:4631}, iskelede",
	-- ["{npc:4631}: for {npc:2496}, upstairs in the tavern"] = "{npc:4631}: hanın üst katındaki {npc:2496} için",
	-- ["{npc:469}: {quest:200}'s records lie at the edge of {area:101}, next"] = "{npc:469}: {quest:200} kayıtları sırada, {area:101}'un kenarında",
	-- ["{npc:715}, from {zone:1441}"] = "{npc:715}, {zone:1441}'dan",
	-- ["{npc:716} collects the {item:2755}: the pages drop from almost every humanoid in the jungle. Turn the pages into chapters as you go."] = "{npc:716} {item:2755} topluyor: sayfalar ormandaki neredeyse her insansı yaratıktan düşer. İlerledikçe sayfaları birleştirip bölümlere dönüştür.",
	-- ["{npc:737}, in the tavern"] = "{npc:737}, handa",
	-- ["{npc:770}: for {npc:773} in {area:35}, later in this guide"] = "{npc:770}: bu rehberde daha sonra {area:35}'deki {npc:773} için",
	-- ["{npc:773}, from {npc:770}"] = "{npc:773}, {npc:770}'den",
	-- ["{npc:773}, in the tavern; upstairs: {npc:738} is at the {area:99}, on the way"] = "{npc:773}, handa; üst katta: {npc:738} yol üstündeki {area:99}'te",
	-- ["{npc:773}: Nesingwary's camp, on the way"] = "{npc:773}: Nesingwary'nin kampı, yol üstünde",
	-- ["{object:661516}, a looted crate west of Nesingwary's camp: the Stolen Shipments lie in the Bloodscalp ruins on the coast, for the second Stranglethorn loop"] = "{object:661516}, Nesingwary'nin kampının batısında yağmalanmış bir sandık: Stolen Shipments kıyıdaki Bloodscalp harabelerinde, ikinci Stranglethorn turu için",
}
