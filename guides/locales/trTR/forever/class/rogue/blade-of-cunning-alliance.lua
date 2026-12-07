-- Turkish (trTR): the guide forever/class/rogue/blade-of-cunning-alliance (forever/class/rogue/blade-of-cunning-alliance.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:7298} Blade of Cunning
	["{item:7298} (Alliance)"] = "{item:7298} (Alliance)",
	["A dagger at 10 from your home town's rogue quests."] = "10. seviyede başlangıç kasabandaki Rogue görevlerinden gelen bir hançer.",

	-- Step 1: Seek out SI: 7
	-- {npc:917} Keryn Sylvius · {area:87} Goldshire · {npc:332} Master Mathias Shaw · {zone:1453} Stormwind · {spell:921} Pick Pocket
	["At 10 {npc:917}, the rogue trainer upstairs in the Lion's Pride Inn in {area:87}, gives you a package for {npc:332} in {zone:1453}. Train {spell:921} if you lack it: this chain needs it."] = "10. seviyede {area:87}'daki Lion's Pride Inn'in üst katındaki Rogue eğitmeni {npc:917}, {zone:1453}'deki {npc:332} için sana bir paket verir. {spell:921} sende yoksa öğren: bu zincir onu gerektiriyor.",

	-- Step 2: Master Mathias Shaw
	-- {zone:1453} Stormwind · {object:2100} Old Town
	["Head north to {zone:1453}. Shaw stands upstairs in the SI:7 building in {object:2100} (the quest says the Barracks; it means SI:7)."] = "Kuzeye, {zone:1453}'e git. Shaw, {object:2100}'daki SI:7 binasının üst katında duruyor (görev Barracks diyor; kastettiği SI:7).",

	-- Step 3: Defias Dockmaster
	-- {npc:6846} Defias Dockmaster · {area:797} Jerod's Landing · {area:87} Goldshire · {spell:921} Pick Pocket · {spell:2070} Sap
	["The {npc:6846} (level 10, a goblin) works in the dock house at {area:797}, on the river at Elwynn's southern edge, south of {area:87}. Stealth in and {spell:921} him from behind: the schedule never drops from his corpse. Do not open with {spell:2070} or a fight: he calls in three waves of bodyguards. Keep away from the fireplaces in the house; they burn you out of stealth. He is back 2 to 5 minutes after a death."] = "{npc:6846} (10. seviye, bir goblin), {area:87}'ın güneyinde, Elwynn'in güney ucundaki nehrin kıyısında, {area:797}'deki iskele evinde çalışıyor. Gizlenerek (Stealth) içeri gir ve arkasından {spell:921} uygula: çizelge cesedinden asla düşmez. {spell:2070} ile ya da dövüşle başlama: üç dalga halinde koruma çağırır. Evdeki şöminelerden uzak dur; seni stealth'ten çıkarırlar. Öldükten 2-5 dakika sonra geri gelir.",
	-- {spell:921} Pick Pocket · {npc:6846} Defias Dockmaster · {item:7675} Defias Shipping Schedule
	["{spell:921} the {npc:6846} for the {item:7675}"] = "{spell:921} ile {npc:6846}'dan {item:7675} al",

	-- Step 4: Back to Mathias Shaw
	["Back to Mathias Shaw"] = "Mathias Shaw'a dön",
	-- {npc:332} Master Mathias Shaw
	["{npc:332}, SI:7"] = "{npc:332}, SI:7",

	-- Step 5: Road to Salvation
	-- {npc:1234} Hogral Bakkan · {area:2102} Thunderbrew Distillery · {area:131} Kharanos · {npc:5165} Hulfdan Blackbeard · {zone:1455} Ironforge
	["At 10 {npc:1234}, the rogue trainer in the {area:2102} in {area:131}, sends you to {npc:5165} in {zone:1455}."] = "10. seviyede {area:131}'ta, {area:2102}'deki Rogue eğitmeni {npc:1234} seni {zone:1455}'daki {npc:5165} yanına gönderir.",

	-- Step 6: Hulfdan Blackbeard
	-- {npc:5165} Hulfdan Blackbeard · {object:32383} Forlorn Cavern · {zone:1455} Ironforge
	["{npc:5165} is in the {object:32383}, the rogue quarter in the north of {zone:1455}: go into the building with a shady dealer outside and down the stairs."] = "{npc:5165}, {zone:1455}'un kuzeyindeki Rogue mahallesinde, {object:32383} içinde: dışında şüpheli bir satıcı duran binaya gir ve merdivenlerden aşağı in.",

	-- Step 7: Onin MacHammar
	-- {area:133} Gnomeregan · {npc:6886} Onin MacHammar · {npc:1211} Leper Gnome
	["Head west to {area:133}. Beside the road to its entrance stands a wooden spiral tower: {npc:6886} waits stealthed on the top platform, next to a level 10 {npc:1211}, so you only see him up close."] = "Batıya, {area:133}'a git. Girişine giden yolun kenarında ahşap, sarmal bir kule var: {npc:6886} en üst platformda, 10. seviye bir {npc:1211}'un yanında gizlenmiş bekliyor, bu yüzden onu ancak yakından görürsün.",

	-- Step 8: Back to Hulfdan Blackbeard
	-- {npc:5165} Hulfdan Blackbeard
	["Back to {npc:5165}"] = "{npc:5165} yanına dön",

	-- Step 9: The Apple Falls
	-- {npc:3599} Jannok Breezesong · {area:186} Dolanaar · {npc:4163} Syurna · {zone:1457} Darnassus
	["At 10 {npc:3599}, the rogue trainer in the {area:186} inn, gives you a rose for {npc:4163} in {zone:1457}. If you lose the rose, abandon the quest and take it again."] = "10. seviyede {area:186} hanındaki Rogue eğitmeni {npc:3599}, {zone:1457}'taki {npc:4163} için sana bir gül verir. Gülü kaybedersen görevi iptal et ve yeniden al.",

	-- Step 10: Syurna
	-- {zone:1457} Darnassus · {npc:4163} Syurna · {area:1658} Cenarion Enclave
	["Head west to {zone:1457}. {npc:4163} is below ground in the {area:1658}: the way down is the opening at the foot of the split tree left of the Arch Druid's tree, near the nightsaber trainer. Her map marker shows above ground."] = "Batıya, {zone:1457}'a git. {npc:4163}, {area:1658}'de yerin altında: aşağı inen yol, Arch Druid'in ağacının solundaki yarık ağacın dibindeki açıklık, nightsaber eğitmeninin yakınında. Haritadaki işareti onu yerin üstünde gösterir.",

	-- Step 11: Sethir the Ancient
	-- {npc:6909} Sethir the Ancient · {area:264} Oracle Glade · {spell:2983} Sprint
	["{npc:6909} (level 12 satyr) lives out on a great branch north of the {area:264}: go through the V-shaped gap in the wall north of the glade and out along the branch. Pick his pocket for the journal; killing him does not give it, and a fight brings out three Minions of Sethir. He walks between the main branch and a side branch: wait stealthed at the far end of the main branch and pick him from behind when he comes back. Then {spell:2983} away. He is back 8 1/2 minutes after a death."] = "{npc:6909} (12. seviye satyr), {area:264}'in kuzeyinde büyük bir dalın üzerinde yaşıyor: açıklığın kuzeyindeki duvarda V şeklindeki boşluktan geç ve dal boyunca ilerle. Günlük için cebini soy; onu öldürmek günlüğü vermez, dövüş de üç Minion of Sethir çıkarır. Ana dal ile bir yan dal arasında gidip gelir: ana dalın uç kısmında gizlenmiş bekle ve geri döndüğünde arkasından cebini soy. Sonra {spell:2983} ile uzaklaş. Öldükten 8 1/2 dakika sonra geri gelir.",
	-- {item:7737} Sethir's Journal
	["Pick Pocket Sethir the Ancient for {item:7737}"] = "Pick Pocket ile Sethir the Ancient'tan {item:7737} al",

	-- Step 12: Back to Syurna
	-- {npc:4163} Syurna
	["Back to {npc:4163}"] = "{npc:4163}'ya dön",
}
