-- Turkish (trTR): the guide forever/class/shaman/spirit-totem (forever/class/shaman/spirit-totem.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:8412} Spirit Totem · {quest:8413} Da Voodoo
	["{quest:8412} and {quest:8413}"] = "{quest:8412} ve {quest:8413}",
	-- {area:1417} Sunken Temple
	["Experience and gold at 50, ending in the {area:1417}; the Classic item choice may be gone in Forever."] = "50. seviyede XP ve altın; zincir {area:1417} zindanında biter; Classic'teki eşya seçimi Forever'da kaldırılmış olabilir.",
	["Experience and gold"] = "XP ve altın",

	-- Step 1: Sagorne Creststrider
	-- {npc:13417} Sagorne Creststrider · {object:172957} Valley of Wisdom · {npc:6176} Bath'rah the Windwatcher
	["At 50 {npc:13417}, the shaman trainer in the {object:172957}, asks for the four elements for {npc:6176}."] = "50. seviyede {object:172957}'daki Shaman eğitmeni {npc:13417}, {npc:6176} için dört elementi ister.",

	-- Step 2: Beram Skychaser
	-- {npc:3032} Beram Skychaser · {area:1640} Spirit Rise · {zone:1456} Thunder Bluff · {npc:6176} Bath'rah the Windwatcher · {quest:8410} Elemental Mastery · {quest:8412} Spirit Totem · {quest:8411} Mastering the Elements
	["At 50 {npc:3032}, a shaman trainer on {area:1640} in {zone:1456}, asks for the four elements for {npc:6176}. Skyborne: Forever's quest page lists {quest:8410} and {quest:8412} for Orcs, Tauren and Trolls only; if {npc:3032} has nothing for you, {npc:6176}'s own {quest:8411} is open to every Horde race, but {quest:8412} after it may still turn you away."] = "50. seviyede {zone:1456}'ta, {area:1640} üzerindeki Shaman eğitmenlerinden {npc:3032}, {npc:6176} için dört elementi ister. Skyborne: Forever'ın görev sayfası {quest:8410} ve {quest:8412} görevlerini yalnızca Orc, Tauren ve Troll ırkları için gösterir; {npc:3032}'ın sana verecek bir şeyi yoksa {npc:6176}'ın kendi {quest:8411} görevi her Horde ırkına açıktır, ama ondan sonraki {quest:8412} görevi seni yine de geri çevirebilir.",

	-- Step 3: The four elements
	["The four elements"] = "Dört element",
	-- {item:7069} Elemental Air · {zone:1417} Arathi Highlands · {area:320} Refuge Pointe · {area:333} Circle of East Binding · {npc:2794} Summoned Guardian · {zone:1447} Azshara · {npc:14269} Seeker Aqualon · {area:69} Lakeshire
	-- plural, as words: Thundering Exiles = {npc:2762} Thundering Exile · Rumbling Exiles = {npc:2592} Rumbling Exile · Burning Exiles = {npc:2760} Burning Exile · Cresting Exiles = {npc:2761} Cresting Exile
	["One each of {item:7069}, Fire, Earth and Water; all four trade, so the auction house is quickest. To farm them, {zone:1417} has the exiles at its stone circles (level 38-39, respawn under seven minutes): Thundering Exiles south-east of {area:320} (air), Rumbling Exiles south-west of it (earth) and Burning Exiles far to the north-west (fire), about one kill in eight to ten each, and Cresting Exiles at the {area:333} in the north-east (water, in about one in five of the corpses you can loot). Leave the {npc:2794} in the south-west alone: it is elite. Water also comes from the Patches of Elemental Water in {zone:1447} (two in five) or {npc:14269} by {area:69} in Redridge."] = "{item:7069}, Fire, Earth ve Water'dan birer tane; dördü de takas edilebilir, bu yüzden en hızlısı Auction House. Kendin farm etmek istersen {zone:1417} bölgesinin taş çemberlerinde Exile'lar bulunur (38-39. seviye, yedi dakikadan kısa sürede yeniden doğarlar): {area:320} kampının güneydoğusunda Thundering Exiles (hava), onun güneybatısında Rumbling Exiles (toprak) ve çok kuzeybatıda Burning Exiles (ateş), her biri yaklaşık sekiz ila on öldürmede bir; kuzeydoğudaki {area:333} çemberinde ise Cresting Exiles (su, yağmalayabildiğin cesetlerin yaklaşık beşte birinde). Güneybatıdaki {npc:2794}'a dokunma: elittir. Su ayrıca {zone:1447} bölgesindeki Patches of Elemental Water'dan (beşte iki) ya da Redridge'de {area:69} yakınındaki {npc:14269}'dan da gelir.",
	-- {item:7069} Elemental Air
	-- plural, as words: Thundering Exiles = {npc:2762} Thundering Exile
	["{item:7069}: Thundering Exiles"] = "{item:7069}: Thundering Exiles",
	-- {item:7068} Elemental Fire
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile
	["{item:7068}: Burning Exiles"] = "{item:7068}: Burning Exiles",
	-- {item:7067} Elemental Earth
	-- plural, as words: Rumbling Exiles = {npc:2592} Rumbling Exile
	["{item:7067}: Rumbling Exiles"] = "{item:7067}: Rumbling Exiles",
	-- {item:7070} Elemental Water · {zone:1447} Azshara
	-- plural, as words: Cresting Exiles = {npc:2761} Cresting Exile
	["{item:7070}: Cresting Exiles, or {zone:1447}'s water patches"] = "{item:7070}: Cresting Exiles ya da {zone:1447} bölgesindeki su birikintileri",

	-- Step 4: Bath'rah the Windwatcher
	-- {npc:6176} Bath'rah the Windwatcher · {zone:1416} Alterac Mountains · {area:272} Tarren Mill
	["{npc:6176} camps in the ruins of the east of {zone:1416}: from {area:272} follow the river east of town north into the hills."] = "{npc:6176}, {zone:1416} bölgesinin doğusundaki harabelerde kamp kurmuştur: {area:272}'den kasabanın doğusundaki nehri takip ederek kuzeye, tepelere çık.",

	-- Step 5: Spider eye and bear claw
	["Spider eye and bear claw"] = "Örümcek gözü ve ayı pençesi",
	-- {area:813} Bulwark · {zone:1422} Western Plaguelands · {area:3197} Chillwind Camp · {item:20610} Bloodshot Spider Eye · {spell:3427} Infected Wound · {item:20611} Thick Black Claw · {area:159} Brill
	-- plural, as words: Venom Mist Lurkers = {npc:1822} Venom Mist Lurker · Diseased Black Bears = {npc:1815} Diseased Black Bear · Carrion Vultures = {npc:1809} Carrion Vulture · Plague Lurkers = {npc:1824} Plague Lurker
	["Eight of each. Fly or ride to the {area:813} and on to the west edge of the {zone:1422}, north-west of {area:3197}: the Venom Mist Lurkers (level 50-51, they poison) give the {item:20610} and the Diseased Black Bears (level 51-52, {spell:3427}) the {item:20611}, one kill in five each; the two Carrion Vultures there drop either. The bigger Diseased Grizzlies and Plague Lurkers further east almost never drop them. A few bears and lurkers also roam south-east of {area:159} in Tirisfal."] = "Her birinden sekiz tane. {area:813}'a uç ya da binekle git ve {zone:1422} bölgesinin batı kenarına, {area:3197} kampının kuzeybatısına devam et: Venom Mist Lurkers (50-51. seviye, zehirlerler) {item:20610}, Diseased Black Bears (51-52. seviye, {spell:3427}) ise {item:20611} verir, her biri beş öldürmede bir; oradaki iki Carrion Vulture ikisini de düşürebilir. Daha doğudaki büyük Diseased Grizzlies ve Plague Lurkers bunları neredeyse hiç düşürmez. Birkaç ayı ve lurker da Tirisfal'da {area:159}'in güneydoğusunda dolaşır.",

	-- Step 7: The Sunken Temple
	-- {area:1417} Sunken Temple
	["The {area:1417}"] = "{area:1417}",
	-- {area:75} Stonard · {area:1417} Sunken Temple · {area:1477} Temple of Atal'Hakkar · {area:74} Pool of Tears · {npc:5716} Zul'Lor · {spell:139} Renew · {npc:3560} Healing Ward
	-- plural, as words: Shadow Bolt Volleys = {spell:9081} Shadow Bolt Volley
	["A five-player dungeon: needs a group of five, about level 50-55. Fly to {area:75} and ride east. The {area:1417} ({area:1477}) stands in the middle of the {area:74}: climb the stairs on the ruin's south side, dive into the flooded hall, swim down through it and follow the stairs and passages down to the portal. Two feathers of each colour, one from each of six elite troll mini-bosses (level 51-52) on the balconies around the temple's great round room, every kill, and each player on the quest loots their own: Gasher and {npc:5716} the Amber, Hukku and Mijan the Blue, Zolo and Loro the Green. Mijan heals the others ({spell:139}, a {npc:3560}): kill him first; Hukku summons guardians and throws Shadow Bolt Volleys."] = "Beş oyunculuk bir zindan: yaklaşık 50-55. seviyede beş kişilik bir grup gerekir. {area:75}'a uç ve binekle doğuya git. {area:1417} ({area:1477}), {area:74} gölünün ortasında durur: harabenin güney tarafındaki merdivenlerden çık, su basmış salona dal, içinden aşağı yüz ve merdivenleri ve geçitleri izleyerek portala in. Her renkten iki tüy gerekir; tapınağın büyük yuvarlak salonunu çevreleyen balkonlardaki altı elit troll mini-boss'un (51-52. seviye) her biri her öldürüşte bir tane düşürür ve görevdeki her oyuncu kendi tüyünü toplar: Amber tüyleri Gasher ve {npc:5716}, Blue tüyleri Hukku ve Mijan, Green tüyleri Zolo ve Loro düşürür. Mijan diğerlerini iyileştirir ({spell:139}, bir {npc:3560}): önce onu öldür; Hukku koruyucular çağırır ve Shadow Bolt Volley atar.",
	-- {item:20606} Amber Voodoo Feather · {npc:5716} Zul'Lor
	["{item:20606}: Gasher, {npc:5716}"] = "{item:20606}: Gasher, {npc:5716}",
	-- {item:20607} Blue Voodoo Feather
	["{item:20607}: Hukku, Mijan"] = "{item:20607}: Hukku, Mijan",
	-- {item:20608} Green Voodoo Feather
	["{item:20608}: Zolo, Loro"] = "{item:20608}: Zolo, Loro",

	-- Step 8: Bath'rah the Windwatcher
	-- {npc:6176} Bath'rah the Windwatcher
	["{npc:6176}: the old item choice may be gone, count on the experience"] = "{npc:6176}: eski eşya seçimi kaldırılmış olabilir, asıl ödül XP",
}
