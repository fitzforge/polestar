-- Chinese (traditional) (zhTW): the guide forever/miscellaneous/cozy-sleeping-bag (forever/miscellaneous/cozy-sleeping-bag.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:211527} Cozy Sleeping Bag · {item:221498} Old Toolbox
	["A trail of hidden notes across both continents: the {item:211527} at the end, a 12-slot {item:221498} on the way."] = "沿著藏在兩塊大陸各處的紙條尋找線索：最終獲得{item:211527}，途中還能拿到12格{item:221498}。",

	-- Step 1: The note in Westfall
	-- {zone:1436} Westfall
	["The note in {zone:1436}"] = "{zone:1436}的紙條",
	-- {zone:1436} Westfall
	["The chain opens at level 14. A burned-out campfire in western {zone:1436}, with a nailed plank beside it."] = "任務鏈在14級開放。{zone:1436}西部有一處燒盡的營火，旁邊釘著一塊木板。",

	-- Step 2: Its twin in the Barrens
	-- {zone:1413} Barrens
	["Its twin in the {zone:1413}"] = "{zone:1413}的另一處線索",
	-- {zone:1413} Barrens
	["The note's \"twin land\" is the {zone:1413}: the same burned-out campfire stands in the southern {zone:1413}."] = "紙條所說的另一片土地是{zone:1413}：同樣燃盡的營火位於{zone:1413}南部。",

	-- Step 3: The note in the Barrens
	-- {zone:1413} Barrens
	["The note in the {zone:1413}"] = "{zone:1413}的紙條",
	-- {zone:1413} Barrens
	["The chain opens at level 14. A burned-out campfire in the southern {zone:1413}, with a nailed plank beside it."] = "任務鏈在14級開放。{zone:1413}南部有一處燒盡的營火，旁邊釘著一塊木板。",

	-- Step 4: Along the coast to Westfall
	-- {zone:1436} Westfall
	["Along the coast to {zone:1436}"] = "沿海岸前往{zone:1436}",
	-- {object:3202} Grom'gol · {zone:1436} Westfall · {zone:1431} Duskwood
	["From {object:3202} follow Stranglethorn's west coast north to {zone:1436}, swimming where the beach runs out. It is shorter than the jungle road north and keeps you clear of Stranglethorn's level 30+ beasts and of {zone:1431}."] = "從{object:3202}沿荊棘谷西海岸向北前往{zone:1436}，沙灘沒了就游泳。這比向北走叢林道路更近，也能避開荊棘谷30級以上的野獸和{zone:1431}。",
	["Stranglethorn's west coast"] = "荊棘谷西海岸",

	-- Step 5: Its twin in Westfall
	-- {zone:1436} Westfall
	["Its twin in {zone:1436}"] = "{zone:1436}的另一處線索",
	-- {zone:1436} Westfall
	["The note's \"twin land\" is {zone:1436}: the same burned-out campfire stands in western {zone:1436}."] = "紙條所說的另一片土地是{zone:1436}：同樣燃盡的營火位於{zone:1436}西部。",

	-- Step 6: North into Ashenvale
	-- {zone:1440} Ashenvale
	["North into {zone:1440}"] = "",
	-- {area:458} Gold Road · {zone:1413} Barrens · {zone:1440} Ashenvale · {area:1276} Talondeep Path · {area:1702} Honor's Stand · {area:1703} Mor'shan Rampart
	["Follow the {area:458} north out of the {zone:1413} into {zone:1440}; the {area:1276} is a walk west from there. Don't take the pass west into Stonetalon: it runs through {area:1702}.\nCareful: at the border the road runs through the {area:1703}, whose level 40 guards attack Alliance. Leave the road before the rampart, pass well east of it and cross into {zone:1440} there."] = "",
	-- {zone:1440} Ashenvale
	["The road into {zone:1440}"] = "",

	-- Step 7: Stonetalon from the north
	["Stonetalon from the north"] = "從北邊進入石爪山脈",
	-- {zone:1413} Barrens · {area:1702} Honor's Stand · {area:2539} Malaka'jin · {area:460} Sun Rock Retreat · {area:467} Stonetalon Peak · {area:415} Astranaar · {area:1276} Talondeep Path · {zone:1440} Ashenvale
	["{zone:1413}' way into Stonetalon runs through {area:1702}, and the road on to the hills passes {area:2539} and {area:460}: all Horde posts. Come in from the north instead. With the {area:467} flight path, fly there and follow the road south. Otherwise fly to {area:415} and walk south-west to the {area:1276}, the tunnel from {zone:1440} into Stonetalon."] = "從{zone:1413}進入石爪山脈的路要經過{area:1702}，往山丘去的道路又經過{area:2539}和{area:460}：全都是部落的據點。改從北邊進來。如果有{area:467}的飛行路線，就飛過去再沿道路向南。否則飛往{area:415}，向西南走到{area:1276}，也就是從{zone:1440}通往石爪山脈的隧道。",

	-- Step 8: Stonetalon Mountains
	-- {area:460} Sun Rock Retreat · {zone:1442} Stonetalon Mountains · {object:424005} Pocket Litter
	["The next hideout is a small camp in the hills north-west of {area:460}, in the middle of the {zone:1442}. Leave the road where a path climbs west into the hills and follow it to the camp; the {object:424005} lies on a crate beside its tent."] = "下一個藏身處是{zone:1442}中部{area:460}西北山丘中的小營地。在有小徑向西爬上山丘的地方離開道路，沿小徑走到營地；{object:424005}就在帳篷旁的木箱上。",
	["Path into the hills"] = "上山小徑",

	-- Step 9: A hundred paces north
	["A hundred paces north"] = "向北一百步",
	-- {object:424005} Pocket Litter · {object:424012} Mound of Dirt
	["From the {object:424005} walk to the camp's western edge, where the arrow points first, and drop carefully down the steep slope north to the {object:424012} on the ledge below. A missed jump only slides you down: hug the cliff and walk back up."] = "",
	["The drop to the ledge"] = "",

	-- Step 10: Tarren Mill on the way
	-- {area:272} Tarren Mill
	["{area:272} on the way"] = "途經{area:272}",
	-- {area:272} Tarren Mill · {zone:1432} Loch Modan · {area:1057} Thoradin's Wall · {zone:1437} Wetlands
	["Passing {area:272} on the way to {zone:1432}? Set your Hearthstone here: after the dam, it brings you back next to {area:1057} instead of the long walk through the {zone:1437} and Arathi. Skip this step to keep your Hearthstone where it is."] = "前往{zone:1432}途中經過{area:272}？在這裡設定爐石：過了水壩後，它能把你帶回{area:1057}旁邊，省去穿過{zone:1437}和阿拉希的長途跋涉。若要讓爐石保持原處，就跳過這個步驟。",

	-- Step 11: The dam in Loch Modan
	-- {zone:1432} Loch Modan
	["The dam in {zone:1432}"] = "{zone:1432}的水壩",
	-- {area:146} Stonewrought Dam
	["The figurine is on a ledge just below the top of the {area:146}, on its north face. Step off slowly; walking backwards keeps you from overshooting the ledge."] = "雕像位於{area:146}北側、接近壩頂的巖臺上。慢慢挪下邊緣，倒退走可以避免衝過頭。",

	-- Step 12: The dam in Loch Modan
	-- {area:836} Dun Algaz
	["Careful: Mountaineers (level 30) guard both ends of the {area:836} pass and stand along the top of the dam, and they attack Horde. Most Horde players below level 27 died to them here: come at 27 or later and run straight through without stopping. The figurine is on a ledge just below the top of the dam, on its north face. Step off slowly; walking backwards keeps you from overshooting the ledge."] = "",

	-- Step 13: Out of the river
	["Out of the river"] = "離開河流",
	-- {zone:1437} Wetlands · {area:880} Thandol Span
	-- was: ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "小心：從水壩的岩架掉下去，會落入下方的河中，也就是{zone:1437}。在約65,77的瀑布之前，及早從西岸爬出來：從瀑布掉下去會摔死。然後向西北走到道路上，沿路向北越過{area:880}進入阿拉希；如果你的爐石設定在{area:272}，就用爐石。"
	["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi."] = "",
	["West bank, before the waterfall"] = "西岸，瀑布之前",
	["West bank"] = "西岸",

	-- Step 14: Out of the river
	-- {zone:1437} Wetlands · {area:880} Thandol Span · {area:272} Tarren Mill
	-- was: ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "小心：從水壩的岩架掉下去，會落入下方的河中，也就是{zone:1437}。在約65,77的瀑布之前，及早從西岸爬出來：從瀑布掉下去會摔死。然後向西北走到道路上，沿路向北越過{area:880}進入阿拉希；如果你的爐石設定在{area:272}，就用爐石。"
	["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Your Hearthstone isn't ready yet: head north-west to the road and follow it north over {area:880} into Arathi, or hearth to {area:272} once it is."] = "",

	-- Step 15: Thoradin's Wall
	-- {area:1057} Thoradin's Wall · {area:287} Hillsbrad
	["At the gate in {area:1057} between Arathi and {area:287}, turn north and follow the wall on the {area:287} side to a fallen cart leaning against it. Jump up the cart and its ladder onto the wall, then over the rocks to the hidden camp. Some characters cannot fit under the cargo netting at the camp; another race or a smaller form gets through."] = "到了阿拉希和{area:287}之間{area:1057}的大門，轉向北，沿著{area:287}那一側的城牆走到一輛靠在牆邊的翻倒推車。跳上推車和它的梯子登上城牆，再越過岩石到達隱藏的營地。有些角色無法鑽過營地的貨網底下；換個種族或較小的形態就能通過。",
	["Fallen cart"] = "翻倒的貨車",

	-- Step 16: The hidden camp
	["The hidden camp"] = "隱蔽營地",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "小心：從水壩的岩架掉下去，會落入下方的河中，也就是{zone:1437}。在約65,77的瀑布之前，及早從西岸爬出來：從瀑布掉下去會摔死。然後向西北走到道路上，沿路向北越過{area:880}進入阿拉希；如果你的爐石設定在{area:272}，就用爐石。",
	-- ["Round {area:1702}"] = "繞過{area:1702}",
	-- ["Walk north through the camp and drop carefully down the steep slope to the {object:424012} on the ledge below. A missed jump only slides you down: hug the cliff and walk back up."] = "向北穿過營地，小心沿陡坡下到下方巖臺上的{object:424012}。跳偏只會滑到下面：貼著崖壁繞路走回上方即可。",
}
