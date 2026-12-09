-- Turkish (trTR): the guide forever/class/warlock/orb-of-orahil (forever/class/warlock/orb-of-orahil.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Orb of Orahil"] = "Orb of Orahil",
	["An off-hand orb or a staff for your late 30s, down the felhound's or the infernal's path, your pick."] = "30'lu seviyelerin sonu için bir off-hand küre ya da bir asa; felhound ya da infernal yolundan, seçim senin.",

	-- Step 1: Knowledge of the Orb of Orahil (Stormwind)
	-- {npc:461} Demisette Cloyce · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6266} Menara Voidrender · {area:392} Ratchet
	["At 35 {npc:461} in the {object:2164}, in the {object:2101}, sends you to {npc:6266} in {area:392}."] = "35. seviyede {object:2101} semtindeki {object:2164} meyhanesinde bulunan {npc:461} seni {area:392}'teki {npc:6266}'a gönderir.",

	-- Step 2: Knowledge of the Orb of Orahil (Ironforge)
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {npc:6266} Menara Voidrender · {area:392} Ratchet
	["At 35 {npc:5172} in {zone:1455} sends you to {npc:6266} in {area:392}."] = "35. seviyede {zone:1455}'daki {npc:5172} seni {area:392}'teki {npc:6266}'a gönderir.",

	-- Step 3: Knowledge of the Orb of Orahil (Orgrimmar)
	-- {npc:3326} Zevrost · {object:172960} Cleft of Shadow · {npc:6266} Menara Voidrender · {area:392} Ratchet
	["At 35 {npc:3326} in the {object:172960} sends you to {npc:6266} in {area:392}."] = "35. seviyede {object:172960} içindeki {npc:3326} seni {area:392}'teki {npc:6266}'a gönderir.",

	-- Step 4: Knowledge of the Orb of Orahil (Undercity)
	-- {npc:4563} Kaal Soulreaper · {object:36082} Magic Quarter · {npc:6266} Menara Voidrender · {area:392} Ratchet · {zone:1420} Tirisfal Glades · {zone:1411} Durotar
	["At 35 {npc:4563} in the {object:36082} sends you to {npc:6266} in {area:392}. The zeppelin from {zone:1420} flies to {zone:1411}."] = "35. seviyede {object:36082} semtindeki {npc:4563} seni {area:392}'teki {npc:6266}'a gönderir. {zone:1420} bölgesinden kalkan zeplin {zone:1411}'a uçar.",

	-- Step 5: Menara Voidrender
	-- {npc:6266} Menara Voidrender · {npc:6251} Strahad Farsan · {area:392} Ratchet
	["{npc:6266} and her two acolytes stand in {npc:6251}'s tower on the hill above {area:392}."] = "{npc:6266} ve iki çırağı, {area:392}'in üstündeki tepede, {npc:6251}'ın kulesinde durur.",

	-- Step 6: Choose an acolyte
	["Choose an acolyte"] = "Bir çırak seç",
	-- {npc:6254} Acolyte Wytula · {item:15106} Staff of Dar'Orahil · {npc:6252} Acolyte Magaz · {item:15105} Staff of Noh'Orahil
	["Pick one acolyte: you can take only one of their quests. {npc:6254}'s felhound path ends with the Orb or {item:15106}, the shadow versions; {npc:6252}'s infernal path with the Orb or {item:15105}, much the same items on the fire side. Most warlocks lean on shadow, but compare the four in their tooltips first. The guide follows the one you take. Keep the ruby or the emerald: it is handed back."] = "Bir çırak seç: görevlerinden yalnızca birini alabilirsin. {npc:6254}'nın felhound yolu Orb ya da {item:15106} ile, yani Shadow sürümleriyle biter; {npc:6252}'ın infernal yolu ise Orb ya da {item:15105} ile, ateş tarafında hemen hemen aynı eşyalarla. Çoğu Warlock Shadow'a yönelir, ama önce dördünü ipuçlarında karşılaştır. Rehber hangisini alırsan onu izler. Yakutu ya da zümrüdü sakla: geri teslim ediliyor.",
	-- {npc:6254} Acolyte Wytula · {item:12647} Felhas Ruby
	["{npc:6254}: she gives you the {item:12647}"] = "{npc:6254}: sana {item:12647}'yi verir",
	-- {npc:6252} Acolyte Magaz · {item:12646} Infus Emerald
	["{npc:6252}: he gives you the {item:12646}"] = "{npc:6252}: sana {item:12646}'ı verir",

	-- Step 7: Mannoroc Coven
	-- {item:7291} Infernal Orb
	-- plural, as words: Burning Blade Summoners = {npc:4668} Burning Blade Summoner · Mana Eaters = {npc:4678} Mana Eater · Mage Hunters = {npc:4681} Mage Hunter · Ley Hunters = {npc:4685} Ley Hunter · Lesser Infernals = {npc:4676} Lesser Infernal
	["Burning Blade Summoners (38-39, warlocks with imps) always drop the {item:7291}. The gems do no damage, so the demon has to die while the channel runs. The ruby works on felhounds: Mana Eaters (37-38) in the north, Mage Hunters (38) and Ley Hunters (39) further south. The emerald works on Lesser Infernals (36-37, fire-resistant)."] = "Burning Blade Summoner'lar (38-39, imp'li warlock'lar) her zaman {item:7291} düşürür. Taşlar hasar vermez, bu yüzden iblisin kanal sürerken ölmesi gerekir. Yakut felhound'larda işe yarar: kuzeyde Mana Eater'lar (37-38), daha güneyde Mage Hunter'lar (38) ve Ley Hunter'lar (39). Zümrüt Lesser Infernal'larda işe yarar (36-37, ateşe dirençli).",
	-- {item:7291} Infernal Orb
	-- plural, as words: Burning Blade Summoners = {npc:4668} Burning Blade Summoner
	["{item:7291}, from the Burning Blade Summoners"] = "{item:7291}, Burning Blade Summoner'lardan",
	-- {item:12648} Imprisoned Felhound Spirit · {npc:4678} Mana Eater · {npc:4681} Mage Hunter · {npc:4685} Ley Hunter
	["{item:12648}, from a {npc:4678}, {npc:4681} or {npc:4685}"] = "{item:12648}: bir {npc:4678}, {npc:4681} ya da {npc:4685} yaratığından",
	-- {item:12649} Imprisoned Infernal Spirit · {npc:4676} Lesser Infernal
	["{item:12649}, from a {npc:4676}"] = "{item:12649}: bir {npc:4676} yaratığından",

	-- Step 8: The demon's spirit
	["The demon's spirit"] = "İblisin ruhu",
	-- {npc:6266} Menara Voidrender · {area:392} Ratchet
	["Back to {npc:6266} in the tower above {area:392} with the spirit and the gem first: her orb follows from it."] = "Önce ruh ve taşla birlikte {area:392}'in üstündeki kulede bulunan {npc:6266}'a dön: onun küre görevi bunun ardından gelir.",

	-- Step 9: Tabetha
	-- {npc:6546} Tabetha · {zone:1445} Dustwallow Marsh · {zone:1413} Barrens · {npc:6549} Demon of the Orb · {spell:710} Banish
	["{npc:6546} lives at her farm in the middle of {zone:1445}, south of the road from the {zone:1413} and south-west of Theramore; a spirit healer stands beside it. Deadmire, a level 45 crocolisk, patrols the creeks just north-east. Hand in the orb now; Cleansing waits for level 40. Before you accept it, clear the spiders and crocolisks around her paddock. Accepting starts a 3-minute timer: she walks to the paddock and lets the {npc:6549} out. It is elite (level 40): grouping up is encouraged; a warlock of about 40 can solo it with Fear or {spell:710} and damage over time, a level 38 one brings a friend. The timer keeps running after the kill, so hand in at once. If time runs out, abandon the quest and take it from {npc:6546} again."] = "{npc:6546}, {zone:1445} bölgesinin ortasında, {zone:1413} bölgesinden gelen yolun güneyinde ve Theramore'un güneybatısındaki çiftliğinde yaşar; hemen yanında bir ruh şifacısı durur. 45. seviye bir crocolisk olan Deadmire, hemen kuzeydoğudaki derelerde devriye gezer. Küreyi şimdi teslim et; Cleansing görevi 40. seviyeyi bekliyor. Kabul etmeden önce ağılının çevresindeki örümcekleri ve crocolisk'leri temizle. Kabul edince 3 dakikalık bir sayaç başlar: ağıla yürür ve {npc:6549}'u dışarı salar. Elittir (40. seviye): grup kurman tavsiye edilir; yaklaşık 40. seviye bir Warlock onu Fear ya da {spell:710} ve zamanla hasar veren büyülerle tek başına yenebilir, 38. seviye bir Warlock ise bir arkadaş getirsin. Öldürdükten sonra da sayaç işlemeye devam eder, o yüzden hemen teslim et. Süre dolarsa görevi iptal et ve {npc:6546}'dan yeniden al.",

	-- Step 10: The Orb of Dar'Orahil
	-- {item:15108} Orb of Dar'Orahil
	["The {item:15108}"] = "{item:15108}",
	-- {npc:6266} Menara Voidrender · {area:392} Ratchet · {item:15108} Orb of Dar'Orahil
	["Back to {npc:6266} in the tower above {area:392} with the cleansed orb. On the felhound path, accept her last quest and wait beside her while she completes the {item:15108} (do not attack her: the quest log calls it a kill), then speak to her again and pick the off-hand orb or the staff."] = "Temizlenmiş küreyle {area:392}'in üstündeki kulede bulunan {npc:6266}'a dön. Felhound yolundaysan son görevini kabul et ve o {item:15108}'i tamamlarken yanında bekle (ona saldırma: görev günlüğü bunu öldürme olarak gösterir), sonra onunla yeniden konuş ve off-hand küreyi ya da asayı seç.",
	-- {npc:6266} Menara Voidrender
	["Wait beside {npc:6266} while she makes the orb"] = "{npc:6266} küreyi yaparken yanında bekle",

	-- Step 11: The Orb of Noh'Orahil
	-- {item:15107} Orb of Noh'Orahil
	["The {item:15107}"] = "{item:15107}",
	-- {npc:6266} Menara Voidrender · {item:15107} Orb of Noh'Orahil
	["On the infernal path, accept her last quest and wait beside {npc:6266} while she completes the {item:15107}, then speak to her again and pick the off-hand orb or the staff."] = "İnfernal yolundaysan son görevini kabul et ve {npc:6266} {item:15107}'i tamamlarken yanında bekle, sonra onunla yeniden konuş ve off-hand küreyi ya da asayı seç.",
}
