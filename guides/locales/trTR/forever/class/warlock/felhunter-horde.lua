-- Turkish (trTR): the guide forever/class/warlock/felhunter-horde (forever/class/warlock/felhunter-horde.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Felhunter (Horde)"] = "Felhunter (Horde)",
	-- {item:22244} Box of Souls
	["The felhunter, the demon to bring against spellcasters, and a {item:22244} for your shards."] = "Büyü yapan düşmanlara karşı çağıracağın iblis felhunter ve shard'ların için bir {item:22244}.",

	-- Step 1: Seeking Strahad (Orgrimmar)
	-- {npc:5875} Gan'rul Bloodeye · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {npc:6251} Strahad Farsan · {area:392} Ratchet
	["At 30 {npc:5875}, in the {object:172960} under the {object:172982}, sends you to {npc:6251} in {area:392}."] = "30. seviyede {object:172982}'in altındaki {object:172960}'daki {npc:5875}, seni {area:392}'teki {npc:6251}'a gönderir.",

	-- Step 2: Seeking Strahad (Undercity)
	-- {npc:5675} Carendin Halgar · {object:36082} Magic Quarter · {npc:6251} Strahad Farsan · {area:392} Ratchet · {zone:1420} Tirisfal Glades · {zone:1411} Durotar · {quest:3001} Seeking Strahad
	["At 30 {npc:5675}, in the {object:36082}, sends you to {npc:6251} in {area:392}. The zeppelin from {zone:1420} flies to {zone:1411}. Take only one {quest:3001}: if {npc:6251} offers nothing, drop the duplicate from your log."] = "30. seviyede {object:36082}'daki {npc:5675}, seni {area:392}'teki {npc:6251}'a gönderir. {zone:1420}'den kalkan zeplin {zone:1411}'a uçar. Yalnızca bir {quest:3001} görevi al: {npc:6251} sana bir şey vermiyorsa fazladan olanı görev günlüğünden iptal et.",

	-- Step 3: Strahad Farsan
	-- {area:392} Ratchet · {zone:1454} Orgrimmar · {npc:6251} Strahad Farsan · {npc:6266} Menara Voidrender · {npc:6293} Jorah Annison · {zone:1458} Undercity
	["{area:392}'s flight point is a short flight from {zone:1454}'s. {npc:6251} stands on the hill above the town, behind the engineers' hut, by his little tower; {npc:6266} and two acolytes are with him. He sends you to {npc:6293} in the {zone:1458}."] = "{zone:1454}'dan {area:392} uçuş noktasına kısa bir uçuş var. {npc:6251}, kasabanın üstündeki tepede, mühendislerin kulübesinin arkasında, küçük kulesinin yanında durur; yanında {npc:6266} ve iki mürit vardır. Seni {zone:1458}'deki {npc:6293}'a gönderir.",

	-- Step 4: Jorah Annison
	-- {npc:6293} Jorah Annison · {object:36082} Magic Quarter · {zone:1458} Undercity · {quest:1801} Tome of the Cabal · {area:287} Hillsbrad · {zone:1441} Thousand Needles
	["{npc:6293} is in the {object:36082} of the {zone:1458}. He wants two lost pieces of the {quest:1801}: one on the {area:287} coast, one in {zone:1441}."] = "{npc:6293}, {zone:1458}'nin {object:36082} kesimindedir. {quest:1801}'ın iki kayıp parçasını ister: biri {area:287} kıyısında, biri {zone:1441} bölgesinde.",

	-- Step 5: Moldy Tome
	-- {area:271} Southshore
	["The tome is a small grey-blue book lying in the sand of a murloc camp on the shore south-west of {area:271}, near the water's edge. Six or seven murlocs guard it and more lurk underwater: they come in groups, so Fear one and keep your voidwalker on the rest. Walk down to the water to click it; from the hillside the crates block the cursor."] = "Kitap, {area:271}'un güneybatısındaki kıyıda, bir murloc kampının kumunda, su kenarına yakın duran küçük, gri-mavi bir kitap. Altı yedi murloc onu korur, su altında daha fazlası pusuda bekler: grup halinde gelirler, bu yüzden birine Fear at ve voidwalker'ını diğerlerinin üzerinde tut. Tıklamak için suya kadar in; yamaçtan bakınca sandıklar imleci engeller.",
	-- {item:6931} Moldy Tome · {quest:1803} Tome of the Cabal
	["{item:6931}, from the {quest:1803} on the sand"] = "{item:6931}, kumdaki {quest:1803}'dan",

	-- Step 6: Tattered Manuscript
	-- {area:484} Freewind Post
	["The centaur cave opens in the cliffs north of {area:484}. Inside, keep right at each fork, cross the pool by the small waterfall, and open the small dark box against the wall beside a larger chest: the larger one is the wrong one. You can open it only while on the quest. The centaurs respawn behind you on the way out."] = "Centaur mağarası {area:484}'un kuzeyindeki uçurumlarda açılır. İçeride her çatalda sağdan git, küçük şelalenin yanındaki gölcüğü geç ve daha büyük bir sandığın yanında, duvara dayalı küçük koyu renkli kutuyu aç: büyük olan yanlış sandıktır. Kutuyu yalnızca görevdeyken açabilirsin. Çıkarken centaur'lar arkanda yeniden doğar.",
	-- {item:6997} Tattered Manuscript · {object:92423} Damaged Chest
	["{item:6997}, in the {object:92423}"] = "{item:6997}, {object:92423} içinde",

	-- Step 7: Back to Jorah Annison
	-- {npc:6293} Jorah Annison
	["Back to {npc:6293}"] = "{npc:6293}'a dön",
	-- {npc:6293} Jorah Annison · {item:7006} Reconstructed Tome · {npc:6251} Strahad Farsan
	["{npc:6293} pieces the tome together and gives you the {item:7006}: keep it, {npc:6251} takes it with the rods."] = "{npc:6293} kitabı bir araya getirir ve sana {item:7006} verir: sakla, {npc:6251} onu çubuklarla birlikte alır.",

	-- Step 8: Rods of Channeling
	["Rods of Channeling"] = "Rods of Channeling",
	-- {area:1036} Angerfang Encampment · {zone:1437} Wetlands · {area:881} Thandol Span · {zone:1417} Arathi Highlands
	["The Dragonmaw hold {area:1036} in the hills east of the road through the {zone:1437}, south of the {area:881} you cross from {zone:1417}. Only the casters drop the rods, four kills in five: the Bonewarders (level 27, with skeleton pets) and Shadowwarders (28). A steep path north of the central spirit healer leads up into the camp past most of the warriors."] = "Dragonmaw'lar, {zone:1437} bölgesinden geçen yolun doğusundaki tepelerde, {zone:1417} bölgesinden geçtiğin {area:881} köprüsünün güneyinde {area:1036} kampını tutar. Çubukları yalnızca büyücüler düşürür, beş öldürmede dört: Bonewarders (27. seviye, iskelet yoldaşlı) ve Shadowwarders (28). Ortadaki ruh şifacısının kuzeyindeki dik bir patika, savaşçıların çoğunu atlayarak kampa çıkar.",
	["Rods of Channeling, from the Dragonmaw casters"] = "Rods of Channeling, Dragonmaw büyücülerinden",

	-- Step 9: The Binding
	-- {npc:6251} Strahad Farsan · {area:392} Ratchet · {quest:1804} Tome of the Cabal · {quest:1795} The Binding
	["Back to {npc:6251} in {area:392}. When you accept, he draws the summoning circle and his acolytes channel a greater circle over it: wait inside the tower until both are done. Then use the {quest:1804} on the circle. The felhunter (level 30, not elite) silences and eats mana, and it vanishes after two minutes: have your voidwalker out, open with your damage over time at once and let the voidwalker tank. If you die or it wins, abandon {quest:1795} and take it again from {npc:6251}. Keep the tome: {npc:6251} takes it back."] = "{area:392}'teki {npc:6251}'a dön. Görevi kabul edince çağırma çemberini çizer, yardımcıları da üzerine daha büyük bir çember kanalize eder: ikisi de bitene kadar kulenin içinde bekle. Sonra çemberin üzerinde {quest:1804} kitabını kullan. Felhunter (30. seviye, elit değil) susturur ve mana yer, iki dakika sonra da kaybolur: voidwalker'ın çağrılmış olsun, hemen zamanla hasar veren büyülerinle başla ve tank'lığı voidwalker'a bırak. Ölürsen ya da o kazanırsa {quest:1795} görevini iptal et ve {npc:6251}'dan yeniden al. Kitabı sakla: {npc:6251} onu geri alır.",
	-- {quest:1804} Tome of the Cabal
	["{quest:1804}, on the circle"] = "{quest:1804}, çemberin üzerinde",
}
