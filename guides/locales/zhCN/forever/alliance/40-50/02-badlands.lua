-- Chinese (simplified) (zhCN): the guide forever/alliance/40-50/02-badlands (forever/alliance/40-50/02-badlands.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1418} Badlands · {zone:1432} Loch Modan
	["{zone:1418}, {zone:1432}, Arathi and Alterac clean-up, then Theramore."] = "",

	-- Step 1: Thelsamar
	-- {npc:1470} Ghak Healtouch · {area:144} Thelsamar · {area:1517} Uldaman · {zone:1418} Badlands
	["{npc:1470} is below ground in {area:144}, by the inn, where the flight lands. His mushrooms grow in the {area:1517} dig at the {zone:1418}' northern edge, on this guide's loop back north."] = "{npc:1470}在{area:144}的地下，旅店旁边，飞行降落点附近。他要的蘑菇长在{zone:1418}北缘的{area:1517}挖掘场，在本指南回程北上的路上。",
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}：在地下",

	-- Step 3: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2860} Sigrun Ironhew
	["Ride south out of {zone:1432} through the pass into the {zone:1418}; {npc:2860} camps at the dig."] = "向南骑出{zone:1432}，穿过山口进入{zone:1418}；{npc:2860}在挖掘场扎营。",
	-- {quest:706} Fiery Blaze Enchantments · {item:4612} Black Drake's Heart
	["{quest:706}: its {item:4612} is a rare drop, so the work and hand-in are optional too"] = "{quest:706}：它的{item:4612}掉率很低，所以任务和交还也都是可选的",

	-- Step 4: Garek
	-- {npc:2888} Garek · {area:1898} Dustwind Gulch
	["{npc:2888} camps by himself in {area:1898}, south-east of the digsite."] = "{npc:2888}独自在挖掘场东南方的{area:1898}扎营。",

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
	["Greater Rock Elementals"] = "{npc:2736}",
	-- {zone:1418} Badlands · {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["The Greater Rock Elementals (42-44) roam the rocky hills in the south-west of the {zone:1418}, beside {npc:2944}'s patrol path."] = "",

	-- Step 10: Boss Tho'grun
	-- {npc:2944} Boss Tho'grun · {area:342} Camp Boff · {zone:1418} Badlands
	["{npc:2944} does not stay at {area:342}: he walks a long loop around the {zone:1418} with his guards, from the camp in the west along the south of the zone to about 61,69, north to about 49,49 and back west to the camp. The arrow follows his loop west from here until you meet him."] = "{npc:2944}不会一直待在{area:342}：他会带着卫兵在{zone:1418}绕一大圈巡逻，从西边的营地出发，沿地区南部走到约61,69，再向北到约49,49，然后向西返回营地。箭头会从这里沿他的路线向西指引，直到你遇到他。",

	-- Step 11: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {npc:2888} Garek
	["Hand the bracers back to {npc:2921} on the ride east to {npc:2888}."] = "",

	-- Step 12: Garek
	-- {area:1898} Dustwind Gulch
	["Ride back east to {area:1898}."] = "向东骑回{area:1898}。",
	-- {npc:2888} Garek
	["{npc:2888}'s next task is an elite hunt: skip it."] = "{npc:2888}的下一个任务是精英狩猎：跳过。",

	-- Step 13: Lethlor Ravine
	-- {npc:2888} Garek · {item:4612} Black Drake's Heart
	-- plural, as words: Scalding Whelps = {npc:2725} Scalding Whelp · Scorched Guardians = {npc:2726} Scorched Guardian
	["The Scalding Whelps nest in the ravine east of {npc:2888}; leave the Scorched Guardians (elite) alone. The {item:4612} drops rarely: take it if it comes while you grind."] = "{npc:2725}在{npc:2888}东边的峡谷里筑巢；别惹{npc:2726}（精英）。{item:4612}很少掉落：刷怪时掉了就拿上。",

	-- Step 15: Dorgaron
	-- {npc:269577} Dorgaron · {zone:1432} Loch Modan
	["{npc:269577} camps at the foot of the pass into {zone:1432}, on the way north."] = "{npc:269577}在通往{zone:1432}的山口脚下扎营，就在北上的路上。",

	-- Step 16: Into Loch Modan
	-- {zone:1432} Loch Modan
	["Into {zone:1432}"] = "进入{zone:1432}",

	-- Step 17: Ironband's Excavation Site
	-- {zone:1432} Loch Modan
	["Ride north through the pass into {zone:1432} and east along the south shore to Ironband's camp."] = "向北骑过山口进入{zone:1432}，再沿南岸向东前往铁环的营地。",

	-- Step 18: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "进入{zone:1418}",

	-- Step 19: Badlands
	-- {area:1517} Uldaman
	["The {area:1517} dig"] = "{area:1517}挖掘场",

	-- Step 20: The Uldaman dig
	-- {area:1517} Uldaman · {zone:1418} Badlands
	["Back through the pass: the Stonevault troggs dig outside {area:1517} at the {zone:1418}' northern edge. The carved urns and the magenta mushroom clusters sit in their caves and tunnels, outside the dungeon itself."] = "穿过山口返回：石窟穴居人在{zone:1418}北部边缘、{area:1517}外挖掘。雕花陶罐和洋红色蘑菇簇都在他们的洞穴与隧道中，无需进入副本。",
	-- {item:8047} Magenta Fungus Cap
	["{item:8047}; below ground"] = "{item:8047}：在地下",
	-- {object:2743} Carved Stone Urn
	["{object:2743}; below ground"] = "{object:2743}：在地下",

	-- Step 21: Back to Loch Modan
	-- {zone:1432} Loch Modan
	["Back to {zone:1432}"] = "返回{zone:1432}",

	-- Step 22: Ironband's Excavation Site
	["Ride back north to Ironband's camp."] = "向北骑回铁环挖掘场的营地。",

	-- Step 23: Thelsamar
	-- {area:144} Thelsamar
	["Ride west along the loch to {area:144}."] = "沿湖向西骑乘，前往{area:144}。",

	-- Step 24: Fly to Refuge Pointe
	-- {area:320} Refuge Pointe
	["Fly to {area:320}"] = "",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "{area:144}的飞行管理员",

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
	["Fly to {area:271}"] = "飞往{area:271}",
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
	["{npc:2276}, inside"] = "{npc:2276}：在屋内",
	-- {npc:2277} Loremaster Dibbs
	["{npc:2277}, inside"] = "",
	-- {quest:554} Stormpike's Deciphering · {npc:1356} Prospector Stormpike · {zone:1455} Ironforge
	["{quest:554}: for {npc:1356} in {zone:1455}"] = "",

	-- Step 32: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "飞往{area:1537}",

	-- Step 33: Prospector Stormpike
	-- {object:32356} Hall of Explorers · {npc:1356} Prospector Stormpike
	["Ride into the {object:32356} to hand the deciphered parchment to {npc:1356}."] = "",

	-- Step 34: Gerrig Bonegrip
	-- {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["{npc:2786} stands in the {object:32383}."] = "",

	-- Step 35: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "飞往{area:150}",

	-- Step 37: Theramore
	["Theramore"] = "塞拉摩岛",
	-- {npc:4944} Captain Garran Vimes
	["{npc:4944}, on the top floor"] = "{npc:4944}，位于最顶层",

	-- Step 38: Morgan Stern
	-- {npc:4794} Morgan Stern
	["{npc:4794}, inside"] = "{npc:4794}：在屋内",

	-- Step 39: Mudsprocket
	["Mudsprocket"] = "泥链营地",
	-- {area:511} Wyrmbog · {npc:270723} Drazzit Dripvalve · {npc:270727} Gizzix Grimegurgle
	["Take the road south-west out of Theramore to Mudsprocket, the goblin camp at the edge of the {area:511}. {npc:270723} and {npc:270727} stand together in the camp."] = "从塞拉摩沿道路向西南前往{area:511}边缘的地精营地泥链营地。{npc:270723}和{npc:270727}一起站在营地里。",

	-- Step 40: The Wyrmbog
	-- {area:511} Wyrmbog
	["The {area:511}"] = "{area:511}",
	-- {item:280092} Wyrmtail
	-- plural, as words: Searing Hatchlings = {npc:4323} Searing Hatchling · Firemane Scalebanes = {npc:4328} Firemane Scalebane
	["The {item:280092} grows in the bog east of the camp: gather it first. Then the Searing Hatchlings and Whelps (41-43) and the Firemane dragonkin nest in the bog north and west of Mudsprocket, on the way back; all of them drop the shed scales.\nCareful: the Firemane Scalebanes and Flamecallers are 43-44 and cast fire: pull them one at a time."] = "{item:280092}长在营地东边的沼泽里：先采集它。然后灼热龙崽和雏龙（41-43级）以及火鬃龙人在泥链营地北边和西边的沼泽筑巢，就在回去的路上；它们都会掉落脱落的鳞片。\n小心：火鬃守卫和唤焰者为43-44级，会施放火焰法术：一次只拉一只。",

	-- Step 41: Mudsprocket
	["Then ride back north-east to Theramore's flight master."] = "然后骑回东北方，找塞拉摩的飞行管理员。",

	-- Step 42: Theramore flight master
	["Theramore flight master"] = "塞拉摩飞行管理员",

	-- Step 44: Warlock: Summon Felsteed
	-- {quest:3631} Summon Felsteed
	["Warlock: {quest:3631}"] = "术士：{quest:3631}",
	-- {zone:1413} Barrens · {area:392} Ratchet · {npc:6251} Strahad Farsan
	["From Theramore, ride north into the {zone:1413} to {area:392}, or fly if you know its flight path. {npc:6251} teaches in the house by the bank."] = "从塞拉摩岛向北骑进{zone:1413}到{area:392}，如果你有它的飞行路线就直接飞过去。{npc:6251}在银行旁的房子里授课。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Blue Pearls from Stranglethorn"] = "来自荆棘谷的{item:4611}",
	-- ["Fly to {area:392}; {npc:6251} teaches in the house by the bank. Fly back to Theramore afterwards."] = "飞往{area:392}；{npc:6251}在银行旁的房子里授课。之后飞回塞拉摩岛。",
	-- ["Fly to {area:608}, ride south through {zone:1443} into {zone:1444} and follow the road to the dock on the {area:1108}; the boat crosses to {area:1116}, where the next guide starts."] = "飞往{area:608}，向南骑过{zone:1443}进入{zone:1444}，沿道路到{area:1108}的码头；船会渡海前往{area:1116}，下一份指南从那里开始。",
	-- ["Inside {area:498}"] = "进入{area:498}内部",
	-- ["On to Feathermoon"] = "前往羽月要塞",
	-- ["Raleigh's next errand is in the {area:796}: skip it."] = "虔诚的莱雷恩的下一个差事在{area:796}：跳过。",
	-- ["Ride north to {area:144} and fly to {area:271}. {npc:3980} preaches by the inn."] = "向北骑到{area:144}，飞往{area:271}。{npc:3980}在旅店旁布道。",
	-- ["Ride north-east out of {area:271} on the road into the {area:47}; {area:348} sits just past the border. {npc:5635} holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "沿道路向东北骑出{area:271}，进入{area:47}；{area:348}就在边界后面。{npc:5635}在顶层，{quest:1450}照看狮鹫棚，{npc:7884}站在旅店旁。",
	-- ["Ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border. Falstad holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "沿道路向东北骑出{area:271}，进入{zone:1425}；{area:348}就在边界后面。弗斯塔德·蛮锤在顶层，{quest:1450}照看狮鹫棚，{npc:7884}站在旅店旁。",
	-- ["Ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border. {npc:5635} holds court at the top, {quest:1450} tends the aviary and {npc:7884} stands by the inn."] = "沿道路向东北骑出{area:271}，进入{zone:1425}；{area:348}就在边界后面。{npc:5635}在顶层，{quest:1450}照看狮鹫棚，{npc:7884}站在旅店旁。",
	-- ["Ride south out of {zone:1432} through the pass into the {zone:1418}; {npc:2860} camps at the dig."] = "向南骑出{zone:1432}，穿过山口进入{zone:1418}；{npc:2860}在挖掘场扎营。",
	-- ["Ride west across the {area:3} to the Dustbelcher camp at {area:342}. {npc:2944} stands in its middle with Wyrmhunters and Maulers around him."] = "向西骑过{area:3}，到{area:342}的火烟营地。{npc:2944}站在营地中央，周围是火烟猎龙者和火烟虐待者。",
	-- ["Ride west across the {zone:1418} to the Dustbelcher camp at {area:342}. {npc:2944} stands in its middle with Wyrmhunters and Maulers around him."] = "向西骑过{zone:1418}，到{area:342}的火烟营地。{npc:2944}站在营地中央，周围是火烟猎龙者和火烟虐待者。",
	-- ["Ride west to the {area:1877} in the middle of the {zone:1418}; {npc:2817} camps beside Martek."] = "向西骑到{zone:1418}中部的{area:1877}；{npc:2817}在流放者马特克旁边扎营。",
	-- ["Take the boat to Theramore from the far pier."] = "从最远的码头乘船前往塞拉摩岛。",
	-- ["Talonaxe's next task waits for a later {area:47} guide."] = "狮鹫管理员沙拉克·鹰斧的下一个任务留到之后的{area:47}指南。",
	-- ["Talonaxe's next task waits for a later {zone:1425} guide."] = "狮鹫管理员沙拉克·鹰斧的下一个任务留到之后的{zone:1425}指南。",
	-- ["The battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers."] = "破损的骷髅在石窟穴居人营地边缘；杀死埃格蒙德的凶手{quest:739}在石窟断骨者中间巡逻。",
	-- ["The first two cages stand together in the Witherbark village south of {npc:5634}; the third is in the next village to the east. Every Witherbark troll can drop a necklace.\nCareful: {npc:270772} (49) and his Hexed Larvae (45) keep to the huts of the western village, around 25,64: take the necklaces from the trolls outside."] = "前两个笼子一起在{npc:5634}南边的枯木村庄里；第三个在东边的下一个村庄里。每个枯木巨魔都可能掉落项链。\n小心：{npc:270772}（49级）和他的妖术幼虫（45级）待在西边村庄的小屋周围，约在25,64：从外面的巨魔身上拿项链。",
	-- ["Witherbark villages"] = "枯木村庄",
	-- ["grind on {npc:2725} at {area:339}, {zone:1418}"] = "在{zone:1418}的{area:339}刷{npc:2725}",
	-- ["{area:348} flight master"] = "{area:348}的飞行管理员",
	-- ["{npc:1573}, the {object:32372}"] = "{npc:1573}，{object:32372}",
	-- ["{npc:2277} stands in {area:271}, by the inn."] = "{npc:2277}在{area:271}的旅店旁。",
	-- ["{npc:2616} stands on the docks where the boat lands."] = "{npc:2616}站在船停靠的码头上。",
	-- ["{npc:269577}'s {item:278404} lies in the middle of the Stonevault trogg camp, where {quest:739} walks."] = "{npc:269577}的{item:278404}在石窟穴居人营地中央，{quest:739}在那里游荡。",
	-- ["{npc:2817}'s next quest pays no experience: skip it."] = "{npc:2817}的下一个任务不给经验：跳过。",
	-- ["{npc:2817}: Blue Pearls from Stranglethorn"] = "{npc:2817}：交付荆棘谷取得的蓝珍珠",
	-- ["{npc:2888} camps by himself in {area:1898}, south-east of the digsite."] = "{npc:2888}独自在挖掘场东南方的{area:1898}扎营。",
	-- ["{npc:3980} preaches by the inn."] = "{npc:3980}在旅店旁布道。",
	-- ["{npc:3980}, upstairs"] = "{npc:3980}：在楼上",
	-- ["{npc:4968}, on the top floor"] = "{npc:4968}，位于最顶层",
	-- ["{npc:5634} camps on the road east of {area:348}."] = "{npc:5634}在{area:348}东边的路上扎营。",
	-- ["{npc:5634}'s cocktail needs parts from Kalimdor: skip it."] = "{npc:5634}的鸡尾酒需要卡利姆多的材料：跳过。",
	-- ["{npc:5636}, beside the flight master at the top"] = "{npc:5636}，在顶层飞行管理员旁边",
	-- ["{npc:5636}, beside the flight master at the top; inside"] = "{npc:5636}，位于高处飞行管理员旁的屋内",
	-- ["{npc:7744}: the last guide binds here, so this usually ticks at once; below ground"] = "{npc:7744}在地下；上份指南已经在这里绑定炉石，通常会立即标记完成",
	-- ["{npc:7744}; below ground"] = "{npc:7744}；在地下",
	-- ["{npc:7884} keeps paying for necklaces: hand in any extras"] = "{npc:7884}会继续收购项链：交上多余的",
	-- ["{npc:7884}, inside"] = "{npc:7884}：在屋内",
	-- ["{quest:1450}, inside"] = "{quest:1450}：在屋内",
}
