-- Turkish (trTR): the guide forever/miscellaneous/cozy-sleeping-bag (forever/miscellaneous/cozy-sleeping-bag.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:211527} Cozy Sleeping Bag · {item:221498} Old Toolbox
	["A trail of hidden notes across both continents: the {item:211527} at the end, a 12-slot {item:221498} on the way."] = "İki kıtaya yayılmış gizli notlardan oluşan bir iz: sonunda {item:211527}, yolda 12 yuvalık bir {item:221498}.",

	-- Step 1: The note in Westfall
	-- {zone:1436} Westfall
	["The note in {zone:1436}"] = "{zone:1436} bölgesindeki not",
	-- {zone:1436} Westfall
	["The chain opens at level 14. A burned-out campfire in western {zone:1436}, with a nailed plank beside it."] = "Zincir 14. seviyede açılır. {zone:1436} bölgesinin batısında, yanında çivili bir tahta olan sönmüş bir kamp ateşi.",

	-- Step 2: Its twin in the Barrens
	-- {zone:1413} Barrens
	["Its twin in the {zone:1413}"] = "{zone:1413} bölgesindeki ikizi",
	-- {zone:1413} Barrens
	["The note's \"twin land\" is the {zone:1413}: the same burned-out campfire stands in the southern {zone:1413}."] = "Notun \"ikiz diyar\" dediği yer {zone:1413}: aynı sönmüş kamp ateşi güney {zone:1413} bölgesinde durur.",

	-- Step 3: The note in the Barrens
	-- {zone:1413} Barrens
	["The note in the {zone:1413}"] = "{zone:1413} bölgesindeki not",
	-- {zone:1413} Barrens
	["The chain opens at level 14. A burned-out campfire in the southern {zone:1413}, with a nailed plank beside it."] = "Zincir 14. seviyede açılır. Güney {zone:1413} bölgesinde, yanında çivili bir tahta olan sönmüş bir kamp ateşi.",

	-- Step 4: Along the coast to Westfall
	-- {zone:1436} Westfall
	["Along the coast to {zone:1436}"] = "Kıyı boyunca {zone:1436}'a",
	-- {object:3202} Grom'gol · {zone:1436} Westfall · {zone:1431} Duskwood
	["From {object:3202} follow Stranglethorn's west coast north to {zone:1436}, swimming where the beach runs out. It is shorter than the jungle road north and keeps you clear of Stranglethorn's level 30+ beasts and of {zone:1431}."] = "{object:3202}'dan Stranglethorn'un batı kıyısını kuzeye, {zone:1436}'a kadar takip et; kumsalın bittiği yerlerde yüz. Kuzeye giden orman yolundan daha kısadır ve seni Stranglethorn'un 30+ seviye hayvanlarından ve {zone:1431} bölgesinden uzak tutar.",
	["Stranglethorn's west coast"] = "Stranglethorn'un batı kıyısı",

	-- Step 5: Its twin in Westfall
	-- {zone:1436} Westfall
	["Its twin in {zone:1436}"] = "{zone:1436} bölgesindeki ikizi",
	-- {zone:1436} Westfall
	["The note's \"twin land\" is {zone:1436}: the same burned-out campfire stands in western {zone:1436}."] = "Notun \"ikiz diyar\" dediği yer {zone:1436}: aynı sönmüş kamp ateşi {zone:1436} bölgesinin batısında durur.",

	-- Step 6: Stonetalon from the north
	["Stonetalon from the north"] = "Kuzeyden Stonetalon'a",
	-- {zone:1413} Barrens · {area:1702} Honor's Stand · {area:2539} Malaka'jin · {area:460} Sun Rock Retreat · {area:467} Stonetalon Peak · {area:415} Astranaar · {area:1276} Talondeep Path · {zone:1440} Ashenvale
	["{zone:1413}' way into Stonetalon runs through {area:1702}, and the road on to the hills passes {area:2539} and {area:460}: all Horde posts. Come in from the north instead. With the {area:467} flight path, fly there and follow the road south. Otherwise fly to {area:415} and walk south-west to the {area:1276}, the tunnel from {zone:1440} into Stonetalon."] = "{zone:1413} bölgesinden Stonetalon'a giden yol {area:1702} noktasından geçer, tepelere devam eden yol da {area:2539} ile {area:460} yanından geçer: hepsi Horde karakolu. Onun yerine kuzeyden gir. {area:467} uçuş noktası sende varsa oraya uç ve yolu güneye takip et. Yoksa {area:415}'a uç ve güneybatıya, {zone:1440} bölgesinden Stonetalon'a giden tünel olan {area:1276}'a yürü.",

	-- Step 7: Stonetalon Mountains
	-- {area:460} Sun Rock Retreat · {zone:1442} Stonetalon Mountains · {object:424005} Pocket Litter
	["The next hideout is a small camp in the hills north-west of {area:460}, in the middle of the {zone:1442}. Leave the road where a path climbs west into the hills and follow it to the camp; the {object:424005} lies on a crate beside its tent."] = "Sonraki saklanma yeri, {zone:1442} bölgesinin ortasında, {area:460}'in kuzeybatısındaki tepelerde küçük bir kamptır. Bir patikanın batıya, tepelere tırmandığı yerde yoldan ayrıl ve onu kampa kadar takip et; {object:424005} çadırın yanındaki bir sandığın üstündedir.",
	["Path into the hills"] = "Tepelere çıkan patika",

	-- Step 8: A hundred paces north
	["A hundred paces north"] = "Yüz adım kuzeyde",
	-- {object:424005} Pocket Litter · {object:424012} Mound of Dirt
	["From the {object:424005} walk to the camp's western edge, where the arrow points first, and drop carefully down the steep slope north to the {object:424012} on the ledge below. A missed jump only slides you down: hug the cliff and walk back up."] = "{object:424005}'dan kampın batı kenarına, okun ilk gösterdiği yere yürü ve dik yamaçtan kuzeye, aşağıdaki çıkıntıda duran {object:424012}'e dikkatlice in. Atlayışı kaçırırsan yalnızca aşağı kayarsın: uçurum duvarına yakın kal ve yukarı geri yürü.",
	["The drop to the ledge"] = "Çıkıntıya iniş",

	-- Step 9: Tarren Mill on the way
	-- {area:272} Tarren Mill
	["{area:272} on the way"] = "Yol üstünde {area:272}",
	-- {area:272} Tarren Mill · {zone:1432} Loch Modan · {area:1057} Thoradin's Wall · {zone:1437} Wetlands
	["Passing {area:272} on the way to {zone:1432}? Set your Hearthstone here: after the dam, it brings you back next to {area:1057} instead of the long walk through the {zone:1437} and Arathi. Skip this step to keep your Hearthstone where it is."] = "{zone:1432} yolunda {area:272}'den mi geçiyorsun? Hearthstone'unu buraya bağla: barajdan sonra, {zone:1437} ve Arathi üzerinden uzun yürüyüş yerine seni {area:1057} surunun yanına geri getirir. Hearthstone'un olduğu yerde kalsın istiyorsan bu adımı atla.",

	-- Step 10: The dam in Loch Modan
	-- {zone:1432} Loch Modan
	["The dam in {zone:1432}"] = "{zone:1432} bölgesindeki baraj",
	-- {area:146} Stonewrought Dam
	["The figurine is on a ledge just below the top of the {area:146}, on its north face. Step off slowly; walking backwards keeps you from overshooting the ledge."] = "Figür, {area:146} barajının tepesinin hemen altında, kuzey yüzündeki bir çıkıntıda durur. Yavaşça aşağı in; geri geri yürümek çıkıntıyı aşıp düşmeni önler.",

	-- Step 11: The dam in Loch Modan
	-- {area:836} Dun Algaz
	["Careful: Mountaineers (level 30) guard both ends of the {area:836} pass and stand along the top of the dam, and they attack Horde. Most Horde players below level 27 died to them here: come at 27 or later and run straight through without stopping. The figurine is on a ledge just below the top of the dam, on its north face. Step off slowly; walking backwards keeps you from overshooting the ledge."] = "Dikkat: Mountaineer'lar (30. seviye) {area:836} geçidinin iki ucunu korur ve barajın tepesi boyunca durur; Horde'a saldırırlar. 27. seviyenin altındaki Horde oyuncularının çoğu burada onların elinde öldü: 27. seviyede ya da sonra gel ve hiç durmadan dümdüz koşarak geç. Figürin, barajın kuzey yüzünde, tepesinin hemen altındaki bir çıkıntıdadır. Yavaşça in; geri geri yürümek çıkıntıyı aşıp düşmeni önler.",

	-- Step 12: Out of the river
	["Out of the river"] = "Nehirden çık",
	-- {zone:1437} Wetlands · {area:880} Thandol Span
	-- was: ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "Vorsicht: Vom Vorsprung des Damms landest du im Fluss darunter, im {zone:1437}. Klettere lange vor dem Wasserfall bei etwa 65,77 an seinem Westufer heraus: Der Sturz ist tödlich. Geh dann nach Nordwesten zur Straße und folge ihr nach Norden über {area:880} nach Arathi, oder benutze deinen Ruhestein, wenn er in {area:272} gebunden ist."
	["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi."] = "Dikkat: barajın çıkıntısından inince altındaki nehre, {zone:1437} bölgesine düşersin. Yaklaşık 65,77'deki şelaleden epey önce batı kıyısından çık: düşüş öldürür. Sonra kuzeybatıya, yola git ve yolu kuzeye, {area:880} üzerinden Arathi'ye kadar takip et.",
	["West bank, before the waterfall"] = "Batı kıyısı, şelaleden önce",
	["West bank"] = "Batı kıyısı",

	-- Step 13: Out of the river
	-- {zone:1437} Wetlands · {area:880} Thandol Span · {area:272} Tarren Mill
	-- was: ["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Then head north-west to the road and follow it north over {area:880} into Arathi, or hearth if your Hearthstone is set at {area:272}."] = "Vorsicht: Vom Vorsprung des Damms landest du im Fluss darunter, im {zone:1437}. Klettere lange vor dem Wasserfall bei etwa 65,77 an seinem Westufer heraus: Der Sturz ist tödlich. Geh dann nach Nordwesten zur Straße und folge ihr nach Norden über {area:880} nach Arathi, oder benutze deinen Ruhestein, wenn er in {area:272} gebunden ist."
	["Careful: off the dam's ledge you land in the river below it, in the {zone:1437}. Climb out on its west bank well before the waterfall at about 65,77: the fall kills. Your Hearthstone isn't ready yet: head north-west to the road and follow it north over {area:880} into Arathi, or hearth to {area:272} once it is."] = "Dikkat: barajın çıkıntısından inince altındaki nehre, {zone:1437} bölgesine düşersin. Yaklaşık 65,77'deki şelaleden epey önce batı kıyısından çık: düşüş öldürür. Hearthstone'un henüz hazır değil: kuzeybatıya, yola git ve yolu kuzeye, {area:880} üzerinden Arathi'ye kadar takip et ya da hazır olunca Hearthstone ile {area:272}'e dön.",

	-- Step 14: Thoradin's Wall
	-- {area:1057} Thoradin's Wall · {area:287} Hillsbrad
	["At the gate in {area:1057} between Arathi and {area:287}, turn north and follow the wall on the {area:287} side to a fallen cart leaning against it. Jump up the cart and its ladder onto the wall, then over the rocks to the hidden camp. Some characters cannot fit under the cargo netting at the camp; another race or a smaller form gets through."] = "Arathi ile {area:287} arasındaki {area:1057} surunun kapısında kuzeye dön ve {area:287} tarafında suru, ona yaslanmış devrik bir arabaya kadar takip et. Arabaya ve merdivenine zıplayarak surun üstüne çık, sonra kayaların üzerinden gizli kampa geç. Bazı karakterler kamptaki yük ağının altına sığamaz; başka bir ırk ya da daha küçük bir form geçebilir.",
	["Fallen cart"] = "Devrik araba",

	-- Step 15: The hidden camp
	["The hidden camp"] = "Gizli kamp",
}
