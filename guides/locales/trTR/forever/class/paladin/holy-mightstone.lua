-- Turkish (trTR): the guide forever/class/paladin/holy-mightstone (forever/class/paladin/holy-mightstone.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["A one-use stone that makes you much stronger against undead for 10 minutes; the old item choice may be gone in Forever."] = "10 dakika boyunca seni undead'lere karşı çok daha güçlü kılan tek kullanımlık bir taş; eski eşya seçeneği Forever'da kaldırılmış olabilir.",

	-- Step 1: Lord Grayson Shadowbreaker
	-- {npc:928} Lord Grayson Shadowbreaker · {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {npc:5149} Brandur Ironhammer · {zone:1455} Ironforge
	["At 50 {npc:928}, the paladin trainer in the Cathedral of Light, sends you to {area:3197} in the {zone:1422}. {npc:5149} in {zone:1455} gives the same quest."] = "50. seviyede Cathedral of Light'taki Paladin eğitmeni {npc:928} seni {zone:1422} bölgesindeki {area:3197} kampına gönderir. {zone:1455} şehrindeki {npc:5149} de aynı görevi verir.",

	-- Step 2: Brandur Ironhammer
	-- {npc:5149} Brandur Ironhammer · {object:32362} Mystic Ward · {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {npc:928} Lord Grayson Shadowbreaker · {zone:1453} Stormwind
	["At 50 {npc:5149}, the paladin trainer in the {object:32362}, sends you to {area:3197} in the {zone:1422}. {npc:928} in {zone:1453} gives the same quest."] = "50. seviyede {object:32362} bölümündeki Paladin eğitmeni {npc:5149} seni {zone:1422} bölgesindeki {area:3197} kampına gönderir. {zone:1453} şehrindeki {npc:928} de aynı görevi verir.",

	-- Step 3: Chillwind Camp
	-- {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {npc:10838} Commander Ashlam Valorfist · {npc:10840} Argent Officer Pureheart
	["{area:3197} is the Alliance camp at the south end of the {zone:1422}, north of the Alterac foothills. {npc:10838} commands it; {npc:10840} stands in the same camp."] = "{area:3197}, {zone:1422} bölgesinin güney ucunda, Alterac eteklerinin kuzeyindeki Alliance kampıdır. Kampın komutanı {npc:10838}; {npc:10840} de aynı kampta durur.",

	-- Step 4: The Argent Dawn Commission
	-- {quest:5401} Argent Dawn Commission
	["The {quest:5401}"] = "{quest:5401}",
	-- {quest:5401} Argent Dawn Commission · {npc:10840} Argent Officer Pureheart · {area:2268} Light's Hope Chapel
	["The Scourge drop no Scourgestones unless an {quest:5401} is worn. {npc:10840} gives one through her quest, {quest:5401}, handed in straight away (one from {area:2268} works the same). It shows as a buff that never runs out, and it stays on until the 20 stones are in."] = "Bir {quest:5401} takılı değilse Scourge yaratıkları Scourgestone düşürmez. {npc:10840} kendi görevi {quest:5401} ile bir tane verir, görev de hemen teslim edilir ({area:2268} kaynaklı bir tane de aynı işi görür). Hiç bitmeyen bir buff olarak görünür ve 20 taş tamamlanana kadar üzerinde kalır.",
	-- {quest:5401} Argent Dawn Commission
	["the {quest:5401} trinket: equip it"] = "{quest:5401} trinket'i: kuşan",

	-- Step 5: Minion's Scourgestones
	-- plural, as words: Minion's Scourgestones = {item:12840} Minion's Scourgestone
	["Minion's Scourgestones"] = "Minion's Scourgestone'lar",
	-- {zone:1422} Western Plaguelands · {item:12840} Minion's Scourgestone · {area:197} Sorrow Hill · {area:3197} Chillwind Camp · {area:196} Uther's Tomb · {spell:120} Cone of Cold · {spell:1449} Arcane Explosion
	-- plural, as words: Flesh Golems = {npc:1805} Flesh Golem · Skeletal Guardians = {npc:10390} Skeletal Guardian · Dark Summoners = {npc:8551} Dark Summoner
	["Kill the Scourge of the {zone:1422} with the Commission on: skeletons, ghouls and cultists (level 50-58) drop a {item:12840} about two kills in five. {area:197}, just east of {area:3197} around {area:196}, is the closest farm. Avoid the Flesh Golems that patrol the fields; Skeletal Guardians cast {spell:120} and {spell:1449} up close, Dark Summoners run for help at low health."] = "Commission'ı kuşanmışken {zone:1422} bölgesindeki Scourge yaratıklarını öldür: iskeletler, ghoul'lar ve tarikatçılar (50-58. seviye) yaklaşık beş öldürmede iki kez {item:12840} düşürür. {area:3197} kampının hemen doğusunda, {area:196} çevresindeki {area:197} en yakın farm yeridir. Tarlalarda devriye gezen Flesh Golem'lerden uzak dur; Skeletal Guardian'lar yakından {spell:120} ve {spell:1449} kullanır, Dark Summoner'lar canları azalınca yardım çağırmaya kaçar.",
	-- {item:12840} Minion's Scourgestone
	["{item:12840} x20"] = "{item:12840} x20",

	-- Step 6: High Priest Thel'danis
	-- {npc:1854} High Priest Thel'danis · {area:196} Uther's Tomb · {area:197} Sorrow Hill · {item:20612} Inert Scourgestone
	["{npc:1854} keeps watch at {area:196} on {area:197}, east of the camp. He turns your 20 stones into one {item:20612}: keep it."] = "{npc:1854}, kampın doğusunda, {area:197} üzerindeki {area:196} yanında nöbet tutar. 20 taşını bir {item:20612} haline getirir: sakla.",

	-- Step 7: Commander Ashlam Valorfist
	-- {area:3197} Chillwind Camp · {area:1417} Sunken Temple
	["Back to {area:3197}. Ashlam needs the voodoo of the {area:1417}'s trolls for the stone."] = "{area:3197} kampına dön. Ashlam'ın taş için {area:1417} trollerinin vudu büyüsüne ihtiyacı var.",

	-- Step 8: The Sunken Temple
	-- {area:1417} Sunken Temple
	["The {area:1417}"] = "{area:1417}",
	-- {area:1477} The Temple of Atal'Hakkar · {area:1417} Sunken Temple · {area:74} Pool of Tears · {zone:1435} Swamp of Sorrows · {npc:5716} Zul'Lor
	-- plural, as words: Shadow Bolt Volleys = {spell:9081} Shadow Bolt Volley
	["{area:1477}, the {area:1417}, lies in the {area:74} in eastern {zone:1435}: go up the ruin's stairs, dive into the flooded hall and follow the stairs down to the portal. It is a dungeon for a group of five at about 50-55. Six elite troll minibosses (level 51-52) stand on the balconies around the temple's great round room, each behind a pack of elites on its side path. Each drops its feather every time: Gasher and {npc:5716} the Amber, Hukku and Mijan the Blue, Zolo and Loro the Green; you need all six. Hukku calls guardians and throws Shadow Bolt Volleys, Mijan heals: kill them first."] = "{area:1477}, yani {area:1417}, doğu {zone:1435} bölgesindeki {area:74} gölündedir: harabenin merdivenlerinden çık, sular altındaki salona dal ve merdivenleri izleyerek portala in. Yaklaşık 50-55. seviyedeki beş kişilik gruplar için bir zindandır. Altı elit troll mini boss'u (51-52. seviye) tapınağın büyük yuvarlak salonunun etrafındaki balkonlarda, her biri kendi yan yolundaki bir elit grubun arkasında durur. Her biri tüyünü her seferinde düşürür (Amber: Gasher ve {npc:5716}; Blue: Hukku ve Mijan; Green: Zolo ve Loro); altısı da gerekiyor. Hukku muhafız çağırır ve Shadow Bolt Volley atar, Mijan iyileştirir: önce onları öldür.",
	-- {item:20606} Amber Voodoo Feather · {npc:5716} Zul'Lor
	["{item:20606} x2: Gasher, {npc:5716}"] = "{item:20606} x2: Gasher, {npc:5716}",
	-- {item:20607} Blue Voodoo Feather
	["{item:20607} x2: Hukku, Mijan"] = "{item:20607} x2: Hukku, Mijan",
	-- {item:20608} Green Voodoo Feather
	["{item:20608} x2: Zolo, Loro"] = "{item:20608} x2: Zolo, Loro",

	-- Step 9: Forging the Mightstone
	-- {area:3197} Chillwind Camp · {item:20620} Holy Mightstone · {item:20505} Chivalrous Signet · {item:20504} Lightforged Blade · {item:20512} Sanctified Orb · {area:2279} Stratholme · {area:2057} Scholomance
	-- was: ["Back to Ashlam in {area:3197}: he forges the {item:20620}. Look at the reward window before you hand in: Classic also offered the {item:20505}, the {item:20504} or the {item:20512}, and Forever's notes say that choice may be gone. Use the stone before a fight against undead ({area:2279}, {area:2057}): it lasts ten minutes and is gone after one use."] = "Zurück zu Ashlam im {area:3197}: Er schmiedet {item:20620}. Sieh dir das Belohnungsfenster an, bevor du abgibst: Classic bot außerdem {item:20505}, {item:20504} oder {item:20512}, und die Hinweise von Forever sagen, dass diese Auswahl entfallen könnte. Benutze den Stein vor einem Kampf gegen Untote ({area:2279}, {area:2057}): Er hält zehn Minuten und ist nach einem Einsatz weg."
	["Back to Ashlam in {area:3197}: he forges the {item:20620}. Classic also offered the {item:20505}, the {item:20504} or the {item:20512}, and Forever's notes say that choice may be gone. The stone is for a fight against undead ({area:2279}, {area:2057}): it lasts ten minutes and is gone after one use."] = "{area:3197} kampında Ashlam'a dön: {item:20620} taşını o döver. Classic'te {item:20505}, {item:20504} ya da {item:20512} de seçenek olarak sunuluyordu ve Forever'ın notlarına göre bu seçim kaldırılmış olabilir. Taş, undead'lere karşı bir savaş içindir ({area:2279}, {area:2057}): on dakika sürer ve tek kullanımdan sonra biter.",
}
