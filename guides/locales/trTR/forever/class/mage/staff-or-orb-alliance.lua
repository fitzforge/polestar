-- Turkish (trTR): the guide forever/class/mage/staff-or-orb-alliance (forever/class/mage/staff-or-orb-alliance.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:9514} Arcane Staff
	["Ley or {item:9514} or Orb (Alliance)"] = "Ley, {item:9514} ya da Orb (Alliance)",
	["A staff or an off-hand orb at 10 from your home town's mage trainer; Skyborne add a wand."] = "10. seviyede memleketindeki Mage eğitmeninden bir asa ya da yan el (off-hand) küresi; Skyborne'lar buna bir değnek (wand) ekler.",

	-- Step 1: Anathamaas Aetherwind (Valanaar)
	-- {npc:252373} Anathamaas Aetherwind · {area:16638} Valanaar · {npc:256507} Belann Windwood
	["At 10 {npc:252373}, the {area:16638} mage trainer, sends you to {npc:256507}, the staff merchant a few steps away in the same town."] = "10. seviyede {area:16638} kasabasının Mage eğitmeni {npc:252373} seni aynı kasabada birkaç adım ötedeki asa satıcısı {npc:256507} yanına gönderir.",

	-- Step 2: The Windstone Formations
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The Windstone Formations"] = "Windstone Formations",
	-- {area:16636} Falaath Village
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The bough lies on the ground among the Windstone Formations, the wind shrine on the rise west of Fillion's camp, south of {area:16636}. It does not sparkle, so look at the ground by the stones; there are two spots for it."] = "Dal, {area:16636} köyünün güneyinde, Fillion'un kampının batısındaki yükseltide bulunan rüzgâr tapınağı Windstone Formations'ın taşları arasında yerde yatıyor. Parıldamaz, bu yüzden taşların yanındaki zemine bak; iki olası yeri var.",

	-- Step 3: Back to Belann Windwood
	-- {npc:256507} Belann Windwood
	["Back to {npc:256507}"] = "{npc:256507} yanına dön",
	-- {quest:1861} Mirror Lake · {npc:5497} Jennea Cannon · {zone:1453} Stormwind
	["{quest:1861} (the next steps) waits for you with {npc:5497} in {zone:1453}, at about 15."] = "{quest:1861} (sonraki adımlar) seni yaklaşık 15. seviyede {zone:1453} şehrinde {npc:5497} yanında bekliyor.",

	-- Step 4: Zaldimar Wefhellt (Goldshire)
	-- {npc:328} Zaldimar Wefhellt · {area:87} Goldshire · {npc:5497} Jennea Cannon · {zone:1453} Stormwind · {quest:1879} Speak with Bink · {area:131} Kharanos · {quest:1861} Mirror Lake · {npc:5144} Bink
	["At 10 {npc:328}, the {area:87} mage trainer, upstairs in the Lion's Pride Inn, sends you to {npc:5497} in {zone:1453}. Taking it shuts out {quest:1879}, the {area:131} trainer's errand; {quest:1861} and {npc:5144}'s Gizmonitor shut out each other, so you get one staff or orb."] = "10. seviyede {area:87} kasabasının Mage eğitmeni {npc:328}, Lion's Pride Inn'in üst katında, seni {zone:1453} şehrindeki {npc:5497} yanına gönderir. Bunu almak, {area:131} eğitmeninin ayak işi olan {quest:1879} görevini kapatır; {quest:1861} ile {npc:5144} adlı eğitmenin Gizmonitor görevi birbirini kapatır, yani tek bir asa ya da küre alırsın.",

	-- Step 5: Magis Sparkmantle (Kharanos)
	-- {npc:1228} Magis Sparkmantle · {area:131} Kharanos · {area:2102} Thunderbrew Distillery · {npc:5144} Bink · {zone:1455} Ironforge · {quest:1860} Speak with Jennea · {area:87} Goldshire · {npc:5497} Jennea Cannon · {quest:1861} Mirror Lake · {npc:328} Zaldimar Wefhellt
	["At 10 {npc:1228}, the {area:131} mage trainer in the {area:2102}, sends you to {npc:5144} in {zone:1455}. Taking it shuts out {quest:1860}, the {area:87} trainer's errand; {npc:5144}'s Gizmonitor and {npc:5497}'s {quest:1861} shut out each other, so you get one staff or orb. (A Gnome who took {npc:328}'s quest in {area:87} instead follows the {quest:1861} steps; a Human who took this one, the Gizmonitor steps.)"] = "10. seviyede {area:131} köyünün Mage eğitmeni {npc:1228}, {area:2102} içinde, seni {zone:1455} şehrindeki {npc:5144} yanına gönderir. Bunu almak, {area:87} eğitmeninin ayak işi olan {quest:1860} görevini kapatır; {npc:5144} adlı eğitmenin Gizmonitor görevi ile {npc:5497} adlı eğitmenin {quest:1861} görevi birbirini kapatır, yani tek bir asa ya da küre alırsın. (Bunun yerine {area:87} kasabasında {npc:328} adlı eğitmenin görevini alan bir Gnome {quest:1861} adımlarını izler; bu görevi alan bir Human ise Gizmonitor adımlarını.)",

	-- Step 6: Jennea Cannon
	-- {zone:1453} Stormwind · {object:2101} Mage Quarter · {npc:5497} Jennea Cannon · {item:7207} Jennea's Flask · {quest:1861} Mirror Lake
	["Follow the road north into {zone:1453} and west to the {object:2101}. {npc:5497} stands at the top of the Wizard's Sanctum, the tall violet tower: climb the spiral ramp and step into the portal near the top, which puts you beside her. She hands you {item:7207}. Skyborne mages take {quest:1861} from her when they first reach {zone:1453}, at about 15."] = "Yolu izleyerek kuzeye, {zone:1453} şehrine, oradan batıya, {object:2101} semtine git. {npc:5497} yüksek mor kule Wizard's Sanctum'un tepesinde durur: spiral rampaya tırman ve tepeye yakın portala gir, seni onun yanına çıkarır. Sana {item:7207} verir. Skyborne Mage'ler {quest:1861} görevini ondan, {zone:1453} şehrine ilk vardıklarında, yaklaşık 15. seviyede alır.",

	-- Step 7: The Mirror Lake waterfall
	-- {quest:1861} Mirror Lake
	["The {quest:1861} waterfall"] = "{quest:1861} şelalesi",
	-- {zone:1453} Stormwind · {quest:1861} Mirror Lake · {item:7207} Jennea's Flask
	["Leave {zone:1453} by the main gate and head south-west to the waterfall that feeds {quest:1861}. Wade in under the falling water to the rock behind it and use {item:7207} there (a 5 second cast); it fails anywhere else. Level 10 Defias casters stand on the rocks either side of the falls and shoot from range: pull them one at a time or fill the flask from the water."] = "{zone:1453} şehrinden ana kapıdan çık ve güneybatıya, {quest:1861} gölünü besleyen şelaleye git. Düşen suyun altından arkasındaki kayaya kadar yürü ve orada {item:7207} kullan (5 saniyelik kullanım); başka her yerde başarısız olur. 10. seviye Defias büyücüleri şelalenin iki yanındaki kayalarda durur ve uzaktan ateş eder: onları teker teker çek ya da şişeyi sudan doldur.",
	-- {item:7207} Jennea's Flask
	["{item:7207}, under the falls"] = "{item:7207}, şelalenin altında",

	-- Step 8: Back to Jennea Cannon
	-- {npc:5497} Jennea Cannon
	["Back to {npc:5497}"] = "{npc:5497} yanına dön",
	["Back up the Wizard's Sanctum and through the portal. The orb is an off-hand for a one-hand weapon; the staff is a two-hander."] = "Wizard's Sanctum'a geri tırman ve portaldan geç. Küre, tek elli bir silahla kullanılan bir yan el (off-hand) eşyasıdır; asa ise iki ellidir.",
	-- {npc:5497} Jennea Cannon · {item:7508} Ley Orb · {item:9513} Ley Staff
	["{npc:5497}: {item:7508} or {item:9513}"] = "{npc:5497}: {item:7508} ya da {item:9513}",

	-- Step 9: Bink
	-- {npc:5144} Bink · {object:32362} Mystic Ward · {zone:1455} Ironforge · {object:32386} Hall of Mysteries
	["{npc:5144} teaches mages in the {object:32362}, at the back of {zone:1455} past the {object:32386}."] = "{npc:5144}, {zone:1455} şehrinin arka tarafında, {object:32386} salonunu geçince {object:32362} bölümünde Mage'leri eğitir.",

	-- Step 10: Bink's Toolbox
	-- {area:133} Gnomeregan
	-- plural, as words: Leper Gnomes = {npc:1211} Leper Gnome
	["Head west along the road to {area:133}. Just north of its entrance stand two huts; the toolbox is in the taller, eastern one, the hut with the lift: a small grey box on the ground floor, half under the table beside the lift. Leper Gnomes (level 8) guard the huts: pull them singly. There is only one toolbox and it takes 15 minutes to come back after someone opens it, so wait nearby if it is gone."] = "Yol boyunca batıya, {area:133} yönüne git. Girişinin hemen kuzeyinde iki kulübe durur; alet kutusu daha yüksek olan doğudaki kulübede, asansörlü olanda: zemin katta, asansörün yanındaki masanın yarı altında duran küçük gri bir kutu. Leper Gnome'lar (8. seviye) kulübeleri korur: onları teker teker çek. Yalnızca bir alet kutusu var ve biri açtıktan sonra geri gelmesi 15 dakika sürer, bu yüzden yoksa yakınlarda bekle.",

	-- Step 11: Back to Bink
	-- {npc:5144} Bink
	["Back to {npc:5144}"] = "{npc:5144} yanına dön",
	-- {npc:5144} Bink · {item:7507} Arcane Orb · {item:9514} Arcane Staff
	["{npc:5144}: {item:7507} or {item:9514}"] = "{npc:5144}: {item:7507} ya da {item:9514}",

	-- Step 12: Belann Windwood's wand (optional)
	-- {npc:256507} Belann Windwood
	["{npc:256507}'s wand (optional)"] = "{npc:256507} adlı satıcının değneği (isteğe bağlı)",
	-- {npc:256507} Belann Windwood · {area:16638} Valanaar · {zone:2521} Zephras Isle · {npc:252373} Anathamaas Aetherwind · {item:262668} Wind-Infused Bough · {area:16636} Falaath Village · {item:263430} Windbough Wand
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["{npc:256507}'s quest is open to Human and Gnome mages too, if you ever visit {area:16638} on {zone:2521}, the Skyborne home: {npc:252373}, the town's mage trainer, sends you to {npc:256507} next door, who wants a {item:262668} from the ground by the Windstone Formations south of {area:16636}, for the {item:263430}. It does not shut out the staff or the orb."] = "{npc:256507} adlı satıcının görevi, Skyborne'ların memleketi {zone:2521} adasındaki {area:16638} kasabasına bir gün uğrarsan Human ve Gnome Mage'lere de açıktır: kasabanın Mage eğitmeni {npc:252373} seni hemen yandaki {npc:256507} yanına gönderir; o da {item:263430} için {area:16636} köyünün güneyindeki Windstone Formations'ın yanında yerden bir {item:262668} ister. Asayı ya da küreyi kapatmaz.",
}
