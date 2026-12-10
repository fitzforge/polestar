-- Chinese (traditional) (zhTW): the guide forever/collectibles/mounts/alliance/paladin-charger (forever/collectibles/mounts/alliance/paladin-charger.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Paladin Charger"] = "聖騎士軍馬",
	["Your epic mount at 60, summoned at will: the faster step up from the Warhorse."] = "60級的史詩坐騎，可隨時召喚：比戰馬更快的升級。",

	-- Step 1: Lord Grayson Shadowbreaker (Ironforge)
	-- {npc:5149} Brandur Ironhammer · {object:32362} Mystic Ward · {quest:7670} Lord Grayson Shadowbreaker · {zone:1453} Stormwind
	["At 60 {npc:5149} in the {object:32362} sends you to {quest:7670} in {zone:1453}'s Cathedral of Light."] = "60級時，{object:32362}的{npc:5149}會派你去找{zone:1453}光明大教堂的{quest:7670}。",

	-- Step 2: Lord Grayson Shadowbreaker
	-- {spell:23214} Summon Charger · {area:2279} Stratholme · {area:2057} Scholomance · {item:14047} Runecloth · {item:8836} Arthas' Tears · {npc:6171} Duthorian Rall
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["The {spell:23214} chain is long: {area:2279}, Dire Maul West and {area:2057} with a group, 350 gold in donations, and materials worth several hundred more (6 Arcanite Bars, 40 {item:14047}, 10 {item:8836}, two diamonds). Start saving early. Lord Grayson stands in the Cathedral of Light, {npc:6171} nearby."] = "{spell:23214}的任務鏈很長：要組隊去{area:2279}、厄運之槌西區和{area:2057}，捐款350金幣，材料還值好幾百金（6塊奧金錠、40個{item:14047}、10個{item:8836}、兩顆鑽石）。儘早開始攢錢。格雷森領主站在光明大教堂裡，{npc:6171}就在旁邊。",
	-- {npc:6171} Duthorian Rall
	["{npc:6171}, Cathedral of Light"] = "{npc:6171}，光明大教堂",

	-- Step 3: High Priest Rohan
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward
	["{npc:11406}, the priest trainer, walks about the {object:32386} in {zone:1455}'s {object:32362}. He gives you his censer for a donation of 150 gold, taken at the hand-in. Keep the censer."] = "{npc:11406}，牧師訓練師，在{zone:1455}的{object:32362}中的{object:32386}一帶走動。只要你捐150金幣（交任務時收取），他就會把香爐給你。把香爐留著。",
	-- {npc:11406} High Priest Rohan
	["{npc:11406}: 150 gold"] = "{npc:11406}：150金幣",

	-- Step 4: Back to Lord Grayson
	["Back to Lord Grayson"] = "回到格雷森公爵那裡",
	-- {item:18752} Exorcism Censer · {area:2627} Terrordale
	["Lord Grayson blesses the censer into the {item:18752} for {area:2627}."] = "格雷森領主把香爐祝福成{item:18752}，用於{area:2627}。",

	-- Step 5: Fly to Chillwind Camp
	-- {area:3197} Chillwind Camp
	["Fly to {area:3197}"] = "飛往{area:3197}",
	-- {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {area:2627} Terrordale
	["Fly to {area:3197} in the {zone:1422} for the ride to {area:2627}."] = "",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453}飛行管理員",

	-- Step 6: Terrordale
	-- {area:2627} Terrordale · {zone:1423} Eastern Plaguelands · {area:2279} Stratholme · {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {area:2619} Thondroril River
	["{area:2627} lies in the far north-west of the {zone:1423}, west of the {area:2279} gates: from {area:3197} in the {zone:1422}, ride north-east over the {area:2619}."] = "",

	-- Step 7: Exorcising Terrordale
	-- {object:179747} Terrordale Haunting Spirit · {item:18752} Exorcism Censer · {spell:7713} Wailing Dead · {spell:2878} Turn Undead
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit
	-- was: ["{area:2627} lies in the far north-west of the {zone:1423}, west of the {area:2279} gates. Stand inside a green glowing patch on the ground (a {object:179747}; some are inside the ruined houses) and use the {item:18752}: up to three Terrordale Spirits (level 59-60) rise and attack. Their {spell:7713} lowers all your stats by 30%: fight them one at a time and use {spell:2878}. The patches come back quickly; several paladins can work side by side."] = "{area:2627}位於{zone:1423}最西北，{area:2279}大門以西。站在地上綠色發光的斑塊裡（是一個{object:179747}；有些在廢墟房屋內），使用{item:18752}：最多三個恐懼谷幽靈（59-60級）會升起攻擊。它們的{spell:7713}會把你所有屬性降低30%：一次只打一個，並使用{spell:2878}。斑塊恢復很快；幾名聖騎士可以並肩作業。"
	["Stand inside a green glowing patch on the ground (a {object:179747}; some are inside the ruined houses) and use the {item:18752}: up to three Terrordale Spirits (level 59-60) rise and attack. Their {spell:7713} lowers all your stats by 30%: fight them one at a time and use {spell:2878}. The patches come back quickly; several paladins can work side by side."] = "",
	-- {item:18752} Exorcism Censer
	["{item:18752}, inside a green patch"] = "{item:18752}，在綠色斑塊內",
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit
	["Terrordale Spirits x25"] = "恐懼谷的靈魂 x25",

	-- Step 8: Lord Grayson Shadowbreaker
	["Lord Grayson takes the censer back."] = "格雷森領主收回了香爐。",

	-- Step 9: Grimand Elmore
	-- {npc:1416} Grimand Elmore · {zone:1453} Stormwind · {object:28027} Dwarven District · {item:18753} Arcanite Barding
	["{npc:1416} works in {zone:1453}'s {object:28027}. He forges the {item:18753} from your materials and 150 gold."] = "{npc:1416}在{zone:1453}的{object:28027}工作。他會用你的材料和150金幣打造{item:18753}。",

	-- Step 10: Grimand Elmore's materials
	-- {npc:1416} Grimand Elmore
	["{npc:1416}'s materials"] = "{npc:1416}的材料",
	-- {item:14047} Runecloth · {area:2255} Everlook · {area:2577} Dire Maul · {item:8836} Arthas' Tears · {skill:182} Herbalism · {area:3197} Chillwind Camp · {item:12360} Arcanite Bar · {item:12359} Thorium Bar · {item:12363} Arcane Crystal
	["{item:14047} drops from humanoids of level 50 and up ({area:2255}'s Bruisers, the Scarlet Crusade in the Plaguelands, the {area:2577} ogres). {item:8836} is a Plaguelands herb ({skill:182} 220), common around {area:3197}. An {item:12360} is an alchemist's transmute from a {item:12359} and an {item:12363}, once every two days per alchemist: ask a guild alchemist early, or buy the bars. The Auction House sells all three."] = "{item:14047}由50級以上人形生物掉落（{area:2255}的打手、瘟疫之地的血色十字軍、{area:2577}的食人魔）。{item:8836}是瘟疫之地的草藥（{skill:182} 220），在{area:3197}一帶常見。一個{item:12360}是鍊金師用{item:12359}和{item:12363}轉化來的，每位鍊金師每兩天一次：早點找公會鍊金師，或者直接買錠。這三樣拍賣行都有賣。",
	-- {item:14047} Runecloth
	["{item:14047} x40"] = "{item:14047}×40",
	-- {item:8836} Arthas' Tears
	["{item:8836} x10"] = "{item:8836}×10",
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["Arcanite Bars x6: an alchemist, or the Trade District Auction House"] = "奧金錠 x6：鍊金術師，或貿易區的拍賣場",

	-- Step 11: Stratholme Holy Water
	-- {area:2279} Stratholme · {zone:1423} Eastern Plaguelands
	-- plural, as words: Stratholme Supply Crates = {object:181085} Stratholme Supply Crate
	["{area:2279} is a dungeon for a group of five at 58-60, at the north end of the {zone:1423}. Stratholme Supply Crates along the streets of both halves hold the Holy Water, one to three each; they come back after three minutes. Some crates let out a swarm of plagued rats or maggots: be ready. The main gate (the Scarlet half) needs no key."] = "{area:2279}是供58-60級五人小隊進入的地城，位於{zone:1423}北端。兩半城區街道旁的斯坦索姆補給箱裡裝著聖水，每個一到三份；三分鐘後恢復。有些箱子會放出一群瘟疫鼠或蛆蟲：做好準備。正門（血色區那一半）不需要鑰匙。",
	-- plural, as words: Stratholme Supply Crates = {object:181085} Stratholme Supply Crate
	["Stratholme Supply Crates, inside"] = "斯坦索姆補給箱，室內",

	-- Step 12: Grimand Elmore
	-- {npc:1416} Grimand Elmore · {item:18753} Arcanite Barding
	["Bring the materials and 150 gold, taken at the hand-in. {npc:1416} walks to his forge and hands you the {item:18753}."] = "帶上材料，外加150金幣，交任務時收取。{npc:1416}會走到他的鍛造爐旁，把{item:18753}交給你。",
	-- {npc:1416} Grimand Elmore
	["{npc:1416}: 150 gold"] = "{npc:1416}：150金幣",

	-- Step 13: Lord Grayson Shadowbreaker
	["Lord Grayson keeps the barding for now: you get it back with the next quest."] = "格雷森領主暫時保留馬鎧：下一個任務會還給你。",
	-- {npc:928} Lord Grayson Shadowbreaker · {item:18753} Arcanite Barding
	["{npc:928}: the {item:18753}"] = "{npc:928}：{item:18753}",

	-- Step 14: Enriched Manna Biscuits
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Enriched Manna Biscuits"] = "可口的魔法點心",
	-- {object:2160} The Argent Dawn · {object:92525} Argent Dawn · {npc:10857} Argent Quartermaster Lightspark · {area:3197} Chillwind Camp · {npc:11536} Quartermaster Miranda Breechlock · {area:2268} Light's Hope Chapel
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["{object:2160} quartermasters sell Enriched Manna Biscuits, five for 60 silver, once the {object:92525} is Friendly with you: {npc:10857} at {area:3197} or {npc:11536} at {area:2268}. Scourgestones and the Plaguelands quests raise the standing."] = "{object:92525}對你友善後，{object:2160}軍需官會出售強化法力餅乾，五個60銀幣：{area:3197}的{npc:10857}或{area:2268}的{npc:11536}。天譴石和瘟疫之地的任務可以提升聲望。",
	-- {npc:10857} Argent Quartermaster Lightspark · {area:3197} Chillwind Camp
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Enriched Manna Biscuits: {npc:10857}, {area:3197}"] = "可口的魔法點心：{npc:10857}，{area:3197}",

	-- Step 15: Merideth Carlson
	-- {npc:2357} Merideth Carlson · {area:271} Southshore · {quest:7645} Manna-Enriched Horse Feed
	["{npc:2357} breeds horses in {area:271}'s stable. She makes the {quest:7645} from the 20 biscuits and 50 gold, taken at the hand-in."] = "{npc:2357}在{area:271}的馬廄養馬。她會用20個餅乾和50金幣製作{quest:7645}，在繳交時收取。",

	-- Step 16: Dire Maul: Tendris Warpwood
	-- {area:2577} Dire Maul · {zone:1444} Feralas · {item:18249} Crescent Key · {npc:11489} Tendris Warpwood · {npc:11459} Ironbark Protector · {quest:7643} Ancient Equine Spirit · {item:18753} Arcanite Barding
	["{area:2577} lies in central {zone:1444}. From the gate at the foot of the ruins, walk up through the outer courtyards to the West wing's door at their north end; it needs a {item:18249} (from Pusillin in Dire Maul East) or a rogue's lockpicking. {npc:11489} (level 60 elite) stands at the far end of the West wing's first courtyard. Once attacked he calls every {npc:11459} still alive in the courtyard: kill them first. His death frees the {quest:7643}: talk to it to give it the horse feed and the {item:18753}, and it blesses the barding. A group of five at 60."] = "{area:2577} 位於 {zone:1444} 中部。從廢墟腳下的大門沿路向上，穿過外庭院，抵達北端的西區大門；需要 {item:18249}（由厄運之槌東區的普希林掉落）或潛行者開鎖。{npc:11489}（60 級精英）站在西區第一個庭院的最深處。他一旦受到攻擊，就會召來庭院裡所有仍然存活的 {npc:11459}：先清掉它們。他死亡後會釋放 {quest:7643}：與它交談，將馬糧和 {item:18753} 交給它，它就會祝福鎧甲。需要一支 60 級五人小隊。",
	["Dire Maul West's door"] = "厄運之槌西區的門",
	-- {npc:11489} Tendris Warpwood
	["{npc:11489}, inside the West wing"] = "{npc:11489}，在西區裡",

	-- Step 18: Two diamonds
	["Two diamonds"] = "兩顆鑽石",
	-- {item:12800} Azerothian Diamond · {item:18335} Pristine Black Diamond · {npc:14695} Lord Blackwood
	["An {item:12800} comes from Thorium veins and obsidian, about one vein in a hundred; a {item:18335} drops rarely from elites of level 59 and up (Revanchion and {npc:14695} about one kill in nine and one in a hundred). The Auction House is the usual source of both."] = "一個{item:12800}來自瑟銀礦脈和黑曜石，大約每一百個礦脈出一個；{item:18335}由59級以上精英稀有掉落（雷萬奇恩和{npc:14695}大約九次擊殺出一次、每一百次出一次）。兩者通常都在拍賣行買。",

	-- Step 19: Lord Grayson Shadowbreaker
	-- {item:18804} Lord Grayson's Satchel · {item:18746} Divination Scryer · {item:18792} Blessed Arcanite Barding
	["Lord Grayson hands you {item:18804}: open it for the {item:18746} and the {item:18792}. Keep both."] = "格雷森領主交給你{item:18804}：開啟它，取出{item:18746}和{item:18792}。兩樣都留著。",
	-- {item:18792} Blessed Arcanite Barding
	["{item:18792}, from the satchel"] = "{item:18792}，來自揹包",

	-- Step 20: The Great Ossuary
	-- {area:2057} Scholomance · {area:2298} Caer Darrow · {zone:1422} Western Plaguelands · {item:13704} Skeleton Key · {object:179746} The Great Ossuary (no name in this language: may be words) · {item:18746} Divination Scryer · {spell:1105} Seal of Wisdom · {npc:14516} Death Knight Darkreaver · {item:18749} Charger's Lost Soul · {item:18792} Blessed Arcanite Barding · {npc:14568} Darkreaver's Fallen Charger
	["{area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}; the door needs the {item:13704} (The Key to {area:2057}). Clear the {object:179746}, Rattlegore's room in the basement, then use the {item:18746} at its centre. Four waves of spirits come, each ending with an Aspect: players judge them with {spell:1105}, Justice, Righteousness and then Light, which stuns them. {npc:14516} (level 62 elite) comes after the last; he mind-controls players. Loot the {item:18749}, use it inside the Ossuary to redeem it, and give it and the {item:18792} to {npc:14568}. If the group wipes, the gates lock and the scryer is gone: abandon the quest and take it again from Lord Grayson for a new satchel. A group of five at 60. Again Into the {object:179746}, after the mount, lets you fight him again."] = "{area:2057} 位於 {zone:1422} 東南部島上城鎮 {area:2298} 的地下；開門需要 {item:13704}（通往 {area:2057} 的鑰匙）。清空地下室血骨傀儡所在的 {object:179746}，然後在房間中央使用 {item:18746}。隨後會來四波幽靈，每波最後都有一個具象：玩家依次用 {spell:1105}、公正、正義和聖光進行審判，可將它們擊暈。最後一波結束後，{npc:14516}（62級精英）會出現；他會精神控制玩家。拾取 {item:18749}，在藏骨室內使用以將其救贖，然後將它和 {item:18792} 一起交給 {npc:14568}。如果小隊全滅，大門會鎖上，占卜器也會消失：放棄任務，再向格雷森公爵重接，以獲得新的揹包。需要五名60級玩家。獲得坐騎後，完成“再次進入{object:179746}”可再次挑戰他。",
	-- {item:18749} Charger's Lost Soul · {object:179746} The Great Ossuary (no name in this language: may be words)
	["{item:18749}, inside the {object:179746}"] = "{item:18749}，{object:179746}內",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["An {item:12800} comes from Thorium veins, a {item:18335} from the elites of the {zone:1422}, both rarely: the Auction House is the usual source."] = "{item:12800}來自瑟銀礦脈，{item:18335}來自{zone:1422}的精英怪，兩者都很稀有：通常從拍賣場取得。",
	-- ["At 60 {npc:5149} in the {object:32362} sends you to {quest:7638} in {zone:1453}'s Cathedral of Light."] = "60級時，{object:32362}的{npc:5149}會派你去找{zone:1453}光明大教堂的{quest:7638}。",
	-- ["Bring 150 gold for {npc:1416} along with the materials."] = "除了材料，再帶150金幣給{npc:1416}。",
	-- ["Supply Crates, inside"] = "補給箱，在裡面",
	-- ["The {spell:23214} chain is long: it takes you through {area:2279}, {area:2577} and {area:2057}, and costs about 350 gold in donations on top of the materials. Lord Grayson stands in the Cathedral of Light."] = "{spell:23214}任務鏈很長：會帶你進入{area:2279}、{area:2577}和{area:2057}，除了材料之外還要捐獻約350金幣。格雷森公爵站在光明大教堂裡。",
	-- ["he hands you the {item:18746}"] = "他會給你{item:18746}",
	-- ["{area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}. Use the {item:18746} in the heart of the {object:179746}'s basement, defeat the spirits it calls and then {npc:14516}, and give his Fallen Charger the {item:18799} and the {item:18792}. All are elite: bring a group. If the attempt fails, Lord Grayson gives you a new scryer through Again Into the {object:179746}."] = "{area:2057}位於{zone:1422}東南部的島上城鎮{area:2298}之下。在大藏骨堂地下室的中央使用{item:18746}，擊敗它召來的靈魂，再擊敗{npc:14516}，然後把{item:18799}和{item:18792}交給達克雷爾的墮落戰馬。全都是精英：請帶小隊。如果失敗，格雷森公爵會透過「重回大藏骨堂」給你新的預言水晶球。",
	-- ["{area:2279} is a group of five, level 58-60, at the north end of the {zone:1423}. The Supply Crates scattered through the city hold the {item:13180}."] = "{area:2279}是五人地城，等級58-60，位於{zone:1423}北端。散落在城中的補給箱裝有{item:13180}。",
	-- ["{area:2577} lies in central {zone:1444}; {npc:11489} guards the start of the West wing. Defeat him to free the {quest:7643}, feed it the {item:18775} and hand it the {item:18753} to bless. Bring a group."] = "{area:2577}位於{zone:1444}中部；{npc:11489}守在西區的入口。擊敗他以釋放{quest:7643}，餵牠{item:18775}，並把{item:18753}交給牠祝福。請帶小隊。",
	-- ["{area:2627} lies in the far north-west of the {zone:1423}, by the {zone:1422} border. Use the {item:18752} there to drive out the spirits, then defeat them."] = "{area:2627}位於{zone:1423}的最西北方，靠近{zone:1422}邊界。在那裡使用{item:18752}驅出靈魂，然後擊敗它們。",
	-- ["{area:2627} lies in the far north-west of the {zone:1423}, west of the {area:2279} gates. Stand inside a green glowing patch on the ground (a {object:179747}; some are inside the ruined houses) and use the {item:18752}: up to three Terrordale Spirits (level 59-60) rise and attack. Their {spell:7713} lowers all your stats by 30%: fight them one at a time and use {spell:2878}. The patches come back quickly; several paladins can work side by side."] = "{area:2627}位於{zone:1423}最西北，{area:2279}大門以西。站在地上綠色發光的斑塊裡（是一個{object:179747}；有些在廢墟房屋內），使用{item:18752}：最多三個恐懼谷幽靈（59-60級）會升起攻擊。它們的{spell:7713}會把你所有屬性降低30%：一次只打一個，並使用{spell:2878}。斑塊恢復很快；幾名聖騎士可以並肩作業。",
	-- ["{item:14047} drops from humanoids around level 50 and up; {item:8836} is an herb of the Plaguelands and {zone:1448}; Arcanite Bars are an {skill:171} transmute. The Auction House in {zone:1453}'s {object:2096} sells all three, and so do crafters."] = "{item:14047}由50級以上的人型生物掉落；{item:8836}是瘟疫之地和{zone:1448}的草藥；奧金錠是{skill:171}轉化產物。{zone:1453}{object:2096}的拍賣場三樣都有賣，工匠也有。",
	-- ["{npc:11406} is in {zone:1455}'s {object:32362}. Bring 150 gold: the censer is yours for a donation."] = "{npc:11406}在{zone:1455}的{object:32362}。帶150金幣：捐獻後香爐就歸你。",
}
