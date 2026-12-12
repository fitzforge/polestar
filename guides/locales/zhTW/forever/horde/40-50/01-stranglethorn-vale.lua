-- Chinese (traditional) (zhTW): the guide forever/horde/40-50/01-stranglethorn-vale (forever/horde/40-50/01-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "飛往{object:3202}",

	-- Step 2: Grom'gol Base Camp
	-- {npc:5814} Innkeeper Thulbek
	["{npc:5814}, by the flight master: hearth back here after the trainer trip at 40"] = "",
	-- {object:2076} Bubbling Cauldron · {npc:2519} Kin'weelay · {quest:1261} Marg Speaks · {npc:4791} Nazeer Bloodpike · {area:496} Brackenwall Village
	["the {object:2076} beside {npc:2519}: {quest:1261}, for {npc:4791} in {area:496} on the Dustwallow guide, where the crabs drop the pendant"] = "",
	-- {npc:2497} Nimboya · {quest:2932} Grim Message · {zone:1425} Hinterlands
	["{npc:2497}: {quest:2932}, for the {zone:1425}, around level 48"] = "",
	-- {npc:2465} Far Seer Mok'thardin · {quest:570} Mok'thardin's Enchantment
	["{npc:2465}: {quest:570} (deferred from 30-40/03 to run on-level)"] = "",
	-- {npc:2497} Nimboya · {quest:582} Headhunting
	["{npc:2497}: {quest:582} (deferred from 30-40/03 to run on-level)"] = "",
	-- {npc:2519} Kin'weelay · {quest:596} Bloody Bone Necklaces
	["{npc:2519}: {quest:596} (deferred from 30-40/03 to run on-level)"] = "",
	-- {npc:1148} Nerrist · {quest:97453} Weed Whacked
	["{npc:1148}: {quest:97453} (deferred from 30-40/03 to run on-level)"] = "",

	-- Step 3: Kin'weelay: The Gurubashi Legends of Old
	-- {npc:2519} Kin'weelay
	["{npc:2519}: catch-up if not completed in 30-40/05"] = "",

	-- Step 4: Kin'weelay: Locating the Lost City
	-- {npc:2519} Kin'weelay · {area:104} Vile Reef · {object:3202} Grom'gol
	-- was: ["{npc:2519}: the cavern entrance under the {area:104}, west of the camp"] = "{npc:2519}：洞穴入口在營地西邊的{area:104}底下"
	["{npc:2519}: the cavern entrance under the {area:104}, west of {object:3202}"] = "",

	-- Step 5: The Vile Reef
	-- {quest:95770} Locating the Lost City · {object:3202} Grom'gol · {area:104} Vile Reef
	-- was: ["{quest:95770}: west of {object:3202}, swim out over the {area:104} and dive to the cavern entrance in the reef; the quest completes as you find it. Leave the cavern for now: the jungle stalkers are south along the coast."] = "{quest:95770}：在{object:3202}西邊，游到{area:104}上方，潛到礁石中的洞穴入口；找到時任務就會完成。先別進洞穴：叢林捕獵者在沿海岸往南的地方。"
	["{quest:95770}: west of {object:3202}, swim out over the {area:104} and dive to the cavern entrance in the reef; the quest completes as you find it. Leave the cavern for now."] = "",
	-- {area:16550} Drowned City
	["the {area:16550}'s entrance, underwater"] = "{area:16550}的入口，在水下",

	-- Step 6: Northern Stranglethorn: Bloodscalps, Weeds and Shadowmaw
	["Northern Stranglethorn: Bloodscalps, Weeds and Shadowmaw"] = "",
	-- {object:3202} Grom'gol
	-- plural, as words: Bloodscalp Headhunters = {npc:671} Bloodscalp Headhunter · Carnivorous Weeds = {npc:269175} Carnivorous Weed · Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Clear the deferred 36-38 northern Stranglethorn quests on-level before heading south: Bloodscalp Headhunters along the southern edge of Zul'Kunda, Carnivorous Weeds west of Mosh'Ogg, and Shadowmaw Panthers and Tigresses south-east of {object:3202}."] = "",

	-- Step 7: Zul'Kunda: Fall of Gurubashi
	-- {object:52} Fall of Gurubashi
	["Zul'Kunda: {object:52}"] = "",
	-- {object:52} Fall of Gurubashi
	["from the {object:52}, in the ruins"] = "來自{object:52}，在廢墟裡",

	-- Step 8: Shadowmaw Panthers
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Shadowmaw Panthers"] = "深喉獵豹",
	-- {quest:192} Panther Mastery · {object:3202} Grom'gol
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther · Elder Shadowmaw Panthers = {npc:1713} Elder Shadowmaw Panther
	["{quest:192} is still open: finish the Shadowmaw Panthers (37-38) in the same hills north-east of {object:3202}. They use Sneak, so they show only when you are close: pull them one at a time, and leave the Elder Shadowmaw Panthers (42-43) alone."] = "",

	-- Step 9: Lashtail Raptors
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["Lashtail Raptors"] = "鞭尾迅猛龍",
	-- {quest:195} Raptor Mastery · {object:3202} Grom'gol
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["{quest:195} is still open: the Lashtail Raptors (35-36) hunt the jungle between {object:3202} and Nesingwary's camp, on your way north."] = "{quest:195}仍未完成：鞭尾迅猛龍（35-36級）在{object:3202}和奈辛瓦裏營地之間的叢林中狩獵，順路向北。",

	-- Step 10: Nesingwary's camp: Raptor Mastery
	-- {quest:195} Raptor Mastery
	["Nesingwary's camp: {quest:195}"] = "",
	-- {npc:715} Hemet Nesingwary
	["{npc:715} (catch-up if not handed in on 30-40/05)"] = "",

	-- Step 11: Nesingwary's camp
	["Nesingwary's camp"] = "奈辛瓦里的營地",
	["Head north up the road; the hunters camp on the hill above the river."] = "沿道路向北走；獵人在河流上方的山丘上紮營。",

	-- Step 12: Sin'Dall
	-- {npc:729} Sin'Dall · {npc:717} Ajeck Rouack
	["{npc:729}, the tiger {npc:717} sent you after on your last visit, prowls the hilltop just south-west of the camp."] = "{npc:729}，就是你上次來時{npc:717}派你去追的老虎，在營地西南邊不遠的山頂徘徊。",

	-- Step 15: Nesingwary's camp
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "你在路線之前來這裡時錯過了這一步：現在先做它。它很快，還會開啟後面的任務。",

	-- Step 16: The Green Hills of Stranglethorn
	-- {npc:716} Barnil Stonepot · {quest:338} The Green Hills of Stranglethorn
	["{npc:716} collects the pages of {quest:338}: the trolls of the vale drop them now and then. Take his quest; each chapter he takes once you have all its pages."] = "{npc:716}收集{quest:338}的書頁：谷中的食人妖偶爾會掉落。接下他的任務；每一章在你湊齊所有書頁後交給他。",

	-- Step 17: Chapter I
	-- {npc:716} Barnil Stonepot
	["{npc:716}: every page of chapter I is in your bags"] = "{npc:716}：第一章的每一頁都在你的背包裡",

	-- Step 18: Chapter II
	-- {npc:716} Barnil Stonepot
	["{npc:716}: every page of chapter II is in your bags"] = "{npc:716}：第二章的每一頁都在你的背包裡",

	-- Step 19: Chapter III
	-- {npc:716} Barnil Stonepot
	["{npc:716}: every page of chapter III is in your bags"] = "{npc:716}：第三章的每一頁都在你的背包裡",

	-- Step 20: Chapter IV
	-- {npc:716} Barnil Stonepot
	["{npc:716}: every page of chapter IV is in your bags"] = "{npc:716}：第四章的每一頁都在你的背包裡",

	-- Step 21: The Green Hills of Stranglethorn
	-- {npc:716} Barnil Stonepot
	["{npc:716}: the four chapters"] = "{npc:716}：四個章節",

	-- Step 22: Grom'gol Base Camp: northern hand-ins
	-- {area:117} Grom'gol Base Camp
	["{area:117}: northern hand-ins"] = "",
	-- {npc:2497} Nimboya · {quest:584} Bloodscalp Clan Heads · {npc:1061} Gan'zulah · {object:3202} Grom'gol
	["{npc:2497}: {quest:584} ({npc:1061} 41 waits for 40-50/02's {object:3202} landing at 42.5+)"] = "",
	-- {npc:2519} Kin'weelay · {quest:598} Split Bone Necklace
	["{npc:2519}: {quest:598}, the northern Skullsplitter ruins later in this guide"] = "",
	-- {npc:2465} Far Seer Mok'thardin
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["{npc:2465}: Jungle Stalkers next"] = "",

	-- Step 25: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "飛往{area:35}",
	-- {object:3202} Grom'gol
	["{object:3202} flight master"] = "{object:3202}飛行管理員",

	-- Step 26: Drizzlik
	-- {npc:2495} Drizzlik
	["{npc:2495}'s shop is in the building east of the inn."] = "{npc:2495}的商店在旅店東邊的建築裡。",
	-- {npc:2495} Drizzlik
	["{npc:2495}: the Snapjaw skins gathered earlier; inside"] = "{npc:2495}：之前收集的鉗嘴鱷皮；在裡面",

	-- Step 27: Booty Bay
	-- {area:35} Booty Bay
	["Gringer, the flight master, waits on {area:35}'s upper deck. The quest givers stand on the boardwalks around the harbour and in the inn."] = "飛行管理員格林格在{area:35}的上層平台等著。任務給予者站在港口周圍的木棧道上和旅店裡。",
	-- {npc:2495} Drizzlik · {npc:2635} Elder Saltwater Crocolisk · {object:3202} Grom'gol
	["{npc:2495}: the {npc:2635} suns on the coast north of {object:3202} (optional)"] = "",

	-- Step 28: Kebok
	-- {npc:737} Kebok
	["{npc:737} stands upstairs, beside the flight master."] = "{npc:737}站在樓上，飛行管理員旁邊。",
	-- {npc:737} Kebok
	-- plural, as words: Tumbled Crystals = {item:4106} Tumbled Crystal
	["{npc:737}: the Tumbled Crystals from the earlier Stranglethorn guide"] = "{npc:737}：上一份荊棘谷指南中的翻滾水晶（{item:4106}）",

	-- Step 29: Kebok
	-- {npc:737} Kebok
	["{npc:737}, upstairs, has his next errand now: the Skullsplitter tusks come from the trolls of Zul'Mamwe, later on this loop."] = "樓上的{npc:737}現在有下一個差事：劈顱獠牙來自祖瑪維的食人妖，在這趟路線稍後會去。",
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}，樓上",

	-- Step 30: Krazek: Rumors for Kravel
	-- {npc:773} Krazek · {npc:4452} Kravel Koalbeard · {area:2240} Mirage Raceway · {zone:1444} Feralas · {zone:1446} Tanaris
	["{npc:773}, upstairs in the inn, sends word back to {npc:4452} at the {area:2240} (handed in on the {zone:1444} & {zone:1446} guide's raceway stop)."] = "",

	-- Step 31: Booty Bay
	-- {npc:4631} Wharfmaster Lozgil
	["{npc:4631}, on the docks: Gazlowe's letter, if you carry it"] = "{npc:4631}，在碼頭上：如果你帶著加茲魯維的信",
	-- {npc:4631} Wharfmaster Lozgil · {quest:97332} Twice Misplaced Trust · {npc:259961} Wharfmaster Whizzbuzz · {area:16727} Powderfuse Port · {zone:2548} Riverglades
	["{npc:4631}: {quest:97332}, after Zimmix's rescue; the package goes to {npc:259961} at {area:16727}, in the {zone:2548} guide"] = "{npc:4631}：{quest:97332}，在救出辛米克斯之後；包裹要交給{zone:2548}指南中{area:16727}的{npc:259961}",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "“海狼”麥金利，在頂層",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, on the balcony beside MacKinley"] = "{npc:2496}，在麥金利旁邊的陽台上",
	-- {npc:2496} Baron Revilgaz · {area:37} Lake Nazferiti
	["{npc:2496}: Cozzle's footlocker is in his house by {area:37}, on your way north to Nesingwary"] = "",
	["Inside"] = "在裡面",

	-- Step 32: Bloodsail Correspondence
	-- {area:35} Booty Bay
	["Leave town by the tunnel; the note lies in the pirates' cove just north of {area:35}."] = "從隧道出城；字條在{area:35}北邊不遠的海盜海灣裡。",

	-- Step 34: Jungle Stalkers
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["Jungle Stalkers"] = "叢林捕獵者",
	-- {area:35} Booty Bay · {object:3202} Grom'gol · {npc:715} Hemet Nesingwary · {npc:730} Tethis · {quest:196} Raptor Mastery
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["North out of {area:35} and west of the road, the Jungle Stalkers (40-41) hunt the coast south of {object:3202}: take them for both Mok'thardin and {npc:715} in one pass. Pull one at a time and rest between fights.\nCareful: {npc:730}, a level 43 elite raptor, roams among the stalkers: leave him for {quest:196}'s group step."] = "",
	-- was: ["The naga explorers on the coast south of here (43-44) are for Bloads and Mok'thardin: keep both quests for your Stranglethorn stop at about 45."] = "這裡南邊海岸上的納迦探險者（43-44）是布洛茲和摩克薩爾丁的任務目標：兩個任務都留著，到約45級的荊棘谷停留點再做。"
	["The naga explorers on the coast south of here (42-43) are for Bloads and Mok'thardin: keep both quests for your Stranglethorn stop at about 43."] = "",

	-- Step 36: Venture Co. mine
	["Venture Co. mine"] = "風險投資公司礦坑",
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["East of the road, the goblins of the Venture Co. dig at the mine; work the Strip Miners (40-41) on the western slope and leave the level 42 Foremen and Surveyors further inside.\nCareful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp."] = "",

	-- Step 37: Foreman Cozzle's house
	-- {npc:4723} Foreman Cozzle
	["{npc:4723}'s house"] = "",
	-- {npc:4723} Foreman Cozzle · {area:37} Lake Nazferiti
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["North-east of Grom'gol: {npc:4723}'s house stands on the north shore of {area:37}. {npc:4723} (38) carries the key to his footlocker, inside the house; the Venture Co. Agents (39) stand in and around it: pull them one at a time."] = "",
	-- {object:20691} Cozzle's Footlocker
	["{object:20691}, inside the house"] = "",

	-- Step 38: Mistvale gorillas
	["Mistvale gorillas"] = "迷霧谷猩猩",
	-- {area:1737} Mistvale Valley · {quest:348} Stranglethorn Fever · {zone:2548} Riverglades
	-- plural, as words: Elder Mistvale Gorillas = {npc:1557} Elder Mistvale Gorilla
	["South of Grom'gol into {area:1737}: the Elder Mistvale Gorillas (40-41) roam around Unbagwa and drop both the sinew and the giblets. Any of them can drop a fang: if you will take {quest:348} with a group, keep ten for Unbagwa, whose Mokk (44) waits for your Stranglethorn stop after the {zone:2548}.\nCareful: the Elder Mistvale Gorillas (40-41) stand close together in the valley: pull one at a time."] = "",
	-- {quest:348} Stranglethorn Fever
	["Keep fangs from these same elders for Unbagwa ({quest:348}, with a group)."] = "從這些長者身上留著獠牙給安巴格瓦（{quest:348}，需要小隊）。",

	-- Step 39: Booty Bay
	-- {area:35} Booty Bay
	["Head south to {area:35}. Shaky Phillipe waits on the docks."] = "向南前往{area:35}。「病鬼」菲力浦在碼頭上等著。",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, on the balcony"] = "",
	-- {npc:2496} Baron Revilgaz · {area:2240} Mirage Raceway · {zone:1444} Feralas · {zone:1446} Tanaris
	["{npc:2496}: for Pozzik at the {area:2240}, on the {zone:1444} & {zone:1446} guide's way"] = "",
	-- {npc:737} Kebok
	["{npc:737}, upstairs: the tusks come from the Skullsplitters, later on this loop"] = "{npc:737}，在樓上：獠牙來自劈顱食人妖，本環線後段",
	-- {zone:2548} Riverglades
	-- was: ["MacKinley: keep it, the ghost pirates (43-44) wait for your Stranglethorn stop at about 45"] = "麥金利：留著，幽靈海盜（43-44）等約45級的荊棘谷停留點再打"
	["MacKinley: keep it, the ghost pirates (43-44) wait for your Stranglethorn stop after the {zone:2548}"] = "",
	-- {npc:2493} Dizzy One-Eye · {area:43} Wild Shore · {zone:2548} Riverglades
	["{npc:2493}: keep it for the {area:43} after the {zone:2548}"] = "",
	-- {npc:2487} Fleet Master Seahorn · {area:43} Wild Shore · {zone:2548} Riverglades
	["{npc:2487}: keep it for the {area:43} after the {zone:2548}"] = "",
	-- {npc:2488} Deeg · {area:43} Wild Shore · {zone:2548} Riverglades
	["{npc:2488}, on the top floor: keep it for the {area:43} after the {zone:2548}"] = "",

	-- Step 40: Whiskey Slim and Fin Fizracket
	-- {npc:2491} Whiskey Slim · {npc:2486} Fin Fizracket
	["{npc:2491} and {npc:2486}"] = "",
	-- {npc:2491} Whiskey Slim · {zone:1444} Feralas · {zone:1446} Tanaris · {area:35} Booty Bay
	["{npc:2491}, in the inn, and \"Sea Wolf\" MacKinley, on the top floor, offer these quests from level 40: pick them up now. Under 40, the {zone:1444} & {zone:1446} guide's {area:35} stop offers them again."] = "旅店裡的{npc:2491}和頂樓的“海狼”麥金利從40級起提供這些任務：現在就接。不到40級的話，{zone:1444}和{zone:1446}指南的{area:35}那一站會再次提供。",
	-- {npc:2491} Whiskey Slim · {zone:1425} Hinterlands
	["{npc:2491}, in the inn: his bottles wash up on the {zone:1425} coast, around level 48"] = "{npc:2491}，在旅店裡：他的酒瓶衝到{zone:1425}海岸上，大約48級",
	-- {quest:2872} Stoley's Debt · {zone:1446} Tanaris
	["MacKinley, on the top floor: {quest:2872}, for Stoley in {zone:1446}"] = "",

	-- Step 41: Fin Fizracket
	-- {quest:348} Stranglethorn Fever · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["Group quest: {quest:348} ends at {npc:1449} in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then {npc:1514} (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along."] = "小隊任務：{quest:348}在薄霧山谷的{npc:1449}處結束。交給他十顆大猩猩獠牙，他會召來三波大猩猩（41-42），一波接一波，然後是{npc:1514}（44）。玩家記錄中，開始此任務的27人裡有12人死在那裡。如果有一兩個朋友同行就接。",
	-- {npc:2486} Fin Fizracket · {zone:1444} Feralas · {object:3202} Grom'gol
	["{npc:2486}, beside the inn: Unbagwa's part on the {zone:1444} guide's {object:3202} stop"] = "{npc:2486}，在旅店旁邊：安巴格瓦那部分在{zone:1444}指南的{object:3202}那一站",

	-- Step 42: The Bloodsail ships
	["The Bloodsail ships"] = "血帆海盜船",
	-- {quest:624} Cortello's Riddle · {area:43} Wild Shore · {zone:1435} Swamp of Sorrows · {zone:1445} Dustwallow Marsh · {zone:1425} Hinterlands
	["The scroll, {quest:624}, lies on the decks of the three ships off the {area:43}, crewed by pirates of 42-45 who come in pairs, with captains of 45-48: take it with a group. Its chain runs on through the {zone:1435}, {zone:1445} and the {zone:1425}."] = "卷軸{quest:624}在{area:43}外海三艘船的甲板上，船員是成對出現的42-45級海盜，船長45-48級：請組小隊去拿。這條任務鏈會延續到{zone:1435}、{zone:1445}和{zone:1425}。",
	-- {zone:1435} Swamp of Sorrows
	["for a later stop in the {zone:1435}"] = "留待之後在{zone:1435}的一站",

	-- Step 43: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly back to {object:3202}: Zul'Mamwe's Skullsplitters are just east of it."] = "飛回{object:3202}：祖瑪維的劈顱巨魔就在它東邊。",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35}飛行管理員",

	-- Step 45: Zul'Mamwe
	["Zul'Mamwe"] = "祖瑪維廢墟",
	["The warriors in the northern ruins (39-40) drop both tusks and necklaces. Pull from the edge; leave the chief and his two guards to the south alone."] = "",

	-- Step 46: Kin'weelay
	-- {object:3202} Grom'gol
	["Head west to {object:3202}."] = "向西前往{object:3202}。",

	-- Step 47: Grom'gol Base Camp
	-- {npc:2464} Commander Aggro'gosh · {npc:256418} Krom'rosh · {area:16743} Rog'mar · {zone:2548} Riverglades
	["{npc:2464}: for {npc:256418} in {area:16743}, the {zone:2548}' Horde fort, in the next guide"] = "{npc:2464}：交給下一份指南中{zone:2548}部落要塞{area:16743}的{npc:256418}",
	-- {quest:584} Bloodscalp Clan Heads · {quest:570} Mok'thardin's Enchantment · {quest:621} Zanzil's Secret · {npc:737} Kebok · {area:35} Booty Bay · {zone:2548} Riverglades
	["Keep {quest:584} (584), {quest:570}, {quest:621} and {npc:737}'s tusks: Zul'Kunda's chiefs (41), Zanzil's camps, the naga coast and {area:35} come on your Stranglethorn stop after the {zone:2548}."] = "",

	-- Step 48: Riding at 40
	["Riding at 40"] = "40級騎術",
	-- {zone:2548} Riverglades · {quest:97194} Learning to Ride · {object:3202} Grom'gol · {zone:1454} Orgrimmar · {npc:4752} Kildar · {object:172958} Valley of Honor · {npc:3362} Ogunaro Wolfrunner · {zone:1444} Feralas
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first mount is free: take the trainer's quest, {quest:97194}, as you train, then the mount quest at the stables beside the trainer. Take the zeppelin from {object:3202}'s tower to {zone:1454}: {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel (more wolves 20 gold each). Then hearth back to {object:3202}, or take the zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "",
	-- {quest:97194} Learning to Ride
	["{quest:97194}: take it as you train"] = "",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "騎術訓練師{npc:4752}",

	-- Step 49: Learning to Ride to Ogunaro Wolfrunner
	-- {quest:97194} Learning to Ride · {npc:3362} Ogunaro Wolfrunner
	["{quest:97194} to {npc:3362}"] = "",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:97194} Learning to Ride
	["{npc:3362} takes {quest:97194} once you have trained, then gives you your first wolf for free through the next quest."] = "",

	-- Step 50: Your free wolf
	["Your free wolf"] = "",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:96994} Your First Riding Wolf
	["{npc:3362}'s {quest:96994}: talk to each wolf on show, then go back to {npc:3362} and pick the one you like as your reward. It's free, one first mount per character."] = "",
	["pick your wolf"] = "",

	-- Step 51: Riding at 40
	-- {zone:2548} Riverglades · {quest:97200} Learning to Ride · {object:3202} Grom'gol · {zone:1454} Orgrimmar · {zone:1411} Durotar · {area:367} Sen'jin Village · {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {zone:1444} Feralas
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first mount is free: take the trainer's quest, {quest:97200}, as you train, then the mount quest at the stables beside the trainer. Take the zeppelin from {object:3202}'s tower to {zone:1454} and go south down the {zone:1411} road to {area:367}: {npc:7953} teaches Trolls there, with {npc:7952}'s raptors (more colours 20 gold each). Then hearth back to {object:3202}, or take the zeppelin from {zone:1454} if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "",
	-- {quest:97200} Learning to Ride
	["{quest:97200}: take it as you train"] = "",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "騎術訓練師{npc:7953}",

	-- Step 52: Learning to Ride to Zjolnir
	-- {quest:97200} Learning to Ride · {npc:7952} Zjolnir
	["{quest:97200} to {npc:7952}"] = "",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride
	["{npc:7952} takes {quest:97200} once you have trained, then gives you your first raptor for free through the next quest."] = "",

	-- Step 53: Your free raptor
	["Your free raptor"] = "",
	-- {npc:7952} Zjolnir · {quest:96989} Your First Riding Raptor
	["{npc:7952}'s {quest:96989}: talk to each raptor on show, then go back to {npc:7952} and pick the one you like as your reward. It's free, one first mount per character."] = "",
	["pick your raptor"] = "",

	-- Step 54: Riding at 40
	-- {zone:2548} Riverglades · {quest:97204} Learning to Ride · {object:3202} Grom'gol · {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff · {area:222} Bloodhoof Village · {npc:3690} Kar Stormsinger · {npc:3685} Harb Clawhoof · {zone:1444} Feralas
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first mount is free: take the trainer's quest, {quest:97204}, as you train, then the mount quest at the stables beside the trainer. Take the zeppelin from {object:3202}'s tower to {zone:1454}, fly to {zone:1456} and ride down to {area:222}: {npc:3690} teaches Tauren there, with {npc:3685}'s kodos (more colours 20 gold each). Then hearth back to {object:3202}, or fly back to {zone:1454} for the {object:3202} zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1456} again at about 45."] = "",
	-- {quest:97204} Learning to Ride
	["{quest:97204}: take it as you train"] = "",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "騎術訓練師{npc:3690}",

	-- Step 55: Learning to Ride to Harb Clawhoof
	-- {quest:97204} Learning to Ride · {npc:3685} Harb Clawhoof
	["{quest:97204} to {npc:3685}"] = "",
	-- {npc:3685} Harb Clawhoof · {quest:97204} Learning to Ride
	["{npc:3685} takes {quest:97204} once you have trained, then gives you your first kodo for free through the next quest."] = "",

	-- Step 56: Your free kodo
	["Your free kodo"] = "",
	-- {npc:3685} Harb Clawhoof · {quest:96982} Your First Riding Kodo
	["{npc:3685}'s {quest:96982}: talk to each kodo on show, then go back to {npc:3685} and pick the one you like as your reward. It's free, one first mount per character."] = "",
	["pick your kodo"] = "",

	-- Step 57: Riding at 40
	-- {zone:2548} Riverglades · {npc:265756} Genn Fairweather · {quest:97018} Learning to Ride · {object:3202} Grom'gol · {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff · {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {area:17684} Fairweather Stables · {area:16638} Valanaar · {zone:1444} Feralas
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first Galestrider is free: take {npc:265756}'s quest, {quest:97018}, as you train, then his mount quest. Take the zeppelin from {object:3202}'s tower to {zone:1454} and fly to {zone:1456}: the skyboat to {zone:2521} leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes, and {npc:265756} teaches Skyborne at the {area:17684} in {area:16638}. Then hearth back to {object:3202}, or go back to {zone:1454} for the {object:3202} zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "",
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["{npc:265756}, riding trainer, at the {area:17684} in {area:16638}"] = "{npc:265756}，騎術訓練師，在{area:16638}的{area:17684}",

	-- Step 58: Riding at 40
	-- {zone:2548} Riverglades · {quest:97203} Learning to Ride · {object:3202} Grom'gol · {zone:1458} Undercity · {npc:4773} Velma Warnam · {area:159} Brill · {npc:4731} Zachariah Post · {zone:1444} Feralas · {zone:1446} Tanaris
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first mount is free: take the trainer's quest, {quest:97203}, as you train, then the mount quest at the stables beside the trainer. Take the zeppelin from {object:3202}'s tower to the {zone:1458}'s towers: {npc:4773} teaches the Forsaken in {area:159}, a short ride north, with {npc:4731}'s skeletal horses (more colours 20 gold each). Then hearth back to {object:3202}, or take the zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} & {zone:1446} guide passes the {zone:1458} again at about 45."] = "",
	-- {quest:97203} Learning to Ride
	["{quest:97203}: take it as you train"] = "",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}，騎術訓練師",

	-- Step 59: Learning to Ride to Zachariah Post
	-- {quest:97203} Learning to Ride · {npc:4731} Zachariah Post
	["{quest:97203} to {npc:4731}"] = "",
	-- {npc:4731} Zachariah Post · {quest:97203} Learning to Ride
	["{npc:4731} takes {quest:97203} once you have trained, then gives you your first skeletal horse for free through the next quest."] = "",

	-- Step 60: Your free skeletal horse
	["Your free skeletal horse"] = "",
	-- {npc:4731} Zachariah Post · {quest:96997} A Steed in Death as They Were in Life
	["{npc:4731}'s {quest:96997}: talk to each skeletal horse on show, then go back to {npc:4731} and pick the one you like as your reward. It's free, one first mount per character."] = "",
	["pick your skeletal horse"] = "",

	-- Step 61: Your mount at 40
	["Your mount at 40"] = "40級的坐騎",
	-- {zone:1454} Orgrimmar · {object:172960} Cleft of Shadow · {npc:6251} Strahad Farsan · {area:392} Ratchet · {zone:1444} Feralas
	["Warlocks don't buy riding: your mount is the Felsteed, from your class quest. Zevrost in {zone:1454}'s {object:172960} starts it and {npc:6251} in {area:392} teaches it, both on the {zone:1444} guide's {zone:1454} stop at about 45."] = "術士不用買騎術：你的坐騎是地獄戰馬，來自職業任務。由{zone:1454}{object:172960}的札爾伏斯特開啟，{area:392}的{npc:6251}教你學會，兩者都在{zone:1444}指南約45級的{zone:1454}停留點進行。",
	-- {zone:1454} Orgrimmar · {npc:6251} Strahad Farsan · {area:392} Ratchet · {zone:1444} Feralas
	["Felsteed: Zevrost in {zone:1454}, then {npc:6251} in {area:392}, on the {zone:1444} guide's {zone:1454} stop."] = "地獄戰馬：{zone:1454}的札爾伏斯特，接著是{area:392}的{npc:6251}，在{zone:1444}指南的{zone:1454}停留點。",

	-- Step 63: Nesingwary's Expedition
	["Head north up the road to the hunters' camp."] = "沿道路向北走到獵人營地。",

	-- Step 65: Raptor Mastery
	-- {npc:730} Tethis
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:730} is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone."] = "這些是精英怪：建議組小隊，找人一起打。{npc:730}是43級精英：大多數職業45級可單刷，但你可能需要幫手。獨自一人就跳過。",

	-- Step 66: Panther Mastery
	-- {npc:728} Bhag'thera
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:728} is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone."] = "這些是精英怪：建議組小隊，找人一起打。{npc:728}是40級精英：大多數職業42級可單刷，但你可能需要幫手。獨自一人就跳過。",

	-- Step 70: Big Game Hunter
	-- {npc:731} King Bangalash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:731} is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone.\nCareful: Tigers and stealthed shadowmaw panthers roam close to him. Clear them before you pull him. When he is pulled, {npc:731} calls for help from creatures within 20 yd."] = "這些是精英怪：建議組小隊，找人一起打。{npc:731}是43級精英：大多數職業45級可單刷，但你可能需要幫手。獨自一人就跳過。\n小心：老虎和潛行中的影喉黑豹在他附近遊蕩。拉他之前先清掉。被拉到時，{npc:731}會呼叫20碼內的生物幫忙。",

	-- Step 75: Into the Swamp of Sorrows
	-- {zone:1435} Swamp of Sorrows
	["Into the {zone:1435}"] = "進入{zone:1435}",
	-- {zone:1431} Duskwood · {zone:1430} Deadwind Pass · {npc:1776} Magtoor · {area:657} Harborage
	["Follow the road east from {zone:1431} through {zone:1430} into the swamp. {npc:1776} waits at the {area:657}, the draenei camp just off the road where it comes in from {zone:1430}."] = "沿道路從{zone:1431}向東穿過{zone:1430}進入沼澤。{npc:1776}在{area:657}等著，那是道路從{zone:1430}進來處旁邊的德萊尼營地。",

	-- Step 76: Stonard
	-- {area:75} Stonard
	["Head east to {area:75}, in the reeds south of the road."] = "向東前往道路南邊蘆葦叢中的{area:75}。",
	-- {npc:5591} Dar
	["{npc:5591}, inside"] = "{npc:5591}，在裡面",
	-- {npc:1442} Helgrum the Swift
	["{npc:1442}, upstairs"] = "{npc:1442}，樓上",
	-- {npc:1443} Fel'zerul
	["{npc:1443}, on the top floor"] = "{npc:1443}，在頂層",

	-- Step 77: Sawtooth crocolisks
	["Sawtooth crocolisks"] = "鹽齒鱷魚",
	-- {npc:5391} Galen Goodward · {area:75} Stonard
	["The crocolisks wallow in the pools around {npc:5391}'s camp and south towards {area:75}; about one in four drops a flank."] = "鹽齒鱷魚在{npc:5391}營地周圍和往南到{area:75}的水池中打滾；約四隻有一隻掉落側腹肉。",

	-- Step 78: Noboru the Cudgel
	-- {area:76} Fallow Sanctuary
	["Noboru wanders the clearing south-west of the {area:76}; his cudgel starts a quest."] = "木棒諾博魯在{area:76}西南方的空地遊蕩；他的木棒會開啟一個任務。",

	-- Step 79: Draenethyst crystals
	["Draenethyst crystals"] = "德萊尼水晶",
	-- {area:76} Fallow Sanctuary · {npc:5391} Galen Goodward
	["Head north-east to the {area:76}. The crystals stand along the way up to {npc:5391}'s cage."] = "向東北前往{area:76}。水晶沿著通往{npc:5391}籠子的路分布。",

	-- Step 80: Galen's Escape
	-- {npc:5391} Galen Goodward · {area:76} Fallow Sanctuary
	["{npc:5391} is held in the {area:76} in the swamp's north-east. Free him and follow him out, fighting off the swamp creatures that chase him."] = "{npc:5391}被關在沼澤東北部的{area:76}。釋放他並跟著他出去，擊退追趕他的沼澤生物。",

	-- Step 81: Galen's Strongbox
	-- {area:75} Stonard
	["His strongbox waits at his old camp north of {area:75}, on the way back west."] = "他的保險箱在{area:75}北邊他的舊營地，就在往西回去的路上。",

	-- Step 82: Harborage
	-- {area:657} Harborage · {zone:1430} Deadwind Pass
	["Head west along the road to the draenei camp at the {area:657}, near the way in from {zone:1430}."] = "",

	-- Step 84: Pool of Tears
	-- {area:75} Stonard · {quest:1424} Pool of Tears
	["Back east along the road, past {area:75}: the Atal'ai artifacts lie in the water and on the banks of the {quest:1424}. Only Sawfin Frenzies (38-40) swim there."] = "",

	-- Step 85: Misty Reed Post
	-- {npc:5592} Tok'Kar
	-- plural, as words: Sawtooth Snappers = {npc:1087} Sawtooth Snapper
	["Follow the road south-east to the small Horde post on the shore: {npc:5592} takes the crocolisk flanks. The Sawtooth Snappers (41-42) and Katar's murlocs wait for your next swamp visit."] = "",
	-- {npc:5592} Tok'Kar
	-- plural, as words: Sawtooth Snappers = {npc:1087} Sawtooth Snapper
	["{npc:5592}: the Sawtooth Snappers (41-42) wait for your next swamp visit"] = "",

	-- Step 86: Stonard
	-- {area:75} Stonard · {npc:1443} Fel'zerul · {quest:698} Lack of Surplus · {quest:1430} Fresh Meat
	["Back north-west along the road to {area:75}: {npc:1443}, on the top floor, takes the artifacts. {quest:698}' snappers, {quest:1430}'s crawlers and Katar's murlocs wait for your next swamp visit."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Below ground"] = "地下",
	-- ["Boat to {area:35}"] = "搭船前往{area:35}",
	-- ["Fly to the {area:1497}"] = "飛往{area:1497}",
	-- ["Fly to {area:392}"] = "飛往{area:392}",
	-- ["Follow the coast south. The naga explorers wade along the shore and carry the reed bundles; the {object:759} bubbles in the hills just east of them."] = "沿海岸向南。納迦探險者在岸邊涉水，身上帶著蘆葦束；{object:759}就在他們東邊的丘陵中冒泡。",
	-- ["From {area:2408} fly to {area:392}."] = "從{area:2408}飛往{area:392}。",
	-- ["From {object:3202} head east to the Skullsplitter ruins east of the Venture Co. mine; pull the headhunters and berserkers one at a time. One pile of trophy skulls stands on the ruins' north side. Every Skullsplitter can drop a tusk or a necklace: the necklaces are the slow part, so keep killing in the warriors' camp north of the ruins until you have them all. Careful: {npc:1059} (45) walks the south-western ruins with two guards; Speaking with {npc:1061}'s last piece, his Broken Armor, waits for your Stranglethorn stop at about 45."] = "從{object:3202}往東前往風險投資公司礦坑東邊的劈顱廢墟；一次拉一隻獵頭者和狂暴戰士。一堆戰利品顱骨在廢墟北側。每個劈顱巨魔都可能掉落獠牙或項鍊：項鍊掉得慢，所以在廢墟北邊的戰士營地持續擊殺直到湊齊。小心：{npc:1059}（45）帶著兩名護衛在西南廢墟巡邏；與{npc:1061}對話的最後一件，他的破損盔甲，留到約45級的荊棘谷停留點。",
	-- ["Further north, the goblins of the Venture Co. dig at the mine east of the road; miners, foremen, surveyors and tinkerers all drop the crystals.\nCareful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp."] = "再往北，風險投資公司的哥布林在道路東邊的礦坑挖掘；礦工、工頭、勘探員和修理工都會掉落水晶。\n小心：潛行中的影喉黑豹和荊棘谷母虎在營地周圍遊蕩。",
	-- ["Hand Unbagwa the fangs and stay by him: he calls three waves of gorillas, then {npc:1514}. Fight them one at a time."] = "把尖牙交給巫醫安巴格瓦並待在他身邊：他會召來三波猩猩，然後是{npc:1514}。一次對付一隻。",
	-- ["Head north to the Skullsplitter ruins east of the Venture Co. mine; pull the headhunters and berserkers one at a time. {npc:1059} guards the south-western ruins, and one pile of trophy skulls stands on the ruins' north side. Every Skullsplitter can drop a tusk or a necklace: the necklaces are the slow part, so keep killing in the warriors' camp north of the ruins until you have them all."] = "向北前往風險投資公司礦坑東邊的劈顱食人妖廢墟；一次只拉一隻劈顱獵頭者或劈顱狂戰士。{npc:1059}守在西南方的廢墟，一堆祖瑪維顱骨堆在廢墟北側。每個劈顱食人妖都可能掉落獠牙或項鍊：項鍊最花時間，所以在廢墟北邊的劈顱戰士營地持續擊殺，直到收集完畢。",
	-- ["Head west along the road to the draenei camp at the {area:657}, near the way in from {zone:1430}. {quest:698} goes to {npc:5592} at {area:1978} on the next swamp visit: keep the flanks."] = "沿道路向西前往{area:657}的德萊尼營地，靠近{zone:1430}的入口。{quest:698}要在下次來沼澤時交給{area:1978}的{npc:5592}：留著側腹肉。",
	-- ["Hearth to {area:35}"] = "用爐石回到{area:35}",
	-- ["Hearth to {object:3202}"] = "用爐石回到{object:3202}",
	-- ["Into the {area:8}"] = "進入{area:8}",
	-- ["Ironjaw Basilisks"] = "鐵齶蜥蜴",
	-- ["Jungle stalkers"] = "叢林捕獵者",
	-- ["Keep {quest:571}, {quest:621} and {npc:737}'s tusks: the Skullsplitter chief, Zanzil's camps, the naga coast and {area:35} come on your Stranglethorn stop at about 45, after the {zone:2548}."] = "留著{quest:571}、{quest:621}和{npc:737}的獠牙：劈顱首領、贊吉爾的營地、納迦海岸和{area:35}都在{zone:2548}之後、約45級的荊棘谷停留點進行。",
	-- ["MacKinley, on the top floor: for Stoley in {zone:1446}"] = "麥金利，在頂層：為{zone:1446}的斯托利",
	-- ["MacKinley: keep it, the ghost pirates (43-44) wait for your Stranglethorn stop at about 45"] = "麥金利：留著，幽靈海盜（43-44）等約45級的荊棘谷停留點再打",
	-- ["Naga shore and the {object:759}"] = "納迦海岸與{object:759}",
	-- ["North-east of Mistvale, Zanzil's followers camp in the jungle; every one of them can carry the mixture."] = "在迷霧谷東北方，流亡者贊吉爾的追隨者在叢林中紮營；每一個都可能帶著混合物。",
	-- ["Pirate ghosts"] = "海盜鬼魂",
	-- ["Ride back east past {area:75} and follow the road south-east to the small Horde post on the shore."] = "向東騎回去經過{area:75}，沿道路向東南前往海岸上的小型部落哨站。",
	-- ["Ride north-east to the {area:76}. The crystals stand along the way up to {npc:5391}'s cage."] = "向東北騎到{area:76}。水晶沿著通往{npc:5391}籠子的路分布。",
	-- ["Ride on north to {object:3202}."] = "繼續向北騎到{object:3202}。",
	-- ["Ride west along the road to the draenei camp at the {area:657}, near the way in from {zone:1430}. {quest:698} goes to {npc:5592} at {area:1978} on the next swamp visit: keep the flanks."] = "沿道路向西騎到{area:657}的德萊尼營地，靠近{zone:1430}的入口。{quest:698}要在下次來沼澤時交給{area:1978}的{npc:5592}：留著側腹肉。",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a Galestrider, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to {zone:1454} and fly to {zone:1456}: the skyboat to {zone:2521} leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes, and {npc:265756} teaches Skyborne at the {area:17684} in {area:16638}. Then back to {zone:1454} for the {object:3202} zeppelin. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "騎術需要40級，花費100金；學會後會得到一隻疾風行者，荊棘谷之後的{zone:2548}沒有坐騎要走很久。從{object:3202}的塔搭飛艇前往{zone:1454}，再飛到{zone:1456}：前往{zone:2521}的天空船從{zone:1456}北邊、{area:17045}南邊的懸崖出發，約每五分鐘一班，{npc:265756}在{area:16638}的{area:17684}教天裔騎術。然後回{zone:1454}搭往{object:3202}的飛艇。金錢不夠？跳過這個步驟：{zone:1444}指南約45級時會再經過{zone:1454}。",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to the {area:1497}'s towers: {npc:4773} teaches the Forsaken in {area:159}, a short ride north, with {npc:4731}'s skeletal horses (20 gold each). Then the zeppelin back to {object:3202}. Short of gold? Skip this step: the {zone:1435} guide passes the {area:1497} again at about 47."] = "騎術需要40級，花費100金；學會後會得到一隻坐騎，荊棘谷之後的{zone:2548}沒有坐騎要走很久。從{object:3202}的塔搭飛艇前往{area:1497}的飛艇塔：{npc:4773}在往北騎一小段的{area:159}教被遺忘者騎術，旁邊有{npc:4731}的骸骨戰馬（每隻20金）。然後搭飛艇回{object:3202}。金錢不夠？跳過這個步驟：{zone:1435}指南約47級時會再經過{area:1497}。",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to {zone:1454} and go south down the {zone:1411} road to {area:367}: {npc:7953} teaches Trolls there, with Zjolnir's raptors (20 gold each). Then back to the zeppelin for {object:3202}. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "騎術需要40級，花費100金；學會後會得到一隻坐騎，荊棘谷之後的{zone:2548}沒有坐騎要走很久。從{object:3202}的塔搭飛艇前往{zone:1454}，沿{zone:1411}的道路往南到{area:367}：{npc:7953}在那裡教食人妖騎術，旁邊有佐爾尼爾的迅猛龍（每隻20金）。然後回去搭飛艇前往{object:3202}。金錢不夠？跳過這個步驟：{zone:1444}指南約45級時會再經過{zone:1454}。",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to {zone:1454}, fly to {zone:1456} and ride down to {area:222}: {npc:3690} teaches Tauren there, with {npc:3685}'s kodos (20 gold each). Then fly back to {zone:1454} for the {object:3202} zeppelin. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1456} again at about 45."] = "騎術需要40級，花費100金；學會後會得到一隻坐騎，荊棘谷之後的{zone:2548}沒有坐騎要走很久。從{object:3202}的塔搭飛艇前往{zone:1454}，飛到{zone:1456}再騎下去到{area:222}：{npc:3690}在那裡教牛頭人騎術，旁邊有{npc:3685}的科多獸（每隻20金）。然後飛回{zone:1454}搭往{object:3202}的飛艇。金錢不夠？跳過這個步驟：{zone:1444}指南約45級時會再經過{zone:1456}。",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to {zone:1454}: {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel (wolves 20 gold each). Then the zeppelin back to {object:3202}. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "騎術需要40級，花費100金；學會後會得到一隻坐騎，荊棘谷之後的{zone:2548}沒有坐騎要走很久。從{object:3202}的塔搭飛艇前往{zone:1454}：{npc:4752}在{object:172958}的{npc:3362}狼舍旁教獸人騎術（狼每隻20金）。然後搭飛艇回{object:3202}。金錢不夠？跳過這個步驟：{zone:1444}指南約45級時會再經過{zone:1454}。",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (20 gold each) beside her. Ride back to the towers for the {object:3202} zeppelin."] = "騎術需要40級，花費100金幣；學會後會得到一匹坐騎。每個種族都向自己種族的訓練師學習：你的是{area:159}的{npc:4773}，從飛艇塔往北騎一小段就到，旁邊是{npc:4731}的骷髏馬（每匹20金）。之後騎回飛艇塔，搭乘前往{object:3202}的飛艇。",
	-- ["Sawtooth snappers"] = "鹽齒鉗嘴鱷",
	-- ["Skeletal horses: {npc:4731}, beside {npc:4773} in {area:159}."] = "骷髏馬：{npc:4731}，在{area:159}的{npc:4773}旁邊。",
	-- ["Skullsplitter warriors"] = "劈顱戰士",
	-- ["South of Booty Bay the Bloodsail swashbucklers camp on the {area:43}; the charts and the orders lie in their tents and in the rowboat beside the larger camp. Any Bloodsail can carry snuff and {npc:2493}'s eye, so keep killing until you have both."] = "在藏寶海灣南邊，血帆流氓在{area:43}紮營；海圖和命令在他們的帳篷裡，以及較大營地旁的小船裡。任何血帆海盜都可能帶著鼻煙和{npc:2493}的眼睛，所以持續擊殺直到兩樣都拿到。",
	-- ["Take the road north out of {area:35}; Unbagwa sits on a hill in {area:1737}, east of the road."] = "沿道路從{area:35}向北出城；巫醫安巴格瓦坐在{area:1737}道路東邊的山丘上。",
	-- ["The Jungle Stalkers (40-41) hunt the coast south of {object:3202}. They are well above you: pull one at a time and rest between fights."] = "叢林捕獵者（40-41級）在{object:3202}南邊的海岸獵食。牠們比你高很多：一次拉一隻，戰鬥之間休息。",
	-- ["The Jungle Stalkers (40-41) hunt the coast south of {object:3202}. They are well above you: pull one at a time and rest between fights.\nCareful: {npc:730}, a level 43 elite raptor, roams among the stalkers: leave him for {quest:195}'s group step."] = "叢林捕獵者（40-41級）在{object:3202}南邊的海岸獵食。牠們比你高很多：一次拉一隻，戰鬥之間休息。\n小心：{npc:730}是一隻43級精英迅猛龍，在捕獵者之間遊蕩：留給{quest:195}的小隊步驟。",
	-- ["The boat to {area:35} docks at the end of {area:392}'s pier."] = "前往{area:35}的船停靠在{area:392}碼頭的盡頭。",
	-- ["The gorillas roam the valley around Unbagwa. The elders drop the giblets; any of them can drop a fang."] = "猩猩在巫醫安巴格瓦周圍的山谷遊蕩。老邁的迷霧谷猩猩會掉落內臟；任何一隻都可能掉落尖牙。",
	-- ["The gorillas roam the valley around Unbagwa. The elders drop the giblets; any of them can drop a fang: if you will take {quest:348} with a group, keep ten for Unbagwa, whose Mokk (44) waits for your Stranglethorn stop at about 45.\nCareful: the Elder Mistvale Gorillas (40-41) stand close together in the valley: pull one at a time."] = "大猩猩在安巴格瓦周圍的山谷裡遊蕩。長者掉落內臟；任何一隻都可能掉落獠牙：如果你要和小隊一起接{quest:348}，就為安巴格瓦留十個，他的莫克（44）在你大約45級的荊棘谷那一站等著。\n小心：薄霧谷長者大猩猩（40-41）在山谷裡站得很近：一次拉一隻。",
	-- ["The gorillas roam the valley around Unbagwa. The elders drop the giblets; any of them can drop a fang: keep ten for Unbagwa, whose Mokk (44) waits for your Stranglethorn stop at about 45.\nCareful: the Elder Mistvale Gorillas (40-41) stand close together in the valley: pull one at a time."] = "猩猩在溫巴瓦周圍的山谷遊蕩。老邁的猩猩掉落內臟；任何一隻都可能掉落尖牙：留十顆給溫巴瓦，他的莫克（44級）等你約45級回到荊棘谷時再打。\n小心：老邁的迷霧谷猩猩（40-41級）在山谷中站得很近：一次拉一隻。",
	-- ["The last skulls are in the ruins a short ride west, on the way back to {object:3202}."] = "最後一批顱骨堆在往西不遠的廢墟中，就在返回{object:3202}的路上。",
	-- ["The naga explorers on the coast south of here (43-44) are for Bloads and Mok'thardin: keep both quests for your Stranglethorn stop at about 45."] = "這裡南邊海岸上的納迦探險者（43-44）是布洛茲和摩克薩爾丁的任務目標：兩個任務都留著，到約45級的荊棘谷停留點再做。",
	-- ["The next guide starts here and takes you to {zone:1446}."] = "下一份指南從這裡開始，帶你前往{zone:1446}。",
	-- ["The next trophy skulls stand in the small ruins just north of the warriors' camp.\nThe last skulls are in the ruins a short walk west, on the way back to {object:3202}."] = "下一批祖瑪維顱骨堆在劈顱戰士營地北邊不遠的小廢墟中。\n最後一批顱骨在往西走一小段的廢墟裡，就在回{object:3202}的路上。",
	-- ["The snappers line the strand south of the post."] = "鹽齒鉗嘴鱷散布在哨站南邊的海灘上。",
	-- ["The stalker raptors hunt the jungle south of {object:3202}, out towards the west coast."] = "叢林捕獵者迅猛龍在{object:3202}南邊的叢林狩獵，一直延伸到西海岸。",
	-- ["The stalker raptors hunt the jungle south of {object:3202}, out towards the west coast.\nCareful: the Jungle Stalkers (40-41) are thick here: pull one at a time and rest between fights."] = "叢林捕獵者迅猛龍在{object:3202}南邊的叢林狩獵，一直延伸到西海岸。\n小心：這裡叢林捕獵者（40-41）很密集：一次拉一隻，戰鬥之間休息。",
	-- ["The three ghostly pirates haunt the jungle north of {area:35}, near Zanzil's camps: {npc:2535} and {npc:2536} stand together, {npc:2537} further east."] = "三個海盜鬼魂在{area:35}北邊、贊吉爾營地附近的叢林出沒：{npc:2535}和{npc:2536}站在一起，{npc:2537}在更東邊。",
	-- ["The three ships lie off the {area:43}. The crews are 42-45, Stillwater 45, Keelhaul 46 and {npc:2546} 48: at 41 this is a fight for a group, or for the end of the guide. If you go, swim out and pull the crew to the rail one at a time. A scroll, {quest:624}, lies on the ships' decks: take it."] = "三艘船停在{area:43}外海。船員42-45級，斯蒂沃特船長45級，尼哈魯船長46級，{npc:2546}48級：41級時這是小隊的戰鬥，或留到本指南結束時。如果要去，就游過去，一次只把一名船員拉到船舷邊。船甲板上有一張卷軸{quest:624}：拿走它。",
	-- ["The {area:43}"] = "{area:43}",
	-- ["The {area:657}"] = "{area:657}",
	-- ["West of the expedition, the Bloodscalp chiefs {npc:1061} and {npc:1062} stand together in the ruins of Zul'Kunda. Clear their guards first, then pull them."] = "遠征隊營地西邊，血頂酋長{npc:1061}和{npc:1062}一起站在祖昆達廢墟中。先清掉他們的守衛，再把他們拉過來。",
	-- ["West of the expedition, the Bloodscalp chiefs {npc:1061} and {npc:1062} stand together in the ruins of Zul'Kunda. Clear their guards first, then pull them.\nOn the coast between Zul'Kunda and {object:3202} an {npc:2635} (level 38 elite) shares the spawns of the ordinary crocolisks: kill it if it is up and take its skin for {npc:2495}."] = "遠征隊營地西邊，血頂酋長{npc:1061}和{npc:1062}一起站在祖昆達廢墟中。先清掉他們的守衛，再把他們拉過來。\n在祖昆達廢墟和{object:3202}之間的海岸上，一隻{npc:2635}（38級精英）與普通鱷魚共用重生點：如果牠在就擊殺牠，並為{npc:2495}取下牠的皮。",
	-- ["West of the expedition, the Bloodscalp chiefs {npc:1061} and {npc:1062} stand together in the ruins of Zul'Kunda. Clear their guards first, then pull them. Stay on the Bloodscalps here until level 41: {quest:586}, at the cauldron next, sends you to Skullsplitters of 41-43.\nOn the coast between Zul'Kunda and {object:3202} an {npc:2635} (level 38 elite) shares the spawns of the ordinary crocolisks: kill it if it is up and take its skin for {npc:2495}."] = "遠征隊營地西邊，血頂酋長{npc:1061}和{npc:1062}一起站在祖昆達廢墟中。先清掉他們的守衛，再把他們拉過來。在這裡持續擊殺血頂食人妖直到41級：接下來在大鍋那裡接的{quest:586}會派你去打41-43級的劈顱食人妖。\n在祖昆達廢墟和{object:3202}之間的海岸上，一隻{npc:2635}（38級精英）與普通鱷魚共用重生點：如果牠在就擊殺牠，並為{npc:2495}取下牠的皮。",
	-- ["Your level 40 training is in the {area:1497}: fly there from {area:340}, train, and take the zeppelin from the towers outside the city to {object:3202}."] = "你的40級訓練在{area:1497}：從{area:340}飛過去，學習技能，然後從城外的飛艇塔搭飛艇前往{object:3202}。",
	-- ["Zanzil's camps"] = "贊吉爾的營地",
	-- ["Zeppelin to {object:3202}"] = "搭飛艇前往{object:3202}",
	-- ["Zul'Kunda"] = "祖昆達廢墟",
	-- ["for Stoley in {zone:1446}"] = "給{zone:1446}的斯杜雷",
	-- ["for a later stop in the {area:8}"] = "留待之後在{area:8}的一站",
	-- ["the {object:2076}"] = "{object:2076}",
	-- ["the {object:2076}, beside {npc:2497}"] = "{object:2076}，在{npc:2497}旁邊",
	-- ["{area:127}: kill these as you meet them"] = "{area:127}：遇到就殺",
	-- ["{area:1497} trainers"] = "{area:1497}訓練師",
	-- ["{area:340} flight master"] = "{area:340}飛行管理員",
	-- ["{area:392} pier"] = "{area:392}碼頭",
	-- ["{npc:2486}: {quest:348} (offered from 40), Unbagwa's part on the {zone:1444} guide's {object:3202} stop"] = "{npc:2486}：{quest:348}（40級起可接），溫巴格瓦的部分在{zone:1444}指南的{object:3202}停留點",
	-- ["{npc:2487}: keep it for the {area:43} at about 45"] = "{npc:2487}：留著，約45級時到{area:43}做",
	-- ["{npc:2488}, on the top floor: keep it for the {area:43} at about 45"] = "{npc:2488}，在頂樓：留著，約45級時到{area:43}做",
	-- ["{npc:2493}: keep it for the {area:43} at about 45"] = "{npc:2493}：留著，約45級時到{area:43}做",
	-- ["{npc:2495}, inside: the {item:4105}"] = "{npc:2495}，在屋內：{item:4105}",
	-- ["{npc:2495}: the {npc:2635} suns on the coast between Zul'Kunda and {object:3202}, later on this loop"] = "{npc:2495}：{npc:2635}在祖昆達廢墟和{object:3202}之間的海岸上曬太陽，在這趟路線稍後會遇到",
	-- ["{npc:2496}, on the balcony beside MacKinley, has one more errand: the fuel regulator blueprints from Cozzle's footlocker go to Pozzik at the {area:2240}, on the way to {zone:1446} around level 43."] = "{npc:2496}在麥金利旁邊的陽台上，還有一個差事：考索提箱裡的燃料調節器藍圖要交給{area:2240}的波茲克，在約43級前往{zone:1446}的路上。",
	-- ["{npc:2497}: for the {zone:1425}, around level 48"] = "{npc:2497}：給{zone:1425}，約48級",
	-- ["{npc:2519}: the cavern entrance under the {area:104}, west of the camp"] = "{npc:2519}：洞穴入口在營地西邊的{area:104}底下",
	-- ["{npc:2519}: the legend lies in Zul'Kunda, where this guide goes for {npc:1061}"] = "{npc:2519}：傳說在祖爾昆達，本指南會為{npc:1061}去那裡",
	-- ["{npc:2519}: the trophy skulls stand in the Skullsplitter ruins, later on this loop"] = "{npc:2519}：戰利品頭骨在劈顱食人妖的廢墟裡，本環線後段",
	-- ["{npc:773}, upstairs: for {quest:2864} in {area:976}"] = "{npc:773}，在樓上：給{area:976}的{quest:2864}",
	-- ["{quest:192} is still open: the Shadowmaw Panthers (37-38) stalk the jungle north of the mine, towards the Mosh'Ogg hills. They use Sneak, so they show only when you are close: pull them one at a time, and leave the Elder Shadowmaw Panthers (42-43) alone."] = "{quest:192}仍未完成：深喉獵豹（37-38級）在礦井北邊的叢林中潛行，朝向莫什奧格山丘。它們會潛行，所以只有靠近才會現身：一次只拉一隻，別去惹老年深喉獵豹（42-43級）。",
	-- ["{quest:95770}: west of {object:3202}, swim out over the {area:104} and dive to the cavern entrance in the reef; the quest completes as you find it. Leave the cavern for now: the jungle stalkers are south along the coast."] = "{quest:95770}：在{object:3202}西邊，游到{area:104}上方，潛到礁石中的洞穴入口；找到時任務就會完成。先別進洞穴：叢林捕獵者在沿海岸往南的地方。",
	-- ["{zone:1434} and the {zone:1435} at 40-43: {object:3202}, {area:35}'s pirates, Nesingwary's hunts and {area:75}."] = "40-43級的{zone:1434}和{zone:1435}：{object:3202}、{area:35}的海盜、奈辛瓦里的狩獵和{area:75}。",
	-- ["{zone:1458} trainers"] = "{zone:1458}的訓練師",
}
