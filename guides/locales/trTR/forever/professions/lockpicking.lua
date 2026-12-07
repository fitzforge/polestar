-- Turkish (trTR): the guide forever/professions/lockpicking (forever/professions/lockpicking.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Reach level 16
	["Reach level 16"] = "16. seviyeye ulaş",
	-- {spell:1804} Pick Lock
	["{spell:1804} needs level 16."] = "{spell:1804} için 16. seviye gerekir.",

	-- Step 2: Learn Pick Lock
	-- {spell:1804} Pick Lock
	["Learn {spell:1804}"] = "{spell:1804} öğren",
	-- {skill:633} Lockpicking
	["Any Rogue trainer teaches it; it starts {skill:633}."] = "Her Rogue eğitmeni öğretir; {skill:633} becerisini başlatır.",

	-- Step 3: Buy Thieves' Tools
	-- {item:5060} Thieves' Tools
	["Buy {item:5060}"] = "{item:5060} satın al",
	-- {spell:1804} Pick Lock
	["A tool: {spell:1804} needs it in your bags."] = "Bir alet: {spell:1804} bunun çantanda olmasını ister.",

	-- Step 4: Pick the Buccaneer's Strongboxes until 80 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 80 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "80'e kadar Buccaneer's Strongbox kilitlerini aç · {area:392} yakınındaki korsan gemisi · {spell:1804}: Spellbook (varsayılan P)",
	["Back in seconds; the hold's Jewel spawns a deadly mob."] = "Saniyeler içinde yeniden çıkarlar; ambardaki Jewel ölümcül bir yaratık çağırır.",
	-- {area:392} Ratchet
	["the pirate ship near {area:392}"] = "{area:392} yakınındaki korsan gemisi",

	-- Step 5: Pick the Practice Lockboxes until 80 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 80 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "80'e kadar Practice Lockbox kilitlerini aç · {area:68}'in kuzeyi, Redridge · {spell:1804}: Spellbook (varsayılan P)",
	["They come back within seconds."] = "Saniyeler içinde yeniden çıkarlar.",
	-- {area:68} Lake Everstill
	["north of {area:68}, Redridge"] = "{area:68}'in kuzeyi, Redridge",

	-- Step 6: Reach level 20
	["Reach level 20"] = "20. seviyeye ulaş",
	["Needs level 20: the skill stops at 5 times it."] = "20. seviye gerekir: beceri, seviyenin 5 katında durur.",

	-- Step 7: Pick the Buccaneer's Strongboxes until 100 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 100 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "100'e kadar Buccaneer's Strongbox kilitlerini aç · {area:392} yakınındaki korsan gemisi · {spell:1804}: Spellbook (varsayılan P)",

	-- Step 8: Pick the Practice Lockboxes until 100 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 100 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "100'e kadar Practice Lockbox kilitlerini aç · {area:68}'in kuzeyi, Redridge · {spell:1804}: Spellbook (varsayılan P)",

	-- Step 9: Reach level 30
	["Reach level 30"] = "30. seviyeye ulaş",
	["Needs level 30: the skill stops at 5 times it."] = "30. seviye gerekir: beceri, seviyenin 5 katında durur.",

	-- Step 10: Pick the Waterlogged Footlockers until 150 · Zoram Strand shore, Ashenvale · Pick Lock: Spellbook (P by default)
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale · {spell:1804} Pick Lock
	-- plural, as words: Waterlogged Footlockers = {object:179487} Waterlogged Footlocker
	["Pick the Waterlogged Footlockers until 150 · {area:414} shore, {zone:1440} · {spell:1804}: Spellbook (P by default)"] = "150'ye kadar Waterlogged Footlocker kilitlerini aç · {area:414} kıyısı, {zone:1440} · {spell:1804}: Spellbook (varsayılan P)",
	["From 110 the ones in the water work too."] = "110'dan itibaren sudakiler de olur.",
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale
	["{area:414} shore, {zone:1440}"] = "{area:414} kıyısı, {zone:1440}",

	-- Step 11: Reach level 45
	["Reach level 45"] = "45. seviyeye ulaş",
	["Needs level 45: the skill stops at 5 times it."] = "45. seviye gerekir: beceri, seviyenin 5 katında durur.",

	-- Step 12: Pick the Battered Footlockers until 225 · Angor Fortress, Badlands · Pick Lock: Spellbook (P by default)
	-- {area:338} Angor Fortress · {zone:1418} Badlands · {spell:1804} Pick Lock
	-- plural, as words: Battered Footlockers = {object:179486} Battered Footlocker
	["Pick the Battered Footlockers until 225 · {area:338}, {zone:1418} · {spell:1804}: Spellbook (P by default)"] = "225'e kadar Battered Footlocker kilitlerini aç · {area:338}, {zone:1418} · {spell:1804}: Spellbook (varsayılan P)",
	["From 175 Dented ones count too, a point each to 215."] = "175'ten itibaren Dented olanlar da sayılır, 215'e kadar her biri bir puan.",

	-- Step 13: Reach level 60
	["Reach level 60"] = "60. seviyeye ulaş",
	["Needs level 60: the skill stops at 5 times it."] = "60. seviye gerekir: beceri, seviyenin 5 katında durur.",

	-- Step 14: Pick the Dented Footlockers until 300 · The Slag Pit, Searing Gorge or Lost Rigger Cove, Tanaris · Pick Lock: Spellbook (P by default)
	-- {area:1443} The Slag Pit · {zone:1427} Searing Gorge · {area:1336} Lost Rigger Cove · {zone:1446} Tanaris · {spell:1804} Pick Lock
	-- plural, as words: Dented Footlockers = {object:179492} Dented Footlocker
	["Pick the Dented Footlockers until 300 · {area:1443}, {zone:1427} or {area:1336}, {zone:1446} · {spell:1804}: Spellbook (P by default)"] = "300'e kadar Dented Footlocker kilitlerini aç · {area:1443}, {zone:1427} veya {area:1336}, {zone:1446} · {spell:1804}: Spellbook (varsayılan P)",
	["Points to 300; past 290 they come less often."] = "300'e kadar puan verir; 290'dan sonra daha seyrek çıkar.",
}
