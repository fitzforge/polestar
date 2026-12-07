-- Turkish (trTR): the guide forever/class/mage/atiesh (forever/class/mage/atiesh.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:2279} Stratholme
	["The legendary staff of the Guardian: forty splinters from Naxxramas, two raid bosses and a demon in {area:2279}."] = "Guardian'ın efsanevi (Legendary) asası: Naxxramas'tan kırk kıymık, iki raid boss'u ve {area:2279} zindanında bir iblis.",

	-- Step 1: Splinters of Atiesh
	["Splinters of Atiesh"] = "Splinters of Atiesh",
	-- {area:2277} Plaguewood · {zone:1423} Eastern Plaguelands · {npc:15990} Kel'Thuzad
	["Forty Splinters of Atiesh drop in Naxxramas, the 40-player raid in the necropolis over the {area:2277} in {zone:1423}: each of its twelve bosses before Sapphiron and {npc:15990}, and the Four Horsemen's chest, drops one about a third of the time, and the raid shares them out. It takes many weeks of clears. Keep every splinter in one stack."] = "Kırk Splinter of Atiesh, {zone:1423} bölgesinde {area:2277} ormanının üzerindeki nekropolde bulunan 40 kişilik raid Naxxramas'ta düşer: Sapphiron ve {npc:15990} öncesindeki on iki boss'un her biri ve Four Horsemen'in sandığı yaklaşık üçte bir ihtimalle bir tane düşürür, raid de bunları paylaştırır. Haftalarca süren temizlemeler gerekir. Bütün kıymıkları tek yığında tut.",
	-- {spell:28324} Forming Frame of Atiesh · {quest:9250} Frame of Atiesh
	["{spell:28324}: forty splinters become the {quest:9250}"] = "{spell:28324}: kırk kıymık birleşip {quest:9250} olur",

	-- Step 2: Anachronos
	-- {quest:9250} Frame of Atiesh · {npc:15192} Anachronos · {area:2300} Caverns of Time · {zone:1446} Tanaris · {area:976} Gadgetzan
	["Right-click the {quest:9250} to start the quest, then take it to {npc:15192}, the bronze dragon in elf form who stands outside the {area:2300} in eastern {zone:1446}. Fly to {area:976} and ride east."] = "Görevi başlatmak için {quest:9250} eşyasına sağ tıkla, sonra onu {zone:1446} bölgesinin doğusunda {area:2300} mağaralarının dışında duran, elf kılığındaki bronz ejderha {npc:15192}'a götür. {area:976}'a uç ve doğuya git.",

	-- Step 3: The Staff Head and the Base
	["The Staff Head and the Base"] = "Asa başı ve kaide",
	-- {item:22733} Staff Head of Atiesh · {npc:15990} Kel'Thuzad · {item:22734} Base of Atiesh · {npc:15727} C'Thun · {area:16076} Temple of Ahn'Qiraj · {area:3478} Gates of Ahn'Qiraj · {zone:1451} Silithus
	["Two more raid bosses, a full 40-player raid each, both pieces always drop: the {item:22733} from {npc:15990} on his throne at the top of Naxxramas, the {item:22734} from {npc:15727} at the bottom of the {area:16076}, behind the {area:3478} in southern {zone:1451}. Each boss comes back once a week."] = "İki raid boss'u daha, her biri tam 40 kişilik bir raid; iki parça da her zaman düşer: {item:22733}, Naxxramas'ın en tepesinde tahtında oturan {npc:15990}'dan; {item:22734}, {zone:1451} bölgesinin güneyinde, {area:3478} kapılarının ardındaki {area:16076} tapınağının en dibinde bulunan {npc:15727}'dan. Her boss haftada bir geri gelir.",
	-- {item:22733} Staff Head of Atiesh · {npc:15990} Kel'Thuzad
	["{item:22733}: {npc:15990}, Naxxramas"] = "{item:22733}: {npc:15990}, Naxxramas",
	-- {item:22734} Base of Atiesh · {npc:15727} C'Thun · {area:16076} Temple of Ahn'Qiraj · {object:176146} Gate of Ahn'Qiraj
	["{item:22734}: {npc:15727}, {area:16076}, past the {object:176146}"] = "{item:22734}: {npc:15727}, {area:16076}, {object:176146} ötesinde",

	-- Step 4: Back to Anachronos
	-- {npc:15192} Anachronos
	["Back to {npc:15192}"] = "{npc:15192}'a dön",
	-- {npc:16387} Atiesh
	["your class's {npc:16387} quest; he hands you the befouled staff"] = "sınıfına özel {npc:16387} görevi; sana kirlenmiş asayı verir",

	-- Step 5: Atiesh, Hand of Sargeras
	-- {npc:16387} Atiesh
	["{npc:16387}, Hand of Sargeras"] = "{npc:16387}, Hand of Sargeras",
	-- {area:2279} Stratholme · {zone:1423} Eastern Plaguelands · {object:175433} Festival Lane · {object:181206} Consecrated Earth · {npc:16387} Atiesh · {spell:17466} Unholy Aura · {spell:28342} Breath of Sargeras
	["Take the befouled staff to {area:2279}, the dungeon at the north end of {zone:1423}, through the main gate. On {object:175433} find the patch of {object:181206} with a small white flame on it, stand on it and use the staff: {npc:16387}, Hand of Sargeras (level 63 boss) steps out. Bring a strong group: his {spell:17466} hurts everyone and cannot be dispelled (shadow resistance helps), his {spell:28342} curse must be removed at once, and a warrior's Disarm makes him drop his sword, which a melee player can pick up and use against him. He stays up to two and a half hours, so you can regroup."] = "Kirlenmiş asayı {zone:1423} bölgesinin kuzey ucundaki {area:2279} zindanına götür, ana kapıdan gir. {object:175433} sokağında, üzerinde küçük beyaz bir alev olan {object:181206} parçasını bul, üstüne çık ve asayı kullan: {npc:16387}, Hand of Sargeras (63. seviye boss) ortaya çıkar. Güçlü bir grup getir: {spell:17466} herkese hasar verir ve dispel edilemez (Shadow direnci işe yarar), {spell:28342} laneti hemen kaldırılmalı, bir Warrior'ın Disarm'ı da kılıcını düşürmesini sağlar; kılıcı bir yakın dövüş oyuncusu alıp ona karşı kullanabilir. İki buçuk saate kadar ortada kalır, yani yeniden toplanabilirsin.",
	-- {object:181206} Consecrated Earth · {area:2279} Stratholme
	["the befouled staff, on the {object:181206} inside {area:2279}"] = "kirlenmiş asa, {area:2279} içindeki {object:181206} üzerinde",

	-- Step 6: The Greatstaff
	["The Greatstaff"] = "Büyük asa (Greatstaff)",
	-- {npc:15192} Anachronos · {area:2300} Caverns of Time
	["Back to {npc:15192} at the {area:2300}."] = "{area:2300} mağaralarındaki {npc:15192}'a dön.",
}
