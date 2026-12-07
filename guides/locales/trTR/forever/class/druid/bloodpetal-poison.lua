-- Turkish (trTR): the guide forever/class/druid/bloodpetal-poison (forever/class/druid/bloodpetal-poison.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Experience in Un'Goro at 50 and two healing potions; the Classic item choice may be gone in Forever."] = "50. seviyede Un'Goro'da XP ve iki iyileştirme iksiri; Classic'teki eşya seçeneği Forever'da kaldırılmış olabilir.",

	-- Step 1: Loganaar
	-- {spell:18960} Teleport: Moonglade · {npc:12042} Loganaar · {area:2361} Nighthaven · {npc:3033} Turak Runetotem · {npc:4217} Mathrengyl Bearwalker · {zone:1453} Stormwind
	["Cast {spell:18960}. {npc:12042} stands in {area:2361}; your class trainer ({npc:3033}, {npc:4217} or Theridran in {zone:1453}) offers the same quest."] = "{spell:18960} kullan. {npc:12042} {area:2361}'da durur; sınıf eğitmenin ({npc:3033}, {npc:4217} ya da {zone:1453}'deki Theridran) da aynı görevi verir.",

	-- Step 2: Torwa Pathfinder
	-- {area:976} Gadgetzan · {zone:1449} Un'Goro Crater · {npc:9619} Torwa Pathfinder
	["Fly to {area:976}, ride west to the long ramp down into {zone:1449}: {npc:9619} camps at its foot, in the south-east corner of the crater."] = "{area:976}'a uç, batıya, {zone:1449}'a inen uzun rampaya git: {npc:9619} rampanın dibinde, kraterin güneydoğu köşesinde kamp kurmuştur.",

	-- Step 3: Gorishi Stings and Bloodcap
	-- {item:22434} Bloodcap
	-- plural, as words: Gorishi Stings = {item:22435} Gorishi Sting
	["Gorishi Stings and {item:22434}"] = "Gorishi Stings ve {item:22434}",
	-- {area:540} Slithering Scar · {spell:8137} Silithid Pox · {area:541} Marshal's Refuge · {item:22434} Bloodcap
	-- plural, as words: Gorishi Wasps = {npc:6551} Gorishi Wasp · Bloodpetal Sprouts = {object:164958} Bloodpetal Sprout
	["Eight of each. The Gorishi Wasps and Stingers (level 51-52) in and around the {area:540}, the hive in the south-west of the crater, drop a sting about one kill in seven; the wasps share spawn points with the other bugs, so kill whatever stands near you to make room for more wasps (respawn five minutes). The bugs' {spell:8137} makes you take more physical damage for 30 minutes; Workers call for help when hurt. The Bloodpetal Sprouts grow all over the crater (around {area:541} and the western half): open them, about every other one gives a {item:22434}, back in three to five minutes."] = "Her birinden sekiz tane. Kraterin güneybatısındaki kovan {area:540}'ın içindeki ve çevresindeki Gorishi Wasps ve Stingers (51-52. seviye), yaklaşık her yedi öldürmede bir iğne düşürür; eşekarıları diğer böceklerle aynı doğma noktalarını paylaşır, o yüzden daha fazla eşekarısına yer açmak için yakınında ne varsa öldür (yeniden doğma beş dakika). Böceklerin {spell:8137} etkisi 30 dakika boyunca daha fazla fiziksel hasar almana neden olur; Workers yaralanınca yardım çağırır. Bloodpetal Sprouts kraterin her yerinde yetişir ({area:541} çevresinde ve batı yarısında): onları aç, yaklaşık iki taneden biri bir {item:22434} verir, üç ila beş dakikada geri gelir.",

	-- Step 5: Toxic Test
	-- {spell:14099} Mighty Blow · {spell:339} Entangling Roots · {item:22432} Devilsaur Barb · {spell:2637} Hibernate · {npc:6499} Ironhide Devilsaur · {npc:9619} Torwa Pathfinder
	-- plural, as words: Tyrant Devilsaurs = {npc:6500} Tyrant Devilsaur
	["Any Devilsaur counts, the Ironhide and Tyrant Devilsaurs too. They are elite (level 54-55), hit with {spell:14099} and outrun travel form. Grouping up is encouraged, but a druid can do it alone: Hibernate or {spell:339} it from range, stab it with the {item:22432} (the barb does not break {spell:2637}), then leave. The credit counts the moment the barb lands, even if you die after. The arrow points at the plain Devilsaurs of the west and north; an {npc:6499} roams the middle of the crater's south, nearer {npc:9619}."] = "Her Devilsaur sayılır, Ironhide ve Tyrant Devilsaurs da. Elittirler (54-55. seviye), {spell:14099} ile vururlar ve seyahat formundan hızlı koşarlar. Grup kurman önerilir, ama bir druid bunu tek başına yapabilir: onu uzaktan Hibernate ya da {spell:339} ile etkisiz bırak, {item:22432}'ı ona sapla (diken {spell:2637} etkisini bozmaz), sonra uzaklaş. Diken saplandığı anda görev ilerlemesi sayılır, sonra ölsen bile. Ok, batıdaki ve kuzeydeki sıradan Devilsaurs'u gösterir; kraterin güneyinin ortasında, {npc:9619}'a daha yakın bir {npc:6499} dolaşır.",
	-- {item:22432} Devilsaur Barb
	["Devilsaur: stab it with the {item:22432}"] = "Devilsaur: {item:22432}'ı sapla",
	-- {item:22432} Devilsaur Barb
	["Stab a Devilsaur with the {item:22432}"] = "Bir Devilsaur'a {item:22432}'ı sapla",

	-- Step 7: The Sunken Temple
	-- {area:1417} Sunken Temple
	["The {area:1417}"] = "{area:1417}",
	-- {area:75} Stonard · {area:1438} Nethergarde Keep · {zone:1419} Blasted Lands · {area:1477} The Temple of Atal'Hakkar · {area:74} Pool of Tears · {zone:1435} Swamp of Sorrows · {npc:8580} Atal'alarion · {spell:12887} Sweeping Slam · {spell:6524} Ground Tremor · {item:22444} Putrid Vine
	["A five-player dungeon: needs a group of five, about level 50-55. Horde: fly to {area:75}; Alliance: fly to {area:1438} in the {zone:1419} and ride north. {area:1477} stands in the middle of the {area:74} in the {zone:1435}: climb the stairs on the ruin's south side, dive into the flooded hall, swim down through it and follow the stairs and passages down to the portal. {npc:8580} (level 50 elite, {spell:12887} and {spell:6524}) only appears when the six serpent statues on the balcony ring above the altar pit are clicked in order: South, North, South-west, South-east, North-west, North-east (each turns green when right; a wrong order fails). Clear the trash by each statue and the pit below first; jumping down into the water is the quick way down, but a knockback near the edge can kill. The {item:22444} always drops."] = "Beş kişilik bir zindan: yaklaşık 50-55. seviyede beş kişilik bir grup gerekir. Horde: {area:75}'a uç; Alliance: {zone:1419} bölgesindeki {area:1438}'e uç ve kuzeye git. {area:1477}, {zone:1435} bölgesindeki {area:74}'in ortasında durur: harabenin güney tarafındaki merdivenleri çık, su basmış salona dal, içinden aşağı yüz ve portala kadar merdivenleri ve geçitleri izleyerek aşağı in. {npc:8580} (50. seviye elit, {spell:12887} ve {spell:6524}) ancak sunak çukurunun üzerindeki balkon halkasında bulunan altı yılan heykeline şu sırayla tıklandığında ortaya çıkar: güney, kuzey, güneybatı, güneydoğu, kuzeybatı, kuzeydoğu (doğru olduğunda her biri yeşile döner; yanlış sıra başarısız olur). Önce her heykelin yanındaki sıradan düşmanları (trash) ve aşağıdaki çukuru temizle; suya atlamak en hızlı iniş yoludur, ama kenara yakınken bir geri itme seni öldürebilir. {item:22444} her zaman düşer.",

	-- Step 8: A Better Ingredient
	-- {npc:9619} Torwa Pathfinder · {zone:1449} Un'Goro Crater
	["Back to {npc:9619} in the south-east corner of {zone:1449}."] = "{zone:1449}'ın güneydoğu köşesindeki {npc:9619}'a dön.",
	-- {npc:9619} Torwa Pathfinder
	["{npc:9619}: the old item choice may be gone, count on the experience"] = "{npc:9619}: eski eşya seçeneği kaldırılmış olabilir, XP'ye güven",
}
