-- Turkish (trTR): the guide forever/horde/50-60/04-azshara (forever/horde/50-60/04-azshara.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:392} Ratchet · {zone:1454} Orgrimmar · {zone:1458} Undercity
	["{area:392}, {zone:1454} and the {zone:1458}, then into the Plaguelands."] = "{area:392}, {zone:1454} ve {zone:1458}, ardından Plaguelands'e.",

	-- Step 1: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",

	-- Step 2: Jes'rimon
	-- {zone:1454} Orgrimmar · {zone:1448} Felwood · {zone:1456} Thunder Bluff
	["Hearth back to {zone:1454} (bound on the {zone:1448} guide), or fly from {zone:1456} if your Hearthstone is cooling down."] = "",
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659}, upstairs in {object:172959}"] = "{npc:8659}, {object:172959} içinde, üst katta",

	-- Step 3: Orgrimmar
	-- {npc:15188} Cenarion Emissary Blackhoof · {object:172982} Valley of Strength · {zone:1451} Silithus
	["{npc:15188}, {object:172982}: keep it for {zone:1451}"] = "{npc:15188}, {object:172982}: {zone:1451} için elinde tut",

	-- Step 4: Zilzibin Drumlore
	-- {npc:7010} Zilzibin Drumlore
	["{npc:7010} works in the Drag."] = "{npc:7010} Drag'de çalışıyor.",

	-- Step 5: Zilzibin Drumlore
	-- {quest:4494} March of the Silithid · {npc:7010} Zilzibin Drumlore · {area:976} Gadgetzan · {zone:1451} Silithus · {zone:2482} Mount Hyjal
	["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1451} guide's first stop, after {zone:2482}."] = "Sadece {quest:4494} henüz yapılmadıysa: {npc:7010} Drag'de çalışıyor. Pestlezugg onu {zone:2482}'dan sonra, {zone:1451} rehberinin ilk durağında {area:976} kasabasında teslim alır.",

	-- Step 6: Vehena
	-- {object:172961} Valley of Spirits
	["In the {object:172961}. Each donation takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "{object:172961}'te. Her bağış çantandan altmış Wool, Silk ya da Mageweave alır: üzerinde olanları teslim et, gerisini atla.",

	-- Step 7: Rashona Straglash
	-- {object:172958} Valley of Honor
	["In the {object:172958}."] = "{object:172958}'da.",
	-- {item:14047} Runecloth
	["Both {item:14047} donations are handed in later in the route: save sixty {item:14047} for each if you want them."] = "İki {item:14047} bağışı da rotanın ilerisinde teslim edilir: istiyorsan her biri için altmış {item:14047} sakla.",

	-- Step 8: Paladin trainer
	["Paladin trainer"] = "Paladin eğitmeni",
	-- {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {zone:1454} Orgrimmar
	["{npc:246344} in {zone:1456}; {zone:1454} has no paladin trainer"] = "{zone:1456}'ta {npc:246344}; {zone:1454}'da Paladin eğitmeni yok",

	-- Step 9: Orgrimmar
	-- {zone:1454} Orgrimmar
	["Fly to {zone:1454} and train."] = "{zone:1454}'a uç ve eğitim al.",

	-- Step 10: Into Durotar
	-- {zone:1411} Durotar
	["Into {zone:1411}"] = "{zone:1411} bölgesine",

	-- Step 11: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "{zone:1458}'ye zeplin",

	-- Step 12: Chemist Cuely
	-- {npc:8390} Chemist Cuely
	["{npc:8390} works in the Apothecarium."] = "{npc:8390} Apothecarium'da çalışıyor.",

	-- Step 13: Chemist Cuely
	-- {npc:8390} Chemist Cuely · {npc:8393} Thersa Windsong
	["{npc:8390} and {npc:8393} work in the Apothecarium."] = "{npc:8390} ve {npc:8393} Apothecarium'da çalışıyor.",
	-- {npc:8393} Thersa Windsong
	["{npc:8393}, beside him"] = "Onun yanında {npc:8393}",

	-- Step 14: Andron Gant
	-- {npc:6522} Andron Gant · {object:36126} Royal Quarter
	["{npc:6522} stands just outside the Apothecarium, on the way to the {object:36126}."] = "{npc:6522}, {object:36126}'a giden yolda, Apothecarium'un hemen dışında duruyor.",

	-- Step 15: The Undercity
	-- {object:36126} Royal Quarter
	["Lady Sylvanas holds the {object:36126}."] = "Lady Sylvanas {object:36126}'da.",

	-- Step 16: Royal Quarter
	-- {npc:10781} Royal Overseer Bauhaus · {object:36078} Trade Quarter
	["{npc:10781} keeps the census in the {object:36078}, beside the guild and tabard registrars near the bank."] = "Nüfus sayımıyla {object:36078}'da, bankanın yakınındaki lonca ve tabard kayıt görevlilerinin yanında duran {npc:10781} ilgilenir.",

	-- Step 18: Jeremiah Payson
	-- {npc:8403} Jeremiah Payson
	["{npc:8403}, nearby"] = "Yakında {npc:8403}",

	-- Step 19: Jeremiah Payson
	-- {quest:5050} Good Luck Charm · {npc:10778} Janice Felstone · {zone:1422} Western Plaguelands
	["{quest:5050} goes back to {npc:10778} in the {zone:1422}: keep it."] = "{quest:5050}, {zone:1422} bölgesindeki {npc:10778}'a geri gider: elinde tut.",

	-- Step 20: Royal Quarter
	-- {quest:79095} The Apothecary's Metaphysical Primer · {area:159} Brill
	-- plural, as words: Library Books = {object:386759} Library Book
	["Only with {quest:79095} from {area:159}'s alchemy shop in your bags (the Library Books guide)"] = "Sadece çantanda {area:159} kasabasındaki Alchemy dükkânından alınmış {quest:79095} varsa (Kütüphane kitapları rehberi)",

	-- Step 22: The Bulwark
	-- {zone:1458} Undercity · {area:152} The Bulwark · {zone:1422} Western Plaguelands
	["Ride east out of the {zone:1458} along the road; the {area:152} guards the way into the {zone:1422}."] = "{zone:1458}'den yol boyunca doğuya çık; {area:152}, {zone:1422} bölgesine giden yolu korur.",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: the termites are in {area:2627}, on the next guide"] = "{npc:11615}: termitler bir sonraki rehberde, {area:2627}'de",

	-- Step 24: Felstone Field
	-- {npc:10778} Janice Felstone · {area:152} The Bulwark · {npc:11075} Cauldron Lord Bilemaw
	["{npc:10778}'s farm is the first one east of the {area:152}. {npc:11075} guards the cauldron in the field. Careful: one or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron."] = "{npc:10778}'un çiftliği {area:152}'ın doğusundaki ilk çiftlik. Tarladaki kazanı {npc:11075} korur. Dikkat: genelde bir iki undead onunla birlikte dövüşür ve kazanı kullandıktan sonra başka Cauldron Lord'lar da saldırabilir.",

	-- Step 25: Janice Felstone
	["Upstairs"] = "Üst kat",

	-- Step 27: Good Luck Other-Half-Charm
	-- {item:12722} Good Luck Other-Half-Charm · {npc:10778} Janice Felstone
	-- plural, as words: Jabbering Ghouls = {npc:10801} Jabbering Ghoul
	["Jabbering Ghouls on Felstone Farm carry the {item:12722}. {npc:10778} is upstairs."] = "Felstone Farm'daki Jabbering Ghoul'lar {item:12722} taşır. {npc:10778} üst katta.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Cleansed Water goes to the {area:2479} in {zone:1448}: keep it for later."] = "Cleansed Water, {zone:1448} bölgesindeki {area:2479}'ye gider: sonrası için elinde tut.",
	-- ["Fly to {area:392}"] = "{area:392}'e uç",
	-- ["Inside"] = "İçeride",
	-- ["Liv's workshop is at the north end of {area:392}'s docks; {object:149036} stands inside it."] = "Liv'in atölyesi {area:392} rıhtımının kuzey ucunda; {object:149036} içeride duruyor.",
	-- ["{area:392} flight master"] = "{area:392} uçuş ustası",
	-- ["{npc:5901} camps on the shore just south of {area:392}, at the water's edge."] = "{npc:5901}, {area:392}'in hemen güneyindeki kıyıda, su kenarında kamp kurmuş.",
}
