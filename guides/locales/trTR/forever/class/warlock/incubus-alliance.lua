-- Turkish (trTR): the guide forever/class/warlock/incubus-alliance (forever/class/warlock/incubus-alliance.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Succubus and Incubus (Alliance)"] = "Succubus ve Incubus (Alliance)",
	["At 20: the succubus and Forever's incubus, its male twin, each with a soul pouch for your shards."] = "20. seviyede: succubus ve Forever'a özgü erkek ikizi incubus; ikisi de shard'ların için bir ruh kesesiyle gelir.",

	-- Step 1: Gakin's Summons (Gnomes)
	-- {quest:1717} Gakin's Summons
	["{quest:1717} (Gnomes)"] = "{quest:1717} (Gnome)",
	-- {npc:6120} Lago Blackwrench · {zone:1455} Ironforge · {object:32383} Forlorn Cavern · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind · {area:2257} Deeprun Tram
	["At 20 {npc:6120}, the warlock trainer in {zone:1455}'s {object:32383}, sends you to {npc:6122} in {zone:1453}. Take the {area:2257}."] = "20. seviyede {zone:1455}'un {object:32383} kısmındaki Warlock eğitmeni {npc:6120}, seni {zone:1453}'deki {npc:6122}'a gönderir. {area:2257} ile git.",

	-- Step 2: Devourer of Souls
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6244} Takar the Seer · {zone:1413} Barrens · {area:150} Menethil Harbor · {zone:1445} Dustwallow Marsh · {area:35} Booty Bay · {area:392} Ratchet
	["At 20 {npc:6122}, in the cellar of the {object:2164} in the {object:2101}, sends you to {npc:6244} in the {zone:1413}: a long trip for the Alliance. Take the boat from {area:150} to Theramore and head west through {zone:1445}, or the boat from {area:35} to {area:392}."] = "20. seviyede {object:2101}'daki {object:2164}'in mahzenindeki {npc:6122}, seni {zone:1413} bölgesindeki {npc:6244}'e gönderir: Alliance için uzun bir yolculuk. {area:150}'dan Theramore'a giden gemiye bin ve {zone:1445} üzerinden batıya git, ya da {area:35}'den {area:392}'e giden gemiye bin.",

	-- Step 3: Takar the Seer
	-- {npc:6244} Takar the Seer · {area:378} Camp Taurajo · {npc:6247} Doan Karhan · {item:6898} Orb of Soran'ruk
	["{npc:6244} camps at a tent with a campfire just north-east of {area:378}, by a fork in the road: Horde ground, so come in from the east and keep clear of the Taurajo guards. {npc:6247} beside him starts the {item:6898}. Takar offers both branches: take both."] = "{npc:6244}, {area:378}'nun hemen kuzeydoğusunda, bir yol ayrımının yanında, kamp ateşi olan bir çadırda kalıyor: burası Horde toprağı, bu yüzden doğudan gel ve Taurajo muhafızlarından uzak dur. Yanındaki {npc:6247}, {item:6898} zincirini başlatır. Takar iki kolu da sunar: ikisini de al.",
	["the succubus"] = "succubus",
	["the incubus"] = "incubus",

	-- Step 4: Heartswood
	-- {zone:1440} Ashenvale · {area:415} Astranaar · {zone:1439} Darkshore · {quest:1738} Heartswood · {npc:6122} Gakin the Darkbinder
	["Ordil'Aran lies in north-west {zone:1440}, north of {area:415} along the road toward {zone:1439}. About twenty Dark Strand cultists hold the ruins around the great tree: keep to the outer wall, and click the {quest:1738} from as far away as it lets you. It is turned in to {npc:6122}, not to Takar."] = "Ordil'Aran, {zone:1440}'in kuzeybatısında, {area:415}'ın kuzeyinde, {zone:1439}'a giden yol boyunca. Yaklaşık yirmi Dark Strand tarikatçısı büyük ağacın çevresindeki harabeleri tutuyor: dış duvara yakın kal ve {quest:1738}'a izin verdiği en uzak mesafeden tıkla. Takar'a değil, {npc:6122}'a teslim edilir.",

	-- Step 5: The Wooden Figurine
	-- {item:190309} Wooden Figurine
	["The {item:190309}"] = "{item:190309}",
	-- {zone:1440} Ashenvale · {area:413} Maestra's Post · {quest:1738} Heartswood · {item:190307} Unlit Torch · {object:29784} Basic Campfire · {area:414} Zoram Strand · {item:190308} Burning Torch
	-- was: ["The house stands alone in the trees of north-western {zone:1440}, north-west of Ordil'Aran and well north of {area:413}: do it on the same trip as the {quest:1738}. Take the {item:190307} from the table outside, light it at a campfire (a {object:29784} of your own, or Talen's fire on {area:414}), and go straight back: the {item:190308} burns out after five minutes, so a fire of your own beside the house is quickest. Throw the lit torch onto the archaeologist's cart outside the house: that draws the figure in the house away, and you take the figurine upstairs unseen."] = "Das Haus steht allein zwischen den Bäumen im Nordwesten von {zone:1440}, nordwestlich von Ordil'Aran und weit nördlich von {area:413}: Erledige es auf derselben Tour wie {quest:1738}. Nimm {item:190307} vom Tisch draußen, zünde sie an einem Lagerfeuer an ({object:29784} von dir selbst oder Talens Feuer bei {area:414}) und geh direkt zurück: {item:190308} erlischt nach fünf Minuten, also ist ein eigenes Feuer neben dem Haus am schnellsten. Wirf die brennende Fackel auf den Karren des Archäologen vor dem Haus: Das lockt die Gestalt aus dem Haus, und du holst die Figur oben unbemerkt."
	["The house stands alone in the trees of north-western {zone:1440}, north-west of Ordil'Aran and well north of {area:413}: on the same trip as the {quest:1738}. The {item:190307} from the table outside lights at a campfire (a {object:29784} of your own, or Talen's fire on {area:414}), and the {item:190308} burns out after five minutes, so a fire of your own beside the house is quickest. On the archaeologist's cart outside, the lit torch draws the figure in the house away from the figurine upstairs."] = "Ev, {zone:1440}'in kuzeybatısındaki ağaçların arasında tek başına duruyor; Ordil'Aran'ın kuzeybatısında ve {area:413}'un epey kuzeyinde: {quest:1738} göreviyle aynı seferde hallet. Dışarıdaki masada duran {item:190307} bir kamp ateşinde yanar (kendi yaktığın bir {object:29784} ya da {area:414}'deki Talen'in ateşi); {item:190308} beş dakika sonra söndüğü için evin yanında kendi yakacağın bir ateş en hızlısı. Evin dışındaki arkeoloğun arabasına atılan yanan meşale, evdeki kişiyi üst kattaki heykelciğin başından uzaklaştırır.",
	-- {item:190307} Unlit Torch
	["{item:190307}, on the table outside"] = "{item:190307}, dışarıdaki masada",
	-- {item:190309} Wooden Figurine
	["{item:190309}, upstairs"] = "{item:190309}, üst katta",

	-- Step 6: The Binding: succubus
	-- {quest:1739} The Binding
	["{quest:1739}: succubus"] = "{quest:1739}: succubus",
	-- {npc:6122} Gakin the Darkbinder · {quest:1738} Heartswood · {item:6913} Heartswood Core
	["Back to {npc:6122} with the {quest:1738}. He hands you the {item:6913}: take the stairs behind him down to the crypt; part way along the lowest corridor a side stair on the left leads to the room with the purple circle. Stand on it and use the core. Summon your voidwalker first and keep the succubus (level 20, not elite) on the circle, or the guards may kill her and the kill does not count. If she wins, use the core again; keep it, {npc:6122} takes it back."] = "{quest:1738} ile {npc:6122}'a dön. Sana {item:6913} verir: arkasındaki merdivenlerden yeraltı mezarına in; en alttaki koridorun ortalarında soldaki bir yan merdiven mor çemberli odaya çıkar. Çemberin üstünde dur ve özü kullan. Önce voidwalker'ını çağır ve succubus'ı (20. seviye, elit değil) çemberin üzerinde tut, yoksa muhafızlar onu öldürebilir ve öldürme sayılmaz. O kazanırsa özü yeniden kullan; özü sakla, {npc:6122} onu geri alır.",
	-- {item:6913} Heartswood Core
	["{item:6913}, on the circle in the crypt"] = "{item:6913}, yeraltı mezarındaki çemberin üzerinde",

	-- Step 7: The Binding: incubus
	-- {quest:65603} The Binding
	["{quest:65603}: incubus"] = "{quest:65603}: incubus",
	-- {npc:6122} Gakin the Darkbinder
	["The incubus is level 20 and not elite, but it can charm you. {npc:6122} takes the figurine back afterward."] = "Incubus 20. seviyedir ve elit değildir, ama seni büyüleyip kontrolüne alabilir (charm). Heykelciği sonra {npc:6122} geri alır.",
	-- {npc:185335} Summoned Incubus
	["{npc:185335}, at the circle in the crypt"] = "{npc:185335}, yeraltı mezarındaki çemberde",
}
