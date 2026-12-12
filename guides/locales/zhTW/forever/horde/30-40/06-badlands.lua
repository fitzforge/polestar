-- Chinese (traditional) (zhTW): the guide forever/horde/30-40/06-badlands (forever/horde/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Into the Badlands
	-- {zone:1418} Badlands
	["Into the {zone:1418}"] = "進入{zone:1418}",
	-- {object:2673} Thandol Span · {zone:1437} Wetlands · {object:1668} Dun Algaz · {zone:1432} Loch Modan · {area:144} Thelsamar · {zone:1418} Badlands · {area:1877} Valley of Fangs
	["Head for the {object:2673}, the great bridge at Arathi's southern edge, cross it and follow the road south through the {zone:1437} to the {object:1668} tunnel into {zone:1432}. {area:144}, the dwarf town on the road in the middle of {zone:1432}, has guards who attack the Horde: leave the road before it and pass the town on the hills to its west. The road leaves {zone:1432} to the south into the {zone:1418}; follow it to the goblin camp in the {area:1877}."] = "前往{object:2673}，那是阿拉希南緣的大橋，過橋後沿路向南穿過{zone:1437}，進入{object:1668}隧道到{zone:1432}。{area:144}是{zone:1432}中部路邊的矮人鎮，鎮上的衛兵會攻擊部落：在到鎮子之前離開道路，從它西邊的丘陵繞過去。道路從{zone:1432}向南進入{zone:1418}；沿路走到{area:1877}的哥布林營地。",

	-- Step 2: Valley of Fangs
	-- {quest:1106} Martek the Exiled · {area:439} Shimmering Flats
	["{quest:1106}: Fizzle's letter from the {area:439}"] = "{quest:1106}：來自{area:439}的菲茲爾·銅栓的信",

	-- Step 3: Rigglefuzz: Pearl Diving
	-- {npc:2817} Rigglefuzz
	-- plural, as words: Blue Pearls = {item:4611} Blue Pearl · Giant Clams = {object:2744} Giant Clam
	["{npc:2817} buys nine Blue Pearls (Giant Clams on the sea floor, or the Auction House): this step shows only when you carry them."] = "",
	-- {item:4611} Blue Pearl
	["{item:4611}, in your bags"] = "",

	-- Step 4: The Dustbowl
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {area:1878} The Dustbowl
	["Head west along the road towards {area:340}; {npc:2921}'s camp sits in the {area:1878} halfway there."] = "沿路向西前往{area:340}；{npc:2921}的營地在半途的{area:1878}。",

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
	["{area:340} is the Horde fortress built into the cliffs at the zone's western edge. {quest:1418} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "{area:340}是建在地區西緣懸崖中的部落要塞。{quest:1418}站在{area:340}的上層，遠高於飛行管理員：沿坡道上去，箭頭無法區分上下層。",
	-- {quest:1418} Neeka Bloodscar · {area:75} Stonard
	["{quest:1418}: from Helgrum in {area:75}"] = "",
	-- {area:75} Stonard
	["for Helgrum in {area:75}, around level 42"] = "給{area:75}的赫格拉姆，約42級時",
	-- {npc:6868} Jarkal Mossmeld
	["{npc:6868}, inside"] = "{npc:6868}，在裡面",
	-- {npc:269647} Mus'hale · {area:345} Agmond's End
	["{npc:269647}: Dustbelcher ogres east of {area:345}"] = "",

	-- Step 9: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "次級石元素",
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {npc:6868} Jarkal Mossmeld
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard
	["The small elementals (37-38) drift across the western flats between {area:340} and {npc:2921}'s camp (15.1,37.6 to 17.5,38.8), clear of the bigger Rock Elementals further east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "",

	-- Step 11: Badlands: kill these as you meet them
	-- {zone:1418} Badlands
	["{zone:1418}: kill these as you meet them"] = "{zone:1418}：遇到了就殺",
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
	["Rock Elementals"] = "石元素",
	-- {area:345} Agmond's End
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Malevolent Mirages = {npc:269756} Malevolent Mirage
	-- was: ["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "向東南穿過盆地，較大的石元素（39級）在{area:345}西邊的斜坡上，每隻都會掉落一塊石板。所有石元素都可能掉落{npc:6868}需要的石元素的碎片。小心：惡毒幻象（42級，精英）也會飄過這些斜坡。"
	["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "",

	-- Step 16: Agmond's End
	-- {area:345} Agmond's End · {area:1517} Uldaman
	["Theldurin sits among the dwarven ruins at {area:345}, just east of the elementals. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "塞爾杜林坐在{area:345}的矮人廢墟中，就在石元素東邊。他的石板就在{area:1517}洞口內側不遠處，旁邊有38級精英：這是組隊任務。",

	-- Step 17: Stonevault troggs
	["Stonevault troggs"] = "石窟穴居人",
	-- {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["The Stonevault Bonesnappers (39-40) dig along the southern canyon north of {area:345}, clear of Anathemus (45, rare)."] = "",

	-- Step 18: Valley of Fangs
	-- {area:1877} Valley of Fangs · {npc:4618} Martek the Exiled
	["Back north to the {area:1877} for {npc:4618}."] = "",
	-- {area:2240} Mirage Raceway · {area:484} Freewind Post · {zone:1446} Tanaris
	["for Fizzle at the {area:2240}, on the way from {area:484} to {zone:1446} around level 43"] = "給{area:2240}的菲茲爾，43級左右從{area:484}去{zone:1446}的路上",

	-- Step 19: Ancient Chest
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Keep north on the road to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "繼續沿道路向北前往{zone:1418}北部的{area:1517}入口：箱子就在洞口內。{npc:2932}和黑曜石魔像（38級）站在旁邊，暗爐挖掘者（35-36級）在隧道裡工作，全都是精英：讓隊伍待在一起。",
	["Below ground"] = "地下",

	-- Step 20: Agmond's End
	-- {area:1877} Valley of Fangs
	["Head back south down the road, past the {area:1877}."] = "沿路折返向南，經過{area:1877}。",

	-- Step 21: The Dustbowl
	-- {npc:2921} Lotwil Veriatus · {quest:711} Study of the Elements: Rock · {area:340} Kargath · {object:3202} Grom'gol
	["North-west across the basin to {npc:2921}'s camp for {quest:711}, then head west back to {area:340}: the next guide flies from {area:340} to {object:3202}."] = "",
	-- {npc:2921} Lotwil Veriatus · {area:340} Kargath · {object:3202} Grom'gol
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	-- was: ["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it."] = "{npc:2921}的下一項研究要西南峽谷裡巨型岩石元素（42-44級）的護腕，比你高出不少：放著別做。"
	["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it. The next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Head west back to {area:340}. {npc:5394} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "向西回到{area:340}。{npc:5394}在{area:340}的上層，就在飛行管理員上方高處：沿坡道上去，箭頭分不清層數。",
	-- ["Keep north on the road; the chest lies in the {area:1517} dig site, at the foot of the ruins north-west of the road."] = "沿著道路繼續向北；箱子在{area:1517}挖掘場，位於道路西北方遺跡的底部。",
	-- ["North-west across the basin to {npc:2921}'s camp. Short of Jarkal's shards? The Lesser Rock Elementals (37) on the flats west of the camp drop them about one kill in five."] = "穿過盆地向西北到{npc:2921}的營地。賈卡爾的碎片還不夠？營地以西平地上的次級岩石元素（37級）大約五個掉一個。",
	-- ["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "向東南穿過盆地，較大的石元素（39級）在{area:345}西邊的斜坡上，每隻都會掉落一塊石板。所有石元素都可能掉落{npc:6868}需要的石元素的碎片。小心：惡毒幻象（42級，精英）也會飄過這些斜坡。",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth.\nCareful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time. The Buzzards (37) you kill later for {npc:2817}'s wings drop gizzards too, more rarely."] = "老峭壁山狗和巨型禿鷲在{area:1878}南邊的盆地遊蕩。山狗會掉落顎骨和尖牙；巨型禿鷲掉落砂囊。小心：惡毒幻象（42級精英）在{zone:1418}四處飄移：離牠們遠一點。\n小心：巨型禿鷲是39-41級，41級的比39級的你高兩級：挑39和40級的打，一次拉一隻。之後為{npc:2817}的翅膀擊殺的禿鷲（37級）也會掉落砂囊，但機率較低。",
	-- ["The Stonevault troggs dig around the cave mouths south of the {area:1877}, on the way north from {area:345}; the Bonesnappers and Shamans drop the flakes. The Buzzards for {npc:2817}'s wings circle the hills between the {area:1877} and {area:345}."] = "石窟穴居人在{area:1877}以南的洞口周圍挖洞，就在從{area:345}往北的路上；碎骨者和薩滿掉薄片。{npc:2817}要的翅膀來自在{area:1877}和{area:345}之間丘陵上空盤旋的禿鷲。",
	-- ["The next guide flies from {area:340} to {object:3202}."] = "下一篇指南從{area:340}飛往{object:3202}。",
	-- ["The road north to {area:1517} runs through the {area:1877}: {npc:2817} and {npc:4618} take the wings and the flakes on the way."] = "北上去{area:1517}的路穿過{area:1877}：{npc:2817}和{npc:4618}會在途中收取翅膀和碎片。",
	-- ["The small elementals drift across the flats between {area:340} and {npc:2921}'s camp, on the road back east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "小型元素在{area:340}與{npc:2921}營地之間、往東回程路旁的平地上飄蕩。這個地區的每個岩石元素都可能掉落{npc:6868}的岩石元素碎片。",
	-- ["Theldurin sits among the dwarven ruins at {area:345}, south of the {area:1877}."] = "塞爾杜林坐在{area:1877}南邊{area:345}的矮人遺跡中。",
	-- ["{npc:2920}: only if you carry {item:2868} ({skill:164} or the Auction House)"] = "{npc:2920}：只有在你帶著{item:2868}時（{skill:164}或拍賣場）",
	-- ["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it."] = "{npc:2921}的下一項研究要西南峽谷裡巨型岩石元素（42-44級）的護腕，比你高出不少：放著別做。",
}
