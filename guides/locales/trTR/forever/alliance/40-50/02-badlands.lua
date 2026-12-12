-- Turkish (trTR): the guide forever/alliance/40-50/02-badlands (forever/alliance/40-50/02-badlands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1418} Badlands · {zone:1432} Loch Modan
	["{zone:1418}, {zone:1432}, Arathi and Alterac clean-up, then Theramore."] = "",

	-- Step 1: Thelsamar
	-- {npc:1470} Ghak Healtouch · {area:144} Thelsamar · {area:1517} Uldaman · {zone:1418} Badlands
	["{npc:1470} is below ground in {area:144}, by the inn, where the flight lands. His mushrooms grow in the {area:1517} dig at the {zone:1418}' northern edge, on this guide's loop back north."] = "{npc:1470}, {area:144}'da, uçuşun indiği yerde, hanın yanında yer altında. Mantarları {zone:1418} bölgesinin kuzey ucundaki {area:1517} kazısında yetişir; bu rehberin kuzeye dönüş turunda.",
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}, yer altında",

	-- Step 3: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2860} Sigrun Ironhew
	["Ride south out of {zone:1432} through the pass into the {zone:1418}; {npc:2860} camps at the dig."] = "{zone:1432}'dan güneye, geçitten {zone:1418} bölgesine git; {npc:2860} kazı alanında kamp kurmuş.",
	-- {quest:706} Fiery Blaze Enchantments · {item:4612} Black Drake's Heart
	["{quest:706}: its {item:4612} is a rare drop, so the work and hand-in are optional too"] = "{quest:706}: {item:4612} nadir düşer, bu yüzden iş ve teslim de isteğe bağlı",

	-- Step 4: Garek
	-- {npc:2888} Garek · {area:1898} Dustwind Gulch
	["{npc:2888} camps by himself in {area:1898}, south-east of the digsite."] = "{npc:2888}, kazı alanının güneydoğusundaki {area:1898}'ta tek başına kamp kurmuş.",

	-- Step 5: Agmond's End
	-- {npc:269577} Dorgaron · {item:278404} Pristine Mattock · {quest:739} Murdaloc · {npc:4618} Martek the Exiled · {area:345} Agmond's End
	-- plural, as words: Indurium Flakes = {item:5797} Indurium Flake · Unstudied Artifacts = {item:278402} Unstudied Artifact
	["{npc:269577}'s {item:278404} lies in the middle of the Stonevault trogg camp, where {quest:739} walks; the Stonevault troggs here also drop Indurium Flakes for {npc:4618} and any remaining Unstudied Artifacts for {npc:269577}.\nCareful: Zaricotl (level 55-56, rare) patrols the southern ridge above {area:345}: work the northern excavation entrance first and pull troggs one at a time away from the ridge."] = "",

	-- Step 6: Martek the Exiled
	-- {npc:4618} Martek the Exiled · {area:1877} Valley of Fangs
	["{npc:4618} camps right beside Rigglefuzz in the {area:1877}."] = "",

	-- Step 7: Martek the Exiled
	-- {quest:1137} News for Fizzle · {npc:4454} Fizzle Brassbolts · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["{quest:1137}: for {npc:4454} at the {area:2240} in {zone:1446}, keep it"] = "",

	-- Step 8: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {area:1877} Valley of Fangs · {npc:2944} Boss Tho'grun
	["{npc:2921} camps north-west of the {area:1877}, on the way to {npc:2944}'s western loop."] = "",

	-- Step 9: Greater Rock Elementals
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Greater Rock Elementals"] = "",
	-- {zone:1418} Badlands · {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["The Greater Rock Elementals (42-44) roam the rocky hills in the south-west of the {zone:1418}, beside {npc:2944}'s patrol path."] = "",

	-- Step 10: Boss Tho'grun
	-- {npc:2944} Boss Tho'grun · {area:342} Camp Boff · {zone:1418} Badlands
	["{npc:2944} does not stay at {area:342}: he walks a long loop around the {zone:1418} with his guards, from the camp in the west along the south of the zone to about 61,69, north to about 49,49 and back west to the camp. The arrow follows his loop west from here until you meet him."] = "{npc:2944} {area:342}'ta durmaz: muhafızlarıyla birlikte {zone:1418} bölgesinin çevresinde uzun bir tur atar; batıdaki kamptan bölgenin güneyi boyunca yaklaşık 61,69'a, kuzeye yaklaşık 49,49'a ve batıya, kampa geri. Buradan itibaren ok, onunla karşılaşana kadar turunu batıya doğru izler.",

	-- Step 11: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {npc:2888} Garek
	["Hand the bracers back to {npc:2921} on the ride east to {npc:2888}."] = "",

	-- Step 12: Garek
	-- {area:1898} Dustwind Gulch
	["Ride back east to {area:1898}."] = "Doğuya, {area:1898}'a geri dön.",
	-- {npc:2888} Garek
	["{npc:2888}'s next task is an elite hunt: skip it."] = "{npc:2888}'in sonraki görevi bir elit avı: atla.",

	-- Step 13: Lethlor Ravine
	-- {npc:2888} Garek · {item:4612} Black Drake's Heart
	-- plural, as words: Scalding Whelps = {npc:2725} Scalding Whelp · Scorched Guardians = {npc:2726} Scorched Guardian
	["The Scalding Whelps nest in the ravine east of {npc:2888}; leave the Scorched Guardians (elite) alone. The {item:4612} drops rarely: take it if it comes while you grind."] = "Scalding Whelps {npc:2888}'in doğusundaki dar vadide yuvalanır; Scorched Guardians'a (elit) bulaşma. {item:4612} nadir düşer: yaratık keserken düşerse al.",

	-- Step 15: Dorgaron
	-- {npc:269577} Dorgaron · {zone:1432} Loch Modan
	["{npc:269577} camps at the foot of the pass into {zone:1432}, on the way north."] = "{npc:269577}, kuzeye giden yolda, {zone:1432}'a açılan geçidin eteğinde kamp kurmuş.",

	-- Step 16: Into Loch Modan
	-- {zone:1432} Loch Modan
	["Into {zone:1432}"] = "{zone:1432}'a gir",

	-- Step 17: Ironband's Excavation Site
	-- {zone:1432} Loch Modan
	["Ride north through the pass into {zone:1432} and east along the south shore to Ironband's camp."] = "Geçitten kuzeye, {zone:1432} bölgesine git ve güney kıyısı boyunca doğuya, Ironband'in kampına ilerle.",

	-- Step 18: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "{zone:1418} bölgesine gir",

	-- Step 19: Badlands
	-- {area:1517} Uldaman
	["The {area:1517} dig"] = "{area:1517} kazısı",

	-- Step 20: The Uldaman dig
	-- {area:1517} Uldaman · {zone:1418} Badlands
	["Back through the pass: the Stonevault troggs dig outside {area:1517} at the {zone:1418}' northern edge. The carved urns and the magenta mushroom clusters sit in their caves and tunnels, outside the dungeon itself."] = "Geçitten geri dön: Stonevault trogg'ları {zone:1418} bölgesinin kuzey ucunda, {area:1517}'ın dışında kazı yapıyor. Oyma çömlekler ve eflatun mantar kümeleri zindanın kendisinin dışında, mağaralarında ve tünellerinde.",
	-- {item:8047} Magenta Fungus Cap
	["{item:8047}; below ground"] = "{item:8047}; yer altında",
	-- {object:2743} Carved Stone Urn
	["{object:2743}; below ground"] = "{object:2743}; yer altında",

	-- Step 21: Back to Loch Modan
	-- {zone:1432} Loch Modan
	["Back to {zone:1432}"] = "{zone:1432} bölgesine dönüş",

	-- Step 22: Ironband's Excavation Site
	["Ride back north to Ironband's camp."] = "Kuzeye, Ironband'in kampına geri dön.",

	-- Step 23: Thelsamar
	-- {area:144} Thelsamar
	["Ride west along the loch to {area:144}."] = "Göl boyunca batıya, {area:144}'a git.",

	-- Step 24: Fly to Refuge Pointe
	-- {area:320} Refuge Pointe
	["Fly to {area:320}"] = "",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "{area:144} uçuş ustası",

	-- Step 25: Faldir's Cove: Death From Below
	-- {area:320} Refuge Pointe · {area:327} Faldir's Cove · {npc:2610} Shakes O'Breen
	["Ride south-west from {area:320} to {area:327}: {npc:2610} takes Seahorn's letter and sends waves of level 40-41 Daggerspine naga at the cove. Hold them off beside him, then hand it in."] = "",
	-- {npc:2610} Shakes O'Breen
	["Defend {npc:2610}"] = "",

	-- Step 26: Faldir's Cove: Death From Below (catch-up)
	-- {area:327} Faldir's Cove · {quest:667} Death From Below
	["{area:327}: {quest:667} (catch-up)"] = "",
	-- {npc:2610} Shakes O'Breen
	["{npc:2610}: catch-up if 670 was handed in before this guide"] = "",

	-- Step 27: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "{area:271}'a uç",
	-- {area:271} Southshore · {npc:1356} Prospector Stormpike · {npc:2276} Magistrate Henry Maleb
	["Fly to {area:271} for {npc:1356}'s errand to {npc:2276}."] = "",

	-- Step 28: Southshore: Dark Council
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}, inside the town hall"] = "",
	-- {quest:537} Dark Council · {npc:2320} Nagaz · {area:280} Strahnbrad
	-- plural, as words: Argus Shadow Mages = {npc:2318} Argus Shadow Mage
	["{quest:537}: Argus Shadow Mages and {npc:2320} north of {area:280}"] = "",

	-- Step 29: Southshore: Dark Council (catch-up)
	-- {area:271} Southshore · {quest:537} Dark Council
	["{area:271}: {quest:537} (catch-up)"] = "",
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}: catch-up if 525 was handed in before this guide"] = "",

	-- Step 30: Dark Council
	-- {area:271} Southshore · {area:280} Strahnbrad · {npc:2320} Nagaz · {object:1765} Worn Wooden Chest · {item:3706} Ensorcelled Parchment
	-- plural, as words: Argus Shadow Mages = {npc:2318} Argus Shadow Mage
	["Ride north from {area:271} past {area:280}: Argus Shadow Mages (35-36) hold the ridge north-east of the ruins, and {npc:2320} (40) waits at the Syndicate house further north-west. Loot the {object:1765} right beside him for the {item:3706} and right-click it."] = "",
	-- {object:1765} Worn Wooden Chest · {npc:2320} Nagaz · {item:3706} Ensorcelled Parchment
	["{object:1765} beside {npc:2320}: {item:3706}"] = "",

	-- Step 31: Southshore turn-ins
	-- {area:271} Southshore
	["{area:271} turn-ins"] = "",
	-- {area:271} Southshore · {npc:2276} Magistrate Henry Maleb · {npc:2277} Loremaster Dibbs
	["Ride back south to {area:271}: {npc:2276} and {npc:2277} both wait inside the town hall."] = "",
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}, inside"] = "{npc:2276}, içeride",
	-- {npc:2277} Loremaster Dibbs
	["{npc:2277}, inside"] = "",
	-- {quest:554} Stormpike's Deciphering · {npc:1356} Prospector Stormpike · {zone:1455} Ironforge
	["{quest:554}: for {npc:1356} in {zone:1455}"] = "",

	-- Step 32: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "{area:1537}'a uç",

	-- Step 33: Prospector Stormpike
	-- {object:32356} Hall of Explorers · {npc:1356} Prospector Stormpike
	["Ride into the {object:32356} to hand the deciphered parchment to {npc:1356}."] = "",

	-- Step 34: Gerrig Bonegrip
	-- {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["{npc:2786} stands in the {object:32383}."] = "",

	-- Step 35: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}'a uç",

	-- Step 37: Theramore
	["Theramore"] = "Theramore",
	-- {npc:4944} Captain Garran Vimes
	["{npc:4944}, on the top floor"] = "{npc:4944}, en üst katta",

	-- Step 38: Morgan Stern
	-- {npc:4794} Morgan Stern
	["{npc:4794}, inside"] = "{npc:4794}, içeride",

	-- Step 39: Mudsprocket
	["Mudsprocket"] = "Mudsprocket",
	-- {area:511} Wyrmbog · {npc:270723} Drazzit Dripvalve · {npc:270727} Gizzix Grimegurgle
	["Take the road south-west out of Theramore to Mudsprocket, the goblin camp at the edge of the {area:511}. {npc:270723} and {npc:270727} stand together in the camp."] = "Theramore'dan güneybatıya giden yolu izleyerek {area:511}'un kenarındaki goblin kampı Mudsprocket'a git. {npc:270723} ve {npc:270727} kampta birlikte durur.",

	-- Step 40: The Wyrmbog
	-- {area:511} Wyrmbog
	["The {area:511}"] = "{area:511}",
	-- {item:280092} Wyrmtail
	-- plural, as words: Searing Hatchlings = {npc:4323} Searing Hatchling · Firemane Scalebanes = {npc:4328} Firemane Scalebane
	["The {item:280092} grows in the bog east of the camp: gather it first. Then the Searing Hatchlings and Whelps (41-43) and the Firemane dragonkin nest in the bog north and west of Mudsprocket, on the way back; all of them drop the shed scales.\nCareful: the Firemane Scalebanes and Flamecallers are 43-44 and cast fire: pull them one at a time."] = "{item:280092} kampın doğusundaki bataklıkta yetişir: önce onu topla. Sonra dönüş yolunda: Searing Hatchlings ve Whelps (41-43) ile Firemane dragonkin'leri Mudsprocket'ın kuzeyindeki ve batısındaki bataklıkta yuvalanır; hepsi dökülmüş pulları düşürür.\nDikkat: Firemane Scalebanes ve Flamecallers 43-44 ve ateş büyüsü yapar: onları tek tek çek.",

	-- Step 41: Mudsprocket
	["Then ride back north-east to Theramore's flight master."] = "Sonra kuzeydoğuya, Theramore'un uçuş ustasına geri dön.",

	-- Step 42: Theramore flight master
	["Theramore flight master"] = "Theramore uçuş ustası",

	-- Step 44: Warlock: Summon Felsteed
	-- {quest:3631} Summon Felsteed
	["Warlock: {quest:3631}"] = "Warlock: {quest:3631}",
	-- {zone:1413} Barrens · {area:392} Ratchet · {npc:6251} Strahad Farsan
	["From Theramore, ride north into the {zone:1413} to {area:392}, or fly if you know its flight path. {npc:6251} teaches in the house by the bank."] = "Theramore'dan kuzeye, {zone:1413} bölgesine geçip {area:392}'a git; uçuş noktasını biliyorsan uç. {npc:6251} bankanın yanındaki evde eğitim verir.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Raleigh's next errand is in the {area:796}: skip it."] = "Raleigh'nin sonraki görevi {area:796}'de: atla.",
	-- ["Ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border. {npc:5635} holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "{area:271}'dan kuzeydoğuya, {zone:1425} bölgesine giden yola çık; {area:348} sınırın hemen ötesinde. {npc:5635} en tepede makamında oturur, {quest:1450} kuşhaneyle ilgilenir, {npc:7884} ise hanın yanında durur.",
	-- ["Talonaxe's next task waits for a later {zone:1425} guide."] = "Talonaxe'ın sonraki görevi daha sonraki bir {zone:1425} rehberini bekliyor.",
	-- ["The first two cages stand together in the Witherbark village south of {npc:5634}; the third is in the next village to the east. Every Witherbark troll can drop a necklace.\nCareful: {npc:270772} (49) and his Hexed Larvae (45) keep to the huts of the western village, around 25,64: take the necklaces from the trolls outside."] = "İlk iki kafes {npc:5634}'ın güneyindeki Witherbark köyünde yan yana; üçüncüsü doğudaki sonraki köyde. Her Witherbark trolü kolye düşürebilir.\nDikkat: {npc:270772} (49) ve Hexed Larvae (45) batıdaki köyün kulübelerinde, yaklaşık 25,64 civarında durur: kolyeleri dışarıdaki trollerden topla.",
	-- ["Witherbark villages"] = "Witherbark köyleri",
	-- ["{area:348} flight master"] = "{area:348} uçuş ustası",
	-- ["{npc:2277} stands in {area:271}, by the inn."] = "{npc:2277} {area:271}'da, hanın yanında durur.",
	-- ["{npc:269577}'s {item:278404} lies in the middle of the Stonevault trogg camp, where {quest:739} walks."] = "{npc:269577}'un istediği {item:278404}, {quest:739}'un dolaştığı Stonevault trogg kampının ortasında.",
	-- ["{npc:2817}'s next quest pays no experience: skip it."] = "{npc:2817}'un sonraki görevi XP vermez: atla.",
	-- ["{npc:2817}: Blue Pearls from Stranglethorn"] = "{npc:2817}: Stranglethorn'dan Blue Pearls",
	-- ["{npc:3980} preaches by the inn."] = "{npc:3980} hanın yanında vaaz veriyor.",
	-- ["{npc:3980}, upstairs"] = "{npc:3980}, üst katta",
	-- ["{npc:5634} camps on the road east of {area:348}."] = "{npc:5634}, {area:348}'in doğusundaki yolda kamp kurmuş.",
	-- ["{npc:5636}, beside the flight master at the top; inside"] = "{npc:5636}, tepedeki uçuş ustasının yanında; içeride",
	-- ["{npc:7884}, inside"] = "{npc:7884}, içeride",
	-- ["{quest:1450}, inside"] = "{quest:1450}, içeride",
}
