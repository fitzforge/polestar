-- Turkish (trTR): the guide forever/horde/30-40/06-badlands (forever/horde/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Into the Badlands
	-- {zone:1418} Badlands
	["Into the {zone:1418}"] = "{zone:1418} bölgesine",
	-- {object:2673} Thandol Span · {zone:1437} Wetlands · {object:1668} Dun Algaz · {zone:1432} Loch Modan · {area:144} Thelsamar · {zone:1418} Badlands · {area:1877} Valley of Fangs
	["Head for the {object:2673}, the great bridge at Arathi's southern edge, cross it and follow the road south through the {zone:1437} to the {object:1668} tunnel into {zone:1432}. {area:144}, the dwarf town on the road in the middle of {zone:1432}, has guards who attack the Horde: leave the road before it and pass the town on the hills to its west. The road leaves {zone:1432} to the south into the {zone:1418}; follow it to the goblin camp in the {area:1877}."] = "Arathi'nin güney ucundaki büyük köprü {object:2673}'a git, köprüyü geç ve yolu {zone:1437} bölgesinden güneye, {zone:1432} bölgesine açılan {object:1668} tüneline kadar takip et. {zone:1432} bölgesinin ortasında yol üzerindeki cüce kasabası {area:144}'ın muhafızları Horde'a saldırıyor: kasabadan önce yoldan ayrıl ve kasabanın batısındaki tepelerden geç. Yol {zone:1432} bölgesinden güneye, {zone:1418} bölgesine çıkıyor; onu {area:1877} vadisindeki goblin kampına kadar takip et.",

	-- Step 2: Valley of Fangs
	-- {quest:1106} Martek the Exiled · {area:439} Shimmering Flats
	["{quest:1106}: Fizzle's letter from the {area:439}"] = "{quest:1106} görevi: Fizzle'ın {area:439} bölgesinden gelen mektubu",

	-- Step 3: Rigglefuzz: Pearl Diving
	-- {npc:2817} Rigglefuzz
	-- plural, as words: Blue Pearls = {item:4611} Blue Pearl · Giant Clams = {object:2744} Giant Clam
	["{npc:2817} buys nine Blue Pearls (Giant Clams on the sea floor, or the Auction House): this step shows only when you carry them."] = "{npc:2817} dokuz Blue Pearl satın alıyor (deniz tabanındaki Giant Clam'lerden ya da Auction House'tan): bu adım yalnızca üzerinde onlar varken görünür.",
	-- {item:4611} Blue Pearl
	["{item:4611}, in your bags"] = "{item:4611}, çantanda",

	-- Step 4: The Dustbowl
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {area:1878} The Dustbowl
	["Head west along the road towards {area:340}; {npc:2921}'s camp sits in the {area:1878} halfway there."] = "Yol boyunca batıya, {area:340}'a doğru git; {npc:2921}'un kampı yolun yarısında, {area:1878} bölgesinde.",

	-- Step 5: Lotwil Veriatus: Coolant Heads Prevail
	-- {npc:2921} Lotwil Veriatus · {item:3829} Frost Oil · {skill:171} Alchemy
	["{npc:2921} wants a {item:3829} ({skill:171} or the Auction House): this step shows only when you carry one."] = "{npc:2921} bir {item:3829} istiyor ({skill:171} ya da Auction House): bu adım yalnızca üzerinde bir tane varken görünür.",
	-- {item:3829} Frost Oil
	["{item:3829}, in your bags"] = "{item:3829}, çantanda",

	-- Step 6: Lotwil Veriatus: Gyro... What?
	-- {item:4389} Gyrochronatom · {skill:202} Engineering
	["Then a {item:4389} ({skill:202}, or the engineering supply vendors): this step shows only when you carry one."] = "Sonra bir {item:4389} ({skill:202} ya da mühendislik malzemesi satıcıları): bu adım yalnızca üzerinde bir tane varken görünür.",
	-- {item:4389} Gyrochronatom
	["{item:4389}, in your bags"] = "{item:4389}, çantanda",

	-- Step 7: Lucien Tosselwrench: Liquid Stone
	-- {npc:2921} Lotwil Veriatus · {item:929} Healing Potion · {item:3823} Lesser Invisibility Potion · {skill:171} Alchemy
	["Lucien, beside {npc:2921}, wants a {item:929} and a {item:3823} ({skill:171} or the Auction House): this step shows only when you carry both."] = "{npc:2921}'un yanındaki Lucien bir {item:929} ve bir {item:3823} istiyor ({skill:171} ya da Auction House): bu adım yalnızca üzerinde ikisi de varken görünür.",
	-- {item:929} Healing Potion
	["{item:929}, in your bags"] = "{item:929}, çantanda",
	-- {item:3823} Lesser Invisibility Potion
	["{item:3823}, in your bags"] = "{item:3823}, çantanda",

	-- Step 8: Kargath
	-- {area:340} Kargath · {quest:1418} Neeka Bloodscar
	["{area:340} is the Horde fortress built into the cliffs at the zone's western edge. {quest:1418} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "{area:340}, bölgenin batı ucunda uçurumlara oyulmuş Horde kalesi. {quest:1418} görevinin vericisi {area:340}'ın üst katında, uçuş ustasının çok yukarısında duruyor: rampalardan yukarı çık, ok katları birbirinden ayırt edemiyor.",
	-- {quest:1418} Neeka Bloodscar · {area:75} Stonard
	["{quest:1418}: from Helgrum in {area:75}"] = "",
	-- {area:75} Stonard
	["for Helgrum in {area:75}, around level 42"] = "{area:75}'daki Helgrum için, 42. seviye civarında",
	-- {npc:6868} Jarkal Mossmeld
	["{npc:6868}, inside"] = "{npc:6868}, içeride",
	-- {npc:269647} Mus'hale · {area:345} Agmond's End
	["{npc:269647}: Dustbelcher ogres east of {area:345}"] = "",

	-- Step 9: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "Lesser Rock Elementals",
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {npc:6868} Jarkal Mossmeld
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard
	["The small elementals (37-38) drift across the western flats between {area:340} and {npc:2921}'s camp (15.1,37.6 to 17.5,38.8), clear of the bigger Rock Elementals further east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "",

	-- Step 11: Badlands: kill these as you meet them
	-- {zone:1418} Badlands
	["{zone:1418}: kill these as you meet them"] = "{zone:1418}: bunları karşına çıktıkça öldür",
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
	["Rock Elementals"] = "Rock Elementals",
	-- {area:345} Agmond's End
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Malevolent Mirages = {npc:269756} Malevolent Mirage
	-- was: ["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "Havzanın güneydoğusunda, daha büyük Rock Elemental'lar (39) {area:345}'in batısındaki yamaçlarda duruyor; her biri bir slab düşürüyor. Her kaya elementali {npc:6868}'in Rock Elemental Shard'larını düşürebilir. Dikkat: Malevolent Mirage'lar (42, elit) bu yamaçlarda da süzülüyor."
	["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "",

	-- Step 16: Agmond's End
	-- {area:345} Agmond's End · {area:1517} Uldaman
	["Theldurin sits among the dwarven ruins at {area:345}, just east of the elementals. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "Theldurin, elementallerin hemen doğusunda, {area:345}'deki cüce harabelerinin arasında oturuyor. Tableti {area:1517}'ın mağara ağzının hemen içinde, 38. seviye elitlerin yanında: grup görevi.",

	-- Step 17: Stonevault troggs
	["Stonevault troggs"] = "Stonevault troggları",
	-- {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["The Stonevault Bonesnappers (39-40) dig along the southern canyon north of {area:345}, clear of Anathemus (45, rare)."] = "",

	-- Step 18: Valley of Fangs
	-- {area:1877} Valley of Fangs · {npc:4618} Martek the Exiled
	["Back north to the {area:1877} for {npc:4618}."] = "",
	-- {area:2240} Mirage Raceway · {area:484} Freewind Post · {zone:1446} Tanaris
	["for Fizzle at the {area:2240}, on the way from {area:484} to {zone:1446} around level 43"] = "{area:484}'tan {zone:1446} bölgesine giderken, 43. seviye civarında {area:2240}'deki Fizzle için",

	-- Step 19: Ancient Chest
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Keep north on the road to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "Yoldan kuzeye, {zone:1418} bölgesinin kuzeyindeki {area:1517} girişine devam et: sandık mağara ağzının hemen içinde. {npc:2932} ve Obsidian Golem'ler (38) yanında duruyor, Shadowforge Digger'lar (35-36) da tünelde çalışıyor; hepsi elit: grubunu bir arada tut.",
	["Below ground"] = "Yer altında",

	-- Step 20: Agmond's End
	-- {area:1877} Valley of Fangs
	["Head back south down the road, past the {area:1877}."] = "Yoldan güneye geri dön, {area:1877} vadisini geç.",

	-- Step 21: The Dustbowl
	-- {npc:2921} Lotwil Veriatus · {quest:711} Study of the Elements: Rock · {area:340} Kargath · {object:3202} Grom'gol
	["North-west across the basin to {npc:2921}'s camp for {quest:711}, then head west back to {area:340}: the next guide flies from {area:340} to {object:3202}."] = "",
	-- {npc:2921} Lotwil Veriatus · {area:340} Kargath · {object:3202} Grom'gol
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	-- was: ["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it."] = "{npc:2921}'un sıradaki araştırması, güneybatıdaki derin vadilerde bulunan Greater Rock Elemental'lardan (42-44) bilezik istiyor; senin çok üstündeler: alma."
	["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it. The next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Head west back to {area:340}. {npc:5394} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "Batıya, {area:340}'a dön. {npc:5394}, {area:340}'ın üst katında, uçuş ustasının çok yukarısında duruyor: rampalardan yukarı çık, ok katları birbirinden ayırt edemiyor.",
	-- ["North-west across the basin to {npc:2921}'s camp. Short of Jarkal's shards? The Lesser Rock Elementals (37) on the flats west of the camp drop them about one kill in five."] = "Havzayı kuzeybatıya geçerek {npc:2921}'un kampına git. Jarkal'ın kristalleri eksik mi? Kampın batısındaki düzlükteki Lesser Rock Elemental'lar (37) yaklaşık beş öldürmede bir düşürüyor.",
	-- ["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "Havzanın güneydoğusunda, daha büyük Rock Elemental'lar (39) {area:345}'in batısındaki yamaçlarda duruyor; her biri bir slab düşürüyor. Her kaya elementali {npc:6868}'in Rock Elemental Shard'larını düşürebilir. Dikkat: Malevolent Mirage'lar (42, elit) bu yamaçlarda da süzülüyor.",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth.\nCareful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time. The Buzzards (37) you kill later for {npc:2817}'s wings drop gizzards too, more rarely.\nCareful: Zaricotl (55, a rare buzzard) circles over the {zone:1418} too: if you see him, keep away."] = "Elder Crag Coyote'ler ve Giant Buzzard'lar {area:1878} bölgesinin güneyindeki havzada dolaşıyor. Coyote'ler hem çene kemiklerini hem dişleri düşürüyor; Giant Buzzard'lar taşlıkları düşürüyor. Dikkat: Malevolent Mirage'lar (42, elit) {zone:1418} boyunca süzülüyor: onlardan uzak dur.\nDikkat: Giant Buzzard'lar 39-41. seviye ve 41'ler 39. seviyedeyken senden iki seviye yukarıda: 39 ve 40'ları seç, onları da tek tek çek. Daha sonra {npc:2817}'ın kanatları için öldüreceğin Buzzard'lar (37) da daha nadir olarak taşlık düşürüyor.\nDikkat: Zaricotl (55, nadir bir akbaba) da {zone:1418} üzerinde daireler çiziyor: görürsen uzak dur.",
	-- ["The Stonevault troggs dig around the cave mouths south of the {area:1877}, on the way north from {area:345}; the Bonesnappers and Shamans drop the flakes. The Buzzards for {npc:2817}'s wings circle the hills between the {area:1877} and {area:345}."] = "Stonevault troggları, {area:345}'den kuzeye giderken yol üzerinde, {area:1877} vadisinin güneyindeki mağara ağızlarının çevresinde kazı yapıyor; Bonesnapper ve Shaman'lar pulları düşürüyor. {npc:2817}'ın kanatları için gereken Buzzard'lar {area:1877} vadisi ile {area:345} arasındaki tepelerin üstünde daireler çiziyor.",
	-- ["The next guide flies from {area:340} to {object:3202}; Warriors, Paladins, Rogues, Priests, Mages and Warlocks go by the {zone:1458} first, for their training and {npc:4486}."] = "Sonraki rehber {area:340}'tan {object:3202}'a uçuyor; Warrior, Paladin, Rogue, Priest, Mage ve Warlock'lar eğitimleri ve {npc:4486} için önce {zone:1458} şehrine uğruyor.",
	-- ["The road north to {area:1517} runs through the {area:1877}: {npc:2817} and {npc:4618} take the wings and the flakes on the way."] = "{area:1517}'a giden kuzey yolu {area:1877} vadisinden geçiyor: yol üzerinde kanatları {npc:2817}, pulları {npc:4618} alıyor.",
	-- ["The small elementals drift across the flats between {area:340} and {npc:2921}'s camp, on the road back east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "Küçük elementaller, doğuya dönüş yolunda {area:340} ile {npc:2921}'un kampı arasındaki düzlükte süzülüyor. Bölgedeki her kaya elementali {npc:6868}'in Rock Elemental Shard'larını düşürebilir.",
	-- ["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it."] = "{npc:2921}'un sıradaki araştırması, güneybatıdaki derin vadilerde bulunan Greater Rock Elemental'lardan (42-44) bilezik istiyor; senin çok üstündeler: alma.",
}
