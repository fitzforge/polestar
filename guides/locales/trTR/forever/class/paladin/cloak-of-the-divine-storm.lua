-- Turkish (trTR): the guide forever/class/paladin/cloak-of-the-divine-storm (forever/class/paladin/cloak-of-the-divine-storm.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:444} Tower of Althalaxx
	["Starts now at 22 at the {area:444}; its mobs are 28-30, so go nearer 30 or with a friend. Alliance only for now."] = "Artık 22. seviyede {area:444} kulesinde başlıyor; yaratıkları 28-30. seviye, bu yüzden 30'a yakınken ya da bir arkadaşınla git. Şimdilik yalnızca Alliance.",

	-- Step 1: The Strange Orb
	-- {object:409289} Strange Orb
	["The {object:409289}"] = "{object:409289}",
	-- {object:409289} Strange Orb · {area:444} Tower of Althalaxx · {zone:1439} Darkshore · {spell:686} Shadow Bolt · {item:209748} Althalaxx Orb · {object:409311} Spear of Mannoroth
	-- plural, as words: Dark Strand Fanatics = {npc:2336} Dark Strand Fanatic · Dark Strand Voidcallers = {npc:2337} Dark Strand Voidcaller
	["The {object:409289} is at the top of the {area:444} in northern {zone:1439}. The Dark Strand Fanatics around it are easy (level 16-17), but four Dark Strand Voidcallers (level 28-29) stand in the tower on the way to the orb: each calls a voidwalker and casts {spell:686} from range. At 22-25 a friend or two helps, and a wall to step behind makes them come to you. The {object:409289}'s {item:209748} starts the quest, and three later quests need it, up to the {object:409311}."] = "{object:409289}, kuzey {zone:1439} bölgesindeki {area:444}'ın tepesinde. Çevresindeki Dark Strand Fanatic'ler kolaydır (16-17. seviye), ama küreye giden yolda, kulenin içinde dört Dark Strand Voidcaller (28-29. seviye) durur: her biri bir voidwalker çağırır ve uzaktan {spell:686} atar. 22-25. seviyelerde bir iki arkadaş epey işe yarar; arkasına geçebileceğin bir duvar da onları sana gelmeye mecbur bırakır. {object:409289}'dan alınan {item:209748} görevi başlatır ve {object:409311}'a kadar sonraki üç görev de ona ihtiyaç duyar.",
	-- {object:409289} Strange Orb · {area:444} Tower of Althalaxx · {item:209748} Althalaxx Orb
	["{object:409289} atop the {area:444}: right-click the {item:209748} it gives"] = "{area:444} kulesinin tepesindeki {object:409289}: verdiği {item:209748} eşyasına sağ tıkla",

	-- Step 2: Delgren the Purifier
	-- {npc:3663} Delgren the Purifier · {area:413} Maestra's Post · {zone:1440} Ashenvale · {zone:1439} Darkshore · {zone:1453} Stormwind
	["{npc:3663} stands at {area:413} in western {zone:1440}, south of the {zone:1439} road. He sends you to {zone:1453} with the orb."] = "{npc:3663}, batı {zone:1440} bölgesinde, {zone:1439} yolunun güneyindeki {area:413} karakolunda durur. Seni küreyle {zone:1453} şehrine gönderir.",

	-- Step 3: Katherine the Pure
	-- {npc:5492} Katherine the Pure
	["{npc:5492} stands in the Cathedral of Light; she sends you to a warlock for a second opinion."] = "{npc:5492} Cathedral of Light'ta durur; seni ikinci bir görüş için bir Warlock'a gönderir.",

	-- Step 4: Ursula Deline
	-- {npc:5495} Ursula Deline · {object:2101} Mage Quarter · {object:2164} Slaughtered Lamb · {item:209778} Summoner's Salt
	["{npc:5495}, the warlock trainer, is in the {object:2101}'s warlock sanctum, down in the {object:2164}'s cellar. She wants 14 {item:209778} to read the orb."] = "Warlock eğitmeni {npc:5495}, {object:2101} semtindeki Warlock sığınağında, {object:2164} meyhanesinin mahzenindedir. Küreyi okumak için 14 {item:209778} ister.",

	-- Step 5: Summoner's Salt
	-- {item:209778} Summoner's Salt · {area:69} Lakeshire · {npc:334} Gath'Ilzogg
	-- plural, as words: Blackrock Summoners = {npc:4463} Blackrock Summoner · Blackrock Shadowcasters = {npc:436} Blackrock Shadowcaster
	["The Blackrock Summoners, Champions and Trackers (level 22-25, not elite) camp in the north-west of Redridge and drop the {item:209778}; you need 14. Two elite Blackrock Shadowcasters (22-23) stand at the cave mouth at the camp's east end: pull around them. The Blackrock camps east of {area:69} drop the salt too, but their Shadowcasters, Sentries and Hunters are elite (level 21-24), and so is {npc:334} (26): stay in the north-west."] = "Blackrock Summoner, Champion ve Tracker'lar (22-25. seviye, elit değil) Redridge'in kuzeybatısında kamp kurmuş ve {item:209778} düşürür; 14 tane gerekiyor. İki elit Blackrock Shadowcaster (22-23) kampın doğu ucundaki mağara ağzında durur: onlardan uzak durarak çek. {area:69} kasabasının doğusundaki Blackrock kampları da tuz düşürür, ama oradaki Shadowcaster, Sentry ve Hunter'lar elittir (21-24. seviye), {npc:334} (26) da öyle: kuzeybatıda kal.",

	-- Step 6: Back to Ursula Deline
	-- {npc:5495} Ursula Deline
	["Back to {npc:5495}"] = "{npc:5495} yanına dön",

	-- Step 7: Motes of Mannoroth
	["Motes of Mannoroth"] = "Motes of Mannoroth",
	-- {area:435} Demon Fall Canyon · {zone:1440} Ashenvale · {area:431} Splintertree Post · {spell:686} Shadow Bolt · {spell:348} Immolate
	-- plural, as words: Mannoroc Lashers = {npc:11697} Mannoroc Lasher · Searing Infernals = {npc:6073} Searing Infernal · Legion Hounds = {npc:6071} Legion Hound
	["{area:435} is in south-east {zone:1440}, east of {area:431} (a Horde camp: go round it). The Mannoroc Lashers, Searing Infernals, Felguards and Legion Hounds (level 29-30, not elite) drop the Motes of Mannoroth; you need 12. Below about 27 they are hard alone: come with a second player or later. Felguards knock you down, Lashers cast {spell:686} and {spell:348}, Infernals keep a fire shield up. They respawn in five minutes."] = "{area:435} kanyonu güneydoğu {zone:1440} bölgesinde, {area:431} karakolunun doğusunda (bir Horde kampı: etrafından dolaş). Mannoroc Lasher, Searing Infernal, Felguard ve Legion Hound'lar (29-30. seviye, elit değil) Motes of Mannoroth düşürür; 12 tane gerekiyor. Yaklaşık 27. seviyenin altında tek başına zordurlar: ikinci bir oyuncuyla ya da daha sonra gel. Felguard'lar seni yere serer, Lasher'lar {spell:686} ve {spell:348} kullanır, Infernal'lar bir ateş kalkanı tutar. Beş dakikada yeniden doğarlar.",

	-- Step 8: The Spear of Mannoroth
	-- {object:409311} Spear of Mannoroth
	["The {object:409311}"] = "{object:409311}",
	-- {object:409311} Spear of Mannoroth · {area:435} Demon Fall Canyon · {item:209748} Althalaxx Orb · {object:409315} Shattered Orb
	["The {object:409311} stands at the east end of {area:435}. Hand in the motes at the spear with the {item:209748} in your bags: the orb shatters, and the {object:409315} beside it starts the last quest."] = "{object:409311}, {area:435} kanyonunun doğu ucunda durur. Çantanda {item:209748} varken parçacıkları mızrakta teslim et: küre parçalanır ve yanındaki {object:409315} son görevi başlatır.",
	-- {object:409315} Shattered Orb
	["from the {object:409315}"] = "{object:409315} nesnesinden",

	-- Step 9: Return to Delgren
	-- {npc:3663} Delgren the Purifier · {area:413} Maestra's Post · {zone:1440} Ashenvale
	["Back to {npc:3663} at {area:413} in western {zone:1440}, across the whole zone."] = "Tüm bölgeyi geçerek batı {zone:1440} bölgesindeki {area:413} karakolunda {npc:3663} yanına dön.",
}
