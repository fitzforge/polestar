-- Turkish (trTR): the guide forever/horde/30-40/02-thousand-needles (forever/horde/30-40/02-thousand-needles.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "{zone:1454} zeplini",

	-- Step 2: Alliance Relations
	-- {zone:1454} Orgrimmar · {npc:5639} Craven Drok · {npc:5640} Keldran · {object:172961} Valley of Spirits
	["The zeppelin lands at the tower outside {zone:1454}'s main gate. {npc:5639} walks the Drag: if he isn't at the arrow, look along its streets to the south-west. {npc:5640} stands in the {object:172961} on the west side of the city."] = "Zeplin {zone:1454}'ın ana kapısının dışındaki kuleye iner. {npc:5639} Drag'de dolaşır: okun gösterdiği yerde değilse güneybatıdaki sokaklarına bak. {npc:5640}, şehrin batı tarafındaki {object:172961} içinde durur.",
	-- {npc:5639} Craven Drok
	["{npc:5639}: offered from level 30"] = "{npc:5639}: 30. seviyeden itibaren verilir",
	-- {npc:5641} Takata Steelblade · {zone:1443} Desolace
	["for {npc:5641} in {zone:1443}, later in this guide"] = "bu rehberin ilerisinde {zone:1443} bölgesindeki {npc:5641} için",

	-- Step 3: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "{zone:1454} eğitmenleri",
	["Train while you are in the city."] = "Şehirdeyken eğitim al.",

	-- Step 4: Searn Firewarder
	-- {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom
	["{npc:5892} stands in the {object:172957}."] = "{npc:5892}, {object:172957} içinde durur.",
	-- {npc:5892} Searn Firewarder · {npc:5905} Prate Cloudseer · {area:484} Freewind Post
	["{npc:5892}: for {npc:5905} by {area:484}, next"] = "",

	-- Step 5: Orgrimmar flight master
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 6: Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {area:484} Freewind Post
	["Fly from {zone:1454} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to {area:484} from there."] = "{zone:1454}'dan {area:1638}'a uç ve {area:1639} üzerindeki {npc:3033} ile eğitim al; oradan {area:484} karakoluna uç.",

	-- Step 7: Islen Waterseer
	-- {zone:1454} Orgrimmar · {area:392} Ratchet · {npc:5901} Islen Waterseer · {area:484} Freewind Post
	["Fly from {zone:1454} to {area:392}. {npc:5901} camps on the coast a short walk south of the town; fly on to {area:484} from {area:392}."] = "{zone:1454}'dan {area:392}'e uç. {npc:5901}, kasabanın kısa bir yürüyüş güneyinde kıyıda kamp kurmuş; {area:392}'ten {area:484} karakoluna uç.",
	-- {npc:5901} Islen Waterseer · {npc:3527} Healing Stream Totem · {item:5177} Water Totem
	["{npc:5901}: {npc:3527} and your {item:5177}"] = "{npc:5901}: {npc:3527} ve {item:5177}",

	-- Step 8: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "{area:484} karakoluna uç",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456} uçuş ustası",

	-- Step 9: Fly to Freewind Post
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392} uçuş ustası",

	-- Step 11: Prate Cloudseer
	-- {npc:5905} Prate Cloudseer
	["{npc:5905} hides in a small cave in the canyon wall north-east of the post, on the way east."] = "{npc:5905}, doğuya giderken karakolun kuzeydoğusundaki kanyon duvarında küçük bir mağarada saklanır.",
	-- {npc:5905} Prate Cloudseer · {item:5178} Air Totem
	["{npc:5905}: your {item:5178}"] = "{npc:5905}: {item:5178}'in",
	-- {npc:5905} Prate Cloudseer · {area:1717} Razorfen Kraul
	["{npc:5905} also starts Elemental Aid ({area:1717}), the 33-40 chain to The Tempest's Weapons: forever/class/shaman/call-of-air-horde."] = "{npc:5905} ayrıca The Tempest's Weapons'a giden 33-40 zinciri olan Elemental Aid ({area:1717}) görevini başlatır: forever/class/shaman/call-of-air-horde.",

	-- Step 12: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {area:484} Freewind Post · {quest:1149} Test of Faith
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\n{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges.\nTaking his {quest:1149} puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death."] = "Bunu rotanın buraya önceki uğrayışında kaçırdın: şimdi ilk sırada geliyor. Kısa sürer ve ardından gelen görevleri açar.\n{npc:2986}, {area:484} karakolunun hemen kuzeydoğusundaki platoda, halat köprülerin karşısında bekler.\n{quest:1149} görevini aldığında seni çok batıdaki yüksek bir uçuruma ışınlar: taş patikayı tahta kalasların sonuna kadar takip et ve oradan aşağı adım at, güvenle yere inersin. Başka herhangi bir yerden atlarsan düşüp ölürsün.",
	["the end of the planks"] = "kalasların sonu",

	-- Step 13: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {area:484} Freewind Post
	["{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges."] = "{npc:2986}, ip köprülerin karşısında, {area:484} karakolunun hemen kuzeydoğusundaki mesada bekler.",
	-- {npc:2986} Dorn Plainstalker · {npc:4490} Grenka Bloodscreech
	["{npc:2986}: {npc:4490}, in the harpy den west of the post"] = "{npc:2986}: {npc:4490}, karakolun batısındaki harpi ininde",

	-- Step 14: Jandia
	-- {npc:4877} Jandia · {area:484} Freewind Post
	["{npc:4877}, the trade supplies vendor, stands inside {area:484}'s inn. The previous guide works her harpies; this is for a character who arrives without them."] = "Ticaret malzemeleri satıcısı {npc:4877}, {area:484} hanının içinde durur. Önceki rehber harpi görevlerini yaptırır; bu, onlarsız gelen bir karakter içindir.",
	-- {npc:4877} Jandia · {area:487} Roguefeather Den
	["{npc:4877}: the Screeching harpies of {area:487}"] = "{npc:4877}: {area:487} inindeki Screeching harpileri",
	-- {npc:4877} Jandia
	["{npc:4877}: her stolen supplies lie in the same harpy den"] = "{npc:4877}: çalınan erzakları aynı harpi ininde yerde durur",

	-- Step 15: The Screeching Canyon: kill these as you meet them
	-- {area:483} The Screeching Canyon
	["{area:483}: kill these as you meet them"] = "{area:483}: karşılaştıkça bunları öldür",
	-- {area:2097} Darkcloud Pinnacle · {area:487} Roguefeather Den · {npc:4490} Grenka Bloodscreech · {npc:2986} Dorn Plainstalker · {npc:4877} Jandia · {quest:98069} Stolen Freewind Supplies · {zone:1440} Ashenvale · {zone:1441} Thousand Needles
	["West of Freewind Post, below {area:2097}, the harpies of {area:487} (28-30). {npc:4490} (31) walks among them: thin out the harpies around her before you pull her, for {npc:2986}'s claw. {npc:4877}'s harpies and {quest:98069} (on the ground along the foot of the cliff and in the cave up on top) are here for a character who didn't do them in the {zone:1440} & {zone:1441} guide."] = "Freewind Post'un batısında, {area:2097} zirvesinin altında {area:487} harpileri (28-30). {npc:4490} (31) aralarında dolaşır: {npc:2986}'ın istediği pençe için onu çekmeden önce çevresindeki harpileri azalt. {npc:4877}'nın harpileri ve {quest:98069} (uçurumun dibi boyunca yerde ve tepedeki mağarada), bunları {zone:1440} & {zone:1441} rehberinde yapmamış bir karakter için buradadır.",
	-- {quest:98069} Stolen Freewind Supplies
	["{quest:98069}, on the ground around the den"] = "{quest:98069}, inin çevresinde yerde",
	-- {item:5843} Grenka's Claw · {npc:4490} Grenka Bloodscreech
	["{item:5843}, from {npc:4490}"] = "{item:5843}, {npc:4490} düşürür",

	-- Step 16: Jandia
	-- {area:484} Freewind Post
	["Back east to {area:484}."] = "Doğuya, {area:484} karakoluna dön.",
	-- {npc:4877} Jandia
	["{npc:4877}, inside the inn"] = "{npc:4877}, hanın içinde",

	-- Step 17: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {npc:4499} Rok'Alim the Pounder
	["Back across to {npc:2986}'s mesa north-east of the post. {npc:2986}'s next test, {npc:4499}, is an elite: leave it."] = "",

	-- Step 18: Freewind Post
	-- {npc:10537} Cliffwatcher Longhorn
	["{npc:10537} stands in the middle of the post, on the way to the lift down to the canyon floor."] = "",
	-- {npc:10537} Cliffwatcher Longhorn · {npc:11259} Nataka Longhorn · {zone:1443} Desolace
	["{npc:10537}: for {npc:11259} in {zone:1443}, on the second visit"] = "",

	-- Step 19: Stormheart
	-- {npc:270094} Stormheart · {area:484} Freewind Post
	-- was: ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "Bunlar elit yaratıklardır: grup kurman önerilir, birlikte yapacak kişiler ara. {npc:270094} 30. seviye bir elittir: çoğu sınıf onu 32. seviyede tek başına yener, ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi sana yaratık kestirerek geri kazandırır.\n{npc:270094}, tuz düzlüklerine giderken {area:484} asansörünün doğusundaki kanyon yolunda dolaşır: kalbi için onu öldür."
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "",
	-- {item:279186} Stormheart's Still-beating Heart · {npc:270094} Stormheart
	["{item:279186}, from {npc:270094}"] = "{item:279186}, {npc:270094} düşürür",

	-- Step 20: Moktar Krin
	-- {npc:4483} Moktar Krin
	["Take the lift down and follow the canyon east. {npc:4483} camps on the north-western edge of the salt flats."] = "Asansörle aşağı in ve kanyonu doğuya takip et. {npc:4483}, tuz düzlüklerinin kuzeybatı kenarında kamp kurmuş.",

	-- Step 21: Moktar Krin
	-- {quest:1146} The Swarm Grows · {npc:4483} Moktar Krin
	["{quest:1146}' second part is already handed in: take the third part from {npc:4483}, on the north-western edge of the salt flats."] = "{quest:1146} görevinin ikinci kısmı zaten teslim edildi: üçüncü kısmı tuz düzlüklerinin kuzeybatı kenarındaki {npc:4483}'den al.",

	-- Step 22: Mirage Raceway
	-- {area:2240} Mirage Raceway
	["The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "{area:2240} pistindeki goblin ve gnome'lar tarafsızdır ve iki tarafa da görev verir.",
	-- {npc:4452} Kravel Koalbeard · {quest:5762} Hemet Nesingwary
	["{npc:4452}'s crate for {quest:5762} in Stranglethorn, later on the route"] = "{npc:4452}'ın, rotanın ilerisinde Stranglethorn'daki {quest:5762} için sandığı",

	-- Step 23: Shimmering Flats: kill these as you meet them
	-- {area:439} Shimmering Flats
	["{area:439}: kill these as you meet them"] = "{area:439}: karşılaştıkça bunları öldür",
	-- plural, as words: Saltstone Basilisks = {npc:4147} Saltstone Basilisk · Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise · Salt Flats Scavengers = {npc:4154} Salt Flats Scavenger · Sparkleshell Snappers = {npc:4143} Sparkleshell Snapper · Scorpid Terrors = {npc:4139} Scorpid Terror
	-- was: ["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "Pistin kuzeydoğusundan düzlüklere çık. Saltstone Basilisk'ler (30-31) pistin kuzeybatısında güneşlenir, Sparkleshell Tortoise'lar (30-31) da batı düzlüklerinde aralarında dolaşır; Salt Flats Scavenger ve Vulture'lar doğu düzlüklerinin üstünde döner. Her akbaba bir kemik, yaklaşık üç kaplumbağadan biri bir kabuk düşürür.\nDikkat: Scavenger ve Vulture'lar canın azaldığında Execute kullanır. Sparkleshell Snapper'lar (34-35) kuzeydoğuda yarı gömülü bir geminin çevresinde toplanır ve burada senden yüksektir: batı düzlüklerindeki Tortoise'lar da kabukları aynı sıklıkla düşürür, onlarla kal. Zehri kuzey yarıdaki Reaver'lardan (31-32) al, daha güneydeki Scorpid Terror'lara (33-34) bulaşma."
	["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "",
	-- {item:5795} Hardened Tortoise Shell
	-- plural, as words: Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise
	["{item:5795}, from the Sparkleshell Tortoises of the western flats"] = "{item:5795}, batı düzlüklerindeki Sparkleshell Tortoise'lardan",
	-- {object:19868} Rocket Car Rubble
	["{object:19868}, all over the northern flats: pick it on the western flats, away from the Snappers"] = "{object:19868}, kuzey düzlüklerinin her yerinde: Snapper'lardan uzakta, batı düzlüklerinde topla",
	-- {quest:1104} Salt Flat Venom
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["{quest:1104}, from the Scorpid Reavers of the north half"] = "{quest:1104}, kuzey yarıdaki Scorpid Reaver'lardan",

	-- Step 24: Mirage Raceway
	["South-west back to the raceway."] = "Güneybatıya, piste dön.",
	-- {npc:4452} Kravel Koalbeard · {quest:1111} Wharfmaster Dizzywig · {area:392} Ratchet
	["{npc:4452}: his parts order goes to {quest:1111} in {area:392}, next guide"] = "",
	-- {npc:4454} Fizzle Brassbolts · {zone:1418} Badlands
	["{npc:4454}: his letter goes to Martek in the {zone:1418}, at 39"] = "{npc:4454}: mektubu 39. seviyede {zone:1418} bölgesindeki Martek'e gider",
	-- {npc:4630} Pozzik · {area:392} Ratchet
	["{npc:4630}: for Gazlowe in {area:392}, next guide"] = "",

	-- Step 25: Level 32
	["Level 32"] = "Seviye 32",
	-- {zone:1443} Desolace · {area:1717} Razorfen Kraul
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["The southern flats, the silithid dig and {zone:1443} ahead are 32-35. Still short of 32 after the raceway hand-ins? Kill Scorpid Reavers (31-32) north of the raceway until level 32. Or, with a group, run the {area:1717} dungeon instead."] = "",
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver
	["Scorpid Reavers"] = "Scorpid Reavers",
	-- {npc:4140} Scorpid Reaver
	["grind on {npc:4140}"] = "{npc:4140} keserek XP topla",

	-- Step 26: The southern flats
	["The southern flats"] = "Güney düzlükleri",
	-- {npc:5935} Ironeye the Invincible
	-- plural, as words: Saltstone Crystalhides = {npc:4151} Saltstone Crystalhide
	-- was: ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "Pistin güneyinde Saltstone Crystalhide'lar (32-33) ve Gazer'lar (34-35) düzlüklerin uç kısmında dolaşır.\nDikkat: 35. seviye Gazer'lar hâlâ senden iki seviye yüksek olabilir: onları kampın kenarından teker teker çek, asla ikisini birden çekme."
	["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats. Stay clear of {npc:5935} (37, rare) further south-east.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "",

	-- Step 27: The Rustmaul Dig Site
	-- {item:5877} Cracked Silithid Carapace · {npc:4132} Silithid Ravager
	-- was: ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "Onların batısında silithid'ler kazı alanını sarmış. Searcher ve Hive Drone'lar tümseklerin arasında dolaşır; Invader'lar (34-35) kovan mağarasının içinde kalır. Öldürdüğün ilk silithid bir {item:5877} düşürür: onu aç.\nDikkat: Hive Drone'lar canları %20'ye düşünce yardım çağırır ve {npc:4132} (37, nadir) kazıda dolaşır: önce dışarıdaki Searcher ve Drone'ları (32-34) hallet, sonra Invader'ları (34-35) mağara ağzından teker teker çek."
	["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (36-37, rare) patrols the centre of the dig: work the eastern Searchers and southern Drones outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "",

	-- Step 28: Parts of the Swarm
	["Keep killing silithid along the southern edge of the dig site for the heart, the talons and the carapaces."] = "",

	-- Step 29: Moktar Krin
	-- {npc:4483} Moktar Krin
	["North from the dig to {npc:4483}'s camp on the western edge of the flats."] = "Kazıdan kuzeye, düzlüklerin batı kenarındaki {npc:4483}'in kampına git.",

	-- Step 30: Mirage Raceway
	-- {area:976} Gadgetzan
	["East to the raceway, on the way south to {area:976}."] = "Güneye, {area:976}'a giderken yol üstünde doğuya, piste git.",

	-- Step 31: Gadgetzan
	-- {zone:1446} Tanaris · {area:976} Gadgetzan · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["South from the raceway over the {zone:1446} border to {area:976}, the walled goblin town: learn its flight path and fly straight to {area:460} for {zone:1443}."] = "",

	-- Step 32: Fly to Sun Rock Retreat
	-- {area:460} Sun Rock Retreat
	["Fly to {area:460}"] = "{area:460}'e uç",

	-- Step 33: Braelyn Firehand
	-- {npc:4198} Braelyn Firehand · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["{npc:4198} stands just outside {area:460}, on your way out south to {zone:1443}."] = "",

	-- Step 35: Scrabblescrew's Camp
	-- {zone:1443} Desolace · {npc:11596} Smeed Scrabblescrew
	["Head south out of Stonetalon into {zone:1443} and follow the road south to {npc:11596}'s camp."] = "Stonetalon'dan güneye, {zone:1443} bölgesine çık ve yolu güneye, {npc:11596} adlı goblinin kampına takip et.",

	-- Step 36: Takata Steelblade
	-- {npc:5641} Takata Steelblade · {npc:4498} Maurin Bonesplitter · {area:597} Ghost Walker Post · {area:596} Kodo Graveyard
	["{npc:5641} and {npc:4498} wait on the rise west of {area:597}, above the {area:596}."] = "",

	-- Step 37: Takata Steelblade and Maurin Bonesplitter
	-- {npc:5641} Takata Steelblade · {npc:4498} Maurin Bonesplitter
	["{npc:5641} and {npc:4498}"] = "{npc:5641} ve {npc:4498}",

	-- Step 38: Extinguished Campfire
	-- {area:597} Ghost Walker Post · {area:596} Kodo Graveyard · {object:417353} Extinguished Campfire · {npc:11438} Bibbly F'utzbuckle · {area:603} Sargeron
	["Just west of {area:597} at the edge of the {area:596}, click the {object:417353}: {npc:11438} takes it on your walk back south-west from {area:603}."] = "",
	-- {quest:79229} Highway Robbery · {object:417353} Extinguished Campfire
	["{quest:79229}: the {object:417353}"] = "{quest:79229}: {object:417353}",

	-- Step 39: Ethel Rethor
	-- {area:2405} Ethel Rethor · {npc:11863} Azore Aldamort · {area:599} Thunder Axe Fortress
	["From the rise, north-west across the plain to the ruined tower of {area:2405}: {npc:11863} waits inside. His errand is in {area:599}, the next stop; he takes it back on the walk up the coast later in this guide."] = "Yükseltiden kuzeybatıya, ovayı geçerek {area:2405} kulesinin yıkıntısına git: {npc:11863} içeride bekler. Görevi sıradaki durak olan {area:599} kalesindedir; bu rehberin ilerisinde kıyı boyunca yukarı yürürken görevi teslim alır.",

	-- Step 40: Thunder Axe Fortress
	-- {area:599} Thunder Axe Fortress · {item:6436} Burning Gem · {object:176581} Hand of Iruxos Crystal · {npc:11876} Demon Spirit · {zone:1443} Desolace · {npc:13019} Burning Blade Seer · {item:20310} Flayed Demon Skin · {quest:1480} The Corrupter · {npc:4498} Maurin Bonesplitter
	-- plural, as words: Burning Blade Augurs = {npc:4663} Burning Blade Augur
	["{area:599} is to the east. Work the Burning Blade Augurs (30-31) along the outer northern courtyard to fill the {item:6436} before each cultist dies; stay away from the red {object:176581} inside the main hall, whose {npc:11876} (37) waits for the second {zone:1443} visit. The {npc:13019} stands on the fortress's top floor with the Sceptre. Keep killing outer Augurs and Reavers until a {item:20310} drops: it starts {quest:1480} for {npc:4498}."] = "",
	["On the top floor"] = "En üst katta",
	-- {item:20310} Flayed Demon Skin
	-- plural, as words: Burning Blade Augurs = {npc:4663} Burning Blade Augur
	["{item:20310}, from outer Burning Blade Augurs and Reavers"] = "",

	-- Step 41: Ghost Walker Post: The Corrupter
	-- {area:597} Ghost Walker Post · {item:20310} Flayed Demon Skin · {item:6436} Burning Gem · {npc:4498} Maurin Bonesplitter · {area:603} Sargeron · {item:6441} Shadowstalker Scalp
	["Head south to {area:597} to hand in the {item:20310} and the {item:6436} to {npc:4498} before heading north-east to {area:603}: his follow-up wants a {item:6441} from the Hatefury satyrs there."] = "",
	-- {npc:4498} Maurin Bonesplitter · {item:6441} Shadowstalker Scalp · {area:603} Sargeron
	["{npc:4498}: {item:6441} at {area:603}, next"] = "",

	-- Step 42: Sargeron
	-- {area:603} Sargeron · {item:6441} Shadowstalker Scalp · {npc:4498} Maurin Bonesplitter
	-- plural, as words: Hatefury Shadowstalkers = {npc:4674} Hatefury Shadowstalker · Hatefury Rogues = {npc:4670} Hatefury Rogue
	["North-east along the northern hills to the satyrs' ruins of {area:603}. Stay inside the ruins, away from the higher beasts roaming the hills outside. Hatefury Shadowstalkers (32-33) walk unseen and drop the {item:6441} for {npc:4498}.\nCareful: Hatefury Rogues and Shadowstalkers use stealth, so they can join a fight without warning."] = "",
	-- {item:6441} Shadowstalker Scalp
	-- plural, as words: Hatefury Shadowstalkers = {npc:4674} Hatefury Shadowstalker
	["{item:6441}, from Hatefury Shadowstalkers"] = "",

	-- Step 43: Kormek's Hut
	-- {area:603} Sargeron · {area:597} Ghost Walker Post · {npc:11438} Bibbly F'utzbuckle · {area:2407} Kormek's Hut
	["South-west from {area:603} towards {area:597}: {npc:11438} waits beside {area:2407} right on the way."] = "",
	-- {npc:11438} Bibbly F'utzbuckle · {area:35} Booty Bay
	["{npc:11438}: for Tokal in {area:35}, next guide"] = "",

	-- Step 44: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {npc:5600} Khan Dez'hepah · {zone:1443} Desolace
	["South-west down the road to the rise west of {area:597}. Felgur's {npc:5600} and Centaur Bounty, plus Gurda's totems, wait for the second {zone:1443} visit at about 37."] = "",
	-- {npc:4498} Maurin Bonesplitter · {item:6442} Oracle Crystal · {zone:1443} Desolace
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["{npc:4498}: {item:6442} from Slitherblade Oracles on the second {zone:1443} visit"] = "",
	-- {npc:5641} Takata Steelblade · {npc:5640} Keldran · {zone:1454} Orgrimmar
	["{npc:5641}: for {npc:5640} in {zone:1454}, next guide"] = "{npc:5641}: sonraki rehberde {zone:1454}'daki {npc:5640} için",
	-- {npc:5641} Takata Steelblade
	["{npc:5641}'s next errand sends you after a demon lord with an elite guard: leave it."] = "",

	-- Step 45: Kodo Graveyard
	-- {npc:4702} Ancient Kodo · {npc:11596} Smeed Scrabblescrew · {item:13892} Kodo Kombobulator · {npc:11521} Kodo Apparition
	-- plural, as words: Carrion Horrors = {npc:4695} Carrion Horror
	-- was: ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "{item:13892} eşyasını ({npc:11596} verir) mezarlıktaki bir Aged, Dying ya da {npc:4702} üzerinde kullan ve evcilleşen kodoyu {npc:11596} adlı goblinin yanına geri götür. Kampında kodoyla konuş: bu onu sayar ve sıradakini evcilleştirmene izin verir. Beş kodo, her seferinde bir tane. Dikkat: yerdeki kodo kafataslarına dokunma: birini açmak sert vuran bir {npc:11521} (37-38) çıkarır."
	["Tame an Aged, Dying or {npc:4702} along the graveyard's northern edge (away from the level 35-37 Carrion Horrors further south) with {npc:11596}'s {item:13892} and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "",
	-- {npc:4702} Ancient Kodo
	["on an Aged, Dying or {npc:4702} at the graveyard's northern edge; don't kill it"] = "",
	-- {npc:11596} Smeed Scrabblescrew
	["the tamed kodo, at {npc:11596}'s camp: talk to it, five times"] = "evcil kodo, {npc:11596}'un kampında: onunla konuş, beş kez",

	-- Step 47: Shadowprey Village
	-- {area:606} Gelkis Village
	["Head west to the troll village on the coast, keeping clear of the {area:606} on the way."] = "Batıya, kıyıdaki troll köyüne git; yolda {area:606} köyünden uzak dur.",
	-- {npc:11877} Roon Wildmane · {quest:5762} Hemet Nesingwary
	["{npc:11877}: for {quest:5762} in Stranglethorn, next guide"] = "{npc:11877}: sonraki rehberde Stranglethorn'daki {quest:5762} için",
	-- {npc:6726} Thalon
	["{npc:6726}, at the village's south-west end"] = "{npc:6726}, köyün güneybatı ucunda",

	-- Step 48: Drulzegar Skraghook
	-- {npc:12340} Drulzegar Skraghook · {npc:12031} Mai'Lahii · {quest:6143} Other Fish to Fry · {area:598} Sar'theris Strand
	["{npc:12340} stands at the village's south end, near {npc:12031}. At your level his {quest:6143} fits the walk north along the coast: the southern half of {area:598}, from level 34."] = "{npc:12340}, köyün güney ucunda, {npc:12031} yakınında durur. Senin seviyende {quest:6143} görevi kıyı boyunca kuzeye yürüyüşe uyar: 34. seviyeden itibaren {area:598} kıyısının güney yarısı.",

	-- Step 49: Ethel Rethor
	-- {npc:11863} Azore Aldamort · {area:2406} Ranazjar Isle
	["North along the coast, then inland to {npc:11863}'s tower. The coast's clams and naga come next, on one walk north to {area:2406}."] = "Kıyı boyunca kuzeye, sonra iç kesime, {npc:11863}'un kulesine git. Kıyının midyeleri ve nagaları sırada; hepsi {area:2406} adasına doğru tek bir kuzey yürüyüşünde.",
	-- {npc:11863} Azore Aldamort · {item:15803} Book of the Ancients · {npc:12369} Lord Kragaru · {area:2406} Ranazjar Isle · {zone:1443} Desolace
	["{npc:11863}'s next errand, the {item:15803}, needs {npc:12369} (38) out on {area:2406}: leave it for the second {zone:1443} visit."] = "",

	-- Step 50: Rackmore's Log
	-- {object:177787} Rackmore's Log · {npc:11863} Azore Aldamort
	["{object:177787} lies on the ground just south-west of {npc:11863}'s tower, on the way down to the shore, and its two keys drop only while its quest is in the log."] = "{object:177787}, {npc:11863}'un kulesinin hemen güneybatısında, kıyıya inen yolda yerde durur; iki anahtarı yalnızca görevi günlüğündeyken düşer.",

	-- Step 51: Clam beds
	["Clam beds"] = "Midye yatakları",
	-- {item:15874} Soft-shelled Clam · {item:15878} Rackmore's Silver Key
	-- plural, as words: Giant Softshell Clams = {object:177784} Giant Softshell Clam · Enraged Reef Crawlers = {npc:12347} Enraged Reef Crawler · Drysnap Crawlers = {npc:11562} Drysnap Crawler
	["West to the shore. Giant Softshell Clams lie in the shallows and the Enraged Reef Crawlers walk the beach: each clam you open on the sea floor, and some crawlers, give a {item:15874}. Open each one in your bags for its meat.\nThe Drysnap Crawlers and Pincers on the same beach carry {item:15878}, about one in seven."] = "Batıya, kıyıya git. Giant Softshell Clam'ler sığ sularda durur, Enraged Reef Crawler'lar sahilde dolaşır: deniz tabanında açtığın her midye ve bazı crawler'lar bir {item:15874} verir. Eti için her birini çantanda aç.\nAynı sahildeki Drysnap Crawler ve Pincer'ların yaklaşık yedide biri {item:15878} taşır.",
	-- plural, as words: Giant Softshell Clams = {object:177784} Giant Softshell Clam
	["Giant Softshell Clams, on the sea floor"] = "Giant Softshell Clam'ler, deniz tabanında",
	-- {item:15874} Soft-shelled Clam
	["{item:15874}: open it in your bags"] = "{item:15874}: çantanda aç",
	["Underwater"] = "Su altında",
	-- {item:15878} Rackmore's Silver Key
	["{item:15878}, from the Drysnap crabs"] = "{item:15878}, Drysnap yengeçlerinden",

	-- Step 52: Sar'theris Strand
	-- {area:598} Sar'theris Strand · {item:15881} Rackmore's Golden Key · {zone:1443} Desolace
	-- was: ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at about 37."] = "{item:15881} için kuzeye, {area:598} kıyısına devam et: herhangi bir Slitherblade düşürebilir.\nDikkat: Myrmidon'lar (34-35), Sea Witch ve Oracle'larla (34-36, büyücüler) birlikte sahilin kuzey yarısını tutar; 33. seviyedeyken senden iki seviyeye kadar yüksektirler: anahtar düşene kadar güney yarıdaki Naga ve Sorceress'lerle (32-33) uğraş, kuzeyi yaklaşık 37. seviyedeki ikinci {zone:1443} ziyaretine bırak."
	["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters): work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at about 37."] = "",
	-- {item:15881} Rackmore's Golden Key
	["{item:15881}, from the southern Slitherblade naga"] = "",

	-- Step 53: Sar'theris Strand: Other Fish to Fry
	["Stay in the southern half of the strand, where Rackmore's key drops: eight Myrmidons (34-35) walk there among the Naga, Sorceresses and Warriors (32-34).\nCareful: the northern half belongs to the Sea Witches (35-36, casters) and, at its tip, the Tidehunters (36-37): keep south of the middle of the beach."] = "Rackmore'un anahtarının düştüğü kıyının güney yarısında kal: orada Naga, Sorceress ve Warrior'ların (32-34) arasında sekiz Myrmidon (34-35) dolaşır.\nDikkat: kuzey yarı Sea Witch'lerin (35-36, büyücüler) ve ucunda Tidehunter'ların (36-37) elindedir: sahilin ortasının güneyinde kal.",
	-- {npc:4714} Slitherblade Myrmidon
	["{npc:4714}, in the strand's southern half"] = "{npc:4714}, kıyının güney yarısında",

	-- Step 54: Rackmore's Chest
	-- {area:2406} Ranazjar Isle · {object:177786} Rackmore's Chest · {object:177673} Serpent Statue
	["Swim out to {area:2406} off the far northern tip: {object:177786} stands on the shore beside the {object:177673}. Open it with both keys; leave the statue alone."] = "En kuzey ucun açığındaki {area:2406}'a yüz: {object:177786} kıyıda, {object:177673}'nun yanında duruyor. İki anahtarla aç; heykele dokunma.",

	-- Step 55: Shadowprey Village
	-- {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff
	["Hearth to Shadowprey (you bound it on the way in), or walk back south along the coast. The next guide flies straight from here to {zone:1454} (or {zone:1456} for Druids)."] = "",
	-- {item:14547} Hand of Iruxos · {npc:12340} Drulzegar Skraghook · {quest:6143} Other Fish to Fry · {zone:1443} Desolace
	-- was: ["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at about 37: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "Taiga'nın {item:14547} işi, {npc:12340}'un {quest:6143} görevi (kıyıda yapmadıysan) ve {zone:1443} bölgesinin diğer 37-40 görevleri yaklaşık 37. seviyedeki ikinci ziyareti bekler: sonraki rehberler {zone:1454}'a uçar ve zeplinle {zone:1434} bölgesine gider."
	["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at about 37."] = "",

	-- Step 56: Drulzegar Skraghook
	-- {npc:12340} Drulzegar Skraghook · {npc:12031} Mai'Lahii
	["{npc:12340}, near {npc:12031}"] = "{npc:12340}, {npc:12031} yakınında",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back across to {npc:2986}'s mesa north-east of the post, then take the lift down to the canyon floor. {npc:2986}'s next test, {npc:4499}, is an elite: leave it."] = "Karakolun kuzeydoğusundaki {npc:2986}'ın mesasına geri geç, sonra asansörle kanyon tabanına in. {npc:2986}'ın sonraki sınavı {npc:4499} elittir: alma.",
	-- ["Back north-west to the post, on your way west."] = "Batıya giderken yol üstünde, kuzeybatıya, karakola dön.",
	-- ["Back to {area:1637}"] = "{area:1637}'a dönüş",
	-- ["Crossroads flight master"] = "Crossroads uçuş ustası",
	-- ["East from the fortress along the northern hills to the satyrs' ruins of {area:603}. The Shadowstalkers walk unseen.\nCareful: Hatefury Rogues use Hide when they spawn, so they are stealthed until you find them."] = "Kaleden kuzey tepeler boyunca doğuya, satyr'ların {area:603} harabelerine git. Shadowstalker'lar görünmeden dolaşır.\nDikkat: Hatefury Rogue'lar doğduklarında Hide kullanır, bu yüzden onları bulana kadar gizlidirler.",
	-- ["Fly to the Crossroads"] = "Crossroads'a uç",
	-- ["Hearth to Shadowprey (you bound it on the way in), or walk back south along the coast."] = "Hearthstone ile Shadowprey'e dön (gelirken buraya bağlamıştın) ya da kıyı boyunca güneye yürü.",
	-- ["Keep killing silithid at the dig site for the heart, the talons and the carapaces."] = "Kalp, pençeler ve kabuklar için kazı alanında silithid öldürmeye devam et.",
	-- ["Keep north to {area:598} for {item:15881}: any Slitherblade can drop it.\nCareful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443} visit, at about 37."] = "{item:15881} için kuzeye, {area:598} kıyısına devam et: herhangi bir Slitherblade düşürebilir.\nDikkat: Myrmidon'lar (34-35), Sea Witch ve Oracle'larla (34-36, büyücüler) birlikte sahilin kuzey yarısını tutar; 33. seviyedeyken senden iki seviyeye kadar yüksektirler: anahtar düşene kadar güney yarıdaki Naga ve Sorceress'lerle (32-33) uğraş, kuzeyi yaklaşık 37. seviyedeki ikinci {zone:1443} ziyaretine bırak.",
	-- ["North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell.\nCareful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south."] = "Pistin kuzeydoğusundan düzlüklere çık. Saltstone Basilisk'ler (30-31) pistin kuzeybatısında güneşlenir, Sparkleshell Tortoise'lar (30-31) da batı düzlüklerinde aralarında dolaşır; Salt Flats Scavenger ve Vulture'lar doğu düzlüklerinin üstünde döner. Her akbaba bir kemik, yaklaşık üç kaplumbağadan biri bir kabuk düşürür.\nDikkat: Scavenger ve Vulture'lar canın azaldığında Execute kullanır. Sparkleshell Snapper'lar (34-35) kuzeydoğuda yarı gömülü bir geminin çevresinde toplanır ve burada senden yüksektir: batı düzlüklerindeki Tortoise'lar da kabukları aynı sıklıkla düşürür, onlarla kal. Zehri kuzey yarıdaki Reaver'lardan (31-32) al, daha güneydeki Scorpid Terror'lara (33-34) bulaşma.",
	-- ["South from the raceway over the {zone:1446} border to {area:976}, the walled goblin town: learn its flight path and fly back to {area:484} from there, which is quicker than the walk west across the flats, and the next guides fly straight to {area:976}."] = "Pistten güneye, {zone:1446} sınırını geçip surlu goblin kasabası {area:976}'a git: uçuş noktasını öğren ve oradan {area:484} karakoluna geri uç; bu, düzlükleri batıya yürüyerek geçmekten daha hızlıdır, ayrıca sonraki rehberler doğrudan {area:976}'a uçar.",
	-- ["South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats.\nCareful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together."] = "Pistin güneyinde Saltstone Crystalhide'lar (32-33) ve Gazer'lar (34-35) düzlüklerin uç kısmında dolaşır.\nDikkat: 35. seviye Gazer'lar hâlâ senden iki seviye yüksek olabilir: onları kampın kenarından teker teker çek, asla ikisini birden çekme.",
	-- ["South to {area:609}. {quest:1365} (35) walks among the tents on the east side with a Battle Lord or two (32-33): clear around him, then pull him alone at full health.\nCareful: {quest:1365} is level 35, about two levels over you here, and Kolkar Battle Lords call nearby allies within 30 yd once they fall to 20% health."] = "Güneye, {area:609} köyüne git. {quest:1365} (35), doğu taraftaki çadırların arasında bir iki Battle Lord (32-33) ile birlikte dolaşır: çevresini temizle, sonra onu tam canla tek başına çek.\nDikkat: {quest:1365} 35. seviyedir, burada senden yaklaşık iki seviye yüksek; Kolkar Battle Lord'lar canları %20'ye düşünce 30 yd içindeki yakın müttefiklerini çağırır.",
	-- ["South-east of Smeed's camp, the Magram centaurs camp in the hills. The Scouts and Outrunners (32-33) and the Wranglers (33-34) hold the camp's north-western edge; any centaur can drop an ear for {npc:5395} and a {item:254432} for Gurda. Careful on the way: Scorpashi Venomlashes (38-39) and Dread Rippers (39-40) roam the ground just west of the camp's edge: give them room.\nCareful: the Stormers and Pack Runners (34-35), Marauders and Maulers (35-36) and the Bonepaws (37-38) hold the middle and south of the camp: stay on its north-western edge and pull one at a time."] = "Smeed'in kampının güneydoğusunda Magram centaur'ları tepelerde kamp kurmuş. Scout ve Outrunner'lar (32-33) ile Wrangler'lar (33-34) kampın kuzeybatı kenarını tutar; her centaur {npc:5395} için bir kulak ve Gurda için bir {item:254432} düşürebilir. Yolda dikkat: Scorpashi Venomlash'ler (38-39) ve Dread Ripper'lar (39-40) kampın kenarının hemen batısında dolaşır: onlara geniş yer bırak.\nDikkat: Stormer ve Pack Runner'lar (34-35), Marauder ve Mauler'lar (35-36) ve Bonepaw'lar (37-38) kampın ortasını ve güneyini tutar: kuzeybatı kenarında kal ve teker teker çek.",
	-- ["South-west down the road to the post: {npc:5641} and {npc:4498} on the rise west of it, {npc:5395} and {npc:5412} side by side in the post."] = "Yoldan güneybatıya, karakola: {npc:5641} ve {npc:4498} karakolun batısındaki yükseltide, {npc:5395} ve {npc:5412} karakolda yan yana.",
	-- ["Taiga's {item:14547}, {npc:12340}'s {quest:6143} (unless you did it on the strand) and {zone:1443}'s other 37-40 quests wait for the second visit, at about 37: the next guides fly to {zone:1454} and take the zeppelin to {zone:1434}."] = "Taiga'nın {item:14547} işi, {npc:12340}'un {quest:6143} görevi (kıyıda yapmadıysan) ve {zone:1443} bölgesinin diğer 37-40 görevleri yaklaşık 37. seviyedeki ikinci ziyareti bekler: sonraki rehberler {zone:1454}'a uçar ve zeplinle {zone:1434} bölgesine gider.",
	-- ["The flats' south and the silithid dig are 32-35, {zone:1443}'s quests 32-38. Still below 32 after the raceway's hand-ins? Back north on the flats, the Scorpid Reavers (31-32) roam among the basilisks and tortoises: kill them until level 32; leave the Sparkleshell Snappers (34-35) and the Scorpid Terrors (33-34) alone. Or, with a group, run the {area:1717} dungeon instead."] = "Düzlüklerin güneyi ve silithid kazısı 32-35, {zone:1443} görevleri 32-38. Pistteki teslimlerden sonra hâlâ 32'nin altında mısın? Düzlüklerde kuzeye dön, Scorpid Reaver'lar (31-32) basilisk ve kaplumbağaların arasında dolaşır: 32. seviyeye kadar onları öldür; Sparkleshell Snapper'lara (34-35) ve Scorpid Terror'lara (33-34) bulaşma. Ya da bir grupla onun yerine {area:1717} zindanına gir.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:270094} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:270094} walks the canyon road east of {area:484}'s lift, on the way to the salt flats: kill him for his heart."] = "Bunlar elit yaratıklardır: grup kurman önerilir, birlikte yapacak kişiler ara. {npc:270094} 30. seviye bir elittir: çoğu sınıf onu 32. seviyede tek başına yener, ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi sana yaratık kestirerek geri kazandırır.\n{npc:270094}, tuz düzlüklerine giderken {area:484} asansörünün doğusundaki kanyon yolunda dolaşır: kalbi için onu öldür.",
	-- ["Use {npc:11596}'s {item:13892} on an Aged, Dying or {npc:4702} in the graveyard and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "{item:13892} eşyasını ({npc:11596} verir) mezarlıktaki bir Aged, Dying ya da {npc:4702} üzerinde kullan ve evcilleşen kodoyu {npc:11596} adlı goblinin yanına geri götür. Kampında kodoyla konuş: bu onu sayar ve sıradakini evcilleştirmene izin verir. Beş kodo, her seferinde bir tane. Dikkat: yerdeki kodo kafataslarına dokunma: birini açmak sert vuran bir {npc:11521} (37-38) çıkarır.",
	-- ["West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "Onların batısında silithid'ler kazı alanını sarmış. Searcher ve Hive Drone'lar tümseklerin arasında dolaşır; Invader'lar (34-35) kovan mağarasının içinde kalır. Öldürdüğün ilk silithid bir {item:5877} düşürür: onu aç.\nDikkat: Hive Drone'lar canları %20'ye düşünce yardım çağırır ve {npc:4132} (37, nadir) kazıda dolaşır: önce dışarıdaki Searcher ve Drone'ları (32-34) hallet, sonra Invader'ları (34-35) mağara ağzından teker teker çek.",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\n{npc:2986} waits on the mesa just north-east of {area:484}, across the rope bridges.\nFor the {quest:1149}, walk off the end of the planks beside him: you land safely."] = "Rotanın buraya daha önceki ziyaretinde bunu kaçırdın: şimdi önce bu gelir. Hızlıdır ve sonrasındaki görevleri açar.\n{npc:2986}, ip köprülerin karşısında, {area:484} karakolunun hemen kuzeydoğusundaki mesada bekler.\n{quest:1149} için yanındaki kalasların ucundan yürüyerek aşağı in: güvenle inersin.",
	-- ["for {npc:4483} in the {area:439}, later in this guide"] = "bu rehberin ilerisinde {area:439} alanındaki {npc:4483} için",
	-- ["on an Aged, Dying or {npc:4702} in the graveyard; don't kill it"] = "mezarlıktaki bir Aged, Dying ya da {npc:4702} üzerinde; öldürme",
	-- ["{area:484} flight master"] = "{area:484} uçuş ustası",
	-- ["{area:599} is to the east. The {item:6436} fills one {item:6435} from a Burning Blade cultist brought low before it dies. The {npc:13019} stands on the fortress's top floor with the Sceptre. The cultists also drop a {item:20310} now and then (1-5%), which starts a quest. The red {object:176581} waits: its {npc:11876} is 37, and the second {zone:1443} visit comes back for it."] = "{area:599} doğuda. {item:6436}, ölmeden önce canı iyice düşürülmüş bir Burning Blade tarikatçısından bir {item:6435} doldurur. {npc:13019}, Sceptre ile birlikte kalenin en üst katında durur. Tarikatçılar ara sıra bir {item:20310} de düşürür (%1-5); bu da bir görev başlatır. Kırmızı {object:176581} şimdilik bekleyebilir: {npc:11876} 37. seviyedir ve ikinci {zone:1443} ziyaretinde ona geri dönülür.",
	-- ["{item:15881}, from the Slitherblade naga"] = "{item:15881}, Slitherblade naga'larından",
	-- ["{item:254432}, from the same centaurs"] = "{item:254432}, aynı centaur'lardan",
	-- ["{item:6067}, from the Magram Scouts, Outrunners and Wranglers"] = "{item:6067}, Magram Scout, Outrunner ve Wrangler'lardan",
	-- ["{npc:10537} stands in the middle of the post, on the way to the flight master."] = "{npc:10537}, uçuş ustasına giderken yol üstünde, karakolun ortasında durur.",
	-- ["{npc:10537}: for {npc:11259} in {zone:1443}, next"] = "{npc:10537}: sıradaki durakta, {zone:1443} bölgesindeki {npc:11259} için",
	-- ["{npc:11259}, up on the rise"] = "{npc:11259}, yükseltinin üstünde",
	-- ["{npc:11863}'s next errand, the {item:15803}, needs {npc:12369} (38) out on {area:2406}: leave it, he is over your level."] = "{npc:11863}'un sonraki işi olan {item:15803}, {area:2406} adasındaki {npc:12369} (38) ile ilgilidir: alma, senin seviyenin üstünde.",
	-- ["{npc:3428} stands beside the Crossroads flight master."] = "{npc:3428}, Crossroads uçuş ustasının yanında durur.",
	-- ["{npc:3428}'s {quest:1145} needed level 29 on the last guide's Crossroads stop: take it now, on a short flight to the Crossroads and back."] = "{npc:3428}'ın {quest:1145} görevi, önceki rehberin Crossroads durağında 29. seviye istiyordu: Crossroads'a kısa bir gidiş dönüş uçuşuyla şimdi al.",
	-- ["{npc:3428}: for {npc:4485} in {zone:1454}"] = "{npc:3428}: {zone:1454}'daki {npc:4485} için",
	-- ["{npc:4452}: his parts order goes to {quest:1111} in {area:392}, later on the route"] = "{npc:4452}: parça siparişi, rotanın ilerisinde {area:392}'teki {quest:1111} için",
	-- ["{npc:4485} stands in the {object:172958}."] = "{npc:4485}, {object:172958} içinde durur.",
	-- ["{npc:4630}: for Gazlowe in {area:392}, later on the route"] = "{npc:4630}: rotanın ilerisinde {area:392}'teki Gazlowe için",
	-- ["{npc:5395} stands in the post, {npc:11259} up on its rise; {npc:5641} and {npc:4498} wait on the rise west of it, above the {area:596}."] = "{npc:5395} karakolda, {npc:11259} karakolun yükseltisinde durur; {npc:5641} ve {npc:4498} onun batısındaki yükseltide, {area:596} mezarlığının üstünde bekler.",
	-- ["{npc:5395}: the Magram centaurs south-east of the post, after {npc:11596}'s kodos"] = "{npc:5395}: {npc:11596} adlı goblinin kodolarından sonra, karakolun güneydoğusundaki Magram centaur'ları",
	-- ["{npc:5412}: her totems drop from the same Magram centaurs"] = "{npc:5412}: totemleri aynı Magram centaur'larından düşer",
	-- ["{npc:5641}'s next errand sends you after a demon lord with an elite guard, and {npc:4498}'s next Corrupter errand back to {area:603}: leave them."] = "{npc:5641}'in sonraki işi seni elit muhafızlı bir iblis lordunun peşine, {npc:4498}'ın sonraki Corrupter işi de {area:603} harabelerine geri gönderir: ikisini de alma.",
	-- ["{npc:5892}: for {npc:5905} by {area:484}, later in this guide"] = "{npc:5892}: bu rehberin ilerisinde {area:484} karakolunun yakınındaki {npc:5905} için",
}
