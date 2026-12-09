-- Russian (ruRU): the guide forever/miscellaneous/cozy-sleeping-bag (forever/miscellaneous/cozy-sleeping-bag.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:211527} Cozy Sleeping Bag · {item:221498} Old Toolbox
	["A trail of hidden notes across both continents: the {item:211527} at the end, a 12-slot {item:221498} on the way."] = "Цепочка спрятанных записок на обоих континентах: в конце — {item:211527}, по пути — {item:221498} на 12 ячеек.",

	-- Step 1: The note in Westfall
	-- {zone:1436} Westfall
	["The note in {zone:1436}"] = "",
	-- {zone:1436} Westfall
	["The chain opens at level 14. A burned-out campfire in western {zone:1436}, with a nailed plank beside it."] = "",

	-- Step 2: Its twin in the Barrens
	-- {zone:1413} Barrens
	["Its twin in the {zone:1413}"] = "",
	-- {zone:1413} Barrens
	["The note's \"twin land\" is the {zone:1413}: the same burned-out campfire stands in the southern {zone:1413}."] = "",

	-- Step 3: The note in the Barrens
	-- {zone:1413} Barrens
	["The note in the {zone:1413}"] = "",
	-- {zone:1413} Barrens
	["The chain opens at level 14. A burned-out campfire in the southern {zone:1413}, with a nailed plank beside it."] = "",

	-- Step 4: Along the coast to Westfall
	-- {zone:1436} Westfall
	["Along the coast to {zone:1436}"] = "Вдоль побережья в зону {zone:1436}",
	-- {object:3202} Grom'gol · {zone:1436} Westfall · {zone:1431} Duskwood
	["From {object:3202} follow Stranglethorn's west coast north to {zone:1436}, swimming where the beach runs out. It is shorter than the jungle road north and keeps you clear of Stranglethorn's level 30+ beasts and of {zone:1431}."] = "От места {object:3202} идите вдоль западного побережья Тернистой долины на север в зону {zone:1436}, плывите там, где кончается пляж. Это короче, чем дорога через джунгли на север, и держит вас подальше от зверей Тернистой долины 30+ уровня и от зоны {zone:1431}.",
	["Stranglethorn's west coast"] = "Западное побережье Тернистой долины",

	-- Step 5: Its twin in Westfall
	-- {zone:1436} Westfall
	["Its twin in {zone:1436}"] = "",
	-- {zone:1436} Westfall
	["The note's \"twin land\" is {zone:1436}: the same burned-out campfire stands in western {zone:1436}."] = "",

	-- Step 6: North into Ashenvale
	-- {zone:1440} Ashenvale
	["North into {zone:1440}"] = "",
	-- {area:458} Gold Road · {zone:1413} Barrens · {zone:1440} Ashenvale · {area:1276} Talondeep Path · {area:1702} Honor's Stand · {area:1703} Mor'shan Rampart
	["Follow the {area:458} north out of the {zone:1413} into {zone:1440}; the {area:1276} is a walk west from there. Don't take the pass west into Stonetalon: it runs through {area:1702}.\nCareful: at the border the road runs through the {area:1703}, whose level 40 guards attack Alliance. Leave the road before the rampart, pass well east of it and cross into {zone:1440} there."] = "",
	-- {zone:1440} Ashenvale
	["The road into {zone:1440}"] = "",

	-- Step 7: Stonetalon from the north
	["Stonetalon from the north"] = "Когтистые горы с севера",
	-- {zone:1413} Barrens · {area:1702} Honor's Stand · {area:2539} Malaka'jin · {area:460} Sun Rock Retreat · {area:467} Stonetalon Peak · {area:415} Astranaar · {area:1276} Talondeep Path · {zone:1440} Ashenvale
	["{zone:1413}' way into Stonetalon runs through {area:1702}, and the road on to the hills passes {area:2539} and {area:460}: all Horde posts. Come in from the north instead. With the {area:467} flight path, fly there and follow the road south. Otherwise fly to {area:415} and walk south-west to the {area:1276}, the tunnel from {zone:1440} into Stonetalon."] = "Путь из зоны {zone:1413} в Когтистые горы проходит через {area:1702}, а дорога дальше к холмам – мимо мест {area:2539} и {area:460}: все это заставы Орды. Лучше зайдите с севера. Если у вас есть маршрут полета ({area:467}), летите туда и идите по дороге на юг. Иначе летите сюда: {area:415}, и идите на юго-запад: {area:1276}, туннель из зоны {zone:1440} в Когтистые горы.",

	-- Step 8: Stonetalon Mountains
	-- {area:460} Sun Rock Retreat · {zone:1442} Stonetalon Mountains · {object:424005} Pocket Litter
	["The next hideout is a small camp in the hills north-west of {area:460}, in the middle of the {zone:1442}. Leave the road where a path climbs west into the hills and follow it to the camp; the {object:424005} lies on a crate beside its tent."] = "",
	["Path into the hills"] = "",

	-- Step 9: A hundred paces north
	["A hundred paces north"] = "",
	-- {object:424005} Pocket Litter · {object:424012} Mound of Dirt
	["From the {object:424005} walk to the camp's western edge, where the arrow points first, and drop carefully down the steep slope north to the {object:424012} on the ledge below. A missed jump only slides you down: hug the cliff and walk back up."] = "",
	["The drop to the ledge"] = "",

	-- Step 10: Tarren Mill on the way
	-- {area:272} Tarren Mill
	["{area:272} on the way"] = "{area:272} по пути",
	-- {area:272} Tarren Mill · {zone:1432} Loch Modan · {area:1057} Thoradin's Wall · {zone:1437} Wetlands
	["Passing {area:272} on the way to {zone:1432}? Set your Hearthstone here: after the dam, it brings you back next to {area:1057} instead of the long walk through the {zone:1437} and Arathi. Skip this step to keep your Hearthstone where it is."] = "Проходите мимо места {area:272} по пути в зону {zone:1432}? Привяжите здесь камень возвращения: после плотины он вернет вас к месту {area:1057} вместо долгого пути через {zone:1437} и Арати. Пропустите этот шаг, чтобы оставить камень возвращения там, где он есть.",

	-- Step 11: The dam in Loch Modan
	-- {zone:1432} Loch Modan
	["The dam in {zone:1432}"] = "",
	-- {area:146} Stonewrought Dam
	["The figurine is on a ledge just below the top of the {area:146}, on its north face. Step off slowly; walking backwards keeps you from overshooting the ledge."] = "",

	-- Step 12: The dam in Loch Modan
	-- {area:836} Dun Algaz
	["Careful: Mountaineers (level 30) guard both ends of the {area:836} pass and stand along the top of the dam, and they attack Horde. Most Horde players below level 27 died to them here: come at 27 or later and run straight through without stopping. The figurine is on a ledge just below the top of the dam, on its north face. Step off slowly; walking backwards keeps you from overshooting the ledge."] = "",

	-- Step 13: Out of the river
	["Out of the river"] = "Выбраться из реки",
	-- {zone:1437} Wetlands · {area:880} Thandol Span
	-- was: ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "Осторожно: спрыгнув с уступа плотины, вы окажетесь в реке под ней ({zone:1437}). Выбирайтесь на западный берег задолго до водопада около 65,77: падение смертельно. Затем идите на северо-запад к дороге и по ней на север через {area:880} в Арати или вернитесь камнем возвращения, если он привязан к месту {area:272}."
	["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi."] = "",
	["West bank, before the waterfall"] = "Западный берег, до водопада",
	["West bank"] = "Западный берег",

	-- Step 14: Out of the river
	-- {zone:1437} Wetlands · {area:880} Thandol Span · {area:272} Tarren Mill
	-- was: ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "Осторожно: спрыгнув с уступа плотины, вы окажетесь в реке под ней ({zone:1437}). Выбирайтесь на западный берег задолго до водопада около 65,77: падение смертельно. Затем идите на северо-запад к дороге и по ней на север через {area:880} в Арати или вернитесь камнем возвращения, если он привязан к месту {area:272}."
	["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Your Hearthstone isn't ready yet: head north-west to the road and follow it north over {area:880} into Arathi, or hearth to {area:272} once it is."] = "",

	-- Step 15: Thoradin's Wall
	-- {area:1057} Thoradin's Wall · {area:287} Hillsbrad
	["At the gate in {area:1057} between Arathi and {area:287}, turn north and follow the wall on the {area:287} side to a fallen cart leaning against it. Jump up the cart and its ladder onto the wall, then over the rocks to the hidden camp. Some characters cannot fit under the cargo netting at the camp; another race or a smaller form gets through."] = "У ворот ({area:1057}) между Арати и местом {area:287} поверните на север и идите вдоль стены со стороны {area:287} к упавшей телеге, прислоненной к ней. Запрыгните на телегу и по ее лестнице на стену, затем по скалам к тайному лагерю. Некоторые персонажи не пролезают под грузовой сеткой в лагере; другая раса или облик поменьше проходит.",
	["Fallen cart"] = "",

	-- Step 16: The hidden camp
	["The hidden camp"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "Осторожно: спрыгнув с уступа плотины, вы окажетесь в реке под ней ({zone:1437}). Выбирайтесь на западный берег задолго до водопада около 65,77: падение смертельно. Затем идите на северо-запад к дороге и по ней на север через {area:880} в Арати или вернитесь камнем возвращения, если он привязан к месту {area:272}.",
	-- ["Round {area:1702}"] = "В обход {area:1702}",
}
