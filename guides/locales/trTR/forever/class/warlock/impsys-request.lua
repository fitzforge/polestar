-- Turkish (trTR): the guide forever/class/warlock/impsys-request (forever/class/warlock/impsys-request.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:14470} Impsy
	["A staff, off-hand or robe for your 50s; {npc:14470}'s own errand, not a step of the Dreadsteed chain."] = "50'li seviyeler için bir asa, off-hand ya da cüppe; {npc:14470}'nin kendi ayak işi, Dreadsteed zincirinin bir adımı değil.",

	-- Step 1: An Imp's Request (Stormwind)
	-- {npc:461} Demisette Cloyce · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter · {npc:14470} Impsy · {zone:1448} Felwood · {item:14256} Felcloth
	["At 50 {npc:461} in the {object:2164}, in the {object:2101}, sends you to {npc:14470} in {zone:1448} with a piece of {item:14256}."] = "50. seviyede {object:2101} semtindeki {object:2164} meyhanesinde bulunan {npc:461}, seni bir parça {item:14256} ile {zone:1448} bölgesindeki {npc:14470}'ye gönderir.",

	-- Step 2: An Imp's Request (Ironforge)
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {npc:14470} Impsy · {zone:1448} Felwood · {item:14256} Felcloth
	["At 50 {npc:5172} in {zone:1455} sends you to {npc:14470} in {zone:1448} with a piece of {item:14256}."] = "50. seviyede {zone:1455}'daki {npc:5172}, seni bir parça {item:14256} ile {zone:1448} bölgesindeki {npc:14470}'ye gönderir.",

	-- Step 3: An Imp's Request (Orgrimmar)
	-- {npc:3326} Zevrost · {object:172960} Cleft of Shadow · {npc:14470} Impsy · {zone:1448} Felwood · {item:14256} Felcloth
	["At 50 {npc:3326} in the {object:172960} sends you to {npc:14470} in {zone:1448} with a piece of {item:14256}."] = "50. seviyede {object:172960} içindeki {npc:3326}, seni bir parça {item:14256} ile {zone:1448} bölgesindeki {npc:14470}'ye gönderir.",

	-- Step 4: An Imp's Request (Undercity)
	-- {npc:4563} Kaal Soulreaper · {object:36082} Magic Quarter · {npc:14470} Impsy · {zone:1448} Felwood · {item:14256} Felcloth
	["At 50 {npc:4563} in the {object:36082} sends you to {npc:14470} in {zone:1448} with a piece of {item:14256}."] = "50. seviyede {object:36082} semtindeki {npc:4563}, seni bir parça {item:14256} ile {zone:1448} bölgesindeki {npc:14470}'ye gönderir.",

	-- Step 5: Felcloth
	-- {item:14256} Felcloth · {zone:1448} Felwood · {quest:8419} An Imp's Request · {npc:14470} Impsy · {quest:8420} Hot and Itchy
	["One {item:14256}: the Jadefire satyrs of {zone:1448} drop it about one kill in fourteen, and so do the Legashi satyrs and the Felguard Sentries you hunt for Niby's essences. Quicker: buy one at the Auction House. You need it for the trainer's {quest:8419} or for {npc:14470}'s own {quest:8420}, the same errand: whichever you hold."] = "Bir {item:14256}: {zone:1448} bölgesindeki Jadefire satirleri yaklaşık her on dört öldürmede bir düşürür; Legashi satirleri ve Niby'nin özleri için avladığın Felguard Sentries de öyle. Daha hızlısı: Auction House'tan bir tane satın al. Eğitmenin verdiği {quest:8419} görevi ya da {npc:14470}'nin kendi {quest:8420} görevi için gerekir; ikisi aynı ayak işi: hangisi sendeyse.",

	-- Step 6: Impsy
	-- {npc:14470} Impsy · {npc:14469} Niby the Almighty · {area:1997} Bloodvenom Post · {area:1765} Bloodvenom Falls · {quest:8419} An Imp's Request · {item:20613} Rotting Wood · {item:20614} Bloodvenom Essence
	["{npc:14470} waits beside {npc:14469} on a rise just north-east of {area:1997}: coming north over the {area:1765} bridge, they stand off the road to the east, past a few oozes. Hand him the trainer's {quest:8419} with the cloth. Next he wants ten {item:20613} and four {item:20614}."] = "{npc:14470}, {area:1997}'un hemen kuzeydoğusundaki bir tümsekte {npc:14469}'nin yanında bekler: {area:1765} köprüsünden kuzeye gelirken, birkaç ooze'u geçince yolun doğusunda dururlar. Eğitmenin {quest:8419} görevini kumaşla birlikte ona teslim et. Sonra on {item:20613} ve dört {item:20614} ister.",

	-- Step 7: Impsy: Hot and Itchy
	-- {npc:14470} Impsy · {npc:14469} Niby the Almighty · {area:1997} Bloodvenom Post · {area:1765} Bloodvenom Falls · {quest:8420} Hot and Itchy · {item:20613} Rotting Wood · {item:20614} Bloodvenom Essence
	["{npc:14470} waits beside {npc:14469} on a rise just north-east of {area:1997}: coming north over the {area:1765} bridge, they stand off the road to the east, past a few oozes. Take his own {quest:8420} and hand him the cloth at once. Next he wants ten {item:20613} and four {item:20614}."] = "{npc:14470}, {area:1997}'un hemen kuzeydoğusundaki bir tümsekte {npc:14469}'nin yanında bekler: {area:1765} köprüsünden kuzeye gelirken, birkaç ooze'u geçince yolun doğusunda dururlar. Onun kendi {quest:8420} görevini al ve kumaşı hemen ona ver. Sonra on {item:20613} ve dört {item:20614} ister.",

	-- Step 8: Rotting Wood and Bloodvenom
	-- {item:20613} Rotting Wood
	["{item:20613} and Bloodvenom"] = "{item:20613} ve Bloodvenom",
	-- {area:1767} Irontree Woods · {zone:1448} Felwood · {area:1998} Talonbranch Glade · {item:20613} Rotting Wood · {npc:7149} Withered Protector · {npc:14470} Impsy
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["The Irontree treants (level 52) of {area:1767}, in northern {zone:1448} west of {area:1998}, drop {item:20613} one time in four; the big {npc:7149} (55) often drops three at once but hits hard and dazes. The Tainted Oozes (51) around {npc:14470} and along the Bloodvenom drop the essence one time in five."] = "{zone:1448} bölgesinin kuzeyinde, {area:1998} açıklığının batısındaki {area:1767} ormanında bulunan Irontree treant'ları (52. seviye) dörtte bir ihtimalle {item:20613} düşürür; iri {npc:7149} (55) sık sık bir seferde üç tane düşürür ama sert vurur ve sersemletir. {npc:14470} çevresinde ve Bloodvenom boyunca bulunan Tainted Oozes (51) beşte bir ihtimalle özü düşürür.",

	-- Step 9: Impsy again
	-- {npc:14470} Impsy
	["{npc:14470} again"] = "Yine {npc:14470}",
	-- {npc:14470} Impsy · {item:20609} Voodoo Feathers · {area:1417} Sunken Temple
	["{npc:14470} now wants six {item:20609} from the {area:1417}: a dungeon run."] = "{npc:14470} şimdi {area:1417} zindanından altı {item:20609} istiyor: bir zindan turu.",

	-- Step 10: The Sunken Temple
	-- {area:1417} Sunken Temple
	["The {area:1417}"] = "{area:1417}",
	-- {area:1417} Sunken Temple · {area:1477} Temple of Atal'Hakkar · {area:74} Pool of Tears · {npc:5716} Zul'Lor
	["The {area:1417} ({area:1477}, level 50-56, a group of five) stands in the middle of the {area:74}: swim down into the temple and take the stairs to the entrance. The six troll guardians (level 51-52, elite) stand on the balconies around the central pit, each with adds; each drops his feather every time: Gasher and {npc:5716} the Amber, Hukku and Mijan the Blue, Zolo and Loro the Green. Not soloable at 52."] = "{area:1417} ({area:1477}, 50-56. seviye, beş kişilik grup) {area:74} gölünün ortasında durur: tapınağa doğru aşağı yüz ve merdivenlerden girişe git. Altı troll muhafız (51-52. seviye, elit) ortadaki çukurun çevresindeki balkonlarda, her biri yanındaki ek yaratıklarla birlikte durur; her biri her seferinde kendi tüyünü düşürür: Amber için Gasher ve {npc:5716}, Blue için Hukku ve Mijan, Green için Zolo ve Loro. 52. seviyede tek başına yapılamaz.",
	-- {npc:5716} Zul'Lor
	-- plural, as words: Amber Voodoo Feathers = {item:20606} Amber Voodoo Feather
	["Amber Voodoo Feathers: Gasher, {npc:5716}"] = "Amber Voodoo Feathers: Gasher, {npc:5716}",
	-- plural, as words: Blue Voodoo Feathers = {item:20607} Blue Voodoo Feather
	["Blue Voodoo Feathers: Hukku, Mijan"] = "Blue Voodoo Feathers: Hukku, Mijan",
	-- plural, as words: Green Voodoo Feathers = {item:20608} Green Voodoo Feather
	["Green Voodoo Feathers: Zolo, Loro"] = "Green Voodoo Feathers: Zolo, Loro",

	-- Step 11: Trolls of a Feather
	-- {item:20536} Soul Harvester · {item:20534} Abyss Shard · {item:20530} Robes of Servitude
	["Choose the {item:20536} (staff), the {item:20534} (off-hand) or the {item:20530}."] = "{item:20536} (asa), {item:20534} (off-hand) ya da {item:20530} arasından seç.",
}
