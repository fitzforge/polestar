-- Turkish (trTR): the guide forever/alliance/30-40/06-badlands (forever/alliance/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "{area:144}'a uç",
	-- {area:144} Thelsamar · {zone:1432} Loch Modan
	["Fly to {area:144} in {zone:1432}."] = "",

	-- Step 2: To Thelsamar
	-- {area:144} Thelsamar
	["To {area:144}"] = "{area:144}'a",
	-- {zone:1426} Dun Morogh · {zone:1432} Loch Modan · {area:144} Thelsamar
	["Follow the road east through {zone:1426} and the tunnel into {zone:1432} to {area:144}."] = "",

	-- Step 3: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}, yer altında",

	-- Step 4: Prospector Ironband
	-- {zone:1418} Badlands
	["South-east along the loch to Ironband's dig site, right on the way to the {zone:1418} pass."] = "",
	-- {npc:1344} Prospector Ironband · {zone:1455} Ironforge
	["{npc:1344}, from {zone:1455}"] = "",

	-- Step 5: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "{zone:1418} bölgesine gir",

	-- Step 6: Dorgaron
	-- {npc:269577} Dorgaron · {area:346} Hammertoe's Digsite · {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["{npc:269577} of the Explorers' League camps at the foot of the pass. His artifacts drop from the Shadowforge diggers at {area:346} and the Stonevault Bonesnappers at {area:345}, and the helmet lies in the Shadowforge camp."] = "Explorers' League'den {npc:269577} geçidin eteğinde kamp kurmuş. Eserleri {area:346}'taki Shadowforge kazıcılarından ve {area:345}'deki Stonevault Bonesnappers'dan düşer; kask da Shadowforge kampında.",
	-- {npc:269577} Dorgaron · {item:278404} Pristine Mattock · {zone:1418} Badlands
	["{npc:269577}: keep it, the {item:278404} waits for the 40-50 {zone:1418} visit"] = "{npc:269577}: görevi elinde tut, {item:278404} 40-50 {zone:1418} ziyaretini bekliyor",

	-- Step 8: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2910} Prospector Ryedol · {npc:2860} Sigrun Ironhew
	["Head back west to the road and follow it south out of {zone:1432} through the pass into the {zone:1418}. {npc:2910} and {npc:2860} camp side by side at the dig."] = "Batıya, yola geri dön ve yolu izleyerek {zone:1432}'dan güneye, geçitten {zone:1418} bölgesine geç. {npc:2910} ve {npc:2860} kazı alanında yan yana kamp kurmuş.",

	-- Step 9: Hammertoe's Digsite: kill these as you meet them
	-- {area:346} Hammertoe's Digsite
	["{area:346}: kill these as you meet them"] = "{area:346}: karşına çıktıkça bunları öldür",
	-- {npc:269577} Dorgaron
	-- plural, as words: Crag Coyotes = {npc:2727} Crag Coyote · Shadowforge Ruffians = {npc:4845} Shadowforge Ruffian
	["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it. Careful: Shadowforge Ruffians (36-37, elite) walk among them, most on the slopes between the pass and the camp: pull the Tunnelers and Darkweavers away from them."] = "Shadowforge cüceleri kazı alanının hemen kuzeyinde kamp kurmuş; buruşuk harita ve {npc:269577}'un madenci kaskı çadırlarının arasında. Tunnelers ve Darkweavers, Ryedol'un kazmasını ve {npc:269577}'un eserlerini taşır. Çevredeki yamaçlarda Crag Coyotes dolaşır. Dikkat: Aralarında Shadowforge Ruffians (36-37, elit) dolaşır, çoğu geçit ile kamp arasındaki yamaçlarda: Tunnelers ve Darkweavers'ı onlardan uzağa çek.",
	-- {item:278403} Explorers' League Mining Helmet
	["{item:278403}, in the Shadowforge camp"] = "{item:278403}, Shadowforge kampında",
	-- {item:7847} Buzzard Gizzard
	-- plural, as words: Starving Buzzards = {npc:2829} Starving Buzzard · Giant Buzzards = {npc:2831} Giant Buzzard
	["{item:7847}: the Starving Buzzards (35-37) circling the hills north of the digsite drop it most often; leave the Giant Buzzards (39-41) of the far west"] = "{item:7847}: en çok kazı alanının kuzeyindeki tepelerin üzerinde dönen Starving Buzzards (35-37) düşürür; uzak batıdaki Giant Buzzards'a (39-41) bulaşma",

	-- Step 10: The excavation crate
	["The excavation crate"] = "Kazı sandığı",
	["Head north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres."] = "Kuzeydoğuya, terk edilmiş kazı alanına git; erzak sandığı orada, Dustbelcher ogre'larının arasında.",

	-- Step 11: Hammertoe's Digsite
	-- {area:1517} Uldaman
	["Ryedol's next errand goes into {area:1517}: skip it."] = "Ryedol'un sonraki görevi {area:1517}'ın içine gidiyor: atla.",

	-- Step 12: Valley of Fangs
	-- {npc:4618} Martek the Exiled · {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {zone:1418} Badlands
	["{npc:4618} and {npc:2817} camp together in the {area:1877}, in the middle of the {zone:1418}."] = "{npc:4618} ve {npc:2817}, {zone:1418} bölgesinin ortasındaki {area:1877}'de birlikte kamp kurmuş.",
	-- {area:345} Agmond's End · {zone:1418} Badlands
	["Keep it: {area:345}'s Stonevault troggs (39-41) wait for the 40-50 {zone:1418} visit"] = "",

	-- Step 13: Agmond's End
	-- {area:345} Agmond's End · {quest:738} Find Agmond · {quest:739} Murdaloc · {zone:1418} Badlands
	["The battered skeleton lies at the outer edge of {area:345}: turn in {quest:738} and take {quest:739} for the 40-50 {zone:1418} visit without pulling the Stonevault troggs (39-41) deeper in the camp. Theldurin sits by the ruined camp further south."] = "",
	-- {quest:739} Murdaloc · {zone:1418} Badlands
	["Keep it: {quest:739} and the Bonesnappers wait for the 40-50 {zone:1418} visit"] = "",

	-- Step 14: Buzzards east of Agmond's End
	-- {area:345} Agmond's End
	["Buzzards east of {area:345}"] = "",
	-- {area:345} Agmond's End · {spell:5242} Battle Shout · {spell:1160} Demoralizing Shout · {area:340} Kargath
	-- plural, as words: Dustbelcher Maulers = {npc:2717} Dustbelcher Mauler · Dustbelcher Lords = {npc:2719} Dustbelcher Lord
	["Buzzards circle the plain east of {area:345}. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "",
	-- {item:7847} Buzzard Gizzard · {area:345} Agmond's End
	["{item:7847}, if you still need one: the Buzzards east of {area:345} drop it only rarely"] = "{item:7847}, hâlâ gerekiyorsa: {area:345}'in doğusundaki Buzzards bunu çok nadir düşürür",

	-- Step 15: Theldurin the Lost
	-- {area:1517} Uldaman
	["Theldurin sits by the ruined camp south of the trogg camp. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "Theldurin, trogg kampının güneyindeki yıkık kampın yanında oturuyor. Tableti {area:1517}'ın mağara ağzının hemen içinde, 38. seviye elitlerin yanında: grupla yapılacak bir görev.",

	-- Step 16: Lotwil Veriatus
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus
	["Head west into the {area:1878}; {npc:2921} works by his machines in the middle of it."] = "Batıya, {area:1878}'a git; {npc:2921} oranın ortasında makinelerinin başında çalışıyor.",

	-- Step 17: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "Lesser Rock Elementals",
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus · {npc:1470} Ghak Healtouch · {npc:2860} Sigrun Ironhew · {npc:269756} Malevolent Mirage
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard · Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards. The Dustbelcher Ogres (38-39) on the {area:1878}'s west side drop {npc:2860}'s scrap. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth.\nCareful: the Lesser Rock Elementals are 37-39 and hit hard: fight them one at a time."] = "Lesser Rock Elementals, {npc:2921}'un batısında {area:1878}'da dolaşır; her kaya elementali {npc:1470} için Rock Elemental Shards düşürebilir. {area:1878}'un batı tarafındaki Dustbelcher Ogres (38-39), {npc:2860} için hurdayı düşürür. Dikkat: 42. seviye bir elit olan {npc:269756}, {area:1878}'da dolaşıyor: ondan çok uzak dur.\nDikkat: Lesser Rock Elementals 37-39 ve sert vurur: onlarla tek tek dövüş.",
	-- {item:4630} Scrap Metal
	-- plural, as words: Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["{item:4630}, from the Dustbelcher Ogres"] = "{item:4630}, Dustbelcher Ogres'dan",

	-- Step 19: The Ancient Chest
	-- {object:126260} Ancient Chest
	["The {object:126260}"] = "{object:126260}",
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Head north to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "Kuzeye, {zone:1418} bölgesinin kuzeyindeki {area:1517} girişine git: sandık mağara ağzının hemen içinde. {npc:2932} ve Obsidian Golems (38) yanında durur, tünelde de Shadowforge Diggers (35-36) çalışır; hepsi elit: grubunu bir arada tut.",
	-- {item:4631} Tablet of Ryun'eh
	["{item:4631}; below ground"] = "{item:4631}; yer altında",

	-- Step 20: Valley of Fangs
	-- {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {area:1517} Uldaman · {area:345} Agmond's End
	["{npc:2817} camps in the {area:1877}, on the road between {area:1517} and {area:345}."] = "",

	-- Step 21: Sigrun Ironhew
	-- {area:1877} Valley of Fangs · {area:346} Hammertoe's Digsite · {npc:2860} Sigrun Ironhew
	["East from the {area:1877} to {area:346}: {npc:2860} takes the scrap metal."] = "{area:1877}'den doğuya, {area:346}'a git: hurda metali {npc:2860} alır.",

	-- Step 22: Theldurin the Lost
	-- {area:345} Agmond's End
	["Head south to {area:345}."] = "Güneye, {area:345}'e git.",
	-- {quest:727} To Ironforge for Yagyin's Digest · {npc:2786} Gerrig Bonegrip · {zone:1455} Ironforge
	["{quest:727}: for {npc:2786} in {zone:1455}, keep it"] = "",

	-- Step 23: Rock Elementals
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Rock Elementals"] = "Rock Elementals",
	-- {npc:2921} Lotwil Veriatus · {npc:269756} Malevolent Mirage · {area:1878} Dustbowl
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Giant Buzzards = {npc:2831} Giant Buzzard · Elder Crag Coyotes = {npc:2729} Elder Crag Coyote
	["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth."] = "Rock Elementals, {npc:2921}'un güneydoğusunda dolaşır; batılarındaki ovayı Giant Buzzards ve Elder Crag Coyotes ile paylaşırlar. Dikkat: 42. seviye bir elit olan {npc:269756}, {area:1878}'da dolaşıyor: ondan çok uzak dur.",

	-- Step 25: To Stoutlager Inn
	-- {area:2101} Stoutlager Inn
	["To {area:2101}"] = "{area:2101}'e",

	-- Step 26: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, in the inn; below ground"] = "{npc:1470}, handa; yer altında",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Buzzards circle the plain to the east. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: the Stonevault Bonesnappers are 39-40 and the Shamans 40-41, a level or two over you here: pull them from the camp's edge, one at a time.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Doğudaki ovanın üzerinde Buzzards döner. Dikkat: Dustbelcher Maulers, Shamans ve Wyrmhunters (40-43) uzak güneybatıda kamp kurmuş: onlara bulaşma.\nHırpalanmış iskelet Stonevault trogg kampının kenarında; Agmond'un katili {quest:739}, Bonesnappers'ın arasında dolaşır.\nDikkat: Stonevault Bonesnappers 39-40, Shamans 40-41, burada senden bir iki seviye yüksek: onları kampın kenarından, tek tek çek.\nDikkat: Dustbelcher Lords 44-45. seviye. {spell:5242} ve {spell:1160} kullanırlar, canları %50'nin altına düşünce de 15 yarda içindeki müttefiklerinden yardım isterler. Yedisi {area:340}'ın yaklaşık 750 yarda güneyinde durur.",
	-- ["For {npc:4454} at the {area:2240}: the {zone:1446} guide passes him at 45, keep it"] = "{area:2240}'deki {npc:4454} için: {zone:1446} rehberi 45. seviyede yanından geçer, görevi elinde tut",
	-- ["The battered skeleton lies just east of the ogres, at the edge of the Stonevault trogg camp; the Bonesnappers and Shamans around it drop the flakes. Theldurin sits by the ruined camp further south."] = "Hırpalanmış iskelet ogre'ların hemen doğusunda, Stonevault trogg kampının kenarında; çevresindeki Bonesnappers ve Shamans pulları düşürür. Theldurin daha güneydeki yıkık kampın yanında oturuyor.",
	-- ["The clams lie on Stranglethorn's north-west coast, in the next guide: keep it"] = "Midyeler bir sonraki rehberde, Stranglethorn'un kuzeybatı kıyısında: görevi elinde tut",
	-- ["for {npc:2786} in {zone:1455}: keep it"] = "{zone:1455}'daki {npc:2786} için: görevi elinde tut",
	-- ["{area:345}: kill these as you meet them"] = "{area:345}: karşına çıktıkça bunları öldür",
	-- ["{item:278402}, from the Shadowforge diggers and the Bonesnappers"] = "{item:278402}, Shadowforge kazıcılarından ve Bonesnappers'dan",
	-- ["{npc:4618} and {npc:2817} camp in the {area:1877}, on the road between {area:1517} and {area:345}."] = "{npc:4618} ve {npc:2817}, {area:1517} ile {area:345} arasındaki yolun üzerinde, {area:1877}'de kamp kurmuş.",
	-- ["{quest:739} himself (42) walks among the Bonesnappers: leave him for the later {zone:1418} guide at 43, and kill the Bonesnappers for this quest now."] = "{quest:739}'un kendisi (42) Bonesnappers'ın arasında dolaşır: onu 43. seviyedeki sonraki {zone:1418} rehberine bırak, bu görev için şimdi Bonesnappers'ı öldür.",
}
